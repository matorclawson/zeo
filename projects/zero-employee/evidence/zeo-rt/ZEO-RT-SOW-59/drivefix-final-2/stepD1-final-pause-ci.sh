#!/bin/bash
# ZEO-RT drive fix, step D-1 final (SOW-55; elders' ruling r9 s.5; note r11 s.2): pause CI.
# 1. Spotlight on AIPEMedia1: off, with its undo printed, unless the operator types keep (R-40 s.5, r11 s.2.1).
# 2. deploy-watch is frozen (R-31b FREEZE file). Each CI job's plist path, read from launchctl, is recorded in a
#    root-only file; D-7 starts each job from that path.
# 3. supervise first (so it restarts nothing), the servers and the controller, the two workers; then the three CI VMs on
#    the images, as rodbot.
# Open-file gates count processes by full name (lsof +c 0), minus EXCLUDED: user:command pairs of macOS's own system
# accounts only, never rodbot or a stream's account (r11 s.2.2). Spotlight's two pairs are excluded only while
# Spotlight is on for AIPEMedia1, that is only if the operator kept it.
# Run only after every seat has paused, the panes have left AIPEMedia1 (r9 s.5.5), and DuckTyper has agreed (R-9).
# Run on matormini, logged in as rodadmin (ssh rodadmin@mac-mini), with the elders' run line.
set -u
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
[ "$(scutil --get LocalHostName)" = Mac-mini ] || { echo "STOP: this is not matormini (Mac-mini)"; exit 1; }
[ "$(id -u)" = 0 ] || { echo "STOP: run it with sudo"; exit 1; }
[ "${SUDO_USER:-}" = rodadmin ] || { echo "STOP: run it as rodadmin with sudo, not ${SUDO_USER:-unknown}"; exit 1; }
cd /
echo "D-1 final   host: $(scutil --get LocalHostName)   run by: $SUDO_USER   $(date -u +%FT%TZ)"
IMGS="/Volumes/ZeoCI20260914 /Volumes/ZeoNativeCI20260915 /Volumes/ZeoOrg20260920"
AIPE=/Volumes/AIPEMedia1
JOBS="org.zeroemployee.zeo.ci.supervise.20260923 org.zeroemployee.zeo.ci.server.orgrepo.20260923 org.zeroemployee.zeo.ci.server.ducktyper.20260919 org.zeroemployee.zeo.ci.controller.org.20260920 org.zeroemployee.zeo.ci.worker.org.20260920.v3 org.zeroemployee.zeo.ci.worker.ducktyper.20260919"
VMS="/Volumes/ZeoCI20260914/runtime-ci/colima:wp-control /Volumes/ZeoCI20260914/runtime-ci/colima:wp-linux-canary /Volumes/ZeoOrg20260920/runtime-ci/colima:wp-linux-org"
RECORD=/private/var/root/zeo-drivefix-jobs.txt
F=/Users/rodbot/.local/share/zeo/self-deploy-20260923/state/FREEZE
asR() { ( cd /private/tmp && sudo -u rodbot -H /usr/bin/env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin:/opt/homebrew/bin HOME=/Users/rodbot "$@" ); }
spotlight_on() { mdutil -s "$AIPE" 2>/dev/null | grep -q 'Indexing enabled'; }
excluded() { e="root:mds root:revisiond"; spotlight_on && e="$e _mds_stores:mds_stores _spotlight:mdworker_shared"; echo "$e"; }
# One line per process with files open on $1: "user command", full names, minus EXCLUDED.
counted() {
  lsof -nP +c 0 -F pcL +f -- "$1" 2>/dev/null | awk -v ex=" $(excluded) " '
    function out() { if (c != "" && index(ex, " " u ":" c " ") == 0) print u " " c; c = ""; u = "" }
    /^p/ { out() } /^c/ { c = substr($0, 2) } /^L/ { u = substr($0, 2) } END { out() }'
}
# The Funnel, read from OUTSIDE the tailnet (elders' note r12 s.1, r13 s.3): resolve the name through public DNS and ask
# /healthz at every public relay address with curl --resolve, which goes out through the internet as GitHub does.
FHOST=mac-mini.tail29b7b0.ts.net; FPORT=8443
FREC=/private/var/root/zeo-drivefix-funnel-before.txt
funnel_check() {
  ips=$(dig +short @1.1.1.1 "$FHOST" A 2>/dev/null | grep -E '^[0-9]+(\.[0-9]+){3}$')
  [ -n "$ips" ] || ips=$(dig +short @8.8.8.8 "$FHOST" A 2>/dev/null | grep -E '^[0-9]+(\.[0-9]+){3}$')
  fn=0; fbad=0
  for ip in $ips; do
    c=$(curl -s -m 10 -o /dev/null -w '%{http_code}' --resolve "$FHOST:$FPORT:$ip" "https://$FHOST:$FPORT/healthz")
    echo "    relay $ip: $c"; fn=$((fn+1)); [ "$c" = 204 ] || fbad=1
  done
  [ "$fn" -gt 0 ] || echo "    no public address for $FHOST"
  [ "$fn" -gt 0 ] && [ "$fbad" = 0 ]
}
seats_pgrep() { pgrep -u rodbot -x claude | wc -l | tr -d ' '; }
seats_exe() { lsof -nP -u rodbot -a -d txt -Fpn 2>/dev/null | awk '/^p/{p=substr($0,2)} /^n\/Users\/rodbot\/\.local\/share\/claude\/versions\//{print p}' | sort -u | while read -r p; do [ "$(ps -o comm= -p "$p" 2>/dev/null)" = claude ] && echo "$p"; done | wc -l | tr -d ' '; }

