#!/bin/bash
set -euo pipefail
base=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/peer-coordination-20261009T042209Z
export GOMAXPROCS=2 GOCACHE="$base/go-cache" TMPDIR=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp GOPROXY=off GOSUMDB=off GOTOOLCHAIN=local
cd "$base/manager"
[ "$(git rev-parse HEAD)" = d3a6ded312e63bb7a05c2c8b3abdaa90cd427e44 ] || { git rev-parse HEAD; exit 1; }
[ -z "$(git status --porcelain)" ]
go test -p=2 -race -count=25 -run "^(TestControlSocketScopesEveryAttemptRouteByClass|TestCtlSocketServesTheStreamsRoutesOnly)$" ./internal/manager > "$base/manager-socket-stress.log" 2>&1
plugins="$(xcode-select -p)/usr/lib/swift/host/plugins/testing"
make verify GOFLAGS='-mod=readonly -p=2' SWIFT_FLAGS="--package-path host --force-resolved-versions --jobs 2 -Xswiftc -plugin-path -Xswiftc $plugins" HYGIENE_DENYLIST=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/integration-20261007T0230Z/fence-missing-path-20261008/.hygiene/denylist.txt HYGIENE_REQUIRE=1
[ -z "$(git status --porcelain)" ]
