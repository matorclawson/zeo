#!/bin/bash
# delete-contained-branches-v4.sh - v4 over v3: a host guard runs before anything else (the operator, 2026-09-29: "add
# safeguards to first check that we are in the right host before running anything"). It stops unless all hold:
#   - the user is rodrivera, not root;
#   - the host is not matormini (Mac-mini) and not the MacBook (eng-uk-0006): this runs on the operator's iMac;
#   - SHA256SUMS next to this script verifies this script and the manifest;
#   - gh is logged in as rodriveracom.
# Otherwise as v3: for the OPERATOR, on his iMac with his own GitHub login. Deletes from rodriveracom/org-zeroemployeeorg
# only the branches in delete-manifest.tsv, each only if its head is still exactly the manifest's sha, so a branch that
# gained a commit is skipped, not lost. This manifest: the ten DuckTyper branches PR 753 landed and the merged PR 753
# branch (ZEO-LEDGER-SOW-45 and SOW-46). Never touches main or records/*. Without --run it only prints what it would do.
# Usage: bash delete-contained-branches-v4.sh [--run]
set -uo pipefail
REPO=rodriveracom/org-zeroemployeeorg
HERE=$(cd "$(dirname "$0")" && pwd)
MAN="$HERE/delete-manifest.tsv"
RUN=${1:-}
host=$(hostname); user=$(id -un)
echo "host: $host · user: $user · folder: $HERE"
[ "$(id -u)" != 0 ] || { echo "STOP: do not run this as root or with sudo"; exit 1; }
[ "$user" = rodrivera ] || { echo "STOP: this must run as rodrivera on the iMac; you are '$user'"; exit 1; }
case "$host" in
  Mac-mini*|mac-mini*|matormini*) echo "STOP: this is matormini ($host); run it on the iMac"; exit 1;;
  eng-uk-0006*) echo "STOP: this is the MacBook ($host); run it on the iMac"; exit 1;;
esac
[ -f "$MAN" ] || { echo "STOP: $MAN not found (it must sit next to this script)"; exit 1; }
[ -f "$HERE/SHA256SUMS" ] || { echo "STOP: SHA256SUMS not found next to this script"; exit 1; }
(cd "$HERE" && shasum -a 256 -c SHA256SUMS >/dev/null 2>&1) || { echo "STOP: SHA256SUMS does not verify; copy the folder again"; exit 1; }
command -v gh >/dev/null || { echo "STOP: gh is not installed"; exit 1; }
who=$(gh api user --jq .login 2>/dev/null)
[ "$who" = rodriveracom ] || { echo "STOP: gh must be logged in as rodriveracom; it is '${who:-nobody}'"; exit 1; }
echo "checks passed: iMac user, checksums, gh as rodriveracom"
LOG="$PWD/delete-run-$(date -u +%Y%m%dT%H%M%SZ).tsv"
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
  echo "  $r: $b"
done < "$MAN"
if [ "$RUN" = --run ]; then echo "deleted $del, skipped $skip, already gone $gone, of $total. Log: $LOG"
else echo "PREVIEW: would delete $would, would skip $skip, already gone $gone, of $total. Nothing was deleted. Log: $LOG"; fi
