#!/bin/bash
# build-slices-v2.sh (v2: bash 3.2 compatible, no mapfile; v1 failed at once on this host and was never used) <base-sha> <final-head-sha> <max-added-files> <out-dir>
# For a LINEAR chain of added-only commits that is too big for one PR (council ruling ans_6012344010fc5534, option (i), 2026-10-17): plans consecutive slices,
# each ending at a commit inside the chain, each adding at most <max> files against the previous slice's end (git, add-only diff), and, for every slice,
# lists each added path whose blob at the slice end differs from (or is missing at) the final carried head (condition (c): the reviewed bytes must be the carried bytes).
# Writes slices.tsv (n, start, end, added, commits, diffpaths) and diffpaths-<n>.txt. Read-only: no ref, no push, nothing deleted. Refuses a chain with merges or non-add changes.
set -euo pipefail
B=$1; H=$2; MAX=$3; O=$4
case "$O" in /*) ;; *) echo "REFUSE: out-dir must be absolute"; exit 2;; esac
GD=/Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate; cd "$GD"; mkdir -p "$O"
export GIT_CONFIG_COUNT=1 GIT_CONFIG_KEY_0=diff.renameLimit GIT_CONFIG_VALUE_0=20000
git merge-base --is-ancestor "$B" "$H" || { echo "REFUSE: base is not an ancestor of the head"; exit 2; }
[ "$(git rev-list --merges "$B..$H" | wc -l | tr -d ' ')" = 0 ] || { echo "REFUSE: the chain has merge commits"; exit 2; }
nonadd=$(git diff --no-renames --name-status "$B" "$H" | awk '$1!="A"' | wc -l | tr -d ' ')
[ "$nonadd" = 0 ] || { echo "REFUSE: $nonadd non-add changes between base and head"; exit 2; }
C=(); while IFS= read -r x; do C+=("$x"); done < <(git rev-list --reverse --first-parent "$B..$H")
N=${#C[@]}; echo "chain: $N commits, base ${B:0:8}, head ${H:0:8}, max $MAX"
cnt() { git diff --no-renames --name-only --diff-filter=A "$1" "$2" | wc -l | tr -d ' '; }
: > "$O/slices.tsv"; start=$B; s=0; pos=-1
while [ "$pos" -lt $((N-1)) ]; do
  lo=$((pos+1)); hi=$((N-1)); best=-1
  while [ "$lo" -le "$hi" ]; do
    mid=$(( (lo+hi)/2 )); c=$(cnt "$start" "${C[$mid]}")
    if [ "$c" -le "$MAX" ]; then best=$mid; lo=$((mid+1)); else hi=$((mid-1)); fi
  done
  [ "$best" -ge 0 ] || { echo "REFUSE: a single commit after ${start:0:8} adds more than $MAX files"; exit 1; }
  end=${C[$best]}; s=$((s+1)); added=$(cnt "$start" "$end"); nc=$((best-pos))
  git diff --no-renames --name-only --diff-filter=A "$start" "$end" | while IFS= read -r p; do
    a=$(git rev-parse -q --verify "$end:$p" 2>/dev/null || echo MISSING); b=$(git rev-parse -q --verify "$H:$p" 2>/dev/null || echo MISSING)
    [ "$a" = "$b" ] || printf '%s\t%s\t%s\n' "$p" "$a" "$b"
  done > "$O/diffpaths-$s.txt"
  d=$(wc -l < "$O/diffpaths-$s.txt" | tr -d ' ')
  printf '%s\t%s\t%s\t%s\t%s\t%s\n' "$s" "${start:0:8}" "${end:0:8}" "$added" "$nc" "$d" | tee -a "$O/slices.tsv"
  start=$end; pos=$best
done
echo "slices: $s; total diffpaths: $(cat "$O"/diffpaths-*.txt | wc -l | tr -d ' ')"
