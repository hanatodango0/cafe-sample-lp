#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

if command -v node >/dev/null 2>&1; then
  NODE="node"
elif [ -x "/Applications/Cursor.app/Contents/Resources/app/resources/helpers/node" ]; then
  NODE="/Applications/Cursor.app/Contents/Resources/app/resources/helpers/node"
else
  echo "Node.js が見つかりません。Node をインストールするか、Cursor から実行してください。"
  exit 1
fi

PORT="${PORT:-3000}"
export PORT

"$NODE" preview.js &
SERVER_PID=$!

cleanup() {
  kill "$SERVER_PID" 2>/dev/null || true
}

trap cleanup EXIT INT TERM

sleep 0.4
open "http://localhost:${PORT}"

wait "$SERVER_PID"
