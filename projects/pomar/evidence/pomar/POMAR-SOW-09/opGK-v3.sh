#!/bin/bash
# opGK v3 (DRAFT, for the elders' read): the gateway key POMAR's seat uses for
# v3 (#764 5969669866): public-file reads run as rodbot, require a regular
# non-symlink file, validate an ed25519 public key, and report only validated
# key fields/fingerprints. Untrusted comments and arbitrary bytes never print.
# the cross-host inbox (POMAR-SOW-04 §44; the council's ruling of 2026-10-01
# 23:11Z §7). Key generation and binding are Rod's acts: the stream never
# makes, copies, moves or reads a key.
# Run with sudo by the operator, on the MacBook, as ONE script:
#   sudo bash opGK.sh make            one ed25519 key for rodbot; prints only
#                                     its public half and fingerprint
#   sudo bash opGK.sh pin HOST FPR    pins the gateway's host key, only if the
#                                     key HOST serves has fingerprint FPR (the
#                                     one ZEO-RT gives when it binds the key)
#   sudo bash opGK.sh show            the public half, both fingerprints, the
#                                     modes; changes nothing
#   sudo bash opGK.sh retire          LOCAL retirement: moves both halves aside,
#                                     kept, rodbot's, 0600; never deletes them
#
# retire is local retirement only (the council's note of 2026-10-02 17:55Z
# §3). Effective revocation also needs ZEO-RT to remove or disable the key's
# line on the gateway host and the Operator to revoke the live session; then
# POMAR verifies, and records, that the retired key is refused (the procedure
# is in gateway-contract.md §7). retire prints the fingerprint to give ZEO-RT.
#
# make refuses, changing nothing, if either key file exists: it never replaces
# a key. The key is made by ssh-keygen running as rodbot under umask 077, so
# the private half is created 0600 and rodbot's from its first byte; it is
# never printed, copied or read by this script. It has no passphrase: the
# client runs unattended, and the gateway's forced command limits the key to
# five verbs for one seat (SOW-41 §12). The public half goes to ZEO-RT, and
# nothing else leaves the MacBook.
# pin refuses, writing nothing, unless the key HOST serves now has exactly the
# fingerprint FPR; the pin file is created 0600, rodbot's, and the client
# trusts no other (StrictHostKeyChecking=yes, no global known hosts).
# Every FAIL counts in the final line and the exit status. Logged to /Users/Shared/zeo-prep/.
set -u
U=rodbot
H=/Users/rodbot
SSHD=$H/.ssh
KEY=$SSHD/pomar-gateway_ed25519
KH=$SSHD/pomar-gateway_known_hosts
TS=$(date -u +%Y%m%dT%H%M%SZ)
MODE=${1:-}
LOG=/Users/Shared/zeo-prep/pomar-opGK-${MODE:-none}-$TS.log
mkdir -p /Users/Shared/zeo-prep
exec > >(tee -a "$LOG") 2>&1
FAILED=0
say() { printf '%-5s %s\n' "$1" "$2"; }
bad() { say FAIL "$1"; FAILED=1; }
finish() { say DONE "opGK $MODE finished (failed=$FAILED). Log: $LOG. Say 'GK $MODE done' in the chat, or 'stuck at GK $MODE'."; exit $FAILED; }

case "$MODE" in
    make|show|retire) [ $# = 1 ] || { say FAIL "usage: sudo bash opGK.sh $MODE"; exit 2; } ;;
    pin) [ $# = 3 ] || { say FAIL "usage: sudo bash opGK.sh pin HOST SHA256:FINGERPRINT"; exit 2; } ;;
    *) say FAIL "usage: sudo bash opGK.sh make | pin HOST FPR | show | retire"; exit 2 ;;
esac
[ "$(id -u)" = 0 ] || { say FAIL "run it with sudo (as shown in the runbook)"; exit 1; }
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || { say FAIL "this runs on the MacBook (ENG-UK-0006)"; exit 1; }
id -u "$U" >/dev/null 2>&1 || { say FAIL "no account $U"; exit 1; }
cd /
say INFO "opGK $MODE $TS on macOS $(sw_vers -productVersion)"

