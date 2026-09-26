#!/bin/bash
# ZEO-RT drive fix, step D-7 final (SOW-55; elders' ruling r9 s.5.3, s.5.7): bring CI back.
# 1. The three CI VMs, started as rodbot with `colima start -p`, from /private/tmp: how they were started by hand
#    (D-0 v2 showed each host agent's parent is launchd, and no launch job names colima).
# 2. The six CI jobs, each from the plist path D-1 v2 read from launchctl and recorded, never from an assumed path.
# 3. Woodpecker must answer 204 locally AND through the Funnel.
# 4. deploy-watch's freeze is lifted LAST, and only if every job runs and both answers are 204. Otherwise it stays
#    frozen and ZEO-RT is told.
# Safe to run again. Also the last step of r9 s.5.9's abort path.
# Run on matormini, logged in as rodadmin (ssh rodadmin@mac-mini), with the elders' run line.
set -u
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
[ "$(scutil --get LocalHostName)" = Mac-mini ] || { echo "STOP: this is not matormini (Mac-mini)"; exit 1; }
[ "$(id -u)" = 0 ] || { echo "STOP: run it with sudo"; exit 1; }
[ "${SUDO_USER:-}" = rodadmin ] || { echo "STOP: run it as rodadmin with sudo, not ${SUDO_USER:-unknown}"; exit 1; }
cd /
echo "D-7 final   host: $(scutil --get LocalHostName)   run by: $SUDO_USER   $(date -u +%FT%TZ)"
JOBS="org.zeroemployee.zeo.ci.worker.org.20260920.v3 org.zeroemployee.zeo.ci.worker.ducktyper.20260919 org.zeroemployee.zeo.ci.server.orgrepo.20260923 org.zeroemployee.zeo.ci.server.ducktyper.20260919 org.zeroemployee.zeo.ci.controller.org.20260920 org.zeroemployee.zeo.ci.supervise.20260923"
VMS="/Volumes/ZeoCI20260914/runtime-ci/colima:wp-control /Volumes/ZeoCI20260914/runtime-ci/colima:wp-linux-canary /Volumes/ZeoOrg20260920/runtime-ci/colima:wp-linux-org"
RECORD=/private/var/root/zeo-drivefix-jobs.txt
F=/Users/rodbot/.local/share/zeo/self-deploy-20260923/state/FREEZE
ARCH=/Users/rodbot/.local/share/zeo/self-deploy-20260923/state/freeze-archive
LOCAL=http://127.0.0.1:48000/healthz
FUNNEL=https://mac-mini.tail29b7b0.ts.net:8443/healthz
asR() { ( cd /private/tmp && sudo -u rodbot -H /usr/bin/env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin:/opt/homebrew/bin HOME=/Users/rodbot "$@" ); }
state() { launchctl print "gui/501/$1" 2>/dev/null | awk -F' = ' '/^\tstate = /{print $2}'; }
code() { curl -s -m 8 -o /dev/null -w '%{http_code}' "$1"; }
[ -s "$RECORD" ] || { echo "STOP: no recorded job paths ($RECORD); D-1 v2 did not record them. Nothing changed. Tell ZEO-RT."; exit 1; }

for pv in $VMS; do
  h=${pv%%:*}; p=${pv##*:}
  asR env COLIMA_HOME="$h" colima start -p "$p" >/dev/null 2>&1 && echo "== started VM $p" || { echo "STOP: VM $p did not start; CI stays stopped and deploy-watch frozen. Tell ZEO-RT."; exit 1; }
done
for l in $JOBS; do
  if launchctl print "gui/501/$l" >/dev/null 2>&1; then echo "== $l already loaded"; continue; fi
  p=$(awk -v l="$l" '$1==l{print $2}' "$RECORD")
  [ -n "$p" ] && [ -f "$p" ] || { echo "== $l: NO recorded plist (${p:-none}); not started"; continue; }
  launchctl bootstrap gui/501 "$p" && echo "== started $l from $p" || echo "== $l: bootstrap from $p FAILED"
done
for i in $(seq 1 60); do [ "$(code "$LOCAL")" = 204 ] && break; sleep 5; done

echo "--- readback (paste all of this back to ZEO-RT)"
ok=yes
for l in $JOBS org.zeroemployee.zeo.ci.deploy.watch.20260923; do s=$(state "$l"); echo "  $l: ${s:-not loaded}"; [ "$s" = running ] || ok=no; done
for h in /Volumes/ZeoCI20260914/runtime-ci/colima /Volumes/ZeoOrg20260920/runtime-ci/colima; do asR env COLIMA_HOME="$h" colima list 2>&1 | tail -n +2 | awk '{print "  VM "$1": "$2}'; done
l=$(code "$LOCAL"); f=$(code "$FUNNEL")
echo "  Woodpecker healthz: local $l, through the Funnel $f (both 204 before the fix)"
[ "$l" = 204 ] && [ "$f" = 204 ] || ok=no
if [ $ok = yes ]; then
  if [ -e "$F" ]; then asR /bin/mv "$F" "$ARCH/FREEZE-drivefix-$(date -u +%Y%m%dT%H%M%SZ)" && echo "== deploy-watch unfrozen, last (FREEZE archived in $ARCH)"; fi
else
  echo "== deploy-watch STAYS FROZEN: not every job runs, or Woodpecker did not answer 204 twice. Tell ZEO-RT."
fi
echo "  FREEZE: $([ -e "$F" ] && echo still-there || echo lifted)"
[ $ok = yes ] && [ ! -e "$F" ] && echo "STEP D-7 OK" || echo "STEP D-7 NOT OK"
