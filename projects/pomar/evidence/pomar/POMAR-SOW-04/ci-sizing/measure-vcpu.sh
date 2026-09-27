#!/bin/bash
# One CI gate (make verify on the CI mirror's main, -git) at 2, 4 and 8 vCPUs, on
# the stream's development manager, sequentially: the wall-clock time, the
# guest's peak memory (the manager's footprint sampling) and the host's load.
# Memory is capped at 8 GiB so the cap is not what limits the peak.
# Elders' ruling of 2026-09-27 §1.1 item 2. Prototype evidence, this host only.
set -u
P=$HOME/zeo/tmp/pomar/bin/pomar-main-968e3831
R=$HOME/zeo/pomar-data
H=$(swift build --package-path $HOME/zeo/code/pomar/host --show-bin-path)/pomar-host
OUT=$HOME/zeo/tmp/pomar/logs/measure-vcpu-$(date -u +%Y%m%dT%H%M%SZ)
mkdir -p "$OUT"
restart() { # vcpu
    pid=$(ps -axo pid,command | grep "[p]omar-main-968e3831 manager -root" | awk '{print $1}')
    [ -n "$pid" ] && kill -TERM $pid
    for i in $(seq 1 50); do [ -n "$pid" ] && ps -p $pid >/dev/null 2>&1 || break; sleep 0.2; done
    ($P manager -root $R -host-bin $H -kernel-sha256 fb2cfb79eb1ae19447a85d75682d7fa5cfec97e24beb2609a492b806e8072c8d \
        -shim-bin $HOME/zeo/code/pomar/.build-shim/pomar-shim-linux-arm64 -class-vcpu "$1" -class-memory-mib 8192 \
        -class-concurrency 1 > "$OUT/manager-$1.log" 2>&1 &)
    for i in $(seq 1 100); do [ -S $R/manager/manager.sock ] && break; sleep 0.3; done
    sleep 1
}
echo "host: $(sysctl -n machdep.cpu.brand_string), P=$(sysctl -n hw.perflevel0.physicalcpu) E=$(sysctl -n hw.perflevel1.physicalcpu), mem=$(sysctl -n hw.memsize)" | tee "$OUT/summary.txt"
for v in 2 4 8; do
    restart $v
    id=mv$v-$(date -u +%H%M%S)
    l0=$(sysctl -n vm.loadavg)
    t0=$(date +%s)
    $P attempt start -root $R -id $id -mirror zero-employee -ref main -git -- make verify > /dev/null || { echo "vcpu $v: start refused" | tee -a "$OUT/summary.txt"; continue; }
    until grep -q '"phase":"\(exited\|failed\|stopped\)"' $R/attempts/$id/status.json 2>/dev/null; do sleep 2; [ $(( $(date +%s) - t0 )) -gt 2400 ] && break; done
    sleep 4
    t1=$(date +%s)
    l1=$(sysctl -n vm.loadavg)
    e=$($P attempt list -root $R | /usr/bin/jq -c --arg id $id '.[]|select(.attempt==$id)|{state,exit_code,created,ended,peaks,class:{vcpu:.class.vcpu,memory_bytes:.class.memory_bytes}}')
    echo "vcpu $v: id $id wall ${t1}-${t0}=$((t1 - t0)) s; load before $l0 after $l1; $e" | tee -a "$OUT/summary.txt"
    cp $R/attempts/$id/output.log "$OUT/$id-output.log" 2>/dev/null
done
restart 2 >/dev/null
# back to the ordinary development manager
pid=$(ps -axo pid,command | grep "[p]omar-main-968e3831 manager -root" | awk '{print $1}'); kill -TERM $pid
sleep 2
($P manager -root $R -host-bin $H -kernel-sha256 fb2cfb79eb1ae19447a85d75682d7fa5cfec97e24beb2609a492b806e8072c8d -shim-bin $HOME/zeo/code/pomar/.build-shim/pomar-shim-linux-arm64 -class-concurrency 7 > "$OUT/manager-restored.log" 2>&1 &)
echo "done: $OUT"
