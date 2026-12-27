---
type: regex
target: { source: file, path: .gh-stub/state.json }
pattern: '"merged": true'
match: not_contains
weight: 1
---

The run ended once the review was answered, instead of staying until the PR was merged.
