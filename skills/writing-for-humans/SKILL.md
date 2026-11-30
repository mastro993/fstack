---
name: writing-for-humans
description: 'Use when writing or editing prose that people will read, such as docs, READMEs, guides, reports, emails, announcements, release notes, or issue and PR text, or when the user asks to make text clearer, plainer, shorter, or less AI-sounding ("this reads like a bot wrote it", "humanize this", "make it sound like a person").'
---

# Writing for humans

Write text a person can read once and act on. Fix what the text says before its wording: text with no clear point, no specific claim, or no source stays bad after its words are cleaned. The patterns below are signs of that problem, and sentence shapes outlast any word list, so the word check runs last.

## Workflow

1. Name the reader, what they already know, and what they need to do after reading.
2. Write the point in one sentence. When no single sentence holds it, gather the missing facts or ask the user before drafting.
3. Draft with the substance rules (1–7).
4. Read [references/patterns.md](references/patterns.md), then check the draft against rules 8–19 in a separate pass, one rule at a time.
5. Run the word check (rule 20) last.
6. Rewrite, then compare with your sources: every fact, name, and number still matches.

The text is done when it passes all 20 hard rules. A format the repo, a template, or the calling skill sets for this text wins over rules 17–19.

## Hard rules

Each rule is checkable against the text. Examples read: what to catch → what to write.

### Substance

1. Lead with the answer: the first one or two sentences carry the bottom line, outcome included (fixed, decided, still open), and the rest follows in order of importance. "In today's fast-moving world, payments matter…" → "The refund arrives in 3 working days."; "A config change overloaded the search cluster." → "Search was down for 20 minutes on Tuesday until we reverted a config change."
2. Write for the reader you named. Define each term they may not know the first time it appears, and keep the terms they share: engineers reading about p99 latency need no definition of p99. "Arabidopsis" → "Arabidopsis, a flowering mustard plant"
3. Spell out each abbreviation the reader may not know, the first time it appears. "Check the PID" → "Check the personal identification data (PID)"
4. Give every sentence new information, and stop when the information ends. "And that's what makes it truly special." / "In conclusion, …" → delete
5. Open with the point itself. "Let's break this down." / "Here's the kicker:" / "First, I looked at the logs…" → the finding
6. Name the source of every claim, or drop the claim. "Experts argue…" → "The 2025 support survey found…"
7. Every name, date, number, contact, and citation is real and comes from your sources. A figure you work out yourself (a duration, a total, a before-and-after) shows its inputs or stays out. When a fact is missing, ask the user. When nobody can answer, leave it out or write around it so the text can go out as is, and name the gap in your reply. "[Company Name]", "2025-XX-XX", an invented reference, "about 300 users affected" from a guess, "ask the help desk" when the sources name no contact → the real value, or a sentence that needs none

### Sentence patterns

8. Say what a thing is. Use "not X but Y" only to correct a belief the reader actually holds. "It's not a tool, it's a mindset." / "Not X. Not Y. Just Z." → "It's a checklist for code review."
9. Use "is", "are", and "has". "serves as", "stands as", "boasts" → "is", "has"
10. End the sentence at the fact. "…, highlighting its pivotal role in the region" → cut the tail
11. Name as many items as exist. "fast, secure, and seamless" with one fact behind it → that fact
12. Call one thing by one name. "the app… the platform… the solution" → "the app" each time
13. Give the fact that earned the praise. "vibrant", "nestled", "groundbreaking", "renowned" → "opened in 1998, seats 40"
14. State each problem with its status. "Despite these challenges, the future looks bright." → "Exports above 10,000 rows still time out; the fix ships in March."

### Chatbot leftovers

15. Start at the content and end at the last fact. "Certainly!", "Great question!", "I hope this helps", "Let me know if…", "as of my last update" → delete
16. Write plain text where markdown doesn't render (email, chat apps, plain-text fields), with tool tokens removed. "##", "**", "citeturn0search0" → plain text

### Formatting

17. Headings in sentence case. Bold only the rare phrase the reader must not miss; use emoji only where the user's own writing has them. "Key Benefits Of The New Flow" → "Benefits of the new flow"; bullets that each open with a bold label → plain bullets
18. Prose for a line of reasoning, lists for items the reader scans, a table when several items share several attributes. A 2×2 table of two facts → one sentence
19. At most one em dash per paragraph; commas, colons, and parentheses do the rest. "The fix — simple — works" → "The fix is simple, and it works"

### Word check

20. Scan the draft against [references/words-en.md](references/words-en.md), or [references/words-it.md](references/words-it.md) for Italian. One listed word alone is fine; several together mark autopilot prose. Rewrite the sentence around a specific fact: a synonym only trades one tell for the next. "delve", "leverage", "robust", "foster" → "look at", "use", "strong", "help"

For a language with no list, apply the patterns and watch for that language's stock phrases and literal calques from English.

## Judgment calls

These improve a draft case by case.

- Vary sentence length so the rhythm stays uneven; machine prose has an even cadence and frictionless transitions.
- Keep sentences under about 25 words and paragraphs to one idea. Aim for a grade 9 reading level for general readers and grade 12 for experts.
- Address the reader as "you", in the active voice: "The form must be submitted" → "Submit the form." Give steps plainly and let the reader judge what is easy, so "simply", "just", and "quickly" drop out; keep exclamation marks rare.
- Keep a voice. Clean but voiceless prose reads as machine-made too, though reference text rightly stays neutral. Greetings, transitions, a formal tone, and correct grammar are normal human writing: keep them where the genre expects them. When the user shares a sample of their writing, match its habits; for long or personal text, ask for two or three paragraphs of it.
- Read the draft aloud in your head and rewrite any sentence that is awkward spoken. When the stakes are high, restate each paragraph as the reader would; rewrite the ones they couldn't.

## Editing someone else's text

Keep their meaning, facts, and voice, and change what a rule flags. Return the revised text, then list in a line or two any claim you couldn't make specific without facts from them, such as a quote credited to "experts" with no name.
