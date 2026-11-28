# Epic

Several issues, or a parent issue's sub-issues, built and merged batch by batch.

You own the **plan**: which issues run, grouped into **batches**, and the **gate** before each next batch. Each issue belongs to its **runner**, one implement-issue run on that issue alone, in its own thread or subagent, which reads the issue, asks its questions, and builds it on its own branch. Route every action on an issue or its code through its runner, so one set of rules governs each issue.

The tracker is the state: re-derive it every run, including "carry on" in a new session. Reach it with the Read, Blocked by, Parent or children, and Existing PR rows of implement-issue's [trackers.md](../../implement-issue/references/trackers.md).

1. **Collect.** Expand the goal into issues: a parent stands for its open children, recursively. A parent with one open child left is still a goal here, a one-issue batch followed by step 6. For each issue, record what the plan needs, from its text and a glance at the code:
   - **State**: done (closed, its work merged), in flight (a branch or open PR carrying its reference), or to do.
   - **Blockers**: native links, plus "after #n" or "depends on" in the text.
   - **Footprint**: the files and modules it names or will clearly touch.

   Done when every issue has all three.
2. **Plan.** Pick the mode yourself: the first one below that the harness supports. The plan names it, and the go covers it.
   - **Threads**: the harness can start top-level threads the user can open and talk to. One thread per issue, so a batch may hold several issues.
   - **Subagents**: otherwise. One subagent per issue, one at a time, so each batch is one issue.
   - **Inline**: no subagents either. Run implement-issue on each issue yourself, one issue per batch.

   Order the batches: an issue goes after every batch holding one of its blockers, since runners build on merged code. In threads mode, issues share a batch only when neither blocks the other and their footprints are disjoint; overlapping branches conflict at merge, so when unsure, split. In-flight issues go first; otherwise keep the tracker's order. Show the plan as markdown the harness renders, shaped like this example:

   **Plan for #8 Loan reminders** (threads)

   - **Batch 1**: #12 Due-date email, #15 Reminder settings page — separate modules, neither blocks the other
   - **Batch 2**: #19 Weekly digest — after #12

   Done: #10 · Waiting outside the goal: #21 (blocked by #30)

   Each finished issue gets its own pull request, a batch merges on your go, and the next batch starts after that.

   Done when the user gives the **go**: their answer to the plan, or an explicit "just start" in the request. Naming the issues alone is not a go. With no one to answer, stop at the plan.
3. **Run a batch.** Start every runner of the batch at once, each with this brief and nothing more; its own run does the reading:

   ```
   Use the implement-issue skill on <issue link>, this issue alone.
   Part of <goal>, planned by another run. Decisions already made for it: <each, or none>.
   Work in your own worktree; leave other issues' branches alone.
   ```

   - **Threads**: create each thread on its own worktree from the up-to-date default branch. The user answers a runner's questions in its thread. Wait with the harness's wait tool.
   - **Subagents**: a subagent can't reach the user, so its questions come back with `NEEDS_CONTEXT`. Put them to the user in one round, then start a fresh runner with the answers as decisions; it resumes from its branch.

   Done when every runner has ended with its `STATUS`.
4. **Open the pull requests.** Each branch that ended `DONE` goes through [build.md](build.md) steps 2 to 4, in its runner's thread when it has one, otherwise here. Then report the batch in the plan's markdown and end your turn:

   **Batch 1 of 2 for #8 Loan reminders**

   - #12 Due-date email — `DONE` — PR #31, draft
   - #15 Reminder settings page — `NEEDS_CONTEXT` — should snoozing be per loan or per member?

   Next: answer #15's question; once its PR is open and you say go, both merge and batch 2 (#19) starts.
5. **Gate.** The next batch starts once every issue of this one has its work merged into the default branch, checked on the code host (a merged PR or commits carrying its reference). When the user says go, ship each of the batch's open pull requests with [ship.md](ship.md). Until the gate opens, name what's missing and wait.
   - An issue that ended `NEEDS_CONTEXT` or `BLOCKED` keeps the gate shut; rerun its runner once the user answers or the blocker clears.
   - Review feedback or more work on an issue goes to its runner: its thread, or a fresh runner with the request as a decision.
   - If the user drops an issue, name the later issues it blocks; they wait for the user's call.

   Once the gate opens, collect again from step 1, and show the plan again only if it changed.
6. **Check the parent.** When every child of a parent is done (the goal's parent, or a nested parent found while expanding it, innermost first), check each of that parent's own criteria against the merged work, citing the PR or file:line, and report the verdict: all met, or each unmet criterion. Closing the parent, or filing what is still missing, is the user's call.

**Reply:** the plan, or the batch report: each issue with its status, pull request, and merge state, then the next batch and what it waits on.
