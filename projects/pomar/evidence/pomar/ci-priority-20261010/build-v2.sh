#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
[ "$(/opt/homebrew/bin/go version)" = 'go version go1.27.0 darwin/arm64' ] || exit 1
env -i PATH=/opt/homebrew/bin:/usr/bin:/bin LC_ALL=C TZ=UTC \
 GOENV=off GO111MODULE=on GOWORK=off GOTOOLCHAIN=local GOFLAGS= \
 CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 GOARM64=v8.0 GOEXPERIMENT= \
 GOPROXY=off GOSUMDB=off \
 GOCACHE=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/architect-request-20261010T174807Z/go-cache \
 /opt/homebrew/bin/go build -trimpath -buildvcs=false -o npm-trace-v2 .
