# Scripts

> *If there's a deterministic tool for the job, don't prompt the model — run the tool.*

Scripts are Christine's utility belt. Each one wraps a deterministic tool and makes it agent-friendly: quiet on success, precise on failure, operating on the diff.

---

## Design rules for every script here

- **Input: changed files** — accept a list of files or detect via `git diff --name-only`
- **Output on pass:** one line max, or silence. Exit 0.
- **Output on fail:** only what broke. File, line, message. No verbose logs.
- **No side effects** — scripts validate, they don't fix (that's the agent's job)

---

## Scripts in this folder

*(None yet — added as needed)*

Planned:

| Script | Wraps | Purpose |
|---|---|---|
| `lint-diff.sh` | eslint / ruff / etc. | Lint only changed files |
| `typecheck.sh` | tsc / mypy / etc. | Type check changed files |
| `test-affected.sh` | jest / pytest / etc. | Run tests related to changes |
| `scan-secrets.sh` | gitleaks / trufflehog | Detect secrets before commit |
| `arch-check.sh` | ArchUnit or custom | Validate layer dependencies |

---

## Template: a minimal wrapper script

```bash
#!/bin/bash
# Usage: ./lint-diff.sh [file1 file2 ...]
# If no args, detects changed files via git

set -e

FILES=${@:-$(git diff --name-only HEAD | grep '\.ts$')}

if [ -z "$FILES" ]; then
  echo "OK (no relevant files changed)"
  exit 0
fi

RESULT=$(npx eslint $FILES 2>&1)
EXIT=$?

if [ $EXIT -eq 0 ]; then
  echo "OK"
else
  echo "$RESULT"
  exit 1
fi
```

---

*Add scripts here when a guardrail needs to become real.*
