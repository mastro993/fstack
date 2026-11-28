# Merging

Follow this when the user asked to merge, ship, or land the PR: get it merged through every gate the repo has, once the automated reviewers have nothing new to say. That ask is their explicit, standing go-ahead: once the check below holds, run `gh pr merge` yourself in that same turn and report the result. The review rounds and the merge run inside the babysit loop: wait, act, and re-arm as SKILL.md says.

A draft leaves draft first: `gh pr ready <n>`.

## Review rounds

A **round** is one review of the current head from each automated reviewer on the repo. A round is **clean** when none of those reviews raises a new finding you change code for: a new thread, `CHANGES_REQUESTED`, or an actionable item in a review or summary body. A finding you answered without a code change, because the bot was wrong, keeps the round clean.

1. **Find the reviewers**: bots that reviewed or commented on this PR or recent ones, and bots whose config or workflow is in the repo. [review-bots.md](review-bots.md) has, per common bot, its trigger, whether it re-reviews each push on its own, and what clean looks like; for an unlisted bot, its earlier comments show the trigger.
2. **Get a review of the current head from each.** Bots that review on open or push need nothing from you but a few minutes' wait; ask the others once per head with their trigger. If a bot hasn't answered 15 minutes after it should have, ask once more, then leave it out of the round and tell the user.
3. **Handle the findings** as SKILL.md's Acting section says. A finding that holds on lines the PR changed belongs to this PR, even when the problem predates it: fix it in this round. When a bot answers your reply with nothing new (a thanks), resolve its thread; unlike a human, the bot never will:
   ```bash
   gh api graphql -f query='mutation($id: ID!) { resolveReviewThread(input: {threadId: $id}) { thread { isResolved } } }' -f id=<thread id>
   ```
4. **Repeat** for the new head. Count the rounds whose findings you pushed fixes for. If the review after your third round of fixes still raises a new finding, stop: tell the user what is still being raised and that three rounds already ran, and ask whether to fix and continue, merge as is, or stop. Reviewers can produce new nits forever; the user decides when it's enough.

With no automated reviewer on the repo, the gate is CI plus the reviews the repo requires.

## Merge

Merge when both hold for the same head:

- `pr_watch.py snapshot` prints `READY: yes`. On a repo with no CI at all, set aside its `no checks reported yet` blocker;
- the latest round on that head is clean, with no bot review still pending on it.

Use squash when the repo allows it, otherwise the method it does allow (merge commit over rebase if both): `gh repo view --json squashMergeAllowed,mergeCommitAllowed,rebaseMergeAllowed`. Pin the merge to the head you checked, by its full SHA from `gh pr view <n> --json headRefOid -q .headRefOid`, so a push that lands in between stops it:

```bash
gh pr merge <n> --squash --match-head-commit <full head sha>
```

If GitHub refuses, read why. For a merge queue or a pending requirement, add `--auto` and keep watching until it lands; auto-merge would also take a later push before its round ran, so `gh pr merge <n> --disable-auto` before pushing again and re-enable once the gate holds on the new head. For a required approval or check you can't satisfy, tell the user what's blocking and keep waiting. Merge through the repo's rules, never around them with `--admin`.

The merge ends the babysit: finish as SKILL.md's Finishing section says.
