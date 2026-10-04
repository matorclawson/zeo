#!/bin/bash
# ZEO-RT, CI-1 v5, 2026-10-02: the CI controller's service account zeo-ci on the MacBook (eng-uk-0006).
# v5 answers the council's v4 review (#729 5959706866 Q4): group membership is checked against a fixed,
#   justified allowlist (ALLOWED below), not against what `nobody` is in; the ACL probe checks that `ls`
#   succeeded before reading it; a failed mutation says the failed step may have partially changed state.
# For CI-4 (POMAR #728). Order: v11 -> CI-1 -> CI-4. Run it after opP-v11, which sets /private/var/pomar
# to 0711. v2 answered the council's four findings (#728 5946412854); v3 read membership as CI-4 v4 does.
# v4 answers the council's two corrections and two narrowings (#729 5958238132):
#   - a partial or failed state is reported exactly and never sent to an undo: this script can't prove
#     who made a pre-existing resource, and a failed creation lists only what this run made;
#   - the home must be a real directory, not a symlink (a dangling one is detected), with no ACL entry;
#   - group membership is checked as a whole: zeo-ci's effective groups (id -Gn) may be only its own,
#     pomarctl (after CI-4), and the groups macOS gives every account (v5: a fixed list, ALLOWED);
#   - the access probes show directory-listing denial only, and say so.
# Makes user and group zeo-ci: hidden; no password (Password "*"); shell /usr/bin/false, so no login and
#   no SSH; its own group; home /private/var/zeo-ci, 700. Nothing of Pomar's (UID/GID 410-419,
#   /private/var/pomar*) or the provisioner's (600-699) is touched. ID 460; it STOPs if taken.
# No credential is made here (CI-3 makes keys inside this account).
# Safe to run again: an account exactly as CI-1 makes it (plus CI-4's pomarctl) is only read back.
#   Run on the MacBook, as riverar:   /usr/bin/sudo /bin/bash --noprofile --norc ~/zci1-account.sh
set -u
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || { echo "STOP: this is not the MacBook (eng-uk-0006)"; exit 1; }
[ "$(id -u)" = 0 ] || { echo "STOP: run it with sudo"; exit 1; }
[ "${SUDO_USER:-}" = riverar ] || { echo "STOP: run it as riverar with sudo"; exit 1; }
cd /
U=zeo-ci; ID=460; H=/private/var/zeo-ci
echo "host: $(scutil --get LocalHostName)   by: $SUDO_USER   $(date -u +%FT%TZ)"
attr() { dscl . -read "$1" "$2" 2>/dev/null | sed -nE "s/^(dsAttrTypeNative:)?$2: //p" | head -1; }
# membership USER GROUP: member, not-member, no-such-group, or probe-failed, from dsmemberutil's words
# (compared in lower case); anything else, including a missing user, is a failed probe.
membership() {
  local out
  out=$(dsmemberutil checkmembership -U "$1" -G "$2" 2>&1)
  case "$(printf '%s' "$out" | tr 'A-Z' 'a-z')" in
    "user is a member of the group") echo member ;;
    "user is not a member of the group") echo not-member ;;
    *"the group "*" cannot be found"*) echo no-such-group ;;
    *) echo probe-failed ;;
  esac
}
# record PATH: yes or no; a failed lookup that isn't "record not found" STOPs.
record() {
  local err
  if err=$(dscl . -read "$1" RecordName 2>&1 >/dev/null); then echo yes; return; fi
  case "$err" in *eDSRecordNotFound*) echo no ;; *) echo "STOP: could not look up $1 ($err); nothing changed. Tell ZEO-RT." >&2; exit 1 ;; esac
}
# id_free: the ID is free only if both searches succeed and find nothing.
id_free() {
  local users groups
  users=$(dscl . -search /Users UniqueID $ID 2>&1) || { echo "STOP: the UniqueID search failed ($users)" >&2; exit 1; }
  groups=$(dscl . -search /Groups PrimaryGroupID $ID 2>&1) || { echo "STOP: the PrimaryGroupID search failed ($groups)" >&2; exit 1; }
  [ -z "$users" ] && [ -z "$groups" ]
}
# home_state: absent, or what the path is (a dangling symlink counts as present).
home_state() {
  if [ -L "$H" ]; then echo symlink
  elif [ -d "$H" ]; then echo directory
  elif [ -e "$H" ]; then echo other
  else echo absent; fi
}
# ALLOWED: every group zeo-ci may be in, each justified. Any other effective group STOPs for review.
#   zeo-ci                        its own primary group, made here;
#   pomarctl                      granted by CI-4 (POMAR's control socket), expected after it;
#   everyone, localaccounts       macOS puts every local account in these;
#   _lpoperator                   macOS nests localaccounts in it (printing), so every local account is in it;
#   com.apple.sharepoint.group.1-4  macOS file-sharing share-point groups, which nest everyone; measured on
#                                 this MacBook by POMAR (#728 5958723053) for every account, daemon and _pomar too.
ALLOWED="zeo-ci pomarctl everyone localaccounts _lpoperator com.apple.sharepoint.group.1 com.apple.sharepoint.group.2 com.apple.sharepoint.group.3 com.apple.sharepoint.group.4"
# extra_groups: zeo-ci's effective groups (id -Gn) not in ALLOWED. Prints them, or "PROBE-FAILED".
extra_groups() {
  local mine g out=""
  mine=$(id -Gn $U 2>/dev/null) || { echo PROBE-FAILED; return; }
  [ -n "$mine" ] || { echo PROBE-FAILED; return; }
  for g in $mine; do
    case " $ALLOWED " in *" $g "*) continue ;; esac
    out="$out $g"
  done
  printf '%s' "$out"
}
# home_acl: none, present, or probe-failed. Only a successful `ls -led` is read.
home_acl() {
  local out
  out=$(ls -led "$H" 2>/dev/null) || { echo probe-failed; return; }
  [ -n "$out" ] || { echo probe-failed; return; }
  [ -z "$(printf '%s\n' "$out" | sed 1d)" ] && echo none || echo present
}
# baseline: what CI-1 makes (CI-4's pomarctl is not a difference).
baseline() {
  local b="" extra
  [ "$(attr /Users/$U UniqueID)" = $ID ] || b="$b UniqueID"
  [ "$(attr /Users/$U PrimaryGroupID)" = $ID ] || b="$b PrimaryGroupID"
  [ "$(attr /Groups/$U PrimaryGroupID)" = $ID ] || b="$b group"
  [ "$(attr /Users/$U UserShell)" = /usr/bin/false ] || b="$b shell"
  [ "$(attr /Users/$U NFSHomeDirectory)" = $H ] || b="$b home-path"
  [ "$(attr /Users/$U Password)" = '*' ] || b="$b password-not-*"
  [ "$(attr /Users/$U IsHidden)" = 1 ] || b="$b not-hidden"
  [ "$(home_state)" = directory ] || b="$b home-is-$(home_state)"
  [ "$(stat -f '%Su:%Sg %Lp' $H 2>/dev/null)" = "$U:$U 700" ] || b="$b home=$(stat -f '%Su:%Sg %Lp' $H 2>/dev/null)"
  case "$(home_acl)" in none) ;; present) b="$b home-has-acl" ;; *) b="$b home-acl-probe-failed" ;; esac
  extra=$(extra_groups)
  case "$extra" in PROBE-FAILED) b="$b group-probe-failed" ;; "") ;; *) b="$b extra-groups:${extra# }" ;; esac
  printf '%s' "$b"
}
u=$(record /Users/$U) || exit 1
g=$(record /Groups/$U) || exit 1
hs=$(home_state)
if [ $u$g = nono ] && [ "$hs" = absent ]; then
  id_free || { echo "STOP: ID $ID is taken; nothing changed. Tell ZEO-RT."; exit 1; }
  # Each mutation is recorded as it succeeds, so a failure names exactly what this run made.
  made=""
  step() { "$@" || { echo "STOP: creation failed at: $*"; echo "  completed by this run, in order:${made:- nothing}"; echo "  the failed step may have partially changed state. Do NOT run an undo before ZEO-RT reviews this output; paste it back."; exit 1; }; made="$made [$*]"; }
  step dseditgroup -o create -i $ID -r "zeo-ci (CI controller service account, R-38 s.4, r16 s.3)" $U
  step dscl . -create /Users/$U
  step dscl . -create /Users/$U UniqueID $ID
  step dscl . -create /Users/$U PrimaryGroupID $ID
  step dscl . -create /Users/$U UserShell /usr/bin/false
  step dscl . -create /Users/$U NFSHomeDirectory $H
  step dscl . -create /Users/$U RealName "zeo-ci (CI controller)"
  step dscl . -create /Users/$U Password '*'
  step dscl . -create /Users/$U IsHidden 1
  step mkdir $H
  step chown $U:$U $H
  step chmod 700 $H
  echo "== created user $U ($ID) and its home $H"
