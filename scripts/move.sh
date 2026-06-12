#!/bin/bash
# Move the mouse to LOGICAL coordinates WITHOUT clicking. Usage: move.sh X Y
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$DIR/_lib.sh"
X="${1:?need X}"; Y="${2:?need Y}"
"$CLICLICK" "m:$X,$Y"
echo "moved to $X,$Y"
