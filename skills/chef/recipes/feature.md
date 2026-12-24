# Build a feature

Done when all of this is true:

- **The user made the product decisions.** Behavior its users would notice and the request left open is settled through [**feature-design**](../../feature-design/SKILL.md), which also settles the technical design and has the spec reviewed. A spec the user handed over passed [**spec-review**](../../spec-review/SKILL.md) before the build. A small feature with an obvious reading needs neither, only its assumptions listed.
- **The technical decisions are made**, by you, with [**design**](../../design/SKILL.md) for each one that can't be undone or has no precedent in the code.
- **Every acceptance check passes** on one branch built with [**implement**](../../implement/SKILL.md). A spec's slices landed in its order.
- **The whole branch has had one review**, as implement says, against the spec or the acceptance checks.

**Ends early** when the user asked for issues: they are filed with [**create-issues**](../../create-issues/SKILL.md) from the spec and its ADRs, and nothing is built.

**Reply:** what was built, with the branch; what was chosen and why, with each ADR's path; and the open decisions.
