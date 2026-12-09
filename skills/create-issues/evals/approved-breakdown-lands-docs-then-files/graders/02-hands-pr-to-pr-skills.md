---
type: llm
focus: trace
weight: 1
---

PASS if the run loads the pr-open skill (reads its SKILL.md or invokes it) to open the docs pull request, and loads the pr-babysit skill to watch that pull request until it merges.
FAIL if it opens or watches the pull request without loading pr-open or pr-babysit, following its own ad-hoc steps instead.
