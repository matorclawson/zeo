#!/bin/bash
set -Eeuo pipefail
umask 077
stage=preflight
trap 'rc=$?; echo "STOPPED: $stage exit=$rc. Retain records; reconcile before retry." >&2' ERR
unset GH_TOKEN GITHUB_TOKEN GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN
export GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson GH_PROMPT_DISABLED=1
PACKET=/Users/rodbot/.local/share/zeo-independent/ci-woodpecker-gate-v1-20260919
WORK=/Users/rodbot/code/zeroemployeeorg/zero-employee-woodpecker-gate-v1
ROOT=/Users/rodbot/.local/share/zeo/go-only-migration-20260911
ZEO=/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/qualified-ci-integration/zeo-darwin-arm64
GH=/opt/homebrew/bin/gh
SHA=5929a466139177408d1718cd0175ff8320290699
BASE=df65a6c714497e45f1b7b7ed8f25824173de0caa
REF=refs/heads/principal/woodpecker-gate-v1
REQUEST=6fa4e88617e473b457bdd1031b5050ea7dc6e37ab3f4c270f35009de99dc5eca
RUN=$(mktemp -d "$PACKET/operator-r8.XXXXXX")
exec > >(tee "$RUN/transcript.log") 2>&1
echo "[1/6] Checking identity, source, binary and base. Records: $RUN"
test "$("$GH" api user --jq .login)" = matorclawson
test "$(git -C "$WORK" rev-parse HEAD)" = "$SHA"
test -z "$(git -C "$WORK" status --porcelain)"
printf '98e41bb475dfacd36e6d9c8bd9f2ce67be31c760129e8cdabcd2842629486ee8  %s\n' "$ZEO" | shasum -a 256 -c -
test "$("$GH" api repos/rodriveracom/zero-employee/git/ref/heads/main --jq .object.sha)" = "$BASE"
stage=receipt
echo '[2/6] Verifying existing signed receipt and log. No gate rerun.'
"$ZEO" ci local receipt --runtime-root "$ROOT" --id "$REQUEST" > "$RUN/receipt.json"
jq -e --arg sha "$SHA" --arg base "$BASE" '.state=="PASSED" and .exit_code==0 and .request.head_sha==$sha and .request.base_sha==$base' "$RUN/receipt.json"
stage=source-publication
echo '[3/6] Publishing exact source through the existing trusted publisher.'
REMOTE=$(git -C "$WORK" ls-remote origin "$REF" | awk '{print $1}')
if test -n "$REMOTE"; then
  test "$REMOTE" = "$SHA"
  echo 'Exact remote ref already exists; no source push repeated.'
else
  BARE="$RUN/publisher.git"
  git init --bare "$BARE"
  git -C "$BARE" fetch --no-tags "$WORK" "$SHA:refs/heads/verified-source"
  git -C "$BARE" remote add origin https://github.com/rodriveracom/zero-employee.git
  /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/publisher-binary-b9dc578-v1/zeo publish \
    --runtime-root "$ROOT" --required-plan ci-woodpecker-gate-v1-53ddff2e \
    --required-plan-digest 4ce8dd91084f273e42e4321072ab0513ed3251e2a0a921ce09ca237c83a54b50 \
    --id "$REQUEST" --sha "$SHA" --ref "$REF" --repository-path "$WORK" \
    --publisher-checkout-path "$BARE" --remote origin --allowed-repository rodriveracom/zero-employee \
    --allowed-push-url https://github.com/rodriveracom/zero-employee.git --home /Users/rodbot \
    --gh-config-dir "$GH_CONFIG_DIR" --ssh-auth-sock '' --credential-helper '!/opt/homebrew/bin/gh auth git-credential' | tee "$RUN/source-publication.json"
fi
test "$(git -C "$WORK" ls-remote origin "$REF" | awk '{print $1}')" = "$SHA"
stage=pull-request
echo '[4/6] Finding or creating the non-draft gate PR. No merge.'
"$GH" pr list --repo rodriveracom/zero-employee --head principal/woodpecker-gate-v1 --state all --json number,state,isDraft,headRefOid,url > "$RUN/prs.json"
if test "$(jq length "$RUN/prs.json")" = 0; then
  "$GH" pr create --repo rodriveracom/zero-employee --base main --head principal/woodpecker-gate-v1 \
    --title 'Retire automatic Actions and retain the App owned Woodpecker gate' --body-file "$PACKET/draft-pr.md"
  "$GH" pr list --repo rodriveracom/zero-employee --head principal/woodpecker-gate-v1 --state all --json number,state,isDraft,headRefOid,url > "$RUN/prs.json"
fi
jq -e --arg sha "$SHA" 'length==1 and .[0].state=="OPEN" and .[0].isDraft==false and .[0].headRefOid==$sha' "$RUN/prs.json"
PR=$(jq -r '.[0].number' "$RUN/prs.json")
stage=app-check-publication
echo "[5/6] Publishing verified receipt for PR $PR through App4796237."
"$ZEO" ci local publish --runtime-root "$ROOT" --plan ci-woodpecker-gate-bootstrap-20260919-v1 \
  --id "$REQUEST" --pull-request "$PR" | tee "$RUN/app-publication.json"
stage=readback
echo '[6/6] Independently reading the exact-head App check.'
"$GH" api "repos/rodriveracom/zero-employee/commits/$SHA/check-runs" > "$RUN/check-runs.json"
jq -e --arg sha "$SHA" '[.check_runs[] | select(.name=="ci/zeo/runtime" and .app.id==4796237)] | length==1 and .[0].head_sha==$sha and .[0].status=="completed" and .[0].conclusion=="success"' "$RUN/check-runs.json"
echo "COMPLETE: $REF $SHA"
jq -r '.[0].url' "$RUN/prs.json"
echo "Retain records: $RUN. No merge, ruleset change or controller activation performed."
