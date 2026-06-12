#!/bin/bash
# Type literal text into the focused field. Usage: type.sh "text"
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$DIR/_lib.sh"

TEXT="${1:?need text}"
"$CLICLICK" -w 20 "t:$TEXT"
echo "typed: $TEXT"
