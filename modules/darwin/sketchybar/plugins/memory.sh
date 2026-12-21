#!/usr/bin/env bash

source "${0%/*}/lock.sh" || exit 1

set -o pipefail
export LC_ALL=C
total="$(sysctl -n hw.memsize)" || exit 1
sample="$(vm_stat | awk -v total="$total" '
  /page size of/ { page_size = $(NF - 1) }
  /^Pages active:/ { active = $NF }
  /^Pages wired down:/ { wired = $NF }
  /^Pages occupied by compressor:/ { compressed = $NF }
  END {
    if (total <= 0 || page_size <= 0 || active == "" || wired == "" || compressed == "") exit 1
    used = (active + wired + compressed) * page_size
    printf "%.0f %.2f", used / 1073741824, used / total
  }
')" || exit 1
read -r gb ratio <<< "$sample"
sketchybar --set "$NAME" label="MEM ${gb}GB" --push "$NAME" "$ratio"
