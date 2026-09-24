#!/bin/bash
set -euo pipefail
umask 077
P=/Users/rodbot/.local/share/zeo-independent/worker-v2-qualification-20260919
Z=/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/qualified-ci-integration/zeo-darwin-arm64
R=/Users/rodbot/.local/share/zeo/go-only-migration-20260911
W=/Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-review-20260919
C=/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima
S=8f0e4beb656bc38fdb62172b2d9bcb25137917d2
B=b696be62a61561ee78a5d6e13ffbc6478fc7a31d
printf '98e41bb475dfacd36e6d9c8bd9f2ce67be31c760129e8cdabcd2842629486ee8  %s\n' "$Z" | shasum -a 256 -c -
test "$(git -C "$W" rev-parse HEAD)" = "$S"
test -z "$(git -C "$W" status --porcelain)"
"$C" ssh --profile zeoci -- sh -s < /Users/rodbot/.local/share/zeo-independent/pr133-integration-20260919/post-clock-c76c985e-v1/check-clock.sh > "$P/clock-before.txt"
"$C" ssh --profile zeoci -- sh -c 'set -eu; test -z "$(docker ps -q)"; df -Pk "$HOME/zeo-ci-jobs" /var/lib/docker; test "$(df -Pk "$HOME/zeo-ci-jobs" | awk "NR==2 {print \$4}")" -ge 1310720; test "$(df -Pk /var/lib/docker | awk "NR==2 {print \$4}")" -ge 8388608' < /dev/null > "$P/capacity-before.txt"
mkdir "$P/gate-dispatch-claim"
"$Z" ci local install --runtime-root "$R" --file "$P/gate-plan.json" > "$P/plan-install.json"
"$Z" ci local prepare --runtime-root "$R" --plan ci-worker-v2-8f0e4beb-v1 --head "$S" --base "$B" --generation slice1 > "$P/request.json"
ID=$(jq -er .id "$P/request.json")
echo "Worker v2 isolated full gate request: $ID"
"$Z" ci local run --runtime-root "$R" --id "$ID" > "$P/gate-result.json" 2> "$P/gate.stderr"
"$Z" ci local receipt --runtime-root "$R" --id "$ID" > "$P/receipt.json"
jq '{state,exit_code,request,log_digest}' "$P/receipt.json"
jq -e '.state=="PASSED" and .exit_code==0' "$P/receipt.json" >/dev/null
