# Run several PRs

For planned work that lands in several pull requests while the user is away. Ends with every PR ready for review, verified at its current head, and babysat, or named with what it waits on. The user merges, also when the goal says "merged".

You own the plan and the check on every result. Each PR belongs to one **owner**, a fresh BUILD agent that builds it and carries it until the run ends.

- **Before the user leaves**, settle in one message the list of PRs, each with its own done-check, and the limits: time or budget, the actions allowed, when to give up.
- **Side by side or stacked.** A PR that needs nothing from another starts from trunk, and its owner works in parallel. One that builds on another's unmerged work is **stacked**: its base is that PR's branch, and the two are linked as a GitHub stack, bottom first: `gh api -X POST repos/<owner>/<repo>/stacks -F 'pull_requests[]=<bottom>' -F 'pull_requests[]=<next>'`, then `.../stacks/<number>/add` for each one above. When GitHub refuses, keep the bases and say so in the reply. PRs that change the same state without building on each other go in turn.
- **The owner's kickoff** adds to what Kickoff in [SKILL.md](../SKILL.md) asks:
  - its PR alone, on its own branch and worktree, as [**workspace**](../../workspace/SKILL.md)'s Parallel agents section says, with the recipe chef routes for it and its base;
  - the plan's done-checks as files to leave alone;
  - a draft PR through [**pr-open**](../../pr-open/SKILL.md), pushed after every step that holds;
  - the run's logbook and its own `--session` label, such as `owner-#21`, for decisions and for each wait before it starts;
  - where it stops: up to date with its base, its done-check passing on the pushed head, the PR's checks green. At a limit, or with everything left waiting on the user, it pauses its own branch as [**handoff**](../../handoff/SKILL.md) says and reports. Ending the run and removing worktrees stay yours.
- **Verified, then ready.** Check the owner's result in the repository, not in its report. Then a fresh REVIEW agent that wrote none of it runs [**verify**](../../verify/SKILL.md) on the PR's head and records the verdict in the logbook, with `--phase verify <PR>`. Verified makes the PR ready for review. The verdict holds for that head only, so turn the PR back to draft (`gh pr ready <n> --undo`) before pushing a change to it. Two pushes keep the verdict: a rebase that leaves the PR's `git patch-id` unchanged, and a change of wording alone. Every new head still needs its own green checks. A stack needs a linear history, so when a lower PR changes, the owners above rebase their own branches and push with `--force-with-lease`.
- **What blocks a PR** is a problem someone can show at its head: a bug a user would hit, a failed check, a doc the PR made wrong. One its base already has doesn't block it, unless the PR copies it or newly reaches it. The rest are follow-ups. A check the PR loosens needs your own agreement with the reason; one it disables comes back.
- **Work that comes back** (a failed verdict, review feedback, a moved base) goes to the PR's owner while it can be reached, else to a fresh one with the original kickoff and the finding.
- **Waiting** is on events, as [**pr-babysit**](../../pr-babysit/SKILL.md)'s Watching section does. **Once an hour**, look at what each owner changed: commits, pushes, its PR, its logbook entries. Its own word doesn't count. No change twice in a row, with no logged wait whose event is still to come, means it is **stuck**: stop it and start a fresh one on its pushed branch.
- **Once ready, a PR is babysat** with [**pr-babysit**](../../pr-babysit/SKILL.md) until the user merges it or says stop, and what the watch finds goes to its owner. On stop, every owner stops writing at once and reports where it stands.
- **"Carry on"** after a crash or a stop rebuilds the state from the PRs, the pushed branches, and the logbook. A merged PR, or one verified at its head, is done; every other gets a fresh owner on its branch.
- **At the end**, remove the run's worktrees as [workspace's cleanup](../../workspace/references/cleanup.md) step 3 says, without `--force`. The goal confirmed them.

**Reply:** the report from [**status**](../../status/SKILL.md), with the run's PRs as its whole scope: each PR with its link, its verdict, and its place in a stack; the decisions made for the user; and what waits on them. Name any worktree the cleanup refused.
