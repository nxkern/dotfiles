#!/usr/bin/env bash

check_cancel() {
    if [ -z "$1" ]; then exit 1; fi
}

TOKEN_FILE="$HOME/.config/sops-nix/secrets/memos_api"
ERROR_DIR="$HOME/Documents/error-memos"
ERROR_FILE="$ERROR_DIR/$(date +%Y%m%d_%H%M%S).txt"

export GPG_TTY=$(tty)

TOKEN=$(cat "$TOKEN_FILE")

DESCRIPTION=$(echo "" | fuzzel -d -p "Description Memo: "); check_cancel "$DESCRIPTION"
TAG=$(echo "" | fuzzel -d -p "Tag: "); check_cancel "$TAG"
VISIBILITY=$(printf "Private\nPublic" | fuzzel -d -p "Visibility: "); check_cancel "$VISIBILITY"

BODY="$DESCRIPTION #$TAG"

RESP=$(curl -s -k -X POST "https://memos.nxusdevhome.duckdns.org/api/v1/memos" \
    -H "Authorization: Bearer $TOKEN" \
    -H "Content-Type: application/json" \
    -d "{\"content\": \"$BODY\", \"visibility\": \"$VISIBILITY\" }" 2>&1)

if echo "$RESP" | grep -q '"name":'; then
    notify-send -a "Memos" "New Memo" "Memos created sucessfull"
else
    mkdir -p "$ERROR_DIR"
    echo "$RESP" > "$ERROR_FILE"
    notify-send -a "Memos" "Error" "error create memo read $(basename $ERROR_FILE)"
fi
