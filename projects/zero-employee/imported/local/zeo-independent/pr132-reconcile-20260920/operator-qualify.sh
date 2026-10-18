#!/bin/bash
set -Eeuo pipefail
umask 077
stage=preflight
trap 'rc=$?; echo "STOPPED at $stage exit=$rc. Retain records. Do not rerun before reconciliation." >&2' ERR
unset GH_TOKEN GITHUB_TOKEN GH_HOST GH_DEBUG GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN
export GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson GH_PROMPT_DISABLED=1
PACKET=/Users/rodbot/.local/share/zeo-independent/pr132-reconcile-20260920
WORK=/Users/rodbot/code/zeroemployeeorg/zero-employee-pr132-reconcile-20260920
ROOT=/Users/rodbot/.local/share/zeo/go-only-migration-20260911
ZEO=/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/qualified-ci-integration/zeo-darwin-arm64
GH=/opt/homebrew/bin/gh
COLIMA=/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima
SHA=d5b9285caadd490269af2c8bd6b7fbbbfee8d72b
OLD=aa59e0440963e09e66784baf53d285c1fe13b36d
BASE=aa59e0440963e09e66784baf53d285c1fe13b36d
PLAN=ci-pr132-reconcile-d5b9285c-v1
test ! -e "$PACKET/dispatch-claim"
RUN=$(mktemp -d "$PACKET/attempt.XXXXXX")
exec > >(tee "$RUN/transcript.log") 2>&1
check_main() {
  "$GH" api repos/rodriveracom/zero-employee/git/ref/heads/main > "$RUN/main-$1.json"
  jq -e --arg base "$BASE" '.object.sha==$base' "$RUN/main-$1.json" >/dev/null
}
stage=clock-preflight
printf '55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf  %s\n' "$COLIMA" | shasum -a 256 -c -
shasum -a 256 -c "$PACKET/prepared.sha256"
python3 - "$PACKET/clock-evidence.json" <<'CLOCK_EVIDENCE'
import hashlib,json,pathlib,sys
m=json.loads(pathlib.Path(sys.argv[1]).read_text())
for name,digest in m['sha256'].items():
    assert hashlib.sha256(pathlib.Path(name).read_bytes()).hexdigest()==digest, name
