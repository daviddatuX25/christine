#!/bin/bash
# christine/hooks/post-edit/quality-scan.sh
#
# Quality scan stub — wire this to CodeScene or SonarQube MCP when ready.
# Currently: runs basic complexity checks with available local tools.
# Future: replace with MCP server call for real-time score feedback.
#
# Usage: ./quality-scan.sh [file1 file2 ...]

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

# --- TODO: Replace this block with MCP quality tool call ---
# Example (CodeScene MCP — when available):
#   SCORE=$(curl -s http://localhost:MCP_PORT/analyze --data "{\"files\": [\"$ALL_FILES\"]}" | jq '.score')
#   if [ "$SCORE" -lt 7 ]; then
#     echo "[QUALITY] Score $SCORE/10 — below threshold. Review complexity."
#     exit 1
#   fi
# -----------------------------------------------------------

# Current: flag files over a rough line-count complexity threshold
WARNED=0
for FILE in $ALL_FILES; do
  if [ -f "$FILE" ]; then
    LINES=$(wc -l < "$FILE")
    if [ "$LINES" -gt 300 ]; then
      echo "[QUALITY] $FILE is $LINES lines — consider splitting"
      WARNED=1
    fi
  fi
done

if [ $WARNED -eq 0 ]; then
  echo "OK"
fi

# Exit 0 always for now — this is advisory until MCP tool is wired
exit 0
