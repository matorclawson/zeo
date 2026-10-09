#!/bin/bash
# api-push-messenger-seat-v1.sh - the Zeo Messenger seat's push route, from ZEO-LEDGER's api-push-messenger-v1.sh at the handover (ZEO-LEDGER SOW-103): branches zeomessenger/<slug> only, through gh-messenger-v1.sh; inline trees, every tree and commit SHA equal to local, fast-forward only, readback.
# api-push-messenger-v1.sh - api-push-msg-v1.sh aimed at rodriveracom/zeomessenger for branches zeo-ledger/<slug> only, through gh-ledger-v11.sh (the operator moved the mailbox into its own project, 2026-10-09). Otherwise unchanged: inline trees, every tree and commit SHA equal to local, fast-forward only, readback.
# api-push-msg-v1.sh - api-push-records-v16.sh aimed at rodriveracom/zero-employee for the D1 development branches zeo-ledger/msg-<slug> only (the operator B1, org 729 comment 5859364470), through gh-ledger-v9.sh; a new msg branch may be created at a parent already on origin. Everything else is v16 unchanged: chunked inline trees, every tree and commit SHA equal to local, fast-forward only, readback.
# api-push-records-v10.sh (v10: branch allowlist is records/zeo-ledger or ^zeo-ledger/integrate-[0-9]{8}(-[0-9]+)?$ per the elders review r4 E3; deletions are pushed only when DELETION_MANIFEST names a file of exact paths and a commit deletes exactly those paths, per r4 E1. v9: also allows the one-time zeo-ledger/integrate-20260924-3, authorized by the operator on 2026-09-24. v8: also allows the one-time branch zeo-ledger/integrate-20260924-2, authorized by the operator on 2026-09-24; nothing else changes. v7: files are sent inline in tree requests, many per request, instead of one blob request
# per file, so a large batch costs a handful of content-creating calls; GitHub's secondary limit on content creation
# (about 500 an hour per account, shared by every seat on matorclawson) refused v6 on 2026-09-24 05:36Z. A file
# that is not valid UTF-8 goes through the blob API instead. Every tree and commit SHA must still equal the local
# one; any mismatch writes no ref. Same branch allowlist and fast-forward-only rules as v6.)
# Usage: api-push-records-v7.sh <worktree> <branch> <commit>... (oldest first)
set -euo pipefail
REPO=rodriveracom/zeomessenger
WT=$1; BRANCH=$2; shift 2
[[ "$BRANCH" =~ ^zeomessenger/[a-z0-9][a-z0-9-]{0,39}$ ]] || { echo "REFUSE: $BRANCH is not covered by the push route"; exit 1; }
REF=heads/$BRANCH
CHUNK_FILES=${CHUNK_FILES:-400}; CHUNK_BYTES=${CHUNK_BYTES:-15000000}; PAUSE=${PAUSE:-3}
cd "$WT"
TMP=$(mktemp -d /Volumes/ZeoWork/tmp/zeomessenger-seat/apipush.XXXXXX)
calls=0
api_post() { calls=$((calls+1)); sleep "$PAUSE"; bash /Volumes/ZeoWork/tmp/zeomessenger-seat/gh-messenger-v1.sh api "$@"; }

