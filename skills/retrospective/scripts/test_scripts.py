#!/usr/bin/env python3
"""Tests for sessions.py on small hand-written transcripts: python3 test_scripts.py"""

import json
import shutil
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
REJECTION = ("The user doesn't want to proceed with this tool use. The tool use was rejected. "
             "To tell you how to proceed, the user said:\nkeep the version as it is")


def user(content, **extra):
    return {"type": "user", "cwd": "/work/shop", "timestamp": "2026-12-01T09:00:00Z",
            "message": {"role": "user", "content": content}, **extra}


def agent(*blocks):
    return {"type": "assistant", "message": {"role": "assistant", "content": list(blocks)}}


CLAUDE = [
    user("<command-name>/release</command-name><command-args>ship the coupon fix</command-args>"),
    user("Release steps, expanded from the skill.", isMeta=True),
    agent({"type": "text", "text": "Bumping the version to 2.0.0."},
          {"type": "tool_use", "id": "t1", "name": "Skill", "input": {"skill": "release-notes"}}),
    user([{"type": "tool_result", "tool_use_id": "t1", "content": REJECTION}]),
    user("Update on pull request #7: checks passed."),
    user("<task-notification>done</task-notification>", promptSource="system"),
    user("Summary of the earlier conversation.", isCompactSummary=True),
    user("A subagent's brief.", isSidechain=True),
    agent({"type": "text", "text": "Kept 1.4.0 and pushed."}),
    user([{"type": "text", "text": "[Request interrupted by user]"}]),
    user("no, tag it first <system-reminder>hidden</system-reminder>"),
    {"type": "pr-link", "prNumber": 7, "prUrl": "https://git.example.com/shop/pull/7"},
]

CODEX = [
    {"timestamp": "2026-12-01T10:00:00Z", "type": "session_meta", "payload": {"cwd": "/work/api"}},
    {"type": "response_item", "payload": {"type": "message", "role": "user",
                                          "content": [{"type": "input_text", "text": "<environment_context>x"}]}},
    {"type": "event_msg", "payload": {"type": "user_message", "message": "add retries to the fetcher"}},
    {"type": "response_item", "payload": {"type": "function_call", "name": "shell",
                                          "arguments": "{\"command\": \"cat ~/skills/implement/SKILL.md\"}"}},
    {"type": "response_item", "payload": {"type": "message", "role": "assistant",
                                          "content": [{"type": "output_text", "text": "Added retries, no cap."}]}},
    {"type": "event_msg", "payload": {"type": "turn_aborted", "reason": "interrupted"}},
    {"type": "event_msg", "payload": {"type": "user_message", "message": "cap them at 3"}},
]

SUBAGENT = [
    {"type": "session_meta", "payload": {"cwd": "/work/api", "parent_thread_id": "p1"}},
    {"type": "event_msg", "payload": {"type": "user_message", "message": "review this file"}},
]


class SessionsTest(unittest.TestCase):
    def run_script(self, transcripts, *args):
        root = Path(tempfile.mkdtemp()).resolve()
        self.addCleanup(shutil.rmtree, root, True)
        for name, records in transcripts.items():
            path = root / "in" / name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text("\n".join(json.dumps(r) for r in records) + "\n{cut off mid-line")
        out = subprocess.run([sys.executable, str(HERE / "sessions.py"), "--out", str(root / "out"),
                              "--root", str(root / "in"), *args], capture_output=True, text=True)
        self.assertEqual(out.returncode, 0, out.stderr)
        header, *rows = out.stdout.strip().split("\n")
        keys = header.split("\t")
        index = [dict(zip(keys, row.split("\t"))) for row in rows]
        return index, {r["file"]: (root / "out" / r["file"]).read_text() for r in index}

    def test_claude_digest_keeps_the_users_words_in_context(self):
        index, digests = self.run_script({"proj/s1.jsonl": CLAUDE})
        self.assertEqual(index[0]["skills"], "release,release-notes")
        self.assertEqual((index[0]["turns"], index[0]["interrupts"], index[0]["rejects"]), ("2", "1", "1"))
        self.assertEqual(index[0]["prs"], "https://git.example.com/shop/pull/7")
        body = digests["s1.md"].split("\n\n", 1)[1].strip().split("\n")
        self.assertEqual(body, [
            "SKILL release (typed by user)",
            "USER: ship the coupon fix",
            "SKILL release-notes",
            "  agent> Bumping the version to 2.0.0.",
            "REJECTED tool call: keep the version as it is",
            "  agent> Kept 1.4.0 and pushed.",
            "INTERRUPTED by user",
            "USER: no, tag it first",
        ])

    def test_codex_digest_and_subagent_sessions_skipped(self):
        index, digests = self.run_script({"2026/12/01/rollout-a.jsonl": CODEX, "2026/12/01/rollout-b.jsonl": SUBAGENT})
        self.assertEqual([r["file"] for r in index], ["rollout-a.md"])
        self.assertEqual((index[0]["skills"], index[0]["interrupts"], index[0]["cwd"]), ("implement", "1", "/work/api"))
        body = digests["rollout-a.md"].split("\n\n", 1)[1].strip().split("\n")
        self.assertEqual(body, [
            "USER: add retries to the fetcher",
            "SKILL implement",
            "  agent> Added retries, no cap.",
            "INTERRUPTED by user",
            "USER: cap them at 3",
        ])

    def test_match_keeps_only_sessions_in_matching_folders(self):
        index, _ = self.run_script({"a/s1.jsonl": CLAUDE, "b/rollout-a.jsonl": CODEX}, "--match", "/work/api")
        self.assertEqual([r["cwd"] for r in index], ["/work/api"])


if __name__ == "__main__":
    unittest.main()
