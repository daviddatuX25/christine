#!/bin/bash
# christine/hooks/pre-commit/type-check.sh
#
# Type check changed TypeScript files.
# Silent on pass. Precise on fail.
# Usage: ./type-check.sh [file1 file2 ...]

set -e

if [ "$#" -gt 0 ]; then
  ALL_FILES="$@"
else
  ALL_FILES=$(git diff --name-only HEAD 2>/dev/null || git diff --cached --name-only 2>/dev/null)
fi

TS_FILES=$(echo "$ALL_FILES" | tr ' ' '\n' | grep -E '\.(ts|tsx|mts)$' || true)

if [ -z "$TS_FILES" ]; then
  echo "OK (no TS files changed)"
  exit 0
fi

if ! command -v npx &>/dev/null; then
  echo "SKIP (npx not found)"
  exit 0
fi

# Run tsc in noEmit mode — type check only, no output files
RESULT=$(npx tsc --noEmit 2>&1)
EXIT=$?

if [ $EXIT -eq 0 ]; then
  echo "OK"
  exit 0
else
  echo "[TYPE] $RESULT"
  exit 1
fi
