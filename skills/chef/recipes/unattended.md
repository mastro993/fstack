# Run unattended

For a planned goal the user hands over before walking away. Ends with the goal's done-check passing, or a limit reached, or everything left waiting on the user; with every branch and PR in a state the user can pick up; and with a logbook a separate agent checked.

The run is **rounds**: chef routes the next piece of work to its own recipe, that recipe ends at its result, and the done-check says what the round was worth.

## Before the user leaves

The goal comes with a plan whose done-check exists and fails today; without one, chef routes the planning first. Settle the rest in one message, since nobody answers later:

- **The done-check**, shown for the user to read, because it alone decides when the run ends.
- **The limits**: the time or budget, the actions allowed, and when to give up.
- **The logbook's reach**: whether to push `refs/logbook/<name>`. With no answer it stays local, since its entries hold command output and quoted lines, and a push shows them to everyone who can read the remote.

**Freeze the done-check** when it is a script or test on the branch, so no round passes by editing it. Record the commit that holds it, and check with one command: `bash -c 'git diff --exit-code <that commit> -- <the check's files> && <the check>'`. A check whose command holds a single quote goes into a script frozen with it, because the quote would end the string and cut the check short with no error. Every kickoff, a recipe's fixed ones too, names those files among what to leave alone.

- A plain mistake in the check, where it contradicts the request (a wrong date, a misspelled name), is corrected in its own commit, which becomes the recorded one. Log it as a decision, rerun the baseline, and bring the commit to every branch that runs the check.
- Any other change it needs waits on the user.

**Open one logbook** for the whole run with [**logbook**](../../logbook/SKILL.md), shared by every branch and agent. Its first entry holds the goal, the done-check, where the plan lives, the limits, and whether it is pushed. Then its `run` records the done-check failing, with `--phase start`: the **baseline**.

## Rounds

- **One piece at a time**, in the plan's order. Work a recipe hands back, such as issues it filed, is a later round's.
- **Judge by the check, not by the round's report.** After each round, record the done-check with logbook's `run` and `--phase round <n>`, and compare it with the last kept round's. Keep the round when the check passes, fails less, or now runs where something blocked it. Otherwise undo it with `git revert`, pushed or not, so every commit the logbook cites stays reachable; close any PR it opened, and log why. A refactoring or performance round keeps its own recipe's keep-or-revert call.
- **A plateau** calls for another approach, logged as a pivot, never for an easier check.
- **Questions.** Decide or wait as Autonomy's Run until done in [SKILL.md](../SKILL.md) says, and log which. A wait names what it waits for, and the run carries on with the work that doesn't.
- **Blockers.** A flaky test or broken tooling in the way is a round of its own, on its own branch, and counts against the limits.
- **Waiting.** Wait on events, such as checks or a review, as [**pr-babysit**](../../pr-babysit/SKILL.md)'s Watching section does, with a slow timer, such as every 30 minutes, as the backup.
- **Stop** when a limit is reached or everything left waits on the user: [**handoff**](../../handoff/SKILL.md)'s Pause leaves every unfinished branch at a `wip:` commit the logbook cites, and the run goes to [At the end](#at-the-end).

## Pull requests

A goal that asks for no PR ends at the branch. Otherwise the run ends at PRs ready for review and verified; the user merges, also when the goal says "merged".

- A PR is a **draft** until [**verify**](../../verify/SKILL.md) says verified at its current head: open it with [**pr-open**](../../pr-open/SKILL.md) and push to it. Once verified, chef routes it to be readied, and it is babysat until the run ends.
- A verdict counts only for the head it was given on. Before pushing a review fix, a CI fix, or a base merge, turn the PR back to draft (`gh pr ready <n> --undo`), and ready it again once the new head is verified.

## Several PRs

Several issues the goal wants on one branch are one round. Work that lands in several PRs runs with one **owner** per PR: side by side when neither blocks the other nor changes state the other does, else in turn.

- **The owner** is a fresh BUILD agent in its own worktree off trunk, as [**workspace**](../../workspace/SKILL.md)'s Parallel agents section says. Its kickoff, beyond what SKILL.md's Kickoff asks, holds:
  - its piece alone, its branch and worktree, and the recipe chef routes for it, with trunk as the base;
  - its share of the done-check, and the Rounds section of this recipe to follow against it;
  - the logbook's name and its own `--session` label, such as `owner-#21`;
  - a draft PR, a push after every round, and each wait logged before it starts;
  - where it stops: trunk merged in, its share passing on the pushed head, and the PR's checks green. At a limit, or with everything left waiting on the user, it pauses its own branch, reports, and stops: ending the run and removing worktrees stay yours, since other owners may still be working.
- **Check its result against the repository**, not its report. Then a fresh REVIEW agent that wrote none of the branch runs verify on the PR's head, and records the verdict with logbook's `run` of verify's rerun command, `--phase verify <PR>`, its own `--session` label, and the verdict word in `--what`.
- **Work that comes back** (review feedback, a verdict short of verified, trunk moved) goes to the PR's owner while it can be reached, else to a fresh owner with the original kickoff and the finding.
- **Audit the owners every hour** by what changed since the last audit: commits, pushes, the PR's head, and logbook entries under its label. Its own status text counts for nothing. Record each audit with logbook's `run` and `--phase audit <n>`, of a command that prints each owner's local, pushed, and PR heads, then push the logbook when the run pushes it. An owner with no change for two audits in a row, and no logged wait whose event is still to come (`python3 ../../pr-babysit/scripts/pr_watch.py peek <PR>` shows checks and reviews), is **stuck**: stop it, log why, and start a fresh one on its pushed branch.

## Carrying on

After a crash or a stop, "carry on" rebuilds the state from what is there, through handoff's Resume: pushed branches, PRs, the tracker, and the logbook. A PR that is merged, or verified at its current head, is done. Every other one continues from its pushed branch, with a fresh owner when it had one. What was never pushed is redone, and a verdict the trail doesn't show is run again.

## At the end

- Have logbook's fresh verifier check the logbook, and push it when the run pushes it.
- Take the end report from [**status**](../../status/SKILL.md), with the run's branches and PRs as its whole scope.
- Remove every worktree the run created, as [workspace's cleanup](../../workspace/references/cleanup.md) step 3 says, without `--force`. The goal confirmed them; the reply names any it refuses.

**Reply:** the status report first. Then any correction of the done-check, the old line and the new. Then, in place of logbook's full digest, the header lines of `show` and its "Needs a look" section, both verbatim, with the anchor and the command that shows the rest.
