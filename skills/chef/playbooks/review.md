# Review

Feedback on a pull request checked, fixed where it holds up, answered, reviewed again until clean, and watched until the pull request is ready to merge.

1. **Get a review** with code-review, in a fresh subagent as [SKILL.md](../SKILL.md) step 4 says, when the user wants one and the pull request has none yet. It posts on the pull request only when the user asked for that.
2. **Work through the feedback** with receiving-code-review in pipeline mode: picking this route is the user's ask for the whole loop. Every comment and finding gets one verdict, the accepted ones go to a fixer as one fix queue, and each thread gets its reply. Add to the fixer's brief that it shapes its changes with implement. Needs-human items go to the user.
3. **Review until clean** once the fixes are pushed, as SKILL.md step 4 says: each round reviews the pull request's new head in a fresh subagent, and its fixes are pushed to the pull request.
4. **Watch** the pull request with pr-babysit until it is ready to merge. Merging waits for the user's ask; with it, continue with [ship.md](ship.md) from step 3.

**Reply:** the verdict counts, each fix with its commit, what each review round found, the replies posted, what waits on the user, and where the pull request stands.
