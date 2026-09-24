#!/bin/bash
# api-push-records-v5.sh (v5: also accepts mode 100755, the git-data API supports it; the ref stays hard-coded to records/zeo-ledger. v3: diff-tree raw field order is srcmode dstmode srcsha dstsha status; v2 read srcsha as the mode and refused. v2: an absent ref is detected by exit status; v1 read the 404 body as a SHA and refused) — charter rev 2 §4 push route for records/zeo-ledger ONLY.
# Recreates each local commit through the GitHub git-data API (blobs, tree on the parent's tree,
# commit with exact author/committer/dates/message), requires SHA equality at every step, and only
# then creates or fast-forwards refs/heads/records/zeo-ledger. Never forces. Any mismatch: exit 1,
# no ref written. Usage: api-push-records-v1.sh <worktree> <commit>... (oldest first)
set -euo pipefail
REPO=rodriveracom/org-zeroemployeeorg
REF=heads/records/zeo-ledger
WT=$1; shift
cd "$WT"
[ "$(git rev-parse --abbrev-ref HEAD)" = records/zeo-ledger ] || { echo "REFUSE: not on records/zeo-ledger"; exit 1; }
TMP=$(mktemp -d /Volumes/ZeoWork/tmp/zeo-ledger/apipush.XXXXXX)

iso() { # epoch tz -> ISO 8601 with the original offset
  local e=$1 tz=$2 sign=${2:0:1} hh=${2:1:2} mm=${2:3:2}
  local off=$(( (10#$hh*3600 + 10#$mm*60) )); [ "$sign" = "-" ] && off=$(( -off ))
  printf '%s%s:%s' "$(date -u -r $(( e + off )) +%Y-%m-%dT%H:%M:%S)" "${tz:0:3}" "${tz:3:2}"
}

# old ref value (empty if absent)
if OUT=$(gh api "repos/$REPO/git/ref/$REF" --jq .object.sha 2>/dev/null); then OLD=$OUT; else OLD=""; fi
[ -z "$OLD" ] || [[ "$OLD" =~ ^[0-9a-f]{40}$ ]] || { echo "REFUSE: unreadable old ref"; exit 1; }
echo "old ref: ${OLD:-<absent>}"

LAST=""
for c in "$@"; do
  C=$(git rev-parse "$c^{commit}")
  P=$(git rev-parse "$C^")
  # chain must continue from origin's ref, or from origin/main history when the ref is absent
  if [ -z "$LAST" ]; then
    if [ -n "$OLD" ]; then [ "$P" = "$OLD" ] || { echo "REFUSE: $C parent $P is not the ref's $OLD (not a fast-forward)"; exit 1; }
    else gh api "repos/$REPO/git/commits/$P" --jq .sha >/dev/null || { echo "REFUSE: parent $P not on origin"; exit 1; }; fi
  else [ "$P" = "$LAST" ] || { echo "REFUSE: chain break at $C"; exit 1; }; fi
  [ "$(git cat-file -p "$C" | grep -c '^parent ')" = 1 ] || { echo "REFUSE: $C is not single-parent"; exit 1; }
  git cat-file -p "$C" | grep -q '^gpgsig' && { echo "REFUSE: $C is signed"; exit 1; }
  PTREE=$(git rev-parse "$P^{tree}")
  # blobs
  ENTRIES="[]"
  while IFS=$'\t' read -r meta path; do
    read -r _ mode _ sha status <<<"$meta"
    [ "$status" = A ] || [ "$status" = M ] || { echo "REFUSE: $C has status $status for $path"; exit 1; }
    [ "$mode" = 100644 ] || [ "$mode" = 100755 ] || { echo "REFUSE: mode $mode for $path"; exit 1; }
    git cat-file blob "$sha" | base64 > "$TMP/b64"
    jq -n --rawfile c "$TMP/b64" '{content: ($c|gsub("\n";"")), encoding: "base64"}' > "$TMP/blob.json"
    GOT=$(gh api "repos/$REPO/git/blobs" --input "$TMP/blob.json" --jq .sha)
    [ "$GOT" = "$sha" ] || { echo "MISMATCH blob $path local $sha api $GOT"; exit 1; }
    ENTRIES=$(jq -c --arg p "$path" --arg s "$sha" --arg m "$mode" '. + [{path:$p, mode:$m, type:"blob", sha:$s}]' <<<"$ENTRIES")
  done < <(git diff-tree --no-commit-id -r --raw "$C" | sed -E 's/^://')
  jq -n --arg b "$PTREE" --argjson t "$ENTRIES" '{base_tree:$b, tree:$t}' > "$TMP/tree.json"
  TREE=$(gh api "repos/$REPO/git/trees" --input "$TMP/tree.json" --jq .sha)
  LTREE=$(git rev-parse "$C^{tree}")
  [ "$TREE" = "$LTREE" ] || { echo "MISMATCH tree for $C local $LTREE api $TREE"; exit 1; }
  # commit
  RAW=$(git cat-file -p "$C")
  A_LINE=$(grep '^author ' <<<"$RAW"); C_LINE=$(grep '^committer ' <<<"$RAW")
  parse() { sed -E 's/^[a-z]+ (.*) <(.*)> ([0-9]+) ([-+][0-9]{4})$/\1\t\2\t\3\t\4/' <<<"$1"; }
  IFS=$'\t' read -r ANAME AMAIL AEPOCH ATZ <<<"$(parse "$A_LINE")"
  IFS=$'\t' read -r CNAME CMAIL CEPOCH CTZ <<<"$(parse "$C_LINE")"
  git cat-file commit "$C" | sed '1,/^$/d' > "$TMP/msg"   # exact message bytes
  jq -n --rawfile m "$TMP/msg" --arg t "$TREE" --arg p "$P" \
    --arg an "$ANAME" --arg ae "$AMAIL" --arg ad "$(iso "$AEPOCH" "$ATZ")" \
    --arg cn "$CNAME" --arg ce "$CMAIL" --arg cd "$(iso "$CEPOCH" "$CTZ")" \
    '{message:$m, tree:$t, parents:[$p], author:{name:$an,email:$ae,date:$ad}, committer:{name:$cn,email:$ce,date:$cd}}' > "$TMP/commit.json"
  GOT=$(gh api "repos/$REPO/git/commits" --input "$TMP/commit.json" --jq .sha)
  [ "$GOT" = "$C" ] || { echo "MISMATCH commit local $C api $GOT"; exit 1; }
  echo "OK $C tree $TREE"
  LAST=$C
done

# all equal: create or fast-forward, never force
if [ -z "$OLD" ]; then
  NEW=$(gh api "repos/$REPO/git/refs" -f ref="refs/$REF" -f sha="$LAST" --jq .object.sha)
else
  NEW=$(gh api -X PATCH "repos/$REPO/git/refs/$REF" -f sha="$LAST" -F force=false --jq .object.sha)
fi
echo "new ref: $NEW"
READ=$(gh api "repos/$REPO/git/ref/$REF" --jq .object.sha)
echo "readback: refs/$REF = $READ"
[ "$READ" = "$LAST" ] && echo "PUSH VERIFIED" || { echo "READBACK MISMATCH"; exit 1; }
