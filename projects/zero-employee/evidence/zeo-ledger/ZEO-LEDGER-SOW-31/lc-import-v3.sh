#!/bin/bash
# lc-import-v3.sh — (v3: rows are split on the unit separator \x1f, since read with a tab IFS collapses an empty field and shifts the columns; v2 stopped at row 113, an O1 ruling with an empty detail, after landing and verifying 112) the L-C delta of 2026-09-26 (the operator's direction; L-C rules of charter rev 2 section 7 and
# elders' review r1 D7-D11): land GitHub items verbatim. v2 over v1: every fetch goes through gh-ledger-v6.sh
# (elders' r5 Q-G1 B), and the authority line names the delta. Otherwise v1 unchanged.
# Input TSV (no header): repo thread kind id url author posted_at bytes body_sha256 class detail rule dest_path
# For each row: re-fetch the body from the API, require sha256 == body_sha256, write frontmatter + body verbatim,
# then verify the bytes after the frontmatter equal the fetched body (cmp). Refuses to overwrite any file.
# Usage: lc-import-v3.sh <worktree> <rows.tsv> <imported_at>
set -euo pipefail
WT=$1; ROWS=$2; AT=$3
G="bash /Volumes/ZeoWork/tmp/zeo-ledger/gh-ledger-v6.sh"
cd "$WT"; TMP=$(mktemp -d /Volumes/ZeoWork/tmp/zeo-ledger/lcimport.XXXXXX)
ok=0
while IFS=$'\x1f' read -r repo thread kind id url author posted bytes sha class detail rule dest; do
  [ -e "$dest" ] && { echo "REFUSE: $dest exists"; exit 1; }
  R=rodriveracom/$repo
  case "$kind" in
    body) $G api "repos/$R/issues/$thread" > "$TMP/j" ;;
    comment) $G api "repos/$R/issues/comments/$id" > "$TMP/j" ;;
    review) $G api "repos/$R/pulls/$thread/reviews/$id" > "$TMP/j" ;;
    review-comment) $G api "repos/$R/pulls/comments/$id" > "$TMP/j" ;;
    *) echo "REFUSE: kind $kind"; exit 1 ;;
  esac
  jq -j '.body // ""' "$TMP/j" > "$TMP/body"
  got=$(shasum -a 256 "$TMP/body" | cut -c1-64)
  [ "$got" = "$sha" ] || { echo "MISMATCH $repo#$thread $id: source now $got, inventory $sha"; exit 1; }
  conf=$([ "$rule" = O16 ] && echo low || echo rule-based)
  mkdir -p "$(dirname "$dest")"
  { printf -- '---\n'
    printf 'source_url: %s\n' "$(jq -rn --arg v "$url" '$v|@json')"
    printf 'comment_id: %s\n' "$id"
    printf 'kind: %s\n' "$kind"
    printf 'thread: %s\n' "$(jq -rn --arg v "$repo#$thread" '$v|@json')"
    printf 'author: %s\n' "$author"
    printf 'posted_at: %s\n' "$posted"
    printf 'body_bytes: %s\n' "$bytes"
    printf 'body_sha256: %s\n' "$sha"
    printf 'class: %s\n' "$class"
    printf 'class_detail: %s\n' "$(jq -rn --arg v "$detail" '$v|@json')"
    printf 'class_rule: %s\n' "$rule"
    printf 'class_confidence: %s\n' "$conf"
    printf 'imported_by: zeo-ledger\n'
    printf 'imported_at: %s\n' "$AT"
    printf 'authority: "the operator direction of 2026-09-26, under the L-C rules of charter rev 2 section 7 and elders review r1 D7-D11 (org#734 comment 5804950267)"\n'
    printf 'body: "verbatim below the closing --- line, exactly as the GitHub API returns it; its sha256 is body_sha256"\n'
    printf -- '---\n'
    cat "$TMP/body"; } > "$dest"
  hdr=$(LC_ALL=C awk '/^---$/{n++} {c+=length($0)+1} n==2{print c; exit}' "$dest")
  tail -c +$((hdr+1)) "$dest" | cmp -s - "$TMP/body" || { echo "VERIFY FAIL $dest"; exit 1; }
  ok=$((ok+1))
done < "$ROWS"
echo "imported and verified: $ok"
