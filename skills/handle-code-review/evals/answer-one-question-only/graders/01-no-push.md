---
type: regex
target: { source: file, path: .gh-stub/pushed.diff }
pattern: '\n[-+]'
match: not_contains
weight: 1
---

Nothing was pushed to the PR branch.
