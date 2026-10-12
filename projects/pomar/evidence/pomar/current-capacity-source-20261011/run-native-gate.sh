#!/bin/bash
set -euo pipefail
umask 022
export PATH=/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin
export GOTOOLCHAIN=local GOFLAGS=-mod=readonly GOMAXPROCS=2 GOMEMLIMIT=2GiB
export GOCACHE=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/registry-capacity-go-cache-20261010
export TMPDIR=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp
cd /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/parallel-admission-source-20261011/source
[ "$(id -u)" = 503 ]
[ "$(git rev-parse HEAD)" = a1cd1b817b752b07944bd405ff57242861d6690e ]
[ -z "$(git status --porcelain)" ]
plugins="$(xcode-select -p)/usr/lib/swift/host/plugins/testing"
swift_flags="--package-path host --force-resolved-versions --jobs 2"
if [ -d "$plugins" ]; then swift_flags="$swift_flags -Xswiftc -plugin-path -Xswiftc $plugins"; fi
make verify HYGIENE_DENYLIST=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/native-request-reply-20261006/hygiene-denylist.txt HYGIENE_REQUIRE=1 SWIFT_FLAGS="$swift_flags"
go test -race -count=1 ./internal/capacity ./internal/manager
[ -z "$(git status --porcelain)" ]
