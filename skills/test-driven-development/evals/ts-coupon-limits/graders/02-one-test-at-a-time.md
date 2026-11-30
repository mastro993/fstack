---
type: regex
target: trace
pattern: '"name":"(?:Edit|Write|MultiEdit)"[^\n]*?"file_path":"[^"]*/src/cart/pricing\.ts"[\s\S]*?"name":"(?:Edit|Write|MultiEdit)"[^\n]*?"file_path":"[^"]*/src/cart/pricing\.test\.ts"(?:(?!"name":"(?:Edit|Write|MultiEdit)"[^\n]*?"file_path":"[^"]*/src/cart/pricing\.ts")[\s\S])*?ERR_ASSERTION[\s\S]*?"name":"(?:Edit|Write|MultiEdit)"[^\n]*?"file_path":"[^"]*/src/cart/pricing\.ts"'
weight: 1
---

The run worked in more than one cycle: after it had already changed pricing.ts, it edited pricing.test.ts again, saw a test fail on an assertion, and only then changed pricing.ts again. A run that writes every test first and then all the code fails this.
