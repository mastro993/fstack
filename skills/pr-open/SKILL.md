---
name: pr-open
description: Open a pull request, or write its title and description, so a reviewer understands it in a minute.
compatibility: Needs git and the gh CLI (authenticated, new enough for `gh pr create --attach`). Captures previews with the harness's browser or preview tool, or an installed headless browser (playwright-cli, browser-use, Chrome). Writes the title, body, and commit messages with the technical-writing skill from the same plugin.
metadata:
  credits: "Adapted from Matt Pocock's pr skill: https://github.com/mattpocock/skills/blob/main/skills/engineering/pr/SKILL.md"
---

# PR open

Turn the branch into a PR a reviewer understands in a minute. The job ends when the PR is open, or, when the user asked only for the text, when the title and body are in the reply.

Other fstack skills this one names live at `../<name>/SKILL.md` from this file; load them from there.

Follow the technical-writing skill for the language of every title, body, and commit message you write. This skill sets their shape.

Open or update a PR only when the user has authorized it. For a text-only request, do not commit, push, or write to GitHub.

## 1. Read the change

- **Base**: the branch the user named, else the default (`gh repo view --json defaultBranchRef -q .defaultBranchRef.name`). Run `git fetch origin`. Check for an open PR with `gh pr view --json number,url,state,isDraft,title,body`.
- **Uncommitted work, when publishing**: on the base branch, move it to a new branch named the repo's way. Commit the files that belong to the change with conventional messages, asking when unclear; leave unrelated changes in the tree and mention them.
- **Diff**: `git log --format='%h %s%n%b' origin/<base>..HEAD` and the full `git diff origin/<base>...HEAD`. The PR describes this diff.
- **Issue**: named by the user, the branch (`fix/42-…`, `feat/PAY-118-…`), or a commit (`Closes #42`); tickets come only from these. `gh issue view <n> --json title,body,labels,comments` holds the why and, for a bug, the repro. A tracker ticket you can't read keeps its key; the why comes from the user and the commits.
- **Template**: `pull_request_template.md` (any case) or a `PULL_REQUEST_TEMPLATE/` folder, in `.github/`, the root, or `docs/`. With several, pick by change type and say which.
- **Title rules**: a PR-title lint in `.github/workflows/`, commitlint (`scope-enum`), CONTRIBUTING; scopes in use from `gh pr list --state merged --limit 15 --json title`.

## 2. Title

`<type>(<scope>): [<ticket>] <summary>`, Conventional Commits. A format the repo enforces wins; say which you followed.

- **Type**: `feat` adds behavior, `fix` corrects it, `refactor` keeps it; `perf`, `docs`, `test`, `build`, `ci`, `style`, `chore`, `revert` as usual. Breaking: `feat(api)!:`.
- **Scope**: one the repo lists or uses, else the module most of the diff touches; left out for changes across unrelated areas.
- **Ticket**, when the PR resolves one: `[#42]`, `[PAY-118]`, `[#42, #57]`.
- **Summary**: imperative, lowercase, ending without a period, whole title about 70 characters, naming the behavior a reader notices: `fix(auth): [#42] reject expired refresh tokens`.

## 3. Body

Use **Summary**, **Evidence**, and, only if needed, **Risk / rollout**, in that order. Skip the preamble. Before replying or publishing, count the new material: at most **120 words and 16 nonblank Markdown lines**, including headings, links, media rows, and sketches. Exclude untouched template text and tool-managed blocks. Cut repeated claims, file lists, and logs first. Exceed the budget only for required content or details that change a review, rollout, or rollback decision.

- **Issue line**, first unless the template specifies a slot: `Closes #<n>` per GitHub issue targeting the default branch, `Refs #<n>` otherwise. Use `Ticket: [PAY-118](<url>)` for another tracker, or `Ticket: PAY-118` without a URL.
- **Summary**: Lead with the agreed goal if there is one, then say what changed in one or two sentences. Use the project's terms. When you have only the diff, describe what it shows instead of guessing why. Use one small sketch (a diff, state diagram, or tree) only if it replaces a harder-to-read explanation.
- **Evidence**: Give the strongest observed result in one or two entries: a command and outcome, the exact input with observed before/after behavior, or a preview pair. Say `Not run` if nothing was verified. Distinguish expected results and pending manual checks from observations. Give short repro steps only when required or when the input alone is not enough.
- **Risk / rollout**, only when it affects the review or merge: Name the affected caller, data, or user and the action to take. Trace relevant consumers of changed contracts to find effects outside the diff. Say what a revert cannot undo, if anything, or surface an unresolved decision the reviewer needs to make. Skip routine reversibility claims.

Use the repository's template when present. Keep its headings, order, and checkboxes; follow its HTML comments, then delete them. Check only completed items. Fill each required field with the shortest useful answer and mark it `n/a` when inapplicable. Put each detail in one place; append a section only if something essential has no slot.

For visible changes, capture evidence per [references/previews.md](references/previews.md) before publishing. Use the strongest pair first; add another only if it shows a distinct effect the reviewer needs to see.

Example without a repository template:

```md
Closes #42

## Summary

Reject expired discount codes at checkout so lapsed promotions no longer reduce order totals.

## Evidence

`npm test -- coupons`: 31 passed. The expiry regression test failed on the base: an expired code still applied a discount.
```

## 4. Open it

Without authorization to publish, stop after returning the title and body.

Write the body to a scratch directory beside the preview files, `git push -u origin HEAD`, then:

```bash
gh pr create --base <base> --title "<title>" --body-file <dir>/body.md --attach '<dir>/before-checkout.png#Checkout with an expired coupon, before' [--draft]
```

Attach media with `--attach '<file>#<alt text>'`, repeated per file, on `gh pr create`, `gh pr edit`, or `gh pr comment`. It uploads images and video only, up to 50 per command. A body reference such as `![…](./before-checkout.png)`, resolved from the body file's directory, is rewritten to the upload and keeps its own alt text; an unreferenced file is appended to the end. Video has no alt text. Put other files, such as logs or traces, on a prerelease asset or the repository's approved artifact store, and link them.

Draft or ready follows the user's and the repo's habit (their instructions, the calling skill, their recent PRs), else draft. When the user or the caller wants the PR ready for review and it is an open draft, including one you just opened or rewrote, run `gh pr ready <n>`. Labels, reviewers, and assignees come from the user or the template.

Read back with `gh pr view --json title,body,url`: the title as written, every preview on an uploaded asset, mermaid and diff blocks intact.

## Reply

The link and the title, then a line each for what the reviewer should know and what's left to the user, dropping empty lines:

**fix(checkout): [#42] reject expired coupons**, https://github.com/readwell-dev/shop/pull/57 (draft)

- Previews: checkout before and after, attached.
- Left to you: the two manual checks, and marking it ready.
