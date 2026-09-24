#!/bin/bash
set -euo pipefail
umask 077
unset GH_TOKEN GITHUB_TOKEN GH_HOST GH_DEBUG
export GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson
export GH_PROMPT_DISABLED=1
gh=/opt/homebrew/bin/gh
packet=/Users/rodbot/.local/share/zeo-independent/issue-717/elders-flat-review
file="$packet/issue-717-elders-review-20260919.md"
expected=57de5529d510d654dd1b13b1647ab6770469bea5d30d5dc139a4fd506b7a8c40
actual=$(shasum -a 256 "$file" | awk '{print $1}')
test "$actual" = "$expected"
test "$(stat -f %z "$file")" = 21644928
if test -e "$packet/upload-claim"; then
  echo 'An upload was already attempted. Reconcile its retained records before another attempt.'
  exit 1
fi
attempt=$(mktemp -d "$packet/upload.XXXXXX")
printf 'Records: %s\n' "$attempt"
trap 'code=$?; if test "$code" -ne 0; then printf "STOPPED exit=%s; retain %s; do not replay.\n" "$code" "$attempt"; fi' EXIT
"$gh" api user > "$attempt/identity.json"
jq -e '.login == "matorclawson" and .id == 261499607' "$attempt/identity.json"
"$gh" api repos/rodriveracom/org-zeroemployeeorg > "$attempt/repository.json"
jq -e '.full_name == "rodriveracom/org-zeroemployeeorg" and .permissions.push == true and (.id | type == "number")' "$attempt/repository.json"
"$gh" api repos/rodriveracom/org-zeroemployeeorg/issues/717 > "$attempt/issue-before.json"
jq -e '.number == 717 and .pull_request == null' "$attempt/issue-before.json"
repo_id=$(jq -r .id "$attempt/repository.json")
endpoint="https://uploads.github.com/user-attachments/assets?name=issue-717-elders-review-20260919.md&content_type=text%2Fmarkdown&repository_id=$repo_id"
# The installed CLI has no attachment flag. Use the raw upload request from
# cli/cli internal/attachments/client.go, retaining the true file MIME type.
# Backend support for Markdown through this API is not assumed.
mkdir "$packet/upload-claim"
printf '%s\n' "$attempt" > "$packet/upload-claim/attempt"
if "$gh" api --hostname github.com --method POST "$endpoint" \
    --input "$file" -H 'Content-Type: application/octet-stream' \
    -H 'Accept: application/vnd.github+json' -H 'Content-Length: 21644928' \
    > "$attempt/upload.json" 2> "$attempt/upload.stderr"; then
  :
else
  echo 'GitHub refused or did not confirm the Markdown upload. No issue comment posted.'
  head -c 6000 "$attempt/upload.stderr"
  head -c 6000 "$attempt/upload.json"
  exit 1
fi
asset_url=$(jq -er '.url | select(type == "string") | select(test("^https://github[.]com/user-attachments/(assets|files)/[A-Za-z0-9._/-]+$"))' "$attempt/upload.json")
"$gh" api --hostname github.com "$asset_url" -H 'Accept: application/octet-stream' > "$attempt/readback.md"
test "$(shasum -a 256 "$attempt/readback.md" | awk '{print $1}')" = "$expected"
cat > "$attempt/comment.md" <<COMMENT
Self-contained elders review packet for #717 (one Markdown attachment):

[issue-717-elders-review-20260919.md]($asset_url)

SHA-256: \`$expected\` (21,644,928 bytes; uploaded content independently read back and verified).

Includes the complete pinned base source, both review diffs, qualification logs, signed receipts, clock evidence, and requested decisions. No repository checkout or local file access is required.

PR #133: \`c76c985e483d308640ab33f8b1dc93968e2aded0\`. PR #135: \`8f0e4beb656bc38fdb62172b2d9bcb25137917d2\`. Both passed isolated qualification and received the runtime App check. Independent review and merge remain pending; no controller activation or live worker transition has occurred. The separate worker environment migration requires an explicit ruling for its additional publication head.
COMMENT
"$gh" api --method POST repos/rodriveracom/org-zeroemployeeorg/issues/717/comments \
  -F "body=@$attempt/comment.md" > "$attempt/comment-response.json"
comment_id=$(jq -er '.id | select(type == "number")' "$attempt/comment-response.json")
"$gh" api "repos/rodriveracom/org-zeroemployeeorg/issues/comments/$comment_id" > "$attempt/comment-readback.json"
jq -e --rawfile body "$attempt/comment.md" '.body == $body' "$attempt/comment-readback.json"
printf 'COMPLETE: verified attachment and issue comment: '
jq -r .html_url "$attempt/comment-readback.json"
