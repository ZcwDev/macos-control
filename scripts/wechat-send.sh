#!/bin/bash
# Send a WeChat message in ONE command (fewer approvals, no mid-task focus loss).
# Usage: wechat-send.sh "联系人名" "消息内容"
# Coordinates are calibrated for the current WeChat window placement; override via env
# if the window moves: WX_SEARCH="x,y" WX_CONTACT="x,y" WX_INPUT="x,y".
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

NAME="${1:?need contact name}"; MSG="${2:?need message}"
SEARCH="${WX_SEARCH:-330,188}"
CONTACT="${WX_CONTACT:-320,268}"
INPUT="${WX_INPUT:-754,690}"

paste() { local t=${1//\\/\\\\}; t=${t//\"/\\\"}; osascript -e "set the clipboard to \"$t\""; "$DIR/key.sh" cmd v >/dev/null; }
enter() { osascript -e 'tell application "System Events" to key code 36'; }

open -a 微信; sleep 2                              # front WeChat (also fixes focus)
"$DIR/click.sh" ${SEARCH/,/ } >/dev/null; sleep 1  # focus search box
paste "$NAME"; sleep 1.5                            # type contact name
"$DIR/click.sh" ${CONTACT/,/ } >/dev/null; sleep 1.5  # open first contact's chat
"$DIR/click.sh" ${INPUT/,/ } >/dev/null; sleep 0.6 # focus message input
paste "$MSG"; sleep 0.6                             # type message
enter                                               # send
sleep 1
"$DIR/screenshot.sh"                                # for verification
