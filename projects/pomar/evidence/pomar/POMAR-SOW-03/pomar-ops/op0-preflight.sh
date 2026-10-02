#!/bin/bash
set -u
TS=$(date -u +%Y%m%dT%H%M%SZ); LOG=/Users/Shared/zeo-prep/pomar-op0-preflight-$TS.log
exec > >(tee -a "$LOG") 2>&1
say(){ printf '%-5s %s\n' "$1" "$2"; }
say INFO "op0 start $TS user=$(id -un) host=$(scutil --get LocalHostName)"
[ "$(id -un)" = riverar ] || { say FAIL "You are logged in as $(id -un). Log in as riverar and paste this block again. Nothing was changed."; exit 1; }
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || { say FAIL "This is not the MacBook (ENG-UK-0006). Nothing was changed."; exit 1; }
id -Gn | tr ' ' '\n' | grep -qx admin && say OK "riverar is an admin" || say FAIL "riverar is not in the admin group"
say INFO "sudo check: type your riverar password if asked"
sudo -v && say OK "sudo works" || say FAIL "sudo did not work; blocks 1, 2, 4 and 7 need it"
IF=$(route -n get default 2>/dev/null | awk '/interface:/{print $2}')
say INFO "network: default interface ${IF:-none}, LAN address $(ipconfig getifaddr "${IF:-en0}" 2>/dev/null || echo none)"
pmset -g batt | head -2
say DONE "op0 finished. Log: $LOG. Next: block 1."
