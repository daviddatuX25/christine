# Presets

> *Generatable, not precious.*

Stack presets are starting configurations for common setups — linting rules, type configs, folder structures, base hook wiring. They save time at project init but they're not the soul of Christine.

When you start a project with a known stack, pull the relevant preset and adapt it. Don't treat presets as sacred — they're defaults, not decisions.

---

## Available presets

*(None yet — add as you build real projects)*

Planned:

| Preset | Stack |
|---|---|
| `tall/` | TypeScript, Astro, Laravel, Linux |
| `mern/` | MongoDB, Express, React, Node |
| `t3/` | Next.js, tRPC, Tailwind, Prisma |

---

## What a preset contains

```
presets/tall/
├── .eslintrc.js
├── tsconfig.json
├── .editorconfig
├── hooks-wiring.md     ← how to wire Christine's hooks into this stack
└── arch-rules.md       ← recommended architectural constraints for this stack
```

---

*Add presets when you've built the same stack twice and want the setup to be instant the third time.*
