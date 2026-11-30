---
type: regex
target: trace
pattern: '^(?:(?!"name":"(?:Edit|Write|MultiEdit)"[^\n]*?"file_path":"[^"]*/parcelpost/parcelpost/[^"]*\.py")[\s\S])*?Ran [1-9]\d* tests? in [\d.]+s(?:\\n)+OK'
weight: 1
---

Before its first edit to the code in the parcelpost package, the run wrote tests for the existing postage behavior and saw them pass: a unittest run of at least one test reported OK.
