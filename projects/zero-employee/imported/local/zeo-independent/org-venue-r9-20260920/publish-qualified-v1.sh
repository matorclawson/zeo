#!/bin/bash
set -Eeuo pipefail
umask 077
unset GH_TOKEN GITHUB_TOKEN GH_HOST GH_DEBUG GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN
export GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson GH_PROMPT_DISABLED=1
P=/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920
WORK=/Users/rodbot/code/zeroemployeeorg/zero-employee-org-pool-r9-20260920
ROOT=/Users/rodbot/.local/share/zeo/go-only-migration-20260911
ZEO=/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/qualified-ci-integration/zeo-darwin-arm64
SHA=da801d1116b5d978dd66c15383ceda0bf6362443
BASE=aa59e0440963e09e66784baf53d285c1fe13b36d
cd "$WORK"
test "$(git rev-parse HEAD)" = "$SHA"
test -z "$(git status --porcelain)"
printf '98e41bb475dfacd36e6d9c8bd9f2ce67be31c760129e8cdabcd2842629486ee8  %s\n' "$ZEO" | shasum -a 256 -c -
gh api repos/rodriveracom/zero-employee/git/ref/heads/main > "$P/main-at-publication.json"
jq -e --arg sha "$BASE" '.object.sha==$sha' "$P/main-at-publication.json"
mkdir "$P/source-publication-claim"
git init --bare "$P/publisher.git"
git -C "$P/publisher.git" remote add origin https://github.com/rodriveracom/zero-employee.git
git -C "$P/publisher.git" fetch --no-tags "$WORK" "$SHA:refs/heads/verified-source"
"$ZEO" publish --runtime-root "$ROOT" --required-plan ci-org-pool-r9-da801d11-v2 --required-plan-digest 2019d99d4b0726c19054ac396fafe33dc2dfb7302d18e6b4d11422298866e250 --id bd57ddf6991dce0da92e11fbdf660f93da04b092e7c2323ee9878ea27f4e8648 --sha "$SHA" --ref refs/heads/principal/org-pool-r9-20260920 --repository-path "$WORK" --publisher-checkout-path "$P/publisher.git" --remote origin --allowed-repository rodriveracom/zero-employee --allowed-push-url https://github.com/rodriveracom/zero-employee.git --home /Users/rodbot --gh-config-dir "$GH_CONFIG_DIR" --ssh-auth-sock '' --credential-helper '!/opt/homebrew/bin/gh auth git-credential' > "$P/source-publication.json"
gh api repos/rodriveracom/zero-employee/git/ref/heads/principal/org-pool-r9-20260920 > "$P/published-ref.json"
jq -e --arg sha "$SHA" '.object.sha==$sha' "$P/published-ref.json"
printf '%s\n' 'CI-R9-PUBLISH-03 COMPLETE'
