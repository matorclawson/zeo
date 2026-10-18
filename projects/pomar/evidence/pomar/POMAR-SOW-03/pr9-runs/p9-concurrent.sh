#!/bin/bash
# Concurrency run: N attempts of zero-employee's make verify at once.
# Usage: p9-concurrent.sh PREFIX N DEADLINE_S
# Starts are 1.2 s apart so each helper has its own second (the VM-service
# link is never guessed). Samples host memory pressure and load every 10 s.
set -u
P=$HOME/zeo/tmp/pomar/bin/pomar; R=$HOME/zeo/pomar-data
prefix=$1; n=$2; deadline=$3
echo "=== $(date -u +%FT%TZ) concurrency: $n attempts, prefix $prefix"
t0=$(date +%s)
for i in $(seq 1 "$n"); do
	id=$prefix-$i
	if "$P" attempt start -root "$R" -id "$id" -mirror zero-employee -ref main -git -- make verify >/dev/null 2>"$HOME/zeo/tmp/pomar/start-err"; then
		echo "$(date -u +%T) started $id"
	else
		echo "$(date -u +%T) REFUSED $id: $(cat "$HOME/zeo/tmp/pomar/start-err")"
	fi
	sleep 1.2
done
while :; do
	left=0
	for i in $(seq 1 "$n"); do
		f=$R/attempts/$prefix-$i/status.json
		[ -e "$f" ] || continue
		grep -q '"phase":"\(exited\|failed\|stopped\)"' "$f" || left=$((left + 1))
	done
	echo "$(date -u +%T) live=$left load=$(sysctl -n vm.loadavg | tr -d '{}') $(memory_pressure 2>/dev/null | grep -E 'free percentage' | tr -s ' ') swapouts=$(vm_stat | awk '/Swapouts/{print $2}')"
	[ "$left" = 0 ] && break
	[ $(( $(date +%s) - t0 )) -gt "$deadline" ] && { echo "deadline passed"; break; }
	sleep 10
done
echo "=== $(date -u +%FT%TZ) all ended; total wall $(( $(date +%s) - t0 )) s"
for i in $(seq 1 "$n"); do
	id=$prefix-$i
	f=$R/attempts/$id/status.json
	[ -e "$f" ] || continue
	ok=$(grep -c '^ok ' "$R/attempts/$id/output.log")
	fails=$(grep -E '^FAIL\s' "$R/attempts/$id/output.log" | awk '{print $2}' | sed 's#.*/##' | tr '\n' ',')
	echo "$id $(grep -o '"\(phase\|exit_code\)":"[^"]*"' "$f" | tr '\n' ' ') ok=$ok fail=$fails"
done
"$P" attempt list -root "$R" | awk -v p="\"$prefix-" 'index($0, "\"attempt\": " p) {id=$2} /"(vm_pid|mem_peak_bytes|cpu_seconds|peak_cores|disk_peak_bytes|samples|link)"/ {printf "%s %s ", id, $0} /"samples"/ {print ""}'
