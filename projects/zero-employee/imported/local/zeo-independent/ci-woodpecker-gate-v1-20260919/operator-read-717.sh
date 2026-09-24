#!/bin/bash
set -Eeuo pipefail
umask 077
stage=identity
trap 'rc=$?; printf "STOPPED at %s; exit=%s. Retain available records.\n" "$stage" "$rc" >&2' ERR
unset GH_TOKEN GITHUB_TOKEN GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN
export GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson GH_PROMPT_DISABLED=1
base=/Users/rodbot/.local/share/zeo-independent/ci-woodpecker-gate-v1-20260919
packet=$(mktemp -d "$base/elders-read.XXXXXX")
echo "[1/3] Verifying scoped identity. Records: $packet"
login=$(/opt/homebrew/bin/gh api user --jq .login)
[[ "$login" == matorclawson ]] || { echo "Unexpected identity: $login; stopping."; exit 1; }
stage=reading
echo '[2/3] Reading issue and comments. No writes to GitHub...'
/opt/homebrew/bin/gh api repos/rodriveracom/org-zeroemployeeorg/issues/717 > "$packet/issue.json"
/opt/homebrew/bin/gh api repos/rodriveracom/org-zeroemployeeorg/issues/717/comments --paginate --slurp > "$packet/comments.json"
stage=displaying
echo '[3/3] Latest eight comments:'
jq -r 'add | .[-8:][] | "\n--- \(.user.login) at \(.updated_at) ---\n\(.html_url)\n\(.body)"' "$packet/comments.json"
printf '\nCOMPLETE. Read-only records: %s\n' "$packet"
