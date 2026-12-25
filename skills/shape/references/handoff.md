# Handoff

Follow the part for the user's pick. Other fstack skills live at `../../<name>/SKILL.md` from this file.

## Build here

From the commit that holds the docs, one slice at a time in the spec's order:

1. **Build** each slice in a fresh BUILD agent. Its brief opens with the goal, then gives the absolute path of the implement skill, the spec as its spec file, the slice and its acceptance checks as the done-check, and the branch: the first slice creates it, the others build on it. It follows implement up to its commit and reports the commits, the checks against the baseline, the done-check's output, and any proposed domain doc changes. On a failing check, start a fresh one with the same brief and that report.
2. **Review** the whole branch after the last slice, as implement's step 7 says, from this session. Findings that hold go to one BUILD agent.

Without subagents, follow the implement skill here for each slice.

**Reply:** the branch, each slice's commits and done-check output, the review findings you declined, and the proposed domain doc changes.

## New session

Start a new session with the harness's own means, in this checkout or one that has the commit; without one, give the user a prompt to paste. The prompt names the spec and the ADRs, and says to follow the implement skill to build the spec's slices in order, as decided.

## Issues

Follow the create-issues skill. The contract is the spec, with its ADRs, glossary, and prototypes; its slices are a proposed split, and its numbered decisions and acceptance checks are the requirements. Once they are filed, the reply says how to build them: with chef (`/chef implement #<n>`), here or in a new session.
