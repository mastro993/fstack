# Implement several issues

For a list of issues, or a parent (an epic, a tracking issue, a whole plan file) with its sub-issues. Ends with every issue implemented in its own pull request, ready for review and babysat, and the pull requests that belong together linked as **GitHub stacks**. An issue that can't get there is named with what it waits on. The user merges.

You own the plan, the stacks, and the check on every result. Each issue belongs to one owner agent: read [pr-owners.md](../references/pr-owners.md) before you start the first.

- **Collect.** A parent stands for its open children, recursively. Record each issue's State, Blockers, and Footprint as [trackers.md](../../status/references/trackers.md#record-an-issue) says; the tracker is the state, read again on every run. An issue with an open pull request keeps it. With neither a tracker nor a plan file, offer to file the issues with [**create-issues**](../../create-issues/SKILL.md) first.
- **Shape the stacks.** One issue is one pull request.
  - The sub-issues of one parent form **one stack**, blockers at the bottom, then the tracker's order.
  - Issues outside a parent share a stack when one blocks another or both change the same files or state. Issues with nothing in common stay separate pull requests off the default branch.
  - A stack is a single line, each pull request based on the one below it.
- **Show the plan and carry on**: each stack from the bottom up, each issue with why it sits there, what is already done, and what waits on something outside. Stop there only when the user asked to see the plan first.
- **Build each stack from the bottom up.** An issue starts once the owner below it has finished, so it starts from code that holds. Separate stacks run side by side.
- **Each owner implements one issue** with the recipe chef routes for a single issue, with the branch below as its base. Its report ends with that recipe's STATUS line; `DONE` is what you check and have verified next.
- **Questions** from every stopped owner go to the user in one round, and the answers go back as decisions. Meanwhile an issue that waits leaves its place in the stack: the ones that don't depend on it go on without it, and the ones that do wait with it.
- **Check the parent** at the top of its stack once every child is in: each of its own criteria **met**, citing the pull request or `file:line`, or a **gap**. Closing the parent and filing the gaps are the user's call.

**Reply:** each stack from the bottom up, one line per issue with its pull request, STATUS, and verdict; the parent's criteria; the questions and what each one holds up; the follow-ups; and the order to merge in. For example:

**#8 Loan reminders**: 2 of 3 ready for review, one stack

1. #12 Due-date email, PR #31: `DONE`, verified
2. #15 Reminder settings page, PR #32, on top of #31: `DONE`, verified

Waiting: #19 Weekly digest, `NEEDS_CONTEXT`: which day should it go out?

Parent: 2 of 3 criteria met; "a member gets one digest a week" waits on #19.

Merge from the bottom, or merge #32 to land both.
