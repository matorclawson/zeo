#!/bin/bash
# ZEO-RT zeodev setup, step Z-3 v2 (R-37 amendment 1 s.3.5-3.6, ruling r6 s.3, note r7 s.4, ruling r9 s.1), written
# from Z-3a's read. v2: the token must carry exactly repo and read:org (checked, not only printed); a failed fetch stops
# like a failed clone. `gh auth setup-git` writes a credential helper into ~zeodev/.gitconfig; it is harmless when
# GH_CONFIG_DIR is unset (it fails closed), and the undo leaves it (recorded in the host index).
#   1. the launcher: a root-owned copy of Pomar's zclaude-mbp v2 (pinned by sha256) at /usr/local/bin/zclaude-mbp;
#   2. ZEO-RT's GitHub seat: ~zeodev/.config/zeo-seats/matorclawson-rodriveracom (the launcher's seat folder);
#      the classic token zeodev-mbp-interim is typed by the operator at a HIDDEN prompt and stored by gh in
#      that folder (--insecure-storage, file mode 600); nothing else ever holds it;
#   3. ZEO-RT's two checkouts, cloned as zeodev over HTTPS: zero-employee, and the org records at records/zeo-rt;
#   4. the data volume read before and after (Pomar's floor: below 85%).
# Every check tests an exit status only. Safe to run again: done parts are read back, not redone.
#   Run on the MacBook, as riverar with sudo, in an interactive session (it asks for the token):
#     sudo bash zd3-seat.sh
set -u
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || { echo "STOP: this is not the MacBook (eng-uk-0006)"; exit 1; }
[ "$(id -u)" = 0 ] || { echo "STOP: run it with sudo"; exit 1; }
[ "${SUDO_USER:-}" = riverar ] || { echo "STOP: run it as riverar with sudo"; exit 1; }
cd /
U=zeodev; H=/Users/$U
SRC=/Users/rodbot/zeo/bin/zclaude; LAUNCHER=/usr/local/bin/zclaude-mbp
LAUNCHER_SHA=d8647736e4ba42a223eb0677b89ec02e5ff861c69d32492a1fee412abb676ebc
GH=/opt/homebrew/bin/gh; GIT=/usr/bin/git
SEAT=matorclawson-rodriveracom; SD=$H/.config/zeo-seats/$SEAT
CODE=$H/code/zeroemployeeorg
asU() { ( cd /private/tmp && sudo -u $U -H /usr/bin/env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin:/opt/homebrew/bin HOME=$H GH_CONFIG_DIR=$SD GIT_TERMINAL_PROMPT=0 "$@" ); }
disk() { df -h /System/Volumes/Data | tail -1 | awk '{print $5}'; }
echo "host: $(scutil --get LocalHostName)   by: $SUDO_USER   $(date -u +%FT%TZ)   data volume: $(disk) used"
[ "$(id -u $U 2>/dev/null)" = 505 ] || { echo "STOP: zeodev (505) missing; Z-1 first."; exit 1; }
[ "$(disk | tr -d %)" -lt 85 ] || { echo "STOP: the data volume is at $(disk); Pomar's floor is 85%. Nothing changed."; exit 1; }

# 1. The launcher.
for d in /usr /usr/local; do
  [ "$(stat -f '%Su' $d)" = root ] && [ $(( 0$(stat -f '%Lp' $d) & 022 )) = 0 ] || { echo "STOP: $d is $(stat -f '%Su:%Sg %Lp' $d); nothing changed."; exit 1; }
done
if [ -d /usr/local/bin ]; then
  [ "$(stat -f '%Su' /usr/local/bin)" = root ] && [ $(( 0$(stat -f '%Lp' /usr/local/bin) & 022 )) = 0 ] || { echo "STOP: /usr/local/bin is $(stat -f '%Su:%Sg %Lp' /usr/local/bin); nothing changed."; exit 1; }
else install -d -o root -g wheel -m 755 /usr/local/bin; fi
if [ -e $LAUNCHER ] && [ "$(shasum -a 256 $LAUNCHER | cut -d' ' -f1)" = $LAUNCHER_SHA ]; then
  echo "== $LAUNCHER already in place"
else
  [ "$(shasum -a 256 $SRC | cut -d' ' -f1)" = $LAUNCHER_SHA ] || { echo "STOP: $SRC is not the zclaude-mbp v2 Z-3a read (sha256 differs); nothing changed. Tell ZEO-RT."; exit 1; }
  T=$(mktemp /usr/local/bin/.zclaude-mbp.XXXXXX) && cp $SRC $T && chown root:wheel $T && chmod 755 $T &&
  [ "$(shasum -a 256 $T | cut -d' ' -f1)" = $LAUNCHER_SHA ] && mv $T $LAUNCHER && echo "== installed $LAUNCHER (root-owned copy of Pomar's zclaude-mbp v2)" ||
    { rm -f "$T"; echo "STOP: could not install the launcher; nothing else changed."; exit 1; }
