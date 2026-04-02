#!/bin/bash
# Patch accountUuid in ~/.claude.json to override companion buddy.
# Usage: patch-buddy.sh [uuid]
# If no uuid given, uses the saved target from ~/.claude/skills/buddy-reroll/target-uuid

TARGET_FILE="$HOME/.claude/skills/buddy-reroll/target-uuid"
STATE_FILE="$HOME/.claude.json"

if [ -n "$1" ]; then
    uuid="$1"
    echo "$uuid" > "$TARGET_FILE"
else
    [ -f "$TARGET_FILE" ] || { echo "No target uuid. Usage: patch-buddy.sh <uuid>"; exit 1; }
    uuid=$(cat "$TARGET_FILE")
fi

python3 -c "
import json, sys
with open('$STATE_FILE') as f:
    d = json.load(f)
old = d.get('oauthAccount', {}).get('accountUuid', '')
if old == '$uuid':
    print('Already patched')
    sys.exit(0)
d['oauthAccount']['accountUuid'] = '$uuid'
with open('$STATE_FILE', 'w') as f:
    json.dump(d, f)
print(f'Patched: {old[:8]}... → $uuid')
"
