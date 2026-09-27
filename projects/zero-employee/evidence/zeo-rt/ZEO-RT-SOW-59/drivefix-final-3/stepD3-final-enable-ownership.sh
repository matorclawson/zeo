#!/bin/bash
# ZEO-RT drive fix, step D-3 final (SOW-55; r5 s.5.3; r9 s.5.3): turn ownership on for AIPEMedia1, only when no process
# has a file open on it, then sample the owners it now shows. Undo (r9 s.5.9's abort path):
#   diskutil disableOwnership /Volumes/AIPEMedia1   then D-5, then D-7.
# EXCLUDED (note r11 s.2.2): user:command pairs of macOS's own system accounts only, never rodbot or a stream's account,
# full names (lsof +c 0), printed below: root:mds and root:revisiond always; Spotlight's _mds_stores:mds_stores and
# _spotlight:mdworker_shared only while Spotlight is on for AIPEMedia1 (the operator kept it at D-1).
# Run on matormini, logged in as rodadmin (ssh rodadmin@mac-mini), with the elders' run line.
set -u
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
[ "$(scutil --get LocalHostName)" = Mac-mini ] || { echo "STOP: this is not matormini (Mac-mini)"; exit 1; }
[ "$(id -u)" = 0 ] || { echo "STOP: run it with sudo"; exit 1; }
[ "${SUDO_USER:-}" = rodadmin ] || { echo "STOP: run it as rodadmin with sudo, not ${SUDO_USER:-unknown}"; exit 1; }
cd /
echo "D-3 final   host: $(scutil --get LocalHostName)   run by: $SUDO_USER   $(date -u +%FT%TZ)"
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
owners() { diskutil info "$1" | awk -F': *' '/Owners:/{print $2}'; }
for v in $IMGS; do [ -d "$v" ] && { echo "STOP: $v is still mounted; run D-2 first. Nothing changed."; exit 1; }; done
n=$(counted "$AIPE" | wc -l | tr -d ' ')
[ "$n" = 0 ] || { echo "STOP: $n processes still have files open on $AIPE (count, user, command):"; counted "$AIPE" | sort | uniq -c; exit 1; }
if [ "$(owners "$AIPE")" = Enabled ]; then echo "== ownership already on"
else diskutil enableOwnership "$AIPE" && echo "== ownership turned on for $AIPE" || { echo "STOP: enableOwnership failed"; exit 1; }; fi
echo "--- readback"; echo "  owners: $(owners "$AIPE")"
echo "  owners now shown on 400 files of $AIPE/code (uid count; 501 is rodbot):"
find -x "$AIPE/code" -type f 2>/dev/null | head -400 | xargs stat -f '%u' 2>/dev/null | sort | uniq -c | sed 's/^/    /'
echo "  top: $(stat -f '%Su:%Sg %Lp' "$AIPE")"
[ "$(owners "$AIPE")" = Enabled ] && echo "STEP D-3 OK (D-4, the owner fix, follows whatever the sample shows)" || echo "STEP D-3 NOT OK"
