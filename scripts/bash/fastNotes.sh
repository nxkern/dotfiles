#!/usr/bin/env bash


check_cancel() {
    if [ -z "$1" ]; then exit 1; fi
}

TITLE=$(echo "" | fuzzel -d -p "✨ Title: "); check_cancel "$TITLE"
DIFFICULTY=$(printf "hard\neasy" | fuzzel -d -p "✨ Difficulty: "); check_cancel "$DIFFICULTY"
IMPORTANT=$(printf "high\nlow" | fuzzel -d -p "✨ Important: "); check_cancel "$IMPORTANT"
STATUS=$(printf "Succes\nInbox\nBlocked\nIn progress\nDone" | fuzzel -d -p "✨ Status: "); check_cancel "$STATUS"
URL=$(echo "" | fuzzel -d -p "✨ URL (optional): ")
CONTENT=$(echo "" | fuzzel -d -p "📝 Details: (optional)")

BODY="---
Nombre: '$TITLE'
Difficulty: $DIFFICULTY
Important: $IMPORTANT
Status: $STATUS
Type:
URL: $URL
---
# $TITLE
$CONTENT"

echo "$BODY" > "$HOME/Documents/vault-obsidian/Mind/Notes/$TITLE.md"
