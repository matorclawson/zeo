#!/bin/bash
set -u
TS=$(date -u +%Y%m%dT%H%M%SZ); LOG=/Users/Shared/zeo-prep/pomar-op7f-post-reboot-$TS.log
exec > >(tee -a "$LOG") 2>&1
say(){ printf '%-5s %s\n' "$1" "$2"; }
say INFO "op7f start $TS user=$(id -un)"
say INFO "booted: $(sysctl -n kern.boottime)"; uptime
say INFO "stage times from the iMac:"; cat /Users/Shared/zeo-prep/pomar-op7-imac-times.txt 2>/dev/null || say NOTE "no times file (fine; say so)"
say INFO "FileVault: $(fdesetup status)"
say INFO "sleep: $(pmset -g | grep -E '^ (sleep|SleepDisabled|autorestart)' | tr -s ' ' | tr '\n' ';')"
netstat -an -p tcp | grep -qE '[.:]22 .*LISTEN' && say OK "SSH listening" || say FAIL "SSH not listening"
IF=$(route -n get default 2>/dev/null | awk '/interface:/{print $2}'); say INFO "network: ${IF:-none} $(ipconfig getifaddr "${IF:-en0}" 2>/dev/null)"
TSB=/Applications/Tailscale.app/Contents/MacOS/Tailscale
[ -x "$TSB" ] && say INFO "Tailscale: $("$TSB" status 2>&1 | head -1)"
say INFO "sessions:"; who
who | grep -q "^rodbot .*console" && say OK "rodbot has a desktop session" || say NOTE "rodbot has no desktop session yet (redo 7e)"
say INFO "macOS: $(sw_vers -productVersion) $(sw_vers -buildVersion)"
say DONE "op7f finished. Log: $LOG. Next: 7g."
