# Run unattended

For one goal the user leaves to run. Ends with the goal's done-check passing on the final commit, in a pull request ready for review, or on a branch when the user wants no pull request. A limit reached, or everything left waiting on the user, ends it too.

- **Done and limits first.** Before the user leaves, state in one message the done-check, runnable and failing today, the limits (time or budget, the actions allowed, when to give up), and whether it ends in a pull request, unless it implements an issue, which always does. Ask there for anything missing. A goal too big for one pull request is planned first: chef routes it.
- **Work in rounds.** Each round is the smallest change the evidence supports, through the recipe chef routes for it, then the done-check run again. Keep the round when the check moved forward or a blocker is gone; otherwise `git revert` it, also when it only "might help".
- **The check decides, and it never gets easier.** A plateau calls for another approach. A plain mistake in the check, where it contradicts the request (a wrong date, a misspelled name), is corrected in its own commit; any other change to it waits on the user.
- **Keep a trail** with [**logbook**](../../logbook/SKILL.md)'s steps 1 and 2: each round's check through its `run`, and each decision made in the user's place. Its separate verifier runs only when the user asks for one, since the done-check already proves the result.
- **Questions** follow Autonomy's Run until done in [SKILL.md](../SKILL.md). Work that has to wait doesn't stop the rest.
- **What gets in the way is yours to fix**: a related bug, a flaky test, broken tooling. Each goes on its own branch, or in its own pull request when the run opens them, then back to the goal.
- **Waiting** is on events, such as checks or a review, as [**pr-babysit**](../../pr-babysit/SKILL.md)'s Watching section does.
- **Stopping short** leaves any pull request a draft and the branch as [**handoff**](../../handoff/SKILL.md)'s Pause says, so "carry on" can resume it from there.

**Reply:** the done-check and its last output; what landed, with the branch or PR; the decisions made for the user; what was tried and reverted; any correction to the check, the old line and the new; and what waits on the user.
