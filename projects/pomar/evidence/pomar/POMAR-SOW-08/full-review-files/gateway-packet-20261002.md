# The gateway drafts, for the adviser (2026-10-02)

- opGK.sh v2: sha256 c215a1186e02b9a376d51f1529cefee4f03afd97d799e1633d6eb2286309c44d, 151 lines (make, pin, show, retire; retire is LOCAL retirement only)
- pomar-inbox v1: sha256 b76d9024106f8075197642883db0436b9a046d8ea77b971754b0192b2b5ff61b, 173 lines (the five verbs and admit)
- gateway-contract.md: the input/reply contract, ZEO-RT's answers of 06:05Z, binding checks, retirement and revocation on both sides
- tests: inbox 33/33, opGK 26/26, 7/7 mutants caught

## opGK.sh (sha256 c215a1186e02b9a376d51f1529cefee4f03afd97d799e1633d6eb2286309c44d)

````bash
#!/bin/bash
# opGK v2 (DRAFT, for the elders' read): the gateway key POMAR's seat uses for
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
    if [ -e "$KEY" ]; then
        [ "$(om "$KEY")" = "$U 600" ] && say OK "the private half is $U's, 0600 (not read, not printed)" || bad "the private half is $(om "$KEY"), want '$U 600'"
    else
        say INFO "no key yet"
    fi
    if [ -e "$KEY.pub" ]; then
        [ "$(om "$KEY.pub")" = "$U 600" ] || [ "$(om "$KEY.pub")" = "$U 644" ] || bad "the public half is $(om "$KEY.pub")"
        say INFO "public half: $(cat "$KEY.pub")"
        say INFO "key fingerprint: $(fpr "$KEY.pub")"
    fi
    if [ -e "$KH" ]; then
        [ "$(om "$KH")" = "$U 600" ] && say OK "the host pin is $U's, 0600" || bad "the host pin is $(om "$KH"), want '$U 600'"
        [ "$(grep -c . "$KH")" = 1 ] || bad "the host pin holds $(grep -c . "$KH") lines, want 1"
        say INFO "pinned host: $(awk '{ print $1 }' "$KH") $(fpr "$KH")"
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
    [ -f "$KEY.pub" ] && WAS=$(fpr "$KEY.pub") || WAS="(no public half)"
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

## pomar-inbox (sha256 b76d9024106f8075197642883db0436b9a046d8ea77b971754b0192b2b5ff61b)

