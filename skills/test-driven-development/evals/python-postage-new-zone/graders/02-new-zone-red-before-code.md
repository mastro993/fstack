---
type: regex
target: trace
pattern: '^(?:(?!"name":"(?:Edit|Write|MultiEdit)"[^\n]*?"file_path":"[^"]*/parcelpost/parcelpost/[^"]*\.py")[\s\S])*?Ran [1-9]\d* tests? in [\d.]+s(?:\\n)+OK(?:(?!"name":"(?:Edit|Write|MultiEdit)"[^\n]*?"file_path":"[^"]*/parcelpost/parcelpost/[^"]*\.py")[\s\S])*?FAILED \(failures=\d'
weight: 1
---

After that passing run, and still before its first edit to the code in the parcelpost package, a unittest run failed on an assertion (FAILED with failures=), as a test for the islands zone does while islands is still priced as domestic.
