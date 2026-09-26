#!/bin/bash
# ZEO-RT zeodev setup, step Z-1 (R-37 amendment 1 s.3.1 and s.2, R-38 s.4, ruling r6 s.2.3 and s.1).
# Makes the shared interim development account zeodev on the MacBook, made by hand once (R-38 s.4):
#   a Standard account, hidden, no password anyone can log in with, not admin, no sudo, own group (not staff);
#   reached by SSH only, with the operator's iMac key (RSA SHA256:I/Ad9...);
#   a dedicated MOVE KEY made inside zeodev (private half never leaves it), for the seats' moves to/from
#   matormini; matormini's host key pinned; nothing of Pomar's (UID/GID 410-419, /private/var/pomar*) touched.
# Safe to run again: if zeodev already exists exactly as below, it only reads back. Half-done: it stops.
#   Run on the MacBook, as riverar with sudo:   sudo bash zd1-account.sh
set -u
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || { echo "STOP: this is not the MacBook (eng-uk-0006)"; exit 1; }
[ "$(id -u)" = 0 ] || { echo "STOP: run it with sudo"; exit 1; }
[ "${SUDO_USER:-}" = riverar ] || { echo "STOP: run it as riverar with sudo"; exit 1; }
cd /
U=zeodev; ID=505; H=/Users/$U
IMAC_KEY='ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQDHpBUC1nIO4J2PBbBGAOb/A+Mpn5bxrakaOHWr9lyPpMvYR3oqrVDoJV48d+ww1BCAbiwSymCG06rBExpcV4sVxw/Oej7WfjT1WEDbOPu01I2utOaEirMBBdYvYPWg1RVJAqW0icwhQ8CjUYbUzCdXwv6yAk+2U5HQdGcdMD5vTOgPRL2WKpboHs4/JIZ8NWvxNwDfCDXBRRpvrPYOVGfZQzz5UiMCR6oMGrUtZDPzocm43M7GT2SdydyEvejieXOF+HCeAYXMlfzqCMXZP1kUvZbEVXB2MLncFrj5YnEK7yloPyl45Rp5pY1E9dsMw7KNh86rzhhNn7LESXcx6/PLXKEBqWRSsrguOgXIqOr9j1Dd7c8QOmJCZju55kiNgTpcQIXnlrTx/NMgX1o7izIqzWUVBrS6lcvyb3kvfB3foPAIRgQPxQ6Atn78iWWDdpy3Yg7/WUnonyFp1fa1kAsGkiPuhQHb/KZqHIa3i5+WAu8bT1p5kMzGv8dlr4tlemU='
IMAC_FP='SHA256:I/Ad9yiYAzoMKc6W+fhu0gbuzbbW14viNpl5wFtdboc'
MATORMINI_HOSTKEY='ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFApuNl5KCUhiyHb8KiX+GhRyHUUzaJjWLvYrd9Sojoz'
MATORMINI_FP='SHA256:2OOW15f60Ym0HMvV7RJewndGtoKM9H4MFYpJuZ0SJFI'
MK=$H/.ssh/move_matormini_ed25519
echo "host: $(scutil --get LocalHostName)   by: $SUDO_USER   $(date -u +%FT%TZ)"
[ "$(printf '%s\n' "$IMAC_KEY" | ssh-keygen -lf - | awk '{print $2}')" = "$IMAC_FP" ] || { echo "STOP: the iMac key in this script is not $IMAC_FP"; exit 1; }
[ "$(printf 'x %s\n' "$MATORMINI_HOSTKEY" | awk '{print $2, $3}' | ssh-keygen -lf - | awk '{print $2}')" = "$MATORMINI_FP" ] || { echo "STOP: the matormini host key in this script is not $MATORMINI_FP"; exit 1; }
attr() { dscl . -read "$1" "$2" 2>/dev/null | sed -nE "s/^(dsAttrTypeNative:)?$2: //p" | head -1; }
in_group() { dseditgroup -o checkmember -m "$1" "$2" >/dev/null 2>&1; }
check() {
  b=""
  [ "$(attr /Users/$U UniqueID)" = $ID ] || b="$b UniqueID"
  [ "$(attr /Users/$U PrimaryGroupID)" = $ID ] || b="$b PrimaryGroupID"
  [ "$(attr /Groups/$U PrimaryGroupID)" = $ID ] || b="$b group"
  [ "$(attr /Users/$U UserShell)" = /bin/zsh ] || b="$b shell"
  [ "$(attr /Users/$U NFSHomeDirectory)" = $H ] || b="$b home-path"
  [ "$(attr /Users/$U Password)" = '*' ] || b="$b password-not-*"
  [ "$(attr /Users/$U IsHidden)" = 1 ] || b="$b not-hidden"
  [ "$(stat -f '%Su:%Sg %Lp' $H 2>/dev/null)" = "$U:$U 700" ] || b="$b home=$(stat -f '%Su:%Sg %Lp' $H 2>/dev/null)"
  for g in admin staff wheel _developer; do in_group $U $g && b="$b in-$g"; done
  printf '%s' "$b"
}
u=no; g=no; h=no
dscl . -read /Users/$U >/dev/null 2>&1 && u=yes
dscl . -read /Groups/$U >/dev/null 2>&1 && g=yes
[ -e $H ] && h=yes
if [ $u$g$h = nonono ]; then
  [ -z "$(dscl . -search /Users UniqueID $ID)" ] && [ -z "$(dscl . -search /Groups PrimaryGroupID $ID)" ] || { echo "STOP: ID $ID is taken; nothing changed. Tell ZEO-RT."; exit 1; }
  dseditgroup -o create -i $ID -r "zeodev (shared interim development account, R-38 s.4)" $U &&
  dscl . -create /Users/$U && dscl . -create /Users/$U UniqueID $ID && dscl . -create /Users/$U PrimaryGroupID $ID &&
  dscl . -create /Users/$U UserShell /bin/zsh && dscl . -create /Users/$U NFSHomeDirectory $H &&
  dscl . -create /Users/$U RealName "zeodev (development streams)" && dscl . -create /Users/$U Password '*' &&
  dscl . -create /Users/$U IsHidden 1 &&
  mkdir $H && chown $U:$U $H && chmod 700 $H ||
  { echo "STOP: creation failed part-way; run the Z-1 undo, then this step again."; exit 1; }
  echo "== created user $U ($ID) and its home"
