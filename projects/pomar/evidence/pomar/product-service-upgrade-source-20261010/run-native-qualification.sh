#!/bin/bash
set -euo pipefail
umask 022
export PATH=/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin
export GOTOOLCHAIN=local GOFLAGS=-mod=readonly GOMAXPROCS=2 GOMEMLIMIT=2GiB
export GOCACHE=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/registry-capacity-go-cache-20261010
export TMPDIR=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp
[ "$(id -u)" = 503 ]
cd /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/pomar-product-upgrade-20261010/source
[ "$(git rev-parse HEAD)" = 4a3e666f1a5a70661388b4169016ba677c4671b6 ]
[ -z "$(git status --porcelain)" ]
make verify HYGIENE_DENYLIST=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/native-request-reply-20261006/hygiene-denylist.txt HYGIENE_REQUIRE=1
go test -race -count=1 ./internal/npmproxy
go test -race -count=1 ./internal/serviceupgrade ./cmd/pomar
mkdir -p /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/pomar-product-upgrade-20261010/product-tools
go build -trimpath -ldflags "-X main.sourceCommit=4a3e666f1a5a70661388b4169016ba677c4671b6" -o /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/pomar-product-upgrade-20261010/product-tools/pomar ./cmd/pomar
[ -z "$(git status --porcelain)" ]
cd /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/pomar-product-upgrade-20261010/baseline
[ "$(git rev-parse HEAD)" = 2195b7f943773049324faf9152e19d529038b6f5 ]
[ -z "$(git status --porcelain)" ]
make verify HYGIENE_DENYLIST=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/native-request-reply-20261006/hygiene-denylist.txt HYGIENE_REQUIRE=1
go test -race -count=1 ./internal/npmproxy
mkdir -p /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/pomar-product-upgrade-20261010/repair-payload
go build -trimpath -ldflags "-X main.sourceCommit=2195b7f943773049324faf9152e19d529038b6f5" -o /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/pomar-product-upgrade-20261010/repair-payload/pomar ./cmd/pomar
host_path=$(swift build --package-path host --show-bin-path)
cp "$host_path/pomar-host" /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/pomar-product-upgrade-20261010/repair-payload/pomar-host
cp host/pomar-host.entitlements /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/pomar-product-upgrade-20261010/repair-payload/pomar-host.entitlements
[ -z "$(git status --porcelain)" ]
