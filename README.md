<div align="center">

<img src=".claude-plugin/logo.png" alt="fstack logo: an f-shaped stack of pancakes with butter and syrup" width="220" />

# fstack

**A short stack of agent skills for everyday software engineering work.**

[![Claude Code plugin](https://img.shields.io/badge/Claude%20Code-plugin-D97757?style=flat-square)](https://www.fedemas.dev/fstack)
[![Version](https://img.shields.io/badge/version-0.36.0-B4A7E5?style=flat-square)](.claude-plugin/plugin.json)
[![License: MIT](https://img.shields.io/badge/license-MIT-93D3BB?style=flat-square)](LICENSE)

<sub>Claude Code · Codex · GitHub Copilot · Gemini CLI · OpenCode · Pi · oh-my-pi · Cursor · <a href="#-install">and more</a></sub>

<br />

[**Quick start**](#-quick-start) &nbsp;·&nbsp; [**Skills**](#-skills) &nbsp;·&nbsp; [**Install**](#-install)

</div>

---

> [!WARNING]
> fstack is in early development. Expect frequent breaking changes between versions.

fstack is a collection of specialized skills that simplify software engineering work. Most handle one focused task. [implement](skills/implement/SKILL.md) takes a whole code change from request to a pull request ready for review, using the others where they help.

## 🍯 Quick start

In Claude Code, install fstack:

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

Try a skill on its own:

```text
/fstack:writing rewrite this README for a new contributor
```

Or hand over a whole change, and get back a tested pull request:

```text
/fstack:implement fix the flaky checkout test
```

Then have the pull request taken through CI and review, and merged:

```text
/fstack:ship #42
```

For other apps, see [Install](#-install).

## 🧈 Skills

| Area | Skills |
| --- | --- |
| 🧭 **Planning** | [shape](skills/shape/SKILL.md) · [technical-design](skills/technical-design/SKILL.md) · [domain-driven-design](skills/domain-driven-design/SKILL.md) · [recap](skills/recap/SKILL.md) · [spec-review](skills/spec-review/SKILL.md) · [create-issues](skills/create-issues/SKILL.md) |
| 🎨 **UX** | [shape-ux](skills/shape-ux/SKILL.md) · [ux-stress-test](skills/ux-stress-test/SKILL.md) · [design-system](skills/design-system/SKILL.md) |
| 🔨 **Build and verify** | [implement](skills/implement/SKILL.md) · [implement-issue](skills/implement-issue/SKILL.md) · [diagnose](skills/diagnose/SKILL.md) · [tdd](skills/tdd/SKILL.md) · [measure](skills/measure/SKILL.md) · [optimize](skills/optimize/SKILL.md) · [perf-hunter](skills/perf-hunter/SKILL.md) · [verification-skill](skills/verification-skill/SKILL.md) · [verify](skills/verify/SKILL.md) · [workspace](skills/workspace/SKILL.md) |
| 🔍 **Code quality** | [code-review](skills/code-review/SKILL.md) · [handle-code-review](skills/handle-code-review/SKILL.md) · [deslop](skills/deslop/SKILL.md) |
| 📋 **Track work** | [handoff](skills/handoff/SKILL.md) · [status](skills/status/SKILL.md) · [retrospective](skills/retrospective/SKILL.md) |
| 🔀 **Pull requests** | [ship](skills/ship/SKILL.md) · [pr-open](skills/pr-open/SKILL.md) · [pr-babysit](skills/pr-babysit/SKILL.md) · [resolve-merge-conflicts](skills/resolve-merge-conflicts/SKILL.md) |
| ✍️ **Writing** | [writing](skills/writing/SKILL.md) · [technical-writing](skills/technical-writing/SKILL.md) · [writing-for-agents](skills/writing-for-agents/SKILL.md) |
| 👩‍🍳 **Agent coordination** | [round-table](skills/round-table/SKILL.md) |
| 🍴 **Misc** | [wtf](skills/wtf/SKILL.md) |

Your agent starts these on its own when the work calls for them: `code-review`, `create-issues`, `deslop`, `diagnose`, `domain-driven-design`, `handle-code-review`, `handoff`, `implement`, `implement-issue`, `measure`, `pr-babysit`, `pr-open`, `recap`, `resolve-merge-conflicts`, `shape`, `shape-ux`, `ship`, `spec-review`, `status`, `tdd`, `technical-design`, `technical-writing`, `verify`, `workspace`, `writing`, and `writing-for-agents`. The others run when you type their name.

Some skills start a separate agent, called a subagent, for a fresh review or for parallel work. It runs on your session's model, unless your app or your request picks another. [round-table](skills/round-table/SKILL.md) takes the models you name.

## 📦 Install

For **Claude Code**, see [Quick start](#-quick-start). To enable automatic updates, run `/plugin`, open **Marketplaces**, select **fedemas**, and turn on auto-update.

<details>
<summary><b>GitHub Copilot</b></summary>

In Copilot CLI:

```sh
copilot plugin marketplace add mastro993/fstack
copilot plugin install fstack@fedemas
```

For automatic updates at the start of each CLI session, [set `autoUpdate`](https://docs.github.com/copilot/reference/cli-plugin-reference) on the `fedemas` marketplace in `~/.copilot/settings.json`. Merge this into your existing settings:

```json
{
  "extraKnownMarketplaces": {
    "fedemas": {
      "source": { "source": "github", "repo": "mastro993/fstack" },
      "autoUpdate": true
    }
  }
}
```

In **VS Code**, turn on the `chat.plugins.enabled` setting. VS Code then loads plugins installed with Copilot CLI; without the CLI, run **Chat: Install Plugin from Source** and enter `https://github.com/mastro993/fstack`. Turn on `extensions.autoUpdate` to [update plugins automatically](https://code.visualstudio.com/docs/agent-customization/agent-plugins).

</details>

<details>
<summary><b>Codex</b></summary>

```sh
codex plugin marketplace add mastro993/fstack
codex plugin add fstack@fedemas
```

Codex Desktop checks Git marketplaces when it starts. To [refresh the marketplace](https://developers.openai.com/plugins/build/plugins) on demand, run `codex plugin marketplace upgrade fedemas`.

</details>

<details>
<summary><b>Gemini CLI</b></summary>

```sh
gemini extensions install https://github.com/mastro993/fstack --auto-update
```

Omit `--auto-update` if you prefer to run `gemini extensions update fstack` yourself.

</details>

<details>
<summary><b>OpenCode</b></summary>

Requires OpenCode 2.0.4 or newer. Track `main` to [receive automatic updates](https://open-code.ai/en/docs/plugins):

```sh
opencode plugin add 'github:mastro993/fstack#main'
```

OpenCode loads the fstack skills as native skills. Select them from the `@` suggestions, or let OpenCode invoke them automatically when relevant.

</details>

<details>
<summary><b>Pi</b></summary>

> [!WARNING]
> Pi has no built-in subagents. `round-table` needs them, and other skills use them for independent reviews and parallel work. Install [pi-subagents](https://pi.dev/packages/pi-subagents) first:
>
> ```sh
> pi install npm:pi-subagents
> ```

Then install fstack:

```sh
pi install git:github.com/mastro993/fstack
```

Add `-l` to install for the current project only. Run `pi update --extensions` to update fstack and your other Pi packages.

</details>

<details>
<summary><b>oh-my-pi</b></summary>

```sh
omp plugin marketplace add mastro993/fstack
omp plugin install fstack@fedemas
```

Add `--scope project` to install for the current project only. oh-my-pi has built-in subagents, so it needs no extra package.

</details>

<details>
<summary><b>Cursor and other agents</b></summary>

Use the [skills CLI](https://github.com/vercel-labs/skills) to install fstack skills in Cursor or [another supported agent](https://github.com/vercel-labs/skills/blob/main/docs/agents.md):

```sh
npx skills add mastro993/fstack
```

The CLI asks you to pick skills and agents. Add `-g` to install for your user account instead of the current project. To install specific skills without prompts, name the skills and the agent and add `-y`:

```sh
npx skills add mastro993/fstack --skill pr-open --agent cursor -g -y
```

Run `npx skills update` to update installed skills.

If you installed them before chef was retired, `design` became `technical-design`, or `implement-issues` became `implement-issue`, remove the skills that are gone, adding `-g` for your user account:

```sh
npx skills remove chef setup-chef clarify logbook design implement-issues
```

If you had `design` or `implement-issues`, add its replacement the same way:

```sh
npx skills add mastro993/fstack --skill technical-design
npx skills add mastro993/fstack --skill implement-issue
```

If you install only some skills, include the ones they call:

| Skill | Needs |
| --- | --- |
| implement | diagnose, measure, technical-design, workspace, tdd, deslop, code-review, verify, handoff, pr-open, pr-babysit, what they need, and implement-issue for filed issues |
| implement-issue | implement, status, and what they need |
| optimize | measure, diagnose, implement, and what implement needs |
| ship | pr-babysit, pr-open, and what they need |
| handoff | verify, implement, and what implement needs |
| status | handoff, pr-babysit, resolve-merge-conflicts, handle-code-review, workspace, writing, verify |
| pr-babysit | resolve-merge-conflicts, handle-code-review |
| technical-writing | writing |
| pr-open | technical-writing, writing |
| diagnose | measure, verify |
| technical-design | domain-driven-design, recap, spec-review, measure, shape, round-table, workspace |
| shape | technical-design, domain-driven-design, shape-ux, recap, spec-review, create-issues |
| shape-ux | domain-driven-design, recap, create-issues |
| design-system | create-issues |
| domain-driven-design | recap |
| verification-skill | writing-for-agents |
| round-table | workspace |
| deslop | workspace |
| perf-hunter | implement, and what implement needs |

Some skills offer a next step, such as opening issues or building from a spec. Install the skill they name if you want to take that step.

</details>

## 💛 Inspiration

fstack grew from ideas in two other skill collections. Thank you to their authors:

- [Matt Pocock's skills](https://github.com/mattpocock/skills)
- [pstack](https://github.com/cursor/plugins/tree/main/pstack)

---

<div align="center">

<sub>Released under the [MIT License](LICENSE) © Federico Mastrini · Made with 🥞</sub>

</div>
