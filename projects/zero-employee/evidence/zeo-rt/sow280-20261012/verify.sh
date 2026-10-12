#!/bin/bash
set -euo pipefail
umask 077
root=/Users/zeobuild/zeo-rt-recovery-20261005/architect-pr7-monitor-review-20261012-v1
trap 'native_result=$?; printf "%s\n" "$native_result" > "$root/native.exit"' EXIT
test "$(/usr/bin/id -u)" = 504
test "$(/usr/sbin/scutil --get LocalHostName)" = ENG-UK-0006
go=/opt/homebrew/Cellar/go/1.27.0/libexec/bin/go
git=/Library/Developer/CommandLineTools/usr/bin/git
node=/Users/Shared/zeo-host-lock-handoff-20261008-9c21b2f3/node
test "$(shasum -a256 "$go" | awk '{print $1}')" = 71c4991041d8e44975c882e4f72005719c958013d3340dc665a3808b72ddf702
test "$(shasum -a256 "$git" | awk '{print $1}')" = 74afa4161aea7b0ae08ccdf22deb908438427c59d97a902ef3a2cf37589da1ad
test "$(shasum -a256 "$node" | awk '{print $1}')" = 27db838bb204ef7c21df2931f5656e4c8fb32e6e947f363a402b49714d32b5b1
"$node" -e 'const fs=require("fs"),os=require("os");const v=JSON.parse(fs.readFileSync("/tmp/ducktyper-host-lock/owner.json"));if(v.job!=="zeo-rt-architect-pr7-monitor-retry-20261012-v1"||os.loadavg()[1]/os.cpus().length>0.67)process.exit(1);console.log(JSON.stringify(v));' > "$root/admitted.json"
/bin/df -Pk /System/Volumes/Data > "$root/disk-before.txt"
/usr/bin/awk 'NR==2{gsub(/%/,"",$5);if($5>=85 || $4<8*1024*1024)exit 1}' "$root/disk-before.txt"
export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null GIT_OPTIONAL_LOCKS=0
export GOCACHE=/Users/zeobuild/zeo-rt-recovery-20261005/cache/go GOMODCACHE=/Users/zeobuild/zeo-rt-recovery-20261005/cache/modules
export GOPROXY=off GOSUMDB=off GOTOOLCHAIN=local GOFLAGS='-p=2 -mod=readonly' GOMAXPROCS=2 GOMEMLIMIT=2GiB
rt_native_temp=/Users/zeobuild/ar7w1
mkdir -m0700 "$rt_native_temp"
export TMPDIR="$rt_native_temp" GOTMPDIR="$rt_native_temp"
test "$(shasum -a256 "$root/source.bundle" | awk '{print $1}')" = 07f76a4b45e384da45ebf4a162805be08d6dc36d0e895212e63ec8b48e70d357
"$git" clone --quiet "$root/source.bundle" "$root/checkout"
"$git" -C "$root/checkout" checkout --quiet --detach aaec678f61e63621914a5ef359f57ff466109075
cd "$root/checkout"
export PATH=/opt/homebrew/Cellar/go/1.27.0/libexec/bin:/usr/bin:/bin:/usr/sbin:/sbin
test "$("$git" rev-parse HEAD)" = aaec678f61e63621914a5ef359f57ff466109075
test -z "$("$git" status --porcelain)"
printf 'original_package_race\n' > "$root/phase"
"$go" test -race -count=1 -timeout=2m ./internal/monitor ./internal/journal > "$root/original-race.log" 2>&1
printf '0\n' > "$root/original-race.exit"
test "$(shasum -a256 "$root/rt_report_retry_witness_test.go" | awk '{print $1}')" = f4a22ac961a807322449267de42f445886b331ed916234f3bf6b783834c03af0
cp "$root/rt_report_retry_witness_test.go" internal/monitor/rt_report_retry_witness_test.go
printf 'diagnostic_witnesses\n' > "$root/phase"
set +e
"$go" test -race -count=1 -timeout=30s -run '^TestRT' -v ./internal/monitor ./internal/journal > "$root/witness.log" 2>&1
witness_exit=$?
set -e
printf '%s\n' "$witness_exit" > "$root/witness.exit"
test "$witness_exit" = 1
printf 'completed_expected_findings\n' > "$root/phase"
/usr/bin/shasum -a256 "$root/original-race.log" "$root/witness.log" > "$root/log-sha256.txt"
/bin/cat "$root/witness.log"
/bin/date -u '+%Y-%m-%dT%H:%M:%SZ' > "$root/completed_at.txt"
