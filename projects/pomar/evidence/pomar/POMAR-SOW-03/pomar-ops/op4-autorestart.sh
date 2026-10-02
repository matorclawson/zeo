#!/bin/bash
set -u
TS=$(date -u +%Y%m%dT%H%M%SZ); LOG=/Users/Shared/zeo-prep/pomar-op4-autorestart-$TS.log
exec > >(tee -a "$LOG") 2>&1
say(){ printf '%-5s %s\n' "$1" "$2"; }
say INFO "op4 start $TS user=$(id -un)"
[ "$(id -un)" = riverar ] || { say FAIL "Run this as riverar. Nothing was changed."; exit 1; }
say INFO "type your riverar password if asked"
sudo pmset -a autorestart 1 && say OK "pmset accepted autorestart 1" || say NOTE "pmset rejected autorestart"
if pmset -g | grep -qi autorestart; then say OK "readback: $(pmset -g | grep -i autorestart | tr -s ' ')"
else say NOTE "pmset does not list autorestart on this Mac: the setting is not supported here (recorded; acceptable)"; fi
say INFO "sleep settings: $(pmset -g | grep -E '^ (sleep|SleepDisabled)' | tr -s ' ' | tr '\n' ';')"
say DONE "op4 finished. Log: $LOG. Next: block 5 (optional) or block 6."
