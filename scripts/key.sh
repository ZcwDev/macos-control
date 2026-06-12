#!/bin/bash
# Press keys / shortcuts via osascript (reliable; cliclick's kp:return is often
# ignored by apps). Usage: key.sh [modifiers...] KEY
#   key.sh return            -> press Return (sends/submits in most apps)
#   key.sh cmd c             -> Cmd+C
#   key.sh cmd shift 4       -> Cmd+Shift+4
# Modifiers: cmd ctrl alt shift.
# Named keys: return enter esc tab space delete arrow-up arrow-down arrow-left arrow-right
set -euo pipefail
[ "$#" -ge 1 ] || { echo "need at least one key" >&2; exit 1; }

mods=(); key=""
for arg in "$@"; do
  case "$arg" in
    cmd|ctrl|alt|shift) mods+=("$arg") ;;
    *) key="$arg" ;;
  esac
done
[ -n "$key" ] || { echo "no main key given" >&2; exit 1; }

usingClause=""
for m in "${mods[@]:-}"; do
  case "$m" in
    cmd) md="command down" ;; ctrl) md="control down" ;;
    alt) md="option down" ;; shift) md="shift down" ;; *) md="" ;;
  esac
  [ -z "$md" ] && continue
  if [ -z "$usingClause" ]; then usingClause="$md"; else usingClause="$usingClause, $md"; fi
done
[ -n "$usingClause" ] && usingClause=" using {$usingClause}"

code=""
case "$key" in
  return) code=36 ;; enter) code=76 ;; esc) code=53 ;; tab) code=48 ;;
  space) code=49 ;; delete) code=51 ;;
  arrow-up) code=126 ;; arrow-down) code=125 ;; arrow-left) code=123 ;; arrow-right) code=124 ;;
esac

if [ -n "$code" ]; then
  osascript -e "tell application \"System Events\" to key code $code$usingClause"
else
  # Escape backslashes and double quotes for safe AppleScript string interpolation.
  esc=${key//\\/\\\\}; esc=${esc//\"/\\\"}
  osascript -e "tell application \"System Events\" to keystroke \"$esc\"$usingClause"
fi
echo "pressed: ${mods[*]:-} $key"
