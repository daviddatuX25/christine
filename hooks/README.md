# Hooks

> *Guardrails are only real if they're non-optional.*

Hooks are the enforcement layer. Scripts that fire at defined moments in the agent lifecycle — not suggestions, not prompts. The agent cannot skip them.

---

## What lives here

```
hooks/
├── pre-commit/
│   ├── lint-diff.sh          ← lint changed files (TS + PHP)
│   ├── type-check.sh         ← tsc --noEmit on changed TS files
│   ├── test-affected.sh      ← run tests, strip green noise (Vitest/Jest/Pest)
│   └── guard-shell.sh        ← block destructive shell commands
├── post-edit/
│   └── quality-scan.sh       ← advisory complexity scan (MCP stub ready)
└── session/
    └── notify.sh             ← notify when agent session ends
```

---

## Wiring: Cursor (primary)

```bash
# Project-level (this project only)
mkdir -p .cursor
cp ~/christine/wiring/cursor-hooks.json .cursor/hooks.json

# Global (all your projects)
cp ~/christine/wiring/cursor-hooks.json ~/.cursor/hooks.json
```

**Cursor hook events used:**

| Event | What fires |
|---|---|
| `afterFileEdit` | lint-diff + quality-scan |
| `beforeShellExecution` | guard-shell (blocks destructive commands) |
| `stop` | lint + type-check + test-affected + notify |

> **Note:** Cursor hooks are beta as of v1.7. Check Output → Hooks channel in Cursor for debugging.
> Verify behavior after Cursor upgrades — the API may evolve.

---

## Wiring: Git hooks (agent-agnostic fallback)

Works for Cursor, GitHub Copilot, Antigravity, or any agent without native hook support:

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

Git hooks are the guaranteed fallback. Use them when agent-native hooks aren't stable or available.

---

## The sub-agent verification loop (the pattern hooks enable)

```
main agent decomposes work
  → spawns sub-agent per task (fresh context)
  → afterFileEdit hook: lint + quality scan after each write
  → sub-agent self-corrects until clean
  → stop hook: full lint + type + tests
  → sub-agent reports: green or blocked
main agent integrates
human reviews artifact that already passed all checks
```

---

## Script design rules

- **Silent on pass** — `OK` or nothing. Exit 0.
- **Precise on fail** — file, line, message. No log vomit.
- **Diff-focused** — changed files only
- **No side effects** — validate, don't fix
