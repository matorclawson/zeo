#!/bin/bash
# ZEO-RT drive fix, step D-5 final (SOW-55; r9 s.5.1): re-attach the three images, as rodbot, who mounted them before;
# then turn ownership on for ZeoOrg20260920 (the one that ignored it) and give its ~50 files to rodbot:staff.
# Safe to run again. Also the second step of r9 s.5.9's abort path.
# Run on matormini, logged in as rodadmin (ssh rodadmin@mac-mini), with the elders' run line.
set -u
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
[ "$(scutil --get LocalHostName)" = Mac-mini ] || { echo "STOP: this is not matormini (Mac-mini)"; exit 1; }
[ "$(id -u)" = 0 ] || { echo "STOP: run it with sudo"; exit 1; }
[ "${SUDO_USER:-}" = rodadmin ] || { echo "STOP: run it as rodadmin with sudo, not ${SUDO_USER:-unknown}"; exit 1; }
cd /
echo "D-5 final   host: $(scutil --get LocalHostName)   run by: $SUDO_USER   $(date -u +%FT%TZ)"
IMGS="/Volumes/ZeoCI20260914 /Volumes/ZeoNativeCI20260915 /Volumes/ZeoOrg20260920"
BUNDLES="/Volumes/AIPEMedia1/zeo-ci-private-20260914-v1.sparsebundle /Volumes/AIPEMedia1/zeo-native-ci-20260915-v1/native-ci.sparsebundle /Volumes/AIPEMedia1/zeo-org-20260920/venue.sparsebundle"
asR() { ( cd /private/tmp && sudo -u rodbot -H /usr/bin/env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin:/opt/homebrew/bin HOME=/Users/rodbot "$@" ); }
owners() { diskutil info "$1" 2>/dev/null | awk -F': *' '/Owners:/{print $2}'; }
for b in $BUNDLES; do
  [ -e "$b" ] || { echo "STOP: $b not found"; exit 1; }
  if hdiutil info | grep -qF "image-path      : $b"; then echo "== already attached: $b"
  else asR hdiutil attach "$b" >/dev/null && echo "== attached $b" || { echo "STOP: could not attach $b"; exit 1; }; fi
done
Z=/Volumes/ZeoOrg20260920
[ -d "$Z" ] || { echo "STOP: $Z did not mount"; exit 1; }
[ "$(owners "$Z")" = Enabled ] || diskutil enableOwnership "$Z"
chown -R -h rodbot:staff "$Z"
echo "--- readback"
for v in $IMGS; do printf '  %-30s mounted=%s owners=%s\n' "$v" "$([ -d "$v" ] && echo yes || echo NO)" "$(owners "$v")"; done
left=$(find -x "$Z" \( ! -user rodbot -o ! -group staff \) -print 2>/dev/null | head -5); echo "  $Z not rodbot:staff: ${left:-none}"
ok=yes; for v in $IMGS; do [ -d "$v" ] || ok=no; [ "$(owners "$v")" = Enabled ] || ok=no; done; [ -z "$left" ] || ok=no
[ $ok = yes ] && echo "STEP D-5 OK" || echo "STEP D-5 NOT OK"
