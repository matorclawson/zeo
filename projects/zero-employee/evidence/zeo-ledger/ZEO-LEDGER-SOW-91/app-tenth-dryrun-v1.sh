#!/bin/bash
# app-tenth-dryrun-v1.sh - checks App's v2 tenth manifest with deletion-manifest-check-v1 against throwaway commits in
# org-integrate (never pushed, no ref): P = main plus App's successor notice at its successor_path; C = P minus the original.
# Uses update-index --force-remove, which never reads the original blob.
set -euo pipefail
GD=/Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate; M=121d6bad99c2bb3ae50183f4da5c5cd1389a5b3e
PK=/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/publishing/tenth-disposition-preparation-v2-20261009
MF=$PK/projects/zeoapp/evidence/zeoapp/tenth-disposition-20261009-v2/deletion-manifest-v1.tsv
ORIG=$(sed -n 2p "$MF" | cut -f1); SUCC=$(sed -n 2p "$MF" | cut -f7)
NOTICE=$PK/$SUCC; [ -f "$NOTICE" ] || { echo "no successor file at $NOTICE"; exit 1; }
export GIT_INDEX_FILE=/Volumes/ZeoWork/tmp/zeo-ledger/app-tenth-dryrun.index
git -C "$GD" read-tree "$M"
B=$(git -C "$GD" hash-object -w "$NOTICE")
git -C "$GD" update-index --add --cacheinfo 100644 "$B" "$SUCC"
P=$(git -C "$GD" commit-tree "$(git -C "$GD" write-tree)" -p "$M" -m "dry run: App successor added; never pushed")
git -C "$GD" update-index --force-remove "$ORIG"
C=$(git -C "$GD" commit-tree "$(git -C "$GD" write-tree)" -p "$P" -m "dry run: tenth original removed; never pushed")
rm -f "$GIT_INDEX_FILE"; unset GIT_INDEX_FILE
echo "successor $SUCC blob $B; P $P; C $C"
bash /Volumes/ZeoWork/tmp/zeo-ledger/deletion-manifest-check-v1.sh "$GD" "$P" "$C" "$MF"
