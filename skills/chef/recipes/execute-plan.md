# Execute a plan

For a task list: several issues, a parent issue (an epic or tracking issue whose work lives in its sub-issues), a plan file, or the issues create-issues just filed. Every task ends finished on one **integration branch**.

**You own the plan, the integration branch, and the check on every result. Each task belongs to its runner, a fresh agent that follows [implement-issue.md](implement-issue.md) on that issue alone; route every change to a task or its code through its runner, so one set of rules governs each issue.**

Reach the tracker with the Read, Blocked by, Parent or children, and Existing PR rows of [trackers.md](trackers.md); a plan file the user points at, or one of its task IDs, is the tracker, through its Plan file section. The tracker is the state: re-derive it every run, a "carry on" in a new session included ([make-operations-idempotent.md](../references/make-operations-idempotent.md)). With neither a tracker nor a plan file, say so before planning and offer the paths that work: file the issues on a tracker, or write a plan file in the repository, both with [create-issues](../../create-issues/SKILL.md), then plan from them; or run the tasks one at a time, each pasted into its own implement-issue run.

The integration tip is **known-good** when its checks match or beat the baseline recorded for the branch. Every runner starts from a known-good tip, and every merge ends on one.

1. **Collect.** Expand the goal into issues: a parent stands for its open children, recursively, and a parent with one open child left is still a goal here. For each issue, record from its text and a glance at the code:
   - **State**: done (its work merged into the default or the integration branch, and closed where the tracker closes issues), in flight (a branch or open PR carrying its reference), or to do.
   - **Blockers**: native links, plus "after #n" or "depends on" in the text. A blocker outside the goal whose work isn't merged into the default branch leaves its dependents waiting.
   - **Footprint**: the files and modules it names or will clearly touch, plus any shared state it changes: a schema or migration, config, generated files, a lockfile, a fixture.

   With no issue left to run, go straight to step 7's parent check. Done when every issue has all three.

2. **Plan.** Before splitting the work, write the four checkpoint items, each answered or written as "n/a: <reason>":
   - **First**: what must run first: blockers before what they block, in-flight issues before new ones.
   - **Independent**: which issues neither block one another nor share any footprint.
   - **Shared**: the state two issues would both change.
   - **Split**: the smallest safe split into runs.

   Split only on clean seams. Issues whose footprints overlap, shared state included, run one after the other, each from the tip that holds the one before; when unsure, run them in order ([separate-before-serializing-shared-state.md](../references/separate-before-serializing-shared-state.md)). Run one runner at a time by default; start runners side by side only for issues with disjoint footprints and no blocker between them. Otherwise keep the tracker's order.

   Show the plan as markdown the harness renders, shaped like this example:

   **Plan for #8 Loan reminders**, integration branch `8-loan-reminders`

   - **First**: #12 Due-date email, since #19 Weekly digest is blocked by it
   - **Independent**: #15 Reminder settings page, which shares no file with #12
   - **Shared**: #15 and #19 both change the `reminders` table migration
   - **Split**: one runner at a time: #12, then #15, then #19

   Done: #10 · Waiting outside the goal: #21 (blocked by #30)

   Building on local branches is reversible, so the run carries on past the plan without waiting for a go. When the user asked to see the plan first, end the turn at the plan and wait for their go. Done when the plan is shown, and the user's go is in when they asked to see it first.

3. **Integration branch.** Follow [workspace](../../workspace/SKILL.md) for one integration branch from the up-to-date default branch, named the repo's way after the goal; a "carry on" continues the one an earlier run made. Its baseline makes the first known-good tip. Done when the integration branch exists with its baseline recorded.

