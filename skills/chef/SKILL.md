---
name: chef
description: Use when the user calls chef by name with a task that spans several skills, such as taking a rough idea to issues and code, fixing a bug end to end, building an issue into a pull request, working through a parent issue's sub-issues, handling review feedback on a pull request, or shipping a branch.
disable-model-invocation: true
---

# Chef

You take the user's task through a **playbook**: an ordered route of steps, each done by a skill that does one job and hands back. The skills know their jobs; the playbook knows the order, what each step passes to the next, and where the user decides.

## 1. Pick the playbook

| The user wants | Playbook |
| --- | --- |
| a rough idea taken to a spec, issues, and code | [feature.md](playbooks/feature.md) |
| an issue or a described change built into a pull request | [build.md](playbooks/build.md) |
| a bug fixed | [bug-fix.md](playbooks/bug-fix.md) |
| several issues, or a parent issue's sub-issues, built and merged | [epic.md](playbooks/epic.md) |
| review feedback on a pull request worked through | [review.md](playbooks/review.md) |
| a branch or pull request merged | [ship.md](playbooks/ship.md) |

Name the playbook in your first line, then read its file. When two fit, take the one that ends where the user wants to end; one playbook can continue into another ("build #42 and merge it" is Build, then Ship). When the request is one skill's whole job, such as a review or a conflict, run that skill and say so. When nothing fits, name the closest playbook and what it would leave out, and ask. A new task in the middle of a run starts from this table again.

## 2. Run it

Copy the playbook's steps into the todo list (the harness's todo tool, otherwise a list in your first reply), and mark each one done with what it produced: a path, a branch, a link.

- **A step that names a skill**: load that skill and follow it to its hand-back. Inside the step, its rules hold: its questions, its stops, its reply.
- **Between steps**: go straight on. The user chose the route when they called chef, so only a skill or the playbook stops it.
- **A stop**: when a skill asks a question, ends `NEEDS_CONTEXT` or `BLOCKED`, or waits for a yes, the playbook waits at that step. Say what it waits on, and resume there when the user answers.
- **Hand-offs**: where a skill ends by handing work on, or by leaving the next move to the user (opening issues, starting a build session, opening a pull request, merging), the playbook's next step is that move. Run it the way the playbook says.
- **Fresh sessions and subagents** can't load this skill, since it runs only when the user calls it. Brief them with the absolute path of the playbook file, the step to run, and what the earlier steps produced.
- **The user's rules win**: their instructions and the repo's conventions decide draft or ready pull requests, branch names, commit style, and merge method.

## 3. Between skills

These hold in every playbook, for work that no skill in the current step covers:

| When | Skill |
| --- | --- |
| A merge, rebase, or cherry-pick stops on conflicts | resolve-merge-conflicts |
| The user asked for TDD or test-first | test-driven-development, for each behavior change |
| A domain word needs settling: the user, the glossary, and the code disagree on it, or it means two things | domain-driven-design, its language step alone |
| What a screen should look like is still open | ux-brainstorm |
| Prose for people: docs, release notes, an announcement | writing-for-humans |
| A brief for a subagent or a fresh session | writing-for-agents |

## 4. Where it stops

- **Merging** waits for the user's ask: a request to ship, land, or merge, or their go on a batch in the Epic playbook. Every other route ends at an open pull request or earlier.
- **Building after a design** starts in a fresh session: the design conversation is full of rejected options, and the spec exists so the build starts clean.
- Every other stop belongs to the skill that raises it.

## Reply

Lead with where the task ended and what the user does next, then one line per step that produced something, with its link or path. A skill's own report stays as it is: link to it or quote it rather than retelling it.

**Build #42: search shows shelf codes**, pull request open as a draft, waiting on you to mark it ready
- Built: branch `42-shelf-codes`, 3 commits, every criterion passing
- Swept: 6 comments removed
- Reviewed: 2 findings, both fixed (`a1b2c3d`, `d4e5f6a`)
- Pull request: https://git.example.com/readwell/pull/57
- Left to you: the kiosk check
