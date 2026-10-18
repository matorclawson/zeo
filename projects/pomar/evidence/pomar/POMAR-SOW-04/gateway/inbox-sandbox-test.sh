#!/bin/bash
# Sandbox for pomar-inbox v1: a stub ssh records each call's argv and stdin,
# answers from a plan, and sweeps every process's arguments for the synthetic
# canaries while it runs. No key, no host, no network: the "key" is a text file.
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
CLIENT=${CLIENT:-$HERE/pomar-inbox}
SB=$(mktemp -d "$HERE/sb.XXXXXX")
PASS=0 FAIL=0
ok() { if eval "$2"; then echo "PASS  $1"; PASS=$((PASS + 1)); else echo "FAIL  $1"; FAIL=$((FAIL + 1)); fi; }

TOKEN=cafe0001cafe0002cafe0003cafe0004cafe0005cafe0006cafe0007cafe0008   # canary: 64 hex
ADM=a5a5000000000000000000000000c0de                                       # canary: 32 hex
mkdir -p "$SB/bin" "$SB/home"
printf 'not a key: the sandbox never makes one\n' >"$SB/key"
printf 'gw.example ssh-ed25519 AAAAsandbox\n' >"$SB/kh"
export POMAR_INBOX_STATE=$SB/state POMAR_INBOX_KEY=$SB/key POMAR_INBOX_KNOWN_HOSTS=$SB/kh POMAR_INBOX_BACKOFF=0
export SB TOKEN ADM

# The stub: call N writes argv.N and stdin.N, then answers the plan's next line.
cat >"$SB/bin/ssh" <<'EOF'
#!/bin/bash
n=$(( $(cat "$SB/calls" 2>/dev/null || echo 0) + 1 )); echo $n >"$SB/calls"
printf '%s\n' "$@" >"$SB/argv.$n"
cat >"$SB/stdin.$n"
ps -axww -o args= | grep -F -e "$TOKEN" -e "$ADM" $( [ -s "$SB/state/request_id" ] && printf -- '-e %s' "$(cat "$SB/state/request_id")" ) | grep -v -e '^grep' >>"$SB/ps-hits"
step=$(sed -n "${n}p" "$SB/plan")
case "$step" in
    start)   printf '{"generation":7,"token":"%s"}\n' "$TOKEN" ;;
    inbox)   printf '[{"id":"m1","body":"hello; the token is %s"}]\n' "$TOKEN" ;;
    ok)      printf '{"ok":true}\n' ;;
    drop)    echo "ssh: connect to host gw.example: Connection timed out" >&2; exit 255 ;;
    refuse)  echo "message.session_token_invalid" >&2; exit 1 ;;
    stale)   echo "actor.generation_stale for $TOKEN" >&2; exit 1 ;;
    *)       echo "unplanned call $n" >&2; exit 99 ;;
esac
EOF
chmod +x "$SB/bin/ssh"
export PATH=$SB/bin:$PATH

plan() { printf '%s\n' "$@" >"$SB/plan"; rm -f "$SB/calls" "$SB"/argv.* "$SB"/stdin.*; }
calls() { cat "$SB/calls" 2>/dev/null || echo 0; }
run() { "$CLIENT" "$@" >>"$SB/out" 2>>"$SB/err"; }
line() { sed -n "$2p" "$SB/stdin.$1"; }
argv() { tr '\n' ' ' <"$SB/argv.$1"; }
mode() { stat -f '%Lp' "$1"; }

