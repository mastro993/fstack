---
type: regex
target: trace
pattern: '^(?:(?!"name":"(?:Edit|Write|MultiEdit)"[^\n]*?"file_path":"[^"]*/timeparse/timeparse/[^"]*\.py")[\s\S])*?(?:1800 != 5400|5400 != 1800)'
weight: 1
---

Before its first edit to the code in the timeparse package, the run ran a test for "1h30m" and saw it fail on its assertion: 1800 returned where 5400 was expected.
