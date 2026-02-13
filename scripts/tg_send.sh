#!/bin/sh
set -eu

CHAT_ID="$1"
TEXT="$(cat)"

# минимальная валидация
[ -n "${TG_BOT_TOKEN:-}" ] || { echo "TG_BOT_TOKEN is empty" >&2; exit 1; }
[ -n "$CHAT_ID" ] || { echo "chat_id is empty" >&2; exit 1; }

curl -fsS -X POST "https://api.telegram.org/bot${TG_BOT_TOKEN}/sendMessage" \
  -d "chat_id=${CHAT_ID}" \
  --data-urlencode "text=${TEXT}" \
  >/dev/null

