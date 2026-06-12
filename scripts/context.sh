#!/bin/bash
# Situational awareness: frontmost app, window title, mouse pos, display scale + logical size.
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$DIR/_lib.sh"

front=$(osascript -e 'tell application "System Events" to get name of first application process whose frontmost is true' 2>/dev/null || echo "?")
title=$(osascript -e 'tell application "System Events" to tell (first application process whose frontmost is true) to try
  get title of front window
on error
  return "(no window)"
end try' 2>/dev/null || echo "?")
mouse=$("$CLICLICK" p 2>/dev/null || echo "?")

echo "frontmost_app : $front"
echo "window_title  : $title"
echo "mouse_point   : $mouse"
echo "logical_size  : $(logical_size)"
