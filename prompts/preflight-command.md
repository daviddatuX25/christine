# /preflight

Runs Christine's project initialization interview. Detects agent capabilities, asks setup questions, then creates what it can and lists what needs manual wiring.

---

## What this command does

1. **Orients** — confirms understanding of rules, hooks, skills, MCP and detects what this environment supports natively
2. **Interviews** — asks 6 focused questions about this project
3. **Builds or plans** — creates supported files automatically, lists manual steps for everything else

---

## Usage

At the start of any new project, run:
```
/preflight
```

No arguments needed. The command will ask everything it needs.

---

## The command

```markdown
<christine-preflight>

PHASE 1 — CAPABILITY CHECK

Before anything else, confirm your understanding of:
- Rules/ground rules: always-injected project conventions
- Hooks: deterministic scripts on agent lifecycle events
- Skills: contextual knowledge/process bundles
- MCP: protocol connecting you to external tools mid-session

Then list exactly what this environment supports natively:
- Which hook events are available (if any)
- Whether slash commands / custom agents are supported and where they live
- Whether MCP servers can be configured and how
- What the ground rules file is called in this environment

---

PHASE 2 — PROJECT INTERVIEW

Ask these questions one at a time. Wait for each answer.

Q1: What is this project? (one sentence)
Q2: Primary stack — language, framework, test runner, linter?
Q3: Architectural boundaries I must respect?
Q4: Definition of done for a task?
Q5: Any quality tools available — CodeScene, SonarQube, other MCP tools?
Q6: Which coding agents will be used on this project?

---

PHASE 3 — CREATE OR PLAN

For each item: if natively supported → create the file now.
If not → add to manual wiring list with exact steps.

[ ] Ground rules file — project name, stack, constraints, definition of done,
    pointer to ~/christine/philosophy/core.md, noise cancellation instruction

[ ] Hooks config — wire Christine's scripts:
    - lint-diff.sh → after file edit or pre-commit
    - type-check.sh → pre-commit or session stop  
    - test-affected.sh → session stop
    - guard-shell.sh → before shell execution
    - notify.sh → session stop

[ ] Git pre-commit hook — always, regardless of agent support:
    lint-diff + type-check + test-affected, chmod +x

[ ] Slash commands:
    - /technical-design from ~/christine/prompts/technical-design.md
    - /extract-knowledge from ~/christine/prompts/extract-knowledge.md
    - /safe-eject from ~/christine/prompts/safe-eject.md

[ ] MCP quality tool — if identified in Q5, wire as MCP server
    and add to post-edit hook

[ ] specs/ folder with README — home for user stories and technical designs

---

OUTPUT FORMAT

## Christine Preflight Complete

**Created:**
- [file path] — [what it is]

**Manual wiring needed:**
- [item] → [exact steps, no vagueness]

**Not applicable:**
- [item] → [reason]

**First recommended action:**
[One concrete next step]

</christine-preflight>
```

---

## Where to save this as a slash command

**Claude Code:**
```bash
mkdir -p .claude/commands
cp ~/christine/prompts/preflight-command.md .claude/commands/preflight.md
```

**Cursor (custom agent):**
```bash
mkdir -p .cursor/rules
# Add as a rule file or custom agent in Cursor settings
```

**GitHub Copilot:**
```bash
mkdir -p .github/copilot
cp ~/christine/prompts/preflight-command.md .github/copilot/preflight.md
```
