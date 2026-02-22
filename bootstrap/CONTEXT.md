# Project Context: [PROJECT NAME]

> For agents without native rules or hooks support. Include this file in your context at session start.
> Replace everything in [brackets], then delete this line.

---

## Engineering conventions

This project follows the Christine engineering philosophy. Key principles in effect:

**On quality:** The bar does not move because the code was written by a machine. Prioritize readability, maintainability, and correctness over speed of output.

**On tools:** Use deterministic tools for their intended jobs — linters lint, type checkers type-check, test runners run tests. Do not approximate these in generated prose.

**On types:** Model the domain in types, not primitives. Swapped arguments, confused IDs, and misused strings are compile errors — not runtime surprises.

**On tests:** Think in scenarios, not in methods. A test should survive internal refactoring. If it doesn't, it's testing implementation, not behavior. Prefer a small number of high-quality scenario tests over broad coverage of uncertain value.

**On architecture:** Respect the layer boundaries defined below. If a constraint can be encoded as an automated check, it should be.

---

## Stack

**Languages:** [e.g. TypeScript + Node]
**Frameworks:** [e.g. Next.js, Express]
**Test runner:** [e.g. Vitest]
**Linter:** [e.g. ESLint + Prettier]

---

## Architecture constraints

[Define boundaries here. Example:]
- `core/` must not import from `db/` or `api/`
- No direct cross-module imports — go through defined interfaces
- [Add project-specific rules]

---

## Before marking any task done

Confirm:
- [ ] Code compiles without errors
- [ ] Linter passes on changed files
- [ ] Relevant tests pass
- [ ] No new primitive obsession introduced — domain types used where appropriate
- [ ] Architecture constraints respected

---

## Project-specific notes

[Anything unique to this project — domain context, known constraints, prior decisions]
