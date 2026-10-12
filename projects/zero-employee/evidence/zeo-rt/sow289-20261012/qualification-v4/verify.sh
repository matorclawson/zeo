#!/bin/bash
set -euo pipefail
umask 077
root=/Users/zeobuild/zeo-rt-recovery-20261005/ruleset-operator-fixtures-20261012-v4
trap 'rc=$?; printf "%s\n" "$rc" > "$root/native.exit"' EXIT
test "$(/usr/bin/id -u)" = 504
test "$(/usr/sbin/scutil --get LocalHostName)" = ENG-UK-0006
go=/opt/homebrew/Cellar/go/1.27.0/libexec/bin/go
node=/Users/Shared/zeo-host-lock-handoff-20261008-9c21b2f3/node
test "$(/usr/bin/shasum -a256 "$go" | /usr/bin/awk '{print $1}')" = 71c4991041d8e44975c882e4f72005719c958013d3340dc665a3808b72ddf702
test "$(/usr/bin/shasum -a256 /usr/bin/jq | /usr/bin/awk '{print $1}')" = 6de4a915497277d6787ce09beaeb0e2f66b2ca04125752a219d12a302491c660
test "$(/usr/bin/shasum -a256 "$node" | /usr/bin/awk '{print $1}')" = 27db838bb204ef7c21df2931f5656e4c8fb32e6e947f363a402b49714d32b5b1
"$node" -e 'const fs=require("fs"),os=require("os");const v=JSON.parse(fs.readFileSync("/tmp/ducktyper-host-lock/owner.json"));if(v.job!=="zeo-rt-ruleset-operator-fixtures-20261012-v4"||os.loadavg()[1]/os.cpus().length>0.67)process.exit(1);console.log(JSON.stringify(v));' > "$root/admitted.json"
/bin/df -Pk /System/Volumes/Data > "$root/disk-before.txt"
/usr/bin/awk 'NR==2{gsub(/%/,"",$5);if($5>=85 || $4<8*1024*1024)exit 1}' "$root/disk-before.txt"
test "$(/usr/bin/shasum -a256 "$root/packet.tar.gz" | /usr/bin/awk '{print $1}')" = c1d16c5e80a7807949ef1184e7a08f1abde9b8c20b66d0876f3b2dc61062290a
mkdir -m0700 "$root/packet"
/usr/bin/tar -xzf "$root/packet.tar.gz" -C "$root/packet"
cd "$root/packet"
/usr/bin/shasum -a256 -c SHA256SUMS > "$root/packet-sums.log"
export PATH=/opt/homebrew/Cellar/go/1.27.0/libexec/bin:/usr/bin:/bin:/usr/sbin:/sbin
export GOCACHE=/Users/zeobuild/zeo-rt-recovery-20261005/cache/go GOMODCACHE=/Users/zeobuild/zeo-rt-recovery-20261005/cache/modules
export CGO_ENABLED=0
export GOPROXY=off GOSUMDB=off GOTOOLCHAIN=local GOFLAGS='-p=2 -mod=readonly' GOMAXPROCS=2 GOMEMLIMIT=2GiB
native_tmp=/Users/zeobuild/rs7a4
mkdir -m0700 "$native_tmp"
export TMPDIR="$native_tmp" GOTMPDIR="$native_tmp"
printf 'build_offline_transport\n' > "$root/phase"
"$go" build -o "$root/fake-gh" "$root/packet/fixture-gh.go" > "$root/build.log" 2>&1
export FIXTURE_GH="$root/fake-gh" ZEO_RULES_JQ_BIN=/usr/bin/jq
unset GH_TOKEN GITHUB_TOKEN GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN
printf 'offline_operator_fixtures\n' > "$root/phase"
/bin/bash "$root/packet/test-fixtures.sh" > "$root/fixture.log" 2>&1
printf '0\n' > "$root/fixture.exit"
/bin/date -u '+%Y-%m-%dT%H:%M:%SZ' > "$root/completed_at.txt"
printf 'completed\n' > "$root/phase"
/usr/bin/shasum -a256 "$root/fixture.log" "$root/packet.tar.gz" > "$root/log-sha256.txt"
cat "$root/fixture.log"
