#!/bin/bash
set -Eeuo pipefail
umask 077
stage=preflight
trap 'rc=$?; echo "STOPPED at $stage exit=$rc. Retain records. Do not rerun before reconciliation." >&2' ERR
unset GH_TOKEN GITHUB_TOKEN GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN
export GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson GH_PROMPT_DISABLED=1
PACKET=/Users/rodbot/.local/share/zeo-independent/pr133-integration-20260919
WORK=/Users/rodbot/.local/share/zeo-independent/architect-20260916/publication-eab2b32-20260919/review-source
ROOT=/Users/rodbot/.local/share/zeo/go-only-migration-20260911
ZEO=/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/qualified-ci-integration/zeo-darwin-arm64
GH=/opt/homebrew/bin/gh
COLIMA=/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima
SHA=cd8227aa0b3576996f0ec9d25d34d71806e76848
OLD=c2cfbfd129a3d59ff8ac8b015b14d1f19ea507fd
BASE=b696be62a61561ee78a5d6e13ffbc6478fc7a31d
REF=refs/heads/principal/architect-operator-reliability-20260919
PLAN=ci-pr133-integrated-cd8227aa-v1
POLICY=ci-pr133-bootstrap-20260919-v1
RUN=$(mktemp -d "$PACKET/attempt.XXXXXX")
exec > >(tee "$RUN/transcript.log") 2>&1
check_main() {
  "$GH" api repos/rodriveracom/zero-employee/git/ref/heads/main > "$RUN/main-$1.json"
  jq -e --arg base "$BASE" '.object.sha==$base' "$RUN/main-$1.json" >/dev/null
}
echo "[1/8] Checking identity, exact source, main and PR. Records: $RUN"
test "$("$GH" api user --jq .login)" = matorclawson
printf '98e41bb475dfacd36e6d9c8bd9f2ce67be31c760129e8cdabcd2842629486ee8  %s\n' "$ZEO" | shasum -a 256 -c -
test "$(git -C "$WORK" rev-parse HEAD)" = "$SHA"
test -z "$(git -C "$WORK" status --porcelain)"
git -C "$WORK" merge-base --is-ancestor "$OLD" "$SHA"
git -C "$WORK" merge-base --is-ancestor "$BASE" "$SHA"
check_main before
"$GH" pr view 133 --repo rodriveracom/zero-employee --json state,isDraft,headRefOid,headRefName,author > "$RUN/pr-before.json"
jq -e --arg old "$OLD" '.state=="OPEN" and .headRefOid==$old and .headRefName=="principal/architect-operator-reliability-20260919" and .author.login=="matorclawson"' "$RUN/pr-before.json"
stage=capacity
echo '[2/8] Checking staging and active containers. No cleanup...'
/usr/bin/perl -e 'alarm 30; exec @ARGV' "$COLIMA" ssh --profile zeoci -- sh -c 'set -eu; df -Pk "$HOME/zeo-ci-jobs" /var/lib/docker; test "$(df -Pk "$HOME/zeo-ci-jobs" | awk "NR==2 {print \$4}")" -ge 1310720; test "$(df -Pk /var/lib/docker | awk "NR==2 {print \$4}")" -ge 8388608; docker ps --format "{{.ID}} {{.Names}} {{.Status}}"; test -z "$(docker ps -q)"' | tee "$RUN/capacity.txt"
# Exclusive per-candidate dispatch claim persists on failure; reconciliation precedes any retry.
mkdir "$PACKET/dispatch-claim"
printf '%s\n' "$RUN" > "$PACKET/dispatch-claim/records"
stage=install-prepare
echo '[3/8] Installing exact plan and preparing retained request...'
"$ZEO" ci local install --runtime-root "$ROOT" --file "$PACKET/gate-plan.json" > "$RUN/plan-install.json"
DIGEST=$(jq -er .plan_digest "$RUN/plan-install.json")
"$ZEO" ci local prepare --runtime-root "$ROOT" --plan "$PLAN" --head "$SHA" --base "$BASE" --generation integration1 > "$RUN/request.json"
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
check_main after-gate
stage=bootstrap-policy
echo '[5/8] Installing authorized 14-day workspace-bound bootstrap policy...'
python3 - "$PACKET/policy-template.json" "$RUN/policy.json" <<'PY'
import json,sys,datetime
p=json.load(open(sys.argv[1])); now=datetime.datetime.now(datetime.timezone.utc).replace(microsecond=0)
p['issued_at']=now.isoformat().replace('+00:00','Z'); p['expires_at']=(now+datetime.timedelta(days=14)).isoformat().replace('+00:00','Z')
with open(sys.argv[2],'w') as f: json.dump(p,f,indent=2); f.write('\n')
PY
"$ZEO" delivery policy install --runtime-root "$ROOT" --file "$RUN/policy.json" | tee "$RUN/policy-install.json"
stage=publication
echo '[6/8] Publishing exact qualified descendant through the trusted publisher...'
check_main before-push
"$GH" api repos/rodriveracom/zero-employee/git/ref/heads/principal/architect-operator-reliability-20260919 > "$RUN/ref-before.json"
jq -e --arg old "$OLD" '.object.sha==$old' "$RUN/ref-before.json"
git init --bare "$RUN/publisher.git"
git -C "$RUN/publisher.git" remote add origin https://github.com/rodriveracom/zero-employee.git
git -C "$RUN/publisher.git" fetch "$WORK" "$SHA:refs/heads/verified-source"
"$ZEO" publish --runtime-root "$ROOT" --required-plan "$PLAN" --required-plan-digest "$DIGEST" --id "$REQUEST" --sha "$SHA" --ref "$REF" --repository-path "$WORK" --publisher-checkout-path "$RUN/publisher.git" --remote origin --allowed-repository rodriveracom/zero-employee --allowed-push-url https://github.com/rodriveracom/zero-employee.git --home /Users/rodbot --gh-config-dir "$GH_CONFIG_DIR" --ssh-auth-sock '' --credential-helper '!/opt/homebrew/bin/gh auth git-credential' | tee "$RUN/source-publication.json"
"$GH" api repos/rodriveracom/zero-employee/git/ref/heads/principal/architect-operator-reliability-20260919 > "$RUN/ref-after.json"
jq -e --arg sha "$SHA" '.object.sha==$sha' "$RUN/ref-after.json"
stage=ready-and-app-check
echo '[7/8] Marking qualified published PR ready then posting the App check. No merge.'
check_main before-app
"$GH" pr view 133 --repo rodriveracom/zero-employee --json state,isDraft,headRefOid > "$RUN/pr-published.json"
jq -e --arg sha "$SHA" '.state=="OPEN" and .headRefOid==$sha' "$RUN/pr-published.json"
if jq -e '.isDraft' "$RUN/pr-published.json" >/dev/null; then
  "$GH" pr ready 133 --repo rodriveracom/zero-employee
fi
"$ZEO" ci local publish --runtime-root "$ROOT" --plan "$POLICY" --id "$REQUEST" --pull-request 133 | tee "$RUN/app-publication.json"
stage=readback
echo '[8/8] Independently reading App check, main and PR...'
"$GH" api "repos/rodriveracom/zero-employee/commits/$SHA/check-runs" > "$RUN/check-runs.json"
jq -e --arg sha "$SHA" '[.check_runs[] | select(.name=="ci/zeo/runtime" and .app.id==4796237 and .head_sha==$sha and .status=="completed" and .conclusion=="success")] | length>0' "$RUN/check-runs.json"
check_main final
"$GH" pr view 133 --repo rodriveracom/zero-employee --json url,state,isDraft,headRefOid > "$RUN/pr-final.json"
jq -e --arg sha "$SHA" '.state=="OPEN" and .isDraft==false and .headRefOid==$sha' "$RUN/pr-final.json"
echo "COMPLETE: $REF $SHA https://github.com/rodriveracom/zero-employee/pull/133"
echo "Retain $RUN. No merge or controller activation. Revoke $POLICY when the standing controller is live, before its recorded expiry."
