# Improve performance

Ends with a number that moved past the noise and the behavior unchanged. Correctness and simplicity outrank the number. Every number comes from [**measure**](../../measure/SKILL.md), with its run count, spread, and limiter.

1. **Baseline** the real product with measure. Done when you hold the baseline number and its noise floor.

2. **Find the cause** with [**diagnose**](../../diagnose/SKILL.md), from a profile. Done when the hot path or the leak is pinned to `file:line`.

3. **Set the stop condition.** For single fixes, it is the user's target, or with none, the cause from step 2 removed. A **sustained climb**, when the user asks for one or single fixes fall short of the target, has one metric with a direction, and stops at the target plus a minimum number of attempts, so one lucky win can't end it. For a climb, also freeze the script as measure's Climbs section says and open a [**logbook**](../../logbook/SKILL.md). Done when the condition is written down; it stays as set.

4. **Attempt** one change with [**implement**](../../implement/SKILL.md), leaving its Review section to step 7. Prefer removing work to speeding it up. Each attempt is one commit. Done when the change is committed and the tests have run.

5. **Keep or revert.** Measure the attempt, in a climb as measure's Climbs section says. Keep it only when the verdict is faster and the tests are green; drop any other with `git revert`, so its record stays. In a climb, log it either way. Go back to step 4 until the stop condition holds or no idea is left. Done when either is true.

6. **Clean up** as Cleanup in [SKILL.md](../SKILL.md) says. Done when deslop's edits are committed, or you found no slop to name.

7. **Review** the kept diff once, as implement's Review section says. Done when every finding is fixed or declined with a reason.

8. **Prove it.** Run the tests on the final commit, and measure it against the baseline; when steps 6 and 7 changed nothing and one attempt was kept, its number counts. When a cleanup or review edit lost the gain, take that edit back to step 5's keep-or-revert decision. Done when the tests are green and the final number is faster than the baseline and still meets step 3's target, or the run ended short of it and the reply will say so.

9. **Reply:** the baseline, the final number, the percent change, the attempts kept and reverted, and the next idea worth trying.
