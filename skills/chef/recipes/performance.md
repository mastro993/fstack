# Improve performance

Correctness and simplicity outrank the number. Done when all of this is true:

- **The number moved past the noise** and meets the user's target, or the reply says how far short it fell and what limits it. Every number, the baseline on the real product included, comes from [**measure**](../../measure/SKILL.md) with its run count, spread, and limiter.
- **The cause was pinned** to `file:line` with a profile, through [**diagnose**](../../diagnose/SKILL.md), before the code changed.
- **Only what paid is left.** Every attempt built with [**implement**](../../implement/SKILL.md) that is still on the branch was measured faster with the tests green. Removing work is preferred to speeding it up.
- **Behavior is unchanged**, and the kept diff has had one review, as implement says.

**A sustained climb**, when the user asks for one or single fixes fall short of the target, also ends with:

- One metric with a direction, and a stop condition fixed at the start and met: the target plus a minimum number of attempts, so one lucky win can't end it.
- The script frozen and the attempts judged as measure's Climbs section says.
- One commit per attempt, the dropped ones undone with `git revert` so their record stays, and each logged with [**logbook**](../../logbook/SKILL.md).

**Reply:** the baseline, the final number, the percent change, the attempts kept and reverted, and the next idea worth trying.
