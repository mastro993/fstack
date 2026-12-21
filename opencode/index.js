import { readdirSync, readFileSync } from "node:fs"
import { dirname, join } from "node:path"
import { fileURLToPath } from "node:url"
import { Plugin, Skill } from "@opencode/plugin"

const skillsDirectory = join(dirname(fileURLToPath(import.meta.url)), "..", "skills")

function parseFrontmatter(markdown) {
  const match = /^---\r?\n([\s\S]*?)\r?\n---(?:\r?\n|$)/.exec(markdown)
  if (!match) return { data: {}, content: markdown }
  const data = {}
  for (const line of match[1].split(/\r?\n/)) {
    const separator = line.indexOf(":")
    if (separator === -1) continue
    const key = line.slice(0, separator).trim()
    let value = line.slice(separator + 1).trim()
    if (value.startsWith("'") && value.endsWith("'")) {
      value = value.slice(1, -1).replaceAll("''", "'")
    } else if (value.startsWith('"') && value.endsWith('"')) {
      try {
        value = JSON.parse(value)
      } catch {
        value = value.slice(1, -1)
      }
    }
    data[key] = value
  }
  return { data, content: markdown.slice(match[0].length) }
}

function readSkills() {
  return readdirSync(skillsDirectory, { withFileTypes: true })
    .filter((entry) => entry.isDirectory())
    .map((entry) => {
      const path = join(skillsDirectory, entry.name, "SKILL.md")
      const { data, content } = parseFrontmatter(readFileSync(path, "utf8"))
      const skill = {
        id: Skill.ID.make(`fstack-${entry.name}`),
        name: Skill.Name.make(typeof data.name === "string" && data.name ? data.name : entry.name),
        autoinvoke: data["disable-model-invocation"] !== "true",
        path: Skill.Info.fields.path.make(path),
        content,
      }
      if (typeof data.description === "string") skill.description = data.description
      return { skill: Skill.Info.make(skill), commandName: entry.name }
    })
    .filter(({ skill }) => skill.description)
    .sort((left, right) => left.skill.id.localeCompare(right.skill.id))
}

export default Plugin.define({
  id: "fstack",
  async setup(ctx) {
    const entries = readSkills()

    await ctx.skill.transform((editor) => {
      for (const { skill } of entries) {
        if (!editor.get(skill.id)) editor.add(skill)
      }
    })

    await ctx.command.transform((editor) => {
      for (const { skill, commandName } of entries) {
        editor.add({
          name: `fstack:${commandName}`,
          description: skill.description,
          execute: async ({ sessionID, prompt, delivery }) => {
            const attached = prompt.skills ?? []
            const selected = attached.some((item) => item.id === skill.id)
              ? attached
              : [...attached, { id: skill.id }]
            await ctx.session.prompt({
              ...prompt,
              sessionID,
              skills: selected,
              delivery,
            })
          },
        })
      }
    })
  },
})