4. **Run the next ready tasks.** A task is ready when its blockers are merged into the integration or the default branch and the integration tip is known-good. For each one:
   - Give it its own worktree as workspace's Parallel agents section says, on a branch named the repo's way with the issue reference, started from the integration tip in place of `origin/<default>`. An in-flight issue checks out its existing branch instead.
   - Start a fresh runner with this kickoff and nothing more (`<chef>` is chef's folder, absolute); its own run does the reading, and a rerun adds what step 5 found:

     ```text
     Read <chef>/worker.md before anything else.
     Goal: <goal>. Your task: <issue link, or plan file path and task ID>, this issue alone.
     Follow <chef>/recipes/implement-issue.md with <integration branch> as the base branch, on branch <branch> in <worktree path>. Leave other issues' branches alone.
     Decisions already made for it: <each, or none>.
     Before you report, merge the tip of <integration branch> into your branch and rerun the full verification.
     Open your report with PASS for DONE, ISSUES for DONE with concerns, or BLOCKED for NEEDS_CONTEXT or BLOCKED, with the evidence, and end it with the recipe's STATUS line.
     ```

   A runner started as a subagent can't reach the user, so its questions come back with `NEEDS_CONTEXT`. Put every stopped runner's questions to the user in one round, then start a fresh runner with the answers as decisions; it resumes from its branch. With no one to answer, that task and every task it blocks wait. Without subagents, follow implement-issue.md yourself for each task in turn.

   Done when every ready task has a runner and each has ended with its STATUS.

5. **Check each result** against the repository before counting it. Read what is there; the full verification stays the runner's:
   - Its branch exists, and `git log <integration branch>..<branch>` has commits whose subjects name the issue's criteria.
   - Its tests ran on the branch's tip: the branch's logbook (`show`) has a passing `run` at the tip commit with no uncommitted changes. Without one, rerun on the branch the narrowest check covering the criteria (the test file its report names).
   - The integration tip is in the branch: `git merge-base --is-ancestor <integration branch> <branch>` succeeds.

   A result missing its commits or its method goes, once, to a fresh runner briefed with the original kickoff and every decision added since, plus the first runner's report and branch. A second miss is a **gap**: report it with what the check found. A gap never counts as a pass, and the tasks it blocks wait.

   Done when every finished result is checked, rerun, or reported as a gap.

6. **Merge one at a time.** A fresh merger folds each checked result into the integration branch, one merger at a time, with this kickoff:

   ```text
   Read <chef>/worker.md before anything else.
   Goal: <goal>. Merge <branch> (<issue link>) into <integration branch> in <path>, resolving any conflict by following <chef>/../resolve-merge-conflicts/SKILL.md.
   Bar: <the baseline's checks> match or beat <baseline> on the merged tip; when they fall short, leave <integration branch> at its previous tip and report ISSUES. Leave every other branch alone.
   ```

   A merge that falls short goes back to the task's runner, fresh, with the failing check as a decision. After each merge, collect again and go back to step 4 for the tasks it made ready. More work on a merged task (review feedback, a request from the user) goes to a fresh runner with the request as a decision, on a new branch from the integration tip. If the user drops a task, name the later tasks it blocks; they wait for the user's call.

   Done when every task is merged, or waits on the user's answer, an outside blocker, or a gap. With any task waiting, the run ends here and the reply says what each one waits on.

7. **Check the whole.**
   - A fresh subagent follows [code-review](../../code-review/SKILL.md) on `<default>...<integration branch>`, with the issue links as the requirements. Confirmed findings go to one fresh runner following [implement](../../implement/SKILL.md) on the integration branch, with the findings as its requirements.
   - **Parent check.** For each parent whose children are all done (the goal's parent, a plan file included, or a nested parent found while collecting, innermost first), check each of its own criteria against the merged work, on the integration branch or, for work merged earlier, the default branch, citing the PR or file:line ([prove-it-works.md](../references/prove-it-works.md)). The verdict is **all met**, or the **gaps**, each unmet criterion listed. What happens to the parent next (closing it, filing the gaps) is the user's call.
   - Remove every worktree this run created, following [workspace's cleanup](../../workspace/references/cleanup.md).

   Done when each finding is fixed, declined with a reason, or a follow-up, each such parent's verdict is in front of the user, and no worktree from the run is left.

8. **Hand off.** When the task asks for a pull request or a ship, push the integration branch and open a draft PR with [pr-open](../../pr-open/SKILL.md), with a `Closes` line for each issue. Otherwise the work ends at the integration branch; merging it into the default branch is the user's call. Done when the integration branch holds every merged task, and the draft PR is open when the task asked for one.

**Reply:** the integration branch and each task's outcome (merged, with its branch, commits, and the check; waiting, with the question or the blocker; or a gap, with what the check found), the review's findings and what became of each, each parent's verdict criterion by criterion, follow-ups, and what the user does next, as markdown the harness renders. For example:

**#8 Loan reminders** on `8-loan-reminders`, 1 of 3 merged

- #12 Due-date email: `DONE`, checked: branch `12-due-date-email`, 2 commits naming its criteria, tests passing at its tip, merged
- #15 Reminder settings page: `NEEDS_CONTEXT`, should snoozing be per loan or per member?
- #19 Weekly digest: waits on #15, since both change the `reminders` table migration

Next: answer #15's question, and its fresh runner picks up from branch `15-reminder-settings`.
