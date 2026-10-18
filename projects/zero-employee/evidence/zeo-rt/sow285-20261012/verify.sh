#!/bin/bash
set -euo pipefail
umask 077
root=/Users/zeobuild/zeo-rt-recovery-20261005/architect-pr10-rt-review-20261012-v1
trap 'native_result=$?; printf "%s\n" "$native_result" > "$root/native.exit"' EXIT
test "$(/usr/bin/id -u)" = 504
test "$(/usr/sbin/scutil --get LocalHostName)" = ENG-UK-0006
go=/opt/homebrew/Cellar/go/1.27.0/libexec/bin/go
git=/Library/Developer/CommandLineTools/usr/bin/git
node=/Users/Shared/zeo-host-lock-handoff-20261008-9c21b2f3/node
test "$(shasum -a256 "$go" | awk '{print $1}')" = 71c4991041d8e44975c882e4f72005719c958013d3340dc665a3808b72ddf702
test "$(shasum -a256 "$git" | awk '{print $1}')" = 74afa4161aea7b0ae08ccdf22deb908438427c59d97a902ef3a2cf37589da1ad
test "$(shasum -a256 "$node" | awk '{print $1}')" = 27db838bb204ef7c21df2931f5656e4c8fb32e6e947f363a402b49714d32b5b1
"$node" -e 'const fs=require("fs"),os=require("os");const v=JSON.parse(fs.readFileSync("/tmp/ducktyper-host-lock/owner.json"));if(v.job!=="zeo-rt-architect-pr10-recovery-witness-20261012-v1"||os.loadavg()[1]/os.cpus().length>0.67)process.exit(1);console.log(JSON.stringify(v));' > "$root/admitted.json"
/bin/df -Pk /System/Volumes/Data > "$root/disk-before.txt"
/usr/bin/awk 'NR==2{gsub(/%/,"",$5);if($5>=85 || $4<8*1024*1024)exit 1}' "$root/disk-before.txt"
export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null GIT_OPTIONAL_LOCKS=0
export GOCACHE=/Users/zeobuild/zeo-rt-recovery-20261005/cache/go GOMODCACHE=/Users/zeobuild/zeo-rt-recovery-20261005/cache/modules
export GOPROXY=off GOSUMDB=off GOTOOLCHAIN=local GOFLAGS='-p=2 -mod=readonly' GOMAXPROCS=2 GOMEMLIMIT=2GiB
rt_native_temp=/Users/zeobuild/ar10w1
mkdir -m0700 "$rt_native_temp"
export TMPDIR="$rt_native_temp" GOTMPDIR="$rt_native_temp"
test "$(shasum -a256 "$root/source.bundle" | awk '{print $1}')" = 494df61b73dc23d87205ff9f0916559296eb99446830b0ac0e1b75825a108479
test "$(shasum -a256 "$root/rt_release_witness_test.go" | awk '{print $1}')" = 318782d5a232a6ee012d33296e3bf808c5c9fcade2af94570456017d0b4b1234
test "$(shasum -a256 "$root/rt_runtimehome_witness_test.go" | awk '{print $1}')" = 96e08c6416bf53bd24149756f8168b7492fcc4d091415797d30ff55377b1d713
"$git" clone --quiet "$root/source.bundle" "$root/checkout"
"$git" -C "$root/checkout" checkout --quiet --detach 73929ebeb92d132f3cb82d87c3e09bcd97db4b08
cd "$root/checkout"
export PATH=/Users/zeobuild/zeo-rt-recovery-20261005/native-git-tools:/Users/zeobuild/zeo-rt-recovery-20261005/tools:/opt/homebrew/Cellar/go/1.27.0/libexec/bin:/usr/bin:/bin:/usr/sbin:/sbin
test "$("$git" rev-parse HEAD)" = 73929ebeb92d132f3cb82d87c3e09bcd97db4b08
test -z "$("$git" status --porcelain)"
make verify GO="$go" > "$root/baseline-gate.log" 2>&1
printf '0\n' > "$root/baseline-gate.exit"
printf 'original_package_race\n' > "$root/phase"
"$go" test -race -count=1 -timeout=4m ./cmd/zeoarchitect ./internal/safefile ./internal/release ./internal/runtimehome ./internal/monitor ./internal/journal > "$root/original-race.log" 2>&1
printf '0\n' > "$root/original-race.exit"
cp "$root/rt_release_witness_test.go" internal/release/rt_witness_test.go
cp "$root/rt_runtimehome_witness_test.go" internal/runtimehome/rt_witness_test.go
test "$(shasum -a256 "$root/rt_release_crash_witness_test.go" | awk '{print $1}')" = d729cd084b622912a5bce5f860e75b1906f721057de4a70f48a8f4334f302650
cp "$root/rt_release_crash_witness_test.go" internal/release/rt_release_crash_witness_test.go
test "$(shasum -a256 "$root/rt_release_sync_failure_witness_test.go" | awk '{print $1}')" = 17e2a852e4155b9aa103e153924f0566a1277dc640ce50011be509759fa342f6
cp "$root/rt_release_sync_failure_witness_test.go" internal/release/rt_release_sync_failure_witness_test.go
test "$(shasum -a256 "$root/rt_report_retry_witness_test.go" | awk '{print $1}')" = 12b1194129f48b27a7174e3e8f099fdcd4ae250d1008785a9d5d8c06b3160df2
cp "$root/rt_report_retry_witness_test.go" internal/monitor/rt_report_retry_witness_test.go
printf 'diagnostic_witnesses\n' > "$root/phase"
set +e
"$go" test -race -count=1 -timeout=30s -run '^TestRT' -v ./internal/release ./internal/runtimehome ./internal/monitor > "$root/witness.log" 2>&1
witness_exit=$?
set -e
printf '%s\n' "$witness_exit" > "$root/witness.exit"
test "$witness_exit" = 0
printf 'completed_witnesses_pass\n' > "$root/phase"
/usr/bin/shasum -a256 "$root/original-race.log" "$root/witness.log" > "$root/log-sha256.txt"
/bin/cat "$root/witness.log"
/bin/date -u '+%Y-%m-%dT%H:%M:%SZ' > "$root/completed_at.txt"
