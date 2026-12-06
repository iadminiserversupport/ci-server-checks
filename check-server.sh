#!/usr/bin/env bash
set -euo pipefail

HOST="${1:-127.0.0.1}"
PORT="${2:-22}"
TIMEOUT="${3:-5}"

if command -v nc >/dev/null 2>&1; then
  nc -z -w "$TIMEOUT" "$HOST" "$PORT"
elif command -v timeout >/dev/null 2>&1 && command -v bash >/dev/null 2>&1; then
  timeout "$TIMEOUT" bash -c ":</dev/tcp/$HOST/$PORT"
else
  echo "No TCP check utility available" >&2
  exit 1
fi

echo "OK: $HOST:$PORT reachable"
