# Build a feature

Ends with the capability working on a branch, checked against what was asked and reviewed.

1. **Settle what it does.** Product decisions belong to the user. When behavior its users would notice is still open, shape it with [**feature-design**](../../feature-design/SKILL.md), which also settles the technical design and has the spec reviewed. A small feature with an obvious reading needs no spec: list your assumptions and the acceptance checks. Done when every acceptance check is written and can fail.

2. **Review a spec the user handed over** with [**spec-review**](../../spec-review/SKILL.md). Skip this for a spec feature-design wrote, or with no spec. Done when every finding is fixed in the spec or answered by the user.

3. **Settle how it is built.** Technical decisions are yours. Use [**design**](../../design/SKILL.md) for each one that can't be undone or has no precedent in the code. Skip this when feature-design ran or no decision is of that kind. Done when each has its decision, with an ADR where design wrote one.

4. **File issues** with [**create-issues**](../../create-issues/SKILL.md), from the spec and its ADRs, only when the user asked for issues. Done when they are filed; the run ends there with the reply.

5. **Build** with [**implement**](../../implement/SKILL.md), leaving its Review section to step 7. Hand it the acceptance checks and the spec's path. A spec's slices go in its order, on one branch. Done when every acceptance check passes on the committed branch.

6. **Clean up** as Cleanup in [SKILL.md](../SKILL.md) says. Done when deslop's edits are committed, or you found no slop to name.

7. **Review** the whole branch once, as implement's Review section says, against the spec or the acceptance checks. Done when every finding is fixed or declined with a reason.

8. **Prove it.** Run the acceptance checks and the project's checks on the final commit; when steps 6 and 7 changed nothing, implement's last run counts. Done when the acceptance checks pass and the project's are no worse than before.

9. **Reply:** what was built, with the branch; what was chosen and why, with each ADR's path; and the open decisions. When the run ended at issues, their links in order in place of the branch.