as_u() { (cd "$H" && sudo -u "$U" /bin/sh -c 'umask 077 && exec "$@"' sh "$@"); }
# owner and mode of a path, as "user mode"
om() { stat -f '%Su %Lp' "$1" 2>/dev/null; }
# the fingerprint field of the first key in a public-key or known-hosts file
fpr() { ssh-keygen -l -E sha256 -f "$1" 2>/dev/null | awk 'NR == 1 { print $2 }'; }

# public_fields PATH key|host: exactly two validated output lines, produced
# wholly as rodbot. Validation uses the captured public bytes on stdin so a
# later pathname substitution cannot change what is validated or reported.
public_fields() {
    as_u /bin/sh -c '
        path=$1 kind=$2
        [ -f "$path" ] && [ ! -L "$path" ] || exit 1
        om=$(stat -f "%u %Lp" "$path") || exit 1
        uid=$(id -u) || exit 1
        case "$om" in "$uid 600"|"$uid 644") ;; *) exit 1 ;; esac
        [ "$kind" != host ] || [ "$om" = "$uid 600" ] || exit 1
        content=$(cat "$path") || exit 1
        nl="
"
        case "$content" in ""|*"$nl"*) exit 1 ;; esac
        set -f
        set -- $content
        if [ "$kind" = key ]; then
            [ $# -ge 2 ] || exit 1
            type=$1 blob=$2
        elif [ "$kind" = host ]; then
            [ $# = 3 ] || exit 1
            host=$1 type=$2 blob=$3
            case "$host" in ""|*[!a-z0-9.-]*) exit 1 ;; esac
            [ "${#host}" -le 253 ] || exit 1
        else exit 1; fi
        [ "$type" = ssh-ed25519 ] && [ "${#blob}" = 68 ] || exit 1
        case "$blob" in *[!A-Za-z0-9+/=]*) exit 1 ;; esac
        fpout=$(printf "%s %s\n" "$type" "$blob" | ssh-keygen -l -E sha256 -f /dev/stdin 2>/dev/null) || exit 1
        set -- $fpout
        [ $# -ge 4 ] && [ "$1" = 256 ] || exit 1
        fp=$2
        [ "${#fp}" = 50 ] || exit 1
        case "$fp" in SHA256:*) ;; *) exit 1 ;; esac
        tail=${fp#SHA256:}
        case "$tail" in *[!A-Za-z0-9+/]*) exit 1 ;; esac
        if [ "$kind" = key ]; then printf "%s %s\n%s\n" "$type" "$blob" "$fp"
        else printf "%s\n%s\n" "$host" "$fp"; fi
    ' sh "$1" "$2"
}

# sshdir_ok: rodbot's ~/.ssh exists, is rodbot's and 0700; made so if absent.
sshdir_ok() {
    if [ ! -e "$SSHD" ]; then
        as_u /bin/mkdir -m 0700 "$SSHD" || { bad "could not make $SSHD"; return 1; }
        say OK "made $SSHD (0700, $U)"
    fi
    [ -d "$SSHD" ] && [ ! -L "$SSHD" ] || { bad "$SSHD is not a plain directory"; return 1; }
    [ "$(om "$SSHD")" = "$U 700" ] || { bad "$SSHD is $(om "$SSHD"), want '$U 700'"; return 1; }
}

show() {
    local public
    if [ -e "$KEY" ]; then
        [ "$(om "$KEY")" = "$U 600" ] && say OK "the private half is $U's, 0600 (not read, not printed)" || bad "the private half is $(om "$KEY"), want '$U 600'"
    else
        say INFO "no key yet"
    fi
    if [ -e "$KEY.pub" ] || [ -L "$KEY.pub" ]; then
        public=$(public_fields "$KEY.pub" key) || { bad "the public half is not a validated regular non-symlink ed25519 public file readable as $U"; return 1; }
        say INFO "public half: ${public%%$'\n'*}"
        say INFO "key fingerprint: ${public#*$'\n'}"
    fi
    if [ -e "$KH" ] || [ -L "$KH" ]; then
        public=$(public_fields "$KH" host) || { bad "the host pin is not a validated regular non-symlink 0600 public file readable as $U"; return 1; }
        say OK "the host pin is $U's, 0600"
        say INFO "pinned host: ${public%%$'\n'*} ${public#*$'\n'}"
    else
        say INFO "no host pinned yet"
    fi
}

