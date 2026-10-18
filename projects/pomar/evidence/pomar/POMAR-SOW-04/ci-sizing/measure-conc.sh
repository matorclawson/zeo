#!/bin/bash
# The proposed CI class, 4 vCPUs x 6 GiB, at concurrency 3, twice (r12's rule):
# 3 gates at once on the CI mirror's main (-git make verify), and a 4th start
# that must be refused; all 3 must exit 0 in each round. Development manager,
# prototype evidence (elders' ruling of 2026-09-27 §1.1 item 3).
set -u
P=$HOME/zeo/tmp/pomar/bin/pomar-main-968e3831
R=$HOME/zeo/pomar-data
H=$(swift build --package-path $HOME/zeo/code/pomar/host --show-bin-path)/pomar-host
OUT=$HOME/zeo/tmp/pomar/logs/measure-conc-$(date -u +%Y%m%dT%H%M%SZ)
mkdir -p "$OUT"
KSHA=fb2cfb79eb1ae19447a85d75682d7fa5cfec97e24beb2609a492b806e8072c8d
SHIM=$HOME/zeo/code/pomar/.build-shim/pomar-shim-linux-arm64
stopmgr() { pid=$(ps -axo pid,command | grep "[p]omar-main-968e3831 manager -root" | awk '{print $1}'); [ -n "$pid" ] && kill -TERM $pid; for i in $(seq 1 50); do [ -n "$pid" ] && ps -p $pid >/dev/null 2>&1 || break; sleep 0.2; done; }
stopmgr
($P manager -root $R -host-bin $H -kernel-sha256 $KSHA -shim-bin $SHIM -class-vcpu 4 -class-memory-mib 6144 -class-concurrency 3 > "$OUT/manager.log" 2>&1 &)
for i in $(seq 1 100); do [ -S $R/manager/manager.sock ] && break; sleep 0.3; done
sleep 1
echo "host: $(sysctl -n machdep.cpu.brand_string), P=$(sysctl -n hw.perflevel0.physicalcpu) E=$(sysctl -n hw.perflevel1.physicalcpu); class 4 vCPU x 6 GiB, concurrency 3" | tee "$OUT/summary.txt"
clean=0
for r in 1 2; do
    ids=""; ok=1; t0=$(date +%s); l0=$(sysctl -n vm.loadavg)
    for i in 1 2 3; do
        id=mc$r-$i-$(date -u +%H%M%S)
        $P attempt start -root $R -id $id -mirror zero-employee -ref main -git -- make verify > /dev/null && ids="$ids $id" || { echo "round $r: start $i refused" | tee -a "$OUT/summary.txt"; ok=0; }
        sleep 1.2
    done
    e=$($P attempt start -root $R -id mc$r-x-$(date -u +%H%M%S) -mirror zero-employee -ref main -git -- make verify 2>&1 >/dev/null)
    case "$e" in *503*) echo "round $r: the 4th start refused: ${e##*refused }" | tee -a "$OUT/summary.txt" ;; *) echo "round $r: the 4th start was NOT refused: $e" | tee -a "$OUT/summary.txt"; ok=0 ;; esac
    for id in $ids; do
        until grep -q '"phase":"\(exited\|failed\|stopped\)"' $R/attempts/$id/status.json 2>/dev/null; do sleep 2; [ $(( $(date +%s) - t0 )) -gt 2400 ] && break; done
    done
    sleep 4; t1=$(date +%s); l1=$(sysctl -n vm.loadavg)
    for id in $ids; do
        s=$($P attempt list -root $R | /usr/bin/jq -c --arg id $id '.[]|select(.attempt==$id)|{state,exit_code,created,ended,mem_peak_gib:((.peaks.mem_peak_bytes // 0)/1073741824*100|round/100),peak_cores:((.peaks.peak_cores // 0)*100|round/100)}')
        echo "round $r: $id $s" | tee -a "$OUT/summary.txt"
        case "$s" in *'"state":"exited","exit_code":0'*) ;; *) ok=0 ;; esac
    done
    echo "round $r: wall $((t1 - t0)) s for all 3; load before $l0 after $l1; clean=$ok" | tee -a "$OUT/summary.txt"
    [ $ok = 1 ] && clean=$((clean + 1))
done
echo "CLEAN ROUNDS: $clean of 2" | tee -a "$OUT/summary.txt"
stopmgr
($P manager -root $R -host-bin $H -kernel-sha256 $KSHA -shim-bin $SHIM -class-concurrency 7 > "$OUT/manager-restored.log" 2>&1 &)
echo "done: $OUT"
