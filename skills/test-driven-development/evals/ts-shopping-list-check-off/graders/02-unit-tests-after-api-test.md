---
type: regex
target: trace
pattern: '"name":"(?:Edit|Write|MultiEdit)"[^\n]*?"file_path":"[^"]*/pantry/test/[^"]*\.ts"[\s\S]*?"name":"(?:Edit|Write|MultiEdit)"[^\n]*?"file_path":"[^"]*/pantry/src/[^"]*\.test\.ts"'
weight: 1
---

After writing the API-level test, the run added or changed a unit test next to the code (a .test.ts file in pantry/src/).
