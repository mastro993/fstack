# Handoff

Follow the part for the user's pick, once they have made it.

Other fstack skills this file names live at `../../<name>/SKILL.md` from this file; load them from there.

## Build here

Follow the implement skill, with the spec as its spec file, the brief's goal, and the spec's acceptance checks as the done-check. Build from the commit that holds the docs, one slice at a time in the spec's order. Done when implement reports a committed, reviewed branch.

## New session

Start a new session with the harness's own means (a new thread, session, or background agent). Without one, give the user a prompt to paste. The prompt names the spec and the ADRs, and says to follow the implement skill to build the spec's slices in order, as decided.

A new session sees only what is on disk in its checkout: start it in this checkout, or in one that has the commit.

Done when the new session is running, or the user holds the prompt.

## Issues

Follow the create-issues skill to open issues for the spec. The contract is the spec, with its ADRs, glossary, and prototypes; its slices are a proposed split, and its numbered decisions and acceptance checks are the requirements. Once they are filed, the reply says how to build them: with chef (`/chef implement #<n>`), here or in a new session.

Done when the issues are filed, or their plan waits on the user's yes.
