#!/bin/bash
set -Eeuo pipefail
umask 077
stage=identity
trap 'rc=$?; printf "STOPPED at %s; exit=%s. Retain records; do not blindly retry posting.\n" "$stage" "$rc" >&2' ERR
unset GH_TOKEN GITHUB_TOKEN GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN
export GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson GH_PROMPT_DISABLED=1
base=/Users/rodbot/.local/share/zeo-independent/ci-woodpecker-gate-v1-20260919
packet=$(mktemp -d "$base/rev8-route.XXXXXX")
echo "[1/3] Checking scoped identity. Records: $packet"
[[ "$(/opt/homebrew/bin/gh api user --jq .login)" == matorclawson ]]
stage=readback
echo '[2/3] Reading PR133 and main; no branch changes...'
/opt/homebrew/bin/gh pr view 133 --repo rodriveracom/zero-employee --json number,url,state,isDraft,headRefName,headRefOid,baseRefName > "$packet/pr133.json"
/opt/homebrew/bin/gh api repos/rodriveracom/zero-employee/git/ref/heads/main > "$packet/main.json"
cat "$packet/pr133.json"
jq '{main:.object.sha}' "$packet/main.json"
jq -e '.state=="OPEN" and .headRefOid=="c2cfbfd129a3d59ff8ac8b015b14d1f19ea507fd"' "$packet/pr133.json" >/dev/null
jq -e '.object.sha=="b696be62a61561ee78a5d6e13ffbc6478fc7a31d"' "$packet/main.json" >/dev/null
stage=reporting
echo '[3/3] Reporting the supported-route mismatch to issue717...'
/opt/homebrew/bin/gh issue comment 717 --repo rodriveracom/org-zeroemployeeorg --body-file "$base/rev8-route-finding.md" | tee "$packet/comment-url.txt"
echo "COMPLETE. Records: $packet. No rebase, push, policy or credential change."
