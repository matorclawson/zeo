#!/bin/bash
set -euo pipefail
base=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/zmsg-peer-reviews-20261009T2018Z
export GOMAXPROCS=2 GOCACHE="$base/go-cache" GOTOOLCHAIN=local GOPROXY=off GOSUMDB=off TMPDIR=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp
cd "$base/pr111"
go test -p 2 -race -count=3 ./internal/seatdecl > "$base/pr111-race.log" 2>&1
set +e
go test -p 2 -race -count=1 -overlay "$base/strict-negative-overlay.json" -run 'TestParseRefusesAKeyGivenTwice|TestParseClassesRefusesAKeyGivenTwice|TestReviewerLocationStrictKeys' ./internal/seatdecl > "$base/pr111-negative-control.log" 2>&1
negative=$?
set -e
cd "$base/pr112"
go test -p 2 -race -count=2 ./cmd/pomar ./cmd/pomar-agent-host ./internal/agentenv ./internal/seatapi ./internal/seatdecl > "$base/pr112-race.log" 2>&1
cd "$base/pr109"
go test -p 2 -race -count=2 -v ./internal/pypiproxy > "$base/newsroom-parser.log" 2>&1
printf '{"pr111_race":"PASS","pr111_disabled_unique_guard_exit":%s,"pr112_race":"PASS","newsroom_export_parser_and_proxy_race":"PASS"}\n' "$negative" > "$base/focused-second-result.json"
