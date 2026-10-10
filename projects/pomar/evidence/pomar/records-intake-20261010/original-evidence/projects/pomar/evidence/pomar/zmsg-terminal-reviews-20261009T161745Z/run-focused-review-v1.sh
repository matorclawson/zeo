#!/bin/bash
set -euo pipefail
base=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/zmsg-coordination-20261009T161745Z
cd "$base/pr106"
[ "$(git rev-parse HEAD)" = dec51f49a4341b8aa0d64c331f314fd4ecd98a96 ]
[ -z "$(git status --porcelain)" ]
export GOMAXPROCS=2 GOCACHE="$base/go-cache" GOPROXY=off GOSUMDB=off GOTOOLCHAIN=local TMPDIR="$base"
/opt/homebrew/bin/go test -p=2 -race -count=2 ./internal/seatterm > "$base/pr106-existing-focused.log" 2>&1
set +e
/opt/homebrew/bin/go test -p=2 -overlay "$base/review-overlay.json" -run '^TestReviewerClosedPeerWithBlockedPTYInput$' -count=1 -timeout=40s -v ./internal/seatterm > "$base/pr106-input-counterexample.log" 2>&1
input_rc=$?
/opt/homebrew/bin/go test -p=2 -overlay "$base/review-overlay.json" -run '^TestReviewerSeatUpRefusesStaleRunningSource$' -count=1 -timeout=40s -v ./cmd/pomar > "$base/pr103-source-binding-counterexample.log" 2>&1
source_rc=$?
set -e
[ -z "$(git status --porcelain)" ]
printf '{"input_exit":%s,"source_exit":%s,"ordinary_suite_exit":0,"full_native_gate":"NOT_RUN"}\n' "$input_rc" "$source_rc" > "$base/focused-review-result.json"
cat "$base/focused-review-result.json"
