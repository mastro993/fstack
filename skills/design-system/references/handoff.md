# Handoff

For **Both**, do Plan, then Issues. Every pick ends with [Building in a new session](#building-in-a-new-session). The project's own locations and formats win.

Other fstack skills live at `../../<name>/SKILL.md` from this file.

## First, for every pick

Commit `DESIGN.md` and every approved spec change, on a branch unless the user says otherwise.

## Plan

1. Write `docs/design-system/plan.md`, in the plan format of [formats.md](formats.md#plan-docsdesign-systemplanmd): the catalog with a tier for every component, every opportunity with its call sites, and the slices in order with their checks and dependencies.
2. Update every page under `docs/` the plan makes wrong, and link the plan from the docs index when there is one.
3. Commit the plan with the spec.

## Issues

Follow the create-issues skill. The contract is `DESIGN.md` and the plan, or the confirmed system when the user picked Issues alone; its slices are a proposed split, in build order (tokens, atoms, molecules, organisms). Each issue also carries the components and call sites of [formats.md](formats.md#issue).

## Building in a new session

Ask whether to start building now. On yes, start a new session with the harness's own means, in this checkout or one that has the commit; without one, give the user a prompt to paste. The prompt names the plan or the issues, `DESIGN.md`, and the first slice, and says:

- build the issues with chef (`/chef implement #<n>`, or every issue at once), or follow the implement skill for the plan's slices, one at a time in order, keeping the app working after each;
- write the module README from the plan's outline in the first slice, and add each component to its catalog as it lands;
- ask before adding any dependency, or before changing a spec file beyond what the plan approved.
