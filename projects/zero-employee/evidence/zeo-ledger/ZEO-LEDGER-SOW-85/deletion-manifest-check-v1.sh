#!/bin/bash
# deletion-manifest-check-v1.sh - the one check that binds a deletion to its exact blob id (elders' note r17 Q1, org 734
# 6073629179: "path + blob id -> metadata-only successor is right"; "a v17 push route that refuses any blob-id mismatch";
# "neither reads the content to check it. The blob id is enough"). Called by api-push-records-v17.sh before any write and
# by d2-check-v10.sh. It reads only trees and object ids (git diff-tree, git rev-parse <rev>:<path>); it never reads a
# blob, so a protected original's bytes are never opened.
# The manifest (format owned by ZEO-LEDGER; prepared by the owner seat; signed by the operator's merge of the PR whose
# body names its sha256) is a TSV with exactly this header:
#   path  blob_id  introduced_commit  classification  classified_by  owner_seat  successor_path  reason
#   classification is one of: protected | cannot-tell | classified
# Refuses unless: the header is exact; every row has a 40-hex blob_id and introduced_commit and an allowed
# classification; paths are unique; the set of paths <commit> deletes from <parent> equals the manifest's set; each
# deleted path's blob id at <parent> equals its row's blob_id; and each row's successor_path already exists at <parent>
# (the metadata-only successor lands before its original leaves).
# Usage: deletion-manifest-check-v1.sh <git-dir> <parent> <commit> <manifest.tsv>
# Exit 0 = admitted; 1 = refused; 64 = usage.
set -uo pipefail
GD=${1:-}; P=${2:-}; C=${3:-}; MF=${4:-}
[ -n "$GD" ] && [ -n "$P" ] && [ -n "$C" ] && [ -f "$MF" ] || { echo "usage: deletion-manifest-check-v1.sh <git-dir> <parent> <commit> <manifest.tsv>"; exit 64; }
HDR=$'path\tblob_id\tintroduced_commit\tclassification\tclassified_by\towner_seat\tsuccessor_path\treason'
fail=0; no() { echo "REFUSE: $*"; fail=1; }
[ "$(head -1 "$MF")" = "$HDR" ] || { echo "REFUSE: manifest header is not the v1 header"; exit 1; }
T=$(mktemp -d /Volumes/ZeoWork/tmp/zeo-ledger/dmc.XXXXXX)
tail -n +2 "$MF" > "$T/rows"
[ -s "$T/rows" ] || { echo "REFUSE: manifest has no rows"; exit 1; }
n=0
while IFS=$'\t' read -r path blob intro cls by owner succ reason extra; do
  n=$((n+1))
  [ -z "${extra:-}" ] || no "row $n has more than 8 fields"
  [ -n "$path" ] && [ -n "$by" ] && [ -n "$owner" ] && [ -n "$succ" ] && [ -n "$reason" ] || no "row $n has an empty field"
  [[ "$blob" =~ ^[0-9a-f]{40}$ ]] || no "row $n blob_id is not 40-hex"
  [[ "$intro" =~ ^[0-9a-f]{40}$ ]] || no "row $n introduced_commit is not 40-hex"
  case "$cls" in protected|cannot-tell|classified) ;; *) no "row $n classification '$cls' is not protected, cannot-tell or classified";; esac
  got=$(git -C "$GD" rev-parse -q --verify "$P:$path" 2>/dev/null || echo absent)
  [ "$got" = "$blob" ] || no "row $n $path is $got at the parent, not $blob"
  git -C "$GD" rev-parse -q --verify "$P:$succ" >/dev/null 2>&1 || no "row $n successor $succ is not at the parent"
  printf '%s\n' "$path" >> "$T/mpaths"
done < "$T/rows"
[ "$(sort "$T/mpaths" | uniq -d | wc -l | tr -d ' ')" = 0 ] || no "manifest repeats a path"
git -C "$GD" diff-tree --no-renames -r --name-status "$P" "$C" | awk -F'\t' '$1=="D"{print $2}' | LC_ALL=C sort > "$T/deleted"
LC_ALL=C sort -u "$T/mpaths" > "$T/msorted"
if ! diff "$T/deleted" "$T/msorted" > "$T/setdiff"; then no "the deleted set differs from the manifest (< deleted only, > manifest only):"; sed 's/^/  /' "$T/setdiff"; fi
echo "manifest sha256 $(shasum -a 256 < "$MF" | cut -c1-64); rows $n; deleted $(wc -l < "$T/deleted" | tr -d ' '); parent $(git -C "$GD" rev-parse "$P"); commit $(git -C "$GD" rev-parse "$C")"
rm -f "$T"/rows "$T"/mpaths "$T"/deleted "$T"/msorted "$T"/setdiff; rmdir "$T"
[ $fail = 0 ] && echo "ADMITTED: every deletion is bound to its blob id" || echo "REFUSED"
exit $fail
