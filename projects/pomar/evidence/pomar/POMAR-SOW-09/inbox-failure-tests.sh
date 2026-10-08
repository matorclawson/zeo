#!/bin/bash
# Actual client, synthetic state and a PATH-stubbed SSH endpoint; no network,
# key generation or runtime admission. Every injected write failure is real
# from the client's point of view, not a replacement of its put function.
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
CLIENT=${CLIENT_SOURCE:-$HERE/pomar-inbox-v2}
SB=$(mktemp -d "${TMPDIR:-/tmp}/inbox2-faults.XXXXXX") || exit 1
trap 'rm -rf "$SB"' EXIT
TOKEN=cafe0001cafe0002cafe0003cafe0004cafe0005cafe0006cafe0007cafe0008
RID=abc00001abc00002abc00003abc00004abc00005abc00006abc00007abc00008
ADM=a5a5000000000000000000000000c0de
export SB TOKEN RID ADM
mkdir "$SB/bin"
printf 'synthetic, not a key\n' > "$SB/key"
printf 'gw.example ssh-ed25519 SYNTHETIC\n' > "$SB/kh"
printf 'ordinary answer body\n' > "$SB/body"
export POMAR_INBOX_STATE=$SB/state POMAR_INBOX_KEY=$SB/key POMAR_INBOX_KNOWN_HOSTS=$SB/kh POMAR_INBOX_BACKOFF=0
cat > "$SB/bin/mv" <<'EOF'
#!/bin/bash
dest=${@: -1}
if [ -n "${FAIL_WRITE:-}" ] && [ "$dest" = "$POMAR_INBOX_STATE/$FAIL_WRITE" ]; then exit 1; fi
exec /bin/mv "$@"
EOF
cat > "$SB/bin/ssh" <<'EOF'
#!/bin/bash
n=$(( $(cat "$SB/calls" 2>/dev/null || echo 0) + 1 )); echo "$n" > "$SB/calls"
printf '%s\n' "$@" > "$SB/argv.$n"
cat > "$SB/stdin.$n"
if [ "${SSH_MODE:-}" = hold ]; then
    touch "$SB/entered"
    for i in $(seq 1 300); do [ -e "$SB/release" ] && break; sleep .01; done
    [ -e "$SB/release" ] || exit 99
fi
case "${SSH_MODE:-}" in
    boundary)
        printf '%380s' '' | tr ' ' A >&2
        printf '%s actor.generation_stale\n' "$TOKEN" >&2
        exit 1 ;;
    refuse) printf 'message.session_token_invalid\n' >&2; exit 1 ;;
    drops) [ "$n" -gt 2 ] || { printf 'synthetic transport failure\n' >&2; exit 255; } ;;
esac
case " $* " in
    *' session start '*) printf '{"generation":7,"token":"%s"}\n' "$TOKEN" ;;
    *' inbox '*) printf '[{"id":"m1","body":"hello %s"}]\n' "$TOKEN" ;;
    *) printf '{"ok":true}\n' ;;
