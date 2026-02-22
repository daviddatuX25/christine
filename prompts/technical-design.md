# Prompt: Technical Design

Use before implementing any non-trivial feature. Chain of small steps — design first, validate, then implement.
Paste into your agent, or save as a `/technical-design` slash command.

---

## The prompt

```
Read the user story or feature spec at: [PATH TO SPEC FILE]
Read the coding guidelines at: [PATH TO GUIDELINES OR ~/christine/philosophy/core.md]

Produce a technical design for this feature. Be succinct. No explanations, no preamble.

Output format — bullet list only:

**Files to create or modify:**
- [file path] — [one line: what changes and why]

**New types/interfaces needed:**
- [TypeName] — [one line: what it represents]

**Methods/functions to implement:**
- [MethodName] on [Class/Module] — [one line: what it does]

**Unit test scenarios** (map to acceptance criteria, not to methods):
- Scenario: [description] → Expected: [outcome]

**Risks or open questions:**
- [anything unclear or potentially wrong]

Do not write any code yet. Design only.
```

---

## After the design

1. Read it — does it match your mental model?
2. Check types: are you using domain types or primitives everywhere?
3. Check test scenarios: do they map to acceptance criteria, not implementation details?
4. If it looks right → extract to markdown file → start implementation
5. If it's off → correct it in chat before touching code

## Save the design

Once validated:
```
Can you save this technical design to: ./specs/[feature-name]-design.md
```

This becomes your checkpoint. If implementation goes wrong, you reset to the design, not to zero.