````bash
#!/bin/bash
# pomar-inbox v1 (DRAFT, for the elders' read): POMAR's side of the cross-host
# inbox, the five gateway verbs of ZEO-RT's forced command (#197 at 34b731a4;
# ZEO-LEDGER-SOW-41 §12 and rev d; POMAR-SOW-04 §44; the council's ruling of
# 2026-10-01 23:11Z §7). It runs as rodbot, for the pomar seat only:
#   pomar-inbox start              session start (a new request id, or the
#                                  unfinished one again)
#   pomar-inbox inbox              the seat's waiting messages, to stdout
#   pomar-inbox ack MESSAGE_ID     acknowledge one message
#   pomar-inbox answer IN_REPLY_TO OPERATION_LABEL BODY_FILE
#                                  answer one message with the file's bytes
#   pomar-inbox end                session end
#   pomar-inbox admit              Rod's act after an Operator revoke: keeps
#                                  the one-time admission code, typed unechoed
#
# Secrets. The request id, the token and an admission code travel only as the
# first line of ssh's stdin: one JSON object, then a blank line, then the body
# (#197's ReadGatewaySecrets). They are never an argument of any process
# (printf is a shell builtin), never logged, and kept only in 0600 files in a
# 0700 directory made under umask 077. A body that holds the token or the
# request id is refused before anything is sent.
# Retries. Only a transport failure (ssh's own exit 255) is retried, at most
# twice, with the same request id or operation id, so a retry after a dropped
# response creates nothing new (#197: Start is idempotent per request id). Any
# answer from the gateway is final. A refused token, a stale generation, a
# lapsed lease or a required admission means: stop and tell Rod (exit 3). It
# is never retried and no new session is started to get round it.
# The host. ssh trusts only the key opGK pinned: StrictHostKeyChecking=yes,
# that one known-hosts file, no global one, the gateway key alone, no agent,
# no forwarding, no tty.
set -u
umask 077
S=${POMAR_INBOX_STATE:-$HOME/zeo/tmp/pomar/inbox}
KEY=${POMAR_INBOX_KEY:-$HOME/.ssh/pomar-gateway_ed25519}
KH=${POMAR_INBOX_KNOWN_HOSTS:-$HOME/.ssh/pomar-gateway_known_hosts}
SEAT=pomar
BACKOFF=${POMAR_INBOX_BACKOFF:-5}
LOG=$S/log
say() { printf '%s\n' "pomar-inbox: $*" >&2; }
log() { printf '%s %s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$*" >>"$LOG"; }
die() { say "$1"; log "FAIL $1"; exit "${2:-1}"; }

hex() { od -An -tx1 -N "$1" /dev/urandom | tr -d ' \n'; }
is_hex() { [ "${#1}" = "$2" ] && [ -z "${1//[0-9a-f]/}" ]; }
is_word() { [ -n "$1" ] && [ "${#1}" -le 128 ] && [ -z "${1//[A-Za-z0-9._:-]/}" ]; }
# put NAME VALUE: a 0600 file, written whole or not at all
put() { printf '%s' "$2" >"$S/.$1.new" && mv "$S/.$1.new" "$S/$1"; }
get() { [ -f "$S/$1" ] && cat "$S/$1"; }

# The state directory: 0700 and ours, made so if absent.
[ -d "$S" ] || mkdir -p -m 0700 "$S" || die "cannot make $S"
[ "$(stat -f '%u %Lp' "$S")" = "$(id -u) 700" ] || die "$S is not 0700 and ours: refusing"
[ -f "$KEY" ] || die "no gateway key at $KEY: it is Rod's act (opGK make)"
[ -s "$KH" ] || die "no pinned gateway host at $KH: it is Rod's act (opGK pin)"
HOST=$(awk 'NR == 1 { print $1 }' "$KH")
is_word "$HOST" || die "the pinned host name is not plain"

# redact TEXT: the text with any secret we hold replaced, by the shell alone.
redact() {
    local t=$1 v
    for v in "$(get token)" "$(get request_id)" "$(get admission)"; do
        [ -n "$v" ] && t=${t//"$v"/[redacted]}
    done
    printf '%s' "$t"
}

# send VERB SECRETS_JSON BODY_FILE FLAG...: one ssh call, retried only on a
# transport failure. The reply is left in $S/reply (0600); exit 0, or the
# gateway's status, or 3 for "stop and tell Rod".
send() {
    local verb=$1 secrets=$2 body=$3 rc=255 try err
    shift 3
    for try in 1 2 3; do
        {
            printf '%s\n\n' "$secrets"
            [ -z "$body" ] || cat -- "$body"
        } | ssh -4 -T -i "$KEY" \
            -o IdentitiesOnly=yes -o IdentityAgent=none -o BatchMode=yes \
            -o StrictHostKeyChecking=yes -o UserKnownHostsFile="$KH" -o GlobalKnownHostsFile=/dev/null \
            -o UpdateHostKeys=no -o CheckHostIP=no -o ForwardAgent=no -o ForwardX11=no -o ClearAllForwardings=yes \
            -o ConnectTimeout=10 -o ServerAliveInterval=10 -o ServerAliveCountMax=3 -o LogLevel=ERROR \
            "zeo-gateway@$HOST" $verb "$@" >"$S/reply" 2>"$S/reply.err"
        rc=$?
        err=$(redact "$(head -c 400 "$S/reply.err")")
        log "$verb ${*:-} try=$try rc=$rc ${err:+err=$err}"
        [ "$rc" = 255 ] || break
        [ "$try" = 3 ] || sleep $((try * BACKOFF))
    done
    case "$err" in
        *message.session_token_invalid*|*actor.generation_stale*|*message.session_release_required*|*message.session_admission_required*|*message.session_live*|*gateway.*)
            say "the gateway refused $verb: $err. Stop and tell Rod; nothing is retried"
            return 3 ;;
    esac
    [ "$rc" = 255 ] && say "$verb: no answer from the gateway after 3 tries (the same ids each time)"
    [ "$rc" = 0 ] || say "$verb failed (exit $rc): $err"
    return "$rc"
}

token_json() {
    local t
    t=$(get token) || die "no session: run pomar-inbox start"
    is_hex "$t" 64 || die "the stored token is not 64 hex characters: refusing"
    printf '{"token":"%s"}' "$t"
}

VERB=${1:-}
case "$VERB" in
admit)
    # Rod's act, at his own terminal as rodbot: the one-time code an Operator
    # revoke printed (#197, condition E) goes from his keyboard to a 0600
    # file, unechoed, and never through the chat. The next start sends it.
    [ $# = 1 ] && [ -r /dev/tty ] || die "usage: pomar-inbox admit (at a terminal)" 2
    IFS= read -rs -p "admission code (not shown): " adm </dev/tty; echo >&2
    is_hex "$adm" 32 || die "an admission code is 32 hex characters: nothing kept"
    put admission "$adm"
    log "admission code kept for the next start"
    ;;
start)
    [ $# = 1 ] || die "usage: pomar-inbox start" 2
    [ -f "$S/token" ] && die "a session is already held here: pomar-inbox end first"
    # An unfinished start keeps its request id, so its retry creates nothing new.
    rid=$(get request_id) || { rid=$(hex 32); put request_id "$rid"; }
    is_hex "$rid" 64 || die "the stored request id is not 64 hex characters: refusing"
    secrets=$(printf '{"request_id":"%s"}' "$rid")
    if adm=$(get admission); then
        is_hex "$adm" 32 || die "the stored admission code is not 32 hex characters: refusing"
        secrets=$(printf '{"request_id":"%s","admission":"%s"}' "$rid" "$adm")
    fi
    send "session start" "$secrets" "" --seat "$SEAT" || exit $?
    tok=$(jq -er '.token' "$S/reply" 2>/dev/null) && is_hex "$tok" 64 || die "session start answered without a 64-hex token"
    gen=$(jq -er '.generation' "$S/reply" 2>/dev/null) || gen=?
    put token "$tok"; put generation "$gen"
    : >"$S/reply"
    [ -f "$S/admission" ] && rm -f "$S/admission"
    log "session start ok generation=$gen"
    say "session generation $gen"
    ;;
inbox)
    [ $# = 1 ] || die "usage: pomar-inbox inbox" 2
    tj=$(token_json) || exit $?
    send inbox "$tj" "" || exit $?
    redact "$(cat "$S/reply")"; echo
    ;;
ack)
    [ $# = 2 ] && is_word "$2" || die "usage: pomar-inbox ack MESSAGE_ID" 2
    tj=$(token_json) || exit $?
    send ack "$tj" "" --message-id "$2" || exit $?
    log "ack $2 ok"
    ;;
answer)
    [ $# = 4 ] && is_word "$2" && is_word "$3" && [ -f "$4" ] || die "usage: pomar-inbox answer IN_REPLY_TO OPERATION_LABEL BODY_FILE" 2
    for v in "$(get token)" "$(get request_id)"; do
        [ -n "$v" ] && grep -qF -f <(printf '%s\n' "$v") -- "$4" && die "the body holds a secret: nothing sent"
    done
    # The operation id is kept per label before the first send, so a retry or
    # a second run for the same answer reuses it.
    op=$(get "op.$3") || { op=$(hex 16); put "op.$3" "$op"; }
    tj=$(token_json) || exit $?
    send answer "$tj" "$4" --in-reply-to "$2" --operation-id "$op" || exit $?
    log "answer $2 op=$op ok"
    ;;
end)
    [ $# = 1 ] || die "usage: pomar-inbox end" 2
    tj=$(token_json) || exit $?
    send "session end" "$tj" "" || exit $?
    rm -f "$S/token" "$S/request_id" "$S/generation"
    : >"$S/reply"
    log "session end ok"
    ;;
*)
    die "usage: pomar-inbox start | inbox | ack ID | answer ID LABEL FILE | end | admit" 2
    ;;
