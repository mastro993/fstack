# Refactor

Done when all of this is true:

- **The structure is simpler**: branches, layers, or impossible states are gone, and every part that stayed left the code easier to read. A target that can't be undone or has no precedent in the code came from [**design**](../../design/SKILL.md).
- **Behavior held.** A pin (a test, snapshot, or old-versus-new comparison that runs the code you touch) was committed before any structure moved, and passes unchanged at the end. A typecheck isn't a pin. When a user touches what moved, [**verify**](../../verify/SKILL.md) also compared the final branch with its base.
- **The history separates the moves**, on a branch built with [**implement**](../../implement/SKILL.md) with the pin as its done-check: deletions are in their own commit before the reshape.
- **Nothing still uses an old name**, in strings and docs too.
- **No behavior change is mixed in.** A bug or missing feature found on the way is a follow-up in the reply.
- **The final code has had its review**, as implement says.

**Ends early** when the user asked for issues: they are filed with [**create-issues**](../../create-issues/SKILL.md), the pin as an acceptance criterion of each, and nothing is built.

**Reply:** the structure that changed, the pin it held against, what got simpler, what was reverted, and the follow-ups.
