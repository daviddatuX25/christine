# Philosophy: Core

> *"Don't move up by lowering the bar."*

This is the document that keeps Christine honest. It's the engineering beliefs that, when violated, produce future cleanup disguised as progress. It grows as you grow — but slowly, deliberately. Nothing gets added here unless it's been tested against reality.

---

## The Foundational Rule

**More autonomy requires more constraints, not fewer.**

Going agentic doesn't mean going loose. It means the feedback loops have to be tighter, the checks more deterministic, and the guardrails non-negotiable — precisely *because* you're not watching every move.

Speed without direction isn't velocity. The agent can go fast. Your job is to make sure it goes fast in the right direction, and hits a wall when it drifts — not when you review it three days later.

---

## On Quality

**The bar does not move because the code was written by a machine.**

Common rationalizations to reject:
- *"Source code doesn't need to be readable by humans anymore."*
- *"We'll clean it up later."*
- *"100% coverage. These tests are probably fine."*
- *"We'll deal with architecture drift after we ship."*

These are not shortcuts. They are loans you take out against your own future, at a high interest rate.

Agentic coding can generate technical debt faster than any human team. The velocity is real. So is the cost of unexamined output at scale.

---

## On Guardrails

**Deterministic tools over hopeful prompting.**

If there is a tool for the job, use the tool. Don't write a prompt and hope the agent complies. A linter enforces. A type system enforces. A compiler enforces. A hook fires. A prompt *suggests*.

Guardrails must be:
- **Deterministic** — they produce the same result every time, regardless of the agent's mood
- **Non-optional** — hooks, not reminders
- **Diff-focused** — validate what changed, not the entire world
- **Signal-rich** — when green, silence. When failing, precision. Don't flood the context window with noise.
- **Shifted left** — inside the agent loop, not at PR time

---

## On the Type System

**A compiler is your first line of defence in the age of slop.**

Primitive obsession is a vulnerability. `string`, `int`, `bool` everywhere means the agent can swap arguments, confuse IDs, pass a `BlobUri` where a `DocumentName` belongs — and it compiles, looks fine in review, and silently corrupts production data.

Domain types are cheap. The agent can generate them. But they have to exist for the compiler to protect you.

When you model your domain in types:
- Silly mistakes become compile errors
- Reviews become faster because you don't mentally simulate what a string represents
- The codebase becomes self-documenting
- You need fewer tests for structural correctness

---

## On Tests

**Tests should survive refactoring.**

If your tests change every time you refactor, they're not guarding behaviour — they're guarding your current implementation. That's a maintenance tax disguised as safety.

Think in scenarios, not in methods:
- What are the distinct use cases?
- What behaviours must remain true regardless of how the internals are structured?
- What would a user of this system notice if it broke?

Write fewer, better tests. The agent can generate a thousand tests in seconds. Most of them will be fragile mirrors of the code. A small number of scenario-driven tests through public APIs will outlive all of them.

---

## On Architecture

**Encode constraints. Don't diagram them and hope.**

Diagrams are for understanding. Rules are for enforcement. If you have architectural constraints — no UI touching the data layer, no cross-module access outside defined interfaces, hexagonal layering — express them as executable tests that run inside the agent loop.

A constraint that lives only in a diagram or a team wiki is not a constraint. It's a suggestion.

---

## On Growing the Agentic Layer

**Grow incrementally. Diagnose before adding.**

The right question is always: *where is quality failing right now?*

- Regressions slipping through → invest in tests
- Insecure patterns appearing → invest in scanning
- Architecture drifting → invest in dependency checks
- Messy diffs → invest in formatting and linting

Don't design the perfect pipeline upfront. Add one guardrail, make it real, let it compound. Each one becomes reusable across projects, across repos, across future stacks.

---

## On Integration

**Merge frequently. Branches live in hours, not days.**

With agentic tooling, the volume and parallelism of change is high. If you compensate by batching larger chunks of isolated work, you get harder merges, longer stabilization, more regressions.

Trunk-based development. Parallel change patterns. Feature toggles. Work sliced much smaller than any typical spec you'll see in an AI tutorial.

If CI isn't continuous, the rest of the guardrails are duct tape on a cracked foundation.

---

## Things to Add Later

*(Sections that belong here but need more lived experience before being written)*

- On cognitive debt — understanding vs. just shipping
- On prompt engineering as specification — writing intent precisely
- On when to throw away the artifact and fix the process
- On MCP and tooling as a first-class part of the agentic layer

---

*Last updated: v0.1 — seeded February 2026*