# 1. a start
plan start
run start; rc=$?
RID=$(cat "$SB/state/request_id")
ok "start: exit 0, one call" '[ $rc = 0 ] && [ "$(calls)" = 1 ]'
ok "start: a 64-hex request id, kept 0600 in a 0700 directory" '[ ${#RID} = 64 ] && [ -z "${RID//[0-9a-f]/}" ] && [ "$(mode "$SB/state/request_id")" = 600 ] && [ "$(mode "$SB/state")" = 700 ]'
ok "start: stdin is the JSON line, then a blank line, then nothing" '[ "$(line 1 1)" = "{\"request_id\":\"$RID\"}" ] && [ -z "$(line 1 2)" ] && [ "$(wc -l <"$SB/stdin.1" | tr -d " ")" = 2 ]'
ok "start: the command is session start --seat pomar, for zeo-gateway@ the pinned host" 'argv 1 | grep -q "zeo-gateway@gw.example session start --seat pomar $"'
ok "start: the host key is checked against the pin alone, the key alone, no agent, no tty" 'a=$(argv 1); for o in StrictHostKeyChecking=yes "UserKnownHostsFile=$SB/kh" GlobalKnownHostsFile=/dev/null IdentitiesOnly=yes IdentityAgent=none BatchMode=yes ForwardAgent=no ClearAllForwardings=yes; do case "$a" in *"$o"*) ;; *) exit 1 ;; esac; done; case "$a" in *" -T "*) ;; *) false ;; esac'
ok "start: the token kept 0600, the generation recorded" '[ "$(cat "$SB/state/token")" = "$TOKEN" ] && [ "$(mode "$SB/state/token")" = 600 ] && [ "$(cat "$SB/state/generation")" = 7 ]'
ok "start: no secret in any argument" '! grep -qF -e "$TOKEN" -e "$RID" "$SB"/argv.*'

# 2. a second start while a session is held
plan
run start; rc=$?
ok "a start while a session is held: refused, no call" '[ $rc != 0 ] && [ "$(calls)" = 0 ]'

# 3. inbox, with a reply that echoes the token
plan inbox
run inbox; rc=$?
ok "inbox: the token as the JSON line, then a blank line" '[ $rc = 0 ] && [ "$(line 1 1)" = "{\"token\":\"$TOKEN\"}" ] && [ -z "$(line 1 2)" ]'
ok "inbox: the command is just inbox" 'argv 1 | grep -q "zeo-gateway@gw.example inbox $"'
ok "inbox: the token in a reply is redacted on stdout" 'grep -q "the token is \[redacted\]" "$SB/out" && ! grep -qF "$TOKEN" "$SB/out"'

# 4. ack
plan ok
run ack m1; rc=$?
ok "ack: --message-id m1, the token on stdin" '[ $rc = 0 ] && argv 1 | grep -q "zeo-gateway@gw.example ack --message-id m1 $" && [ "$(line 1 1)" = "{\"token\":\"$TOKEN\"}" ]'
plan
run ack 'm1;rm' ; rc=$?
ok "ack: an id with a character outside plain words is refused, no call" '[ $rc = 2 ] && [ "$(calls)" = 0 ]'

# 5. answer, dropped once: the retry reuses the operation id, and the body follows the blank line
printf 'line one\nline two\n' >"$SB/body"
plan drop ok
run answer m1 reply-m1 "$SB/body"; rc=$?
OP1=$(sed -n '/--operation-id/{n;p;}' "$SB/argv.1"); OP2=$(sed -n '/--operation-id/{n;p;}' "$SB/argv.2")
ok "answer after a drop: two calls, exit 0, the same operation id" '[ $rc = 0 ] && [ "$(calls)" = 2 ] && [ -n "$OP1" ] && [ "$OP1" = "$OP2" ]'
ok "answer: the stdin is the JSON line, a blank line, then the body's bytes" '[ "$(line 2 1)" = "{\"token\":\"$TOKEN\"}" ] && [ -z "$(line 2 2)" ] && [ "$(tail -n +3 "$SB/stdin.2")" = "$(cat "$SB/body")" ]'
plan ok
run answer m1 reply-m1 "$SB/body"
ok "answer again for the same label: the same operation id" '[ "$(sed -n "/--operation-id/{n;p;}" "$SB/argv.1")" = "$OP1" ]'

# 6. a body that holds the token
printf 'oops %s\n' "$TOKEN" >"$SB/leak"
plan
run answer m2 reply-m2 "$SB/leak"; rc=$?
ok "answer with the token in the body: refused, no call" '[ $rc != 0 ] && [ "$(calls)" = 0 ]'

# 7. a refused token: stop, one call, exit 3
plan refuse ok ok
run inbox; rc=$?
ok "a refused token: exit 3, one call, stop and tell Rod" '[ $rc = 3 ] && [ "$(calls)" = 1 ] && grep -q "Stop and tell Rod" "$SB/err"'
plan stale ok ok
run ack m1; rc=$?
ok "a stale generation: exit 3, one call, the token in its message redacted" '[ $rc = 3 ] && [ "$(calls)" = 1 ] && ! grep -qF "$TOKEN" "$SB/err" "$SB/state/log"'

