#!/bin/bash
# api-push-zeomerger-v3.sh - v3 (2026-10-18): pins the council-cleared gh-ledger-v15.sh (sha256 4b0dc82a..., zc-ldg-gh-v15-4b0d-v1) by hash and re-checks a private copy, as api-push-records-v20.sh does; v2 pinned nothing and named gh-ledger-v13.sh. Nothing else changes from v2, which follows. api-push-zeomerger-v2.sh - v2: a root commit sends parents [], where v1 sent [""] and GitHub refused it with 422 before any commit or ref was written. v1 follows. api-push-zeomerger-v1.sh - api-push-recorder-v1.sh aimed at matorclawson/zeomerger, the fork, through gh-ledger-v13.sh, at the
# operator's direction of 2026-10-12 relayed by the Architect (msg-architect-20261012T031719Z-07ac3d). Branches zeo-ledger/<slug>
# only. Two changes from recorder-v1, both needed to import a history built with no remote onto the fork's initial commit:
#   1. a root commit (no parent) is accepted; its tree is built from nothing;
#   2. a commit with two parents is accepted. Its tree is built on its first parent's tree. Every parent of every commit must be
#      either a commit pushed earlier in this same run or a commit already on the fork.
# Otherwise unchanged: no deletion without DELETION_MANIFEST, modes 100644 and 100755 only, no signed commits, inline trees,
# every tree and commit SHA equal to local or nothing is written, a new ref only for zeo-ledger/<slug>, fast-forward only,
# readback.
# Usage: api-push-zeomerger-v1.sh <worktree> <branch> <commit>... (parents before children)
set -euo pipefail
REPO=matorclawson/zeomerger
GHL_SRC=${GHL_SRC:-/Volumes/ZeoWork/tmp/zeo-ledger/gh-ledger-v15.sh}; GHLSHA=4b0dc82a2c0d5899519982a7fef50075d796fbd795f52b7d0a4a1b6b87f16c5a
[ "$(shasum -a 256 "$GHL_SRC" | cut -c1-64)" = "$GHLSHA" ] || { echo "REFUSE: wrapper $GHL_SRC is not the approved v15 (sha256 $GHLSHA)"; exit 1; }
WT=$1; BRANCH=$2; shift 2
[[ "$BRANCH" =~ ^zeo-ledger/[a-z0-9][a-z0-9-]{0,39}$ ]] || { echo "REFUSE: $BRANCH is not covered by the push route"; exit 1; }
REF=heads/$BRANCH
CHUNK_FILES=${CHUNK_FILES:-400}; CHUNK_BYTES=${CHUNK_BYTES:-15000000}; PAUSE=${PAUSE:-3}
cd "$WT"
TMP=$(mktemp -d /Volumes/ZeoWork/tmp/zeo-ledger/apipush7.XXXXXX)
cp "$GHL_SRC" "$TMP/gh-wrapper-v15.sh"
[ "$(shasum -a 256 "$TMP/gh-wrapper-v15.sh" | cut -c1-64)" = "$GHLSHA" ] || { echo "REFUSE: the private copy of the wrapper does not hash to the approved v15 (sha256 $GHLSHA)"; exit 1; }
GHL=$TMP/gh-wrapper-v15.sh
calls=0
api_post() { calls=$((calls+1)); sleep "$PAUSE"; bash "$GHL" api "$@"; }

