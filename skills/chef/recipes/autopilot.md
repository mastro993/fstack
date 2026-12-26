# Run several PRs

For planned work, not filed as issues, that lands in several pull requests while the user is away. Ends with every PR ready for review, verified at its current head, and babysat, or named with what it waits on. The user merges, also when the goal says "merged".

You own the plan and the check on every result. Each PR belongs to one owner agent: read [pr-owners.md](../references/pr-owners.md) before you start the first.

- **Before the user leaves**, settle in one message the list of PRs, each with its own done-check, and the limits: time or budget, the actions allowed, when to give up.
- **Side by side or stacked.** A PR that needs nothing from another starts from trunk, and its owner works in parallel. One that builds on another's unmerged work is **stacked** on it as a GitHub stack. PRs that change the same state without building on each other go in turn.
- **Each owner** follows the recipe chef routes for its PR.
- **Questions** follow Autonomy's Run until done in [SKILL.md](../SKILL.md).

**Reply:** the report from [**status**](../../status/SKILL.md), with the run's PRs as its whole scope: each PR with its link, its verdict, and its place in a stack; the decisions made for the user; and what waits on them.
