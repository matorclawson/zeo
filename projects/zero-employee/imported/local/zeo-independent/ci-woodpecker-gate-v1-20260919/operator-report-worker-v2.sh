#!/bin/bash
set -Eeuo pipefail
unset GH_TOKEN GITHUB_TOKEN GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN
export GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson GH_PROMPT_DISABLED=1
GH=/opt/homebrew/bin/gh
echo '[1/2] Checking scoped identity...'
test "$("$GH" api user --jq .login)" = matorclawson
echo '[2/2] Reporting worker-v2 review checkpoint to issue717...'
"$GH" issue comment 717 --repo rodriveracom/org-zeroemployeeorg --body-file /Users/rodbot/.local/share/zeo-independent/ci-woodpecker-gate-v1-20260919/worker-v2-review-update.md
echo 'COMPLETE. No publication or CI run repeated.'
