# Prompt: Safe Eject

Use this when context is hitting ~40-50% — before quality degrades.
Paste into your agent chat, or save as a Claude Code `/safe-eject` slash command.

---

## The prompt

```
We're going to close this context and start fresh. Before we do, please:

1. **Summarize what was accomplished** — bullet list, one line per completed item

2. **Summarize what remains** — the next concrete steps, in order, as a task list I can paste into the next session

3. **Note any important context the next session needs** — decisions made, constraints discovered, files touched, anything that would be lost if we just started cold

4. **Extract any lessons or process knowledge** (if anything worth keeping was established)

Keep everything concise. The goal is a handoff document, not a report.
Save to: `.christine-handoff.md` in the project root (I'll delete it after the next session picks it up).
```

---

## After ejecting

1. Review `.christine-handoff.md` — trim anything not needed
2. Commit current state: `git add . && git commit -m "wip: checkpoint before context reset"`
3. Start new session, open with: *"Continue from `.christine-handoff.md`"*
4. Delete the handoff file once the new session has picked it up

## Signs you should eject

- Claude Code `/context` shows ~40-50%+
- Responses getting slower or less precise
- Agent starting to contradict earlier decisions
- You feel like you're re-explaining things you already covered