iso() { local e=$1 tz=$2 sign=${2:0:1} hh=${2:1:2} mm=${2:3:2}
  local off=$(( (10#$hh*3600 + 10#$mm*60) )); [ "$sign" = "-" ] && off=$(( -off ))
  printf '%s%s:%s' "$(date -u -r $(( e + off )) +%Y-%m-%dT%H:%M:%S)" "${tz:0:3}" "${tz:3:2}"; }

REFERR=$(mktemp); if OUT=$(bash "$GHL" api "repos/$REPO/git/ref/$REF" --jq .object.sha 2>"$REFERR"); then OLD=$OUT; elif grep -q "HTTP 404" "$REFERR"; then OLD=""; else echo "REFUSE: cannot read refs/$REF"; cat "$REFERR"; exit 1; fi
[ -z "$OLD" ] || [[ "$OLD" =~ ^[0-9a-f]{40}$ ]] || { echo "REFUSE: unreadable old ref"; exit 1; }
echo "branch $BRANCH old ref: ${OLD:-<absent>}"

flush() { # $1 base tree or empty, $2 entries file (jsonl) -> prints new tree sha
  if [ -n "$1" ]; then jq -s --arg b "$1" '{base_tree:$b, tree:.}' "$2" > "$TMP/tree.json"
  else jq -s '{tree:.}' "$2" > "$TMP/tree.json"; fi
  api_post "repos/$REPO/git/trees" --input "$TMP/tree.json" --jq .sha; }

PUSHED=" "
LAST=""
for c in "$@"; do
  C=$(git rev-parse "$c^{commit}")
  git cat-file -p "$C" | grep -q '^gpgsig' && { echo "REFUSE: $C is signed"; exit 1; }
  PARENTS=$(git cat-file -p "$C" | sed '/^$/q' | awk '/^parent /{print $2}')
  NP=$(printf '%s' "$PARENTS" | grep -c . || true)
  [ "$NP" -le 2 ] || { echo "REFUSE: $C has $NP parents"; exit 1; }
  for p in $PARENTS; do
    case "$PUSHED" in *" $p "*) continue;; esac
    bash "$GHL" api "repos/$REPO/git/commits/$p" --jq .sha >/dev/null || { echo "REFUSE: parent $p of $C is neither pushed in this run nor on the fork"; exit 1; }
  done
  if [ "$NP" = 0 ]; then
    P=""; BASE=""; DIFF=$(git diff-tree --root --no-commit-id -r --raw "$C" | sed -E 's/^://')
  else
    P=$(printf '%s\n' "$PARENTS" | head -1); BASE=$(git rev-parse "$P^{tree}")
    DIFF=$(git diff-tree --no-commit-id -r --raw "$P" "$C" | sed -E 's/^://')
  fi
  : > "$TMP/entries.jsonl"; n=0; bytes=0
  while IFS=$'\t' read -r meta fpath; do
    [ -n "$meta" ] || continue
    read -r _ fmode _ fsha fstatus <<<"$meta"
    if [ "$fstatus" = D ]; then
      [ -n "${DELETION_MANIFEST:-}" ] && grep -qxF "$fpath" "$DELETION_MANIFEST" || { echo "REFUSE: $C deletes $fpath, which no DELETION_MANIFEST names"; exit 1; }
      echo "$fpath" >> "$TMP/deleted.txt"
      jq -cn --arg p "$fpath" '{path:$p, mode:"100644", type:"blob", sha:null}' >> "$TMP/entries.jsonl"; n=$((n+1)); continue
    fi
    [ "$fstatus" = A ] || [ "$fstatus" = M ] || { echo "REFUSE: $C has status $fstatus for $fpath"; exit 1; }
    [ "$fmode" = 100644 ] || [ "$fmode" = 100755 ] || { echo "REFUSE: mode $fmode for $fpath"; exit 1; }
    git cat-file blob "$fsha" > "$TMP/f"
    if iconv -f UTF-8 -t UTF-8 "$TMP/f" >/dev/null 2>&1; then
      jq -cn --arg p "$fpath" --arg m "$fmode" --rawfile c "$TMP/f" '{path:$p, mode:$m, type:"blob", content:$c}' >> "$TMP/entries.jsonl"
    else
      base64 < "$TMP/f" | tr -d '\n' > "$TMP/b64"
      jq -n --rawfile c "$TMP/b64" '{content:$c, encoding:"base64"}' > "$TMP/blob.json"
      GOT=$(api_post "repos/$REPO/git/blobs" --input "$TMP/blob.json" --jq .sha)
      [ "$GOT" = "$fsha" ] || { echo "MISMATCH blob $fpath local $fsha api $GOT"; exit 1; }
      jq -cn --arg p "$fpath" --arg m "$fmode" --arg s "$fsha" '{path:$p, mode:$m, type:"blob", sha:$s}' >> "$TMP/entries.jsonl"
    fi
    n=$((n+1)); bytes=$((bytes + $(stat -f %z "$TMP/f")))
    if [ "$n" -ge "$CHUNK_FILES" ] || [ "$bytes" -ge "$CHUNK_BYTES" ]; then BASE=$(flush "$BASE" "$TMP/entries.jsonl"); echo "  chunk: $n files -> tree $BASE"; : > "$TMP/entries.jsonl"; n=0; bytes=0; fi
  done <<<"$DIFF"
  [ -s "$TMP/entries.jsonl" ] && { BASE=$(flush "$BASE" "$TMP/entries.jsonl"); echo "  chunk: $n files -> tree $BASE"; }
  if [ -s "$TMP/deleted.txt" ]; then diff <(LC_ALL=C sort -u "$TMP/deleted.txt") <(LC_ALL=C sort -u "$DELETION_MANIFEST") >/dev/null || { echo "REFUSE: deleted set differs from DELETION_MANIFEST"; exit 1; }; echo "  deletions: $(wc -l < "$TMP/deleted.txt" | tr -d " ") paths, equal to the manifest"; : > "$TMP/deleted.txt"; fi
  TREE=$BASE; LTREE=$(git rev-parse "$C^{tree}")
  [ "$TREE" = "$LTREE" ] || { echo "MISMATCH tree for $C local $LTREE api $TREE"; exit 1; }
  parse() { sed -E 's/^[a-z]+ (.*) <(.*)> ([0-9]+) ([-+][0-9]{4})$/\1\t\2\t\3\t\4/' <<<"$1"; }
  RAW=$(git cat-file -p "$C")
  IFS=$'\t' read -r ANAME AMAIL AEPOCH ATZ <<<"$(parse "$(grep -m1 '^author ' <<<"$RAW")")"
  IFS=$'\t' read -r CNAME CMAIL CEPOCH CTZ <<<"$(parse "$(grep -m1 '^committer ' <<<"$RAW")")"
  git cat-file commit "$C" | sed '1,/^$/d' > "$TMP/msg"
  if [ "$NP" = 0 ]; then PJSON="[]"; else PJSON=$(printf "%s\n" $PARENTS | jq -R . | jq -s -c .); fi
  jq -n --rawfile m "$TMP/msg" --arg t "$TREE" --argjson p "$PJSON" \
    --arg an "$ANAME" --arg ae "$AMAIL" --arg ad "$(iso "$AEPOCH" "$ATZ")" \
    --arg cn "$CNAME" --arg ce "$CMAIL" --arg cd "$(iso "$CEPOCH" "$CTZ")" \
    '{message:$m, tree:$t, parents:$p, author:{name:$an,email:$ae,date:$ad}, committer:{name:$cn,email:$ce,date:$cd}}' > "$TMP/commit.json"
  GOT=$(api_post "repos/$REPO/git/commits" --input "$TMP/commit.json" --jq .sha)
  [ "$GOT" = "$C" ] || { echo "MISMATCH commit local $C api $GOT"; exit 1; }
  echo "OK $C parents=$NP tree $TREE"
  PUSHED="$PUSHED$C "
  LAST=$C
done

if [ -z "$OLD" ]; then
  NEW=$(api_post "repos/$REPO/git/refs" -f ref="refs/$REF" -f sha="$LAST" --jq .object.sha)
else
  git merge-base --is-ancestor "$OLD" "$LAST" || { echo "REFUSE: $LAST does not descend from the ref's $OLD"; exit 1; }
  NEW=$(api_post -X PATCH "repos/$REPO/git/refs/$REF" -f sha="$LAST" -F force=false --jq .object.sha)
fi
for try in 1 2 3 4 5; do READ=$(bash "$GHL" api "repos/$REPO/git/ref/$REF" --jq .object.sha); [ "$READ" = "$LAST" ] && break; sleep 2; done
echo "new ref: $NEW; readback: refs/$REF = $READ; content-creating calls: $calls"
[ "$READ" = "$LAST" ] && echo "PUSH VERIFIED" || { echo "READBACK MISMATCH"; exit 1; }
