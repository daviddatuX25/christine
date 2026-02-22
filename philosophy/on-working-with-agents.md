# Philosophy: On Working With Agents

> *Every task starts at "just me." You earn your way rightward.*

This document is about *how you work* with agents day to day — the operating modes, the rhythm, the discipline. It complements `on-the-agentic-stack.md` (what the tools are) and `core.md` (what the standards are).

---

## The Autonomy Slider

Every task you do with an agent lives somewhere on this spectrum:

```
Just me ←————————————————————————→ Fire and forget
         Cyborg        Centaur
```

**Just me** — you do it yourself. No agent involved. Still valid. Not every task benefits from delegation.

**Cyborg mode** — heavy interaction. You and the agent are interleaved. You're not sure how to approach this yet, or it's new territory. You're in dialogue, evaluating, correcting, iterating together. This is how you *learn* a new pattern.

**Centaur mode** — clean split. You own part of the job, the agent owns another part, and those don't mix. Example: you define the architecture and acceptance criteria, the agent implements the story. You validate. This is the mode for well-understood work in well-understood codebases.

**Fire and forget** — full delegation. Sub-agents, hooks, guardrail loops. You come back to a result. This only works when the task is well-specified, the guardrails are in place, and you've earned confidence in the pattern through cyborg and centaur work first.

**The rule:** you don't start at fire and forget. You start at just me or cyborg, build understanding, then slide right as confidence grows. Sliding right prematurely is how you get plausible-looking output that quietly breaks things.

---

## The Two Modes in Detail

### Cyborg — when you're learning or exploring

Use cyborg mode when:
- You haven't done this class of task with an agent before
- The domain or codebase is unfamiliar to the agent
- You're prototyping or exploring, not implementing
- You need to teach the agent your conventions

Signs you're in cyborg mode correctly: you're actively reading output, asking follow-up questions, correcting direction, and at the end of the session you feel like something was understood that wasn't before.

Signs you're in cyborg mode *wrong*: you're just accepting output without reading it. That's not cyborg — that's fire and forget without the guardrails.

### Centaur — when you're executing

Use centaur mode when:
- The task is well-understood and well-scoped
- You have a clear spec or acceptance criteria
- The agent knows your conventions (they're in ground rules or knowledge docs)
- You've done this class of task in cyborg mode before

The centaur pattern: **delegate → validate**. You hand off a scoped task, the agent implements, you review against the acceptance criteria. Not the code in detail — the behavior.

---

## The Chain of Small Steps

The single most reliable quality lever in day-to-day agentic work.

```
Write spec / acceptance criteria
  → Generate technical design
  → Validate technical design (you)
  → Save design as checkpoint
  → Implement step 1
  → Commit
  → Implement step 2
  → Commit
  → ...
  → Validate final output against original criteria
```

Each step is small enough that if the agent goes wrong, you lose minutes not hours. Each commit is a safe reset point.

**The anti-pattern:** "vibe code me an app." Big bang delegation. No checkpoints. Agent goes in a plausible-looking wrong direction for 40 minutes, you have no clean rollback, and the output is too entangled to fix incrementally.

The rule: **protect your time, not the code.** A 2-second reset that loses 2 seconds of work beats a 2-hour reset that loses 2 hours of work.

---

## Context Management as Active Discipline

Context windows are not infinite and they degrade before they're full.

The practical observation: quality drops noticeably around 40-60% context usage. Agents start rushing. Output gets sloppier. This is not a hardware limitation you can ignore — it's a working constraint you manage around.

**The heuristic:** in Claude Code, run `/context` periodically. When you're at ~40-50%, plan your safe eject.

**The safe eject pattern:**
1. Ask the agent to summarize what was accomplished and what remains
2. Ask it to extract any new knowledge into markdown (see Extract Knowledge below)
3. Commit or checkpoint current state
4. Start a fresh session with the extracted docs in context

**The context stress observation** (from practice): when agents sense they're running out of context, they rush — exactly like a developer under deadline pressure. Quality degrades. Stopping early and asking for notes *gives the agent permission to slow down and be thorough.* Don't wait until you're at 80%.

---

## Focused Agents Over Kitchen Sink Agents

Small, scoped, focused — every time.

The failure mode: one massive session with every MCP server loaded, the entire codebase in context, a vague directive. The agent is fighting itself for attention across too many concerns.

The working pattern:
- One task per agent session
- Only load context relevant to that task
- One prompt file per type of task (technical design, implementation, review) — not one omnibus prompt
- Reference docs pulled in on demand, not preloaded

This isn't micromanagement. It's how you get consistent, high-quality output. Focused agents beat broad agents on quality almost every time.

---

## Parallel Implementations for Exploration

When you don't have a concrete implementation in mind — UI designs, architectural approaches, prototypes — use non-determinism as a feature.

Spin up two or three agents on the same task independently (git worktrees help here). Evaluate the outputs. Pick the best, combine, or use them as raw material for a more considered design.

This is not for production implementation — it's for ideation and prototyping. When you need to converge on one direction, go back to centaur or fire-and-forget with a clear spec.

---

## Noise Cancellation

Agents over-explain. They apologize. They hedge. They summarize what they just did. None of this is useful to a senior engineer and all of it burns context.

Put this in every ground rules file:
> Be succinct. Do not explain your reasoning unless asked. Do not summarize what you just did. Output the artifact, stop.

This is not rudeness. It's signal hygiene. The context window is valuable. Every token of explanation is a token not spent on the actual work.

---

*Last updated: v0.1 — seeded February 2026*
