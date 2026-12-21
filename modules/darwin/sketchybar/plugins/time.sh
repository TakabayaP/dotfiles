#!/usr/bin/env bash

source "${0%/*}/lock.sh" || exit 1

# Align the next tick with the minute boundary, including after wake.
now="$(date '+%S %m/%d(%a) %H:%M')" || exit 1
seconds="${now%% *}"
sketchybar --set "$NAME" label="${now#* }" update_freq="$((60 - 10#$seconds))"
