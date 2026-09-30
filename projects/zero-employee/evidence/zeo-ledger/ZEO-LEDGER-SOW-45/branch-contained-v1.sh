#!/usr/bin/env bash
# branch-contained-v1.sh <clone> <target-rev> <branch>...
# For each branch: every blob outside .github/ and tools/ must be reachable from <target-rev>'s history.
# Prints the paths whose content is not preserved. Read-only apart from fetching refs/check/*.
set -euo pipefail
cd "$1"; target=$2; shift 2
T=$(mktemp -d "${TMPDIR:-/tmp}/contained.XXXX")
git rev-list --objects "$target" | awk '{print $1}' | sort -u > "$T/reach.txt"
for b in "$@"; do
  git fetch -q origin "refs/heads/$b:refs/check/$b"
  git ls-tree -r "refs/check/$b" | awk -F'\t' '{split($1,a," "); if (a[2]=="blob") print a[3]"\t"$2}' \
    | grep -v -E $'\t(\\.github|tools)/' | sort -u > "$T/b.txt" || true
  cut -f1 "$T/b.txt" | sort -u > "$T/bs.txt"
  comm -23 "$T/bs.txt" "$T/reach.txt" > "$T/miss.txt"
  n=$(wc -l < "$T/miss.txt" | tr -d ' ')
  echo "$b: blobs=$(wc -l < "$T/bs.txt" | tr -d ' ') not-preserved=$n"
  if [ "$n" -gt 0 ]; then grep -F -f "$T/miss.txt" "$T/b.txt" | while IFS=$'\t' read -r s p; do echo "  NOT-PRESERVED $p ($(git cat-file -s "$s") bytes)"; done; fi
done
