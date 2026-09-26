#!/bin/bash
# branch-inventory-v1.sh - every branch of rodriveracom/org-zeroemployeeorg against main (the operator's direction of
# 2026-09-26: everything in main, and only main on the remote). Read-only, through gh-ledger-v6 and local objects.
# For each branch: head, ahead/behind from the compare API (retried; a real "no common ancestor" is told apart from
# other errors), and, where the head is local, whether every file the branch changed since its merge base already has
# the same content on main at the same path ("content-in-main"), so a branch can be judged contained even when its
# commits are not ancestors of main. Output: inventory.tsv.
set -uo pipefail
G="bash /Volumes/ZeoWork/tmp/zeo-ledger/gh-ledger-v6.sh"; R=repos/rodriveracom/org-zeroemployeeorg
GD=/Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate; D=/Volumes/ZeoWork/tmp/zeo-ledger/branches; cd "$D"
M=$($G api "$R/git/ref/heads/main" --jq .object.sha); echo "main $M" > main.txt
: > all-branches.tsv
for p in $(seq 1 50); do
  $G api "$R/branches?per_page=100&page=$p" --jq '.[] | "\(.name)\t\(.commit.sha)"' > pg.tsv || { echo "STOP: branches page $p"; exit 1; }
  cat pg.tsv >> all-branches.tsv; [ "$(wc -l < pg.tsv)" -lt 100 ] && break
done
echo "branches: $(wc -l < all-branches.tsv | tr -d ' ')"
printf 'branch\thead\tahead\tbehind\tcompare\thead_local\tchanged_files\tfiles_not_in_main\tverdict\n' > inventory.tsv
while IFS=$'\t' read -r b h; do
  [ "$b" = main ] && continue
  cmp=""; for t in 1 2 3; do
    out=$($G api "$R/compare/main...$b" --jq '"\(.ahead_by)\t\(.behind_by)\t\(.status)"' 2>"$D/err.txt") && { cmp=$out; break; }
    grep -q 'No common ancestor' "$D/err.txt" && { cmp=$'-\t-\tno-common-ancestor'; break; }
    sleep $((t*5))
  done
  [ -n "$cmp" ] || cmp=$'-\t-\tERROR'
  loc=$(git -C "$GD" cat-file -t "$h" 2>/dev/null || echo missing)
  ch="-"; nim="-"
  if [ "$loc" = commit ]; then
    base=$(git -C "$GD" merge-base "$M" "$h" 2>/dev/null || true)
    if [ -n "$base" ]; then
      git -C "$GD" diff --no-renames --name-status "$base" "$h" > "$D/d.tsv"
      ch=$(wc -l < "$D/d.tsv" | tr -d ' '); nim=0
      while IFS=$'\t' read -r st p; do
        if [ "$st" = D ]; then git -C "$GD" cat-file -e "$M:$p" 2>/dev/null && nim=$((nim+1))
        else [ "$(git -C "$GD" rev-parse -q --verify "$h:$p" 2>/dev/null)" = "$(git -C "$GD" rev-parse -q --verify "$M:$p" 2>/dev/null)" ] || nim=$((nim+1)); fi
      done < "$D/d.tsv"
    else
      ch=$(git -C "$GD" ls-tree -r --name-only "$h" | wc -l | tr -d ' '); nim=0
      while read -r p; do [ "$(git -C "$GD" rev-parse -q --verify "$h:$p")" = "$(git -C "$GD" rev-parse -q --verify "$M:$p" 2>/dev/null)" ] || nim=$((nim+1)); done < <(git -C "$GD" ls-tree -r --name-only "$h")
    fi
  fi
  a=$(cut -f1 <<<"$cmp")
  if [ "$a" = 0 ]; then v=merged
  elif [ "$nim" = 0 ]; then v=content-in-main
  elif [ "$loc" != commit ]; then v=unknown-head-not-local
  else v=has-content-not-in-main; fi
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$b" "${h:0:12}" "$cmp" "$loc" "$ch" "$nim" "$v" >> inventory.tsv
done < all-branches.tsv
cut -f9 inventory.tsv | tail -n +2 | sort | uniq -c