elif [ $u$g = yesyes ] && [ "$hs" != absent ]; then
  d="$(baseline)"
  if [ -n "$d" ]; then
    echo "STOP: $U exists but differs from the CI-1 baseline:$d. Nothing changed. Do NOT remove the account; tell ZEO-RT."
    exit 1
  fi
  echo "== $U already exists as CI-1 makes it"
else
  # Partial: this script can't prove who made what exists, so it reports and stops.
  echo "STOP: a partial state, not made by this run: user=$u group=$g home=$hs."
  [ "$hs" != absent ] && ls -led "$H" 2>&1 | sed 's/^/  /'
  echo "  Nothing changed. Do NOT run an undo; paste this back to ZEO-RT, who will establish who made each part first."
  exit 1
fi
echo "--- readback (paste all of this back to ZEO-RT)"
id $U
echo "  effective groups: $(id -Gn $U 2>&1)"
echo "  allowed groups: $ALLOWED"
echo "  home ACL: $(home_acl)"
for k in UniqueID PrimaryGroupID UserShell NFSHomeDirectory IsHidden Password; do printf '  %s: %s\n' $k "$(attr /Users/$U $k)"; done
printf '  %s in pomarctl: %s (granted by CI-4, expected after it)\n' $U "$(membership $U pomarctl)"
ls -led $H
b="$(baseline)"
# sudo: the probe shows only whether this one command runs without a password; the policy listing
# shows whether any rule grants zeo-ci anything.
nosudo=$(sudo -u $U -H /usr/bin/sudo -n true 2>&1 >/dev/null && echo "SUCCEEDS (passwordless sudo works)" || echo "fails (no passwordless sudo for this command)")
echo "  as $U, sudo -n true: $nosudo"
case "$nosudo" in SUCCEEDS*) b="$b passwordless-sudo" ;; esac
policy=$(sudo -l -U $U 2>&1)
echo "  sudo policy for $U (sudo -l -U):"; printf '%s\n' "$policy" | sed 's/^/    /'
# Judged by what sudo prints, not its exit status: "not allowed" means no rule; "may run" means a grant.
case "$policy" in
  *"is not allowed to run sudo"*) ;;
  *"may run the following"*) b="$b sudo-grant" ;;
  *) b="$b sudo-policy-probe-failed" ;;