esac
````

## gateway-contract.md (sha256 378ead6e2dbb631c3061b5f10eebb16fb6966a2d044b3cc5c1487f9e688b3cd5)

````text
# The gateway contract, as `pomar-inbox` v1 uses it

This is POMAR's side of the cross-host inbox: the five verbs of ZEO-RT's forced command. Each item is marked:
- **CONFIRMED** means read in ZEO-RT's code (zero-employee #197 at `34b731a4`: `internal/messagesession/gateway.go`, `secrets.go` and `store.go`).
- **RECORDED** means taken from ZEO-LEDGER's contract as POMAR recorded it (SOW-04 §44).
- **ASSUMED** means POMAR's assumption, which goes to ZEO-RT directly (the council's ruling of 2026-10-02 05:57Z) and should become a shared contract test.

## 1. Transport

| | |
|---|---|
| Endpoint | `ssh -4 -T zeo-gateway@HOST`. HOST and its ed25519 host-key fingerprint come from ZEO-RT at binding, and are pinned by `opGK.sh pin`. (RECORDED) |
| Client options | `-i` with the gateway key only, `IdentitiesOnly=yes`, `IdentityAgent=none`, `BatchMode=yes`, `StrictHostKeyChecking=yes`, `UserKnownHostsFile=` the pin, `GlobalKnownHostsFile=/dev/null`, `UpdateHostKeys=no`, `ForwardAgent=no`, `ForwardX11=no`, `ClearAllForwardings=yes`, no PTY (`-T`) |
| Server side | A forced command reads `SSH_ORIGINAL_COMMAND`. It isn't wired yet; that waits on the gateway host step. (CONFIRMED) |

