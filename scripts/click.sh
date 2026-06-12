#!/bin/bash
# Click at LOGICAL coordinates. Usage: click.sh X Y [single|double|right]
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$DIR/_lib.sh"

X="${1:?need X}"; Y="${2:?need Y}"; KIND="${3:-single}"
case "$KIND" in
  single) "$CLICLICK" "c:$X,$Y" ;;
  double) "$CLICLICK" "dc:$X,$Y" ;;
  right)  "$CLICLICK" "rc:$X,$Y" ;;
  *) echo "unknown click kind: $KIND (use single|double|right)" >&2; exit 1 ;;
esac
echo "clicked $KIND at $X,$Y"