read -r -p "Has DuckTyper agreed to pause its CI for about an hour? Type yes: " A </dev/tty; [ "$A" = yes ] || { echo "STOP: nothing changed."; exit 1; }
a=$(seats_pgrep); c=$(seats_exe)
[ "$a" = 0 ] && [ "$c" = 0 ] || { echo "STOP: Claude seats still running as rodbot (pgrep $a, by executable $c); pause them first. Nothing changed."; exit 1; }
g=$(pgrep -u rodbot -f 'colima --profile zeoci ssh|limactl shell colima-zeoci' | wc -l | tr -d ' ')
[ "$g" = 0 ] || { echo "STOP: a local CI gate is running (colima-zeoci, $g processes); wait for it to end. Nothing changed."; exit 1; }

echo "== early warning (does not stop D-1; these must end at the pause, or D-3 stops):"
echo "   rodbot's processes with files on $AIPE:"; counted "$AIPE" | awk '$1=="rodbot"' | sort | uniq -c | sed 's/^/     /'
echo "   zeo-darwin processes with a file on the CI images (they should end with the workers):"
for v in $IMGS; do lsof -nP +c 0 +f -- "$v" 2>/dev/null | awk 'NR>1 && $1 ~ /^zeo-darwin/{print "     "$2" "$1" '"$v"'"}'; done | sort -u

read -r -p "Spotlight on $AIPE: type off (recommended, R-40 s.5) or keep: " S </dev/tty
case "$S" in
  off)
    if spotlight_on; then mdutil -i off "$AIPE" >/dev/null && echo "== Spotlight turned off on $AIPE. Undo: mdutil -i on $AIPE" || { echo "STOP: mdutil -i off failed; nothing else changed."; exit 1; }
    else echo "== Spotlight was already off on $AIPE"; fi
    for i in $(seq 1 24); do
      n=$(lsof -nP +c 0 -F L +f -- "$AIPE" 2>/dev/null | grep -cE '^L(_mds_stores|_spotlight)$')
      [ "$n" = 0 ] && break; sleep 5
    done
    echo "   Spotlight's processes with files on $AIPE now: $n (0 is wanted; D-3 counts any that remain)";;
  keep) echo "== Spotlight kept on $AIPE; its two processes are excluded by name: $(excluded)";;
  *) echo "STOP: type off or keep. Nothing changed."; exit 1;;
esac
echo "   open-file gates exclude: $(excluded)"

echo "== the Funnel before the fix, from outside the tailnet (recorded for D-7 and D-8):"
if funnel_check; then fb=up; else fb=down; fi
umask 077; echo "$fb $(date -u +%FT%TZ)" > "$FREC"; echo "   Funnel before the fix: $fb"
[ -e "$F" ] || { asR /usr/bin/touch "$F" && echo "== deploy-watch frozen ($F)"; }
[ -e "$F" ] || { echo "STOP: could not freeze deploy-watch; only the Spotlight step changed."; exit 1; }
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
echo "  Spotlight on $AIPE: $(mdutil -s "$AIPE" 2>/dev/null | tail -1 | tr -s ' \t' ' ')"
echo "  open-file gates exclude: $(excluded)"
echo "  FREEZE: $([ -e "$F" ] && echo present || echo MISSING)"
echo "  recorded job paths:"; sed 's/^/    /' "$RECORD" 2>/dev/null
for l in $JOBS org.zeroemployee.zeo.ci.deploy.watch.20260923; do echo "  $l: $(launchctl print "gui/501/$l" >/dev/null 2>&1 && echo loaded || echo stopped)"; done
for h in /Volumes/ZeoCI20260914/runtime-ci/colima /Volumes/ZeoOrg20260920/runtime-ci/colima; do asR env COLIMA_HOME="$h" colima list 2>&1 | tail -n +2 | awk '{print "  VM "$1": "$2}'; done
for v in $IMGS; do echo "  counted on $v: $(counted "$v" | wc -l | tr -d ' ') processes $(counted "$v" | sort -u | tr '\n' ';')"; done
echo "  still counted on $AIPE (count, user, command; D-3 needs none):"
counted "$AIPE" | sort | uniq -c | sed 's/^/    /'
bad=0; [ -e "$F" ] || bad=1; [ -s "$RECORD" ] || bad=1
for l in $JOBS; do launchctl print "gui/501/$l" >/dev/null 2>&1 && bad=1; done
for v in $IMGS; do [ "$(counted "$v" | wc -l | tr -d ' ')" = 0 ] || bad=1; done
[ $bad = 0 ] && echo "STEP D-1 OK" || echo "STEP D-1 NOT OK"
