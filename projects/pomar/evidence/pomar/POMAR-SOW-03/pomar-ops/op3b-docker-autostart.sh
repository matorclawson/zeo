#!/bin/bash
# Turns off Docker Desktop's own "start at sign-in" (AutoStart) without opening Docker.
# Backs the settings file up, edits it with jq, verifies, and restores on any failure.
set -u
TS=$(date -u +%Y%m%dT%H%M%SZ); LOG=/Users/Shared/zeo-prep/pomar-op3b-docker-autostart-$TS.log
exec > >(tee -a "$LOG") 2>&1
say(){ printf '%-5s %s\n' "$1" "$2"; }
say INFO "op3b start $TS user=$(id -un)"
[ "$(id -un)" = riverar ] || { say FAIL "Run this as riverar. Nothing was changed."; exit 1; }
S="$HOME/Library/Group Containers/group.com.docker/settings-store.json"
JQ=/usr/bin/jq
[ -f "$S" ] || { say OK "No Docker settings file; nothing to do"; say DONE "op3b finished. Log: $LOG"; exit 0; }
if pgrep -f -i "Docker.app|com.docker" >/dev/null; then
  say FAIL "Docker Desktop is running. Quit it from the menu-bar whale icon (Quit Docker Desktop), then paste the same line again. Nothing was changed."; exit 1; fi
CUR=$($JQ -r '.AutoStart // "absent"' "$S" 2>&1) || { say NOTE "jq cannot read the file ($CUR); leaving it alone"; CUR=unreadable; }
say INFO "AutoStart now: $CUR"
case "$CUR" in
  false|absent) say OK "Docker will not start at sign-in (from its own setting)";;
  true)
    BK="$S.bak-$TS"; cp -p "$S" "$BK" && say OK "backup: $BK"
    TMP=$(mktemp)
    if $JQ -c '.AutoStart = false' "$S" > "$TMP" && $JQ -e '.AutoStart == false' "$TMP" >/dev/null; then
      cat "$TMP" > "$S"
      if [ "$($JQ -r '.AutoStart' "$S")" = false ]; then say OK "AutoStart turned off"
      else cp -p "$BK" "$S"; say NOTE "Readback failed; restored the original"; fi
    else
      say NOTE "Could not produce a valid edited file; the original is untouched"
    fi
    rm -f "$TMP";;
  *) say NOTE "Unexpected AutoStart value; left alone";;
esac
case "$(${JQ} -r '.AutoStart // "absent"' "$S" 2>/dev/null)" in
  true|"") say NOTE "MANUAL STEP: on the MacBook's screen (or Screen Sharing as riverar), open System Settings > General > Login Items & Extensions; under 'Allow in the Background' switch Docker off. Do NOT open Docker itself.";;
esac
say DONE "op3b finished. Log: $LOG"
