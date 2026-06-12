#!/bin/bash
# Capture the full screen as a downscaled JPEG and print its path + the logical
# screen size. Coordinates are FRACTIONS of the logical screen, so low resolution
# does NOT affect click accuracy. Override width: MACOS_CONTROL_MAXW=1800 screenshot.sh
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$DIR/_lib.sh"
OUT="${1:-/tmp/macos-control/shot-$(date +%Y%m%d-%H%M%S).jpg}"
MAXW="${MACOS_CONTROL_MAXW:-1280}"
mkdir -p "$(dirname "$OUT")"
# -tjpg: capture straight to JPEG (smaller). -x silent, -o no shadow.
screencapture -x -o -tjpg "$OUT"
if [ ! -s "$OUT" ]; then
  echo "Screenshot empty or failed. Grant Cursor 'Screen Recording' permission and restart." >&2
  exit 1
fi
# Shrink + compress for cheap reads (no-op if already narrower).
sips -Z "$MAXW" -s formatOptions 60 "$OUT" >/dev/null 2>&1 || true
echo "$OUT"
echo "logical_size=$(logical_size)   # click X = fx*W, Y = fy*H (fx,fy = fraction in image)"
