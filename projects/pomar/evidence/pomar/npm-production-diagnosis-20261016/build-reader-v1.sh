#!/bin/bash
set -euo pipefail
C=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation
D=$C/tmp/continuation-20261016/npm-production-diagnosis
cd "$D/reader-v1"
export PATH=/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin
export GO111MODULE=off GOTOOLCHAIN=local GOMAXPROCS=1 CGO_ENABLED=1
export TMPDIR="$D/native-tmp/" GOCACHE="$C/tmp/ops-go-cache"
export GOPROXY=off GOSUMDB=off
/opt/homebrew/bin/go test -count=1 -timeout=90s -v . > "$D/reader-tests-v1.log" 2>&1
/opt/homebrew/bin/go build -trimpath -o "$D/npm-f32d-trace-v1" .
/usr/bin/shasum -a 256 "$D/npm-f32d-trace-v1"
/usr/bin/otool -L "$D/npm-f32d-trace-v1"
