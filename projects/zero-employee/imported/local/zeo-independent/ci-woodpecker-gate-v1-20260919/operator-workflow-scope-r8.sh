#!/bin/bash
set -Eeuo pipefail
stage=identity
trap 'rc=$?; echo "STOPPED at $stage exit=$rc; no automatic retry." >&2' ERR
unset GH_TOKEN GITHUB_TOKEN GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN GH_PROMPT_DISABLED
export GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson
GH=/opt/homebrew/bin/gh
echo '[1/4] Checking scoped GitHub identity...'
identity=$("$GH" api user --jq .login)
echo "Identity: $identity"
test "$identity" = matorclawson
stage=operator-authorization
echo '[2/4] Requesting workflow scope for this existing scoped login.'
echo 'Open the displayed URL on localhost and authenticate as matorclawson, not rodriveracom.'
echo 'This permits workflow-file updates; it does not run Actions or change rulesets.'
"$GH" auth refresh --hostname github.com --scopes workflow </dev/tty
stage=scope-readback
echo '[3/4] Verifying identity and granted scope...'
test "$("$GH" api user --jq .login)" = matorclawson
headers=$("$GH" api --include user --jq .login)
printf '%s\n' "$headers" | awk 'tolower($0) ~ /^x-oauth-scopes:/ {print}'
printf '%s\n' "$headers" | awk 'tolower($0) ~ /^x-oauth-scopes:/ {gsub(/\r/, ""); sub(/^[^:]*:[ ]*/, ""); n=split($0,a,/[ ,]+/); for(i=1;i<=n;i++) if(a[i]=="workflow") ok=1} END {exit !ok}'
stage=publication
echo '[4/4] Scope verified. Starting the reconciled publisher script.'
bash /Users/rodbot/.local/share/zeo-independent/ci-woodpecker-gate-v1-20260919/operator-publish-r8-v2.sh
