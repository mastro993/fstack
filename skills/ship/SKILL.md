---
name: ship
description: Use when the user asks to ship finished work, from its review to a pull request watched until it merges.
compatibility: Needs git and the gh CLI (authenticated). Uses the code-review, verify, pr-open, and pr-babysit skills from the same plugin.
---

# Ship

**Goal:** a pull request you are convinced is ready for review, then watched until the user merges it.

Before step 1, add every step to your to-do tool, or list them in a message when you have none, each with this skill's name, its number, and the skills it names: `ship 4: push and open the pull request, load the pr-open skill`. Close an item only once the skills it needed were loaded. After the context is compacted, load this skill again before the next item.

A calling skill's rules win over these.

1. Commit only the files of this change, on its own branch. With no remote to push to, stop there and say so.
2. Unless the calling skill already reviewed the change, run the **code-review** skill, fix what holds, commit the fixes, and rerun the project's checks and the caller's done-check.
3. Run the **verify** skill when users touch what changed and nobody has shown this commit working.
4. Push, and open it with the **pr-open** skill, or keep the description of the pull request it already has: ready when the checks pass and nothing is left to change, a draft until then. A draft the user asked for stays one.
5. Once ready, start the **pr-babysit** skill, with review rounds when the user asked to get it merged.

**Reply:** the link, what review and verify found, and what is left to the user. For a draft, what is missing.
