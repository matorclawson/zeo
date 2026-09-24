#!/bin/bash
set -Eeuo pipefail
umask 077
stage=preflight
trap 'rc=$?; echo "STOPPED at $stage exit=$rc. Retain records. Do not rerun before reconciliation." >&2' ERR
unset GH_TOKEN GITHUB_TOKEN GH_HOST GH_DEBUG GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN
export GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson GH_PROMPT_DISABLED=1
PACKET=/Users/rodbot/.local/share/zeo-independent/pr135-integration-20260919
WORK=/Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-review-20260919
ROOT=/Users/rodbot/.local/share/zeo/go-only-migration-20260911
ZEO=/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/qualified-ci-integration/zeo-darwin-arm64
GH=/opt/homebrew/bin/gh
COLIMA=/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima
SHA=66f373e5e28b6ef68228f9289639cddb01cd1eb2
OLD=8f0e4beb656bc38fdb62172b2d9bcb25137917d2
BASE=3fde6b61d73b03b54840eadab07d7a5a37452e41
REF=refs/heads/principal/worker-v2-review-20260919
PLAN=ci-worker-v2-integrated-66f373e5-v1
POLICY=ci-worker-v2-bootstrap-20260919-v1
test ! -e "$PACKET/dispatch-claim"
RUN=$(mktemp -d "$PACKET/attempt.XXXXXX")
exec > >(tee "$RUN/transcript.log") 2>&1
check_main() {
  "$GH" api repos/rodriveracom/zero-employee/git/ref/heads/main > "$RUN/main-$1.json"
  jq -e --arg base "$BASE" '.object.sha==$base' "$RUN/main-$1.json" >/dev/null
}
check_policy() {
  cmp "$PACKET/existing-policy.json" "$ROOT/delivery-authority/policies/$POLICY.json"
  test ! -e "$ROOT/delivery-authority/revocations/$POLICY.json"
  python3 - "$PACKET/existing-policy.json" "$WORK" <<'POLICY_CHECK'
import datetime,json,pathlib,sys
p=json.loads(pathlib.Path(sys.argv[1]).read_text())
now=datetime.datetime.now(datetime.timezone.utc)
assert datetime.datetime.fromisoformat(p['issued_at'].replace('Z','+00:00'))<=now<datetime.datetime.fromisoformat(p['expires_at'].replace('Z','+00:00'))
assert p['repository_path']==sys.argv[2] and p['id']=='ci-worker-v2-bootstrap-20260919-v1'
assert p['check_publisher_id']==4796237 and p['repository']=='rodriveracom/zero-employee'
POLICY_CHECK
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
echo "[1/8] Checking identity, exact source, main and PR. Records: $RUN"
"$GH" api user > "$RUN/identity.json"
jq -e '.login=="matorclawson" and .id==261499607' "$RUN/identity.json" >/dev/null
printf '98e41bb475dfacd36e6d9c8bd9f2ce67be31c760129e8cdabcd2842629486ee8  %s\n' "$ZEO" | shasum -a 256 -c -
test "$(git -C "$WORK" rev-parse HEAD)" = "$SHA"
test -z "$(git -C "$WORK" status --porcelain)"
git -C "$WORK" merge-base --is-ancestor "$OLD" "$SHA"
git -C "$WORK" merge-base --is-ancestor "$BASE" "$SHA"
check_main before
"$GH" pr view 135 --repo rodriveracom/zero-employee --json state,isDraft,headRefOid,headRefName,author > "$RUN/pr-before.json"
jq -e --arg old "$OLD" '.state=="OPEN" and .headRefOid==$old and .headRefName=="principal/worker-v2-review-20260919" and .author.login=="matorclawson"' "$RUN/pr-before.json"
check_policy
stage=capacity
echo '[2/8] Checking staging; archive and retire only the previous completed worker gate if needed.'
python3 "$PACKET/archive-completed-worker.py"
/usr/bin/perl -e 'alarm 30; exec @ARGV' "$COLIMA" ssh --profile zeoci -- sh -c 'set -eu; df -Pk "$HOME/zeo-ci-jobs" /var/lib/docker; test "$(df -Pk "$HOME/zeo-ci-jobs" | awk "NR==2 {print \$4}")" -ge 1310720; test "$(df -Pk /var/lib/docker | awk "NR==2 {print \$4}")" -ge 8388608; docker ps --format "{{.ID}} {{.Names}} {{.Status}}"; test -z "$(docker ps -q)"' | tee "$RUN/capacity.txt"
# Exclusive per-candidate dispatch claim persists on failure; reconciliation precedes any retry.
mkdir "$PACKET/dispatch-claim"
printf '%s\n' "$RUN" > "$PACKET/dispatch-claim/records"
stage=install-prepare
echo '[3/8] Installing exact plan and preparing retained request...'
"$ZEO" ci local install --runtime-root "$ROOT" --file "$PACKET/gate-plan.json" > "$RUN/plan-install.json"
DIGEST=$(jq -er .plan_digest "$RUN/plan-install.json")
"$ZEO" ci local prepare --runtime-root "$ROOT" --plan "$PLAN" --head "$SHA" --base "$BASE" --generation mainintegration1 > "$RUN/request.json"
REQUEST=$(jq -er .id "$RUN/request.json")
echo "Request: $REQUEST; plan digest: $DIGEST"
stage=full-isolated-gate
echo '[4/8] Running full isolated make verify. Output follows; up to 30 minutes.'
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
assert len(b)==r['log_bytes'] and hashlib.sha256(b).hexdigest()==r['log_digest']
pathlib.Path(sys.argv[4]).write_bytes(b)
LOG_CHECK
/usr/bin/perl -e 'alarm 30; exec @ARGV' "$COLIMA" ssh --profile zeoci -- sh -s < "$PACKET/check-clock.sh" | tee "$RUN/clock-after-gate.txt"
check_main after-gate
stage=bootstrap-policy
echo '[5/8] Verifying the existing workspace-bound worker bootstrap policy...'
check_policy
stage=publication
echo '[6/8] Publishing exact qualified descendant through the trusted publisher...'
check_main before-push
"$GH" api repos/rodriveracom/zero-employee/git/ref/heads/principal/worker-v2-review-20260919 > "$RUN/ref-before.json"
jq -e --arg old "$OLD" '.object.sha==$old' "$RUN/ref-before.json"
git init --bare "$RUN/publisher.git"
git -C "$RUN/publisher.git" remote add origin https://github.com/rodriveracom/zero-employee.git
git -C "$RUN/publisher.git" fetch --no-tags "$WORK" "$SHA:refs/heads/verified-source"
"$ZEO" publish --runtime-root "$ROOT" --required-plan "$PLAN" --required-plan-digest "$DIGEST" --id "$REQUEST" --sha "$SHA" --ref "$REF" --repository-path "$WORK" --publisher-checkout-path "$RUN/publisher.git" --remote origin --allowed-repository rodriveracom/zero-employee --allowed-push-url https://github.com/rodriveracom/zero-employee.git --home /Users/rodbot --gh-config-dir "$GH_CONFIG_DIR" --ssh-auth-sock '' --credential-helper '!/opt/homebrew/bin/gh auth git-credential' | tee "$RUN/source-publication.json"
"$GH" api repos/rodriveracom/zero-employee/git/ref/heads/principal/worker-v2-review-20260919 > "$RUN/ref-after.json"
jq -e --arg sha "$SHA" '.object.sha==$sha' "$RUN/ref-after.json"
stage=ready-and-app-check
echo '[7/8] Marking qualified published PR ready then posting the App check. No merge.'
check_main before-app
check_policy
"$GH" pr view 135 --repo rodriveracom/zero-employee --json state,isDraft,headRefOid > "$RUN/pr-published.json"
jq -e --arg sha "$SHA" '.state=="OPEN" and .headRefOid==$sha' "$RUN/pr-published.json"
if jq -e '.isDraft' "$RUN/pr-published.json" >/dev/null; then
  "$GH" pr ready 135 --repo rodriveracom/zero-employee
fi
"$ZEO" ci local publish --runtime-root "$ROOT" --plan "$POLICY" --id "$REQUEST" --pull-request 135 | tee "$RUN/app-publication.json"
stage=readback
echo '[8/8] Independently reading App check, main and PR...'
"$GH" api "repos/rodriveracom/zero-employee/commits/$SHA/check-runs" > "$RUN/check-runs.json"
jq -e --arg sha "$SHA" '[.check_runs[] | select(.name=="ci/zeo/runtime" and .app.id==4796237 and .head_sha==$sha and .status=="completed" and .conclusion=="success")] | length>0' "$RUN/check-runs.json"
check_main final
"$GH" pr view 135 --repo rodriveracom/zero-employee --json url,state,isDraft,headRefOid > "$RUN/pr-final.json"
jq -e --arg sha "$SHA" '.state=="OPEN" and .isDraft==false and .headRefOid==$sha' "$RUN/pr-final.json"
echo "COMPLETE: $REF $SHA https://github.com/rodriveracom/zero-employee/pull/135"
echo "Retain $RUN. No merge or controller activation. Revoke $POLICY when the standing controller is live, before its recorded expiry."
