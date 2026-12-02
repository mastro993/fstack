#!/usr/bin/env bash
# Pipes sample PreToolUse payloads into no-external-names.sh and checks each exit code.
# Uses made-up names, so the test runs anywhere and names nobody.
set -uo pipefail

here=$(cd "$(dirname "$0")" && pwd)
hook="$here/no-external-names.sh"
repo=$(git -C "$here" rev-parse --show-toplevel)
names=$(mktemp)
trap 'rm -f "$names"' EXIT
printf '# sample list\n\nzorblax\nquux-bot\n' >"$names"
export FSTACK_EXTERNAL_NAMES="$names"
fail=0

run() { # description, expected exit code, payload
  out=$(printf '%s' "$3" | bash "$hook" 2>&1)
  code=$?
  if [ "$code" = "$2" ]; then r=ok; else r=FAIL; fail=1; fi
  printf '%-4s %-38s exit=%s %s\n' "$r" "$1" "$code" "$out"
}
bash_call() { jq -cn --arg cwd "$repo" --arg cmd "$1" '{cwd:$cwd,tool_name:"Bash",tool_input:{command:$cmd}}'; }
file_call() { jq -cn --arg cwd "$repo" --arg tool "$1" --arg fp "$repo/$2" --argjson rest "$3" '{cwd:$cwd,tool_name:$tool,tool_input:({file_path:$fp}+$rest)}'; }

run "commit naming a source"          2 "$(bash_call 'git commit -m "follow the zorblax principles"')"
run "clean commit"                    0 "$(bash_call 'git commit -m "close gaps in sequencing"')"
run "gh pr create body naming a bot"  2 "$(bash_call 'gh pr create --draft --body "Quux-Bot found it"')"
run "other command naming a source"   0 "$(bash_call 'git log --grep zorblax')"
run "name inside a longer word"       0 "$(bash_call 'git commit -m "zorblaxian"')"
run "skill write naming a source"     2 "$(file_call Write skills/x/SKILL.md '{"content":"as zorblax says"}')"
run "write outside skills/"           0 "$(file_call Write README.md '{"content":"as zorblax says"}')"
run "pr-ship write naming a bot"      0 "$(file_call Write skills/pr-ship/references/review-bots.md '{"content":"| quux-bot |"}')"
run "edit removing a name"            0 "$(file_call Edit skills/x/SKILL.md '{"old_string":"zorblax rule","new_string":"rule"}')"
run "edit adding a name"              2 "$(file_call Edit skills/x/SKILL.md '{"old_string":"rule","new_string":"zorblax rule"}')"
run "PR tool body naming a source"    2 "$(jq -cn '{tool_name:"mcp__host__pull_request_create",tool_input:{title:"x",body:"thanks zorblax"}}')"
FSTACK_EXTERNAL_NAMES=/nonexistent \
run "no name list"                    0 "$(bash_call 'git commit -m "zorblax"')"
exit $fail
