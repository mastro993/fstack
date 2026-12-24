# Refactor

Ends with a simpler structure on a branch and proof that behavior held. A bug or missing feature found on the way is a follow-up; the structural change ships first.

1. **Name the target.** It earns its place by deleting branches, layers, or impossible states. Use [**design**](../../design/SKILL.md) when it can't be undone or has no precedent in the code. Done when you can say what the new structure is and what it deletes.

2. **File issues** with [**create-issues**](../../create-issues/SKILL.md), only when the user asked for issues, with a pin of today's behavior as an acceptance criterion of each. Done when they are filed; the run ends there with the reply.

3. **Pin the behavior.** On the work's branch, a test, snapshot, or old-versus-new comparison runs the code you will touch and records what it does today. A typecheck isn't a pin. Skip writing one where existing tests already cover that behavior: they are the pin. Done when the pin passes and is committed, before any structure moves.

4. **Build** with [**implement**](../../implement/SKILL.md), leaving its Review section to step 7, with the pin as its done-check. Deletions go in their own commit before the reshape. After a rename, search strings and docs for the old name too. Done when the target is in place and the pin passes unchanged.

5. **Drop what didn't pay.** Revert any part that doesn't leave the code easier to read. Done when you can name the gain of every part that stays.

6. **Clean up** as Cleanup in [SKILL.md](../SKILL.md) says. Done when deslop's edits are committed, or you found no slop to name.

7. **Review** the branch as implement's Review section says. Done when every finding is fixed or declined with a reason.

8. **Prove it held.** Run the pin and the project's checks on the final commit; when steps 5 to 7 changed nothing, implement's last run counts. When a user touches what moved, also run [**verify**](../../verify/SKILL.md) on the final branch against its base. A failure goes back to step 4. Done when the pin passes, the checks are no worse than before, and you hold verify's verdict when it ran.

9. **Reply:** the structure that changed, the pin it held against, what got simpler, what was reverted, and the follow-ups. When the run ended at issues, their links in order.
