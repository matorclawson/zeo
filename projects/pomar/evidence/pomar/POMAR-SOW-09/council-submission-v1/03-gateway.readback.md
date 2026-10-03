# Pomar council correction packet — part 3/7

Response to #764 comment 5969669866. New draft bytes from local records commit `11a94ec29574d01e95c300b676c4ef314e313b79`. No host execution or clearance. Target remains `72f4b4fe`; order remains review → corrected upgrade → CI-1 v5 → corrected CI-4 → publication.

Gateway public-file correction and durable, serialized inbox client. No key generation, pin, session or wake-up is activated by this submission.

### File: opGK-v3.sh (10154 bytes; SHA-256 a0afdfe1e8fea90f0a0fc27187c5f8b03d34c0e173fe4e389ca1caba6ea41bbc)

````bash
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

````

### File: pomar-inbox-v2 (11323 bytes; SHA-256 c0d59f5857f3c87ec1760d1d0eba7f46cd65685d93c305a81c427436f35f349c)

````bash
#!/bin/bash
# pomar-inbox v2, review correction for #764 5969669866; still a draft.
# Same five gateway verbs/seat and pinned SSH boundary as v1. This client
# does not install a wake-up or grant a session/actor permission.
# IDs must be stored before sending. A successful start reply stays private
# until generation/token storage and admission cleanup succeed; start recovers
# that reply without another SSH call. A mkdir lock excludes overlapping calls
# (busy exit 75); a stale lock needs owner/process inspection, never auto-reaping.
# Transport diagnostics contain only fixed validated codes, never remote text.
# All secrets travel only on SSH stdin and remain in 0600 state files.
set -u
set -o pipefail
umask 077
S=${POMAR_INBOX_STATE:-$HOME/zeo/tmp/pomar/inbox}
KEY=${POMAR_INBOX_KEY:-$HOME/.ssh/pomar-gateway_ed25519}
KH=${POMAR_INBOX_KNOWN_HOSTS:-$HOME/.ssh/pomar-gateway_known_hosts}
SEAT=pomar
BACKOFF=${POMAR_INBOX_BACKOFF:-5}
LOG=$S/log
CURRENT_UID=$(id -u) || exit 1
LOCK_HELD=0
say() { printf '%s\n' "pomar-inbox: $*" >&2; }
hex() { od -An -tx1 -N "$1" /dev/urandom | tr -d ' \n'; }
is_hex() { [ "${#1}" = "$2" ] && [ -z "${1//[0-9a-f]/}" ]; }
is_word() { [ -n "$1" ] && [ "${#1}" -le 128 ] && [ -z "${1//[A-Za-z0-9._:-]/}" ]; }
exists() { [ -e "$S/$1" ] || [ -L "$S/$1" ]; }
state_file_ok() { [ -f "$S/$1" ] && [ ! -L "$S/$1" ] && [ "$(stat -f '%u %Lp' "$S/$1")" = "$CURRENT_UID 600" ]; }
get() { state_file_ok "$1" && cat "$S/$1"; }

# No value is passed to an external program. Only a verified whole temporary
# file is renamed; no success is returned after a failed required write.
put() {
    local tmp
    if exists "$1"; then state_file_ok "$1" || return 1; fi
    tmp=$(mktemp "$S/.$1.XXXXXX") || return 1
    if ! printf '%s' "$2" > "$tmp" || [ "$(stat -f '%u %Lp' "$tmp")" != "$CURRENT_UID 600" ]; then rm -f "$tmp"; return 1; fi
    mv "$tmp" "$S/$1" || { rm -f "$tmp"; return 1; }
    state_file_ok "$1"
}
redact() {
    local t=$1 v
    for v in "$(get token)" "$(get request_id)" "$(get admission)"; do
        [ -n "$v" ] && t=${t//"$v"/[redacted]}
    done
    printf '%s' "$t"
}
log() {
    local entry
    entry=$(redact "$*") || return 1
    printf '%s %s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$entry" >> "$LOG"
}
die() { say "$1"; [ "$LOCK_HELD" = 0 ] || log "FAIL $1"; exit "${2:-1}"; }
release_lock() {
    if [ "$LOCK_HELD" = 1 ]; then rm -f "$S/.lock/pid"; rmdir "$S/.lock"; fi
}

[ -d "$S" ] || mkdir -p -m 0700 "$S" || die "cannot make the state directory"
[ ! -L "$S" ] && [ "$(stat -f '%u %Lp' "$S")" = "$CURRENT_UID 700" ] || die "state directory is not a plain 0700 directory owned by us"
mkdir -m 0700 "$S/.lock" 2>/dev/null || die "state is in use or its lock cannot be acquired; inspect its owner/process before removing a stale lock" 75
LOCK_HELD=1
trap release_lock EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
trap 'exit 129' HUP
printf '%s\n' "$$" > "$S/.lock/pid" || die "cannot record lock ownership"
if exists log; then state_file_ok log || die "state log is not a regular private file"; fi
[ -f "$KEY" ] || die "no gateway key: it is Rod's act (opGK make)"
[ -s "$KH" ] || die "no pinned gateway host: it is Rod's act (opGK pin)"
HOST=$(awk 'NR == 1 { print $1 }' "$KH") || die "cannot read the pinned host"
is_word "$HOST" || die "the pinned host name is not plain"
case "$BACKOFF" in ''|*[!0-9]*) die "backoff is not a nonnegative integer" ;; esac

