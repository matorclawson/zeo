#!/bin/bash
# delete-contained-branches-v1.sh - for the OPERATOR to run with his own GitHub login (not ZEO-LEDGER's; ZEO-LEDGER never
# deletes on a golden repo, R-36f). Deletes from rodriveracom/org-zeroemployeeorg only the branches in the manifest,
# each only if its head is still exactly the manifest's sha, so a branch that gained a commit is skipped, not lost.
# Every branch in the manifest is contained in main (merged, or every changed file identical on main), or is a
# ZEO-LEDGER integration branch superseded by #737/#738 (ZEO-LEDGER-SOW-33). Every non-merged head is also in the bundle
# /Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-ledger/branches-20260926/uncontained-branches.bundle
# (sha256 1f67ac93bfce0169fbeecd8a760f69e8dee466d6e2d20cdaf69390a94442244d).
# Never touches main, records/*, or ops. Without --run it only prints what it would do.
# Usage: bash delete-contained-branches-v1.sh [--run]
set -uo pipefail
REPO=rodriveracom/org-zeroemployeeorg
MAN=/Volumes/ZeoWork/tmp/zeo-ledger/branches/delete-manifest.tsv
LOG=/Volumes/ZeoWork/tmp/zeo-ledger/branches/delete-run-$(date -u +%Y%m%dT%H%M%SZ).tsv
RUN=${1:-}
who=$(gh api user --jq .login 2>/dev/null)
[ "$who" = rodriveracom ] || { echo "STOP: this runs as the operator (rodriveracom); gh is logged in as '${who:-nobody}'"; exit 1; }
printf 'branch\texpected\tfound\tresult\n' > "$LOG"
del=0; skip=0; gone=0
while IFS=$'\t' read -r b want reason; do
  [ "$b" = branch ] && continue
  case "$b" in main|records/*|ops) echo "REFUSE $b"; continue;; esac
  [[ "$b" =~ ^[A-Za-z0-9._/-]+$ ]] || { echo "REFUSE (name form) $b"; continue; }
  enc=$b
  found=$(gh api "repos/$REPO/git/ref/heads/$enc" --jq .object.sha 2>/dev/null)
  if [ -z "$found" ]; then r="already gone"; gone=$((gone+1))
  elif [ "$found" != "$want" ]; then r="SKIPPED: head moved"; skip=$((skip+1))
  elif [ "$RUN" = --run ]; then
    if gh api -X DELETE "repos/$REPO/git/refs/heads/$enc" >/dev/null 2>&1; then r=deleted; del=$((del+1)); else r="FAILED"; skip=$((skip+1)); fi
  else r="would delete"; fi
  printf '%s\t%s\t%s\t%s\n' "$b" "$want" "${found:--}" "$r" >> "$LOG"
done < "$MAN"
echo "deleted $del, skipped $skip, already gone $gone. Log: $LOG"
