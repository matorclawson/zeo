#!/bin/bash
# rt-nine-dryrun-v1.sh - checks RT's nine-row manifest with deletion-manifest-check-v1 on a dangling commit in org-integrate
# (never pushed, no ref): parent = records/zeo-rt 78b548a4 (originals and successors present); child = parent minus the
# nine manifest paths, removed with update-index --force-remove, which never reads a blob.
set -euo pipefail
GD=/Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate; H=78b548a4a31cebf6f844328e9e0c6b7d47ed4b3c
MP=projects/zero-employee/evidence/zeo-rt/RT-NINE-CURRENT-INPUT-DISPOSITION-20261009-v1/deletion-manifest-v1.tsv
MF=/Volumes/ZeoWork/tmp/zeo-ledger/rt-nine-manifest.tsv; git -C "$GD" cat-file blob "$H:$MP" > "$MF"
export GIT_INDEX_FILE=/Volumes/ZeoWork/tmp/zeo-ledger/rt-nine-dryrun.index
git -C "$GD" read-tree "$H"
tail -n +2 "$MF" | cut -f1 | while read -r p; do git -C "$GD" update-index --force-remove "$p"; done
C=$(git -C "$GD" commit-tree "$(git -C "$GD" write-tree)" -p "$H" -m "dry run: RT nine originals removed; never pushed")
rm -f "$GIT_INDEX_FILE"; unset GIT_INDEX_FILE
echo "parent $H; child $C"
bash /Volumes/ZeoWork/tmp/zeo-ledger/deletion-manifest-check-v1.sh "$GD" "$H" "$C" "$MF"
