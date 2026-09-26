#!/bin/bash
# ZEO-RT drive fix, step D-1 v2 (SOW-55; elders' ruling r9 s.5): pause CI. deploy-watch is frozen first (R-31b FREEZE
# file). Then supervise, so it restarts nothing, the servers and the controller, the two workers, and the three CI
# VMs on the images, as rodbot. Before booting a job out it records the job's plist path, read from launchctl, in a
# root-only file; D-7 starts each job from that path (r9 s.5.3).
# Run only after every seat has paused, the panes have left AIPEMedia1 (r9 s.5.5), and DuckTyper has agreed (R-9).
# Run on matormini, logged in as rodadmin (ssh rodadmin@mac-mini), with the elders' run line.
set -u
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
[ "$(scutil --get LocalHostName)" = Mac-mini ] || { echo "STOP: this is not matormini (Mac-mini)"; exit 1; }
[ "$(id -u)" = 0 ] || { echo "STOP: run it with sudo"; exit 1; }
[ "${SUDO_USER:-}" = rodadmin ] || { echo "STOP: run it as rodadmin with sudo, not ${SUDO_USER:-unknown}"; exit 1; }
cd /
echo "D-1 v2   host: $(scutil --get LocalHostName)   run by: $SUDO_USER   $(date -u +%FT%TZ)"
IMGS="/Volumes/ZeoCI20260914 /Volumes/ZeoNativeCI20260915 /Volumes/ZeoOrg20260920"
AIPE=/Volumes/AIPEMedia1
JOBS="org.zeroemployee.zeo.ci.supervise.20260923 org.zeroemployee.zeo.ci.server.orgrepo.20260923 org.zeroemployee.zeo.ci.server.ducktyper.20260919 org.zeroemployee.zeo.ci.controller.org.20260920 org.zeroemployee.zeo.ci.worker.org.20260920.v3 org.zeroemployee.zeo.ci.worker.ducktyper.20260919"
VMS="/Volumes/ZeoCI20260914/runtime-ci/colima:wp-control /Volumes/ZeoCI20260914/runtime-ci/colima:wp-linux-canary /Volumes/ZeoOrg20260920/runtime-ci/colima:wp-linux-org"
RECORD=/private/var/root/zeo-drivefix-jobs.txt
F=/Users/rodbot/.local/share/zeo/self-deploy-20260923/state/FREEZE
asR() { ( cd /private/tmp && sudo -u rodbot -H /usr/bin/env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin:/opt/homebrew/bin HOME=/Users/rodbot "$@" ); }
seats_pgrep() { pgrep -u rodbot -x claude | wc -l | tr -d ' '; }
seats_exe() { lsof -nP -u rodbot -a -d txt -Fpn 2>/dev/null | awk '/^p/{p=substr($0,2)} /^n\/Users\/rodbot\/\.local\/share\/claude\/versions\//{print p}' | sort -u | while read -r p; do [ "$(ps -o comm= -p "$p" 2>/dev/null)" = claude ] && echo "$p"; done | wc -l | tr -d ' '; }

read -r -p "Has DuckTyper agreed to pause its CI for about an hour? Type yes: " A </dev/tty; [ "$A" = yes ] || { echo "STOP: nothing changed."; exit 1; }
a=$(seats_pgrep); c=$(seats_exe)
[ "$a" = 0 ] && [ "$c" = 0 ] || { echo "STOP: Claude seats still running as rodbot (pgrep $a, by executable $c); pause them first. Nothing changed."; exit 1; }
g=$(pgrep -u rodbot -f 'colima --profile zeoci ssh|limactl shell colima-zeoci' | wc -l | tr -d ' ')
[ "$g" = 0 ] || { echo "STOP: a local CI gate is running (colima-zeoci, $g processes); wait for it to end. Nothing changed."; exit 1; }

[ -e "$F" ] || { asR /usr/bin/touch "$F" && echo "== deploy-watch frozen ($F)"; }
[ -e "$F" ] || { echo "STOP: could not freeze deploy-watch; nothing else changed."; exit 1; }
umask 077; : > "$RECORD.new"
for l in $JOBS; do
  p=$(launchctl print "gui/501/$l" 2>/dev/null | awk -F' = ' '/^\tpath = /{print $2}')
  [ -n "$p" ] && echo "$l $p" >> "$RECORD.new"
done
[ -s "$RECORD.new" ] && mv "$RECORD.new" "$RECORD" && echo "== job paths recorded in $RECORD ($(wc -l < "$RECORD" | tr -d ' ') jobs)"
for l in $JOBS; do
  if launchctl print "gui/501/$l" >/dev/null 2>&1; then launchctl bootout "gui/501/$l" && echo "== stopped $l"; else echo "== $l not running"; fi
done
for pv in $VMS; do
  h=${pv%%:*}; p=${pv##*:}
  asR env COLIMA_HOME="$h" colima stop -p "$p" >/dev/null 2>&1 && echo "== stopped VM $p" || echo "== VM $p: stop failed or already stopped"
done

echo "--- readback (paste all of this back to ZEO-RT)"
echo "  FREEZE: $([ -e "$F" ] && echo present || echo MISSING)"
echo "  recorded job paths:"; sed 's/^/    /' "$RECORD" 2>/dev/null
for l in $JOBS org.zeroemployee.zeo.ci.deploy.watch.20260923; do echo "  $l: $(launchctl print "gui/501/$l" >/dev/null 2>&1 && echo loaded || echo stopped)"; done
for h in /Volumes/ZeoCI20260914/runtime-ci/colima /Volumes/ZeoOrg20260920/runtime-ci/colima; do asR env COLIMA_HOME="$h" colima list 2>&1 | tail -n +2 | awk '{print "  VM "$1": "$2}'; done
for v in $IMGS; do echo "  open on $v: $(lsof -nP +f -- "$v" 2>/dev/null | awk 'NR>1' | wc -l | tr -d ' ') files"; done
echo "  still open on $AIPE (count, user, command; D-3 needs none):"
lsof -nP +f -- "$AIPE" 2>/dev/null | awk 'NR>1{print $3" "$1}' | sort | uniq -c | sed 's/^/    /'
bad=0; [ -e "$F" ] || bad=1; [ -s "$RECORD" ] || bad=1
for l in $JOBS; do launchctl print "gui/501/$l" >/dev/null 2>&1 && bad=1; done
for v in $IMGS; do [ "$(lsof -nP +f -- "$v" 2>/dev/null | awk 'NR>1' | wc -l | tr -d ' ')" = 0 ] || bad=1; done
[ $bad = 0 ] && echo "STEP D-1 OK" || echo "STEP D-1 NOT OK"
