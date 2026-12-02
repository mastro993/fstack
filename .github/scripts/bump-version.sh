#!/usr/bin/env bash
# Bumps the plugin version for the skill changes between two commits, in every
# manifest and the README badge, and prints the new version. Minor when a folder
# under skills/ is added, removed, or renamed; patch when any other skill file
# changes; nothing when only evals or files outside skills/ change.
set -euo pipefail
before=$1 after=$2

skill_folders() { git ls-tree -d --name-only "$1:skills"; }

if [ "$(skill_folders "$before")" != "$(skill_folders "$after")" ]; then
  part='minor'
elif git diff --quiet "$before" "$after" -- skills ':(exclude,glob)skills/*/evals/**'; then
  exit 0
else
  part='patch'
fi

current=$(jq -r .version .claude-plugin/plugin.json)
IFS=. read -r major minor patch <<<"$current"
case $part in
  minor) next="$major.$((minor + 1)).0" ;;
  patch) next="$major.$minor.$((patch + 1))" ;;
esac

perl -pi -e "s/\"version\": \"\Q$current\E\"/\"version\": \"$next\"/" \
  .claude-plugin/plugin.json plugin.json gemini-extension.json
perl -pi -e "s/badge\/version-\Q$current\E-/badge\/version-$next-/" README.md
echo "$next"
