#!/bin/bash
set -euo pipefail
umask 022
export PATH=/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin
export GOTOOLCHAIN=local GOFLAGS=-mod=readonly GOMAXPROCS=2 GOMEMLIMIT=2GiB
export GOCACHE=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/registry-capacity-go-cache-20261010
export TMPDIR=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp
cd /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/pomar-product-upgrade-20261010/fix-forward-20261011/source
[ "$(id -u)" = 503 ]
[ "$(git rev-parse HEAD)" = c39c38b86481522f687ddc6068b4fdc8608fe87d ]
[ -z "$(git status --porcelain)" ]
make verify HYGIENE_DENYLIST=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/native-request-reply-20261006/hygiene-denylist.txt HYGIENE_REQUIRE=1
go test -race -count=1 -v ./internal/serviceupgrade ./cmd/pomar
[ -z "$(git status --porcelain)" ]
