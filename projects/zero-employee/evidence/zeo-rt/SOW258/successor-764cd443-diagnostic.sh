#!/bin/bash
set -euo pipefail
umask 077
root=/Users/zeobuild/zeo-rt-recovery-20261005/council-pr3-review-20261012-v3
head=764cd443811e1bcb3265b8aea4fda1d7521060e3
base=a7816567c759d4704fc70549a17e97e4f243e971
trap 'native_result=$?; printf "%s\n" "$native_result" > "$root/native.exit"' EXIT
git=/Library/Developer/CommandLineTools/usr/bin/git
go=/opt/homebrew/Cellar/go/1.27.0/libexec/bin/go
node=/Users/Shared/zeo-host-lock-handoff-20261008-9c21b2f3/node
test "$(/usr/bin/id -u)" = 504
test "$(/usr/sbin/scutil --get LocalHostName)" = ENG-UK-0006
test "$(/usr/bin/shasum -a 256 "$git" | /usr/bin/awk '{print $1}')" = 74afa4161aea7b0ae08ccdf22deb908438427c59d97a902ef3a2cf37589da1ad
test "$(/usr/bin/shasum -a 256 "$go" | /usr/bin/awk '{print $1}')" = 71c4991041d8e44975c882e4f72005719c958013d3340dc665a3808b72ddf702
test "$(/usr/bin/shasum -a 256 "$node" | /usr/bin/awk '{print $1}')" = 27db838bb204ef7c21df2931f5656e4c8fb32e6e947f363a402b49714d32b5b1
test "$(/usr/bin/shasum -a 256 "$root/original-source.bundle" | /usr/bin/awk '{print $1}')" = 3a265f3a706f77d2c3a0464b1f510111ec5b52e465fd08adb56f14010c4f6474
"$node" -e 'const os=require("os"),fs=require("fs");const v=JSON.parse(fs.readFileSync("/tmp/ducktyper-host-lock/owner.json","utf8"));if(v.job!=="zeo-rt-council-pr3-review-20261012-v3"||!Number.isInteger(v.pid)||os.loadavg()[1]/os.cpus().length>0.67)process.exit(1);console.log(JSON.stringify({at:new Date().toISOString(),job:v.job,owner_pid:v.pid,load:os.loadavg(),cores:os.cpus().length}));' > "$root/admitted.json"
/bin/df -Pk /System/Volumes/Data > "$root/disk-before.txt"
/usr/bin/awk 'NR==2{gsub(/%/,"",$5);if($5>=85 || $4<8*1024*1024)exit 1}' "$root/disk-before.txt"
export GIT_OPTIONAL_LOCKS=0 GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null
export PATH=/Users/zeobuild/zeo-rt-recovery-20261005/native-git-tools:/Users/zeobuild/zeo-rt-recovery-20261005/tools:/opt/homebrew/Cellar/go/1.27.0/bin:/usr/bin:/bin:/usr/sbin:/sbin
rt_test_temp=/Users/zeobuild/cq3
mkdir -m 0700 "$rt_test_temp"
export TMPDIR="$rt_test_temp" GOTMPDIR="$rt_test_temp"
export GOCACHE=/Users/zeobuild/zeo-rt-recovery-20261005/cache/go GOMODCACHE=/Users/zeobuild/zeo-rt-recovery-20261005/cache/modules
export GOPROXY=off GOSUMDB=off GOTOOLCHAIN=local GOFLAGS='-p=2 -mod=readonly' GOMAXPROCS=2 GOMEMLIMIT=2GiB
test "$(/usr/bin/shasum -a 256 "$root/rt_counterexamples_test.go" | /usr/bin/awk '{print $1}')" = 2328067e24a5ba1fba389aaaeca7abb87d14010ceaf9854f90ddb5e03a4622fe
"$git" clone --quiet "$root/original-source.bundle" "$root/checkout"
"$git" -C "$root/checkout" checkout --quiet --detach "$head"
test "$("$git" -C "$root/checkout" rev-parse HEAD)" = "$head"
test -z "$("$git" -C "$root/checkout" status --porcelain)"
cp "$root/rt_counterexamples_test.go" "$root/checkout/internal/lane/rt_counterexamples_test.go"
cd "$root/checkout"
printf 'counterexamples
' > "$root/phase"
set +e
"$go" test -race -count=1 -timeout=90s -v -run '^TestRTCounterexample' ./internal/lane > "$root/counterexamples.log" 2>&1
rt_diagnostic_exit=$?
set -e
printf '%s
' "$rt_diagnostic_exit" > "$root/counterexamples.exit"
"$git" status --porcelain > "$root/source-status.txt"
"$node" - "$root" "$head" "$rt_diagnostic_exit" <<'JS' > "$root/diagnostic-completion.json"
const fs=require("fs"),crypto=require("crypto");const [root,head,rc]=process.argv.slice(2);const log=fs.readFileSync(root+"/counterexamples.log","utf8");const names=["TestRTCounterexampleChangesRequestedWithdrawsPreviousApproval","TestRTCounterexampleDisposedReplayRestoresOriginalOutcome","TestRTCounterexampleReaderNumberMustMatchSignedVerdict"];
names.push("TestRTCounterexampleEquivalentPublicKeyEncodingsAreOneSigner");const observed=names.every(n=>log.includes("--- FAIL: "+n));const sha=crypto.createHash("sha256").update(log).digest("hex");console.log(JSON.stringify({original_source:head,host:"ENG-UK-0006",uid:504,completed_at:new Date().toISOString(),diagnostic_test_exit:Number(rc),four_safety_failures_observed:observed,qualification_pass:false,log_sha256:sha,scope:"original source plus pinned diagnostic-only tests; fake GitHub and synthetic keys",deployment:false},null,2));
JS
printf 'completed
' > "$root/phase"
cat "$root/diagnostic-completion.json"
