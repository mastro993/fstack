# Build a feature

**You own the spec and the finished branch.** Each skill below runs once: a step a called skill already ran inside its own work is done.

1. **Brief.** Run [**clarify**](../../clarify/SKILL.md) on the request. A user who hands over a written spec skips to step 3 with it. Done when the goal and done-check are agreed and the request is sized: a small change (one or two files, an obvious approach) goes to step 6, anything bigger to step 2.

2. **Spec.** Shape it with [**feature-design**](../../feature-design/SKILL.md), handing it the request and the agreed goal, unless clarify already handed it over. feature-design runs how, design, and spec-review inside its own steps, so steps 3 to 5 are done. Its closing handoff starts the build: issues it files end the run as step 6's issues path does, and a session it starts on implement is step 6's implement run. Done when the spec and its ADRs are committed and every review finding is fixed or answered by the user.

3. **Review the spec** handed over in step 1 with [**spec-review**](../../spec-review/SKILL.md). Done when every finding is fixed in the spec or answered by the user.

4. **Map** the code the spec touches with [**how**](../../how/SKILL.md). Done when every system the spec touches is on the map with `file:line`.

5. **Design** with [**design**](../../design/SKILL.md), handing it the spec and how's map as its trace. Done when design's decision and its ADR are in hand.

6. **Build.**
   - A one- or two-file change with an obvious approach: [**implement**](../../implement/SKILL.md), handed the goal, the done-check or the spec's acceptance checks, and design's decision when there is one.
   - Anything bigger: [**create-issues**](../../create-issues/SKILL.md), with the spec, its ADRs, and design's decision as the contract. The run ends once the issues are filed, and chef routes them next.

   Done when implement reports a committed, reviewed branch, or every issue create-issues planned is filed.

7. **Review against the spec**, when the build has one; implement's own review already covered a build from the agreed goal alone. The spec needs its own check ([prove-it-works.md](../references/prove-it-works.md)): start a fresh subagent that follows [**code-review**](../../code-review/SKILL.md) on the branch against its base, with the spec as its spec file. Hand the findings to [**receiving-code-review**](../../receiving-code-review/SKILL.md), and each fix it accepts to **implement**. Done when every finding is fixed, declined with a reason, or listed as a follow-up.

8. **Clean up.** Run [**comment-sweep**](../../comment-sweep/SKILL.md), then [**deslop**](../../deslop/SKILL.md), on the branch. Both leave their edits uncommitted; commit them once the build's checks still pass. Done when the tree is clean and those checks match the build's last run.

9. **Pull request.** When the task asks for one, open it with [**pr-open**](../../pr-open/SKILL.md); otherwise the work ends at the branch. Done when the PR link is in hand, or the branch is the hand-off.

**Reply:** what was built, with the branch and its commits; what was chosen and why, with each ADR's path; and the open decisions: assumptions, findings left to the user, and follow-ups. When the run ended at filed issues: each issue's link and title in create-issues' order, the spec and each ADR's path, and the open decisions.
