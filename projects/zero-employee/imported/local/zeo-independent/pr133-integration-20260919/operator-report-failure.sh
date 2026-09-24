#!/bin/bash
set -Eeuo pipefail
umask 077
trap 'rc=$?; echo "STOPPED exit=$rc. Retain output; reconcile before retry." >&2' ERR
unset GH_TOKEN GITHUB_TOKEN GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN
export GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson GH_PROMPT_DISABLED=1
echo '[1/2] Checking scoped identity...'
test "$(/opt/homebrew/bin/gh api user --jq .login)" = matorclawson
echo '[2/2] Reporting failed gate and measured clock regression to issue717...'
/opt/homebrew/bin/gh issue comment 717 --repo rodriveracom/org-zeroemployeeorg --body-file /Users/rodbot/.local/share/zeo-independent/pr133-integration-20260919/gate-failure-report.md
echo 'COMPLETE. No CI replay, publication or shared worker change.'
