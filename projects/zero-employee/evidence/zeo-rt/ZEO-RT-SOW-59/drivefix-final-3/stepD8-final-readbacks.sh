#!/bin/bash
# ZEO-RT drive fix, step D-8 final (SOW-55; elders' ruling r9 s.5.8-5.9). Run it in a NEW SSH session, after the
# session that ran D-7 has closed: it proves CI outlives the session that started it.
# 1. CI again: each VM, with its host agent's parent (launchd means no session holds it); each job; Woodpecker's 204s.
# 2. r5 readbacks 9 and 13: zeo-gateway and zeo-runtime cannot list any of the five volumes.
# 3. r5 readback 14: rodbot writes and removes a test file in every repository under AIPEMedia1/code. DuckTyper's
#    checkouts are tested only if the operator says DuckTyper's agreement covers it; otherwise they are counted apart.
# 4. `zeo host check --manifest hosts/matormini.json`, run as rodbot (no root) from a build of merged main, pinned
#    below by sha256. The same items must read ok after the fix as before it (ZEO-RT files the "before" run).
# Reads only, apart from one test file per repository, removed at once.
# Run on matormini, logged in as rodadmin (ssh rodadmin@mac-mini), with the elders' run line.
set -u
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
[ "$(scutil --get LocalHostName)" = Mac-mini ] || { echo "STOP: this is not matormini (Mac-mini)"; exit 1; }
[ "$(id -u)" = 0 ] || { echo "STOP: run it with sudo"; exit 1; }
[ "${SUDO_USER:-}" = rodadmin ] || { echo "STOP: run it as rodadmin with sudo, not ${SUDO_USER:-unknown}"; exit 1; }
cd /
echo "D-8 final   host: $(scutil --get LocalHostName)   run by: $SUDO_USER   $(date -u +%FT%TZ)"
TOPS="/Volumes/AIPEMedia1 /Volumes/ZeoCI20260914 /Volumes/ZeoNativeCI20260915 /Volumes/ZeoOrg20260920 /Volumes/ZeoWork"
JOBS="org.zeroemployee.zeo.ci.worker.org.20260920.v3 org.zeroemployee.zeo.ci.worker.ducktyper.20260919 org.zeroemployee.zeo.ci.server.orgrepo.20260923 org.zeroemployee.zeo.ci.server.ducktyper.20260919 org.zeroemployee.zeo.ci.controller.org.20260920 org.zeroemployee.zeo.ci.supervise.20260923 org.zeroemployee.zeo.ci.deploy.watch.20260923"
LOCAL=http://127.0.0.1:48000/healthz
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
# Filled 2026-09-27 01:30Z: the signed build of merged main 4efc7558 (log-proven, zeo 0.13.0) copied to a fixed path, with main 4efc7558 hosts/matormini.json (sha256 cb4aac01ae4e...). The before run: 34 ok, 4 needs-root, 2 manual.
HC_BIN=/Users/rodbot/.local/share/zeo/bin/hostcheck-4efc7558/zeo-darwin-arm64
HC_SHA=22f0b2d1f6e09a814d278ebcc09184a4116334a4f3498ef23eb275cdb7e87711
HC_MANIFEST=/Users/rodbot/.local/share/zeo/bin/hostcheck-4efc7558/matormini.json
asR() { ( cd /private/tmp && sudo -u rodbot -H /usr/bin/env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin:/opt/homebrew/bin HOME=/Users/rodbot "$@" ); }
state() { launchctl print "gui/501/$1" 2>/dev/null | awk -F' = ' '/^\tstate = /{print $2}'; }
code() { curl -s -m 8 -o /dev/null -w '%{http_code}' "$1"; }
[ "$HC_BIN" != FILL ] && [ "$HC_SHA" != FILL ] && [ "$HC_MANIFEST" != FILL ] || { echo "STOP: this copy of D-8 is not filled in yet. Nothing ran."; exit 1; }
read -r -p "Does DuckTyper's agreement cover a write test in its checkouts? Type yes or no: " DT </dev/tty
bad=""

echo "== 1. CI, from this new session"
ps -axo pid=,ppid=,command= | grep '[l]imactl hostagent' | while read -r pid ppid rest; do
  inst=$(printf '%s' "$rest" | grep -oE -- '--pidfile [^ ]+' | sed 's#.*/_lima/##; s#/ha.pid##')
  echo "  VM $inst: host agent $pid, parent $ppid ($(ps -o comm= -p "$ppid" 2>/dev/null))"
done
for l in $JOBS; do s=$(state "$l"); echo "  $l: ${s:-not loaded}"; [ "$s" = running ] || bad="$bad job"; done
l=$(code "$LOCAL"); echo "  Woodpecker healthz, local: $l"
[ "$l" = 204 ] || bad="$bad woodpecker"
echo "  the Funnel from outside the tailnet (every public relay must answer 204):"
fb=$(awk '{print $1}' "$FREC" 2>/dev/null)
if funnel_check; then echo "  Funnel: up"
elif [ "$fb" = down ]; then echo "  Funnel: DOWN, as it already was before the fix (D-1 recorded: $(cat "$FREC")). Known and separate (r13 s.3), not counted here."
else echo "  Funnel: DOWN, and it was ${fb:-not recorded} before the fix."; bad="$bad funnel"; fi

echo "== 2. r5 items 9 and 13"
for u in zeo-gateway zeo-runtime; do for t in $TOPS; do
  if ( cd /private/tmp && sudo -u "$u" /bin/ls "$t" ) >/dev/null 2>&1; then echo "  $u lists $t: YES (FAIL)"; bad="$bad $u"; else echo "  $u lists $t: no (PASS)"; fi
done; done

echo "== 3. r5 item 14"
n=0; w=0; dt=0
for g in $(find -x /Volumes/AIPEMedia1/code -maxdepth 3 -name .git 2>/dev/null); do
  r=$(dirname "$g")
  url=$(asR /usr/bin/git -C "$r" config --get remote.origin.url 2>/dev/null)
  if printf '%s %s' "$r" "$url" | grep -qi ducktyper && [ "$DT" != yes ]; then dt=$((dt+1)); continue; fi
  n=$((n+1)); t=$r/.zeo-d8-write-test.$$
  if asR /bin/sh -c "echo ok > '$t' && rm -f '$t'" >/dev/null 2>&1; then w=$((w+1)); else echo "  rodbot cannot write in $r (FAIL)"; bad="$bad write"; fi
done
echo "  rodbot wrote and removed a test file in $w of $n repositories; DuckTyper checkouts skipped: $dt"

echo "== 4. zeo host check, as rodbot"
if [ "$(shasum -a 256 "$HC_BIN" 2>/dev/null | awk '{print $1}')" = "$HC_SHA" ]; then
  asR "$HC_BIN" host check --manifest "$HC_MANIFEST" | sed 's/^/  /'
else echo "  the host check build is not the pinned one (FAIL)"; bad="$bad hostcheck"; fi

[ -z "$bad" ] && [ $n -gt 0 ] && echo "STEP D-8 OK (CI outlived D-7's session; r5 items 9, 13, 14)" || echo "STEP D-8 NOT OK:$bad"