# Only fixed codes are emitted. Remote stderr is retained privately as evidence
# but neither truncated nor interpolated into stdout, stderr or the log.
error_code() {
    local text
    text=$(cat "$1") || { printf '%s' local.stderr_unreadable; return; }
    case "$text" in
        *message.session_token_invalid*) printf '%s' message.session_token_invalid ;;
        *actor.generation_stale*) printf '%s' actor.generation_stale ;;
        *message.session_release_required*) printf '%s' message.session_release_required ;;
        *message.session_admission_required*) printf '%s' message.session_admission_required ;;
        *message.session_live*) printf '%s' message.session_live ;;
        *gateway.*) printf '%s' gateway.refused ;;
        *) printf '%s' transport.or.command_failed ;;
    esac
}
send() {
    local verb=$1 secrets=$2 body=$3 rc=255 try err reply_name=reply error_name=reply.err
    shift 3
    if [ "$verb" = 'session start' ]; then reply_name=start.reply; error_name=start.err; fi
    if exists "$reply_name"; then state_file_ok "$reply_name" || return 1; fi
    if exists "$error_name"; then state_file_ok "$error_name" || return 1; fi
    for try in 1 2 3; do
        {
            printf '%s\n\n' "$secrets"
            [ -z "$body" ] || cat -- "$body"
        } | ssh -4 -T -i "$KEY" \
            -o IdentitiesOnly=yes -o IdentityAgent=none -o BatchMode=yes \
            -o StrictHostKeyChecking=yes -o UserKnownHostsFile="$KH" -o GlobalKnownHostsFile=/dev/null \
            -o UpdateHostKeys=no -o CheckHostIP=no -o ForwardAgent=no -o ForwardX11=no -o ClearAllForwardings=yes \
            -o ConnectTimeout=10 -o ServerAliveInterval=10 -o ServerAliveCountMax=3 -o LogLevel=ERROR \
            "zeo-gateway@$HOST" $verb "$@" > "$S/$reply_name" 2> "$S/$error_name"
        rc=$?
        err=$(error_code "$S/$error_name")
        log "$verb ${*:-} try=$try rc=$rc code=$err" || { say "cannot record transport result; reply and IDs retained"; return 1; }
        case "$err" in
            message.*|actor.generation_stale|gateway.refused)
                say "the gateway refused $verb ($err). Stop and tell Rod; nothing is retried"
                return 3 ;;
        esac
        [ "$rc" = 255 ] || break
        [ "$try" = 3 ] || sleep $((try * BACKOFF))
    done
    [ "$rc" = 255 ] && say "$verb: no answer from the gateway after 3 tries (the same ids each time)"
    [ "$rc" = 0 ] || say "$verb failed (exit $rc; $err)"
    return "$rc"
}
token_json() {
    local t
    t=$(get token) || { say "no readable session: run pomar-inbox start"; return 1; }
    is_hex "$t" 64 || { say "the stored token is not 64 hex characters: refusing"; return 1; }
    printf '{"token":"%s"}' "$t"
}
complete_start() {
    local tok gen held
    tok=$(jq -er '.token' "$S/start.reply" 2>/dev/null) && is_hex "$tok" 64 || die "start reply lacks a valid token; reply, request ID and admission retained"
    gen=$(jq -er '.generation | select(type == "number" and . >= 0 and . == floor)' "$S/start.reply" 2>/dev/null) || die "start reply lacks a valid generation; evidence retained"
    if exists token; then
        held=$(get token) && [ "$held" = "$tok" ] || die "retained start reply conflicts with the held token; evidence retained, nothing sent"
    fi
    # Generation is staged first; token is the local session's commit point.
    put generation "$gen" || die "cannot store generation; start reply, request ID and admission retained"
    put token "$tok" || die "cannot store token; start reply, request ID and admission retained"
    if exists admission; then rm -f "$S/admission" || die "session stored but admission cleanup failed; start reply retained"; fi
    rm -f "$S/start.reply" "$S/start.err" || die "session stored but start-reply cleanup failed"
    log "session start ok generation=$gen" || die "session stored but success log failed"
    say "session generation $gen"
}

