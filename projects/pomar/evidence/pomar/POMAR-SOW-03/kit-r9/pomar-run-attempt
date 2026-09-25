#!/bin/bash
# PR 9 driver: start one attempt and wait for its end, with a deadline.
# Usage: p9-run.sh ID DEADLINE_S -- pomar-attempt-start-args...
# Prints the attempt's status and output. Exit 1 if it could not start or
# did not end by the deadline.
set -u
P=$HOME/zeo/tmp/pomar/bin/pomar; R=$HOME/zeo/pomar-data
id=$1; deadline=$2; shift 3
if ! "$P" attempt start -root "$R" -id "$id" "$@" >/dev/null; then
	echo "start $id failed"; exit 1
fi
t0=$(date +%s)
until grep -q '"phase":"\(exited\|failed\|stopped\)"' "$R/attempts/$id/status.json" 2>/dev/null; do
	if [ $(( $(date +%s) - t0 )) -gt "$deadline" ]; then echo "$id: no end within ${deadline}s"; exit 1; fi
	sleep 1
done
echo "--- $id wall_s=$(( $(date +%s) - t0 ))"
cat "$R/attempts/$id/status.json"; echo
cat "$R/attempts/$id/output.log"
