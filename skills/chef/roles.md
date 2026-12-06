# Subagent roles

Read this before starting a subagent whose role a skill names: it gives the model and effort to start it with. When no skill names a role, pick the role whose work matches the subagent's.

## Roles

The role key is the JSON key in the map file. The tier says what kind of model fits, on any provider; the defaults are Claude models.

| Role | Work | Tier | Default | Step up |
| --- | --- | --- | --- | --- |
| `chore` | Mechanical scripted steps: git, worktrees, log rows, merges after a verdict | Small, fast | `claude-haiku-5-5` medium | `claude-sonnet-5-5` medium after a step fails twice |
| `scout` | Read-only search and digest whose output only the parent reads | Small, fast | `claude-haiku-5-5` medium | `prose` instead when a person reads the result |
| `build` | Code changes against a clear spec and a failing test | Mid-tier coding model | `claude-sonnet-5-5` medium; high for a long or vague task | `claude-opus-5-5` high |
| `check` | Run the real check and report pass, fail, or inconclusive with evidence; vet measured numbers | Mid-tier | `claude-sonnet-5-5` high | `claude-opus-5-5` high for a number that decides a release |
| `judge` | Review and triage: find what's wrong, sort review comments | Mid-tier, from a different model family than the author's where one is reachable | `claude-sonnet-5-5` high | `claude-opus-5-5` high for security, concurrency, or stored data |
| `prose` | Text a person reads: maps, PR text, status reports, rewrites | Mid-tier | `claude-sonnet-5-5` medium | High for a long document or report |
| `deep` | Analysis whose mistakes spread downstream: root causes, plans, briefs | Top-tier | `claude-opus-5-5` high; xhigh for a hunt likely to run past 30 minutes | `claude-fable-5-2` high when xhigh still falls short |
| `create` | Generative work with no single right answer: design options, new rules and skills | Top-tier | `claude-opus-5-5` high | `claude-fable-5-2` high for a design that can't be undone |

A call site that says "stepped up" for a case, or a task that meets the Step up column's condition, takes the Step up column.

## Resolve

1. Read `~/.fstack/map.json`. A role listed under `roles` there wins over the table, and a field the entry leaves out comes from the table's default. A missing file or role takes the table's default. A file that doesn't parse is ignored: use the table, and say so in the reply.
2. A role the map sets steps up one effort level on its mapped model.
3. When the harness can't start the resolved model (it isn't offered, its provider isn't signed in or is turned off, or the subagent tool takes no model), start the subagent on your own model, and name the role that fell back in the reply.
4. Set effort explicitly wherever the tool takes it, since each model has its own default.

## Passing it to the harness

- A subagent tool that takes model aliases gets the alias the ID names: `claude-sonnet-5-5` → `sonnet`. Claude Code's Agent tool takes `model` and `effort` this way.
- A model from another provider goes through the harness's cross-provider tool when it has one, such as T3 Code's `delegate_task`, with the provider, the model, and the provider's effort option, whose name varies by provider (for example `reasoningEffort`).

## Escalate

When a subagent falls short, retry one step at a time: first a fresh agent with a sharper brief, then one effort level up, then the role's step up. Start every role at its resolved model and effort, however hard the task looks; the top tier is reached by escalating.

## Map file

`~/.fstack/map.json`, written by the setup-chef skill. Each role takes a `model`, an `effort`, and an optional `provider`; with `provider` left out, the model comes from the harness's own provider. This one sends reviews to another provider's model:

```json
{
  "roles": {
    "build": { "model": "claude-sonnet-5-5", "effort": "medium" },
    "judge": { "model": "northwind-coder-4", "effort": "high", "provider": "northwind" }
  }
}
```
