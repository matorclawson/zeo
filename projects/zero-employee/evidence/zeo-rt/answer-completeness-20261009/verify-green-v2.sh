#!/bin/bash
set -eu
umask 077
root=/Users/zeobuild/zeo-rt-recovery-20261005/answer-completeness-green-20261009-v2
cd "$root"
[ "$(/usr/bin/id -u)" = 504 ]
[ "$(/bin/hostname)" = ENG-UK-0006 ]
hash() { /usr/bin/shasum -a 256 "$1" | /usr/bin/cut -d ' ' -f1; }
[ "$(hash source.bundle)" = 3aaae2b49c6b9e0d65ebf19a2a2d7ee8a96b92d09ee768494feb8c79cbc1f2f3 ]
[ "$(hash fixture-zeo)" = 6f4c7c74eda8b0f79593f221c7be0d42fa2b9ac97775092f0d0fadb96d636081 ]
go=/opt/homebrew/Cellar/go/1.27.0/libexec/bin/go
git=/Library/Developer/CommandLineTools/usr/bin/git
[ "$(hash "$go")" = 71c4991041d8e44975c882e4f72005719c958013d3340dc665a3808b72ddf702 ]
[ "$(hash "$git")" = 74afa4161aea7b0ae08ccdf22deb908438427c59d97a902ef3a2cf37589da1ad ]
# A fresh verified helper owns this lock; do not create or remove owner.json.
[ -f /tmp/ducktyper-host-lock/owner.json ]
[ "$(/usr/bin/plutil -extract job raw -o - /tmp/ducktyper-host-lock/owner.json)" = zeo-rt-answer-completeness-green-20261009-v2 ]
free_k=$(/bin/df -k "$root" | /usr/bin/awk 'NR==2 {print $4}')
fill=$(/bin/df -k "$root" | /usr/bin/awk 'NR==2 {gsub(/%/,"",$5);print $5}')
[ "$free_k" -ge 8388608 ] && [ "$fill" -lt 85 ]
export PATH=/opt/homebrew/bin:/usr/bin:/bin
export GIT_OPTIONAL_LOCKS=0 GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null
export TMPDIR=/Users/zeobuild/r41 GOTMPDIR=/Users/zeobuild/r41
export GOMODCACHE=/Users/zeobuild/zeo-rt-recovery-20261005/cache/modules
export GOCACHE=/Users/zeobuild/zeo-rt-recovery-20261005/cache/go
export GOPROXY=off GOSUMDB=off GOTOOLCHAIN=local GOFLAGS=-p=2 GOMAXPROCS=2 GOMEMLIMIT=2GiB
export ZMSG_TEST_TMP="$root" ZMSG_TEST_ZEO="$root/fixture-zeo" ZMAIL_ZEO="$root/fixture-zeo"
/bin/chmod 500 fixture-zeo
{
  /bin/date -u +%Y-%m-%dT%H:%M:%SZ
  /bin/hostname
  /usr/bin/id -u
  /bin/df -h /
  /bin/df -h "$root"
  /usr/bin/plutil -extract job raw -o - /tmp/ducktyper-host-lock/owner.json
} > started.txt
"$git" clone --no-checkout source.bundle checkout > clone.log 2>&1
"$git" -C checkout checkout --detach 883a12724490b614490b641037e6d8a69e08071c >> clone.log 2>&1
[ "$("$git" -C checkout rev-parse 'HEAD^{tree}')" = ae2cea21526e8b37fc39de92ca1a59638f95f979 ]
cd checkout
run() {
  label=$1
  shift
  set +e
  "$@" > "$root/$label.log" 2>&1
  result=$?
  set -e
  printf '%s exit=%s sha256=%s\n' "$label" "$result" "$(hash "$root/$label.log")" >> "$root/results.txt"
  if [ "$result" -ne 0 ]; then
    printf 'FAILED: %s; normal child exit %s\n' "$label" "$result" > "$root/completion.txt"
    exit "$result"
  fi
}
run fsck "$git" fsck --full --no-reflogs
run vet "$go" vet ./...
run lookup "$go" test -race -count=1 -timeout=5m -run '^TestAnswerLookup' -v ./messagelog
run race "$go" test -race -count=1 -timeout=5m -v ./...
run inbox-order /bin/bash tests/inbox-order-v1.sh
run wake /bin/bash tests/wake-v1.sh
run council /bin/bash tests/council-v1.sh
# Remote live-network/restart tests are deliberately outside this source run.
[ -z "$("$git" status --porcelain)" ]
printf '%s\n' 'PASSED: 883a12724490b614490b641037e6d8a69e08071c' \
  'Scope: fresh all-package vet/race plus isolated CLI inbox-order/wake/council fixtures.' \
  'Not a signed Runtime gate, production IO adapter qualification, live rollout or runtime admission.' \
  'Source clean; every child completed normally.' > "$root/completion.txt"
/bin/date -u +%Y-%m-%dT%H:%M:%SZ >> "$root/completion.txt"
/bin/cat "$root/results.txt" "$root/completion.txt"



