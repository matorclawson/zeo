#!/bin/bash
set -Eeuo pipefail
umask 077
stage=preflight
trap 'rc=$?; echo "STOPPED at $stage exit=$rc. Retain records; reconcile before retry." >&2' ERR
unset GH_TOKEN GITHUB_TOKEN GH_HOST GH_DEBUG GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN
export GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson GH_PROMPT_DISABLED=1
PACKET=/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/combined-r13a-3ce22ae7-v1/bootstrap
WORK=/Users/rodbot/code/zeroemployeeorg/zero-employee-org-pool-r9-20260920
ROOT=/Users/rodbot/.local/share/zeo/go-only-migration-20260911
ZEO=/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/qualified-ci-integration/zeo-darwin-arm64
GH=/opt/homebrew/bin/gh
SHA=3ce22ae73ad5207f599b7a7284351188c9877416
BASE=aa59e0440963e09e66784baf53d285c1fe13b36d
REQUEST=56eba24c3fe939a8236be7ec158d1f1da29ddfa571bb25596a79b0d504684e2e
PLAN=ci-fresh-venue-3ce22ae7-v1
DIGEST=6f531267a399a399a18645ba0461a71ffd8f9e13721d119d6ce87fa088278bf0
POLICY=ci-fresh-venue-bootstrap-20260920-v1
BRANCH=principal/org-pool-r9-20260920
REF=refs/heads/$BRANCH
shasum -a 256 -c "$PACKET/prepared.sha256"
printf '98e41bb475dfacd36e6d9c8bd9f2ce67be31c760129e8cdabcd2842629486ee8  %s\n' "$ZEO" | shasum -a 256 -c -
test ! -e "$PACKET/publication-claim"
RUN=$(mktemp -d "$PACKET/attempt.XXXXXX")
exec > >(tee "$RUN/transcript.log") 2>&1
check_main() {
 "$GH" api repos/rodriveracom/zero-employee/git/ref/heads/main > "$RUN/main-$1.json"
 jq -e --arg base "$BASE" '.object.sha==$base' "$RUN/main-$1.json" >/dev/null
}
check_pr() {
 "$GH" pr view 137 --repo rodriveracom/zero-employee --json number,url,state,isDraft,headRefOid,baseRefOid,author > "$RUN/pr-$1.json"
 jq -e --arg sha "$SHA" --arg base "$BASE" '.state=="OPEN" and .isDraft==false and .headRefOid==$sha and .baseRefOid==$base and .author.login=="matorclawson"' "$RUN/pr-$1.json" >/dev/null
 "$GH" api "repos/rodriveracom/zero-employee/git/ref/heads/$BRANCH" > "$RUN/ref-$1.json"
 jq -e --arg sha "$SHA" '.object.sha==$sha' "$RUN/ref-$1.json" >/dev/null
}
PR=137
URL=https://github.com/rodriveracom/zero-employee/pull/137
echo "[1/4] Verify identity, already-published exact source, receipt, main and unused authority. Records: $RUN"
"$GH" api user > "$RUN/identity.json"
jq -e '.login=="matorclawson" and .id==261499607' "$RUN/identity.json" >/dev/null
test "$(git -C "$WORK" rev-parse HEAD)" = "$SHA"
test -z "$(git -C "$WORK" status --porcelain)"
git -C "$WORK" merge-base --is-ancestor "$BASE" "$SHA"
check_main before
check_pr before
test ! -e "$ROOT/delivery-authority/policies/$POLICY.json"
test ! -e "$ROOT/delivery-authority/revocations/$POLICY.json"
"$ZEO" ci local receipt --runtime-root "$ROOT" --id "$REQUEST" > "$RUN/receipt.json"
jq -e --arg sha "$SHA" --arg base "$BASE" --arg req "$REQUEST" --arg digest "$DIGEST" --arg plan "$PLAN" '.state=="PASSED" and .exit_code==0 and .request.id==$req and .request.head_sha==$sha and .request.base_sha==$base and .request.plan_id==$plan and .plan_digest==$digest and .request.plan_digest==$digest' "$RUN/receipt.json" >/dev/null
python3 - "$ROOT" "$RUN/receipt.json" "$PACKET/bootstrap-policy.json" "$WORK" <<'VERIFY'
import pathlib,json,hashlib,datetime,sys
r=json.loads(pathlib.Path(sys.argv[2]).read_text());d=pathlib.Path(sys.argv[1])/'local-ci/requests'/r['request']['id']
b=(d/'output.log').read_bytes();assert len(b)==r['log_bytes'] and hashlib.sha256(b).hexdigest()==r['log_digest']
assert hashlib.sha256((d/'source.bundle').read_bytes()).hexdigest()==r['request']['source_digest']
p=json.loads(pathlib.Path(sys.argv[3]).read_text());now=datetime.datetime.now(datetime.timezone.utc)
start=datetime.datetime.fromisoformat(p['issued_at'].replace('Z','+00:00'));end=datetime.datetime.fromisoformat(p['expires_at'].replace('Z','+00:00'))
assert start<=now<end and end-start<=datetime.timedelta(days=14)
assert p['expires_at']=='2026-10-03T00:00:00Z' and p['repository_path']==sys.argv[4]
assert p['id']=='ci-fresh-venue-bootstrap-20260920-v1' and p['check_publisher_id']==4796237
VERIFY
mkdir "$PACKET/publication-claim"
printf '%s\n' "$RUN" > "$PACKET/publication-claim/records"
stage=bootstrap-install
echo '[2/4] Install the fifth authorized workspace-bound bootstrap policy.'
"$ZEO" delivery policy install --runtime-root "$ROOT" --file "$PACKET/bootstrap-policy.json" | tee "$RUN/policy-install.json"
stage=app-attestation
check_main before-app
check_pr before-app
echo '[3/4] Post the receipt-bound App check on the already-published head.'
"$ZEO" ci local publish --runtime-root "$ROOT" --plan "$POLICY" --id "$REQUEST" --pull-request "$PR" | tee "$RUN/app-publication.json"
stage=readback
echo '[4/4] Independent App check and PR readback.'
"$GH" api "repos/rodriveracom/zero-employee/commits/$SHA/check-runs" > "$RUN/check-runs.json"
jq -e --arg sha "$SHA" '[.check_runs[]|select(.name=="ci/zeo/runtime" and .app.id==4796237 and .head_sha==$sha and .status=="completed" and .conclusion=="success")]|length>0' "$RUN/check-runs.json"
check_main final
"$GH" pr view "$PR" --repo rodriveracom/zero-employee --json url,state,isDraft,headRefOid,reviewDecision > "$RUN/pr-final.json"
jq -e --arg sha "$SHA" '.state=="OPEN" and .isDraft==false and .headRefOid==$sha' "$RUN/pr-final.json"
echo "COMPLETE: $URL head $SHA. Retain $RUN. Independent approval and merge remain."
echo "No source push, merge or controller/worker activation. Revoke $POLICY when standing controller is live, before 2026-10-03T00:00:00Z."
