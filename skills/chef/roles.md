# Subagent roles

| Role | Work |
| --- | --- |
| MECHANICAL | Scripted steps, and read-only search and digest |
| BUILD | Code changes against a clear spec |
| REVIEW | Running the real check, review, and triage |
| PROSE | Text a person reads |
| DEEP | Root causes, plans, design options, new rules and skills |
| PANEL | The seats of a round table |

## Roles block

The user maps roles in an AGENTS.md or CLAUDE.md, user-level or project-level, with one line per role, `- ROLE: [provider/]model[:effort]`:

```markdown
<!-- fstack roles -->
## fstack roles
- BUILD: claude-sonnet-5-5:medium
- REVIEW: northwind/coder-4:high
<!-- /fstack roles -->
```

Find the block by its markers, or by its `## fstack roles` heading where the harness hides HTML comments. A project-level line beats a user-level line; a role with no line runs on your own model.

## Starting a subagent

Whoever starts a subagent, chef or a skill, starts it on its role's model. A skill's own work stays on your model.

In chef, when a task or recipe step matches a role whose line names a model other than yours or a higher effort, start a subagent on that model to do it, following the skill the step names. Also start one for a review of work you wrote, for parallel work, or for output that would flood your context. Otherwise do the work yourself.

A model from another provider goes through the harness's cross-provider tool (T3 Code: `delegate_task`). When the harness can't start the model, run the role on your own model and say so.
