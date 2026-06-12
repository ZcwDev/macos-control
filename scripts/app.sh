#!/bin/bash
# Activate (focus) an application by name. Usage: app.sh "Safari"
set -euo pipefail
NAME="${1:?need app name}"
# Escape backslashes and double quotes for safe AppleScript string interpolation.
esc=${NAME//\\/\\\\}; esc=${esc//\"/\\\"}
osascript -e "tell application \"$esc\" to activate"
echo "activated: $NAME"
