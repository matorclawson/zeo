#!/bin/bash
# delete-contained-branches-v3.sh - (v3: the second list, per elders r8: ops may be on it now, since Q-B1 is met; main and records/* are still refused; the count comes from the list.) For the OPERATOR, on his own machine with his own GitHub login (rodriveracom).
# v2 over v1: portable. It reads delete-manifest.tsv from the folder it sits in and writes its log into the current
# folder, so it runs on the iMac after an scp from matormini. It needs only gh (no jq, no ZeoWork paths).
# Deletes from rodriveracom/org-zeroemployeeorg only the branches in the manifest, each only if its head is still
# exactly the manifest's sha, so a branch that gained a commit is skipped, not lost. Every branch in the manifest is
# contained in main, or is a ZEO-LEDGER integration branch that #737 and #738 superseded (ZEO-LEDGER-SOW-33). Every
# non-merged head is also in the bundle on matormini:
# /Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-ledger/branches-20260926/uncontained-branches.bundle (sha256 1f67ac93...).
# Never touches main or records/*. Without --run it only prints what it would do.
# Usage: bash delete-contained-branches-v3.sh [--run]
set -uo pipefail
REPO=rodriveracom/org-zeroemployeeorg
HERE=$(cd "$(dirname "$0")" && pwd)
MAN="$HERE/delete-manifest.tsv"
[ -f "$MAN" ] || { echo "STOP: $MAN not found (it must sit next to this script)"; exit 1; }
LOG="$PWD/delete-run-$(date -u +%Y%m%dT%H%M%SZ).tsv"
RUN=${1:-}
command -v gh >/dev/null || { echo "STOP: gh is not installed"; exit 1; }
who=$(gh api user --jq .login 2>/dev/null)
[ "$who" = rodriveracom ] || { echo "STOP: this must run as rodriveracom; gh is logged in as '${who:-nobody}'"; exit 1; }
printf 'branch\texpected\tfound\tresult\n' > "$LOG"
total=$(($(wc -l < "$MAN") - 1))
del=0; would=0; skip=0; gone=0; n=0
while IFS=$'\t' read -r b want reason; do
  [ "$b" = branch ] && continue
  n=$((n+1))
  case "$b" in main|records/*) echo "REFUSE $b"; continue;; esac
  [[ "$b" =~ ^[A-Za-z0-9._/-]+$ ]] || { echo "REFUSE (name form) $b"; continue; }
  found=$(gh api "repos/$REPO/git/ref/heads/$b" --jq .object.sha 2>/dev/null)
  if [ -z "$found" ]; then r="already gone"; gone=$((gone+1))
  elif [ "$found" != "$want" ]; then r="SKIPPED: head moved"; skip=$((skip+1))
  elif [ "$RUN" = --run ]; then
    if gh api -X DELETE "repos/$REPO/git/refs/heads/$b" >/dev/null 2>&1; then r=deleted; del=$((del+1)); else r=FAILED; skip=$((skip+1)); fi
  else r="would delete"; would=$((would+1)); fi
  printf '%s\t%s\t%s\t%s\n' "$b" "$want" "${found:--}" "$r" >> "$LOG"
  [ $((n % 50)) = 0 ] && echo "  ... $n of $total checked"
done < "$MAN"
if [ "$RUN" = --run ]; then echo "deleted $del, skipped $skip, already gone $gone. Log: $LOG"
else echo "PREVIEW: would delete $would, would skip $skip, already gone $gone. Nothing was deleted. Log: $LOG"; fi