case "$MODE" in
make)
    sshdir_ok || finish
    if [ -e "$KEY" ] || [ -e "$KEY.pub" ] || [ -L "$KEY" ] || [ -L "$KEY.pub" ]; then
        bad "a key is already at $KEY: nothing replaced (show prints it)"
        finish
    fi
    as_u /usr/bin/ssh-keygen -q -t ed25519 -N '' -C pomar-gateway -f "$KEY" </dev/null || { bad "ssh-keygen failed"; finish; }
    say OK "made one ed25519 key, as $U, under umask 077"
    show
    say INFO "give ZEO-RT the public half above, and nothing else"
    ;;
pin)
    HOST=$2 WANT=$3
    printf '%s' "$HOST" | grep -Eq '^[a-z0-9]([a-z0-9.-]{0,251}[a-z0-9])?$' || { bad "HOST must be a plain host name"; finish; }
    printf '%s' "$WANT" | grep -Eq '^SHA256:[A-Za-z0-9+/]{43}$' || { bad "FPR must be SHA256: and 43 base64 characters"; finish; }
    sshdir_ok || finish
    [ -e "$KH" ] || [ -L "$KH" ] && { bad "a host is already pinned at $KH: nothing replaced (show prints it)"; finish; }
    T=$(mktemp -d /private/tmp/opGK.XXXXXX) || { bad "no temporary directory"; finish; }
    ssh-keyscan -4 -T 10 -t ed25519 "$HOST" 2>/dev/null | grep -v '^#' >"$T/scan"
    [ "$(grep -c . "$T/scan")" = 1 ] || { bad "$HOST served $(grep -c . "$T/scan") ed25519 host keys, want 1: nothing pinned"; rm -f "$T/scan"; rmdir "$T"; finish; }
    GOT=$(fpr "$T/scan")
    if [ "$GOT" != "$WANT" ]; then
        rm -f "$T/scan"; rmdir "$T"
        bad "$HOST serves $GOT, not $WANT: nothing pinned. Tell ZEO-RT; do not retry with the served one"
        finish
    fi
    # rodbot cannot enter root's temporary directory: the line goes on stdin,
    # and noclobber refuses a pin that appeared since the check above.
    as_u /bin/sh -c 'set -C; cat > "$1"' sh "$KH" <"$T/scan" || { bad "could not write $KH"; finish; }
    rm -f "$T/scan"; rmdir "$T"
    say OK "$HOST serves $WANT: pinned"
    show
    ;;
show)
    show
    ;;
retire)
    sshdir_ok || finish
    [ -e "$KEY" ] || [ -e "$KEY.pub" ] || { bad "no key at $KEY: nothing to retire"; finish; }
    WAS="(no public half)"
    if [ -e "$KEY.pub" ] || [ -L "$KEY.pub" ]; then
        public=$(public_fields "$KEY.pub" key) || { bad "the public half failed validation: nothing retired"; finish; }
        WAS=${public#*$'\n'}
    fi
    R=$KEY.retired-$TS
    # mv -n never overwrites; each move is checked by the result, not trusted.
    for f in "$KEY" "$KEY.pub"; do
        [ -e "$f" ] || continue
        to=$R; [ "$f" = "$KEY.pub" ] && to=$R.pub
        as_u /bin/mv -n "$f" "$to" && [ ! -e "$f" ] && [ -e "$to" ] || { bad "could not move $f aside to $to"; finish; }
    done
    [ ! -e "$KEY" ] && [ ! -e "$KEY.pub" ] && say OK "no key is at $KEY any more: the client cannot use it"
    [ ! -e "$R" ] || [ "$(om "$R")" = "$U 600" ] && say OK "kept aside as $R ($U, 0600; not read, not printed)" || bad "$R is $(om "$R"), want '$U 600'"
    say INFO "retired key fingerprint: $WAS"
    say INFO "LOCAL retirement only. Effective revocation: ZEO-RT removes or disables this fingerprint's line on the gateway, and the Operator revokes the live session; then POMAR verifies the retired key is refused (gateway-contract.md §7)"
    ;;
esac
finish
