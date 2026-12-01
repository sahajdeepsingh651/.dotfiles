#!/usr/bin/env bash
# Stop hook: desktop notification when Claude finishes a turn.
input=$(cat)
proj=$(basename "$(printf '%s' "$input" | python3 -c 'import sys,json;print(json.load(sys.stdin).get("cwd",""))' 2>/dev/null)")
notify-send -a "Claude Code" -i dialog-information "Claude finished" "${proj:-task} — ready for input" 2>/dev/null
exit 0
