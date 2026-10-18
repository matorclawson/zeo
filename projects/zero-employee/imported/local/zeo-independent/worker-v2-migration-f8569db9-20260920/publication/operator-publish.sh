#!/bin/bash
set -Eeuo pipefail
umask 077
stage=preflight
trap 'rc=$?; echo "STOPPED at $stage exit=$rc. Retain records; reconcile before retry." >&2' ERR
unset GH_TOKEN GITHUB_TOKEN GH_HOST GH_DEBUG GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN
export GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson GH_PROMPT_DISABLED=1
PACKET=/Users/rodbot/.local/share/zeo-independent/worker-v2-migration-f8569db9-20260920/publication
WORK=/Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920
ROOT=/Users/rodbot/.local/share/zeo/go-only-migration-20260911
ZEO=/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/qualified-ci-integration/zeo-darwin-arm64
GH=/opt/homebrew/bin/gh
SHA=f8569db91b5a4549426119846e43c754b4f79751
BASE=71f15edf5d4bff7bf37e71aac8bba7a7efa303d2
REQUEST=51fdf2ceb2fd04c91bc7bba1a39145fcddf870f10241bca2760bd50e8c5412db
PLAN=ci-worker-v2-migration-f8569db9-v1
DIGEST=20f284dd88324a6fea8288a03b67f7a15b1cc89d1835ec034b2097ca721e5a74
POLICY=ci-worker-v2-migration-bootstrap-20260920-v1
BRANCH=principal/worker-v2-migration-20260920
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
check_absent_ref() {
 "$GH" api "repos/rodriveracom/zero-employee/git/matching-refs/heads/$BRANCH" > "$RUN/refs-$1.json"
 jq -e --arg ref "$REF" '[.[]|select(.ref==$ref)]|length==0' "$RUN/refs-$1.json" >/dev/null
}
echo "[1/5] Verify identity, exact source, receipt, main and unused publication scope. Records: $RUN"
"$GH" api user > "$RUN/identity.json"
jq -e '.login=="matorclawson" and .id==261499607' "$RUN/identity.json" >/dev/null
test "$(git -C "$WORK" rev-parse HEAD)" = "$SHA"
test -z "$(git -C "$WORK" status --porcelain)"
git -C "$WORK" merge-base --is-ancestor "$BASE" "$SHA"
check_main before
check_absent_ref before
"$GH" pr list --repo rodriveracom/zero-employee --state all --head "$BRANCH" --json number > "$RUN/prs-before.json"
jq -e 'length==0' "$RUN/prs-before.json" >/dev/null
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
assert p['id']=='ci-worker-v2-migration-bootstrap-20260920-v1' and p['check_publisher_id']==4796237
VERIFY
mkdir "$PACKET/publication-claim"
printf '%s\n' "$RUN" > "$PACKET/publication-claim/records"
stage=bootstrap-install
echo '[2/5] Install the fourth authorized workspace-bound bootstrap policy.'
"$ZEO" delivery policy install --runtime-root "$ROOT" --file "$PACKET/bootstrap-policy.json" | tee "$RUN/policy-install.json"
stage=source-publication
echo '[3/5] Publish the exact qualified source through the trusted publisher.'
check_main before-push
check_absent_ref before-push
git init --bare "$RUN/publisher.git"
git -C "$RUN/publisher.git" remote add origin https://github.com/rodriveracom/zero-employee.git
git -C "$RUN/publisher.git" fetch "$WORK" "$SHA:refs/heads/verified-source"
"$ZEO" publish --runtime-root "$ROOT" --required-plan "$PLAN" --required-plan-digest "$DIGEST" --id "$REQUEST" --sha "$SHA" --ref "$REF" --repository-path "$WORK" --publisher-checkout-path "$RUN/publisher.git" --remote origin --allowed-repository rodriveracom/zero-employee --allowed-push-url https://github.com/rodriveracom/zero-employee.git --home /Users/rodbot --gh-config-dir "$GH_CONFIG_DIR" --ssh-auth-sock '' --credential-helper '!/opt/homebrew/bin/gh auth git-credential' | tee "$RUN/source-publication.json"
"$GH" api "repos/rodriveracom/zero-employee/git/ref/heads/$BRANCH" > "$RUN/ref-after.json"
jq -e --arg sha "$SHA" '.object.sha==$sha' "$RUN/ref-after.json" >/dev/null
stage=pr-and-app
echo '[4/5] Create a non-draft PR, verify exact source, publish App check.'
check_main before-pr
"$GH" pr create --repo rodriveracom/zero-employee --base main --head "$BRANCH" --title 'Migrate pinned worker labels with paused registration and recovery' --body-file "$PACKET/pr-body.md" > "$RUN/pr-url.txt"
URL=$(cat "$RUN/pr-url.txt")
"$GH" pr view "$URL" --repo rodriveracom/zero-employee --json number,url,state,isDraft,headRefOid,baseRefOid,author > "$RUN/pr-created.json"
jq -e --arg sha "$SHA" --arg base "$BASE" '.state=="OPEN" and .isDraft==false and .headRefOid==$sha and .baseRefOid==$base and .author.login=="matorclawson"' "$RUN/pr-created.json" >/dev/null
PR=$(jq -er .number "$RUN/pr-created.json")
check_main before-app
"$ZEO" ci local publish --runtime-root "$ROOT" --plan "$POLICY" --id "$REQUEST" --pull-request "$PR" | tee "$RUN/app-publication.json"
stage=readback
echo '[5/5] Independent App check and PR readback.'
"$GH" api "repos/rodriveracom/zero-employee/commits/$SHA/check-runs" > "$RUN/check-runs.json"
jq -e --arg sha "$SHA" '[.check_runs[]|select(.name=="ci/zeo/runtime" and .app.id==4796237 and .head_sha==$sha and .status=="completed" and .conclusion=="success")]|length>0' "$RUN/check-runs.json"
check_main final
"$GH" pr view "$PR" --repo rodriveracom/zero-employee --json url,state,isDraft,headRefOid,reviewDecision > "$RUN/pr-final.json"
jq -e --arg sha "$SHA" '.state=="OPEN" and .isDraft==false and .headRefOid==$sha' "$RUN/pr-final.json"
echo "COMPLETE: $URL head $SHA. Retain $RUN. Independent approval and merge remain."
echo "No merge or controller/worker activation. Revoke $POLICY when standing controller is live, before 2026-10-03T00:00:00Z."
