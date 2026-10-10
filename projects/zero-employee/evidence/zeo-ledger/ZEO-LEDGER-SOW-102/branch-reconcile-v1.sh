#!/bin/bash
# branch-reconcile-v1.sh <bare repo> - read-only: for every branch but main, is it in main, and which of its changes
# are not already in main byte for byte.
M=$1; main=$(git -C "$M" rev-parse main)
echo "main $main"
for b in $(git -C "$M" for-each-ref --format='%(refname:short)' refs/heads | grep -vx main); do
  tip=$(git -C "$M" rev-parse "$b"); mb=$(git -C "$M" merge-base "$tip" "$main")
  ahead=$(git -C "$M" rev-list --count "$main..$tip"); behind=$(git -C "$M" rev-list --count "$tip..$main")
  subj=$(git -C "$M" log -1 --format=%s "$tip" | cut -c1-70)
  if git -C "$M" merge-base --is-ancestor "$tip" "$main"; then
    echo "== $b ${tip:0:8}: IN MAIN (ancestor), behind $behind | $subj"; continue
  fi
  same=0; uniq=0; gone=0; list=""
  while IFS=$'\t' read -r st p p2; do
    [ -n "$p2" ] && p=$p2
    bb=$(git -C "$M" rev-parse -q --verify "$tip:$p" 2>/dev/null); mm=$(git -C "$M" rev-parse -q --verify "$main:$p" 2>/dev/null)
    if [ -z "$bb" ]; then gone=$((gone+1))            # deleted on the branch
    elif [ "$bb" = "$mm" ]; then same=$((same+1))     # identical in main
    else uniq=$((uniq+1)); list+="      ${st:0:1} $p"$'\n'; fi
  done < <(git -C "$M" diff --name-status -M "$mb" "$tip")
  echo "== $b ${tip:0:8}: ahead $ahead, behind $behind; changed files identical in main $same, unique $uniq, deleted on branch $gone | $subj"
  printf '%s' "$list" | head -12
  [ "$uniq" -gt 12 ] && echo "      ... $((uniq-12)) more"
done
