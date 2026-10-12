#!/bin/bash
set -euo pipefail
umask 077
root=/Users/zeobuild/zeo-rt-recovery-20261005/council-pr3-review-20261012-v6
head=af54161988458e110385fdb41280372ebc578870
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
test "$(/usr/bin/shasum -a 256 "$root/original-source.bundle" | /usr/bin/awk '{print $1}')" = 6c2ccb6f927900ca5b61f437d7ae728ade9f59d7736c51aefdc503bddc2aabc8
"$node" -e 'const os=require("os"),fs=require("fs");const v=JSON.parse(fs.readFileSync("/tmp/ducktyper-host-lock/owner.json","utf8"));if(v.job!=="zeo-rt-council-pr3-review-20261012-v6"||!Number.isInteger(v.pid)||os.loadavg()[1]/os.cpus().length>0.67)process.exit(1);console.log(JSON.stringify({at:new Date().toISOString(),job:v.job,owner_pid:v.pid,load:os.loadavg(),cores:os.cpus().length}));' > "$root/admitted.json"
/bin/df -Pk /System/Volumes/Data > "$root/disk-before.txt"
/usr/bin/awk 'NR==2{gsub(/%/,"",$5);if($5>=85 || $4<8*1024*1024)exit 1}' "$root/disk-before.txt"
export GIT_OPTIONAL_LOCKS=0 GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null
export PATH=/Users/zeobuild/zeo-rt-recovery-20261005/native-git-tools:/Users/zeobuild/zeo-rt-recovery-20261005/tools:/opt/homebrew/Cellar/go/1.27.0/bin:/usr/bin:/bin:/usr/sbin:/sbin
rt_test_temp=/Users/zeobuild/cq6
mkdir -m 0700 "$rt_test_temp"
export TMPDIR="$rt_test_temp" GOTMPDIR="$rt_test_temp"
export GOCACHE=/Users/zeobuild/zeo-rt-recovery-20261005/cache/go GOMODCACHE=/Users/zeobuild/zeo-rt-recovery-20261005/cache/modules
export GOPROXY=off GOSUMDB=off GOTOOLCHAIN=local GOFLAGS='-p=2 -mod=readonly' GOMAXPROCS=2 GOMEMLIMIT=2GiB
test "$(/usr/bin/shasum -a 256 "$root/rt_counterexamples_test.go" | /usr/bin/awk '{print $1}')" = 53dd742452a6625f841f1bd9a30463597c0102fa0bc481a836fa4b13dc5c72c5
"$git" clone --quiet "$root/original-source.bundle" "$root/checkout"
"$git" -C "$root/checkout" checkout --quiet --detach "$head"
test "$("$git" -C "$root/checkout" rev-parse HEAD)" = "$head"
test -z "$("$git" -C "$root/checkout" status --porcelain)"
test "$(/usr/bin/shasum -a 256 "$root/rt_original_four_test.go" | /usr/bin/awk '{print $1}')" = 2328067e24a5ba1fba389aaaeca7abb87d14010ceaf9854f90ddb5e03a4622fe
cd "$root/checkout"
printf 'source-vet\n' > "$root/phase"
set +e
"$go" vet ./... > "$root/source-vet.log" 2>&1
rt_vet_exit=$?
printf '%s\n' "$rt_vet_exit" > "$root/source-vet.exit"
printf 'source-race\n' > "$root/phase"
"$go" test -race -count=1 -timeout=120s ./... > "$root/source-race.log" 2>&1
rt_race_exit=$?
printf '%s\n' "$rt_race_exit" > "$root/source-race.exit"
set -e
if [ "$rt_vet_exit" -ne 0 ] || [ "$rt_race_exit" -ne 0 ]; then exit 2; fi
test -z "$("$git" status --porcelain)"
cp "$root/rt_counterexamples_test.go" internal/lane/rt_counterexamples_test.go
cp "$root/rt_original_four_test.go" internal/lane/rt_original_four_test.go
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
const fs=require("fs"),crypto=require("crypto");const [root,head,rc]=process.argv.slice(2);const log=fs.readFileSync(root+"/counterexamples.log","utf8");const names=["TestRTCounterexampleInterruptedVetoRetryCompletesWithdrawal","TestRTCounterexampleSingleCaseAliasedPolicyFieldMustRefuse","TestRTCounterexampleChangesRequestedWithdrawsPreviousApproval","TestRTCounterexampleDisposedReplayRestoresOriginalOutcome","TestRTCounterexampleReaderNumberMustMatchSignedVerdict","TestRTCounterexampleEquivalentPublicKeyEncodingsAreOneSigner"];const observed=names.every(n=>log.includes("--- PASS: "+n));const sha=crypto.createHash("sha256").update(log).digest("hex");console.log(JSON.stringify({original_source:head,parent_source:"e96f5f3dc828b26c2b0e60f8af68a233ff7bb5f0",host:"ENG-UK-0006",uid:504,completed_at:new Date().toISOString(),source_vet_exit:Number(fs.readFileSync(root+"/source-vet.exit","utf8")),source_race_exit:Number(fs.readFileSync(root+"/source-race.exit","utf8")),diagnostic_test_exit:Number(rc),six_original_witnesses_pass:observed,qualification_pass:observed&&Number(rc)===0,log_sha256:sha,scope:"unchanged source vet and race, then original six diagnostics; fake GitHub and synthetic keys",deployment:false},null,2));
JS
printf 'completed\n' > "$root/phase"
cat "$root/diagnostic-completion.json"

test "$rt_diagnostic_exit" = 0
