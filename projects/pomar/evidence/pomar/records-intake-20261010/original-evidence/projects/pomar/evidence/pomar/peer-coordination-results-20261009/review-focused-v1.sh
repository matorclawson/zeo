#!/bin/bash
set -euo pipefail
base=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/peer-coordination-20261009T042209Z
export GOMAXPROCS=2 GOCACHE="$base/go-cache" GOPROXY=off GOSUMDB=off GOTOOLCHAIN=local TMPDIR=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp
cd "$base/pr92"
[ "$(git rev-parse HEAD)" = 8da02170f44994878a723408863b62c76fc097d3 ]
[ -z "$(git status --porcelain)" ]
go test -p=2 -race -count=2 ./internal/seatdecl ./internal/seatapi ./cmd/pomar > "$base/pr92-focused-race.log" 2>&1
cd "$base/pr93"
[ "$(git rev-parse HEAD)" = 92e7f77093e81f9a7944e3f2a4fb48583fd24ca9 ]
[ -z "$(git status --porcelain)" ]
go test -p=2 -race -count=2 ./internal/seatapi ./cmd/pomar > "$base/pr93-focused-race.log" 2>&1
set +e
go test -p=2 -overlay "$base/seatapi-review-overlay.json" -run '^TestOwner(ReadRoutesDoNotInitializeStore|DeclareRefusesSymlinkedEmptySeatDirectory)$' -count=1 -v ./internal/seatapi > "$base/pr91-93-owner-counterexamples.log" 2>&1
rc=$?
set -e
[ "$rc" = 1 ] || { echo "Unexpected counterexample result=$rc";exit 1; }
go test -p=2 -race -run '^TestControlSocketScopesEveryAttemptRouteByClass$' -count=3 ./internal/manager > "$base/pr93-manager-isolated.log" 2>&1
[ -z "$(git status --porcelain)" ]
echo 'Focused checks completed; inspect counterexamples separately, this is not a whole-head native PASS.'