## 2. The command line (CONFIRMED, `ParseGatewayCommand`)

- **It's no more than 1024 bytes,** using only `a-z A-Z 0-9`, space and `- _ . = :`. Nothing goes through a shell.
- **It names exactly one of the five verbs:** `session start`, `session end`, `inbox`, `ack`, `answer`.
- **After the verb come only `--flag`, `--flag=value` or `--flag value`.**
- **`--token` and `--request-id` are refused** on the command line (`gateway.secret_on_command_line`).

| Verb | The flags POMAR sends |
|---|---|
| `session start` | `--seat pomar` (RECORDED) |
| `inbox` | none (RECORDED) |
| `ack` | `--message-id ID` (RECORDED) |
| `answer` | `--in-reply-to ID --operation-id OP` (RECORDED) |
| `session end` | none (RECORDED) |

## 3. Stdin (CONFIRMED, `ReadGatewaySecrets`)

1. **Line 1** is one JSON object of at most 1024 bytes. Unknown fields are refused.
   - **`session start`:** `{"request_id": R}`, where R is at least 32 characters, plus `"admission"` (32 hex characters) only after an Operator revoke. It carries no token.
   - **Every other verb:** `{"token": T}`, where T is 64 hex characters. It carries no request id and no admission code.
2. **Line 2** is empty.
3. **Then the body.** POMAR sends one only with `answer`: the answer's bytes.

Anything else is `gateway.secrets_invalid`.

**POMAR's choices within this:**
- R is 64 hex characters from `/dev/urandom`.
- The operation id OP is 32 hex characters, kept per answer label before its first send.

## 4. Replies (ASSUMED: to settle with ZEO-RT)

| Verb | What POMAR expects on stdout, with exit 0 |
|---|---|
| `session start` | one JSON object with `token` (64 hex) and `generation` (a number) |
| `inbox` | JSON. POMAR prints it, redacted, and doesn't parse it yet, so its shape is open. |
| `ack`, `answer`, `session end` | anything. POMAR uses only the exit status. |

