# Pomar council correction packet — part 2/7

Response to #764 comment 5969669866. New draft bytes from local records commit `11a94ec29574d01e95c300b676c4ef314e313b79`. No host execution or clearance. Target remains `72f4b4fe`; order remains review → corrected upgrade → CI-1 v5 → corrected CI-4 → publication.

CI-4 must keep these three files together. The adapter uses the exact cleared CI-1 v5 baseline without executing creation code. CI-1 is unchanged and remains ZEO-RT-owned; its successful-upgrade and actual host-probe prerequisites remain.

### File: opCI4-v5.sh (10984 bytes; SHA-256 89bf2d53b215964dc996827b5d2be870c3fdf63b2c8c1c75965cbf75c8eb3e03)

````bash
#!/bin/bash
# opCI4 v5: CI-4, POMAR's grant: zeo-ci (ZEO-RT's CI controller account, made
# v5 (#764 5969669866): revalidate the complete cleared CI-1 v5 baseline,
# including sudo/access policy, through the pinned read-only adapter. Supply
# ci1-v5-readonly.sh and unchanged zci1-account-v5.sh beside this script.
# by CI-1) joins pomarctl, the group of Pomar's control socket. Elders' notes
# r16 §3 and r26 §2.2; ruling of 2026-09-27 17:21Z §2 item 2 and §3 (the drain
# first); POMAR-SOW-04 §49.
# Run with sudo by the operator, on the MacBook, as ONE script:
#   sudo bash opCI4.sh grant   zeo-ci joins pomarctl, then the readbacks
#   sudo bash opCI4.sh check   the readbacks again, changing nothing
#   sudo bash opCI4.sh undo    zeo-ci leaves pomarctl, then the readbacks
#
# grant refuses, changing nothing, unless:
#   - zeo-ci passes the exact pinned CI-1 v5 account, home, group, sudo and
#     access checks; sensitive-group lookups additionally remain fail-closed;
#   - the permanent daemon runs the upgraded build (the install record's pin
#     is UPGRADED, check_ok names it) and its capacity reports a drain state:
#     the drain is a precondition of a second submitter;
#   - pomarctl's only member is rodbot.
# The readbacks, as zeo-ci, each told apart by its answer: it reaches the
# control socket (capacity) and ci-zero-employee's validation; in this
# single-class deployment another class answers "no job class" (the
# configuration, not caller-specific authorisation); drain and evict are
# unavailable through the control API (404); and it
# cannot reach the owner's socket, read the data root or the signing key, or
# list /private/var/pomar. Nothing here makes, reads or moves a key or a token.
# Every FAIL counts in the final line and the exit status. Logged to /Users/Shared/zeo-prep/.
# v4 (the council's note of 2026-10-02 05:57Z §2, on CI-1, applied here too): a
# failed probe is never read as absence or denial. Group membership is read
# from dsmemberutil's words, and a lookup that fails is a FAIL. Each "cannot"
# readback first checks its target exists and that commands run as zeo-ci, and
# counts only an exact "Permission denied".
set -u
UPGRADED=72f4b4fe4ea3a311ad6910bf97f0547e664bfe24   # the upgrade's NEWPIN (opP-v10; POMAR-SOW-04 §46, §54)
U=zeo-ci; ID=460; H=/private/var/zeo-ci
G=pomarctl
CLASS=ci-zero-employee   # the one class the upgraded daemon configures (opP-v9)
BIN=/usr/local/libexec/pomar
P0=/private/var/pomar
DATA=$P0/data
CTL=$P0/run/ctl.sock
RECORD=$P0/install-record
TS=$(date -u +%Y%m%dT%H%M%SZ)
MODE=${1:-}
HERE=$(cd "$(dirname "$0")" && pwd)
CI1_CHECK=$HERE/ci1-v5-readonly.sh
CI1_SOURCE=$HERE/zci1-account-v5.sh
LOG=/Users/Shared/zeo-prep/pomar-opCI4-${MODE:-none}-$TS.log
mkdir -p /Users/Shared/zeo-prep
exec > >(tee -a "$LOG") 2>&1
FAILED=0
say() { printf '%-5s %s\n' "$1" "$2"; }
bad() { say FAIL "$1"; FAILED=1; }
finish() { say DONE "opCI4 $MODE finished (failed=$FAILED). Log: $LOG. Say 'CI-4 $MODE done' in the chat, or 'stuck at CI-4 $MODE'."; exit $FAILED; }

