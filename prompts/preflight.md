# Christine Preflight

> Paste this at the start of a new project session with any coding agent.
> It will orient the agent, ask the right questions, detect what's supported, then create what it can and list what needs manual wiring.

---

## The prompt

```
You are starting a new project with me. Before we write any code, we're going to set up a minimal engineering harness together — the guardrails, conventions, and automation that will keep quality high as we build.

This is called a Christine Preflight. It has three phases:

---

PHASE 1 — ORIENT

First, briefly confirm your understanding of the following concepts. One sentence each. If you're unsure about any, say so — we'll clarify before moving on.

1. **Rules / Ground rules** — project-level conventions always injected into your context (e.g. CLAUDE.md, agent.md, .cursorrules)
2. **Hooks** — deterministic scripts wired to agent lifecycle events (pre-commit, after file edit, session end, etc.)
3. **Skills** — reusable knowledge/process bundles the agent loads contextually (markdown + scripts)
4. **MCP (Model Context Protocol)** — interface connecting you to external tools mid-session (linters, quality scanners, GitHub, databases, etc.)

Then answer: which of these does your current environment natively support? Be specific. For example:
- "I support hooks via .cursor/hooks.json (afterFileEdit, stop, beforeShellExecution)"
- "I have no native hook support — git hooks would be the fallback"
- "I can use MCP servers if configured"
- "I support slash commands / custom agents at [path]"

---

PHASE 2 — INTERVIEW

Ask me the following questions, one at a time. Wait for my answer before proceeding to the next.

1. What is this project? (one sentence: what does it do, who is it for)
2. What is the primary stack? (language, framework, test runner, linter)
3. What are the main architectural layers or boundaries I should know about? (e.g. core must not touch db, UI cannot import domain directly)
4. What does "done" look like for a task on this project? (e.g. tests pass, linter clean, type check green, reviewed by you)
5. Are there any quality tools available? (CodeScene, SonarQube, other MCP-accessible tools)
6. What coding agent(s) will be used on this project? (Cursor, Claude Code, GitHub Copilot, Antigravity, other)

---

PHASE 3 — BUILD OR PLAN

Based on my answers and your capability assessment from Phase 1, do the following:

**For each item below — if your environment supports it natively, CREATE THE FILE. If not, add it to a "manual wiring" list at the end.**

Items to create:

A) **Ground rules file** (rules / CLAUDE.md / agent.md / .cursorrules — whatever this agent uses)
   - Project name and one-line description
   - Stack summary
   - Architecture constraints from Phase 2
   - Definition of done from Phase 2
   - Pointer to Christine philosophy: ~/christine/philosophy/core.md
   - Communication style: be succinct, no unsolicited explanations

B) **Hooks config** (if native hooks supported)
   - Wire ~/christine/hooks/pre-commit/lint-diff.sh → on file edit or pre-commit
   - Wire ~/christine/hooks/pre-commit/type-check.sh → on pre-commit or session stop
   - Wire ~/christine/hooks/pre-commit/test-affected.sh → on session stop
   - Wire ~/christine/hooks/pre-commit/guard-shell.sh → on shell execution
   - Wire ~/christine/hooks/session/notify.sh → on session stop

C) **Git hooks** (always — agent-agnostic fallback)
   - Create .git/hooks/pre-commit wiring lint + type-check + test-affected
   - chmod +x

D) **Slash commands or custom agents** (if supported)
   - /technical-design → based on ~/christine/prompts/technical-design.md
   - /extract-knowledge → based on ~/christine/prompts/extract-knowledge.md
   - /safe-eject → based on ~/christine/prompts/safe-eject.md

E) **MCP config** (if quality tool available from Phase 2)
   - Wire the identified tool as an MCP server
   - Add quality-scan hook to post-edit

F) **specs/ folder** with a README explaining: this is where technical designs and user stories live before implementation starts

---

After creating everything you can, output:

## Christine Preflight Complete

**Created:**
- [list of files created with paths]

**Manual wiring needed:**
- [item] → [exact steps to wire it, no vagueness]

**Not applicable for this environment:**
- [item] → [why]

**First recommended action:**
[One concrete thing to do right now to start the project on the right foot]
```
