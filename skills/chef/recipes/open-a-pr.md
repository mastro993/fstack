# Open a PR

Done when all of this is true:

- **The branch holds the whole change and nothing else**, named the repo's way. Ask when it's unclear which files belong. Unrelated changes stay in the tree, and the reply mentions them.
- **The PR's code was cleaned up, then reviewed**, in that order so the review saw the final code, before the PR opened. A branch implement built this session already has both. Any other gets [**deslop**](../../deslop/SKILL.md) when Cleanup in [SKILL.md](../SKILL.md) calls for it, then [**code-review**](../../code-review/SKILL.md) on `<base>...<head commit ID>`, with what holds fixed.
- **What a user touches** (a UI, a CLI, an API) **was verified** with [**verify**](../../verify/SKILL.md) before the PR opened. Inconclusive is not a pass: what it couldn't check is in the PR's Verification section.
- **The PR is open**, through [**pr-open**](../../pr-open/SKILL.md) with the goal, the base, the issues it resolves, and the evidence. It is ready for review unless the user asked for a draft, or it was already a draft and only got new work.
- **[pr-babysit](../../pr-babysit/SKILL.md) is watching it** in the background, without waiting to be asked, until the PR is merged or closed or the user says stop. It runs review rounds when the user asked to ship or merge.

A PR that is already open and only has to ship keeps its content as its author left it: only the last two apply, and it is marked ready.

**Ends early**, with no PR, when verify says not verified and implement can't fix it.

**Reply**, once the watch is running: the PR's link and title, what review and verify found, and what is left to the user. When another recipe built the branch in this run, its reply comes with it.
