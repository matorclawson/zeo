#!/bin/bash
# ducktyper-branch-archive-v1.sh - retires the old branches of rodriveracom/org-ducktyper-ai before its migration to
# mem-ducktyperai (ZEO-LEDGER, 2026-10-09, the operator's direction). For each branch below it:
#   1. checks the branch still points at the exact commit ZEO-LEDGER reconciled (else STOP, nothing changed);
#   2. creates the tag archive/branches/20261009/<branch> at that commit, so every commit stays reachable forever;
#   3. pushes all tags at once and reads each back from GitHub;
#   4. only then deletes each branch, guarded by its exact commit (a branch that moved is not deleted).
# KEPT: principal/remove-github-actions-20260925 (PR 24) is a pending decision, so it is tagged but not deleted.
# Three branches hold records found nowhere else (in ZEO-LEDGER's manifest); the importer takes them from the tags.
# DRY=1 does everything but the pushes. Run on the iMac as rodrivera. Usage: bash ducktyper-branch-archive-v1.sh
set -u
STOP() { echo "STOP: $*"; exit 1; }
if [ -z "${REMOTE:-}" ]; then
  [ "$(hostname -s)" = rodimac ] && [ "$(id -un)" = rodrivera ] || STOP "run this on rodimac as rodrivera"
fi
REMOTE=${REMOTE:-git@github.com:rodriveracom/org-ducktyper-ai.git}
TAGP=archive/branches/20261009
KEEP=principal/remove-github-actions-20260925
BRANCHES="
ci-zeo-workflow 13ba058e9dfb8961a7f82cc4c77192c156cd32ee
master/zeonewsroom-repo3 baef4799688b4e4b35cca4cad7be66aed529ea49
principal/remove-github-actions-20260925 ec08db36
principal/zep4/ci-c1-cost-20260905 c035ae82
principal/zep4/ci-c1-slim-20260905 bc7e2a01
ruling-359-installed-seats d54fe52c0e637a036c52ff786398014d3f08f952
stream/adoption-docs 6adf2c7d
stream/zeo-creator-landing 35d48640
stream/zeo-creator-release adda77eb9280538d2cb0b55c62bf5dc6ff99e73d
stream/zeonewsroom-deployment-handover 3276dad9
stream/zeonewsroom-seat-handover aa5985a4
stream/zeonewsroom-zeoconnect-recon 1123040c
stream/zeonewsroom-zeoconnect-ruling-proof 78c68feb
"
W=$(mktemp -d /Users/Shared/ducktyper-branch-archive.XXXXXX) || STOP "no work folder"
git clone -q --bare "$REMOTE" "$W/m.git" || STOP "could not clone $REMOTE"
G() { git -C "$W/m.git" "$@"; }
echo "== 1. every branch is still at the reconciled commit"
n=0
while read -r b want; do
  [ -z "$b" ] && continue
  have=$(G rev-parse -q --verify "refs/heads/$b") || STOP "branch $b no longer exists; nothing changed"
  case "$have" in "$want"*) ;; *) STOP "branch $b moved to $have (reconciled at $want); nothing changed";; esac
  echo "  ok $b ${have:0:12}"; n=$((n+1))
done <<< "$BRANCHES"
[ "$n" = 13 ] || STOP "expected 13 branches, checked $n"
echo "== 2. archive tags"
while read -r b want; do
  [ -z "$b" ] && continue
  t="$TAGP/$b"; tip=$(G rev-parse "refs/heads/$b")
  if old=$(G rev-parse -q --verify "refs/tags/$t"); then [ "$old" = "$tip" ] || STOP "tag $t exists at another commit"; else G tag "$t" "$tip" || STOP "could not tag $t"; fi
done <<< "$BRANCHES"
G for-each-ref --format='  %(refname:short) %(objectname:short)' "refs/tags/$TAGP"
[ "${DRY:-}" = 1 ] && { echo "DRY RUN: stopping before any push. Work folder: $W"; exit 0; }
echo "== 3. push the tags, then read them back"
G push -q origin "refs/tags/$TAGP/*:refs/tags/$TAGP/*" || STOP "tag push failed; no branch deleted"
while read -r b want; do
  [ -z "$b" ] && continue
  r=$(git ls-remote "$REMOTE" "refs/tags/$TAGP/$b" | cut -f1); tip=$(G rev-parse "refs/heads/$b")
  [ "$r" = "$tip" ] || STOP "tag $TAGP/$b reads back as '$r', not $tip; no branch deleted"
done <<< "$BRANCHES"
echo "  all 13 tags read back at their commits"
echo "== 4. delete the branches, each guarded by its exact commit"
d=0
while read -r b want; do
  [ -z "$b" ] && continue
  [ "$b" = "$KEEP" ] && { echo "  kept $b (PR 24, pending decision)"; continue; }
  tip=$(G rev-parse "refs/heads/$b")
  G push -q --force-with-lease="refs/heads/$b:$tip" origin ":refs/heads/$b" && { echo "  deleted $b"; d=$((d+1)); } || echo "  NOT deleted $b (moved or refused); its tag is safe"
done <<< "$BRANCHES"
echo
echo "===== PASTE BELOW BACK TO ZEO-LEDGER ====="
echo "ducktyper-branch-archive-v1 at $(date -u +%Y-%m-%dT%H:%M:%SZ): 13 tags pushed and read back, $d branches deleted"
git ls-remote --heads "$REMOTE" | awk '{print "branch left: " $2}'
echo "===== END ====="
