#!/bin/bash
# christine/hooks/pre-commit/lint-diff.sh
#
# Lint only changed files. Silent on pass. Precise on fail.
# Supports: TypeScript (ESLint), PHP (Pint), or both.
# Usage: ./lint-diff.sh [file1 file2 ...]
#        If no args, detects changed files via git.

set -e

# --- Detect changed files ---
if [ "$#" -gt 0 ]; then
  ALL_FILES="$@"
else
  ALL_FILES=$(git diff --name-only HEAD 2>/dev/null || git diff --cached --name-only 2>/dev/null)
fi

if [ -z "$ALL_FILES" ]; then
  echo "OK (no changed files)"
  exit 0
fi

FAILED=0

# --- TypeScript / JavaScript (ESLint) ---
TS_FILES=$(echo "$ALL_FILES" | tr ' ' '\n' | grep -E '\.(ts|tsx|js|jsx|mts|mjs)$' || true)

if [ -n "$TS_FILES" ] && command -v npx &>/dev/null; then
  RESULT=$(echo "$TS_FILES" | xargs npx eslint --no-eslintrc -c .eslintrc* 2>&1 || true)
  # Fallback: try without config flag if no config found
  if echo "$RESULT" | grep -q "No eslint configuration found"; then
    RESULT=$(echo "$TS_FILES" | xargs npx eslint 2>&1 || true)
  fi
  EXIT=$?
  if [ $EXIT -ne 0 ] && [ -n "$RESULT" ]; then
    echo "[LINT:TS] $RESULT"
    FAILED=1
  fi
fi

# --- PHP (Laravel Pint) ---
PHP_FILES=$(echo "$ALL_FILES" | tr ' ' '\n' | grep -E '\.php$' || true)

if [ -n "$PHP_FILES" ] && [ -f "vendor/bin/pint" ]; then
  RESULT=$(echo "$PHP_FILES" | xargs ./vendor/bin/pint --test 2>&1)
  EXIT=$?
  if [ $EXIT -ne 0 ]; then
    echo "[LINT:PHP] $RESULT"
    FAILED=1
  fi
fi

# --- Result ---
if [ $FAILED -eq 0 ]; then
  echo "OK"
  exit 0
else
  exit 1
fi
