#!/bin/bash
# High-detail zoom of a small region around (X,Y), with the mouse cursor visible.
# Use to verify/refine a click target precisely. Usage: zoom.sh X Y [W] [H]
# X,Y,W,H are LOGICAL points. Default region 240x160.
set -euo pipefail
X="${1:?need X}"; Y="${2:?need Y}"; W="${3:-240}"; H="${4:-160}"
OX=$(( X - W/2 )); OY=$(( Y - H/2 ))
[ "$OX" -lt 0 ] && OX=0
[ "$OY" -lt 0 ] && OY=0
OUT="/tmp/macos-control/zoom-$(date +%H%M%S).jpg"
mkdir -p "$(dirname "$OUT")"
# -C captures the cursor so you can see exactly where a click would land.
screencapture -x -C -tjpg -R "$OX,$OY,$W,$H" "$OUT"
if [ ! -s "$OUT" ]; then
  echo "Zoom capture failed. Grant Cursor 'Screen Recording' permission." >&2
  exit 1
fi
sips -s formatOptions 70 "$OUT" >/dev/null 2>&1 || true
echo "$OUT"
echo "region_origin=$OX,$OY size=${W}x${H}"
echo "map: abs_x=$OX+fx*$W  abs_y=$OY+fy*$H   (fx,fy = fractional position in image)"
