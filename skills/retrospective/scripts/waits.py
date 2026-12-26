#!/usr/bin/env python3
# Ranks the commands and tools agents waited on, from the same transcripts sessions.py reads, subagents included.
# A wait is the time from a tool call to its result. Calls the user rejected, and those that wait on
# a person or another agent, are left out. Background commands count only until they return.
# Usage: waits.py [--days 14] [--match SUBSTR ...] [--root DIR ...] [--top 30]
# Prints one tab-separated row per command, longest total first: command, runs, sessions, total, median and
# longest seconds, runs that ran out of time or memory, file of the longest run, and that run's command.
import argparse, glob, json, os, re, statistics, sys, time
from datetime import datetime

from sessions import REJECTED, ROOTS, texts

NOT_WAITS = {"AskUserQuestion", "ExitPlanMode", "Agent", "Task", "TaskOutput", "Skill",
             "request_user_input", "spawn_agent", "wait_agent", "wait"}
EXHAUSTED = re.compile(r"exit(?:ed with)? code:? (?:137|124)\b|timed out|out of memory|cannot allocate memory|ENOMEM", re.I)
# What comes before the command that does the work: `cd x &&`, `FOO=1`, `timeout 60`.
PREFIX = re.compile(r"\s*(?:cd\s+(?:\"[^\"]*\"|'[^']*'|[^\s;&]+)\s*(?:&&|;|\n)|\w+=(?:\"[^\"]*\"|'[^']*'|[^\s\"']*)\s|timeout\s+\S+\s)\s*")


def seconds(ts):
    return datetime.fromisoformat(ts.replace("Z", "+00:00")).timestamp()


def command(name, args):
    if isinstance(args, str):
        try:
            args = json.loads(args)
        except ValueError:
            args = {}
    args = args if isinstance(args, dict) else {}
    line = args.get("command") or args.get("cmd")
    if isinstance(line, list):
        line = line[-1] if line[1:2] in (["-lc"], ["-c"]) else " ".join(map(str, line))
    if not isinstance(line, str) or not line.strip():
        return name, name
    while m := PREFIX.match(line):
        line = line[m.end():]
    words = re.split(r"[;|&\n]", line.strip(), maxsplit=1)[0].split()
    return " ".join(words[:3]) or name, re.sub(r"\s+", " ", line).strip()[:160]


def events(r):
    """Yields ("call", id, name, args) and ("result", id, text, may_be_exhausted) from one transcript record."""
    p = r.get("payload")
    if isinstance(p, dict):
        if p.get("type") in ("function_call", "custom_tool_call"):
            yield "call", p.get("call_id"), p.get("name", "?"), p.get("arguments") or p.get("input")
        elif p.get("type") in ("function_call_output", "custom_tool_call_output"):
            out = p.get("output")
            yield "result", p.get("call_id"), out if isinstance(out, str) else json.dumps(out), True
        return
    content = (r.get("message") or {}).get("content")
    for b in content if isinstance(content, list) else []:
        if b.get("type") == "tool_use":
            yield "call", b.get("id"), b.get("name", "?"), b.get("input")
        elif b.get("type") == "tool_result":
            yield "result", b.get("tool_use_id"), "\n".join(texts(b.get("content"))), bool(b.get("is_error"))


def read(path, match, cutoff, seen, waits):
    cwd, calls = "", {}
    with open(path, errors="replace") as f:
        for line in f:
            try:
                r = json.loads(line)
            except ValueError:
                continue
            if not isinstance(r, dict):
                continue
            p = r.get("payload")
            cwd = r.get("cwd") or (p.get("cwd") if isinstance(p, dict) else None) or cwd
            if not r.get("timestamp"):
                continue
            at = seconds(r["timestamp"])
            for kind, id_, a, b in events(r):
                if kind == "call":
                    calls[id_] = (at, a, b, cwd)
                    continue
                if id_ not in calls or id_ in seen:
                    continue
                start, name, args, where = calls.pop(id_)
                seen.add(id_)  # A resumed session copies the earlier one's records.
                if name in NOT_WAITS or start < cutoff or REJECTED in a or (match and not any(m in where for m in match)):
                    continue
                key, full = command(name, args)
                waits.setdefault(key, []).append((at - start, path, full, b and bool(EXHAUSTED.search(a))))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--days", type=float, default=14)
    ap.add_argument("--match", action="append", default=[])
    ap.add_argument("--root", action="append", default=[])
    ap.add_argument("--top", type=int, default=30)
    a = ap.parse_args()
    cutoff = time.time() - a.days * 86400
    seen, waits = set(), {}
    for root in a.root or ROOTS:
        for path in sorted(glob.glob(os.path.join(os.path.expanduser(root), "**", "*.jsonl"), recursive=True)):
            if os.path.getmtime(path) >= cutoff:
                read(path, a.match, cutoff, seen, waits)
    print("command\truns\tsessions\ttotal_s\tmedian_s\tlongest_s\texhausted\tlongest_file\tlongest_command")
    rows = sorted(waits.items(), key=lambda kv: -sum(w[0] for w in kv[1]))
    for key, runs in rows[:a.top]:
        times, longest = [w[0] for w in runs], max(runs, key=lambda w: w[0])
        print("\t".join(map(str, [key, len(runs), len({w[1] for w in runs}), round(sum(times)),
                                  round(statistics.median(times), 1), round(longest[0], 1),
                                  sum(w[3] for w in runs), longest[1], longest[2].replace("\t", " ")])))


if __name__ == "__main__":
    sys.exit(main())
