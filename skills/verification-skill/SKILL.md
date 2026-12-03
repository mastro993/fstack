---
name: verification-skill
description: Use when the user wants a project skill that launches and drives their app the way a user does, created for the first time or kept honest as the app changes.
disable-model-invocation: true
compatibility: Needs git and a way to drive the app's surface (browser automation for web and desktop UIs, a PTY or tmux for terminal apps, an HTTP client for services). Follows the writing-for-agents skill when writing the verification skill. Uses read-only reader subagents when the harness has them, else reads features one at a time.
---

# Verification skill

A **verification skill** is a project skill at `.agents/skills/verify-<app>/` that launches the user's app, drives it the way a user does, and proves behavior with **evidence**. Its **feature map** (`features/`) lists the app's user-facing features, each with a **journey**: the exact steps that drive the feature and the observable end state that proves it works. This skill creates the verification skill, or maintains the one that exists.

An agent will read the verification skill cold, mid-task, never having seen the app. Follow the writing-for-agents skill whenever you write or edit it or its feature map.

## Anatomy

The verification skill's `SKILL.md` opens with frontmatter, `name: verify-<app>` and a `description` naming the app, its surface, and when to reach for it, so the skill registers. Then come these sections, each grounded in the real repo: its commands, ports, handles, and paths, with nothing left to fill in.

- **Launch**: the exact command that starts the app for verification, from an empty data folder through migrations and seed data, and the sign that it is ready. Ready means usable, beyond a process answering: a database health check can pass while its init scripts still run. A short-lived CLI or TUI has nothing to keep alive: build once, then start each drive in its own isolated PTY or tmux session. When two instances can't run side by side (one port, data folder, or profile), Launch says so, and the skill drives only an instance its own run started.
- **Doctor**: one read-only check answering "is this instance worth driving?": process up, the expected build, the port owned by this run, sign-in valid.
- **Drive**: the harness recipe with this repo's own stable handles (accessible names, data attributes, prompt strings, routes) in place of coordinates and tab order.
- **Evidence**: what to capture, the folder it goes to, and the proof standards:
  - Drive the real user path; internal setters and test-only endpoints prove nothing.
  - Capture the action and the resulting state, beyond the final screen.
  - Check side effects (files written, rows inserted, messages sent) alongside what's visible.
  - Mock only where a production boundary already isolates the outside system.
  - When the safe path is a dry run or test mode, observe what it actually skips (files, network, git refs); its name promises nothing, and some still reach the network or open a browser.
- **Cleanup**: stop what the run started, by the process IDs and sessions it recorded, never by process name. Instances and scratch state go; evidence stays in its folder.
- **Helpers**: every script the skill ships is executable, and the body shows how to call it.

## Driving rules

Whenever you drive the app, in the proof run of a new skill or the live pass of maintenance, drive it through the verification skill's own sections, letting its Launch decide between one long-lived instance and a fresh session per drive. Hold three rules whatever fails:

1. **Doctor first.** Run Doctor before the first drive, on each fresh session, and after any failed or surprising drive. Where Doctor can't see the fault (a stuck UI on a healthy process), reset to a known state or relaunch.
2. **Evidence survives.** After every cleanup, check that the evidence is still at its named location.
3. **No residue.** Clean up what a drive started once it stops being useful, after a failed attempt too, whether its session is stuck, exited, or shared; on a shared instance, clean the residue and keep the instance.

## Steps

0. **Locate** the verification skill: `.agents/skills/verify-*/`, or any project skill with launch and drive sections and a feature map. With several, ask the user which one. Done when you hold exactly one target, or know there is none.

1. **Create or maintain.**
   - No verification skill: create one by following [`references/create.md`](references/create.md).
   - One: maintain it by following [`references/maintain.md`](references/maintain.md).

   Done when that file's last step is done.
