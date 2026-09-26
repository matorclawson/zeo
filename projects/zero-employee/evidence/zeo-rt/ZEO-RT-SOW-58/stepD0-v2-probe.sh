#!/bin/bash
# ZEO-RT drive fix, step D-0 v2 (SOW-55; elders' ruling r9 s.5.2-5.5). READ ONLY: nothing is changed.
# It tests every gate D-1 to D-8 will rely on against today's machine, while the seats and CI are running:
#   1. the seat gate: does `pgrep -u rodbot -x claude` count the seats running now? (must be > 0 today)
#   2. every user and command with files open on each of the five volumes, and each volume's Owners,
#      top folder and Spotlight state (macOS daemons there would block D-1/D-3's "0 open files")
#   3. anything run as zeo-runtime or zeo-gateway that uses one of the five volumes (then the fix stops)
#   4. each CI job's label, state and plist path, as launchctl reports it (D-7 bootstraps from this path)
#   5. how each CI VM was started (its host agent's parent, and any launch job naming colima or lima)
#   6. rodbot's shells whose working folder is on AIPEMedia1 (the idle panes of r9 s.5.5), and file counts
# Run on matormini, logged in as rodadmin (ssh rodadmin@mac-mini), with the elders' run line.
set -u
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
[ "$(scutil --get LocalHostName)" = Mac-mini ] || { echo "STOP: this is not matormini (Mac-mini)"; exit 1; }
[ "$(id -u)" = 0 ] || { echo "STOP: run it with sudo"; exit 1; }
[ "${SUDO_USER:-}" = rodadmin ] || { echo "STOP: run it as rodadmin with sudo, not ${SUDO_USER:-unknown}"; exit 1; }
cd /
TOPS="/Volumes/AIPEMedia1 /Volumes/ZeoWork /Volumes/ZeoCI20260914 /Volumes/ZeoNativeCI20260915 /Volumes/ZeoOrg20260920"
VOLRE='/Volumes/(AIPEMedia1|ZeoWork|ZeoCI20260914|ZeoNativeCI20260915|ZeoOrg20260920)(/|$)'
say() { printf '  %-50s %s\n' "$1" "$2"; }
asR() { ( cd /private/tmp && sudo -u rodbot -H /usr/bin/env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin:/opt/homebrew/bin HOME=/Users/rodbot "$@" ); }
echo "D-0 v2   host: $(scutil --get LocalHostName)   run by: $SUDO_USER   $(date -u +%FT%TZ)"

echo "== 1. the seat gate (r9 s.5.3)"
A=$(pgrep -u rodbot -x claude | wc -l | tr -d ' ')
B=$(pgrep -a -u rodbot -x claude | wc -l | tr -d ' ')
C=$(lsof -nP -u rodbot -a -d txt -Fpn 2>/dev/null | awk '/^p/{p=substr($0,2)} /^n\/Users\/rodbot\/\.local\/share\/claude\/versions\//{print p}' | sort -u | while read -r p; do [ "$(ps -o comm= -p "$p" 2>/dev/null)" = claude ] && echo "$p"; done | wc -l | tr -d ' ')
say "pgrep -u rodbot -x claude (D-1's gate):" "$A"
say "the same with ancestors included (pgrep -a):" "$B"
say "by executable (claude/versions/*, argv0 claude):" "$C"
say "kernel names of those processes:" "$(pgrep -a -u rodbot -x claude | xargs ps -o ucomm= -p 2>/dev/null | sort | uniq -c | tr -s ' ' | tr '\n' ';')"
if [ "$A" -gt 0 ] && [ "$A" = "$C" ]; then G1=PASS; else G1=FAIL; fi
say "GATE 1 (D-1's count sees every running seat):" "$G1"

echo "== 2. the five volumes (r9 s.5.3, s.5.4)"
OTHERS=""
for v in $TOPS; do
  if [ ! -d "$v" ]; then say "$v:" "NOT MOUNTED"; continue; fi
  say "$v Owners:" "$(diskutil info "$v" 2>/dev/null | awk -F': *' '/Owners:/{print $2}')"
  say "$v top folder:" "$(stat -f '%Su:%Sg %Lp' "$v")"
  say "$v Spotlight:" "$(mdutil -s "$v" 2>/dev/null | tail -1 | tr -s ' \t' ' ')"
  say "$v used, files:" "$(df -k "$v" | awk 'NR==2{printf "%.0f GiB used", $3/1048576}'), $(df -i "$v" | awk 'NR==2{print $6}') files"
  echo "    open files (count, user, command):"
  lsof -nP +f -- "$v" 2>/dev/null | awk 'NR>1{print $3" "$1}' | sort | uniq -c | sed 's/^/     /'
  o=$(lsof -nP +f -- "$v" 2>/dev/null | awk 'NR>1 && $3!="rodbot"{print $3"/"$1}' | sort -u | tr '\n' ' ')
  [ -n "$o" ] && OTHERS="$OTHERS $v: $o;"
