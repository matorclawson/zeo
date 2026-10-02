#!/bin/bash
# opCI4 v3: CI-4, POMAR's grant: zeo-ci (ZEO-RT's CI controller account, made
# by CI-1) joins pomarctl, the group of Pomar's control socket. Elders' notes
# r16 §3 and r26 §2.2; ruling of 2026-09-27 17:21Z §2 item 2 and §3 (the drain
# first); POMAR-SOW-04 §49.
# Run with sudo by the operator, on the MacBook, as ONE script:
#   sudo bash opCI4.sh grant   zeo-ci joins pomarctl, then the readbacks
#   sudo bash opCI4.sh check   the readbacks again, changing nothing
#   sudo bash opCI4.sh undo    zeo-ci leaves pomarctl, then the readbacks
#
# grant refuses, changing nothing, unless:
#   - zeo-ci is exactly as CI-1 makes it: uid and gid 460, shell /usr/bin/false,
#     home /private/var/zeo-ci (zeo-ci 0700), hidden, and in no group that
#     gives rights (admin, staff, wheel, _developer, com.apple.access_ssh);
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
in_group() { dseditgroup -o checkmember -m "$1" "$2" >/dev/null 2>&1; }
as_ci() { (cd /private/tmp && sudo -u "$U" "$@"); }

# ci1_ok: zeo-ci is exactly as CI-1 makes it.
ci1_ok() {
    local b=""
    [ "$(attr /Users/$U UniqueID)" = $ID ] || b="$b uid"
    [ "$(attr /Users/$U PrimaryGroupID)" = $ID ] || b="$b gid"
    [ "$(attr /Users/$U UserShell)" = /usr/bin/false ] || b="$b shell"
    [ "$(attr /Users/$U NFSHomeDirectory)" = $H ] || b="$b home-path"
    [ "$(attr /Users/$U IsHidden)" = 1 ] || b="$b not-hidden"
    [ "$(stat -f '%Su:%Sg %Lp' $H 2>/dev/null)" = "$U:$U 700" ] || b="$b home"
    for g in admin staff wheel _developer com.apple.access_ssh; do in_group $U $g && b="$b in-$g"; done
    [ -z "$b" ] && say OK "$U is as CI-1 makes it (uid/gid $ID, /usr/bin/false, $H 0700, hidden, in no group that gives rights)" || { bad "$U is not as CI-1 makes it:$b"; return 1; }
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
    as_ci test -r "$DATA" && bad "$U can read the data root" || say OK "$U cannot read the data root"
    as_ci test -r "$DATA/keys/result-signing.key" && bad "$U can read the signing key" || say OK "$U cannot read the signing key"
    as_ci /bin/ls "$P0" >/dev/null 2>&1 && bad "$U can list $P0" || say OK "$U cannot list $P0"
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
