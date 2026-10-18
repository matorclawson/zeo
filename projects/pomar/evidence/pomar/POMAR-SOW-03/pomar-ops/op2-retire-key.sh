#!/bin/bash
set -u
TS=$(date -u +%Y%m%dT%H%M%SZ); LOG=/Users/Shared/zeo-prep/pomar-op2-retire-key-$TS.log
exec > >(tee -a "$LOG") 2>&1
say(){ printf '%-5s %s\n' "$1" "$2"; }
say INFO "op2 start $TS user=$(id -un)"
[ "$(id -un)" = riverar ] || { say FAIL "Run this as riverar. Nothing was changed."; exit 1; }
AK=/Users/rodbot/.ssh/authorized_keys
KEEP='SHA256:G/GAj+8LDMIryY4zjPVReAv1JjLZq3qKmibqI+K9z0U'
DROP='SHA256:JAZpLUqics9Ffa+lFQ+CXBlQNA3dY71vOJfHiLOQOnE'
say INFO "type your riverar password if asked"
sudo test -f "$AK" || { say FAIL "$AK not found. Nothing was changed. Say 'stuck at 2'."; exit 1; }
say INFO "fingerprints before:"; sudo ssh-keygen -lf "$AK"
sudo ssh-keygen -lf "$AK" | grep -q "$KEEP" || { say FAIL "Your iMac key is not in the file. Changing nothing. Say 'stuck at 2'."; exit 1; }
if ! sudo ssh-keygen -lf "$AK" | grep -q "$DROP"; then
  say OK "The JAZp key is already gone; nothing to do"
else
  BK="$AK.bak-$TS"; sudo cp -p "$AK" "$BK" && say OK "backup saved: $BK"
  TMP=$(mktemp)
  sudo cat "$AK" | while IFS= read -r line; do
    fp=$(ssh-keygen -lf /dev/stdin <<<"$line" 2>/dev/null | awk '{print $2}')
    [ "$fp" = "$DROP" ] && continue
    printf '%s\n' "$line"
  done > "$TMP"
  if ssh-keygen -lf "$TMP" | grep -q "$KEEP" && ! ssh-keygen -lf "$TMP" | grep -q "$DROP"; then
    sudo install -m 600 -o rodbot -g staff "$TMP" "$AK" && say OK "JAZp key removed; your iMac key kept"
  else
    say FAIL "The new file did not check out. The original is untouched. Say 'stuck at 2'."
  fi
  rm -f "$TMP"
  say NOTE "IF you can no longer SSH in as rodbot, restore with (as riverar): sudo cp -p '$BK' '$AK'"
fi
say INFO "fingerprints after:"; sudo ssh-keygen -lf "$AK"
say INFO "file names in /Users/rodbot/.ssh (names only):"; sudo ls -la /Users/rodbot/.ssh | awk 'NR>1{print $1, $3, $NF}'
say DONE "op2 finished. Log: $LOG. Next: test rodbot SSH from your iMac (below), then block 3."
