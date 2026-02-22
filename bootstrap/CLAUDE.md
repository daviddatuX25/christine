# Project: [PROJECT NAME]

> Replace everything in [brackets]. Delete this line when done.

---

## Christine

This project follows Christine engineering conventions.

- Philosophy: ~/christine/philosophy/core.md
- Agentic stack model: ~/christine/philosophy/on-the-agentic-stack.md
- Working patterns: ~/christine/philosophy/on-working-with-agents.md

When in doubt about quality, test approach, or architecture — defer to Christine.

---

## Stack

**Preset:** [TALL / MERN / T3 / custom]
**Languages:** [e.g. TypeScript, PHP]
**Frameworks:** [e.g. Next.js, Laravel]
**Test runner:** [Vitest / Jest / Pest / PHPUnit]
**Linter:** [ESLint + Prettier / Pint]

---

## Hooks

Christine hooks are active on this project. They are non-optional.

**Cursor (primary):**
```bash
cp ~/christine/wiring/cursor-hooks.json .cursor/hooks.json
```

**Git hooks (fallback / other agents):**
```bash
chmod +x ~/christine/hooks/pre-commit/*.sh
cat > .git/hooks/pre-commit << 'EOF'
#!/bin/bash
bash ~/christine/hooks/pre-commit/lint-diff.sh || exit 1
bash ~/christine/hooks/pre-commit/type-check.sh || exit 1
bash ~/christine/hooks/pre-commit/test-affected.sh || exit 1
EOF
chmod +x .git/hooks/pre-commit
```

**What fires:**
- After every file edit → lint + quality scan
- Before shell execution → guard against destructive commands
- On session stop → full lint + type check + tests + notify

---

## Architecture constraints

[Define layer boundaries here. Example:]
- `core/` must not import from `db/` or `api/`
- No cross-module imports except through defined interfaces

Encode these as automated dependency checks when the codebase grows large enough to warrant it.

---

## Test approach

Think in scenarios, not methods or classes.

Key scenarios for this project:
- [Scenario 1 — e.g. "User adds item to basket → item appears in basket state"]
- [Scenario 2]
- [Add as domain becomes clear]

Tests must survive refactoring. If a test breaks on an internal restructure with no behavior change, it is the wrong test.

---

## Sub-agent instructions

When spawning sub-agents:
1. Each sub-agent starts fresh — include all relevant constraints in the task prompt
2. Every sub-agent must complete: compile → lint → tests
3. Report back: **green** or **blocked with specific reason**
4. Do not mark a task done until all checks pass

---

## Prompts available

- Extract knowledge at session end: ~/christine/prompts/extract-knowledge.md
- Safe eject when context is full: ~/christine/prompts/safe-eject.md
- Technical design before implementation: ~/christine/prompts/technical-design.md

---

## Communication style

Be succinct. Do not explain your reasoning unless asked. Do not summarize what you just did. Output the artifact and stop.

---

## Project-specific notes

[Domain context, known constraints, prior decisions Christine doesn't know about.]
