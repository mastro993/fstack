---
name: implement
description: Use when writing or changing code, such as adding a feature, fixing a bug, changing a business rule, refactoring or simplifying a module, replacing an internal API and migrating its callers, or another skill's handoff of a code change.
compatibility: Needs git and the project's own test, typecheck, lint, and build tooling. Follows the tdd, code-review, and verify skills from the same plugin, and starts a fresh subagent for the review when the harness has one.
---

# Implement

Take a code change from request to a reviewed commit on its branch: ground, build test-first, verify, commit, have a fresh reviewer check the work and fix what it finds, then check it on the real app.

When another skill called this one, its rules win wherever the two differ: scope, tests, commits, review, verification, stop rules, and the reply.

## 1. Ground

Read the code the change touches and its callers.

On the default branch with a clean tree, create a branch named the way the repo names them. In a checkout holding work unrelated to this change, or with other agents working in the same repository at once, set up an isolated workspace instead: a worktree of its own off the up-to-date default branch, set up, with the checks below run in it.

Run the project's existing checks once (its test, typecheck, lint, and build scripts or CI steps): this is the **baseline**, and it records every check already failing. Report a kind of check the project lacks as not run, and work with the checks it has; never install one for the occasion.

When the change would break something outside the repo relies on (a public API, a CLI, a schema or file format another program reads), ask before building: the options, the cost of each, your recommendation first. With no one to answer, keep outside callers working and say so.

Note the SHA of HEAD: the **base** the review starts from.

Done when you know every caller of what changes, the baseline and base are recorded, and you are on a working branch.

## 2. Build

Follow the tdd skill for every behavior change: a feature, a fix, a changed rule. This skill commits, so a fix gets tdd's red commit before the fix is built. Refactors keep every observable result; a test that breaks while behavior holds was pinned to internals, so rewrite it through the public interface and report it.

Work in **thin slices**, one thing at a time, the project building after each. After each slice, run typecheck and the one test file that covers it. Propagate every reference to what changed: call sites, docs, the README, examples. An improvement you notice outside the request goes to Follow-ups, with that code left as it is.

When the same failure survives two different attempts (an attempt is one hypothesis changed and run), stop and report the error, each attempt, and your best hypothesis.

Done when every behavior in the request has a passing test, or the passing runnable check tdd chose in its place, every reference is propagated, and the full suite has run on the result.

## 3. Verify and commit

Rerun every baseline check on the final tree; a run from before the last edit doesn't count. When a changed job or script has no user surface and no check exercises it, run it once. Every claim in the reply rests on output seen in this step. Then commit the rest of your changes to the current branch.

Done when every check matches or beats the baseline and `git status` shows none of your changes left uncommitted.

## 4. Review

Start a fresh subagent that didn't write the code, and brief it to follow the code-review skill on `<base>..HEAD`, with the user's request quoted as the requirements. Give it SHAs and paths only; this conversation and your reasoning stay with you, so the reviewer doesn't share your blind spots. Without subagents, follow the code-review skill yourself and say in the reply that the review wasn't independent.

Act on each finding:

- **Confirmed and in scope**: fix it, a bug fix starting with its failing test and red commit. Commit the fixes on top and rerun the checks as in step 3.
- **One you disagree with**: decline it, with the reason.
- **Outside the request**: add it to Follow-ups.

Done when every finding is fixed, declined with a reason, or listed as a follow-up.

## 5. Verify on the real app

When the change alters something a user touches (a UI, a CLI command, an API), follow the verify skill on `<base>..HEAD`, with the user's request quoted as "done". Its verdict and evidence go into this skill's report, in place of verify's own reply.

- **Not verified**: a bug in the change. Fix it like a confirmed review finding, starting with its failing test and red commit, and commit the fix. Rerun the checks as in step 3, and verify again.
- **Inconclusive**: report the criterion with its prerequisite.

A change with no user surface skips this step, and the report says so.

Done when every criterion is verified or reported inconclusive with its prerequisite, or the change has no user surface. Stop at the committed branch: pushing, opening a pull request, and merging are the user's call.

## Report

Report what changed, with the branch and its commits; the checks against the baseline; for each fix, the run where its test failed before the fix (the command and its failing line) and the run where it passed after; each review finding and what became of it; verify's verdict, with each criterion's result and evidence, or that the change has no user surface; the decisions you made; and the follow-ups.
