# Owners: one agent per pull request

How a recipe that produces several pull requests runs them. Each pull request belongs to one **owner**, a fresh BUILD agent that builds it and carries it until the run ends. You keep the plan and the verdicts.

- **The owner's kickoff** adds to what Kickoff in [SKILL.md](../SKILL.md) asks:
  - its pull request alone, on its own branch and worktree, as [**workspace**](../../workspace/SKILL.md)'s Parallel agents section says, with its base and the recipe for its work;
  - the plan's done-checks as files to leave alone;
  - a draft pull request through [**pr-open**](../../pr-open/SKILL.md), pushed after every step that holds;
  - the run's logbook and its own `--session` label, such as `owner-#21`, for decisions and for each wait before it starts;
  - where it stops: up to date with its base, its done-check passing on the pushed head, the pull request's checks green. At a limit, or with everything left waiting on the user, it pauses its own branch as [**handoff**](../../handoff/SKILL.md) says and reports. Ending the run and removing worktrees stay yours.
- **Verified, then ready.** Check the owner's result in the repository, not in its report. Then a fresh REVIEW agent that wrote none of it runs [**verify**](../../verify/SKILL.md) on the pull request's head and records the verdict in the logbook, with `--phase verify <PR>`. Verified makes it ready for review. The verdict holds for that head only, so turn the pull request back to draft (`gh pr ready <n> --undo`) before pushing a change to it. Two pushes keep the verdict: a rebase that leaves the pull request's `git patch-id` unchanged, and a change of wording alone. Every new head still needs its own green checks.
- **What blocks a pull request** is a problem someone can show at its head: a bug a user would hit, a failed check, a doc it made wrong. One its base already has doesn't block it, unless the pull request copies it or newly reaches it. The rest are follow-ups. A check it loosens needs your own agreement with the reason; one it disables comes back.
- **In a stack**, the history stays linear. When a lower pull request changes, the owners above rebase their own branches onto it, in order, and push with `--force-with-lease`; the update never comes as a merge commit.
- **Work that comes back** (a failed verdict, review feedback, a moved base) goes to the pull request's owner while it can be reached, else to a fresh one with the original kickoff and the finding.
- **Waiting** is on events, as [**pr-babysit**](../../pr-babysit/SKILL.md)'s Watching section does. **Once an hour**, look at what each owner changed: commits, pushes, its pull request, its logbook entries. Its own word doesn't count. No change twice in a row, with no logged wait whose event is still to come, means it is **stuck**: stop it and start a fresh one on its pushed branch.
- **Once ready, a pull request is babysat** with **pr-babysit** until the user merges it or says stop, and what the watch finds goes to its owner. On stop, every owner stops writing at once and reports where it stands.
- **"Carry on"** after a crash or a stop rebuilds the state from the pull requests, the pushed branches, and the logbook. One that is merged, or verified at its head, is done; every other gets a fresh owner on its branch.
- **At the end**, remove the run's worktrees as [workspace's cleanup](../../workspace/references/cleanup.md) step 3 says, without `--force`. The goal confirmed them; the reply names any it refuses.
