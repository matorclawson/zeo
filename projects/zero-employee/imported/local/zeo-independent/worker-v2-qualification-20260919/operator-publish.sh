#!/bin/bash
# R8 worker head, slice 1 only. Existing receipt required; never runs the gate.
set -Eeuo pipefail
umask 077
stage=preflight
trap 'rc=$?; echo "STOPPED at $stage exit=$rc; retain $RUN and reconcile before any retry." >&2' ERR
P=/Users/rodbot/.local/share/zeo-independent/worker-v2-qualification-20260919
W=/Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-review-20260919
R=/Users/rodbot/.local/share/zeo/go-only-migration-20260911
Z=/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/qualified-ci-integration/zeo-darwin-arm64
G=/opt/homebrew/bin/gh
SHA=8f0e4beb656bc38fdb62172b2d9bcb25137917d2
BASE=b696be62a61561ee78a5d6e13ffbc6478fc7a31d
BRANCH=principal/worker-v2-review-20260919
PLAN=ci-worker-v2-8f0e4beb-v1
DIGEST=cdc6537fe2eda1f07964ae40c41837f3ccfa9cbd75627cf6355c3e1b652dae84
ID=c3b66f1395449abcd62aed087e9dd1694be4519bdd9d30e45d6f3f83550bed36
POLICY=ci-worker-v2-bootstrap-20260919-v1
unset GH_TOKEN GITHUB_TOKEN GH_HOST GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN
export GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson GH_PROMPT_DISABLED=1
RUN=$(mktemp -d "$P/publication.XXXXXX")
exec > >(tee "$RUN/transcript.log") 2>&1
echo "Records: $RUN"
shasum -a 256 -c "$P/publication.sha256"
printf '98e41bb475dfacd36e6d9c8bd9f2ce67be31c760129e8cdabcd2842629486ee8  %s\n' "$Z" | shasum -a 256 -c -
test "$(git -C "$W" rev-parse HEAD)" = "$SHA"
test -z "$(git -C "$W" status --porcelain)"
git -C "$W" merge-base --is-ancestor "$BASE" "$SHA"
"$G" api user > "$RUN/identity.json"
jq -e '.login=="matorclawson" and .id==261499607' "$RUN/identity.json" >/dev/null
check_main() {
  "$G" api repos/rodriveracom/zero-employee/git/ref/heads/main > "$RUN/main-$1.json"
  jq -e --arg base "$BASE" '.object.sha==$base' "$RUN/main-$1.json" >/dev/null
}
check_main before
"$G" api "repos/rodriveracom/zero-employee/git/matching-refs/heads/$BRANCH" > "$RUN/refs-before.json"
jq -e 'length==0' "$RUN/refs-before.json" >/dev/null
"$G" pr list --repo rodriveracom/zero-employee --state all --head "$BRANCH" --json number,headRefOid,state > "$RUN/prs-before.json"
jq -e 'length==0' "$RUN/prs-before.json" >/dev/null
"$Z" ci local receipt --runtime-root "$R" --id "$ID" > "$RUN/receipt.json"
jq -e --arg sha "$SHA" --arg base "$BASE" --arg digest "$DIGEST" --arg id "$ID" '.state=="PASSED" and .exit_code==0 and .request.id==$id and .request.head_sha==$sha and .request.base_sha==$base and .request.plan_digest==$digest' "$RUN/receipt.json" >/dev/null
mkdir "$P/publication-dispatch-claim"
printf '%s\n' "$RUN" > "$P/publication-dispatch-claim/records"
stage=bootstrap-policy
python3 - "$P/policy-template.json" "$RUN/policy.json" <<'POLICY_DATES'
import datetime,json,pathlib,sys
p=json.loads(pathlib.Path(sys.argv[1]).read_text())
now=datetime.datetime.now(datetime.timezone.utc).replace(microsecond=0)
p['issued_at']=now.isoformat().replace('+00:00','Z')
p['expires_at']=(now+datetime.timedelta(days=14)).isoformat().replace('+00:00','Z')
pathlib.Path(sys.argv[2]).write_text(json.dumps(p,indent=2)+'\n')
POLICY_DATES
"$Z" delivery policy install --runtime-root "$R" --file "$RUN/policy.json" > "$RUN/policy-install.json"
stage=source-publication
check_main before-push
git init --bare "$RUN/publisher.git"
git -C "$RUN/publisher.git" remote add origin https://github.com/rodriveracom/zero-employee.git
git -C "$RUN/publisher.git" fetch --no-tags "$W" "$SHA:refs/heads/verified-source"
"$Z" publish --runtime-root "$R" --required-plan "$PLAN" --required-plan-digest "$DIGEST" --id "$ID" --sha "$SHA" --ref "refs/heads/$BRANCH" --repository-path "$W" --publisher-checkout-path "$RUN/publisher.git" --remote origin --allowed-repository rodriveracom/zero-employee --allowed-push-url https://github.com/rodriveracom/zero-employee.git --home /Users/rodbot --gh-config-dir "$GH_CONFIG_DIR" --ssh-auth-sock '' --credential-helper '!/opt/homebrew/bin/gh auth git-credential' | tee "$RUN/source-publication.json"
"$G" api "repos/rodriveracom/zero-employee/git/ref/heads/$BRANCH" > "$RUN/ref-after.json"
jq -e --arg sha "$SHA" '.object.sha==$sha' "$RUN/ref-after.json" >/dev/null
stage=create-pr
check_main before-pr
# One creation only. Lost response requires read-only lookup, never script replay.
"$G" pr create --repo rodriveracom/zero-employee --head "$BRANCH" --base main --title 'Add bounded worker v2 admission and guard transition ownership' --body-file "$P/pr-body.md" > "$RUN/pr-created.txt"
"$G" pr view "$BRANCH" --repo rodriveracom/zero-employee --json number,url,headRefOid,isDraft,state,author > "$RUN/pr.json"
jq -e --arg sha "$SHA" '.headRefOid==$sha and .state=="OPEN" and .isDraft==false and .author.login=="matorclawson"' "$RUN/pr.json" >/dev/null
NUMBER=$(jq -er .number "$RUN/pr.json")
stage=app-check
check_main before-app
"$Z" ci local publish --runtime-root "$R" --plan "$POLICY" --id "$ID" --pull-request "$NUMBER" | tee "$RUN/app-publication.json"
stage=readback
"$G" api "repos/rodriveracom/zero-employee/commits/$SHA/check-runs" > "$RUN/check-runs.json"
jq -e --arg sha "$SHA" '[.check_runs[] | select(.name=="ci/zeo/runtime" and .app.id==4796237 and .head_sha==$sha and .status=="completed" and .conclusion=="success")] | length>0' "$RUN/check-runs.json" >/dev/null
check_main final
"$G" pr view "$NUMBER" --repo rodriveracom/zero-employee --json url,state,isDraft,headRefOid,reviewDecision > "$RUN/pr-final.json"
jq -e --arg sha "$SHA" '.state=="OPEN" and .isDraft==false and .headRefOid==$sha' "$RUN/pr-final.json" >/dev/null
cat "$RUN/pr-final.json"
echo "COMPLETE: worker-v2 slice 1 published and App-attested; independent review and merge pending. No live transition or controller activation. Records: $RUN"
