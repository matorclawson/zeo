#!/bin/bash
# api-push-records-v6.sh — charter rev 2 §4 push route, extended by the elders' REQ-02 answer 2 (org#734 comment
# 5806920287) and the operator's permission (REQ-03 item 1 A, 2026-09-24): pushes locally built commits through the
# GitHub git-data API to EXACTLY records/zeo-ledger or zeo-ledger/integrate-YYYYMMDD, nothing else. Recreates blobs,
# trees (on the parent's tree) and commits (exact author, committer, dates, message), requires SHA equality at every
# object, and only then creates (records/zeo-ledger only) or fast-forwards the ref. Never forces. Accepts file modes
# 100644 and 100755. The integrate branch must already exist (the merges are built server-side first).
# Usage: api-push-records-v6.sh <git-dir-or-worktree> <branch> <commit>... (oldest first)
set -euo pipefail
REPO=rodriveracom/org-zeroemployeeorg
WT=$1; BRANCH=$2; shift 2
case "$BRANCH" in
  records/zeo-ledger) ;;
  zeo-ledger/integrate-20[0-9][0-9][01][0-9][0-3][0-9]) ;;
  *) echo "REFUSE: $BRANCH is not covered by the push route"; exit 1;;
esac
REF=heads/$BRANCH
cd "$WT"
TMP=$(mktemp -d /Volumes/ZeoWork/tmp/zeo-ledger/apipush.XXXXXX)

iso() { local e=$1 tz=$2 sign=${2:0:1} hh=${2:1:2} mm=${2:3:2}
  local off=$(( (10#$hh*3600 + 10#$mm*60) )); [ "$sign" = "-" ] && off=$(( -off ))
  printf '%s%s:%s' "$(date -u -r $(( e + off )) +%Y-%m-%dT%H:%M:%S)" "${tz:0:3}" "${tz:3:2}"; }

if OUT=$(gh api "repos/$REPO/git/ref/$REF" --jq .object.sha 2>/dev/null); then OLD=$OUT; else OLD=""; fi
[ -z "$OLD" ] || [[ "$OLD" =~ ^[0-9a-f]{40}$ ]] || { echo "REFUSE: unreadable old ref"; exit 1; }
echo "branch $BRANCH old ref: ${OLD:-<absent>}"
case "$BRANCH" in zeo-ledger/integrate-*) [ -n "$OLD" ] || { echo "REFUSE: integrate branch must already exist"; exit 1; };; esac

LAST=""
for c in "$@"; do
  C=$(git rev-parse "$c^{commit}")
  [ "$(git cat-file -p "$C" | grep -c '^parent ')" = 1 ] || { echo "REFUSE: $C is not single-parent"; exit 1; }
  git cat-file -p "$C" | grep -q '^gpgsig' && { echo "REFUSE: $C is signed"; exit 1; }
  P=$(git cat-file -p "$C" | awk '/^parent /{print $2; exit}')
  if [ -z "$LAST" ]; then
    if [ -n "$OLD" ]; then [ "$P" = "$OLD" ] || { echo "REFUSE: $C parent $P is not the ref's $OLD (not a fast-forward)"; exit 1; }
    else gh api "repos/$REPO/git/commits/$P" --jq .sha >/dev/null || { echo "REFUSE: parent $P not on origin"; exit 1; }; fi
  else [ "$P" = "$LAST" ] || { echo "REFUSE: chain break at $C"; exit 1; }; fi
  PTREE=$(git rev-parse "$P^{tree}")
  ENTRIES="[]"
  while IFS=$'\t' read -r meta fpath; do
    read -r _ fmode _ fsha fstatus <<<"$meta"
    [ "$fstatus" = A ] || [ "$fstatus" = M ] || { echo "REFUSE: $C has status $fstatus for $fpath"; exit 1; }
    [ "$fmode" = 100644 ] || [ "$fmode" = 100755 ] || { echo "REFUSE: mode $fmode for $fpath"; exit 1; }
    git cat-file blob "$fsha" | base64 > "$TMP/b64"
    jq -n --rawfile c "$TMP/b64" '{content: ($c|gsub("\n";"")), encoding: "base64"}' > "$TMP/blob.json"
    GOT=$(gh api "repos/$REPO/git/blobs" --input "$TMP/blob.json" --jq .sha)
    [ "$GOT" = "$fsha" ] || { echo "MISMATCH blob $fpath local $fsha api $GOT"; exit 1; }
    ENTRIES=$(jq -c --arg p "$fpath" --arg s "$fsha" --arg m "$fmode" '. + [{path:$p, mode:$m, type:"blob", sha:$s}]' <<<"$ENTRIES")
  done < <(git diff-tree --no-commit-id -r --raw "$P" "$C" | sed -E 's/^://')
  jq -n --arg b "$PTREE" --argjson t "$ENTRIES" '{base_tree:$b, tree:$t}' > "$TMP/tree.json"
  TREE=$(gh api "repos/$REPO/git/trees" --input "$TMP/tree.json" --jq .sha)
  LTREE=$(git rev-parse "$C^{tree}")
  [ "$TREE" = "$LTREE" ] || { echo "MISMATCH tree for $C local $LTREE api $TREE"; exit 1; }
  parse() { sed -E 's/^[a-z]+ (.*) <(.*)> ([0-9]+) ([-+][0-9]{4})$/\1\t\2\t\3\t\4/' <<<"$1"; }
  RAW=$(git cat-file -p "$C")
  IFS=$'\t' read -r ANAME AMAIL AEPOCH ATZ <<<"$(parse "$(grep '^author ' <<<"$RAW")")"
  IFS=$'\t' read -r CNAME CMAIL CEPOCH CTZ <<<"$(parse "$(grep '^committer ' <<<"$RAW")")"
  git cat-file commit "$C" | sed '1,/^$/d' > "$TMP/msg"
  jq -n --rawfile m "$TMP/msg" --arg t "$TREE" --arg p "$P" \
    --arg an "$ANAME" --arg ae "$AMAIL" --arg ad "$(iso "$AEPOCH" "$ATZ")" \
    --arg cn "$CNAME" --arg ce "$CMAIL" --arg cd "$(iso "$CEPOCH" "$CTZ")" \
    '{message:$m, tree:$t, parents:[$p], author:{name:$an,email:$ae,date:$ad}, committer:{name:$cn,email:$ce,date:$cd}}' > "$TMP/commit.json"
  GOT=$(gh api "repos/$REPO/git/commits" --input "$TMP/commit.json" --jq .sha)
  [ "$GOT" = "$C" ] || { echo "MISMATCH commit local $C api $GOT"; exit 1; }
  echo "OK $C tree $TREE"
  LAST=$C
done

if [ -z "$OLD" ]; then
  [ "$BRANCH" = records/zeo-ledger ] || { echo "REFUSE: only records/zeo-ledger may be created here"; exit 1; }
  NEW=$(gh api "repos/$REPO/git/refs" -f ref="refs/$REF" -f sha="$LAST" --jq .object.sha)
else
  NEW=$(gh api -X PATCH "repos/$REPO/git/refs/$REF" -f sha="$LAST" -F force=false --jq .object.sha)
fi
echo "new ref: $NEW"
READ=$(gh api "repos/$REPO/git/ref/$REF" --jq .object.sha)
echo "readback: refs/$REF = $READ"
[ "$READ" = "$LAST" ] && echo "PUSH VERIFIED" || { echo "READBACK MISMATCH"; exit 1; }
