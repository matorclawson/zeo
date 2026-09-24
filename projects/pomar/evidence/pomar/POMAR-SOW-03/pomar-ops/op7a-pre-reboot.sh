#!/bin/bash
set -u
TS=$(date -u +%Y%m%dT%H%M%SZ); LOG=/Users/Shared/zeo-prep/pomar-op7a-pre-reboot-$TS.log
exec > >(tee -a "$LOG") 2>&1
say(){ printf '%-5s %s\n' "$1" "$2"; }
say INFO "op7a start $TS user=$(id -un)"
[ "$(id -un)" = riverar ] || { say FAIL "Run this as riverar. Nothing was changed."; exit 1; }
pmset -g batt | grep -q "AC Power" && say OK "on AC power" || { say FAIL "Not on AC power. Plug the charger in and paste again."; exit 1; }
IF=$(route -n get default 2>/dev/null | awk '/interface:/{print $2}')
say INFO "LAN address: $(ipconfig getifaddr "${IF:-en0}" 2>/dev/null) (interface ${IF:-none}); if ENG-UK-0006.local does not resolve later, use this address"
say INFO "booted: $(sysctl -n kern.boottime)"
pgrep -fl "pomar-host helper|pomar manager" && say NOTE "Pomar processes are running (listed above); the reboot stops them, which is fine" || say OK "no Pomar VM processes running"
say INFO "time of reboot command: $(date -u +%FT%TZ)"
read -r -p "Type REBOOT and press Enter to restart the MacBook now (anything else cancels): " A
if [ "$A" = REBOOT ]; then say INFO "rebooting at $(date -u +%FT%TZ)"; sudo shutdown -r now
else say INFO "cancelled; nothing changed"; fi
