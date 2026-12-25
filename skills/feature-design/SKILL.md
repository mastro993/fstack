---
name: feature-design
description: Shape a rough feature idea with its owner into a spec someone can build from.
disable-model-invocation: true
compatibility: Works best with a question tool (AskUserQuestion or the harness's equivalent), the Exa MCP for research, a harness that renders HTML or diagrams inline, and an issue tracker CLI or MCP for the handoff. Hands off to the design, domain-driven-design, ux-brainstorm, read-back, spec-review, create-issues, and implement skills from the same plugin, and to chef for issues.
---

# Feature design

**Goal:** a spec someone can build from without reopening the conversation, using as little of the user's attention as possible.

fstack skills live at `../<name>/SKILL.md` from this file. A calling skill's rules win over these.

The user decides what only they can know about scope, behavior, and UX. You decide the rest: product choices you make are **assumptions**, listed for them to overrule, and every technical choice is yours.

1. **Ground.** Before replying, read every ADR, the glossary, the README, the docs and code the idea touches (`file:line`), and tracker issues about it. Research how established products solve it, with Exa, else web search, saying so. Use MECHANICAL agents in parallel.
2. **Challenge.** Open with the brief: the problem, who has it, what counts as success, what is out of scope, in the glossary's words. Then what is wrong with the idea as stated, each point with its evidence, and the shape you would give it instead.
3. **Interview.** In the same reply, send round one through the question tool: up to five questions, at most three rounds, going from the problem to the edge cases. The first is your shape (Recommended) against theirs. Ask only what would change the spec and only the user knows.
   - Say what people will see, gain, or lose, with two to four options, your recommendation first. For a fact, offer the likely answers and "I don't know". Flag an option that changes today's behavior or a recorded decision.
   - Show what the options mean: an example with real-looking data, a diagram, or a mockup. Use **ux-brainstorm** when the whole question is a screen, and **domain-driven-design**'s language part when a word needs settling.
   - Number the decisions. What stays open after the last round becomes an assumption.
4. **Design.** Make every technical decision with **design**, tied to the numbered decision or constraint behind it. Then confirm the whole design with **read-back**, unless the user already called it final.
5. **Document**, in the project's places and formats, else [references/formats.md](references/formats.md): the spec in `docs/specs/<slug>.md` (decisions, assumptions, design with ADR links, acceptance checks, and end-to-end slices in order, each with its checks and dependencies), an ADR per non-trivial decision in `docs/adr/`, the glossary, and any docs page the feature makes wrong. Mark a replaced ADR superseded.
6. **Review** the spec with **spec-review**. Fix what it finds, and take what changes a product decision to the user.
7. **Close.** Commit the docs on a branch, then send the reply. When the user ran this skill, ask how to go on: build here, build in a new session, or open issues. A correction goes into the docs first. Then follow [references/handoff.md](references/handoff.md) for their pick. When another skill called, stop at the reply.

**Reply:** what was agreed, with assumptions marked; how it will be built, each choice tied to a need they stated, in plain words; what it costs; what the review found and left to them; the file paths.
