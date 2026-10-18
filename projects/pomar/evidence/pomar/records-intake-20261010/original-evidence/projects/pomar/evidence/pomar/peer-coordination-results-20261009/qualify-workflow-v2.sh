#!/bin/bash
set -euo pipefail
base=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/peer-coordination-20261009T042209Z
export GOMAXPROCS=2 GOCACHE="$base/go-cache" TMPDIR=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp GOPROXY=off GOSUMDB=off GOTOOLCHAIN=local
cd "$base/workflow"
[ "$(git rev-parse HEAD)" = f8ac76ea3e53d0bf45e931ca04c26b0cc0474e67 ] || { git rev-parse HEAD; exit 1; }
[ -z "$(git status --porcelain)" ]
/Users/Shared/zeo-host-lock-handoff-20261008-9c21b2f3/node --test .github/workflows/review-head.test.cjs
plugins="$(xcode-select -p)/usr/lib/swift/host/plugins/testing"
make verify GOFLAGS='-mod=readonly -p=2' SWIFT_FLAGS="--package-path host --force-resolved-versions --jobs 2 -Xswiftc -plugin-path -Xswiftc $plugins" HYGIENE_DENYLIST=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/integration-20261007T0230Z/fence-missing-path-20261008/.hygiene/denylist.txt HYGIENE_REQUIRE=1
[ -z "$(git status --porcelain)" ]