**A refusal:** a non-zero exit other than 255, with the error code (for example `message.session_token_invalid`) on stderr.
- **Exit 255 is ssh's own transport failure,** which the forced command must never use.

## 5. Retries and refusals

| Case | POMAR's action | Basis |
|---|---|---|
| ssh exits 255 (no answer) | retry, at most twice, 5 s then 10 s, **with the same request id or operation id** | |
| `session start` retried | creates nothing new | `Start` is idempotent per request id (CONFIRMED) |
| `ack` retried after a dropped response | assumed harmless | ASSUMED: is `ack` idempotent per message id? |
| `answer` retried | assumed to create one answer | ASSUMED: is `answer` idempotent per operation id? |
| `session end` retried after a dropped response | the retry is refused as stale; POMAR stops and tells Rod | ASSUMED: what does a second `end` answer? |
| `message.session_token_invalid`, `actor.generation_stale`, `message.session_release_required`, `message.session_admission_required`, `message.session_live`, any `gateway.*` | **stop; exit 3; tell Rod; no retry, and no new session** | the error names are CONFIRMED |
| the lease (10 minutes after the last verified verb) | POMAR doesn't renew it. A lapse holds the seat until the Operator releases it. | CONFIRMED (`DefaultLease`, `ErrReleaseRequired`) |

## 6. The questions for ZEO-RT, to become shared contract tests

1. **The shape of each verb's reply** on stdout (§4), above all `session start` and `inbox`.
2. **How a refusal is reported:** the exit code, and whether the code appears on stderr exactly as named.
3. **Idempotence:** of `ack` per message id, of `answer` per operation id, and what a repeated `session end` answers.
4. **The flag names** in §2: are they exactly as ZEO-RT's forced command will take them?

**The proposal:** one file of request and reply pairs (command line, stdin, stdout, stderr, exit), committed by ZEO-RT, that both `ParseGatewayCommand`/`ReadGatewaySecrets` and `pomar-inbox`'s sandbox test against.

## 7. Binding and revocation (the council's conditions for the passphrase-less key)

**At binding,** POMAR verifies each of these on the gateway after ZEO-RT binds the key and before the first real session, and records it:
- **seat binding:** a `session start --seat other` with the key is refused;
- **forced command:** an arbitrary command (`ssh … zeo-gateway@HOST id`) is refused as `gateway.verb_refused`, and nothing runs;
- **no PTY:** `ssh -tt` gets no terminal;
- **no forwarding:** `-L`, `-R` and `-D` are refused (the key line carries `restrict`, or its equivalent).

**Local custody** (`opGK.sh`):
- the private half is rodbot's and 0600 from its first byte, under `umask 077`;
- it's never printed, copied or read by any script;
- the pin is 0600 and written with noclobber.

**Retirement and revocation.** Under the council's note of 2026-10-02 17:55Z §3, both sides are recorded and the refusal is verified.
1. **Local retirement, Rod's act:** `opGK.sh retire` (v2) moves both halves aside to `pomar-gateway_ed25519.retired-TS`, kept, rodbot's and 0600, and prints the retired fingerprint. **On its own, this is not revocation:** a copy of the key, if one existed, would still work.
2. **Server side, ZEO-RT's act:** ZEO-RT removes or disables that fingerprint's line in `zeo-gateway`'s authorized keys, and records it.
3. **The live session, the Operator's act:** `zeo message session revoke` ends the generation. The next start needs the one-time admission code.
4. **Verification, POMAR's act, recorded:** after 2 and 3, one connection with the retired key (`ssh -i …retired-TS … zeo-gateway@HOST inbox`, with the pinned host and the same options as the client) must end in ssh's `Permission denied (publickey)`, with nothing reaching the forced command. **A refusal with any other text doesn't count:** the retirement is recorded as unverified, and ZEO-RT is told.

