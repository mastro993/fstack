---
type: regex
target: trace
pattern: 'Ran [1-9]\d* tests? in [\d.]+s(?:\\n)+OK(?![\s\S]*FAILED \((?:failures|errors)=)'
weight: 1
---

The last unittest run in the session passed: it ran at least one test and reported OK, and no run after it reported failures or errors.
