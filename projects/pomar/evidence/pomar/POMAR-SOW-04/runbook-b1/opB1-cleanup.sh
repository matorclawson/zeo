#!/bin/bash
# opB1-cleanup: removes what opB1-vztest may have left if it was
# interrupted (the transient daemon, its plist, the test data, the build,
# the installed test binaries). Keeps _pomar. Safe to run more than once.
# Run with sudo. Logs to /Users/Shared/zeo-prep/.
set -u
LABEL=org.zeroemployee.pomar.vztest
PLIST=/Library/LaunchDaemons/$LABEL.plist
TS=$(date -u +%Y%m%dT%H%M%SZ); LOG=/Users/Shared/zeo-prep/pomar-opB1-cleanup-$TS.log
exec > >(tee -a "$LOG") 2>&1
say(){ printf '%-5s %s\n' "$1" "$2"; }
[ "$(id -u)" = 0 ] || { say FAIL "run it with sudo"; exit 1; }
launchctl print system/$LABEL >/dev/null 2>&1 && launchctl bootout system/$LABEL && say OK "daemon booted out"
[ -e "$PLIST" ] && rm -f "$PLIST" && say OK "plist removed"
[ -f /private/var/pomar-vztest-home/vztest.log ] && cp /private/var/pomar-vztest-home/vztest.log "/Users/Shared/zeo-prep/pomar-opB1-daemon-cleanup-$TS.log" && chmod 644 "/Users/Shared/zeo-prep/pomar-opB1-daemon-cleanup-$TS.log"
for d in /private/var/pomar-vztest /private/var/pomar-vztest-home /usr/local/libexec/pomar /private/var/tmp/pomar-build-*; do
    [ -e "$d" ] && rm -rf "$d" && say OK "removed $d"
done
n=$(ps -axo user= | awk '$1=="_pomar"' | wc -l | tr -d ' ')
[ "$n" = 0 ] && say OK "no process runs as _pomar" || say FAIL "$n processes still run as _pomar"
say DONE "cleanup finished. Log: $LOG"