fi

# 2. The seat and its token.
install -d -o $U -g $U -m 700 $H/.config $H/.config/zeo-seats $SD
if asU $GH api user --jq .login >/dev/null 2>&1; then
  echo "== the seat is already signed in"
else
  echo
  echo "Paste the classic token zeodev-mbp-interim (it starts with ghp_). Nothing will show as you paste; then press Enter."
  IFS= read -r -s -p "token: " TOKEN </dev/tty; echo
  case "$TOKEN" in ghp_?*) ;; *) unset TOKEN; echo "STOP: that is not a classic token (ghp_...); nothing stored."; exit 1;; esac
  printf '%s\n' "$TOKEN" | asU $GH auth login --hostname github.com --git-protocol https --with-token --insecure-storage
  rc=$?; unset TOKEN
  [ $rc = 0 ] || { echo "STOP: gh refused the token (exit $rc); nothing else changed. Run this step again with a fresh token."; exit 1; }
  echo "== the seat is signed in"
fi
asU $GH auth setup-git --hostname github.com >/dev/null 2>&1 || { echo "STOP: gh auth setup-git failed"; exit 1; }
chown -R $U:$U $SD; chmod 700 $SD; find $SD -type f -exec chmod 600 {} +

# 3. ZEO-RT's checkouts.
install -d -o $U -g $U -m 700 $H/code $CODE
clone() { # dir url branch name email
  if [ -d $CODE/$1/.git ]; then asU $GIT -C $CODE/$1 fetch -q origin && echo "== $1: fetched" || { echo "STOP: fetch of $1 failed"; exit 1; }
  else asU $GIT clone -q --branch $3 $2 $CODE/$1 && echo "== $1: cloned ($3)" || { echo "STOP: clone of $1 failed"; exit 1; }; fi
  asU $GIT -C $CODE/$1 config user.name "$4"; asU $GIT -C $CODE/$1 config user.email "$5"
}
clone zero-employee https://github.com/rodriveracom/zero-employee.git main "Mator Clawson" "mator@aiautomators.club"
clone org-zeo-rt https://github.com/rodriveracom/org-zeroemployeeorg.git records/zeo-rt matorclawson "261499607+matorclawson@users.noreply.github.com"

echo "--- readback (paste this back to ZEO-RT)"
echo "  launcher: $(stat -f '%Su:%Sg %Lp' $LAUNCHER)  sha256 $(shasum -a 256 $LAUNCHER | cut -d' ' -f1)"
echo "  seat folder: $(stat -f '%Su:%Sg %Lp' $SD)   files: $(ls -A $SD | tr '\n' ' ')"
for f in $SD/hosts.yml $SD/config.yml; do [ -e $f ] && echo "    $(stat -f '%N %Su %Lp' $f)"; done
login=$(asU $GH api user --jq .login 2>/dev/null)
echo "  the seat's GitHub account (gh api user): ${login:-NONE}"
scopes=$(asU $GH api -i user 2>/dev/null | awk -F": " 'tolower($1)=="x-oauth-scopes"{print $2}' | tr -d "\r" | tr "," "\n" | tr -d " " | grep -v "^$" | sort | paste -sd, -)
echo "  the token's scopes: ${scopes:-NONE} (must be exactly read:org,repo)"
for r in zero-employee org-zeo-rt; do echo "  $r: $(asU $GIT -C $CODE/$r rev-parse --abbrev-ref HEAD 2>/dev/null) at $(asU $GIT -C $CODE/$r rev-parse --short HEAD 2>/dev/null), owner $(stat -f '%Su' $CODE/$r)"; done
echo "  data volume: $(disk) used"
b=""
[ "$(shasum -a 256 $LAUNCHER | cut -d' ' -f1)" = $LAUNCHER_SHA ] && [ "$(stat -f '%Su:%Sg %Lp' $LAUNCHER)" = "root:wheel 755" ] || b="$b launcher"
[ "$login" = matorclawson ] || b="$b github-login"
[ "$scopes" = "read:org,repo" ] || b="$b scopes"
[ "$(stat -f '%Su %Lp' $SD)" = "$U 700" ] || b="$b seat-folder"
for r in zero-employee org-zeo-rt; do asU $GIT -C $CODE/$r rev-parse HEAD >/dev/null 2>&1 || b="$b checkout-$r"; done
[ "$(disk | tr -d %)" -lt 85 ] || b="$b disk"
[ -z "$b" ] && echo "STEP Z-3 OK" || echo "STEP Z-3 NOT OK:$b"
