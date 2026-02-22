#!/bin/bash
# christine/hooks/pre-commit/guard-shell.sh
#
# Block destructive shell commands before the agent runs them.
# Called by Cursor's beforeShellExecution hook.
# Reads command from stdin as JSON: {"command": "..."}
# Returns JSON: {"continue": true/false, "permission": "allow"/"deny", "userMessage": "..."}

# Read stdin
INPUT=$(cat)
CMD=$(echo "$INPUT" | grep -o '"command":"[^"]*"' | sed 's/"command":"//;s/"//')

# --- Blocklist: destructive patterns ---
BLOCKED=0
REASON=""

# rm -rf on root or home
if echo "$CMD" | grep -Eq "rm -rf[[:space:]]*/[^/]"; then
  BLOCKED=1; REASON="Blocked: rm -rf on root path"
fi

# Force push to main/master
if echo "$CMD" | grep -Eq "git push.*--force.*(main|master)"; then
  BLOCKED=1; REASON="Blocked: force push to main/master"
fi

# Drop database
if echo "$CMD" | grep -Eq "DROP DATABASE|drop database"; then
  BLOCKED=1; REASON="Blocked: DROP DATABASE detected"
fi

# Truncate all tables
if echo "$CMD" | grep -Eq "TRUNCATE|truncate" && echo "$CMD" | grep -Eq "table|TABLE"; then
  BLOCKED=1; REASON="Blocked: TRUNCATE TABLE detected"
fi

# --- Response ---
if [ $BLOCKED -eq 1 ]; then
  printf '{"continue": false, "permission": "deny", "userMessage": "%s"}\n' "$REASON"
  exit 0
fi

printf '{"continue": true, "permission": "allow"}\n'
exit 0