done
say "GATE 2 (users other than rodbot with files open):" "${OTHERS:-none}"

echo "== 3. zeo-runtime and zeo-gateway on the five volumes (r9 s.5.4)"
F3=""
for u in zeo-runtime zeo-gateway; do
  n=$(lsof -nP -u "$u" 2>/dev/null | grep -E "$VOLRE" | wc -l | tr -d ' ')
  say "$u open files on the volumes:" "$n"
  [ "$n" = 0 ] || { lsof -nP -u "$u" 2>/dev/null | grep -E "$VOLRE" | awk '{print "     "$1" "$NF}' | sort -u | head -10; F3="$F3 $u-open"; }
done
for f in /Library/LaunchDaemons/*.plist /Library/LaunchAgents/*.plist; do
  [ -f "$f" ] || continue
  if plutil -convert xml1 -o - "$f" 2>/dev/null | grep -Eq "$VOLRE"; then
    who=$(plutil -extract UserName raw -o - "$f" 2>/dev/null || echo root)
    say "system job naming a volume:" "$f (runs as $who)"
    case "$who" in zeo-runtime|zeo-gateway) F3="$F3 $(basename "$f")";; esac
  fi
done
say "the operator runtime's program:" "$(launchctl print system/org.zeroemployee.zeo.operator 2>/dev/null | awk -F' = ' '/^\tprogram = /{print $2}')"
say "GATE 3 (runtime/gateway touch a volume):" "${F3:-none (PASS)}"

echo "== 4. CI jobs (r9 s.5.3: D-7 bootstraps from the path read here)"
for l in $(launchctl print gui/501 2>/dev/null | awk '/org\.zeroemployee\.zeo\.ci/{print $NF}' | sort -u); do
  p=$(launchctl print "gui/501/$l" 2>/dev/null | awk -F' = ' '/^\tpath = /{print $2}')
  s=$(launchctl print "gui/501/$l" 2>/dev/null | awk -F' = ' '/^\tstate = /{print $2}')
  say "$l" "state=$s path=$p"
done

echo "== 5. how each CI VM was started (r9 s.5.3)"
ps -axo pid=,ppid=,user=,lstart=,command= | grep '[l]imactl hostagent' | while read -r pid ppid user rest; do
  inst=$(printf '%s' "$rest" | grep -oE -- '--pidfile [^ ]+' | sed 's#.*/_lima/##; s#/ha.pid##')
  say "VM $inst:" "host agent pid $pid, user $user, parent $ppid ($(ps -o comm= -p "$ppid" 2>/dev/null)), started $(printf '%s' "$rest" | awk '{print $1,$2,$3,$4,$5}')"
done
for f in /Users/rodbot/Library/LaunchAgents/*.plist /Library/LaunchAgents/*.plist /Library/LaunchDaemons/*.plist; do
  [ -f "$f" ] || continue
  plutil -convert xml1 -o - "$f" 2>/dev/null | grep -Eqi 'colima|limactl' && say "launch job naming colima/lima:" "$f"
done
ps -axo pid=,command= | grep '[l]imactl hostagent' | grep -oE -- '--pidfile [^ ]+' | sed 's#--pidfile #    VM home and pidfile: #'
for CH in /Volumes/ZeoCI20260914/runtime-ci/colima /Volumes/ZeoOrg20260920/runtime-ci/colima /Users/rodbot/.colima; do
  echo "    colima list in $CH:"; asR env COLIMA_HOME="$CH" colima list 2>&1 | head -5 | sed 's/^/     /'
done
echo "    VM processes (limactl, colima, vz) with files on AIPEMedia1 or ZeoWork (pid command fd path):"
lsof -nP -u rodbot 2>/dev/null | awk '$1 ~ /^(limactl|colima|com\.apple)/' | grep -E '/Volumes/(AIPEMedia1|ZeoWork)(/|$)' | awk '{print "     "$2" "$1" "$4" "$NF}' | sort -u | head -20

echo "== 6. rodbot's working folders on AIPEMedia1 (r9 s.5.5), tmux"
lsof -nP -a -u rodbot -d cwd +f -- /Volumes/AIPEMedia1 2>/dev/null | awk 'NR>1{print $1}' | sort | uniq -c | sed 's/^/     /'
say "tmux servers as rodbot:" "$(pgrep -u rodbot -x tmux | wc -l | tr -d ' ')"

echo "SUMMARY  gate1=$G1 (pgrep=$A exe=$C)  others-open=[${OTHERS:-none}]  runtime-gateway=[${F3:-none}]"
echo "D-0 v2 DONE (read only; nothing changed)"
