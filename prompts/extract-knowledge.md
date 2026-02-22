# Prompt: Extract Knowledge

Use this at the end of any cyborg session — before closing context — to capture what was learned.
Paste into your agent chat, or save as a Claude Code `/extract-knowledge` slash command.

---

## The prompt

```
Before we close this session, please look back through our conversation and extract the following into a structured markdown file:

1. **Process or approach defined** — any workflow, method, or sequence we established (e.g. how we approached TDD here, how we structured a feature, how we debugged something)

2. **Architectural or convention decisions** — any choices made about structure, naming, patterns, or constraints that should persist

3. **Lessons learned** — what went wrong, why, and what would be done differently next time. Be specific. This is the highest-value section.

4. **Open questions** — anything unresolved that needs revisiting

Format:
- Keep each section concise — signal only, no padding
- Use past tense for decisions, present tense for lessons
- If a section has nothing worth capturing, omit it

Save the file to: `~/christine/memory/[lessons|guardrail-wins|open-questions]/YYYY-MM-DD-[slug].md`
Use the most appropriate subfolder based on what dominated the session.

Do not summarize what we built. Focus on what we *learned about how to build*.
```

---

## When to use it

- End of any cyborg session where you taught the agent something
- After a painful debugging session
- After discovering a pattern you'll want to reuse
- When context is hitting ~40-50% — don't wait until it's full

## After the extraction

1. Read the generated file
2. Cut anything session-specific that won't matter in 3 months
3. Sharpen the lessons — they should read as durable principles, not journal entries
4. Commit it to Christine: `cd ~/christine && git add . && git commit -m "memory: [slug]"`
