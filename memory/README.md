# Memory

> *Not a dumping ground. Not a journal. A distillation.*

This is Christine's most sensitive folder. It captures what you've actually learned — from failures, from guardrails catching things, from patterns that keep showing up. It's designed to be useful when you come back to it, not just cathartic to write.

---

## The design constraint

Memory has one enemy: **volume without signal.**

If every session produces a log entry, you'll have 200 entries in 6 months and read none of them. The goal isn't documentation — it's distillation. Only things that changed how you think or work belong here.

---

## Structure (proposed, not fixed yet)

```
memory/
├── README.md              ← this file
├── lessons/               ← durable engineering lessons, slowly accumulated
│   └── YYYY-MM-DD-slug.md
├── guardrail-wins/        ← specific times a guardrail caught something real
│   └── YYYY-MM-DD-slug.md
└── open-questions/        ← things you don't have answers to yet
    └── YYYY-MM-DD-slug.md
```

This structure is a starting proposal. Resist the urge to add more categories until these feel too small.

---

## How to write a lesson

A lesson entry should answer:
1. **What happened?** (brief — one sentence)
2. **What did I think before?**
3. **What do I think now?**
4. **What would I do differently?**

If it doesn't change something, it's not a lesson — it's a note. Notes go elsewhere.

---

## How to write a guardrail win

A guardrail win should answer:
1. **Which guardrail fired?**
2. **What did it catch?**
3. **What would have happened if it hadn't?**
4. **Does this suggest a new guardrail, or does it validate an existing one?**

---

## How to write an open question

An open question is a problem you've hit that you don't have a good answer to yet. It stays in `open-questions/` until you move it to `lessons/` (answered) or delete it (no longer relevant).

Format: just write the question, the context, and what you've tried so far.

---

## When to write to memory

Not after every session. Write when:
- A guardrail caught something that would have been bad in production
- You made a mistake you've made before and finally understand why
- You changed your mind about something you held confidently
- You hit a recurring pattern you want to name and remember

---

## How memory actually gets fed — Extract Knowledge

This is the mechanism. Without it, memory stays empty forever.

**The pattern:** at the end of any cyborg session where something was learned, taught, or figured out — before you close the context — ask the agent to extract it:

```
"Before we close: please look back at our conversation and extract:
1. Any process or approach we defined
2. Any decisions made about architecture or conventions
3. Any lessons learned or things that went wrong and why
Write these as a concise markdown file."
```

Then two steps:
1. **Curate it** — cut the noise, sharpen the signal, make sure it's durable not session-specific
2. **File it** — `lessons/`, `guardrail-wins/`, or `open-questions/` depending on what it is

**Why this works:** LLMs are good at extracting structured knowledge from their own conversation history. The raw output won't be perfect — but it's 80% there and takes 30 seconds. Curating a near-complete extraction beats writing from scratch every time.

**Ask specifically for Lessons Learned** — not just what was done, but what would be done differently. That's the highest signal part for `memory/lessons/`.

**When context is getting full (~40-50%):** don't wait until the session ends. Extract then. Agents running out of context rush — quality degrades. Stopping early and asking for notes gives the agent permission to be thorough rather than desperate.

---

*Memory starts empty. That's correct. It earns its entries — through Extract Knowledge, not through good intentions.*