esac
EOF
chmod 700 "$SB/bin/"*
export PATH=$SB/bin:$PATH
PASS=0 FAIL=0
check() { if "$2"; then echo "PASS  $1"; PASS=$((PASS+1)); else echo "FAIL  $1"; FAIL=$((FAIL+1)); fi; }
calls() { cat "$SB/calls" 2>/dev/null || echo 0; }
reset() { rm -rf "$SB/state"; rm -f "$SB/calls" "$SB/entered" "$SB/release"; mkdir -m 700 "$SB/state"; }
held() {
    reset
    printf '%s' "$TOKEN" > "$SB/state/token"
    printf '%s' "$RID" > "$SB/state/request_id"
    printf 7 > "$SB/state/generation"
    chmod 600 "$SB/state/"*
}
run() { /bin/bash "$CLIENT" "$@" > "$SB/out" 2> "$SB/err"; }
success() {
    reset
    run start || return 1
    [ "$(calls)" = 1 ] && [ "$(cat "$SB/state/token")" = "$TOKEN" ] && [ "$(cat "$SB/state/generation")" = 7 ] && [ ! -e "$SB/state/.lock" ]
}
request_write_failure() {
    reset
    FAIL_WRITE=request_id run start; local rc=$?
    [ "$rc" != 0 ] && [ "$(calls)" = 0 ] && [ ! -e "$SB/state/request_id" ]
}
token_write_failure() {
    reset
    printf '%s' "$ADM" > "$SB/state/admission"; chmod 600 "$SB/state/admission"
    FAIL_WRITE=token run start; local rc=$?
    [ "$rc" != 0 ] && [ "$(calls)" = 1 ] && [ ! -e "$SB/state/token" ] && [ -s "$SB/state/start.reply" ] && [ -s "$SB/state/request_id" ] && [ "$(cat "$SB/state/admission")" = "$ADM" ] && ! grep -q 'session start ok' "$SB/state/log"
}
recover_start() {
    token_write_failure || return 1
    local rid=$(cat "$SB/state/request_id")
    run start || return 1
    [ "$(calls)" = 1 ] && [ "$(cat "$SB/state/token")" = "$TOKEN" ] && [ "$(cat "$SB/state/request_id")" = "$rid" ] && [ "$(cat "$SB/state/generation")" = 7 ] && [ ! -e "$SB/state/admission" ] && [ ! -e "$SB/state/start.reply" ]
}
generation_write_failure() {
    reset
    FAIL_WRITE=generation run start; local rc=$?
    [ "$rc" != 0 ] && [ "$(calls)" = 1 ] && [ ! -e "$SB/state/token" ] && [ -s "$SB/state/start.reply" ] && [ -s "$SB/state/request_id" ]
}
recover_after_token_commit() {
    token_write_failure || return 1
    printf '%s' "$TOKEN" > "$SB/state/token"; chmod 600 "$SB/state/token"
    run start || return 1
    [ "$(calls)" = 1 ] && [ "$(cat "$SB/state/token")" = "$TOKEN" ] && [ ! -e "$SB/state/start.reply" ] && [ ! -e "$SB/state/admission" ]
}
conflicting_reply() {
    token_write_failure || return 1
    printf '%064d' 0 > "$SB/state/token"; chmod 600 "$SB/state/token"
    run start; local rc=$?
    [ "$rc" != 0 ] && [ "$(calls)" = 1 ] && [ "$(cat "$SB/state/token")" != "$TOKEN" ] && [ -s "$SB/state/start.reply" ] && [ -s "$SB/state/admission" ]
}
operation_write_failure() {
    held
    FAIL_WRITE=op.reply-m1 run answer m1 reply-m1 "$SB/body"; local rc=$?
    [ "$rc" != 0 ] && [ "$(calls)" = 0 ] && [ ! -e "$SB/state/op.reply-m1" ]
}
admission_write_failure() {
    reset
    printf '%s\n' "$ADM" > "$SB/tty"
    sed "s|/dev/tty|$SB/tty|g" "$CLIENT" > "$SB/admit-client"
    FAIL_WRITE=admission /bin/bash "$SB/admit-client" admit > "$SB/out" 2> "$SB/err"; local rc=$?
    [ "$rc" != 0 ] && [ "$(calls)" = 0 ] && [ ! -e "$SB/state/admission" ]
}
overlap() {
    held
    SSH_MODE=hold /bin/bash "$CLIENT" inbox > "$SB/first.out" 2> "$SB/first.err" & local first=$!
    local i rc first_rc seen=0
    for i in $(seq 1 300); do [ -f "$SB/entered" ] && { seen=1; break; }; sleep .01; done
    run ack m1; rc=$?
    local count=$(calls)
    touch "$SB/release"
    wait "$first"; first_rc=$?
    [ "$seen" = 1 ] && [ "$rc" = 75 ] && [ "$first_rc" = 0 ] && [ "$count" = 1 ] && [ ! -e "$SB/state/.lock" ]
}
boundary_no_leak() {
    held
    SSH_MODE=boundary run inbox; local rc=$?
    [ "$rc" = 3 ] && [ "$(calls)" = 1 ] && ! grep -qF "${TOKEN:0:20}" "$SB/out" "$SB/err" "$SB/state/log" && grep -q 'actor.generation_stale' "$SB/err"
}
refusal_no_retry() {
    held
    SSH_MODE=refuse run inbox; local rc=$?
    [ "$rc" = 3 ] && [ "$(calls)" = 1 ]
}
transport_retry() {
    reset
    SSH_MODE=drops run start || return 1
    [ "$(calls)" = 3 ] && [ "$(head -1 "$SB/stdin.1")" = "$(head -1 "$SB/stdin.3")" ] && [ "$(cat "$SB/state/token")" = "$TOKEN" ]
}
successful_answer() {
    held
    run answer m1 reply-m1 "$SB/body" || return 1
    local op=$(cat "$SB/state/op.reply-m1")
    [ "${#op}" = 32 ] && run answer m1 reply-m1 "$SB/body" && [ "$(cat "$SB/state/op.reply-m1")" = "$op" ] && [ "$(tail -n +3 "$SB/stdin.2")" = "$(cat "$SB/body")" ]
}
body_secret_refused() {
    held
    printf 'synthetic secret %s\n' "$TOKEN" > "$SB/leak"
    run answer m1 reply-m1 "$SB/leak"; local rc=$?
    [ "$rc" != 0 ] && [ "$(calls)" = 0 ]
}
stdout_redacted() {
    held
    run inbox || return 1
    grep -q '\[redacted\]' "$SB/out" && ! grep -qF "$TOKEN" "$SB/out"
}
argv_clean() {
    reset
    run start || return 1
    local rid=$(cat "$SB/state/request_id")
    run ack m1 || return 1
    ! grep -qF -e "$TOKEN" -e "$rid" "$SB/argv.1" "$SB/argv.2"
}
private_files() {
    reset
    run start && run inbox && [ "$(stat -f '%Lp' "$SB/state")" = 700 ] && [ -z "$(find "$SB/state" -type f ! -perm 600)" ]
}
check 'start success persists generation and token' success
check 'request-ID write failure sends nothing' request_write_failure
check 'token write failure retains reply, admission and request ID' token_write_failure
check 'start recovers retained reply without another SSH call' recover_start
check 'start recovers cleanup after an already committed matching token' recover_after_token_commit
check 'conflicting held token blocks reply recovery without losing evidence' conflicting_reply
check 'generation write failure cannot report success or commit token' generation_write_failure
check 'operation-ID write failure sends nothing' operation_write_failure
check 'admission write failure is not reported as kept' admission_write_failure
check 'overlapping invocations cannot share replies or send twice' overlap
check 'token crossing former 400-byte boundary never reaches diagnostics' boundary_no_leak
check 'gateway refusal stops immediately without retry' refusal_no_retry
check 'transport retry reuses durable request ID' transport_retry
check 'successful answer reuses durable operation ID and exact body' successful_answer
check 'secret-bearing body is refused before send' body_secret_refused
check 'inbox stdout redacts held token' stdout_redacted
check 'no secret appears in SSH process arguments' argv_clean
check 'state directory/files remain 0700/0600' private_files
echo "TOTAL pass=$PASS fail=$FAIL"
[ "$FAIL" = 0 ]
