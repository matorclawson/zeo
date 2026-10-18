#!/bin/bash
set -euo pipefail
umask 077
base=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation
work="$base/tmp/pomar-product-upgrade-20261010/fix-forward-20261011"
cd "$work/source"
[ "$(id -u)" = 503 ]
[ "$(git rev-parse HEAD)" = 59a9d186cb562ee45ec97099e1c6504940add568 ]
[ "$(git rev-parse HEAD^{tree})" = 131a19e928e49ff76f41945a6e68a9b2355d8266 ]
[ -z "$(git status --porcelain)" ]
export GOTOOLCHAIN=local GOFLAGS=-mod=readonly GOMAXPROCS=2 GOMEMLIMIT=2GiB
export GOCACHE="$base/tmp/registry-capacity-go-cache-20261010" TMPDIR="$base/tmp"
mkdir -m 0700 "$work/merged-cli-signing"
go build -trimpath -ldflags='-X main.sourceCommit=59a9d186cb562ee45ec97099e1c6504940add568' -o "$work/merged-cli-signing/pomar" ./cmd/pomar
go version
go version -m "$work/merged-cli-signing/pomar"
"$work/merged-cli-signing/pomar" version
shasum -a 256 "$work/merged-cli-signing/pomar"
[ -z "$(git status --porcelain)" ]
