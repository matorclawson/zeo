#!/bin/bash
set -u
TS=$(date -u +%Y%m%dT%H%M%SZ); LOG=/Users/Shared/zeo-prep/pomar-op3-docker-login-$TS.log
exec > >(tee -a "$LOG") 2>&1
say(){ printf '%-5s %s\n' "$1" "$2"; }
say INFO "op3 start $TS user=$(id -un)"
[ "$(id -un)" = riverar ] || { say FAIL "Run this as riverar. Nothing was changed."; exit 1; }
if pgrep -f -i "Docker.app|com.docker" >/dev/null; then say NOTE "Docker Desktop is RUNNING. Quit it from its menu-bar whale icon (Quit Docker Desktop), then paste this block again."
else say OK "Docker Desktop is not running"; fi
MANUAL=0
LI=$(osascript -e 'tell application "System Events" to get the name of every login item' 2>&1)
say INFO "login items: $LI"
case "$LI" in *rror*|*uthoriz*|*-1743*|*-600*|*-10827*) say NOTE "This SSH session can't read login items"; MANUAL=1;; esac
if [ $MANUAL = 0 ]; then
  if printf '%s' "$LI" | grep -qi docker; then
    osascript -e 'tell application "System Events" to delete login item "Docker"' >/dev/null 2>&1 && say OK "Docker login item removed" || MANUAL=1
  else say OK "Docker is not a login item"; fi
fi
S="$HOME/Library/Group Containers/group.com.docker/settings-store.json"
if [ -f "$S" ]; then
  AS=$(plutil -extract AutoStart raw "$S" 2>/dev/null || echo unknown); say INFO "Docker's own 'start at sign-in' setting: $AS"
  if [ "$AS" = true ]; then
    cp -p "$S" "$S.bak-$TS"
    if plutil -replace AutoStart -bool NO "$S" && plutil -lint "$S" >/dev/null && [ "$(plutil -extract AutoStart raw "$S")" = false ]; then
      say OK "Docker's 'start at sign-in' turned off (backup: $S.bak-$TS)"
    else cp -p "$S.bak-$TS" "$S"; say NOTE "Could not change Docker's setting; restored the original"; MANUAL=1; fi
  fi
else say INFO "no Docker settings file (fine)"; fi
if [ $MANUAL = 1 ]; then
  say NOTE "MANUAL STEP (only if a NOTE above says so): on the MacBook's screen, or through Screen Sharing as riverar, open System Settings > General > Login Items & Extensions, and remove Docker from 'Open at Login'. Do NOT open Docker itself."
fi
say DONE "op3 finished. Log: $LOG. Next: block 4."
