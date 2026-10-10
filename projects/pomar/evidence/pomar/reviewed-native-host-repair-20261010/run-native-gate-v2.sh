#!/bin/bash
set -euo pipefail
umask 022
export PATH=/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin
export GOTOOLCHAIN=local GOFLAGS=-mod=readonly GOMAXPROCS=2 GOMEMLIMIT=2GiB
export GOCACHE="/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/registry-capacity-go-cache-20261010"
export TMPDIR="/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/r10"
mkdir -p "$TMPDIR"
cd "/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/profrod-end-to-end-followthrough-20261010T0243Z/helper-exit-repair/source"
test "$(id -u)" = 503
test -z "$(git status --porcelain)"
git rev-parse HEAD
make verify HYGIENE_DENYLIST="/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/native-request-reply-20261006/hygiene-denylist.txt" HYGIENE_REQUIRE=1
go test -race -count=1 ./internal/npmproxy

/Users/Shared/zeo-host-lock-handoff-20261008-9c21b2f3/node scripts/qualify-registry-diagnostic-test.mjs
/Users/Shared/zeo-host-lock-handoff-20261008-9c21b2f3/node scripts/sample-job-pressure-test.mjs
