#!/usr/bin/env bash
# Headless Chrome screenshot helper.
# Usage: ./screenshot.sh <url> [label] [--mobile]
set -euo pipefail

URL="${1:-http://localhost:3000}"
LABEL=""
WIDTH=1440
HEIGHT=900

shift || true
for arg in "$@"; do
  case "$arg" in
    --mobile) WIDTH=390; HEIGHT=4000 ;;
    --tall)   HEIGHT=2400 ;;
    --full)   HEIGHT=6000 ;;
    *) LABEL="-$arg" ;;
  esac
done

DIR="$(cd "$(dirname "$0")" && pwd)/temporary screenshots"
mkdir -p "$DIR"

N=1
while [ -e "$DIR/screenshot-$N$LABEL.png" ]; do
  N=$((N+1))
done
OUT="$DIR/screenshot-$N$LABEL.png"

CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
"$CHROME" \
  --headless=new \
  --hide-scrollbars \
  --disable-gpu \
  --no-sandbox \
  --window-size=${WIDTH},${HEIGHT} \
  --virtual-time-budget=4000 \
  --screenshot="$OUT" \
  "$URL" >/dev/null 2>&1

echo "$OUT"
