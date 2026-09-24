#!/bin/bash
set -Eeuo pipefail
umask 077
unset GH_TOKEN GITHUB_TOKEN GH_HOST GH_DEBUG GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN
export GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson GH_PROMPT_DISABLED=1
P=/Users/rodbot/.local/share/zeo-independent/pr132-reconcile-20260920/publication
WORK=/Users/rodbot/code/zeroemployeeorg/zero-employee-pr132-reconcile-20260920
ROOT=/Users/rodbot/.local/share/zeo/go-only-migration-20260911
ZEO=/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/qualified-ci-integration/zeo-darwin-arm64
SHA=d5b9285caadd490269af2c8bd6b7fbbbfee8d72b
BASE=aa59e0440963e09e66784baf53d285c1fe13b36d
OLD=f7d3a476dd5cd22cb7e46acdafed75464b1f0b4b
printf '98e41bb475dfacd36e6d9c8bd9f2ce67be31c760129e8cdabcd2842629486ee8  %s\n' "$ZEO" | shasum -a 256 -c -
test "$(git -C "$WORK" rev-parse HEAD)" = "$SHA"
test -z "$(git -C "$WORK" status --porcelain)"
git -C "$WORK" merge-base --is-ancestor "$OLD" "$SHA"
git -C "$WORK" merge-base --is-ancestor "$BASE" "$SHA"
gh api repos/rodriveracom/zero-employee/git/ref/heads/main > "$P/main-at-push.json"
jq -e --arg sha "$BASE" '.object.sha==$sha' "$P/main-at-push.json"
gh pr view 132 --repo rodriveracom/zero-employee --json state,headRefOid > "$P/pr-at-push.json"
jq -e --arg sha "$OLD" '.state=="OPEN" and .headRefOid==$sha' "$P/pr-at-push.json"
mkdir "$P/source-publication-claim"
git init --bare "$P/publisher.git"
git -C "$P/publisher.git" remote add origin https://github.com/rodriveracom/zero-employee.git
git -C "$P/publisher.git" fetch --no-tags "$WORK" "$SHA:refs/heads/verified-source"
"$ZEO" publish --runtime-root "$ROOT" --required-plan ci-pr132-reconcile-d5b9285c-v1 --required-plan-digest 786d2d85d357f71474460e4afcdb214c7458d7090cadd8ff2d26a03f993e547e --id e4321a7f4415f12b7171bf6f80fbace1b3883b5b7cdf775784162c6d45179ff0 --sha "$SHA" --ref refs/heads/principal/ducktyper-ci-bounds-20260919 --repository-path "$WORK" --publisher-checkout-path "$P/publisher.git" --remote origin --allowed-repository rodriveracom/zero-employee --allowed-push-url https://github.com/rodriveracom/zero-employee.git --home /Users/rodbot --gh-config-dir "$GH_CONFIG_DIR" --ssh-auth-sock '' --credential-helper '!/opt/homebrew/bin/gh auth git-credential' | tee "$P/source-publication.json"
gh pr view 132 --repo rodriveracom/zero-employee --json headRefOid,state,isDraft,mergeStateStatus,reviewDecision,url > "$P/pr-after.json"
jq -e --arg sha "$SHA" '.state=="OPEN" and .headRefOid==$sha' "$P/pr-after.json"
