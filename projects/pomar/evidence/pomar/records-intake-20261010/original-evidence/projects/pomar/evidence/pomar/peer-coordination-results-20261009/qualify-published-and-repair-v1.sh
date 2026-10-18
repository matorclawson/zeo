#!/bin/bash
set -euo pipefail
base=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/peer-coordination-20261009T042209Z
export GOMAXPROCS=2 GOCACHE="$base/go-cache" TMPDIR=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp GOPROXY=off GOSUMDB=off GOTOOLCHAIN=local
cd "$base/pr99"
[ "$(git rev-parse HEAD)" = bba6690f8716c215148b507a68871f8905d28917 ]
go test -p=2 -race -count=3 ./internal/seatapi ./internal/seatdecl > "$base/pr99-focused-race.log" 2>&1
[ -z "$(git status --porcelain)" ]
cd "$base/manager"
[ -z "$(git status --porcelain)" ]
git checkout --detach 075e209bdd09919e4e1579f472b1d51a070181cd
[ "$(git rev-parse HEAD)" = 075e209bdd09919e4e1579f472b1d51a070181cd ]
plugins="$(xcode-select -p)/usr/lib/swift/host/plugins/testing"
make verify GOFLAGS='-mod=readonly -p=2' SWIFT_FLAGS="--package-path host --force-resolved-versions --jobs 2 -Xswiftc -plugin-path -Xswiftc $plugins" HYGIENE_DENYLIST=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/integration-20261007T0230Z/fence-missing-path-20261008/.hygiene/denylist.txt HYGIENE_REQUIRE=1 > "$base/manager-published-native.log" 2>&1
[ -z "$(git status --porcelain)" ]
echo 'PR99 focused repair and published PR100 native gate completed.'
