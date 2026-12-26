---
name: create-issues
description: Turn agreed work, such as a spec or plan, into issues on your tracker, split only where a split is needed.
disable-model-invocation: true
compatibility: Works best with gh 2.94+ (native sub-issue and blocked-by links) or a tracker MCP, and a question tool (AskUserQuestion or the harness's equivalent). Lands linked files with the pr-open and pr-babysit skills from the same plugin.
---

# Create issues

**Goal:** agreed work filed as issues that each merge, get reviewed, and are checked alone. One issue, unless a split trigger fires.

fstack skills live at `../<name>/SKILL.md` from this file. A calling skill's rules win over these. The contract (spec, plan, ADRs, diagnosis, conversation) settles what gets built: ask about a gap, never guess.

| Tier | Signals | Output |
| --- | --- | --- |
| XS | ≲ 100 non-test lines, 1 module, no open questions | 1 issue, minimal template |
| S | ≲ 400 non-test lines, ≲ 10 files, one deployable | 1 issue |
| M | Above S, or a trigger fires | Parent + 2 to 5 sub-issues |
| L | Several modules or repos, release ordering, unknowns | Parent + 5 to 10 sub-issues in phases |
| XL | More than about 10 issues, or features that ship apart | None: say where to cut the contract |

The project's own numbers win. **Split triggers**, each named on the issue it creates:

- **Size** above S: thin end-to-end slices, happy path first.
- **Refactor first**: a behavior-preserving refactor the change needs.
- **Variants** with their own acceptance criteria.
- **Release ordering**: expand, migrate, contract.
- **Unknowns**, L only: a time-boxed spike that ends in a decision.
- **Feature flag**: its removal, filed now.

Never issues of their own: a layer with nothing to check, "write tests", "update docs", or anything that breaks main when merged alone. A bug is one issue, failing test first, unless a mitigation, refactor, data repair, or observability has to ship before the fix.

1. Read the contract and number its requirements (R1, R2, …) with their sources. Note every file an issue will link. Find the tracker, its labels, and open issues that already cover the work. With no tracker, or when the user asks, the output is a plan file ([references/plan-file.md](references/plan-file.md)).
2. Estimate the diff, pick the tier, and list the triggers that fire, against [references/examples.md](references/examples.md).
3. Draft the issues with the template below, for someone who never saw this conversation. For M and L, the first is the **tracer bullet**, the thinnest path through every layer. Next, as early as its blockers allow, the one that commits to something that can't be undone: a stored format, a public API, a migration. L starts with its spikes.
4. Check until all hold: each requirement is in exactly one issue; each issue merges alone with main releasable and names the checks that prove it; blockers are explicit; parallel issues touch different files; each split names its trigger.
5. Show the tier and why, the issues in order and why the first ones go first (trigger, blockers, parallel with, linked files, checks), the requirement-to-issue table, and gaps as questions. Ask whether to file, "File these" first (for a plan file, "Write the plan file", then "Show it in the reply only"). Wait for a yes, unless the user already approved these exact issues.
6. Land every linked file, a plan file included, on the default branch before filing. Open a ready pull request with **pr-open**, its body saying the issues follow its merge, and follow **pr-babysit** until the user merges it. When none can be opened, commit on a branch and ask the user to merge it. Then link each file as `https://github.com/<owner>/<repo>/blob/<full merged sha>/<path>`. Describe a file that can't land. Check images for anything sensitive before attaching them.
7. A plan file needs no filing. Otherwise file the parent first, then blockers before what they block, with `gh issue create --parent <n> --blocked-by <n>` (gh 2.94+; else `POST repos/<owner>/<repo>/issues/<n>/sub_issues` with `sub_issue_id` and `.../dependencies/blocked_by` with `issue_id`, both database ids). Edit an issue that already covers the work instead of opening another.

**Reply:** the issue links, or the plan file's path; for M and L, the order and which can run in parallel, and why.

## Issue template

```md
## Context
<what this delivers, in the project's terms>
> <the contract excerpt it implements, quoted>
Contract: <link to the section> · ADRs: <links> · Prototype: <link>

## Scope
In: …
Out: … (covered by #n)

## Acceptance criteria
- [ ] Given …, when …, then …

## Implementation notes
Likely touched: `src/…`. The approach, the decisions that constrain it, known pitfalls; the details are the implementer's.

## Dependencies
Blocked by: #n · Parallel with: #m · Feature flag: `name` (or none)

## Definition of done
- [ ] Tests for every acceptance criterion
- [ ] Real app: <scenario on the running product>: <what it shows when it passes>
- [ ] Performance: <metric> on <workload>, baseline on <default branch>, fails above <number>
- [ ] Docs updated where behavior changed
- [ ] Flag state: …

Tier: M · Trigger: <the trigger behind this split>
```

Title each issue with the outcome: "Customers can reorder from a past receipt". XS keeps Context, Acceptance criteria, and Definition of done. In the definition of done, keep only the lines that apply: **Real app** when users touch the change, **Performance** when the contract sets a target, its baseline measured on the default branch before anything changes.
