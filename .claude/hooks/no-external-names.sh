#!/usr/bin/env bash
# PreToolUse hook: block commits, PR text and skill writes that name an outside
# source. The names live outside the repo, one per line, in
# $FSTACK_EXTERNAL_NAMES (default ~/.claude/fstack-external-names.txt), so the
# repo itself never lists them. Without that file the hook does nothing.
set -euo pipefail

names_file="${FSTACK_EXTERNAL_NAMES:-$HOME/.claude/fstack-external-names.txt}"
[ -f "$names_file" ] || exit 0

input=$(cat)
tool=$(jq -r '.tool_name // empty' <<<"$input")
case "$tool" in
  Bash)
    text=$(jq -r '.tool_input.command // empty' <<<"$input")
    grep -qE '\bgit\b.*\bcommit\b|\bgh[[:space:]]+pr[[:space:]]+(create|edit|comment)\b' <<<"$text" || exit 0
    ;;
  Write|Edit|MultiEdit)
    file=$(jq -r '.tool_input.file_path // empty' <<<"$input")
    cwd=$(jq -r '.cwd // empty' <<<"$input")
    top=$(git -C "$cwd" rev-parse --show-toplevel 2>/dev/null) || exit 0
    # pr-ship names review bots on purpose: it tells the agent how to start each one.
    case "$file" in "$top"/skills/pr-ship/*) exit 0 ;; "$top"/skills/*) ;; *) exit 0 ;; esac
    # Only the new text counts, so edits that remove a name still go through.
    text=$(jq -r '.tool_input | .content // .new_string // ([.edits[]?.new_string] | join("\n"))' <<<"$input")
    ;;
  *pull_request_*)
    text=$(jq -r '[.tool_input | .. | strings] | join("\n")' <<<"$input")
    ;;
  *) exit 0 ;;
esac

hit=$(grep -iwoFf <(grep -vE '^[[:space:]]*(#|$)' "$names_file") <<<"$text" | head -n1 || true)
if [ -n "$hit" ]; then
  echo "names an outside source: $hit" >&2
  exit 2
fi
exit 0
