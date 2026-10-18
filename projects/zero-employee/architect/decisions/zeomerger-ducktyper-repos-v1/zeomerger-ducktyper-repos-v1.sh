#!/bin/bash
# zeomerger-ducktyper-repos-v1: register three DuckTyper repos in zeomerger, to match the council's config listing
# (operator, 2026-10-18 15:20Z: "nothing can be outside of the council"; register-first rule):
# zeroemployeeorg/dt-ffmpeg (1340047808), zeroemployeeorg/dt-video (877886818), rodriveracom/dt-animationstudio-assets
# (1357643353), each with the same seat-prefix list every other repo carries (it includes ducktyper/).
# Config 3066e4dc -> 96f933f0. It only ADDS. The binary, plist, key, register, veto list and expiry are verified, never changed.
# Run on the Mac mini, attended:   sudo /bin/bash zeomerger-ducktyper-repos-v1.sh
# Undo by hand if ever needed:     sudo /bin/bash zeomerger-ducktyper-repos-v1.sh --undo <undo dir it printed>
set -euo pipefail
umask 022
export PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C
PKT=$(cd "$(dirname "$0")" && pwd -P)
CFG="/Library/Application Support/zeomerger/config.json"
OLD_SHA=3066e4dcb50d61cd6c922819da97ee85c2b57d26c10ef2dbe5907a2aa0c6187f
NEW_SRC=$PKT/config-new.json
NEW_SHA=96f933f033df048e8cdc728771a57afffdaabafd2de07a4181f4f8ef560e18c6
PLIST=/Library/LaunchDaemons/org.zeroemployee.zeo.merger.plist
LABEL=system/org.zeroemployee.zeo.merger
ERR=/private/var/db/zeo-service-users/_zs-zeomerger/merger.stderr.log
STAMP=$(date -u +%Y%m%dT%H%M%SZ)
say() { printf '%s\n' "$*"; }
die() { say "RESULT ZEOMERGER-DUCKTYPER-REPOS REFUSED reason=$*"; exit 1; }
sha() { shasum -a 256 "$1" | cut -d' ' -f1; }
check() { [ -f "$1" ] && [ ! -L "$1" ] && [ "$(sha "$1")" = "$2" ]; }
put() {  # $1 source, $2 sha: copy beside the target, re-check, rename over (atomic)
  local tmp="$CFG.new-$STAMP"
  install -o root -g wheel -m 0644 "$1" "$tmp"
  [ "$(sha "$tmp")" = "$2" ] || { rm -f "$tmp"; return 1; }
  mv -f "$tmp" "$CFG"
  [ "$(sha "$CFG")" = "$2" ]
}
last_exit() { launchctl print "$LABEL" 2>/dev/null | awk -F'= ' '/last exit code/{print $2; exit}'; }
run_once() {  # start one merger run now and wait for it to finish; prints its exit code
  local i=0 before
  before=$(stat -f %m "$ERR" 2>/dev/null || echo 0)
  launchctl kickstart "$LABEL" > /dev/null 2>&1 || true
  while [ $i -lt 150 ]; do
    sleep 5; i=$((i+5))
    if ! launchctl print "$LABEL" 2>/dev/null | grep -q 'state = running'; then
      [ "$(stat -f %m "$ERR" 2>/dev/null || echo 0)" != "$before" ] || [ $i -ge 20 ] && break
    fi
  done
  last_exit
}
repo_count() { /usr/bin/python3 -c 'import json,sys;print(len(json.load(open(sys.argv[1]))["repos"]))' "$CFG"; }

[ "$(id -u)" = 0 ] || die "not root: run with sudo"
[ "$(scutil --get LocalHostName 2>/dev/null)" = Mac-mini ] || die "wrong host: run on the Mac mini"
[ -f "$PLIST" ] || die "zeomerger plist missing"
PLIST_SHA=$(sha "$PLIST")

if [ "${1-}" = --undo ]; then
  U=${2:?usage: --undo /Library/Application Support/zeomerger/undo-dtrepos-<stamp>}
  check "$U/config.json" "$OLD_SHA" || die "undo copy is not 3066e4dc"
  check "$CFG" "$NEW_SHA" || die "installed config is not 96f933f0; refusing to overwrite unknown state"
  put "$U/config.json" "$OLD_SHA" || die "restore failed"
  say "RESULT ZEOMERGER-DUCKTYPER-REPOS UNDONE config=$OLD_SHA repos=$(repo_count)"
  exit 0
fi
[ $# = 0 ] || die "usage: no arguments, or --undo DIR"

check "$NEW_SRC" "$NEW_SHA" || die "packet config is not 96f933f0"
if check "$CFG" "$NEW_SHA"; then say "RESULT ZEOMERGER-DUCKTYPER-REPOS OK already installed config=$NEW_SHA repos=$(repo_count)"; exit 0; fi
check "$CFG" "$OLD_SHA" || die "installed config is $(sha "$CFG"), not 3066e4dc"
E0=$(last_exit); say "before: config=3066e4dc repos=$(repo_count) last-exit=${E0:-unknown}"

UNDO="/Library/Application Support/zeomerger/undo-dtrepos-$STAMP"
mkdir -m 0700 "$UNDO"; cp -p "$CFG" "$UNDO/config.json"
check "$UNDO/config.json" "$OLD_SHA" || die "undo copy differs"

put "$NEW_SRC" "$NEW_SHA" || { put "$UNDO/config.json" "$OLD_SHA"; die "swap failed, old config restored"; }
E1=$(run_once)
if [ "${E1:-x}" != 0 ] || [ "$(sha "$PLIST")" != "$PLIST_SHA" ]; then
  say "merger run with the new config exited ${E1:-unknown}; last log lines:"
  tail -5 "$ERR" 2>/dev/null | cut -c1-200
  put "$UNDO/config.json" "$OLD_SHA" && run_once > /dev/null
  say "RESULT ZEOMERGER-DUCKTYPER-REPOS UNDONE reason=run-exit-${E1:-unknown} config=$(sha "$CFG" | cut -c1-8)"
  exit 2
fi
say "RESULT ZEOMERGER-DUCKTYPER-REPOS OK config=96f933f0 repos=$(repo_count) run-exit=0 undo=$UNDO"
