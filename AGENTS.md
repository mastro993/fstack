# fstack

Agent skills for everyday software engineering, one folder per skill in `skills/`. The `chef` skill runs only when the user calls it; its playbooks in `skills/chef/playbooks/` chain the other skills.

## Skills and playbooks

Each skill does one specialized action, so it installs and works on its own, and every sequence across skills lives in one place: chef's playbooks.

- **Skill**: one specialized action. Guide the agent step by step through a precise situation, and add the scripts and references that action needs.
- **Hand-off to another skill's job**: write the step as the plain action, in the words that skill's description listens for ("open issues for the spec on the project's tracker"). An agent that has a skill for it picks that skill from its description, and the step still makes sense where the skill isn't installed. Skills are named only in chef's playbooks.
- **Workflow across several skills**: a chef playbook, a file in `skills/chef/playbooks/` with a row in the table in `skills/chef/SKILL.md`, that says which skills to use, in what order, and how. When a new skill would orchestrate other skills, stop and ask the user whether to make it a chef playbook instead.

## Writing a skill

Write SKILL.md text, descriptions included, by `skills/writing-for-agents/SKILL.md`, and README or PR text by `skills/writing-for-humans/SKILL.md`. On top of those:

- A skill step that touches something users configure (draft or ready PRs, branch names, commit style, merge policy) follows the user's and the repo's convention and adds only what the skill needs on top.
- Reply formats are unfenced markdown examples with concrete values. A template inside a code fence comes back as a code block in the chat.
- Text a skill writes for people leaves out any fact nobody can supply and names the gap in the reply, so no `TBD` or `[placeholder]` ships.
- Each skill has `agents/openai.yaml` with `interface.display_name` and `interface.short_description`, and a link in the Skills table in `README.md`.
- A skill only the user may start sets `disable-model-invocation: true` in its frontmatter for Claude Code, and `policy.allow_implicit_invocation: false` in `agents/openai.yaml` for Codex, which ignores the frontmatter flag. `skills/chef/` has both.
- Eval cases live in `skills/<skill>/evals/<case>/`.

## Gotchas

- A `description` containing ` #` (as in `"implement #42"`) is cut at the `#` unless the whole value is single-quoted, because YAML reads the rest as a comment. Check what the harness will see:
  `ruby -ryaml -e 'p YAML.safe_load(File.read(ARGV[0]).split(/^---\s*$/)[1])["description"]' skills/<skill>/SKILL.md`
- Dates in eval fixtures carry the right weekday (`date -j -f %Y-%m-%d 2026-12-06 +%A`). A mismatched one derails every run.