VERB=${1:-}
case "$VERB" in
admit)
    [ $# = 1 ] && [ -r /dev/tty ] || die "usage: pomar-inbox admit (at a terminal)" 2
    IFS= read -rs -p "admission code (not shown): " adm </dev/tty || die "admission read failed: nothing kept"
    echo >&2
    is_hex "$adm" 32 || die "an admission code is 32 hex characters: nothing kept"
    put admission "$adm" || die "cannot store admission: nothing sent"
    log "admission code kept for the next start" || die "admission kept but log failed"
    ;;
start)
    [ $# = 1 ] || die "usage: pomar-inbox start" 2
    # Recovery precedes any new send, including when token storage succeeded
    # but a later cleanup failed. An incomplete reply keeps the old request ID.
    if exists start.reply; then
        state_file_ok start.reply || die "start reply is not a regular private file"
        if jq -e '(.token | type == "string" and test("^[0-9a-f]{64}$")) and (.generation | type == "number" and . >= 0 and . == floor)' "$S/start.reply" >/dev/null 2>&1; then
            complete_start
            exit 0
        fi
    fi
    exists token && die "a session is already held here: pomar-inbox end first"
    if exists request_id; then rid=$(get request_id) || die "cannot read the existing request ID: nothing sent"
    else
        rid=$(hex 32) || die "cannot generate a request ID: nothing sent"
        is_hex "$rid" 64 || die "generated request ID is invalid: nothing sent"
        put request_id "$rid" || die "cannot store request ID: nothing sent"
    fi
    is_hex "$rid" 64 || die "the stored request ID is not 64 hex characters: refusing"
    secrets=$(printf '{"request_id":"%s"}' "$rid")
    if exists admission; then
        adm=$(get admission) || die "cannot read admission: nothing sent"
        is_hex "$adm" 32 || die "the stored admission code is not 32 hex characters: refusing"
        secrets=$(printf '{"request_id":"%s","admission":"%s"}' "$rid" "$adm")
    fi
    send 'session start' "$secrets" '' --seat "$SEAT" || exit $?
    complete_start
    ;;
inbox)
    [ $# = 1 ] || die "usage: pomar-inbox inbox" 2
    tj=$(token_json) || exit $?
    send inbox "$tj" '' || exit $?
    redact "$(cat "$S/reply")"; echo
    ;;
ack)
    [ $# = 2 ] && is_word "$2" || die "usage: pomar-inbox ack MESSAGE_ID" 2
    tj=$(token_json) || exit $?
    send ack "$tj" '' --message-id "$2" || exit $?
    log "ack $2 ok" || die "ack answered but log failed"
    ;;
answer)
    [ $# = 4 ] && is_word "$2" && is_word "$3" && [ -f "$4" ] || die "usage: pomar-inbox answer IN_REPLY_TO OPERATION_LABEL BODY_FILE" 2
    for v in "$(get token)" "$(get request_id)" "$(get admission)"; do
        if [ -n "$v" ]; then
            grep -qF -f <(printf '%s\n' "$v") -- "$4"; rc=$?
            case "$rc" in 0) die "the body holds a secret: nothing sent" ;; 1) ;; *) die "body inspection failed: nothing sent" ;; esac
        fi
    done
    if exists "op.$3"; then op=$(get "op.$3") || die "cannot read the operation ID: nothing sent"
    else
        op=$(hex 16) || die "cannot generate an operation ID: nothing sent"
        is_hex "$op" 32 || die "generated operation ID is invalid: nothing sent"
        put "op.$3" "$op" || die "cannot store operation ID: nothing sent"
    fi
    is_hex "$op" 32 || die "stored operation ID is invalid: nothing sent"
    tj=$(token_json) || exit $?
    send answer "$tj" "$4" --in-reply-to "$2" --operation-id "$op" || exit $?
    log "answer $2 op=$op ok" || die "answer returned but log failed"
    ;;
end)
    [ $# = 1 ] || die "usage: pomar-inbox end" 2
    tj=$(token_json) || exit $?
    send 'session end' "$tj" '' || exit $?
    rm -f "$S/token" "$S/request_id" "$S/generation" "$S/start.reply" "$S/start.err" || die "session ended remotely but local state cleanup failed"
    : > "$S/reply" || die "session ended but reply cleanup failed"
    log "session end ok" || die "session ended but log failed"
    ;;
*) die "usage: pomar-inbox start | inbox | ack ID | answer ID LABEL FILE | end | admit" 2 ;;
esac

````
