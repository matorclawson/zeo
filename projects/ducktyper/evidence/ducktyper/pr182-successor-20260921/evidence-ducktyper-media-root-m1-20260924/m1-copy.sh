#!/bin/bash
# M1 step 2: manifest, rsync -a, manifest, compare. Moves nothing, deletes nothing.
set -euo pipefail
SRC=/Users/rodbot/Documents/SA_Media
DST=/Volumes/AIPEMedia1/code/zeroemployeeorg/SA_Media
W=/Volumes/ZeoWork/tmp/ducktyper/m1
mkdir -p $W
[ -e "$DST" ] && { echo "refusing: $DST exists"; exit 1; }
manifest() { # $1 root, $2 out prefix
  (cd "$1" && find . -type f -print0 | LC_ALL=C sort -z | xargs -0 shasum -a 256) > "$2.files"
  (cd "$1" && find . -type l -print0 | LC_ALL=C sort -z | while IFS= read -r -d '' l; do printf '%s -> %s\n' "$l" "$(readlink "$l")"; done) > "$2.links"
  (cd "$1" && find . -type d | LC_ALL=C sort) > "$2.dirs"
}
echo "window start $(date -u +%FT%TZ)"
manifest "$SRC" $W/src
echo "src files $(wc -l < $W/src.files) links $(wc -l < $W/src.links) dirs $(wc -l < $W/src.dirs) $(date -u +%FT%TZ)"
rsync -a "$SRC/" "$DST/"
echo "rsync done $(date -u +%FT%TZ)"
manifest "$DST" $W/dst
echo "dst files $(wc -l < $W/dst.files) links $(wc -l < $W/dst.links) dirs $(wc -l < $W/dst.dirs)"
for k in files links dirs; do cmp -s $W/src.$k $W/dst.$k && echo "EQUAL $k" || { echo "DIFFERENT $k"; diff $W/src.$k $W/dst.$k | head -20; exit 2; }; done
shasum -a 256 $W/src.files $W/src.links $W/src.dirs
echo "window end $(date -u +%FT%TZ)"