case "$MODE" in grant|check|undo) ;; *) say FAIL "usage: sudo bash opCI4.sh grant | check | undo"; exit 2 ;; esac
[ "$(id -u)" = 0 ] || { say FAIL "run it with sudo (as shown in the runbook)"; exit 1; }
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || { say FAIL "this runs on the MacBook (ENG-UK-0006)"; exit 1; }
cd /
say INFO "opCI4 $MODE $TS on macOS $(sw_vers -productVersion)"

rec() { grep -m1 "^$1=" "$RECORD" 2>/dev/null | cut -d= -f2-; }
attr() { dscl . -read "$1" "$2" 2>/dev/null | sed -nE "s/^(dsAttrTypeNative:)?$2: //p" | head -1; }
members() { dscl . -read /Groups/$G GroupMembership 2>/dev/null | cut -d: -f2 | xargs; }
# member USER GROUP: 0 a member, 1 not a member, 2 the probe failed. Told apart
# by dsmemberutil's words, never by an exit status alone, so a failed lookup is
# never read as "not a member" (the council's note of 2026-10-02 05:57Z §2).
member() {
    local out
    out=$(dsmemberutil checkmembership -U "$1" -G "$2" 2>&1)
    case "$out" in
        "user is a member of the group") return 0 ;;
        "user is not a member of the group") return 1 ;;
        *) say INFO "the membership of $1 in $2 could not be read: $(printf '%s' "$out" | tr '\n' ' ')"; return 2 ;;
    esac
}
# in_group USER GROUP: as member, but a failed probe is a FAIL and ends the run.
in_group() {
    member "$1" "$2"
    case $? in 0) return 0 ;; 1) return 1 ;; esac
    bad "could not tell whether $1 is in $2: nothing changed"; finish
}
as_ci() { (cd /private/tmp && sudo -u "$U" "$@"); }

# ci1_ok: zeo-ci is exactly as CI-1 makes it.
ci1_ok() {
    local b=""
    [ -f "$CI1_CHECK" ] && [ ! -L "$CI1_CHECK" ] || { bad "the read-only CI-1 v5 adapter is missing or not a regular file"; return 1; }
    /bin/bash "$CI1_CHECK" "$CI1_SOURCE" || { bad "$U failed the pinned CI-1 v5 read-only baseline: no membership changed"; return 1; }
    # These are additional qualified membership probes, not another definition
    # of CI-1's baseline. A missing/unreadable SSH access group still refuses.
    for g in admin staff wheel _developer com.apple.access_ssh; do member $U $g; case $? in 0) b="$b in-$g" ;; 2) b="$b unreadable-$g" ;; esac; done
    [ -z "$b" ] && say OK "$U passes CI-1 v5 and qualified sensitive-group probes" || { bad "$U failed the sensitive-group prerequisite:$b"; return 1; }
}

# daemon_ok: the upgraded build runs, and it has the drain.
daemon_ok() {
    local ck cap
    [ "$(rec pin)" = "$UPGRADED" ] || { bad "the daemon's record says pin $(rec pin), not the upgraded $UPGRADED: run the upgrade first"; return 1; }
    ck=$(rec check_ok)
    [ "${ck#* }" = "$UPGRADED" ] || { bad "the readbacks have not passed on $UPGRADED (check_ok: ${ck:-none}): run opP check first"; return 1; }
    cap=$(cd /private/tmp && sudo -u rodbot "$BIN/pomar" attempt capacity -socket "$CTL" 2>/dev/null)
    printf '%s' "$cap" | jq -e 'has("draining")' >/dev/null 2>&1 && say OK "the daemon runs $UPGRADED and reports its drain state (draining: $(printf '%s' "$cap" | jq -r .draining))" || { bad "the daemon's capacity has no drain state: it is not the upgraded build"; return 1; }
}