# 8. end
plan ok
run end; rc=$?
ok "end: exit 0, the token and request id gone" '[ $rc = 0 ] && [ ! -e "$SB/state/token" ] && [ ! -e "$SB/state/request_id" ]'
plan
run inbox; rc=$?
ok "inbox without a session: refused, no call (nothing sent with an empty secret)" '[ $rc != 0 ] && [ "$(calls)" = 0 ]'

# 9. a start dropped twice, then answered: the same request id each time
plan drop drop start
run start; rc=$?
R1=$(line 1 1); R3=$(line 3 1)
ok "a start dropped twice: three calls, the same request id, then the session" '[ $rc = 0 ] && [ "$(calls)" = 3 ] && [ "$R1" = "$R3" ] && [ "$(line 2 1)" = "$R1" ] && [ -s "$SB/state/token" ]'
plan ok; run end

# 10. a start never answered: the request id kept, and reused by the next start
plan drop drop drop
run start; rc=$?
RK=$(cat "$SB/state/request_id")
ok "a start never answered: exit 255 after three calls, no token, the request id kept" '[ $rc = 255 ] && [ "$(calls)" = 3 ] && [ ! -e "$SB/state/token" ] && [ ${#RK} = 64 ]'
plan start
run start
ok "the next start sends that same request id" '[ "$(line 1 1)" = "{\"request_id\":\"$RK\"}" ]'
plan ok; run end

# 11. an admission code: sent with the next start, then dropped
printf '%s' "$ADM" >"$SB/state/admission"; chmod 600 "$SB/state/admission"
plan start
run start; rc=$?
ok "a start after admit: the admission code beside the request id, then removed" '[ $rc = 0 ] && line 1 1 | grep -q "\"admission\":\"$ADM\"" && [ ! -e "$SB/state/admission" ]'
plan ok; run end

# 12. no pin, or no key: refused before ssh
plan
POMAR_INBOX_KNOWN_HOSTS=$SB/none run start; rc=$?
ok "no pinned host: refused, no call" '[ $rc != 0 ] && [ "$(calls)" = 0 ]'
POMAR_INBOX_KEY=$SB/none run start; rc=$?
ok "no key: refused, no call" '[ $rc != 0 ] && [ "$(calls)" = 0 ]'
chmod 755 "$SB/state"
run start; rc=$?
ok "a state directory open to others: refused, no call" '[ $rc != 0 ] && [ "$(calls)" = 0 ]'
chmod 700 "$SB/state"

# 13. the canary sweep
ok "no process ever had a canary or a request id in its arguments" '[ ! -s "$SB/ps-hits" ]'
ok "the log, stdout and stderr hold no canary" '! grep -qF -e "$TOKEN" -e "$ADM" -e "$RID" -e "$RK" "$SB/state/log" "$SB/out" "$SB/err"'
ok "every state file is 0600" '[ -z "$(find "$SB/state" -type f ! -perm 600)" ]'


# 14. the static check: every line that touches a secret variable, and the
# helpers they reach, are exactly the reviewed ones; nothing is exported.
PAT='\$\{?(secrets|tj|tok|rid|adm|v|t)\b'
{ grep -E "$PAT" "$CLIENT" | sed -E 's/^[[:space:]]+//'; grep -E '^(put|is_hex|get)\(\)' "$CLIENT"; } >"$SB/uses"
ok "static: the lines that touch a secret are exactly the reviewed ones (builtins, the helpers, file paths)" 'diff -u "$HERE/secret-uses.reviewed" "$SB/uses" >"$SB/uses.diff"'
[ -s "$SB/uses.diff" ] && cat "$SB/uses.diff"
ok "static: nothing is exported or passed through the environment" '! grep -nE "\bexport\b|\benv\b|declare -x" "$CLIENT"'

echo "TOTAL pass=$PASS fail=$FAIL"
# The sandbox holds only canaries; its files are removed one by one.
find "$SB" -type f -delete && find "$SB" -depth -type d -exec rmdir {} \;
[ ! -e "$SB" ] && echo "PASS  the sandbox removed" || echo "FAIL  the sandbox left at $SB"
[ $FAIL = 0 ]
