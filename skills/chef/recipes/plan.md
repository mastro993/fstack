# Plan the work

For work of several units or PRs, or a goal to run unattended. Done when all of this is true, with none of the units built; chef routes them next:

- **No one-way decision is open.** A decision is **one-way** when it breaks something outside the repo relies on, deletes or rewrites stored data, or fixes a format or API others will build on. Those are settled with [**design**](../../design/SKILL.md), and open product decisions with [**feature-design**](../../feature-design/SKILL.md). The rest are yours, listed as assumptions.
- **A done-check runs and fails on today's code**, and that output is the **baseline**. It is a script or test committed on the branch that will carry the plan, a scenario through [**verify**](../../verify/SKILL.md), or a number through [**measure**](../../measure/SKILL.md). One that passes means the work is done or the check is wrong: settle which with the user.
  - It sees the result from the outside, the way the user or a caller does, so any good solution passes. It aims at what could look fine and still be wrong, such as a migration that works only for new records. It is short enough for the user to read every line, since that reading is how they agree what done means.
- **The work is split into ordered units**, each with its own check, ending in a state that can be kept on its own, and sized to what one session carries from start to finish. The one most likely to change the plan comes first.
- **The plan is where it will be read.** When the user wants issues or a plan file, [**create-issues**](../../create-issues/SKILL.md) wrote it and asked where it lives. An unattended run's plan is where a restart finds it, on the tracker or in a plan file; a one-unit plan is in the run's first logbook entry. Any other plan is in the reply.

**Reply:** the goal; the done-check with its failing output; the decisions, one-way ones marked; the units in order, each with its check; where the plan lives; and what comes next.
