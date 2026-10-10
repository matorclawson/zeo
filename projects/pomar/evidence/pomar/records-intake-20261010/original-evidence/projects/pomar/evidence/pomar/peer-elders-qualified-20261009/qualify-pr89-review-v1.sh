#!/bin/bash
set -euo pipefail
base=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/peer-elders-followthrough-20261009T032550Z
export GOMAXPROCS=2 GOCACHE="$base/go-cache" GOPROXY=off GOSUMDB=off GOTOOLCHAIN=local TMPDIR=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp
cd "$base/pr89"
[ "$(git rev-parse HEAD)" = f8ffb2201a5d315935dc3ad84e8170b77f6f8f53 ]
[ -z "$(git status --porcelain)" ]
go test -p=2 -race -count=2 ./internal/seatdecl > "$base/pr89-focused-race.log" 2>&1
set +e
go test -p=2 -overlay "$base/pr89-review-overlay.json" -run '^TestOwnerReviewStrictDeclarationRefusals$' -count=1 -v ./internal/seatdecl > "$base/pr89-counterexamples.log" 2>&1
rc=$?
set -e
[ "$rc" = 1 ] || { echo "Unexpected counterexample exit=$rc"; exit 1; }
[ -z "$(git status --porcelain)" ]
echo 'Existing suite passed; strict-declaration counterexamples reproduced; inspect saved log, this is not a release PASS.'
