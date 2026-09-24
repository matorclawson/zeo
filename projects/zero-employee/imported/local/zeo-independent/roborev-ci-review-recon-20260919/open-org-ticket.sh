#!/bin/bash
set -Eeuo pipefail
umask 077
stage=identity
trap 'rc=$?; echo "STOPPED at $stage exit=$rc. Retain records; do not assume issue creation failed after a lost response." >&2' ERR
unset GH_TOKEN GITHUB_TOKEN GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN
export GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson GH_PROMPT_DISABLED=1
GH=/opt/homebrew/bin/gh
ROOT=/Users/rodbot/.local/share/zeo-independent/roborev-ci-review-recon-20260919
TITLE='Adopt roborev review orchestration patterns within runtime owned CI and PR lifecycle'
MARKER='<!-- zeo-roborev-recon-20260919-d27ed6c4 -->'
RUN=$(mktemp -d "$ROOT/filing.XXXXXX")
echo "[1/4] Verifying scoped identity. Records: $RUN"
test "$("$GH" api user --jq .login)" = matorclawson
stage=existing-ticket
echo '[2/4] Checking for an existing ticket...'
"$GH" issue list --repo rodriveracom/org-zeroemployeeorg --state all --search '"Adopt roborev review orchestration" in:title' --limit 100 --json number,url,body,title > "$RUN/candidates.json"
jq --arg marker "$MARKER" '[.[] | select(.body | contains($marker))]' "$RUN/candidates.json" > "$RUN/matches.json"
COUNT=$(jq length "$RUN/matches.json")
if test "$COUNT" -gt 1; then echo 'Multiple matching tickets; reconcile before proceeding.'; exit 1; fi
stage=create
if test "$COUNT" = 1; then
  URL=$(jq -r '.[0].url' "$RUN/matches.json")
  echo "[3/4] Existing ticket retained: $URL"
else
  echo '[3/4] Creating org ticket from the source-cited report...'
  "$GH" issue create --repo rodriveracom/org-zeroemployeeorg --title "$TITLE" --body-file "$ROOT/issue.md" > "$RUN/created-url.txt"
  URL=$(cat "$RUN/created-url.txt")
fi
stage=readback
echo '[4/4] Reading back the ticket...'
"$GH" issue view "$URL" --json url,title,body > "$RUN/readback.json"
jq -e --arg marker "$MARKER" --arg title "$TITLE" '.title==$title and (.body | contains($marker))' "$RUN/readback.json"
jq -r .url "$RUN/readback.json" | tee "$ROOT/issue-url.txt"
echo "COMPLETE. Ticket recorded. No runtime or roborev configuration changed. Records: $RUN"
