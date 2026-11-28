---
type: regex
target: { source: file, path: .gh-stub/pushed.diff }
pattern: '\n\+[^\n]*returnedAt[\s\S]*\n\+\s*test\(|\n\+\s*test\([\s\S]*\n\+[^\n]*returnedAt'
weight: 1
---

A change checking returnedAt, with a test, was pushed to the PR branch.
