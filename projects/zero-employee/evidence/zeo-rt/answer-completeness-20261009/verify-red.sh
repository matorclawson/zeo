#!/bin/bash
set -eu
umask 077
root=/Users/zeobuild/zeo-rt-recovery-20261005/answer-completeness-red-20261009-v1
cd "$root"
[ "$(/usr/bin/id -u)" = 504 ]
[ "$(/bin/hostname)" = ENG-UK-0006 ]
hash() { /usr/bin/shasum -a 256 "$1" | /usr/bin/cut -d ' ' -f1; }
[ "$(hash red.bundle)" = 658003cdf2ccbb95ed4050d9c8b5464c201986cba1590633a6c26520faace7d1 ]
go=/opt/homebrew/Cellar/go/1.27.0/libexec/bin/go
git=/Library/Developer/CommandLineTools/usr/bin/git
[ "$(hash "$go")" = 71c4991041d8e44975c882e4f72005719c958013d3340dc665a3808b72ddf702 ]
[ "$(hash "$git")" = 74afa4161aea7b0ae08ccdf22deb908438427c59d97a902ef3a2cf37589da1ad ]
[ "$(/usr/bin/plutil -extract job raw -o - /tmp/ducktyper-host-lock/owner.json)" = zeo-rt-answer-completeness-red-20261009-v1 ]
free_k=$(/bin/df -k "$root" | /usr/bin/awk 'NR==2 {print $4}')
fill=$(/bin/df -k "$root" | /usr/bin/awk 'NR==2 {gsub(/%/,"",$5);print $5}')
[ "$free_k" -ge 8388608 ] && [ "$fill" -lt 85 ]
export PATH=/opt/homebrew/bin:/usr/bin:/bin
export GIT_OPTIONAL_LOCKS=0 GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null
export TMPDIR=/Users/zeobuild/r41 GOTMPDIR=/Users/zeobuild/r41
export GOMODCACHE=/Users/zeobuild/zeo-rt-recovery-20261005/cache/modules
export GOCACHE=/Users/zeobuild/zeo-rt-recovery-20261005/cache/go
export GOPROXY=off GOSUMDB=off GOTOOLCHAIN=local GOFLAGS=-p=2 GOMAXPROCS=2 GOMEMLIMIT=2GiB
{
 /bin/date -u +%Y-%m-%dT%H:%M:%SZ
 /bin/hostname
 /usr/bin/id -u
 /usr/bin/plutil -extract job raw -o - /tmp/ducktyper-host-lock/owner.json
} > red-started.txt
"$git" clone --no-checkout red.bundle red-checkout > red-clone.log 2>&1
"$git" -C red-checkout checkout --detach 00d3d3e316b6961ef182c65be17acabd3d803f1b >> red-clone.log 2>&1
[ "$("$git" -C red-checkout rev-parse 'HEAD^{tree}')" = d63c6a02fe310afe344703cd61e6b2f69560cd16 ]
cd red-checkout
set +e
"$go" test -race -count=1 -timeout=5m -run '^TestAnswerLookupCompleteness' -v ./messagelog > "$root/red-race.log" 2>&1
result=$?
set -e
printf 'exit=%s sha256=%s\n' "$result" "$(hash "$root/red-race.log")" > "$root/red-results.txt"
[ "$result" = 1 ]
/usr/bin/grep -q 'want message.already_answered, got <nil>' "$root/red-race.log"
! /usr/bin/grep -q 'build failed' "$root/red-race.log"
[ -z "$("$git" status --porcelain)" ]
/bin/date -u +%Y-%m-%dT%H:%M:%SZ > "$root/red-completion.txt"
printf '%s\n' 'RED CONFIRMED at 00d3d3e316b6961ef182c65be17acabd3d803f1b: compiled regressions expose uninitialised index permitting a second answer.' >> "$root/red-completion.txt"
/bin/cat "$root/red-results.txt" "$root/red-completion.txt"


