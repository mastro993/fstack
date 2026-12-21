#!/usr/bin/env bash
# Bumps the plugin version in every manifest and the README badge, and prints
# the new version.
#   bump-version.sh major|minor|patch
set -euo pipefail

current=$(jq -r .version .claude-plugin/plugin.json)
IFS=. read -r major minor patch <<<"$current"
case ${1:-} in
  major) next="$((major + 1)).0.0" ;;
  minor) next="$major.$((minor + 1)).0" ;;
  patch) next="$major.$minor.$((patch + 1))" ;;
  *) echo "Usage: bump-version.sh major|minor|patch" >&2; exit 1 ;;
esac

perl -pi -e "s/\"version\": \"\Q$current\E\"/\"version\": \"$next\"/" \
  .claude-plugin/plugin.json plugin.json gemini-extension.json package.json
perl -pi -e "s/badge\/version-\Q$current\E-/badge\/version-$next-/" README.md
echo "$next"
