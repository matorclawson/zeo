### H. Let the Architect reach ENG-UK's seats (one paste on your iMac)
So I can check and wake pomar, pomar-cc and the new ENG-UK seats myself, as on the Mac mini. It logs into ENG-UK as riverar and adds the Mac mini's key to **rodbot** and **zeobuild**, restricted (no forwarding, no terminal). It backs up each file, never removes anything, skips a user that doesn't exist, and is safe to run twice.
1. In a Terminal on your **iMac**, paste the whole block. It asks riverar's password for the login, then once more for sudo.
```
/bin/bash --noprofile --norc <<'ZEO_ENGUK_KEY_V2'
# enguk-key v2: run on your iMac. It logs into ENG-UK as riverar (riverar's password, then sudo asks it once more) and adds the
# Mac mini's key, restricted (no forwarding, no terminal), to rodbot and zeobuild, so the Architect can check and wake the seats there.
# It backs up each file, never removes anything, skips a user that doesn't exist, and is safe to run twice.
set -u
R=$(cat <<'ZEO_ENGUK_REMOTE'
set -u
if [ "$(/usr/sbin/scutil --get LocalHostName)" != ENG-UK-0006 ]; then echo "RESULT ENGUK-KEY REFUSED: not ENG-UK-0006"; exit 2; fi
KEYBODY='AAAAC3NzaC1lZDI1NTE5AAAAIHu5Cahnp5WJ+QJBW0fIlTFr4OPu1Javm4VPIPHSWhVX'
LINE="restrict ssh-ed25519 $KEYBODY rodbot@matormini architect seat-check"
added=0; present=0; skipped=0; bad=0
for u in rodbot zeobuild zeobuilds; do
  if ! /usr/bin/id "$u" >/dev/null 2>&1; then echo "SKIP    $u: no such user here"; skipped=$((skipped+1)); continue; fi
  H=$(/usr/bin/dscl . -read "/Users/$u" NFSHomeDirectory | /usr/bin/awk '{print $2}')
  D="$H/.ssh"; F="$D/authorized_keys"
  if ! /usr/bin/sudo -u "$u" /bin/mkdir -p "$D"; then echo "FAIL    $u: cannot make $D"; bad=$((bad+1)); continue; fi
  /usr/bin/sudo -u "$u" /bin/chmod 700 "$D"
  if /usr/bin/sudo -u "$u" /usr/bin/grep -qF "$KEYBODY" "$F" 2>/dev/null; then echo "PRESENT $u: the key is already there (nothing changed)"; present=$((present+1)); continue; fi
  if /usr/bin/sudo -u "$u" /bin/test -f "$F"; then /usr/bin/sudo -u "$u" /bin/cp -p "$F" "$F.before-enguk-key-v2"; fi
  if printf '%s\n' "$LINE" | /usr/bin/sudo -u "$u" /usr/bin/tee -a "$F" >/dev/null; then /usr/bin/sudo -u "$u" /bin/chmod 600 "$F"; echo "ADDED   $u: $F (undo: sudo -u $u sed -i '' '/rodbot@matormini architect seat-check/d' $F)"; added=$((added+1)); else echo "FAIL    $u: cannot write $F"; bad=$((bad+1)); fi
done
echo "RESULT ENGUK-KEY added=$added present=$present skipped=$skipped failed=$bad"
ZEO_ENGUK_REMOTE
)
B64=$(printf '%s\n' "$R" | /usr/bin/base64 | /usr/bin/tr -d '\n')
/usr/bin/ssh -t riverar@100.125.183.112 "echo $B64 | /usr/bin/base64 -D | /bin/bash --noprofile --norc -s" </dev/tty
ZEO_ENGUK_KEY_V2
```
2. Send me its last line: **RESULT ENGUK-KEY added=2 …**.

