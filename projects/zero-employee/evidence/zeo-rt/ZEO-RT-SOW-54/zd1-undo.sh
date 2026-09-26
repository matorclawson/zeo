#!/bin/bash
# ZEO-RT zeodev setup, undo for Z-1. The operator's act only. It refuses while anything runs as zeodev.
# The home (with the move key) is MOVED to a root-only archive, not deleted; the account and group records
# are removed. If the move key was added on matormini (Z-2), run Z-2's undo there too.
#   Run on the MacBook, as riverar with sudo:   sudo bash zd1-undo.sh
set -u
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || { echo "STOP: this is not the MacBook (eng-uk-0006)"; exit 1; }
[ "$(id -u)" = 0 ] || { echo "STOP: run it with sudo"; exit 1; }
cd /
U=zeodev; H=/Users/$U; A=/Users/Shared/zeodev-archive
if pgrep -U $U >/dev/null 2>&1; then echo "STOP: processes are running as $U:"; ps -o pid,command -U $U | head; exit 1; fi
if [ -e $H ]; then mkdir -p $A && chown root:wheel $A && chmod 700 $A && mv $H $A/home-$(date -u +%Y%m%dT%H%M%SZ) && echo "== moved $H to $A"; else echo "== no $H"; fi
dscl . -read /Groups/com.apple.access_ssh >/dev/null 2>&1 && dseditgroup -o checkmember -m $U com.apple.access_ssh >/dev/null 2>&1 && dseditgroup -o edit -d $U -t user com.apple.access_ssh
dscl . -read /Users/$U >/dev/null 2>&1 && dscl . -delete /Users/$U && echo "== removed user $U" || echo "== no user $U"
dscl . -read /Groups/$U >/dev/null 2>&1 && dseditgroup -o delete $U && echo "== removed group $U" || echo "== no group $U"
echo "--- readback"
echo "user: $(dscl . -read /Users/$U >/dev/null 2>&1 && echo STILL-THERE || echo gone)   group: $(dscl . -read /Groups/$U >/dev/null 2>&1 && echo STILL-THERE || echo gone)   home: $([ -e $H ] && echo STILL-THERE || echo gone)"
ls -l $A 2>/dev/null
