# Build a feature

Ends with the capability working on a branch, checked against what was asked and reviewed.

- **Product decisions belong to the user.** Ask the few that only they can answer; with no one to answer, take the option that best gives the feature's users what the request is for, and list it as an assumption in the reply; one that can't be undone waits for the user. Written rules stay as they are for the cases they were written for; where the feature is a case they didn't foresee, write its own rule beside them and mark it as not yet agreed. That is enough for a feature one session can build: write no spec or ADR for it unless the user or the project asks for one, or **design** records a decision below.
- **A feature too big or too open for that** is shaped first with [**feature-design**](../../feature-design/SKILL.md), which also settles the technical design and has the spec reviewed. A spec the user hands over gets [**spec-review**](../../spec-review/SKILL.md) before you build.
- **Technical decisions are yours.** Use [**design**](../../design/SKILL.md) when one can't be undone or has no precedent in the code.
- **Build** with [**implement**](../../implement/SKILL.md), handing it the acceptance checks and the spec's path. A spec's slices go in its order, on one branch, reviewed once at the end.
- When the user asked for issues, file them with [**create-issues**](../../create-issues/SKILL.md) from the spec and its ADRs. The run ends there.

**Reply:** what was built, with the branch; what was chosen and why, with each ADR's path; and the open decisions.
