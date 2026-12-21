#!/usr/bin/env bash

source "${0%/*}/lock.sh" || exit 1

# Without disk columns, the third column is idle CPU. The first row is since boot.
set -o pipefail
export LC_ALL=C
sample="$(iostat -n 0 -C -w 1 -c 2 | awk '
  $1 ~ /^[0-9]+$/ && $3 ~ /^[0-9]+$/ && $3 <= 100 && ++rows == 2 {
    printf "%d %.2f", 100 - $3, (100 - $3) / 100
  }
')" || exit 1
[ -n "$sample" ] || exit 0
read -r cpu ratio <<< "$sample"
sketchybar --set "$NAME" label="CPU ${cpu}%" --push "$NAME" "$ratio"
