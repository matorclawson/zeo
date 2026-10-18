#!/bin/bash
set -euo pipefail
base=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/zmsg-peer-reviews-20261009T2018Z
export GOMAXPROCS=2 GOCACHE="$base/go-cache" GOTOOLCHAIN=local GOPROXY=off GOSUMDB=off TMPDIR=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp
cd "$base/pr108"
go test -p 2 -race -count=3 ./internal/seatterm > "$base/pr108-race.log" 2>&1
cd "$base/pr109"
go test -p 2 -race -count=2 ./cmd/pomar ./internal/agentenv > "$base/pr109-race.log" 2>&1
cd "$base/pr110"
go test -p 2 -race -count=2 ./internal/seatdecl > "$base/pr110-race.log" 2>&1
cd "$base/pr108"
cp "$base/reviewer_deadline_failure_test.go" internal/seatterm/reviewer_deadline_failure_test.go
set +e
go test -p 2 -race -count=1 -run TestReviewerFiniteDeadlineFailureCannotHoldFinalClose ./internal/seatterm > "$base/pr108-deadline-error.log" 2>&1
first=$?
set -e
cd "$base/pr109"
set +e
go test -p 2 -race -overlay "$base/negative-control-overlay.json" -count=1 -run 'TestSeatUpRefusesARunningEnvironmentFromAStaleDeclaration|TestSeatUpRefusesAnEnvironmentFromAStaleProfile' ./cmd/pomar > "$base/pr109-negative-control.log" 2>&1
negative=$?
set -e
printf '{"pr108_owner_race":"PASS","pr109_owner_race":"PASS","pr110_owner_race":"PASS","pr108_finite_deadline_fixture_exit":%s,"pr109_disabled_check_control_exit":%s}\n' "$first" "$negative" > "$base/focused-result.json"