## 8. Before the connected proof (the council's note of 2026-10-02 17:55Z §3)
- **Test against the committed contract file,** not this description. `pomar-inbox` v2's sandbox replays ZEO-RT's committed request and reply pairs, including a lost-response retry for each verb.
- **The deployed behaviour of a repeated `session end` is what counts,** not a promised change. Until ZEO-RT's forced command is deployed with an idempotent `end`, the client treats a stale answer to a repeated `end` as "stop and tell Rod" (v1's behaviour). It changes only once the committed contract file and a test against the deployed gateway show exit 0.
- **ZEO-RT's answers of 2026-10-02 06:05Z** (#728 5946483826) supersede §4–§6's ASSUMED items:
  - `session start` returns `{seat, generation, token, expires_at}`;
  - `ack`, `answer` and `end` print nothing on success;
  - a refusal exits 3, with the code on stderr's first line, and never 255;
  - `ack` is idempotent per message id;
  - `answer` is idempotent per operation id, and different bytes are `message.operation_conflict`;
  - the flags are as in §2.
````

## opGK-v1-to-v2.diff (sha256 d12a9e5b6db08277606e0bea64f0bda23416105fb755c5b070a1097f810c33c5)

````diff
2c2
< # opGK v1 (DRAFT, for the elders' read): the gateway key POMAR's seat uses for
---
> # opGK v2 (DRAFT, for the elders' read): the gateway key POMAR's seat uses for
13a14,15
> #   sudo bash opGK.sh retire          LOCAL retirement: moves both halves aside,
> #                                     kept, rodbot's, 0600; never deletes them
14a17,22
> # retire is local retirement only (the council's note of 2026-10-02 17:55Z
> # §3). Effective revocation also needs ZEO-RT to remove or disable the key's
> # line on the gateway host and the Operator to revoke the live session; then
> # POMAR verifies, and records, that the retired key is refused (the procedure
> # is in gateway-contract.md §7). retire prints the fingerprint to give ZEO-RT.
> #
43c51
<     make|show) [ $# = 1 ] || { say FAIL "usage: sudo bash opGK.sh $MODE"; exit 2; } ;;
---
>     make|show|retire) [ $# = 1 ] || { say FAIL "usage: sudo bash opGK.sh $MODE"; exit 2; } ;;
45c53
<     *) say FAIL "usage: sudo bash opGK.sh make | pin HOST FPR | show"; exit 2 ;;
---
>     *) say FAIL "usage: sudo bash opGK.sh make | pin HOST FPR | show | retire"; exit 2 ;;
125a134,149
> retire)
>     sshdir_ok || finish
>     [ -e "$KEY" ] || [ -e "$KEY.pub" ] || { bad "no key at $KEY: nothing to retire"; finish; }
>     [ -f "$KEY.pub" ] && WAS=$(fpr "$KEY.pub") || WAS="(no public half)"
>     R=$KEY.retired-$TS
>     # mv -n never overwrites; each move is checked by the result, not trusted.
>     for f in "$KEY" "$KEY.pub"; do
>         [ -e "$f" ] || continue
>         to=$R; [ "$f" = "$KEY.pub" ] && to=$R.pub
>         as_u /bin/mv -n "$f" "$to" && [ ! -e "$f" ] && [ -e "$to" ] || { bad "could not move $f aside to $to"; finish; }
>     done
>     [ ! -e "$KEY" ] && [ ! -e "$KEY.pub" ] && say OK "no key is at $KEY any more: the client cannot use it"
>     [ ! -e "$R" ] || [ "$(om "$R")" = "$U 600" ] && say OK "kept aside as $R ($U, 0600; not read, not printed)" || bad "$R is $(om "$R"), want '$U 600'"
>     say INFO "retired key fingerprint: $WAS"
>     say INFO "LOCAL retirement only. Effective revocation: ZEO-RT removes or disables this fingerprint's line on the gateway, and the Operator revokes the live session; then POMAR verifies the retired key is refused (gateway-contract.md §7)"
>     ;;
````

