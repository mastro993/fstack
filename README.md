<div align="center">

<img src=".claude-plugin/logo.png" alt="fstack logo: an f-shaped stack of pancakes with butter and syrup" width="220" />

# fstack

**A short stack of agent skills for everyday software engineering work.**

[![Claude Code plugin](https://img.shields.io/badge/Claude%20Code-plugin-D97757?style=flat-square)](https://www.fedemas.dev/fstack)
[![Version](https://img.shields.io/badge/version-0.29.2-B4A7E5?style=flat-square)](.claude-plugin/plugin.json)
[![License: MIT](https://img.shields.io/badge/license-MIT-93D3BB?style=flat-square)](LICENSE)

<sub>Claude Code · Codex · GitHub Copilot · Gemini CLI · Qwen Code · Factory Droid · Kiro · Pi · oh-my-pi · OpenCode · <a href="#-install">and more</a></sub>

<br />

[**Quick start**](#-quick-start) &nbsp;·&nbsp; [**Skills**](#-skills) &nbsp;·&nbsp; [**Install**](#-install) &nbsp;·&nbsp; [**Inspiration**](#-inspiration)

</div>

---

## 🥞 What it is

fstack turns everyday engineering workflows into skills your coding agent runs end to end.

| 💬 Ask in plain words | 🔁 Same steps every time | 🙋 Your calls stay yours |
| --- | --- | --- |
| Describe the task the way you would to a teammate. | Each skill follows one written procedure, start to finish. | The agent comes back to you only for the decisions that are yours to make. |

## 🍯 Quick start

To install fstack in Claude Code, run the following command:

```text
/plugin install fstack --marketplace mastro993/fstack
```

<details>
<summary>On Claude Code older than 2.1.275</summary>

```text
/plugin marketplace add mastro993/fstack
/plugin install fstack@fedemas
```

</details>

Before you use fstack, run the setup skill in each app you use:

```text
/fstack:setup-chef
```

It maps each subagent role to a model your agent can start, and saves that mapping for the app in `~/.fstack/models.toml`. See [Subagent models](#-subagent-models).

A skill runs only when you call it. Call one by name, or hand the whole task to chef and let it pick the skills:

```text
/fstack:clarify add a dark mode toggle to the settings page
/fstack:chef fix the flaky checkout test
```

For other agents, see [Install](#-install).

## 🧈 Skills

The following table groups the 34 skills by the part of the work they cover:

| Area | Skills |
| --- | --- |
| 🧭 **Planning** | [clarify](skills/clarify/SKILL.md) · [feature-design](skills/feature-design/SKILL.md) · [design](skills/design/SKILL.md) · [domain-driven-design](skills/domain-driven-design/SKILL.md) · [spec-review](skills/spec-review/SKILL.md) · [create-issues](skills/create-issues/SKILL.md) |
| 🎨 **UX** | [ux-brainstorm](skills/ux-brainstorm/SKILL.md) · [ux-stress-test](skills/ux-stress-test/SKILL.md) · [design-system](skills/design-system/SKILL.md) |
| 🔨 **Building** | [implement](skills/implement/SKILL.md) · [diagnose](skills/diagnose/SKILL.md) · [tdd](skills/tdd/SKILL.md) · [measure](skills/measure/SKILL.md) · [verification-skill](skills/verification-skill/SKILL.md) · [verify](skills/verify/SKILL.md) · [workspace](skills/workspace/SKILL.md) · [handoff](skills/handoff/SKILL.md) · [status](skills/status/SKILL.md) |
| 🔍 **Code quality** | [code-review](skills/code-review/SKILL.md) · [receiving-code-review](skills/receiving-code-review/SKILL.md) · [comment-sweep](skills/comment-sweep/SKILL.md) · [deslop](skills/deslop/SKILL.md) · [how](skills/how/SKILL.md) · [why](skills/why/SKILL.md) · [retrospective](skills/retrospective/SKILL.md) · [logbook](skills/logbook/SKILL.md) |
| 🔀 **Pull requests** | [pr-open](skills/pr-open/SKILL.md) · [pr-babysit](skills/pr-babysit/SKILL.md) · [resolve-merge-conflicts](skills/resolve-merge-conflicts/SKILL.md) |
| ✍️ **Writing** | [writing](skills/writing/SKILL.md) · [technical-writing](skills/technical-writing/SKILL.md) |
| 👩‍🍳 **Orchestration** | [chef](skills/chef/SKILL.md) · [setup-chef](skills/setup-chef/SKILL.md) · [round-table](skills/round-table/SKILL.md) |

## 🧂 Subagent models

Chef maps each task to one of six roles: MECHANICAL, BUILD, REVIEW, PROSE, DEEP, or PANEL. Skills name a role for each subagent they start. PANEL seats several models for the [round-table](skills/round-table/SKILL.md) skill. A skill's own work runs on your current model.

Subagent models live in `~/.fstack/models.toml`, one table per app, named for the app in lowercase with hyphens (`claude-code`, `codex`, `opencode`, `t3-code`). Chef reads the table for the app it runs in and hands that mapping to the subagents it starts; skills called without chef and roles with no entry still run their subagents on your current model.

```toml
[claude-code]
BUILD = "claude-sonnet-5-5:medium"
REVIEW = "northwind/coder-4:high"
PANEL = ["claude-opus-5-5:high", "northwind/coder-4:high"]
```

`/fstack:setup-chef` lists the models your agent can start, proposes for each role the model best at its work, and asks for a low, balanced, or high budget that sets how much effort each role spends. It writes only the current app's table, leaving other tables as they were. Run it in each app you use, and again after you update fstack or when your models change. Inside a project without a verification skill, it then offers to create one with verification-skill.

Upgrading from an older fstack version? Delete any old `<!-- fstack roles -->` ... `<!-- /fstack roles -->` block from your user-level and project `AGENTS.md` or `CLAUDE.md` files, run `/fstack:setup-chef` in each app, and start a new session.

## 📦 Install

Open the section for your agent.

<details>
<summary><b>GitHub Copilot</b></summary>

In Copilot CLI:

```sh
copilot plugin marketplace add mastro993/fstack
copilot plugin install fstack@fedemas
```

In VS Code, turn on the `chat.plugins.enabled` setting. VS Code then loads plugins installed with Copilot CLI; without the CLI, run **Chat: Install Plugin from Source** and enter `https://github.com/mastro993/fstack`.

</details>

<details>
<summary><b>Codex</b></summary>

```sh
codex plugin marketplace add mastro993/fstack
codex plugin add fstack@fedemas
```

</details>

<details>
<summary><b>Gemini CLI</b></summary>

```sh
gemini extensions install https://github.com/mastro993/fstack
```

Run `gemini extensions update fstack` to pull new versions, or add `--auto-update` when you install.

</details>

<details>
<summary><b>Qwen Code</b></summary>

```sh
qwen extensions install mastro993/fstack
```

</details>

<details>
<summary><b>Factory Droid</b></summary>

```sh
droid plugin marketplace add mastro993/fstack
droid plugin install fstack@fedemas --scope user
```

</details>

<details>
<summary><b>Kiro</b></summary>

In the Powers panel, choose **Add Custom Power**, then **Import power from GitHub**, and enter `https://github.com/mastro993/fstack`.

</details>

<details>
<summary><b>Pi</b></summary>

```sh
pi install git:github.com/mastro993/fstack
```

Add `-l` to install for the current project only. Pi ships without subagents, which **ux-stress-test** needs, so add a subagent package from the [Pi package gallery](https://pi.dev/packages) before you run it.

</details>

<details>
<summary><b>oh-my-pi</b></summary>

```sh
omp plugin marketplace add mastro993/fstack
omp plugin install fstack@fedemas
```

Add `--scope project` to install for the current project only.

</details>

<details>
<summary><b>OpenCode</b></summary>

Requires OpenCode 2.0.4 or newer. Install the plugin from Git:

```sh
opencode plugin add github:mastro993/fstack
```

OpenCode loads the fstack skills and adds each one as a `/fstack:<name>` command, such as `/fstack:setup-chef` and `/fstack:chef`.

</details>

<details>
<summary><b>Any other agent</b></summary>

The [skills CLI](https://github.com/vercel-labs/skills) installs the skills into Cursor, OpenCode, Windsurf, and [many more agents](https://github.com/vercel-labs/skills/blob/main/docs/agents.md):

```sh
npx skills add mastro993/fstack
```

It asks which skills and agents you want, and installs into the current project unless you add `-g`. To skip the questions, name them:

```sh
npx skills add mastro993/fstack --skill pr-open --skill technical-writing --skill writing --agent cursor -g -y
```

Most skills work alone. A few load others, so install each of these together with what it needs:

| Skill | Needs |
| --- | --- |
| implement | tdd, code-review, verify, workspace |
| handoff | workspace, verify, logbook |
| status | logbook, handoff, pr-babysit, resolve-merge-conflicts, receiving-code-review, implement, tdd, code-review, workspace, writing, verify |
| pr-babysit | resolve-merge-conflicts, receiving-code-review, implement, tdd, code-review, verify, workspace |
| receiving-code-review | implement, tdd, code-review, verify, workspace |
| pr-open | technical-writing |
| create-issues | pr-open, technical-writing, writing, pr-babysit, resolve-merge-conflicts, receiving-code-review, implement, tdd, code-review, verify, workspace |
| technical-writing | writing |
| clarify | feature-design, design, diagnose, implement |
| diagnose | how, why, measure, spec-review, verify |
| design | how, domain-driven-design, spec-review, measure, feature-design, round-table, workspace |
| feature-design | how, design, domain-driven-design, ux-brainstorm, spec-review |
| ux-brainstorm | domain-driven-design |
| verification-skill | writing-for-agents (installed separately) |
| round-table | workspace |
| chef | every other fstack skill |

Chef starts subagents on the app's table in `~/.fstack/models.toml`; a skill called directly, or a role with no entry, runs its subagent on your current model. A skill's own work runs on your current model.

Skills that end by offering a next step, such as opening issues or building from a spec, name the skill they hand it to; install that skill too for the full procedure.

</details>

## 💛 Inspiration

fstack grew from ideas in two other skill collections. Thank you to their authors:

- [Matt Pocock's skills](https://github.com/mattpocock/skills)
- [pstack](https://github.com/cursor/plugins/tree/main/pstack)

---

<div align="center">

<sub>Released under the [MIT License](LICENSE) © Federico Mastrini · Made with 🥞</sub>

</div>
