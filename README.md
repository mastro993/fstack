<div align="center">

<img src=".claude-plugin/logo.png" alt="fstack logo: an f-shaped stack of pancakes with butter and syrup" width="220" />

# fstack

**A short stack of agent skills for everyday software engineering work.**

[![Claude Code plugin](https://img.shields.io/badge/Claude%20Code-plugin-D97757?style=flat-square)](https://www.fedemas.dev/fstack)
[![Version](https://img.shields.io/badge/version-0.29.1-B4A7E5?style=flat-square)](.claude-plugin/plugin.json)
[![License: MIT](https://img.shields.io/badge/license-MIT-93D3BB?style=flat-square)](LICENSE)

<sub>Claude Code · Codex · GitHub Copilot · Gemini CLI · Qwen Code · Factory Droid · Kiro · Pi · oh-my-pi · <a href="#-install">and more</a></sub>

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

You map each role (MECHANICAL, BUILD, REVIEW, PROSE, DEEP, or PANEL) to a model in the fstack roles block, and the block's rule line tells your agent to start each subagent on its role's model. Chef maps each task to a role, and skills name a role for each subagent they start. A skill's own work runs on your current model. fstack sets no models of its own: a role you map no model to runs on your current model.

To map roles, run `/fstack:setup-chef`. It lists the models your agent can start, proposes for each role the model best at its work, asks for a low, balanced, or high budget that sets how much effort each role spends, and writes the block once you confirm. Inside a project without a verification skill, it then offers to create one with verification-skill. You can also add the block by hand to an AGENTS.md or CLAUDE.md, your own or the project's. Where both have one, the project's lines win.

```markdown
<!-- fstack roles -->
## fstack roles
Start each subagent on its role's model. A model from another provider goes through the harness's cross-provider tool; when it can't start, start it on your own model and say so.
- MECHANICAL: claude-haiku-5-5:medium
- BUILD: claude-sonnet-5-5:medium
- REVIEW: northwind/coder-4:high
- DEEP: claude-opus-5-5:high
- PANEL: claude-opus-5-5:high, northwind/coder-4:high
<!-- /fstack roles -->
```

The rule line comes first, then one line per role, `- ROLE: [provider/]model[:effort]`. Leave out the provider for your agent's own provider, and the effort to pass none. A model from another provider runs where your agent can start one, such as T3 Code. For reviews by another model family, map REVIEW to a model from that family. PANEL takes a list, one model per seat, for the [round-table](skills/round-table/SKILL.md) skill; seats from different families judge each other's work. A block written before the rule line existed gains it when you run `/fstack:setup-chef` again.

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

Skills that start subagents take each one's model from your [roles block](#-subagent-models); without one, their subagents run on your current model. A skill's own work runs on your current model.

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
