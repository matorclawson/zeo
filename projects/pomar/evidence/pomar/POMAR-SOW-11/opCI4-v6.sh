#!/bin/bash
# opCI4 v6: CI-4, POMAR's grant: zeo-ci (ZEO-RT's CI controller account, made
# v6 (#764 5970924527): the cleared macOS-compatible signing-key probe opens
# file descriptor 3 without reading or printing bytes; use check after v5 grant.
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
    # key is opened on descriptor 3 without reading or printing any bytes.
    as_ci /usr/bin/true || { bad "nothing runs as $U: the access readbacks below would prove nothing"; return 1; }
    denied "list the data root" /bin/ls "$DATA"
    denied "open the signing key" /bin/sh -c 'exec 3<"$1"' sh "$DATA/keys/result-signing.key"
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
