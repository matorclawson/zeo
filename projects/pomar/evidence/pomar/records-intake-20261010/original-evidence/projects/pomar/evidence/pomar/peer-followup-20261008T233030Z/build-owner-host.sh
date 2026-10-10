#!/bin/bash
set -euo pipefail
umask 077
stage=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/peer-updates-20261008T233030Z
source=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/integration-20261007T0230Z/normal-interfaces-20261008/review-corrections
export GOMAXPROCS=2
export GOCACHE="$stage/go-cache"
export TMPDIR="$stage"
export GOPROXY=off
export GOSUMDB=off
export CGO_ENABLED=0
cd "$source"
[ "$(git rev-parse HEAD)" = 69ec212f764ffc184eb3f9c01371dad629164694 ]
[ -z "$(git status --porcelain)" ]
go build -p 2 -trimpath -o "$stage/pomar-agent-host-69ec212" ./cmd/pomar-agent-host
go build -p 2 -trimpath -o "$stage/pomar-agent-owner-69ec212" ./cmd/pomar-agent-owner
go version -m "$stage/pomar-agent-host-69ec212"
go version -m "$stage/pomar-agent-owner-69ec212"
[ "$(git rev-parse HEAD)" = 69ec212f764ffc184eb3f9c01371dad629164694 ]
[ -z "$(git status --porcelain)" ]
