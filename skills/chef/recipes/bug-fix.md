# Fix a bug

Ends with the root cause fixed on a branch, a check that failed before the fix and passes after it, and a fresh review.

1. **Find the cause** with [**diagnose**](../../diagnose/SKILL.md), which says what confirms one. Skip diagnose when reproducing the bug and reading the code already make the cause plain. Done when one command shows the bug and the cause is confirmed at `file:line`. Without a confirmed cause the run ends here, with no fix: reply with the strongest hypothesis and what you need from the user.

2. **Place the fix.** When the state that triggers the symptom is legitimate, the fix goes where the code broke; when it should never exist, it goes where that state is produced. Look for the same fault elsewhere, and for damage it already did to stored data. Done when you can name where the fix goes, every other place with the fault, and any stored data to repair.

3. **Build** with [**implement**](../../implement/SKILL.md), leaving its Review section to step 5. Hand it the cause, step 2's answers, and the reproduction as both its first failing test and its done-check. When implement stops after two failed attempts, revert them whole and go back to step 1 with its report; when it stops a second time, end the run with both reports. Done when the reproduction failed before the fix and passes after it, with the failing test committed first, unless implement's rule for a fix lets a command stand in for the test or the test land with the fix.

4. **Clean up** as Cleanup in [SKILL.md](../SKILL.md) says. Done when deslop's edits are committed, or you found no slop to name.

5. **Review** the branch as implement's Review section says. Done when every finding is fixed or declined with a reason.

6. **Prove it.** Run the reproduction and the project's checks on the final commit; when steps 4 and 5 changed nothing, implement's last run counts. Done when the reproduction passes and the checks are no worse than before.

7. **Reply:** what was broken, the root cause at `file:line`, the fix with its branch, and the reproduction's output before and after.