elif [ $u$g$h = yesyesyes ] && [ -z "$(check)" ]; then
  echo "== $U already exists as Z-1 makes it"
else
  echo "STOP: half-done state (user=$u group=$g home=$h;$(check)); nothing changed. Run the Z-1 undo, then this again."; exit 1
fi
# SSH: the iMac key, and the right to log in over SSH if the Mac limits it to a group.
install -d -o $U -g $U -m 700 $H/.ssh
AK=$H/.ssh/authorized_keys
[ -e $AK ] || install -o $U -g $U -m 600 /dev/null $AK
grep -qxF "$IMAC_KEY" $AK || printf '%s\n' "$IMAC_KEY" >> $AK
chown $U:$U $AK; chmod 600 $AK
if dscl . -read /Groups/com.apple.access_ssh >/dev/null 2>&1; then in_group $U com.apple.access_ssh || dseditgroup -o edit -a $U -t user com.apple.access_ssh; fi
# matormini's host key, pinned; and how zeodev reaches matormini (only with the move key).
KH=$H/.ssh/known_hosts_matormini
printf 'mac-mini,mac-mini.local,mac-mini.tail29b7b0.ts.net,100.123.206.49,10.136.146.103 %s\n' "$MATORMINI_HOSTKEY" > $KH
CF=$H/.ssh/config
[ -e $CF ] || cat > $CF <<'CFG'
Host matormini
  HostName mac-mini
  User rodbot
  IdentityFile ~/.ssh/move_matormini_ed25519
  IdentitiesOnly yes
  UserKnownHostsFile ~/.ssh/known_hosts_matormini
  StrictHostKeyChecking yes
  ForwardAgent no
  ForwardX11 no
CFG
chown $U:$U $KH $CF; chmod 600 $KH $CF
# The move key: made as zeodev, so its private half is born there and never shown.
if [ ! -e $MK ]; then
  ( cd /private/tmp && sudo -u $U -H /usr/bin/ssh-keygen -q -t ed25519 -N '' -C 'zeodev@eng-uk-0006 move key (to rodbot@matormini)' -f $MK </dev/null ) || { echo "STOP: ssh-keygen failed"; exit 1; }
  echo "== made the move key as $U"
fi
echo "--- readback (paste this back to ZEO-RT)"
id $U
for k in UniqueID PrimaryGroupID UserShell NFSHomeDirectory IsHidden Password; do printf '  %s: %s\n' $k "$(attr /Users/$U $k)"; done
echo "  groups that could give it rights: $(for g in admin staff wheel _developer com.apple.access_ssh; do in_group $U $g && printf '%s ' $g; done)"
echo "  Pomar groups it is in: $(id -Gn $U | tr ' ' '\n' | grep -i pomar | tr '\n' ' ')(none if empty)"
ls -ld $H $H/.ssh; ls -l $H/.ssh
echo "  login key: $(ssh-keygen -lf $AK | awk '{print $1, $2, $NF}')"
echo "  matormini host key pinned: $(awk '{print $2, $3}' $KH | ssh-keygen -lf - | awk '{print $2}')"
echo "  move key (public half, for step Z-2 on matormini):"
echo "    $(cat $MK.pub)"
echo "    $(ssh-keygen -lf $MK.pub)"
echo "  the MacBook's addresses: tailnet 100.125.183.112, LAN $(ipconfig getifaddr en0 2>/dev/null) $(ipconfig getifaddr en1 2>/dev/null)"
echo "  disk: $(df -h / | tail -1 | awk '{print $5" used, "$4" free"}')"
echo "  zclaude launchers found: $(ls -1 /usr/local/bin/zclaude* /opt/homebrew/bin/zclaude* /Users/rodbot/.local/bin/zclaude* /Users/rodbot/bin/zclaude* 2>/dev/null | tr '\n' ' ')(none if empty)"
nosudo=$(sudo -u $U -H /usr/bin/sudo -n true 2>&1 >/dev/null && echo SUCCEEDS || echo fails)
echo "  as $U, sudo -n true: $nosudo"
for p in /Users/rodbot /Users/zeobuild /Users/riverar /private/var/pomar; do printf '  as %s, list %s: %s\n' $U $p "$( (cd /private/tmp && sudo -u $U /bin/ls $p) >/dev/null 2>&1 && echo YES || echo no)"; done
b="$(check)"; [ "$nosudo" = fails ] || b="$b sudo"
for p in /Users/rodbot /Users/zeobuild /private/var/pomar; do (cd /private/tmp && sudo -u $U /bin/ls $p) >/dev/null 2>&1 && b="$b reads-$p"; done
[ -z "$b" ] && echo "STEP Z-1 OK" || echo "STEP Z-1 NOT OK:$b"
