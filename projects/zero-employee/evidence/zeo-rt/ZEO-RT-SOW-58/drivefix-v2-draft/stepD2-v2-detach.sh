#!/bin/bash
# ZEO-RT drive fix, step D-2 v2 (SOW-55; r9 s.5.1): detach the three images stored on AIPEMedia1, only when nothing
# has a file open on them. Safe to run again. Undo: D-5.
# Run on matormini, logged in as rodadmin (ssh rodadmin@mac-mini), with the elders' run line.
set -u
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
[ "$(scutil --get LocalHostName)" = Mac-mini ] || { echo "STOP: this is not matormini (Mac-mini)"; exit 1; }
[ "$(id -u)" = 0 ] || { echo "STOP: run it with sudo"; exit 1; }
[ "${SUDO_USER:-}" = rodadmin ] || { echo "STOP: run it as rodadmin with sudo, not ${SUDO_USER:-unknown}"; exit 1; }
cd /
echo "D-2 v2   host: $(scutil --get LocalHostName)   run by: $SUDO_USER   $(date -u +%FT%TZ)"
IMGS="/Volumes/ZeoCI20260914 /Volumes/ZeoNativeCI20260915 /Volumes/ZeoOrg20260920"
openers() { lsof -nP +f -- "$1" 2>/dev/null | awk 'NR>1{print $3" "$1}' | sort | uniq -c; }
for v in $IMGS; do
  if [ ! -d "$v" ]; then echo "== $v already detached"; continue; fi
  n=$(lsof -nP +f -- "$v" 2>/dev/null | awk 'NR>1' | wc -l | tr -d ' ')
  [ "$n" = 0 ] || { echo "STOP: $n files still open on $v:"; openers "$v"; exit 1; }
  hdiutil detach "$v" >/dev/null && echo "== detached $v" || { echo "STOP: hdiutil detach $v failed"; exit 1; }
done
echo "--- readback"; for v in $IMGS; do echo "  $v: $([ -d "$v" ] && echo STILL-MOUNTED || echo detached)"; done
ok=yes; for v in $IMGS; do [ -d "$v" ] && ok=no; done; [ $ok = yes ] && echo "STEP D-2 OK" || echo "STEP D-2 NOT OK"
