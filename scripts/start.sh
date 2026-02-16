#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
PORT=${KB_PORT:-18892}
PIDFILE=${KB_PIDFILE:-/tmp/openclaw-kb-${PORT}.pid}
LOG=${KB_LOG:-/tmp/openclaw-kb-${PORT}.log}

if [[ -f "$PIDFILE" ]] && kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
  echo "already running pid=$(cat "$PIDFILE")"
  exit 0
fi

nohup python3 scripts/server.py > "$LOG" 2>&1 &
echo $! > "$PIDFILE"
echo "started pid=$(cat "$PIDFILE") url=http://0.0.0.0:${PORT}"
