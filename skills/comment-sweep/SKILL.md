---
name: comment-sweep
description: Use when the user wants the comments in their branch, diff, or whole repository cleaned up or audited, such as "clean up the comments I added before review", "strip the AI slop", "remove the commented-out code", "sweep every comment in the repo", or "do these comments earn their place?".
compatibility: Needs git.
---

# Comment sweep

Comments rot: no compiler checks them, and generated code adds them by the dozen. The sweep removes every comment that does not earn its place, so the default verdict is **delete**. A comment survives only when it tells the reader something true they can't get from the code, its names and types, its tests, or git: the **why** behind something this code cannot change (a vendor bug, a platform or protocol rule), a rule that must hold, or a tool that reads it. Code that leans on a comment to make sense is the real problem; its fix is code (a rename, a type, an assertion, a test, a lint rule), so the sweep reports it as a **reshape target**.

## Steps

1. **Scope.** The default is **branch scope**: comments on lines the branch adds or changes since its merge-base with the default branch, or with the base the user names, counting staged, unstaged, and untracked work.

   ```sh
   git diff "$(git merge-base HEAD <base>)"   # committed, staged, and unstaged changes
   git ls-files --others --exclude-standard   # untracked files
   ```

   **Full scope**, every comment in the repo, is for when the user asks for it. Paths the user names narrow either scope. Generated, vendored, minified, lock, and migration files are **skipped**: list them and leave them byte-identical. Find every comment syntax each file holds (HTML, template, MDX, notebook code cells, shell, Docker, Terraform, TOML): a Python docstring is a comment; text inside a string, template literal, or regex is code. Then read the repo's rules on comments: AGENTS.md, CLAUDE.md, CONTRIBUTING.md, and lint rules that require docs (eslint jsdoc/require-jsdoc, Rust missing_docs, revive exported, ruff or pydocstyle D rules, detekt UndocumentedPublic\*). Done when you hold every in-scope comment and the repo's doc rules.

2. **Judge** each comment against the verdicts below: delete, trim, or keep, with a reason. Investigate a **guard** before judging it: read its callers and its history (`git log -L`). Done when every in-scope comment has a verdict and a reason, and every guard verdict names the evidence that settled it (a caller, a commit, a version).

3. **Edit** comments only. Delete a comment whole: its markers, its line when nothing else is on it, and the blank line its removal doubles. Trim by cutting, keeping the original words. Fix spacing by hand, on touched lines only. In branch scope, comments the branch didn't touch stay byte-identical, even in files it touched. Done when every verdict is applied.

4. **Verify.** Read the full diff. Then run once, only what the repo already has set up: the doc-requiring linter when you deleted or trimmed docs, the tool that reads a suppression you removed, and the tests when a docstring with examples changed. A tool that needs installing first is reported as not run, with its command. A failure on lines the sweep didn't touch predates it: name it and move on. Done when every changed line is a judged comment edit, strings, kept directives, out-of-scope comments, and skipped files are byte-identical, and each check that applies has run or is reported as not run.

5. **Report** as shown below, then offer the code-side work: reshape targets, encodings for guards, ADRs, and issues for untracked TODOs. Make only what the user picks, each as its own change apart from the sweep, deleting the comment in the same change that makes it unnecessary.

## Verdicts

- **Directive**: a comment a tool reads. Lint and type suppressions (eslint-disable, @ts-expect-error, noqa, type: ignore, swiftlint:, ktlint-disable), build tags and pragmas, `SAFETY:`, licence, copyright, SPDX, and attribution for copied code, @generated, Deprecated:, doctests and doc examples, and docstrings read at runtime (CLI help, OpenAPI). Keep. A suppression goes only when its own tool proves it unused.
- **Contract**: a doc comment a repo rule requires, or a public API's inputs, errors, units, invariants, or thread-safety. Keep, trimmed to the contract. A doc that only restates the signature is trimmed when a rule requires it, deleted otherwise.
- **Mismatch**: a false or stale comment. Delete it or cut its false part, and report it: the code may be the bug.
- **Noise**: narration of what the code does or how, restated signatures, history (changelog lines, "fixed X", "now uses Y", "as requested", author and date), commented-out code, banners and dividers, empty doc stubs. Delete; git keeps history and old code.
- **Debt**: TODO, FIXME, HACK, XXX, "temporary", "workaround until…". Done in the code: delete. Linked to an open issue: keep. Open with no issue: keep, and report as **untracked**. Open debt leaves only with the code that pays it.
- **Guard**: IMPORTANT, do not remove, order matters, keep in sync with, any workaround. Obsolete: delete. True with nothing enforcing it: keep, and report as a reshape target with the cheapest encoding (a test, assertion, type, annotation, or lint rule). A workaround for an upstream bug that the pinned version already fixes: the workaround code is the reshape target.
- **Reshape target**: a comment whose meaning a name or type could carry (`timeout // ms` → `timeoutMs`). Keep it until the code changes, and report it: deleting it first loses the knowledge while the surprise stays.
- **Why**: a local reason (a foreign constraint, an ordering or concurrency assumption, a performance reason, an evidence link). Keep, trimmed to the part that earns its place. A long why that records a decision spanning several modules, or options weighed and rejected, is an **ADR candidate**: keep it, and report it for an architecture decision record in the repo's decision log, with a one-line pointer left at the code site.
- **Unverified**: a verdict you can't settle. Noise goes, since git restores it cheaply; a guard or why stays, reported with what you checked.

## Report

Give each section that has entries, in this order:

**Scope:** branch `feat/retry` since `a1b2c3d`, 9 files, 40 comments: 27 deleted, 5 trimmed, 8 kept.

- **Deleted:** 18 narration, 6 history, 3 done TODOs; guard "keep in sync with lexer" at `src/parser.ts:40`, obsolete since `d4e5f6a` merged the two tables.
- **Kept:** 4 directives, 2 contracts; why at `src/upload.ts:12`, the storage API rejects parts under 5 MB.
- **Trimmed:** 5 doc comments cut to their contract.
- **Mismatches:** `src/cache.ts:88` says entries expire after an hour; the code uses 10 minutes.
- **Reshape targets:** `src/http.ts:30`, `timeout`: rename to `timeoutMs`.
- **Untracked TODOs:** `src/sync.ts:51`, "retry on 429".
- **ADR candidates:** `src/queue.ts:5`, why jobs go through the database instead of a broker.
- **Unverified:** `src/boot.ts:9`, "order matters"; callers and `git log -L` don't show why.
- **Skipped:** `package-lock.json`, `dist/`.
- **Verification:** `npx eslint src` passed.
