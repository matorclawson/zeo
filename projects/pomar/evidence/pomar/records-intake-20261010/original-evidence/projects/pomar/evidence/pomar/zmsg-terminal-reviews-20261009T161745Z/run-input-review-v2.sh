#!/bin/bash
set -euo pipefail
base=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/zmsg-coordination-20261009T161745Z
cd "$base/pr106"
[ "$(git rev-parse HEAD)" = dec51f49a4341b8aa0d64c331f314fd4ecd98a96 ]
[ -z "$(git status --porcelain)" ]
export GOMAXPROCS=2 GOCACHE="$base/go-cache" GOPROXY=off GOSUMDB=off GOTOOLCHAIN=local TMPDIR="$base"
set +e
/opt/homebrew/bin/go test -p=2 -overlay "$base/review-overlay-v2.json" -run '^TestReviewerClosedPeerWithBlockedPTYInput$' -count=1 -timeout=40s -v ./internal/seatterm > "$base/pr106-input-counterexample-v2.log" 2>&1
rc=$?
set -e
printf '{"input_exit":%s,"fixture":"v2 with stty Stdin explicitly inherited","full_native_gate":"NOT_RUN"}\n' "$rc" > "$base/input-review-result-v2.json"
[ -z "$(git status --porcelain)" ]
cat "$base/input-review-result-v2.json"