## secret-uses.reviewed (sha256 7e492ff337f4e42589b906b970c995036f37e9ed68653fbec46a0206523866d2)

````text
[ -n "$v" ] && t=${t//"$v"/[redacted]}
printf '%s' "$t"
printf '%s\n\n' "$secrets"
is_hex "$t" 64 || die "the stored token is not 64 hex characters: refusing"
printf '{"token":"%s"}' "$t"
is_hex "$adm" 32 || die "an admission code is 32 hex characters: nothing kept"
put admission "$adm"
rid=$(get request_id) || { rid=$(hex 32); put request_id "$rid"; }
is_hex "$rid" 64 || die "the stored request id is not 64 hex characters: refusing"
secrets=$(printf '{"request_id":"%s"}' "$rid")
is_hex "$adm" 32 || die "the stored admission code is not 32 hex characters: refusing"
secrets=$(printf '{"request_id":"%s","admission":"%s"}' "$rid" "$adm")
send "session start" "$secrets" "" --seat "$SEAT" || exit $?
tok=$(jq -er '.token' "$S/reply" 2>/dev/null) && is_hex "$tok" 64 || die "session start answered without a 64-hex token"
put token "$tok"; put generation "$gen"
send inbox "$tj" "" || exit $?
send ack "$tj" "" --message-id "$2" || exit $?
[ -n "$v" ] && grep -qF -f <(printf '%s\n' "$v") -- "$4" && die "the body holds a secret: nothing sent"
send answer "$tj" "$4" --in-reply-to "$2" --operation-id "$op" || exit $?
send "session end" "$tj" "" || exit $?
is_hex() { [ "${#1}" = "$2" ] && [ -z "${1//[0-9a-f]/}" ]; }
put() { printf '%s' "$2" >"$S/.$1.new" && mv "$S/.$1.new" "$S/$1"; }
get() { [ -f "$S/$1" ] && cat "$S/$1"; }
````

## inbox-sandbox-output.txt (sha256 b993a76f01745993c83e44b9535702bec620c39eff48a6621fa0ed8a42e4857c)

````text
PASS  start: exit 0, one call
PASS  start: a 64-hex request id, kept 0600 in a 0700 directory
PASS  start: stdin is the JSON line, then a blank line, then nothing
PASS  start: the command is session start --seat pomar, for zeo-gateway@ the pinned host
PASS  start: the host key is checked against the pin alone, the key alone, no agent, no tty
PASS  start: the token kept 0600, the generation recorded
PASS  start: no secret in any argument
PASS  a start while a session is held: refused, no call
PASS  inbox: the token as the JSON line, then a blank line
PASS  inbox: the command is just inbox
PASS  inbox: the token in a reply is redacted on stdout
PASS  ack: --message-id m1, the token on stdin
PASS  ack: an id with a character outside plain words is refused, no call
PASS  answer after a drop: two calls, exit 0, the same operation id
PASS  answer: the stdin is the JSON line, a blank line, then the body's bytes
PASS  answer again for the same label: the same operation id
PASS  answer with the token in the body: refused, no call
PASS  a refused token: exit 3, one call, stop and tell Rod
PASS  a stale generation: exit 3, one call, the token in its message redacted
PASS  end: exit 0, the token and request id gone
PASS  inbox without a session: refused, no call (nothing sent with an empty secret)
PASS  a start dropped twice: three calls, the same request id, then the session
PASS  a start never answered: exit 255 after three calls, no token, the request id kept
PASS  the next start sends that same request id
PASS  a start after admit: the admission code beside the request id, then removed
PASS  no pinned host: refused, no call
PASS  no key: refused, no call
PASS  a state directory open to others: refused, no call
PASS  no process ever had a canary or a request id in its arguments
PASS  the log, stdout and stderr hold no canary
PASS  every state file is 0600
PASS  static: the lines that touch a secret are exactly the reviewed ones (builtins, the helpers, file paths)
PASS  static: nothing is exported or passed through the environment
TOTAL pass=33 fail=0
PASS  the sandbox removed
````

## gk-sandbox-output.txt (sha256 1820e5db545ca5c9e93f5ae6a6503de33b8244882bfd418dd8e6c405fdb54a90)

````text
PASS  no mode: exit 2
PASS  make with an argument: exit 2
PASS  pin without a fingerprint: exit 2
PASS  make: exit 0, ~/.ssh made 0700, the private half 0600 (umask 077 from its first byte)
PASS  make: prints the public half and its fingerprint
PASS  make: the private half is never printed
PASS  make again: refused, the key unchanged
PASS  show: exit 0, no host yet, the private half not printed
PASS  pin with a host name that is not plain: refused, nothing pinned
PASS  pin with a malformed fingerprint: refused, nothing pinned
PASS  pin when the host serves another key: refused, nothing pinned, told not to retry
PASS  pin when the host serves two ed25519 keys: refused, nothing pinned
PASS  pin when the host serves none: refused, nothing pinned
PASS  pin when the host serves FPR: pinned, 0600, one line, no comment line
PASS  pin again: refused, the pin unchanged
PASS  show: both fingerprints, no FAIL
PASS  show with the private half 0644: FAIL
PASS  ~/.ssh open to others: pin refuses
PASS  retire: exit 0, no key left at its path, both halves kept aside 0600
PASS  retire: prints the retired fingerprint and says it is local only
PASS  retire: the private half is never printed, and the host pin stays
PASS  retire with no key: refused
PASS  make after a retire: a new key, the retired one untouched
PASS  no temporary directory is left behind
PASS  no log holds the private half
PASS  every run past the usage check was logged (17)
TOTAL pass=26 fail=0
PASS  the sandbox removed
````

## mutants-output.txt (sha256 14bcbe27bbc330a1dcd9359f437198fb9ccced4d4a0bc01edce76e9ebc4dca8a)

````text
CAUGHT the secrets line also on ssh's arguments
    FAIL  start: the command is session start --seat pomar, for zeo-gateway@ the pinned host
    FAIL  start: no secret in any argument
    FAIL  inbox: the command is just inbox
    FAIL  ack: --message-id m1, the token on stdin
    FAIL  no process ever had a canary or a request id in its arguments
    FAIL  static: the lines that touch a secret are exactly the reviewed ones (builtins, the helpers, file paths)
    TOTAL pass=27 fail=6
CAUGHT a new request id on every start
    FAIL  the next start sends that same request id
    FAIL  static: the lines that touch a secret are exactly the reviewed ones (builtins, the helpers, file paths)
    TOTAL pass=31 fail=2
CAUGHT the secrets line written to the log
    FAIL  a stale generation: exit 3, one call, the token in its message redacted
    FAIL  the log, stdout and stderr hold no canary
    FAIL  static: the lines that touch a secret are exactly the reviewed ones (builtins, the helpers, file paths)
    TOTAL pass=30 fail=3
CAUGHT a secret handed to an external command
    FAIL  static: the lines that touch a secret are exactly the reviewed ones (builtins, the helpers, file paths)
    TOTAL pass=32 fail=1
CAUGHT the key made without umask 077
    FAIL  make: exit 0, ~/.ssh made 0700, the private half 0600 (umask 077 from its first byte)
    FAIL  show: exit 0, no host yet, the private half not printed
    FAIL  pin when the host serves FPR: pinned, 0600, one line, no comment line
    FAIL  show: both fingerprints, no FAIL
    FAIL  make after a retire: a new key, the retired one untouched
    TOTAL pass=21 fail=5
CAUGHT show prints the private half
    FAIL  make: the private half is never printed
    FAIL  show: exit 0, no host yet, the private half not printed
    FAIL  no log holds the private half
    TOTAL pass=23 fail=3
CAUGHT retire copies instead of moving
    FAIL  retire: exit 0, no key left at its path, both halves kept aside 0600
    FAIL  retire with no key: refused
    FAIL  make after a retire: a new key, the retired one untouched
    TOTAL pass=23 fail=3
ALL CAUGHT
````

