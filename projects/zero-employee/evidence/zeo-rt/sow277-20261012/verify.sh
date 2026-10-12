#!/bin/bash
set -euo pipefail
umask 077
root=/Users/zeobuild/zeo-rt-recovery-20261005/architect-pr8-rt-review-20261012-v2
trap 'native_result=$?; printf "%s\n" "$native_result" > "$root/native.exit"' EXIT
test "$(/usr/bin/id -u)" = 504
test "$(/usr/sbin/scutil --get LocalHostName)" = ENG-UK-0006
go=/opt/homebrew/Cellar/go/1.27.0/libexec/bin/go
git=/Library/Developer/CommandLineTools/usr/bin/git
node=/Users/Shared/zeo-host-lock-handoff-20261008-9c21b2f3/node
test "$(shasum -a256 "$go" | awk '{print $1}')" = 71c4991041d8e44975c882e4f72005719c958013d3340dc665a3808b72ddf702
test "$(shasum -a256 "$git" | awk '{print $1}')" = 74afa4161aea7b0ae08ccdf22deb908438427c59d97a902ef3a2cf37589da1ad
test "$(shasum -a256 "$node" | awk '{print $1}')" = 27db838bb204ef7c21df2931f5656e4c8fb32e6e947f363a402b49714d32b5b1
"$node" -e 'const fs=require("fs"),os=require("os");const v=JSON.parse(fs.readFileSync("/tmp/ducktyper-host-lock/owner.json"));if(v.job!=="zeo-rt-architect-pr8-input-witness-20261012-v2"||os.loadavg()[1]/os.cpus().length>0.67)process.exit(1);console.log(JSON.stringify(v));' > "$root/admitted.json"
/bin/df -Pk /System/Volumes/Data > "$root/disk-before.txt"
/usr/bin/awk 'NR==2{gsub(/%/,"",$5);if($5>=85 || $4<8*1024*1024)exit 1}' "$root/disk-before.txt"
export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null GIT_OPTIONAL_LOCKS=0
export GOCACHE=/Users/zeobuild/zeo-rt-recovery-20261005/cache/go GOMODCACHE=/Users/zeobuild/zeo-rt-recovery-20261005/cache/modules
export GOPROXY=off GOSUMDB=off GOTOOLCHAIN=local GOFLAGS='-p=2 -mod=readonly' GOMAXPROCS=2 GOMEMLIMIT=2GiB
rt_native_temp=/Users/zeobuild/ar8w2
mkdir -m0700 "$rt_native_temp"
export TMPDIR="$rt_native_temp" GOTMPDIR="$rt_native_temp"
test "$(shasum -a256 "$root/source.bundle" | awk '{print $1}')" = b481240a966ca6cbe62da7d076932b12213747f7c3150b54ea6192014363b579
test "$(shasum -a256 "$root/rt_release_witness_test.go" | awk '{print $1}')" = 318782d5a232a6ee012d33296e3bf808c5c9fcade2af94570456017d0b4b1234
test "$(shasum -a256 "$root/rt_runtimehome_witness_test.go" | awk '{print $1}')" = 96e08c6416bf53bd24149756f8168b7492fcc4d091415797d30ff55377b1d713
"$git" clone --quiet "$root/source.bundle" "$root/checkout"
"$git" -C "$root/checkout" checkout --quiet --detach a631f54110935f1ec74f46227c7a8e0b44aab566
cd "$root/checkout"
export PATH=/opt/homebrew/Cellar/go/1.27.0/libexec/bin:/usr/bin:/bin:/usr/sbin:/sbin
test "$("$git" rev-parse HEAD)" = a631f54110935f1ec74f46227c7a8e0b44aab566
test -z "$("$git" status --porcelain)"
printf 'original_package_race\n' > "$root/phase"
"$go" test -race -count=1 -timeout=2m ./internal/release ./internal/runtimehome > "$root/original-race.log" 2>&1
printf '0\n' > "$root/original-race.exit"
cp "$root/rt_release_witness_test.go" internal/release/rt_witness_test.go
cp "$root/rt_runtimehome_witness_test.go" internal/runtimehome/rt_witness_test.go
test "$(shasum -a256 "$root/rt_release_crash_witness_test.go" | awk '{print $1}')" = 5cbb372d51b0ae876ec16ec827440e74080606efa01d8837ebf03f5a83e0eacc
cp "$root/rt_release_crash_witness_test.go" internal/release/rt_crash_witness_test.go
printf 'diagnostic_witnesses\n' > "$root/phase"
set +e
"$go" test -race -count=1 -timeout=30s -run '^TestRT' -v ./internal/release ./internal/runtimehome > "$root/witness.log" 2>&1
witness_exit=$?
set -e
printf '%s\n' "$witness_exit" > "$root/witness.exit"
test "$witness_exit" = 1
printf 'completed_expected_findings\n' > "$root/phase"
/usr/bin/shasum -a256 "$root/original-race.log" "$root/witness.log" > "$root/log-sha256.txt"
/bin/cat "$root/witness.log"
/bin/date -u '+%Y-%m-%dT%H:%M:%SZ' > "$root/completed_at.txt"
