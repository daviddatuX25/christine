# Bootstrap

> *Christine never lives inside a project. Projects point to her.*

This folder contains template files for initializing Christine into a new project. One file per agent type. Copy the relevant template into your project root, fill in the project-specific parts, done.

When Christine grows — new hooks, new philosophy, new presets — every project that points to her benefits automatically.

---

## Usage

```bash
# Start a new project with Claude Code
cp ~/christine/bootstrap/CLAUDE.md ./CLAUDE.md

# Start a new project with Cursor
mkdir -p .cursor/rules
cp ~/christine/bootstrap/christine.mdc ./.cursor/rules/christine.mdc

# Start a new project with a simple agent or no agent support
cp ~/christine/bootstrap/CONTEXT.md ./CONTEXT.md
```

Then open the file and fill in: project name, stack preset, and which hooks to wire.

---

## Templates in this folder

| File | For |
|---|---|
| `CLAUDE.md` | Claude Code |
| `christine.mdc` | Cursor |
| `CONTEXT.md` | Simple agents / no native rules support |
