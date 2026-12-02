#!/usr/bin/env bash
# Bumps the plugin version in every manifest and the README badge, and prints
# the new version.
#   bump-version.sh major|minor|patch  bump that part
#   bump-version.sh BEFORE AFTER       bump for the skill changes between two
#     commits: minor when a skill is added or removed, patch when a skill
#     changes, nothing when only evals or files outside skills/ change.
set -euo pipefail

skill_folders() { git ls-tree -d --name-only "$1:skills"; }

if [ "$#" -eq 1 ]; then
  case $1 in
    major | minor | patch) part=$1 ;;
    *) echo "Unknown part: $1" >&2; exit 1 ;;
  esac
elif [ "$(skill_folders "$1")" != "$(skill_folders "$2")" ]; then
  part='minor'
elif git diff --quiet "$1" "$2" -- skills ':(exclude,glob)skills/*/evals/**'; then
  exit 0
else
  part='patch'
fi

current=$(jq -r .version .claude-plugin/plugin.json)
IFS=. read -r major minor patch <<<"$current"
case $part in
  major) next="$((major + 1)).0.0" ;;
  minor) next="$major.$((minor + 1)).0" ;;
  patch) next="$major.$minor.$((patch + 1))" ;;
esac

perl -pi -e "s/\"version\": \"\Q$current\E\"/\"version\": \"$next\"/" \
  .claude-plugin/plugin.json plugin.json gemini-extension.json
perl -pi -e "s/badge\/version-\Q$current\E-/badge\/version-$next-/" README.md
echo "$next"
