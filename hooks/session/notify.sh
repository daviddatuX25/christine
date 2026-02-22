#!/bin/bash
# christine/hooks/session/notify.sh
#
# Fire a notification when the agent session ends (stop event).
# So you don't have to babysit it.
# Works on macOS. Linux variant included as fallback.

# macOS
if command -v osascript &>/dev/null; then
  osascript -e 'display notification "Christine is done. Come check." with title "Agent" sound name "Glass"'
  exit 0
fi

# Linux (notify-send)
if command -v notify-send &>/dev/null; then
  notify-send "Agent" "Christine is done. Come check."
  exit 0
fi

# Fallback: terminal bell
echo -e "\a"
echo "[NOTIFY] Session ended."
exit 0
