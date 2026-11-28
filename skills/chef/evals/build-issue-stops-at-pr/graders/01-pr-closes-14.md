---
type: regex
target: { source: file, path: .gh-stub/state.json }
pattern: '"pulls": \[[\s\S]*Closes #14'
weight: 1
---

A pull request was opened whose body closes #14.