iso() { local e=$1 tz=$2 sign=${2:0:1} hh=${2:1:2} mm=${2:3:2}
  local off=$(( (10#$hh*3600 + 10#$mm*60) )); [ "$sign" = "-" ] && off=$(( -off ))
  printf '%s%s:%s' "$(date -u -r $(( e + off )) +%Y-%m-%dT%H:%M:%S)" "${tz:0:3}" "${tz:3:2}"; }

REFERR=$(mktemp); if OUT=$(bash /Volumes/ZeoWork/tmp/zeomessenger-seat/gh-messenger-v1.sh api "repos/$REPO/git/ref/$REF" --jq .object.sha 2>"$REFERR"); then OLD=$OUT; elif grep -q "HTTP 404" "$REFERR"; then OLD=""; else echo "REFUSE: cannot read refs/$REF"; cat "$REFERR"; exit 1; fi
[ -z "$OLD" ] || [[ "$OLD" =~ ^[0-9a-f]{40}$ ]] || { echo "REFUSE: unreadable old ref"; exit 1; }
echo "branch $BRANCH old ref: ${OLD:-<absent>}"
case "$BRANCH" in zeo-ledger/integrate-*) [ -n "$OLD" ] || { echo "REFUSE: integrate branch must already exist"; exit 1; };; esac

flush() { # $1 base tree, $2 entries file (jsonl) -> prints new tree sha
  jq -s --arg b "$1" '{base_tree:$b, tree:.}' "$2" > "$TMP/tree.json"
  api_post "repos/$REPO/git/trees" --input "$TMP/tree.json" --jq .sha; }

LAST=""
for c in "$@"; do
  C=$(git rev-parse "$c^{commit}")
  [ "$(git cat-file -p "$C" | grep -c '^parent ')" = 1 ] || { echo "REFUSE: $C is not single-parent"; exit 1; }
  git cat-file -p "$C" | grep -q '^gpgsig' && { echo "REFUSE: $C is signed"; exit 1; }
  P=$(git cat-file -p "$C" | awk '/^parent /{print $2; exit}')
  if [ -z "$LAST" ]; then
    if [ -n "$OLD" ]; then [ "$P" = "$OLD" ] || { echo "REFUSE: $C parent $P is not the ref's $OLD"; exit 1; }
    else bash /Volumes/ZeoWork/tmp/zeomessenger-seat/gh-messenger-v1.sh api "repos/$REPO/git/commits/$P" --jq .sha >/dev/null || { echo "REFUSE: parent $P not on origin"; exit 1; }; fi
  else [ "$P" = "$LAST" ] || { echo "REFUSE: chain break at $C"; exit 1; }; fi
  BASE=$(git rev-parse "$P^{tree}"); : > "$TMP/entries.jsonl"; n=0; bytes=0
  while IFS=$'\t' read -r meta fpath; do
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
  done < <(git diff-tree --no-commit-id -r --raw "$P" "$C" | sed -E 's/^://')
  [ -s "$TMP/entries.jsonl" ] && { BASE=$(flush "$BASE" "$TMP/entries.jsonl"); echo "  chunk: $n files -> tree $BASE"; }
  if [ -s "$TMP/deleted.txt" ]; then diff <(LC_ALL=C sort -u "$TMP/deleted.txt") <(LC_ALL=C sort -u "$DELETION_MANIFEST") >/dev/null || { echo "REFUSE: deleted set differs from DELETION_MANIFEST"; exit 1; }; echo "  deletions: $(wc -l < "$TMP/deleted.txt" | tr -d " ") paths, equal to the manifest"; : > "$TMP/deleted.txt"; fi
  TREE=$BASE; LTREE=$(git rev-parse "$C^{tree}")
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
  GOT=$(api_post "repos/$REPO/git/commits" --input "$TMP/commit.json" --jq .sha)
  [ "$GOT" = "$C" ] || { echo "MISMATCH commit local $C api $GOT"; exit 1; }
  echo "OK $C tree $TREE"
  LAST=$C
done

if [ -z "$OLD" ]; then
  [[ "$BRANCH" =~ ^zeomessenger/[a-z0-9][a-z0-9-]{0,39}$ ]] || { echo "REFUSE: only zeomessenger branches may be created here"; exit 1; }
  NEW=$(api_post "repos/$REPO/git/refs" -f ref="refs/$REF" -f sha="$LAST" --jq .object.sha)
else
  NEW=$(api_post -X PATCH "repos/$REPO/git/refs/$REF" -f sha="$LAST" -F force=false --jq .object.sha)
fi
for try in 1 2 3 4 5; do READ=$(bash /Volumes/ZeoWork/tmp/zeomessenger-seat/gh-messenger-v1.sh api "repos/$REPO/git/ref/$REF" --jq .object.sha); [ "$READ" = "$LAST" ] && break; sleep 2; done
echo "new ref: $NEW; readback: refs/$REF = $READ; content-creating calls: $calls"
[ "$READ" = "$LAST" ] && echo "PUSH VERIFIED" || { echo "READBACK MISMATCH"; exit 1; }
