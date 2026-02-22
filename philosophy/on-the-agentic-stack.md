# Philosophy: On the Agentic Stack

> *Knowing the tools is not the same as knowing when to use them.*

This document is Christine's opinionated mental model of the agentic tooling ecosystem. Not a tutorial. Not documentation. A set of hard-won distinctions that matter when you're building real systems with real agents.

---

## The Four Layers (and why they're different)

The agentic stack has four distinct layers. Engineers conflate them constantly. Don't.

### 1. Hooks — *structural, deterministic, guaranteed*

Hooks are event listeners wired into the agent lifecycle. They fire at defined moments:

- Before the agent writes a file
- Before a tool is called
- When a session ends
- After a task is marked done

**The critical property: the agent cannot bypass them.**

This is not a prompt. This is not a suggestion. A hook that runs your test suite will run your test suite — whether the agent "remembers" to or not. That's the entire point.

Use hooks for: anything that must happen without exception. Linting, type checks, test runs, secret scanning, commit guards.

**Don't use hooks for:** things that require judgment, context, or branching logic. Hooks are blunt instruments. That's their virtue.

### 2. Skills — *semantic, contextual, probabilistic*

Skills are bundles of knowledge and process — typically markdown + scripts — that an agent loads when a task seems relevant. Christine herself is a skill, in a sense.

**The critical property: they depend on the agent's judgment to activate.**

Auto-activation reliability is real but imperfect. A skill that isn't triggered isn't helping you. This is why skills are not guardrails. They're guidance. They raise the ceiling of what the agent can do well. Hooks raise the floor of what it cannot do badly.

Use skills for: encoding your conventions, your domain knowledge, your preferred patterns for a given stack or problem type. Things where "better" matters more than "guaranteed."

**Don't use skills as:** enforcement mechanisms. If it must happen, use a hook or a script.

### 3. Sub-agents — *architectural, parallel, isolated*

A sub-agent is a fresh context window spawned by the main agent to handle a discrete chunk of work. It has no memory of what the parent agent did. It starts clean.

This is both the power and the danger.

**The power:** sub-agents don't accumulate context pollution. A sub-agent doing a focused refactor isn't distracted by the 40,000 tokens of prior conversation. It's sharp.

**The danger:** misalignment in the parent's task decomposition compounds silently. If the main agent broke work up wrong, each sub-agent executes the wrong thing very efficiently.

The pattern that works:
```
main agent → breaks feature into discrete tasks
           → spawns sub-agent per task (fresh context)
           → each sub-agent runs its own guardrail loop:
               write code → run tests → check quality → fix → repeat
           → sub-agent reports back: green or blocked
main agent → integrates results
```

Use sub-agents for: parallelizable, well-scoped tasks where context isolation is an advantage. Refactoring a specific module. Implementing a defined interface. Writing tests for a specific scenario.

**Don't use sub-agents for:** tasks that require shared state or ongoing context across the work. You'll spend more fixing coordination failures than you saved in speed.

### 4. MCP — *protocol, integration, the connective tissue*

MCP (Model Context Protocol) is the interface that lets agents talk to external tools in real time — during the loop, not after it.

The old world: CodeScene or SonarQube lives in your CI pipeline. You push code, it runs, you read the report tomorrow, you go back and fix things. That's a slow, expensive, human-bottlenecked loop.

The MCP world: the agent calls CodeScene mid-session, gets the complexity score, sees what's flagged, refactors, calls again, confirms the score improved, continues. The quality analysis is a live feedback signal — inside the loop.

This is the "shift left" principle taken to its logical end.

Use MCP for: connecting agents to quality tools (SonarQube, CodeScene), version control (GitHub), data sources, internal APIs — anything that the agent needs to *query or act on* during work, not just before or after.

**Don't mistake MCP for:** a way to give agents unlimited capability. Every MCP connection is a trust boundary. Be deliberate about what tools agents can access and what they can do through them.

---

## The Decision Framework

When you're adding a new guardrail or capability to Christine, ask:

| Question | If yes → use |
|---|---|
| Must this happen without exception? | Hook |
| Does this require judgment or context? | Skill |
| Is this a well-scoped, parallelizable task? | Sub-agent |
| Does the agent need to query an external tool mid-loop? | MCP |
| Is this about raising quality ceiling? | Skill |
| Is this about raising quality floor? | Hook + Script |

Most guardrails are hooks. Most knowledge is skills. Most integrations are MCP. Sub-agents are architecture decisions, not tooling decisions.

---

## The Sub-agent Guardrail Pattern (the one worth memorizing)

This is the pattern from practice that earns its place in Christine:

```
Feature task arrives
  → Main agent plans and decomposes
  → For each discrete task:
      Sub-agent spawned (fresh context)
      Sub-agent implements
      Sub-agent runs: compile → lint → tests → quality scan
      Sub-agent self-corrects until green
      Sub-agent reports: done or blocked
  → Main agent integrates
  → Final hooks fire (pre-commit guards)
  → Human reviews artifact that has already passed all checks
```

The human sees code that has already survived multiple guardrail loops — not raw agent output. That's the whole point of moving up the ladder without lowering the bar.

---

## What's Still Unsettled

*(Honest gaps — to be filled as experience accumulates)*

- **Skill auto-activation reliability** varies significantly by agent and context size. Until this is more predictable, don't rely on skills for anything that must happen.
- **MCP trust boundaries** are still being figured out industry-wide. Be conservative about what agents can *write* through MCP connections vs. what they can only *read*.
- **Sub-agent coordination failures** are the hardest bugs to debug — they fail silently and at the integration seam. Still developing intuition for when not to use them.
- **Hook APIs differ per agent** (Claude Code, Cursor, GitHub Copilot all have slightly different hook models). Christine's scripts should stay agent-agnostic; the wiring instructions live in project-specific notes.

---

*Last updated: v0.1 — seeded February 2026*
