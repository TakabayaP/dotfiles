# Sourced by periodic widgets. Skip busy ticks instead of queuing more work.
# The shell holds the lock on fd 9 until the update exits.
exec 9>>"${TMPDIR:-/tmp}/sketchybar-$NAME-$UID.lock" || exit 1
/usr/bin/lockf -s -t 0 9 || exit 0
