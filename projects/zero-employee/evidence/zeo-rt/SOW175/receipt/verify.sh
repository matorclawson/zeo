#!/bin/bash
set -euo pipefail
root=/Users/zeobuild/zeo-rt-recovery-20261005/receipt-cancellation-control-20261011-v1
[ "$(id -u)" = 504 ]
[ "$(/usr/sbin/scutil --get LocalHostName)" = ENG-UK-0006 ]
/bin/df -h / > "$root/disk-before.txt"
used=$(/bin/df -Pk / | /usr/bin/awk 'NR == 2 {gsub(/%/, "", $5); print $5}')
case "$used" in ''|*[!0-9]*) echo 'DISK_MEASUREMENT_REFUSED' >&2; exit 2;; esac
[ "$used" -lt 85 ] || { echo 'DISK_FLOOR_REFUSED' >&2; exit 2; }
[ "$(/usr/bin/shasum -a256 "$root/receipt_control.go" | awk '{print $1}')" = b87d4a0e4c0b9a49aadd5968f5a7ce2ae9e8226aacdef8b8ff084e65d92991ca ]
[ "$(/usr/bin/shasum -a256 "$root/receipt_control_test.go" | awk '{print $1}')" = 6e75fc3a671a8a7d0d5880aac58219fd59d860a0f5d504409fd943007f05bf96 ]
go=/opt/homebrew/Cellar/go/1.27.0/libexec/bin/go
[ "$(/usr/bin/shasum -a256 "$go" | awk '{print $1}')" = 71c4991041d8e44975c882e4f72005719c958013d3340dc665a3808b72ddf702 ]
/Users/Shared/zeo-host-lock-handoff-20261008-9c21b2f3/node -e 'const fs=require("fs"),os=require("os");const o=JSON.parse(fs.readFileSync("/tmp/ducktyper-host-lock/owner.json"));if(o.job!=="zeo-rt-receipt-cancellation-control-20261011-v1"||os.loadavg()[1]/os.cpus().length>.67)throw Error("admission refused");console.log(JSON.stringify({owner_pid:o.pid,job:o.job,host:os.hostname(),uid:process.getuid(),at:new Date().toISOString()}));' > "$root/admitted.json"
export TMPDIR=/Users/zeobuild/r41 GOTMPDIR=/Users/zeobuild/r41
export GOCACHE=/Users/zeobuild/zeo-rt-recovery-20261005/cache/go
export GO111MODULE=off GOPROXY=off GOSUMDB=off GOTOOLCHAIN=local GOFLAGS=-p=2 GOMAXPROCS=2 GOMEMLIMIT=2GiB
cd "$root"
"$go" test -race -count=1 -timeout=30s -v > "$root/regression.log" 2>&1
cat "$root/regression.log"
printf 'PASS: isolated exact-source receipt ordering control; no production source/store or actor changed.\n'