# readbacks: what zeo-ci can and cannot do; WANT is "member" or "not". Each
# refusal is told apart by its answer (the council's advice on CI-4, relayed
# at 20:36Z 2026-09-30): a permission failure is the socket refusing the
# connection; a 404 is the control socket having no such route; a 400 is a
# validation refusal after the class was accepted, or no such class.
readbacks() {
    local want=$1 m out
    dscacheutil -flushcache
    m=$(members)
    if [ "$want" = member ]; then
        [ "$m" = "rodbot $U" ] || [ "$m" = "$U rodbot" ] && say OK "$G's members are rodbot and $U" || bad "$G's members are: $m"
        as_ci "$BIN/pomar" attempt capacity -socket "$CTL" >/dev/null 2>&1 && say OK "$U reaches the control socket (capacity)" || bad "$U cannot reach the control socket"
        # The class: a start in ci-zero-employee gets as far as validation (an
        # invalid id, so nothing is created); a start in another class is refused.
        out=$(as_ci "$BIN/pomar" attempt start -socket "$CTL" -class "$CLASS" -id BAD_ID -- true 2>&1)
        case "$out" in *"400 Bad Request: manager: invalid attempt id"*) say OK "$U is admitted to $CLASS's validation (an invalid id: 400, nothing created)" ;; *) bad "a start in $CLASS as $U did not reach validation: $out" ;; esac
        out=$(as_ci "$BIN/pomar" attempt start -socket "$CTL" -class ci-other -id ci4-probe -- true 2>&1)
        case "$out" in *"400 Bad Request: manager: no job class"*) say OK "another class is not available to $U: this deployment configures one class (400 no job class). This shows the configuration, not caller-specific authorisation" ;; *) bad "a start in another class as $U was not refused as no such class: $out" ;; esac
        out=$(as_ci "$BIN/pomar" attempt drain -socket "$CTL" 2>&1)
        case "$out" in *"404 Not Found"*) say OK "drain is unavailable to $U through the control API (404)" ;; *) bad "a drain through the control socket as $U: $out" ;; esac
        out=$(as_ci "$BIN/pomar" attempt evict -socket "$CTL" 2>&1)
        case "$out" in *"404 Not Found"*) say OK "eviction is unavailable to $U through the control API (404)" ;; *) bad "an eviction through the control socket as $U: $out" ;; esac
    else
        [ "$m" = rodbot ] && say OK "$G's only member is rodbot" || bad "$G's members are: $m"
        out=$(as_ci "$BIN/pomar" attempt capacity -socket "$CTL" 2>&1)
        case "$out" in *"permission denied"*) say OK "$U cannot connect to the control socket (permission denied)" ;; *) bad "$U and the control socket: $out" ;; esac
    fi
    out=$(as_ci "$BIN/pomar" attempt list -root "$DATA" 2>&1)
    case "$out" in *"permission denied"*) say OK "$U cannot reach the owner's socket (permission denied)" ;; *) bad "$U and the owner's socket: $out" ;; esac
    # Access, told apart from a probe that failed (the council's note of
    # 2026-10-02 05:57Z §2): each target exists, as root; commands do run as
    # zeo-ci; and only an exact "Permission denied" counts as no access. The
    # key is opened for 0 bytes, so nothing of it is ever read.
    as_ci /usr/bin/true || { bad "nothing runs as $U: the access readbacks below would prove nothing"; return 1; }
    denied "list the data root" /bin/ls "$DATA"
    denied "open the signing key" /usr/bin/head -c 0 "$DATA/keys/result-signing.key"
    denied "list $P0" /bin/ls "$P0"
}

# denied WHAT CMD TARGET: as zeo-ci, CMD on TARGET must fail with exactly
# "Permission denied"; TARGET must exist, checked as root first.
denied() {
    local what=$1 out
    shift
    [ -e "${@: -1}" ] || { bad "${@: -1} does not exist, so '$U cannot $what' would prove nothing"; return; }
    out=$(as_ci "$@" 2>&1 >/dev/null)
    case "$out" in
        *"Permission denied"*) say OK "$U cannot $what (Permission denied)" ;;
        "") bad "$U can $what" ;;
        *) bad "$U and '$what': not a permission refusal, so it proves nothing: $out" ;;
    esac
}