esac
# Directory listing: a probe counts only if it ran. Only "Permission denied" is denial, and it shows
# only that zeo-ci can't list the directory, not that every file beneath it is unreadable.
sudo -u $U /usr/bin/true >/dev/null 2>&1 || { b="$b cannot-run-as-$U"; echo "  as $U: cannot run a command, so the listing checks below can't run"; }
[ -d /private/var/pomar ] || b="$b pomar-dir-absent"
for p in /Users/rodbot /Users/zeobuild /Users/riverar /Users/zeodev /private/var/pomar; do
  if [ ! -d "$p" ]; then printf '  %s: absent on this Mac, so not checked\n' "$p"; continue; fi
  out=$( (cd /private/tmp && sudo -u $U /bin/ls "$p") 2>&1 >/dev/null ); rc=$?
  if [ $rc -eq 0 ]; then printf '  as %s, list %s: YES (it can list it)\n' $U "$p"; b="$b lists-$p"
  else case "$out" in
    *"Permission denied"*) printf '  as %s, list %s: denied (listing only; files beneath are not tested)\n' $U "$p" ;;
    *) printf '  as %s, list %s: PROBE FAILED (%s)\n' $U "$p" "$out"; b="$b probe-failed-$p" ;;
  esac; fi
done
if [ -z "$b" ]; then
  echo "STEP CI-1 OK"
  exit 0
else
  echo "STEP CI-1 NOT OK:$b"
  exit 1
fi
