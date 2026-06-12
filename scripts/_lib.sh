#!/bin/bash
# Shared helpers: locate cliclick robustly (PATH may lack /opt/homebrew/bin).
find_cliclick() {
  if command -v cliclick >/dev/null 2>&1; then
    command -v cliclick
  elif [ -x /opt/homebrew/bin/cliclick ]; then
    echo /opt/homebrew/bin/cliclick
  elif [ -x /usr/local/bin/cliclick ]; then
    echo /usr/local/bin/cliclick
  else
    echo "cliclick not found. Install with: brew install cliclick" >&2
    exit 1
  fi
}
CLICLICK="$(find_cliclick)"

# Logical screen size "WxH" in points (what cliclick/click use). Finder desktop
# bounds report the active scaled resolution directly and reliably.
logical_size() {
  local b w h sp looks nat
  b=$(osascript -e 'tell application "Finder" to get bounds of window of desktop' 2>/dev/null)
  w=$(awk -F', *' '{print $3}' <<<"$b"); h=$(awk -F', *' '{print $4}' <<<"$b")
  if [ -n "$w" ] && [ -n "$h" ]; then echo "${w}x${h}"; return; fi
  # Fallbacks if Finder is unavailable.
  sp=$(system_profiler SPDisplaysDataType 2>/dev/null)
  looks=$(awk '/UI Looks like:/{print $4"x"$6; exit}' <<<"$sp")
  if [ -n "$looks" ]; then echo "$looks"; return; fi
  nat=$(awk '/Resolution:/{print $2; exit}' <<<"$sp")
  if grep -q Retina <<<"$sp" && [ -n "$nat" ]; then echo "$((nat/2))x?"; else echo "${nat:-?}x?"; fi
}
