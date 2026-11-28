# Feature

A rough idea taken to a spec, then to issues, then to code.

1. **Shape** it with feature-design, through its closing question. Within its steps, a screen whose look is open goes to ux-brainstorm, a shared component system to design-system, and module or service boundaries to domain-driven-design, each for that part alone. The user's answer to the closing question picks what follows: issues (step 2), a build (step 3), or both in that order.
2. **File issues** with create-issues. The spec is the contract and its slices are a proposed split; create-issues shows its plan and files only after the user's yes.
3. **Build** in fresh sessions, since this conversation holds every option the spec rejected. One issue gets a session running [build.md](build.md) on it; several get one session running [epic.md](epic.md) on them, which batches them by their blockers. With no issues, a session runs build.md on the spec's first slice.

**Reply:** the spec and ADR paths, the issue links in build order, and the sessions started, or the prompt to paste where the harness can't start one.
