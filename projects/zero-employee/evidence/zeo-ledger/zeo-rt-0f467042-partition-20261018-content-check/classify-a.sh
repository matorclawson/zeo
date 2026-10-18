#!/bin/bash
# classify-a.sh <tree> <part-A list>: prints "<reason>\t<path>" for every A path that must move to B, and "OK\t<path>" otherwise
T=$1; A=$2
git ls-tree -r "$T" | awk -F'\t' '{split($1,a," "); print a[1]"\t"a[3]"\t"$2}' > "$TMPDIR/tree-modes.tsv"
while IFS= read -r p; do
  line=$(awk -F'\t' -v p="$p" '$3==p{print $1"\t"$2; exit}' "$TMPDIR/tree-modes.tsv")
  mode=${line%%$'\t'*}; blob=${line##*$'\t'}
  if [ -z "$line" ]; then printf 'MISSING\t%s\n' "$p"; continue; fi
  r=OK
  case "$mode" in 100755) r=MODE755;; 120000) r=SYMLINK;; esac
  if [ "$r" = OK ]; then head2=$(git cat-file -p "$blob" | head -c 2); [ "$head2" = '#!' ] && r=SHEBANG; fi
  if [ "$r" = OK ]; then case "/$p" in */bin/*|*/scripts/*|*/hooks/*) r=DIR_EXEC;; esac; fi
  if [ "$r" = OK ]; then case "${p##*/}" in Makefile|makefile|GNUmakefile|*.mk|*.plist|*.service|*.timer) r=BUILD_OR_UNIT;; esac; fi
  printf '%s\t%s\n' "$r" "$p"
done < "$A"
