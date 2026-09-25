#!/bin/bash
# POMAR runbook T, step B: probe eng-uk-0006 from the iMac, by its MagicDNS name and by
# its address, every 5 s, for up to $1 minutes (default 60). Stop it early with Ctrl-C.
# Runs on the iMac, no sudo. The log goes to ~/pomar-tsd/ and is sent on afterwards.
set -u
NAME=eng-uk-0006.tail29b7b0.ts.net
ADDR=100.125.183.112
MIN=${1:-60}
TS=$(date -u +%Y%m%dT%H%M%SZ)
D=$HOME/pomar-tsd
mkdir -p "$D"
LOG=$D/pomar-tsd-probe-$TS.log
start=$(date +%s)
last_n=$start
last_a=$start
max_n=0
max_a=0
wrong=0
summary() {
    now=$(date +%s)
    [ $((now - last_n)) -gt $max_n ] && max_n=$((now - last_n))
    [ $((now - last_a)) -gt $max_a ] && max_a=$((now - last_a))
    echo "SUMMARY $(date -u +%FT%TZ) ran $((now - start))s: longest gap by name ${max_n}s, by address ${max_a}s; name resolved elsewhere ${wrong} time(s)" | tee -a "$LOG"
    echo "Log: $LOG"
}
trap 'summary; exit 0' INT TERM
echo "START $(date -u +%FT%TZ) probing $NAME and $ADDR every 5 s for up to $MIN minutes" | tee -a "$LOG"
end=$((start + MIN * 60))
tick=0
while [ "$(date +%s)" -lt $end ]; do
    now=$(date +%s)
    t=$(date -u +%FT%TZ)
    res=$(dscacheutil -q host -a name "$NAME" 2>/dev/null | awk '/^ip_address/ {print $2; exit}')
    if nc -z -G 3 "$NAME" 22 >/dev/null 2>&1; then n=ok; [ $((now - last_n)) -gt $max_n ] && max_n=$((now - last_n)); last_n=$now; else n=FAIL; fi
    if nc -z -G 3 "$ADDR" 22 >/dev/null 2>&1; then a=ok; [ $((now - last_a)) -gt $max_a ] && max_a=$((now - last_a)); last_a=$now; else a=FAIL; fi
    [ -z "$res" ] || [ "$res" = "$ADDR" ] || wrong=$((wrong + 1))
    echo "$t name=$n addr=$a resolves=${res:-none}" >> "$LOG"
    tick=$((tick + 1))
    [ $((tick % 12)) = 1 ] && echo "$t name=$n addr=$a resolves=${res:-none} (still probing; Ctrl-C to stop)"
    sleep 5
done
summary