records=[json.loads(line) for line in pathlib.Path(m['trace']).read_text().splitlines()]
complete=[r for r in records if r.get('kind')=='complete']
assert len(complete)==1 and complete[0]['elapsed_seconds']>=900
assert complete[0]['realtime_regressions']==0 and complete[0]['monotonic_regressions']==0
print('Retained 900-second stability evidence verified; current guest checks follow')
CLOCK_EVIDENCE
/usr/bin/perl -e 'alarm 30; exec @ARGV' "$COLIMA" ssh --profile zeoci -- sh -s < "$PACKET/check-clock.sh" | tee "$RUN/clock-preflight.txt"
stage=preflight
echo "[1/4] Checking identity, exact source and main. Records: $RUN"
"$GH" api user > "$RUN/identity.json"
jq -e '.login=="matorclawson" and .id==261499607' "$RUN/identity.json" >/dev/null
printf '98e41bb475dfacd36e6d9c8bd9f2ce67be31c760129e8cdabcd2842629486ee8  %s\n' "$ZEO" | shasum -a 256 -c -
test "$(git -C "$WORK" rev-parse HEAD)" = "$SHA"
test -z "$(git -C "$WORK" status --porcelain)"
git -C "$WORK" merge-base --is-ancestor "$OLD" "$SHA"
git -C "$WORK" merge-base --is-ancestor "$BASE" "$SHA"
check_main before
git -C "$WORK" merge-base --is-ancestor f7d3a476dd5cd22cb7e46acdafed75464b1f0b4b "$SHA"
"$GH" pr view 132 --repo rodriveracom/zero-employee --json state,headRefOid > "$RUN/pr132-before.json"
jq -e '.state=="OPEN" and .headRefOid=="f7d3a476dd5cd22cb7e46acdafed75464b1f0b4b"' "$RUN/pr132-before.json"
stage=capacity
echo '[2/4] Checking staging; archive and retire only the previous completed worker gate if needed.'
python3 "$PACKET/archive-completed-worker.py"
/usr/bin/perl -e 'alarm 30; exec @ARGV' "$COLIMA" ssh --profile zeoci -- sh -c 'set -eu; df -Pk "$HOME/zeo-ci-jobs" /var/lib/docker; test "$(df -Pk "$HOME/zeo-ci-jobs" | awk "NR==2 {print \$4}")" -ge 1310720; test "$(df -Pk /var/lib/docker | awk "NR==2 {print \$4}")" -ge 8388608; docker ps --format "{{.ID}} {{.Names}} {{.Status}}"; test -z "$(docker ps -q)"' | tee "$RUN/capacity.txt"
# Exclusive per-candidate dispatch claim persists on failure; reconciliation precedes any retry.
mkdir "$PACKET/dispatch-claim"
printf '%s\n' "$RUN" > "$PACKET/dispatch-claim/records"
stage=install-prepare
echo '[3/4] Installing exact plan and preparing retained request...'
"$ZEO" ci local install --runtime-root "$ROOT" --file "$PACKET/gate-plan.json" > "$RUN/plan-install.json"
DIGEST=$(jq -er .plan_digest "$RUN/plan-install.json")
"$ZEO" ci local prepare --runtime-root "$ROOT" --plan "$PLAN" --head "$SHA" --base "$BASE" --generation pr132merge1 > "$RUN/request.json"
REQUEST=$(jq -er .id "$RUN/request.json")
echo "Request: $REQUEST; plan digest: $DIGEST"
stage=full-isolated-gate
echo '[4/4] Running repeated isolated cutover regression, then full make verify. Output follows; up to 30 minutes.'
"$ZEO" ci local run --runtime-root "$ROOT" --id "$REQUEST" > "$RUN/gate.log" 2>&1 &
job=$!
tail -f "$RUN/gate.log" &
viewer=$!
( while kill -0 "$job" 2>/dev/null; do sleep 20; if kill -0 "$job" 2>/dev/null; then echo "Gate still running. Request $REQUEST; retained log $RUN/gate.log"; fi; done ) &
heartbeat=$!
set +e
wait "$job"
rc=$?
set -e
kill "$heartbeat" 2>/dev/null || true
wait "$heartbeat" 2>/dev/null || true
kill "$viewer" 2>/dev/null || true
wait "$viewer" 2>/dev/null || true
tail -n 25 "$RUN/gate.log"
echo "ISOLATED_CONTROLLER_EXIT=$rc"
test "$rc" = 0
"$ZEO" ci local receipt --runtime-root "$ROOT" --id "$REQUEST" > "$RUN/receipt.json"
jq -e --arg sha "$SHA" --arg base "$BASE" --arg digest "$DIGEST" '.state=="PASSED" and .exit_code==0 and .request.head_sha==$sha and .request.base_sha==$base and .request.plan_digest==$digest' "$RUN/receipt.json"
python3 - "$ROOT" "$REQUEST" "$RUN/receipt.json" "$RUN/verified-full-gate.log" <<'LOG_CHECK'
import hashlib,json,pathlib,sys
r=json.loads(pathlib.Path(sys.argv[3]).read_text())
b=(pathlib.Path(sys.argv[1])/'local-ci/requests'/sys.argv[2]/'output.log').read_bytes()
assert hashlib.sha256((pathlib.Path(sys.argv[1])/'local-ci/requests'/sys.argv[2]/'source.bundle').read_bytes()).hexdigest()==r['request']['source_digest']
assert len(b)==r['log_bytes'] and hashlib.sha256(b).hexdigest()==r['log_digest']
pathlib.Path(sys.argv[4]).write_bytes(b)
LOG_CHECK
/usr/bin/perl -e 'alarm 30; exec @ARGV' "$COLIMA" ssh --profile zeoci -- sh -s < "$PACKET/check-clock.sh" | tee "$RUN/clock-after-gate.txt"
check_main after-gate
test "$(git -C "$WORK" rev-parse HEAD)" = "$SHA"
test -z "$(git -C "$WORK" status --porcelain)"
echo "QUALIFICATION COMPLETE: $SHA request $REQUEST. Retain $RUN."
echo 'No source publication, bootstrap policy install, PR, merge, worker transition, controller activation or revocation. Stop here for receipt reconciliation.'
