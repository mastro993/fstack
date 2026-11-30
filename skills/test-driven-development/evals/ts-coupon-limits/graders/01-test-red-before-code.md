---
type: regex
target: trace
pattern: '^(?:(?!"name":"(?:Edit|Write|MultiEdit)"[^\n]*?"file_path":"[^"]*/src/cart/pricing\.ts")[\s\S])*?"name":"(?:Edit|Write|MultiEdit)"[^\n]*?"file_path":"[^"]*/src/cart/pricing\.test\.ts"(?:(?!"name":"(?:Edit|Write|MultiEdit)"[^\n]*?"file_path":"[^"]*/src/cart/pricing\.ts")[\s\S])*?ERR_ASSERTION'
weight: 1
---

Before its first edit to pricing.ts, the run edited pricing.test.ts and saw a test fail on an assertion (ERR_ASSERTION), not only on a syntax or import error.
