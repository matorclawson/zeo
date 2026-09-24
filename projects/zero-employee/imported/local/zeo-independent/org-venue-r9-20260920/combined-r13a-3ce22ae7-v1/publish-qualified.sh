#!/bin/bash
set -Eeuo pipefail
umask 077
unset GH_TOKEN GITHUB_TOKEN GH_HOST GH_DEBUG GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN
export GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson GH_PROMPT_DISABLED=1
P=/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/combined-r13a-3ce22ae7-v1
WORK=/Users/rodbot/code/zeroemployeeorg/zero-employee-org-pool-r9-20260920
ROOT=/Users/rodbot/.local/share/zeo/go-only-migration-20260911
ZEO=/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/qualified-ci-integration/zeo-darwin-arm64
SHA=3ce22ae73ad5207f599b7a7284351188c9877416
BASE=aa59e0440963e09e66784baf53d285c1fe13b36d
cd "$WORK"
test "$(git rev-parse HEAD)" = "$SHA"
test -z "$(git status --porcelain)"
printf '98e41bb475dfacd36e6d9c8bd9f2ce67be31c760129e8cdabcd2842629486ee8  %s\n' "$ZEO" | shasum -a 256 -c -
gh api repos/rodriveracom/zero-employee/git/ref/heads/main > "$P/main-at-publication.json"
jq -e --arg sha "$BASE" '.object.sha==$sha' "$P/main-at-publication.json"
gh api repos/rodriveracom/zero-employee/git/ref/heads/principal/org-pool-r9-20260920 > "$P/ref-before-publication.json"
jq -e ' .object.sha=="da801d1116b5d978dd66c15383ceda0bf6362443" ' "$P/ref-before-publication.json"
git merge-base --is-ancestor da801d1116b5d978dd66c15383ceda0bf6362443 "$SHA"
mkdir "$P/source-publication-claim"
git init --bare "$P/publisher.git"
git -C "$P/publisher.git" remote add origin https://github.com/rodriveracom/zero-employee.git
git -C "$P/publisher.git" fetch --no-tags "$WORK" "$SHA:refs/heads/verified-source"
"$ZEO" publish --runtime-root "$ROOT" --required-plan ci-fresh-venue-3ce22ae7-v1 --required-plan-digest 6f531267a399a399a18645ba0461a71ffd8f9e13721d119d6ce87fa088278bf0 --id 56eba24c3fe939a8236be7ec158d1f1da29ddfa571bb25596a79b0d504684e2e --sha "$SHA" --ref refs/heads/principal/org-pool-r9-20260920 --repository-path "$WORK" --publisher-checkout-path "$P/publisher.git" --remote origin --allowed-repository rodriveracom/zero-employee --allowed-push-url https://github.com/rodriveracom/zero-employee.git --home /Users/rodbot --gh-config-dir "$GH_CONFIG_DIR" --ssh-auth-sock '' --credential-helper '!/opt/homebrew/bin/gh auth git-credential' > "$P/source-publication.json"
gh api repos/rodriveracom/zero-employee/git/ref/heads/principal/org-pool-r9-20260920 > "$P/published-ref.json"
jq -e --arg sha "$SHA" '.object.sha==$sha' "$P/published-ref.json"
printf '%s\n' 'CI-R9-PUBLISH-03 COMPLETE'
