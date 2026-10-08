#!/bin/bash
# M1 step 3a: in the COPY only, point absolute self-links at the new root. Each link's
# resolved content (sha256 of a file, or the listing of a directory) must be equal before/after.
set -euo pipefail
OLD=/Users/rodbot/Documents/SA_Media
NEW=/Volumes/AIPEMedia1/code/zeroemployeeorg/SA_Media
W=/Volumes/ZeoWork/tmp/ducktyper/m1
digest() { if [ -d "$1" ]; then (cd "$1" && find . | LC_ALL=C sort | shasum -a 256 | cut -c1-64); elif [ -f "$1" ]; then shasum -a 256 "$1" | cut -c1-64; else echo MISSING; fi; }
: > $W/retarget.tsv
n=0
while IFS= read -r -d '' l; do
  t=$(readlink "$l")
  case "$t" in "$OLD"/*|"$OLD") ;; *) continue;; esac
  nt="$NEW${t#$OLD}"
  before=$(digest "$t")
  ln -sfh "$nt" "$l"
  after=$(digest "$l")
  printf '%s\t%s\t%s\t%s\t%s\n' "${l#$NEW/}" "$t" "$nt" "$before" "$after" >> $W/retarget.tsv
  [ "$before" = "$after" ] || { echo "MISMATCH $l"; exit 2; }
  n=$((n+1))
done < <(find "$NEW" -type l -print0)
echo "retargeted $n"
awk -F'\t' '$4=="MISSING"' $W/retarget.tsv | wc -l | xargs echo "targets missing in both (dangling before and after):"
shasum -a 256 $W/retarget.tsv
