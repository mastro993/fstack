# Bug fix

A defect reproduced, fixed where it starts, and opened as a pull request.

1. **Reproduce** it yourself, and keep the exact output. When it won't reproduce, narrow the conditions or add logging until it does. Ask the user only for what you can't reach (an account, a device, production data), and say why.
2. **Find the cause**: trace the symptom back to the first place the system goes wrong, and confirm it with evidence (a log line, a probe, a failing assertion) before changing any code. The fix belongs there, even when the symptom shows somewhere else.
3. **Fix** it test-first. With an issue for the bug, implement-issue builds the fix from the cause step 2 found. Without one, test-driven-development writes a test on the reported input that fails for the reported reason, and implement makes the smallest change at the cause that turns it green; commit the fix with its test.
4. **Verify**: run step 1's reproduction again, and keep its new output beside the old.
5. Continue with [build.md](build.md) from step 2.

**Reply:** what was broken, the cause with its file:line, the fix, the reproduction's output before and after, and the pull request link.
