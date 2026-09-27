#!/bin/bash
# ZEO-RT drive fix, step D-2 final (SOW-55; r9 s.5.1; note r11 s.2.3): detach the three images stored on AIPEMedia1,
# only when no process outside EXCLUDED (user:command pairs of macOS's own system accounts, printed) has a file open
# on them. Safe to run again. Undo: D-5.
# Run on matormini, logged in as rodadmin (ssh rodadmin@mac-mini), with the elders' run line.
set -u
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
[ "$(scutil --get LocalHostName)" = Mac-mini ] || { echo "STOP: this is not matormini (Mac-mini)"; exit 1; }
[ "$(id -u)" = 0 ] || { echo "STOP: run it with sudo"; exit 1; }
[ "${SUDO_USER:-}" = rodadmin ] || { echo "STOP: run it as rodadmin with sudo, not ${SUDO_USER:-unknown}"; exit 1; }
cd /
echo "D-2 final   host: $(scutil --get LocalHostName)   run by: $SUDO_USER   $(date -u +%FT%TZ)"
IMGS="/Volumes/ZeoCI20260914 /Volumes/ZeoNativeCI20260915 /Volumes/ZeoOrg20260920"
AIPE=/Volumes/AIPEMedia1
spotlight_on() { mdutil -s "$AIPE" 2>/dev/null | grep -q 'Indexing enabled'; }
excluded() { e="root:mds root:revisiond"; spotlight_on && e="$e _mds_stores:mds_stores _spotlight:mdworker_shared"; echo "$e"; }
# One line per process with files open on $1: "user command", full names, minus EXCLUDED.
counted() {
  lsof -nP +c 0 -F pcL +f -- "$1" 2>/dev/null | awk -v ex=" $(excluded) " '
    function out() { if (c != "" && index(ex, " " u ":" c " ") == 0) print u " " c; c = ""; u = "" }
    /^p/ { out() } /^c/ { c = substr($0, 2) } /^L/ { u = substr($0, 2) } END { out() }'
}
echo "  open-file gates exclude: $(excluded)"
for v in $IMGS; do
  if [ ! -d "$v" ]; then echo "== $v already detached"; continue; fi
  n=$(counted "$v" | wc -l | tr -d ' ')
  [ "$n" = 0 ] || { echo "STOP: $n processes still have files open on $v (count, user, command):"; counted "$v" | sort | uniq -c; exit 1; }
  hdiutil detach "$v" >/dev/null && echo "== detached $v" || { echo "STOP: hdiutil detach $v failed"; exit 1; }
done
echo "--- readback"; for v in $IMGS; do echo "  $v: $([ -d "$v" ] && echo STILL-MOUNTED || echo detached)"; done
ok=yes; for v in $IMGS; do [ -d "$v" ] && ok=no; done; [ $ok = yes ] && echo "STEP D-2 OK" || echo "STEP D-2 NOT OK"
