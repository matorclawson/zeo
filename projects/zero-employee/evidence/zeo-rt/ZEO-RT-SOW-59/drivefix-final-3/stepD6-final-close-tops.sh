#!/bin/bash
# ZEO-RT drive fix, step D-6 final (SOW-55; r5 s.5; r9 s.5.4): close the top folder of every external volume to other
# accounts: rodbot:staff 750. Nothing running as rodbot changes; zeo-gateway and zeo-runtime (not in staff) lose all
# access. D-0 v2 showed which volumes honour ownership; D-6 only works on those, so it checks each first.
# Undo: chmod 755 on each top folder.
# Run on matormini, logged in as rodadmin (ssh rodadmin@mac-mini), with the elders' run line.
set -u
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
[ "$(scutil --get LocalHostName)" = Mac-mini ] || { echo "STOP: this is not matormini (Mac-mini)"; exit 1; }
[ "$(id -u)" = 0 ] || { echo "STOP: run it with sudo"; exit 1; }
[ "${SUDO_USER:-}" = rodadmin ] || { echo "STOP: run it as rodadmin with sudo, not ${SUDO_USER:-unknown}"; exit 1; }
cd /
echo "D-6 final   host: $(scutil --get LocalHostName)   run by: $SUDO_USER   $(date -u +%FT%TZ)"
TOPS="/Volumes/AIPEMedia1 /Volumes/ZeoCI20260914 /Volumes/ZeoNativeCI20260915 /Volumes/ZeoOrg20260920 /Volumes/ZeoWork"
owners() { diskutil info "$1" 2>/dev/null | awk -F': *' '/Owners:/{print $2}'; }
for t in $TOPS; do
  [ -d "$t" ] || { echo "STOP: $t is not mounted. Nothing changed."; exit 1; }
  [ "$(owners "$t")" = Enabled ] || { echo "STOP: $t ignores ownership (Owners: $(owners "$t")); a closed top folder would mean nothing there. Nothing changed. Tell ZEO-RT."; exit 1; }
done
for t in $TOPS; do chown rodbot:staff "$t" && chmod 750 "$t" && echo "== $t: $(stat -f '%Su:%Sg %Lp' "$t")"; done
echo "--- readback"
ok=yes; for t in $TOPS; do s=$(stat -f '%Su:%Sg %Lp' "$t"); echo "  $t: $s, owners $(owners "$t")"; [ "$s" = "rodbot:staff 750" ] || ok=no; done
[ $ok = yes ] && echo "STEP D-6 OK" || echo "STEP D-6 NOT OK"