if [ "$MODE" = check ]; then
    if in_group $U $G; then readbacks member; else readbacks not; fi
    finish
fi

if [ "$MODE" = undo ]; then
    if in_group $U $G; then
        dseditgroup -o edit -d $U -t user $G && say OK "$U left $G" || bad "could not remove $U from $G"
    else
        say INFO "$U is not in $G: nothing to undo"
    fi
    readbacks not
    finish
fi

# grant
dscl . -read /Users/$U >/dev/null 2>&1 || { bad "$U does not exist: CI-1 makes it (ZEO-RT's step, after D-8)"; finish; }
ci1_ok || finish
daemon_ok || finish
if in_group $U $G; then
    say INFO "$U is already in $G: going straight to the readbacks"
else
    [ "$(members)" = rodbot ] || { bad "$G's members are '$(members)', not rodbot alone: it will not add to that"; finish; }
    dseditgroup -o edit -a $U -t user $G && say OK "$U joined $G" || { bad "could not add $U to $G"; finish; }
fi
readbacks member
finish

````

### File: ci1-v5-readonly.sh (2095 bytes; SHA-256 e08413b2a46d2abc565e881d0707aa63cd8f2e0361a024f58faae58fd198aadd)

````bash
#!/bin/bash
# Read-only adapter for the cleared ZEO-RT CI-1 v5 baseline, #764 5969669866.
# The reviewed CI-1 file is unchanged. Copy and hash it before extracting its
# exact helpers and final policy/access probes; never run its creation branch.
# Usage, alongside CI-4: sudo bash ci1-v5-readonly.sh zci1-account-v5.sh
set -u
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
EXPECTED=ecf1f61a1252194beb7c89c906e34e254568b972170f7d6e8ca4fc52d2cbfb64
[ $# = 1 ] || { echo 'STOP: read-only CI-1 v5 check needs its pinned source'; exit 2; }
[ "$(id -u)" = 0 ] && [ "${SUDO_USER:-}" = riverar ] || { echo 'STOP: run the read-only check as riverar with sudo'; exit 1; }
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || { echo 'STOP: wrong host'; exit 1; }
[ -f "$1" ] && [ ! -L "$1" ] || { echo 'STOP: CI-1 source must be a regular non-symlink file'; exit 1; }
work=$(mktemp -d /private/tmp/pomar-ci1check.XXXXXX) || exit 1
trap 'rm -f "$work/source" "$work/helpers" "$work/probes"; rmdir "$work"' EXIT
cp "$1" "$work/source" || exit 1
digest=$(shasum -a 256 "$work/source") || exit 1
[ "${digest%% *}" = "$EXPECTED" ] || { echo 'STOP: CI-1 v5 source hash differs; no account probe or mutation performed'; exit 1; }

# The settings, helpers and ALLOWED list come from those exact source bytes.
awk '
  /^U=zeo-ci; ID=460; H=/ { print; settings++ }
  /^attr\(\) / { copying=1 }
  /^u=\$\(record \/Users\/\$U\)/ { copying=0; end++ }
  copying { print }
  END { if (settings != 1 || end != 1) exit 1 }
' "$work/source" > "$work/helpers" || exit 1
awk '
  /^b="\$\(baseline\)"$/ { copying=1; begin++ }
  /^if \[ -z "\$b" \]; then$/ { copying=0; end++ }
  copying { print }
  END { if (begin != 1 || end != 1) exit 1 }
' "$work/source" > "$work/probes" || exit 1
. "$work/helpers"
u=$(record /Users/$U) || exit 1
g=$(record /Groups/$U) || exit 1
[ "$u$g" = yesyes ] || { echo 'STOP: complete CI-1 user and primary-group records are required; nothing created'; exit 1; }
. "$work/probes"
if [ -z "$b" ]; then
    echo 'STEP CI-1 v5 READ-ONLY OK'
else
    echo "STEP CI-1 v5 READ-ONLY NOT OK:$b"
    exit 1
fi

````

### File: zci1-account-v5.sh (10597 bytes; SHA-256 ecf1f61a1252194beb7c89c906e34e254568b972170f7d6e8ca4fc52d2cbfb64)

````bash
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

````
