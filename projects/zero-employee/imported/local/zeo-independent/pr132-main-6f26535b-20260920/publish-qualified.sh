#!/bin/bash
set -Eeuo pipefail
umask 077
unset GH_TOKEN GITHUB_TOKEN GH_HOST GH_DEBUG GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN
export GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson GH_PROMPT_DISABLED=1
P=/Users/rodbot/.local/share/zeo-independent/pr132-main-6f26535b-20260920
WORK=/Users/rodbot/code/zeroemployeeorg/zero-employee-pr132-reconcile-20260920
ROOT=/Users/rodbot/.local/share/zeo/go-only-migration-20260911
ZEO=/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/qualified-ci-integration/zeo-darwin-arm64
SHA=58d06c7aed009c90b3fdf3458827a10d5e42e2a1
BASE=6f26535b63460b25665f5b4ea17f1dcd72e05b35
cd "$WORK"
test "$(git rev-parse HEAD)" = "$SHA"
test -z "$(git status --porcelain)"
printf '98e41bb475dfacd36e6d9c8bd9f2ce67be31c760129e8cdabcd2842629486ee8  %s\n' "$ZEO" | shasum -a 256 -c -
gh api repos/rodriveracom/zero-employee/git/ref/heads/main > "$P/main-at-publication.json"
jq -e --arg sha "$BASE" '.object.sha==$sha' "$P/main-at-publication.json"
gh api repos/rodriveracom/zero-employee/git/ref/heads/principal/ducktyper-ci-bounds-20260919 > "$P/ref-before-publication.json"
jq -e ' .object.sha=="d5b9285caadd490269af2c8bd6b7fbbbfee8d72b" ' "$P/ref-before-publication.json"
git merge-base --is-ancestor d5b9285caadd490269af2c8bd6b7fbbbfee8d72b "$SHA"
mkdir "$P/source-publication-claim"
git init --bare "$P/publisher.git"
git -C "$P/publisher.git" remote add origin https://github.com/rodriveracom/zero-employee.git
git -C "$P/publisher.git" fetch --no-tags "$WORK" "$SHA:refs/heads/verified-source"
"$ZEO" publish --runtime-root "$ROOT" --required-plan ci-pr132-main-58d06c7a-v1 --required-plan-digest 0fcbab75365cdf832ee483ade3291aee42f2effdbc0fe408b60fa61f74a163ed --id 8ab1709de62d90152dcca0a8ba73f122478f094bcc628c84863f9919d9760ab2 --sha "$SHA" --ref refs/heads/principal/ducktyper-ci-bounds-20260919 --repository-path "$WORK" --publisher-checkout-path "$P/publisher.git" --remote origin --allowed-repository rodriveracom/zero-employee --allowed-push-url https://github.com/rodriveracom/zero-employee.git --home /Users/rodbot --gh-config-dir "$GH_CONFIG_DIR" --ssh-auth-sock '' --credential-helper '!/opt/homebrew/bin/gh auth git-credential' > "$P/source-publication.json"
gh api repos/rodriveracom/zero-employee/git/ref/heads/principal/ducktyper-ci-bounds-20260919 > "$P/published-ref.json"
jq -e --arg sha "$SHA" '.object.sha==$sha' "$P/published-ref.json"
printf '%s\n' 'CI-R9-PUBLISH-03 COMPLETE'
