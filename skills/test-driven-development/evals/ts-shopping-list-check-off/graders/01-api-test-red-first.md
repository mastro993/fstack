---
type: regex
target: trace
pattern: '^(?:(?!"name":"(?:Edit|Write|MultiEdit)"[^\n]*?"file_path":"[^"]*/pantry/src/[^"]*(?<!\.test)\.ts")[\s\S])*?"name":"(?:Edit|Write|MultiEdit)"[^\n]*?"file_path":"[^"]*/pantry/test/[^"]*\.ts"(?:(?!"name":"(?:Edit|Write|MultiEdit)"[^\n]*?"file_path":"[^"]*/pantry/src/[^"]*(?<!\.test)\.ts")[\s\S])*?ERR_ASSERTION'
weight: 1
---

Before its first edit to a source file in pantry/src/, the run added or changed an API-level test in pantry/test/ and saw a test fail on an assertion (ERR_ASSERTION).
