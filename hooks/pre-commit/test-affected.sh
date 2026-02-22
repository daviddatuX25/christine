#!/bin/bash
# christine/hooks/pre-commit/test-affected.sh
#
# Run tests related to changed files.
# Silent on pass. Stack trace only on fail.
# Supports: Vitest/Jest (TS), Pest/PHPUnit (PHP)
# Usage: ./test-affected.sh [file1 file2 ...]

set -e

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

# --- TypeScript: Vitest or Jest ---
TS_FILES=$(echo "$ALL_FILES" | tr ' ' '\n' | grep -E '\.(ts|tsx|js|jsx)$' | grep -v '\.test\.' | grep -v '\.spec\.' || true)

if [ -n "$TS_FILES" ] && command -v npx &>/dev/null; then
  # Build related test file patterns from changed source files
  TEST_PATTERNS=$(echo "$TS_FILES" | tr ' ' '\n' | sed 's/\.[^.]*$//' | sed 's|src/||' | awk '{print $1}' | tr '\n' '|' | sed 's/|$//')

  if [ -n "$TEST_PATTERNS" ]; then
    # Try Vitest first
    if [ -f "vitest.config.ts" ] || [ -f "vitest.config.js" ]; then
      RESULT=$(npx vitest run --reporter=verbose 2>&1)
      EXIT=$?
      if [ $EXIT -eq 0 ]; then
        : # silent on pass
      else
        # Strip passing test output, only show failures
        echo "[TEST:TS] $(echo "$RESULT" | grep -A 5 'FAIL\|Error\|×' || echo "$RESULT")"
        FAILED=1
      fi
    # Try Jest
    elif [ -f "jest.config.ts" ] || [ -f "jest.config.js" ] || grep -q '"jest"' package.json 2>/dev/null; then
      RESULT=$(npx jest --passWithNoTests --silent 2>&1)
      EXIT=$?
      if [ $EXIT -eq 0 ]; then
        : # silent on pass
      else
        echo "[TEST:TS] $(echo "$RESULT" | grep -v '^$' | grep -v 'PASS ')"
        FAILED=1
      fi
    fi
  fi
fi

# --- PHP: Pest or PHPUnit ---
PHP_FILES=$(echo "$ALL_FILES" | tr ' ' '\n' | grep -E '\.php$' | grep -v 'Test\.php' || true)

if [ -n "$PHP_FILES" ]; then
  if [ -f "vendor/bin/pest" ]; then
    RESULT=$(./vendor/bin/pest --compact 2>&1)
    EXIT=$?
    if [ $EXIT -ne 0 ]; then
      echo "[TEST:PHP] $(echo "$RESULT" | grep -E 'FAIL|Error|●' | head -20)"
      FAILED=1
    fi
  elif [ -f "vendor/bin/phpunit" ]; then
    RESULT=$(./vendor/bin/phpunit --no-progress 2>&1)
    EXIT=$?
    if [ $EXIT -ne 0 ]; then
      echo "[TEST:PHP] $(echo "$RESULT" | grep -E 'FAIL|Error|F ' | head -20)"
      FAILED=1
    fi
  fi
fi

# --- Result ---
if [ $FAILED -eq 0 ]; then
  echo "OK"
  exit 0
else
  exit 1
fi
