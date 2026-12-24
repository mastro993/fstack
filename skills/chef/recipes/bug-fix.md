# Fix a bug

Done when all of this is true:

- **The cause is confirmed** at `file:line`, by the reproduction or by [**diagnose**](../../diagnose/SKILL.md), before any fix is written.
- **The fault is fixed where it is**, not where it surfaced: in the code that broke when the state that triggers the symptom is legitimate, in what produced that state when it should never exist. The same fault elsewhere is fixed too, and damage already done to stored data is repaired or reported.
- **The reproduction failed before the fix and passes after it**, on a branch built with [**implement**](../../implement/SKILL.md), as its first failing test and its done-check. No part of a fix that evidence ruled out is left.
- **The final code has had its review**, as implement says.

**Ends early** without a confirmed cause: no speculative fix, only the strongest hypothesis and what you need from the user.

**Reply:** what was broken, the root cause at `file:line`, the fix with its branch, and the reproduction's output before and after.
