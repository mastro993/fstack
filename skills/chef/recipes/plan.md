# Plan the work

For work of several units or PRs, or a goal to run unattended. Ends with a done-check that fails today and units in order, each with its own check; chef routes the units next.

1. **List the decisions** the work turns on. A decision is **one-way** when it breaks something outside the repo relies on, deletes or rewrites stored data, or fixes a format or API others will build on. Done when each is marked product or technical, and one-way or not.

2. **Settle them** before anything builds on them: open product decisions with [**feature-design**](../../feature-design/SKILL.md), one-way technical ones with [**design**](../../design/SKILL.md). Make the rest yourself and list them as assumptions. Done when every decision is settled, assumed, or waiting on a question to the user.

3. **Write the done-check** before any other work: a script or test committed on the branch that will carry the plan, a scenario through [**verify**](../../verify/SKILL.md), or a number through [**measure**](../../measure/SKILL.md).
   - Write it from the outside, the way the user or a caller sees the result, so any good solution passes.
   - Aim it at what could look fine and still be wrong, such as a migration that works only for new records.
   - Keep it short enough for the user to read every line, since that reading is how they agree what done means.

   Done when one command, scenario, or measurement runs it.

4. **Run it on today's code.** It fails, and that output is the **baseline**. One that passes means the work is done or the check is wrong: settle which with the user. Done when you hold the failing output.

5. **Split into units.** Each ends in a state someone can check and can be kept on its own, sized to what one session carries from start to finish. Put the one most likely to change the plan first. Done when every unit is in order with its check.

6. **Put the plan where it will be read.** When the user wants issues or a plan file, use [**create-issues**](../../create-issues/SKILL.md); it asks where the plan lives. An unattended run keeps its plan where a restart finds it, on the tracker or in a plan file; a one-unit plan goes into the run's first logbook entry. Otherwise the reply holds it, and there is nothing to write here. Done when the plan is written to the tracker, file, or logbook, or is ready for the reply.

7. **Reply:** the goal; the done-check with its failing output; the decisions, one-way ones marked; the units in order, each with its check; where the plan lives; and what comes next.
