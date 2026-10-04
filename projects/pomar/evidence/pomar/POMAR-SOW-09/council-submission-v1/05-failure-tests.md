# Pomar council correction packet — part 5/7

Response to #764 comment 5969669866. New draft bytes from local records commit `11a94ec29574d01e95c300b676c4ef314e313b79`. No host execution or clearance. Target remains `72f4b4fe`; order remains review → corrected upgrade → CI-1 v5 → corrected CI-4 → publication.

Full focused test sources. Actual draft functions/clients are exercised with synthetic data and stubbed host/account/SSH/process tools. Corrected: 84 passes. The same cases detect 51 failures across the reviewed predecessor drafts.

### File: upgrade-failure-tests.sh (8780 bytes; SHA-256 2a8df94f1249a859a8a4074d81a3d343542679a82510f0c2a5c430801909f196)

````bash
#!/bin/bash
# Execute selected functions from the actual draft, with synthetic records and
# shell stubs for every process/service/ownership action. No sudo or real signal.
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
SOURCE=${OPP_SOURCE:-$HERE/opP-v12.sh}
SB=$(mktemp -d "${TMPDIR:-/tmp}/opP12-faults.XXXXXX") || exit 1
trap 'rm -rf "$SB"' EXIT
PASS=0 FAIL=0
check() { if "$2" > "$SB/out" 2>&1; then echo "PASS  $1"; PASS=$((PASS+1)); else echo "FAIL  $1"; sed -n '1,8p' "$SB/out"; FAIL=$((FAIL+1)); fi; }
extract() {
    awk -v name="$1" '
      $0 ~ "^" name "\\(\\) *\\{" { copying=1; first=1 }
      copying { print; if ($0 ~ /^}/ || (first && $0 ~ /}[[:space:]]*$/)) exit; first=0 }
    ' "$SOURCE"
}
: > "$SB/functions"
for fn in rec recwrite setrec clrrec daemon_pid capture_manager same_manager stop_daemon settle clear_validation run_rollback; do extract "$fn" >> "$SB/functions"; done
. "$SB/functions"
RECORD=$SB/record; CTL=$SB/control.sock; BIN=$SB/bin; LABEL=synthetic.test
ARCHBASE=$SB/archive; PLIST=$SB/plist; CONC=7; TS=synthetic-time; CTL_SETTLE=0
RECKEYS=pin; STOP_GUARD=; STOP_PID=42; STOP_START=original-start; KID=public-test-id
say() { printf '%s %s\n' "$1" "$2"; }
bad() { say FAIL "$1"; FAILED=1; }
sleep() { :; }
seq() { /usr/bin/seq 1 2; }
launchctl() {
    case "$1" in
        print)
            [ "$LOADED" = 1 ] || return 113
            [ "$FAULT" != launch_probe ] || { echo 'pid = 42'; return 2; }
            [ "$FAULT" != missing_pid ] || { echo 'state = running'; return 0; }
            printf 'state = running\npid = %s\n' "$FAKE_PID" ;;
        bootout)
            if [ "$FAULT" = require_blind ] && ! grep -q '^rolled_back_blind=' "$RECORD"; then bad 'synthetic stop preceded blind record'; return 1; fi
            printf 'bootout blind=%s\n' "$(rec rolled_back_blind)" >> "$SB/actions"
            LOADED=0 ;;
        *) echo 'unplanned launchctl'; return 99 ;;
    esac
}
ps() {
    [ "$LOADED" = 1 ] || return 1
    case "$*" in
        *'lstart='*) [ "$FAULT" != ps_probe ] || return 2; printf '%s\n' "$FAKE_START" ;;
        *'user='*) [ "$FAULT" != owner_probe ] || { echo _pomar; return 2; }; echo _pomar ;;
        *'comm='*) printf '%s\n' "$BIN/pomar" ;;
        *) return 0 ;;
    esac
}
pgrep() {
    if [ "$1" = -P ]; then
        [ "$FAULT" != pgrep_probe ] || return 2
        [ "$FAULT" != busy_sync ] || { echo 900; return 0; }
        return 1
    fi
    [ "$LOADED" = 1 ] && { echo 42; return 0; }
    return 1
}
lsof() {
    [ "$FAULT" != missing_listener ] && printf 'pomar 42 _pomar 8u unix 0x1 0t0 %s\n' "$CTL"
    [ "$FAULT" != lsof_probe ] || return 2
    [ "$FAULT" != held_connection ] || printf 'pomar 42 _pomar 9u unix 0x2 0t0 %s\n' "$CTL"
    [ "$FAULT" != replace_during_lsof ] || FAKE_PID=43
    return 0
}
chown() { [ "$FAULT" != chown_failure ]; }
chmod() {
    [ "$FAULT" != chmod_failure ] || return 1
    /bin/chmod "$@"
}
stat() {
    local path="${@: -1}" mode
    mode=$(/usr/bin/stat -f '%Lp' "$path") || return 1
    if [ "$FAULT" = temp_mode_failure ] && [ "$path" != "$RECORD" ]; then mode=600; fi
    if [ "$FAULT" = post_mode_failure ] && [ "$path" = "$RECORD" ]; then mode=755; fi
    case "$2" in '%Su:%Sg %Lp') echo "root:wheel $mode" ;; '%Lp') echo "$mode" ;; *) return 99 ;; esac
    if [ "$FAULT" = temp_stat_partial ] && [ "$path" != "$RECORD" ]; then return 2; fi
    if [ "$FAULT" = post_stat_partial ] && [ "$path" = "$RECORD" ]; then return 2; fi
    return 0
}
mv() {
    [ "$FAULT" != rename_before ] || return 1
    /bin/mv "$@" || return $?
    [ "$FAULT" != rename_after ] || return 1
}
reset() {
    FAULT=none; FAILED=0; LOADED=1; FAKE_PID=42; FAKE_START=original-start
    STOP_GUARD=; STOP_PID=42; STOP_START=original-start; RECWRITE_PHASE=before
    printf 'pin=old\nprev_pin=older\nprev_archive=/synthetic/archive\ncheck_ok=old\nprobe=old\n' > "$RECORD"
    /bin/chmod 644 "$RECORD"
    : > "$SB/actions"
}
settle_pass() { reset; settle || return 1; [ "$FAILED" = 0 ] && [ ! -s "$SB/actions" ]; }
reject_probe() { reset; FAULT=$1; if settle; then return 1; fi; [ "$FAILED" = 1 ] && [ ! -s "$SB/actions" ]; }
missing_pid() { reject_probe missing_pid; }
bad_launch() { reject_probe launch_probe; }
bad_pgrep() { reject_probe pgrep_probe; }
bad_lsof() { reject_probe lsof_probe; }
no_listener() { reject_probe missing_listener; }
busy_connection() { reject_probe held_connection; }
bad_ps() { reject_probe ps_probe; }
partial_ps_owner() { reject_probe owner_probe; }
pid_swap_before_stop() {
    reset
    settle || return 1
    # This change represents a replacement after the final idle response.
    FAKE_PID=43
    if stop_daemon; then return 1; fi
    [ "$FAILED" = 1 ] && [ ! -s "$SB/actions" ]
}
pid_reuse_before_stop() {
    reset
    settle || return 1
    FAKE_START=replacement-start
    if stop_daemon; then return 1; fi
    [ "$FAILED" = 1 ] && [ ! -s "$SB/actions" ]
}
same_stop_pass() { reset; settle && stop_daemon && [ "$LOADED" = 0 ] && grep -q bootout "$SB/actions"; }
record_pass() {
    reset
    setrec probe new && [ "$(rec probe)" = new ] && [ "$(rec pin)" = old ] && [ "$(rec prev_pin)" = older ] && [ "$(/usr/bin/stat -f '%Lp' "$RECORD")" = 644 ] && clrrec probe && ! grep -q '^probe=' "$RECORD"
}
record_before_failure() {
    reset
    FAULT=$1
    local before=$(cksum < "$RECORD")
    if setrec probe changed; then return 1; fi
    [ "$(cksum < "$RECORD")" = "$before" ] && [ "$FAILED" = 1 ]
}
bad_chmod() { record_before_failure chmod_failure; }
bad_chown() { record_before_failure chown_failure; }
bad_temp_mode() { record_before_failure temp_mode_failure; }
bad_temp_stat() { record_before_failure temp_stat_partial; }
bad_rename_before() { record_before_failure rename_before; }
record_after_failure() {
    reset
    FAULT=$1
    if setrec probe changed; then return 1; fi
    [ "$(rec probe)" = changed ] && [ "$FAILED" = 1 ] && [ "$RECWRITE_PHASE" != before ]
}
bad_post_mode() { record_after_failure post_mode_failure; }
bad_post_stat() { record_after_failure post_stat_partial; }
bad_rename_after() { record_after_failure rename_after; }
install() { printf 'install\n' >> "$SB/actions"; }
start_daemon() { LOADED=1; }
identity() { :; }
alive() { :; }
keyinfo() { KID=public-test-id; }
run_check() { :; }
open_ctl() { :; }
rollback_setup() {
    reset
    mkdir -p "$SB/archive" "$BIN"
    for b in pomar pomar-host pomar-shim-linux-arm64; do printf 'synthetic-%s\n' "$b" > "$SB/archive/$b"; done
    printf 'synthetic plist\n' > "$SB/archive/plist"
    printf 'pin=new\nprev_pin=old\nprev_archive=%s\nkey_id=public-test-id\n' "$SB/archive" > "$RECORD"
    for b in pomar pomar-host pomar-shim-linux-arm64; do printf 'prev_sha256_%s=%s\n' "$b" "$(shasum -a 256 "$SB/archive/$b" | cut -d' ' -f1)" >> "$RECORD"; done
    /bin/chmod 644 "$RECORD"
}
blind_rollback() {
    rollback_setup
    FAULT=require_blind
    run_rollback
    [ "$FAILED" = 0 ] && [ "$(rec rolled_back_blind)" = "$TS" ] && grep -q "bootout blind=$TS" "$SB/actions"
}
blind_write_failure() {
    rollback_setup
    FAULT=chmod_failure
    run_rollback
    [ "$FAILED" = 1 ] && [ ! -s "$SB/actions" ] && [ "$LOADED" = 1 ]
}

check 'successful listener/no-sync inspection' settle_pass
check 'missing PID cannot assert idle admission' missing_pid
check 'launchctl partial failure cannot identify manager' bad_launch
check 'pgrep error is not no match' bad_pgrep
check 'lsof listener plus failure is not success' bad_lsof
check 'missing listener is unknown admission state' no_listener
check 'open connection blocks the stop window' busy_connection
check 'failed process start-time probe blocks assertion' bad_ps
check 'partial owner output with failure blocks assertion' partial_ps_owner
check 'PID replacement after idle prevents bootout' pid_swap_before_stop
check 'PID reuse after idle prevents bootout' pid_reuse_before_stop
check 'same identified manager can be stopped in the stub' same_stop_pass
check 'whole record replacement and clear succeed' record_pass
check 'chmod failure preserves original record bytes' bad_chmod
check 'chown failure preserves original record bytes' bad_chown
check 'temporary metadata readback must pass before replacement' bad_temp_mode
check 'partial temporary stat output with failure cannot replace record' bad_temp_stat
check 'rename failing before replacement preserves original' bad_rename_before
check 'post-replacement failure is reported as changed' bad_post_mode
check 'partial post-replacement stat failure is reported as changed' bad_post_stat
check 'rename completing then failing is reported as uncertain' bad_rename_after
check 'missing socket writes blind record before bootout' blind_rollback
check 'blind record write failure prevents any stop' blind_write_failure
echo "TOTAL pass=$PASS fail=$FAIL"
[ "$FAIL" = 0 ]

````

### File: ci4-baseline-tests.sh (9857 bytes; SHA-256 1f571537e52af8f01483f31ee06a191f5601219e1f8904dd3e788e892a964548)

````bash
#!/bin/bash
# Actual CI-4 and adapter with all account/sudo/Pomar tools stubbed. The
# unchanged CI-1 v5 bytes pass the real hash gate before fixture-only path
# translation of extracted probes. No real account, group or permission change.
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
SOURCE=${CI4_SOURCE:-$HERE/opCI4-v5.sh}
SB=$(mktemp -d "${TMPDIR:-/tmp}/ci4v5-tests.XXXXXX") || exit 1
trap 'rm -rf "$SB"' EXIT
mkdir -p "$SB/stubs" "$SB/pomar/data/keys" "$SB/pomar/run" "$SB/bin" "$SB/zeo-ci" "$SB/prep" "$SB/tmp" "$SB/users"
touch "$SB/pomar/data/keys/result-signing.key"
export SB SUDO_USER=riverar
sed -e "s|/private/var/zeo-ci|$SB/zeo-ci|g" -e "s|/private/var/pomar|$SB/pomar|g" \
    -e "s|/usr/local/libexec/pomar|$SB/bin|g" -e "s|/Users/Shared/zeo-prep|$SB/prep|g" \
    -e "s|/bin/ls |$SB/stubs/ls |g" "$SOURCE" > "$SB/op.sh"
cp "$HERE/zci1-account-v5.sh" "$SB/zci1-account-v5.sh"
awk -v sb="$SB" '
    /^export PATH=/ { print "export PATH=" sb "/stubs:/usr/bin:/bin:/usr/sbin:/sbin"; next }
    /^work=\$\(mktemp -d / { sub("/private/tmp/pomar-ci1check", sb "/tmp/pomar-ci1check") }
    $0 == ". \"$work/helpers\"" { print; print "H=" sb "/zeo-ci"; next }
    $0 == ". \"$work/probes\"" {
        print "sed -e \"s|/private/var/pomar|" sb "/pomar|g\" -e \"s|/Users/|" sb "/users/|g\" -e \"s|/bin/ls |" sb "/stubs/ls |g\" \"$work/probes\" > \"$work/probes.venue\" && mv \"$work/probes.venue\" \"$work/probes\" || exit 1"
    }
    { print }
' "$HERE/ci1-v5-readonly.sh" > "$SB/ci1-v5-readonly.sh"
stub() { cat > "$SB/stubs/$1"; chmod 700 "$SB/stubs/$1"; }
stub id <<'EOF'
#!/bin/bash
case "$*" in '-u') echo 0 ;; '-Gn zeo-ci') echo "${FAKE_GROUPS:-zeo-ci everyone localaccounts _lpoperator}" ;; *) exec /usr/bin/id "$@" ;; esac
EOF
stub scutil <<'EOF'
#!/bin/bash
echo ENG-UK-0006
EOF
stub sw_vers <<'EOF'
#!/bin/bash
echo synthetic-mac
EOF
stub dscl <<'EOF'
#!/bin/bash
echo "query $*" >> "$SB/probes"
case "$3" in
  /Users/zeo-ci)
    [ "${NO_USER:-0}" = 0 ] || { echo eDSRecordNotFound >&2; exit 56; }
    case "${4:-}" in
      UniqueID) echo "UniqueID: ${FAKE_UID:-460}" ;;
      PrimaryGroupID) echo "PrimaryGroupID: ${FAKE_GID:-460}" ;;
      UserShell) echo "UserShell: ${FAKE_SHELL:-/usr/bin/false}" ;;
      NFSHomeDirectory) echo "NFSHomeDirectory: $SB/zeo-ci" ;;
      Password) echo "Password: ${FAKE_PASSWORD:-*}" ;;
      IsHidden) echo "IsHidden: ${FAKE_HIDDEN:-1}" ;;
      *) echo 'RecordName: zeo-ci' ;;
    esac ;;
  /Groups/zeo-ci)
    [ "${NO_PRIMARY_GROUP:-0}" = 0 ] || { echo eDSRecordNotFound >&2; exit 56; }
    case "${4:-}" in PrimaryGroupID) echo "PrimaryGroupID: ${FAKE_PRIMARY_GID:-460}" ;; *) echo 'RecordName: zeo-ci' ;; esac ;;
  /Groups/pomarctl) printf 'GroupMembership: %s\n' "$(cat "$SB/members")" ;;
  *) echo 'unexpected directory query' >&2; exit 99 ;;
esac
EOF
stub dsmemberutil <<'EOF'
#!/bin/bash
group=$5
[ "$group" != "${UNREADABLE_GROUP:-none}" ] || { echo 'Group not found'; exit 7; }
if [ "$group" = pomarctl ] && grep -qw zeo-ci "$SB/members"; then echo 'user is a member of the group'
elif [ "$group" = "${MEMBER_OF:-none}" ]; then echo 'user is a member of the group'
else echo 'user is not a member of the group'; fi
EOF
stub dseditgroup <<'EOF'
#!/bin/bash
echo "mutation $*" >> "$SB/mutations"
[ "${EDIT_FAIL:-0}" = 0 ] || exit 1
case "$3" in -a) echo 'rodbot zeo-ci' > "$SB/members" ;; -d) echo rodbot > "$SB/members" ;; *) exit 99 ;; esac
EOF
stub dscacheutil <<'EOF'
#!/bin/bash
exit 0
EOF
stub stat <<'EOF'
#!/bin/bash
if [ "${@: -1}" = "$SB/zeo-ci" ]; then echo "zeo-ci:zeo-ci ${FAKE_HOME_MODE:-700}"; else exec /usr/bin/stat "$@"; fi
EOF
stub ls <<'EOF'
#!/bin/bash
if [ "${SUDO_AS:-}" = zeo-ci ]; then
    [ "${CAN_LIST:-0}" = 0 ] || exit 0
    [ "${LIST_ERROR:-0}" = 0 ] || { echo 'synthetic inspection failure' >&2; exit 2; }
    echo "ls: ${@: -1}: Permission denied" >&2; exit 1
fi
echo 'drwx------ synthetic home'
[ "${ACL_PROBE_FAIL:-0}" = 0 ] || exit 2
[ "${HOME_ACL:-0}" = 0 ] || echo ' 0: user:unexpected allow read'
exit 0
EOF
stub sudo <<'EOF'
#!/bin/bash
if [ "$1" = -l ]; then
    case "${SUDO_POLICY:-deny}" in
        deny) echo 'User zeo-ci is not allowed to run sudo'; exit 1 ;;
        grant) echo 'User zeo-ci may run the following commands: ALL'; exit 0 ;;
        *) echo 'policy inspection failed'; exit 1 ;;
    esac
fi
[ "$1" = -u ] || exit 99
user=$2; shift 2
[ "${1:-}" != -H ] || shift
if [ "$user" = zeo-ci ]; then
    [ "${AS_USER_FAIL:-0}" = 0 ] || exit 1
    if [ "$1" = /usr/bin/sudo ]; then [ "${PASSWORDLESS:-0}" = 1 ]; exit $?; fi
    if [ "$1" = /usr/bin/head ]; then
        [ "${KEY_READ:-0}" = 0 ] || exit 0
        echo 'head: Permission denied' >&2; exit 1
    fi
fi
SUDO_AS=$user exec "$@"
EOF
cat > "$SB/bin/pomar" <<'EOF'
#!/bin/bash
case " $* " in
  *' -root '*) echo 'manager not reachable: permission denied' >&2; exit 1 ;;
esac
if [ "${SUDO_AS:-}" = zeo-ci ] && ! grep -qw zeo-ci "$SB/members"; then echo 'manager not reachable: permission denied' >&2; exit 1; fi
case "$2" in
  capacity) [ "${NO_DRAIN:-0}" = 0 ] && echo '{"live":0,"draining":false}' || echo '{"live":0}' ;;
  start)
    case " $* " in
      *' -class ci-zero-employee '*) echo 'manager: 400 Bad Request: manager: invalid attempt id "BAD_ID"' >&2 ;;
      *) echo 'manager: 400 Bad Request: manager: no job class "ci-other"' >&2 ;;
    esac
    exit 1 ;;
  drain|evict) echo 'manager: 404 Not Found:' >&2; exit 1 ;;
  *) exit 99 ;;
esac
EOF
chmod 700 "$SB/bin/pomar"
export PATH=$SB/stubs:$PATH
PASS=0 FAIL=0
check() { if "$2"; then echo "PASS  $1"; PASS=$((PASS+1)); else echo "FAIL  $1"; FAIL=$((FAIL+1)); fi; }
reset() {
    echo rodbot > "$SB/members"
    : > "$SB/mutations"; : > "$SB/probes"
    printf 'pin=72f4b4fe4ea3a311ad6910bf97f0547e664bfe24\ncheck_ok=synthetic-time 72f4b4fe4ea3a311ad6910bf97f0547e664bfe24\n' > "$SB/pomar/install-record"
}
run() { /bin/bash "$SB/op.sh" "$@" > "$SB/out" 2>&1; }
grant_ok() { reset; run grant && [ "$(cat "$SB/members")" = 'rodbot zeo-ci' ] && [ "$(wc -l < "$SB/mutations" | tr -d ' ')" = 1 ]; }
grant_twice() { grant_ok && run grant && [ "$(wc -l < "$SB/mutations" | tr -d ' ')" = 1 ]; }
refuse() {
    reset
    env "$1=$2" /bin/bash "$SB/op.sh" grant > "$SB/out" 2>&1; local rc=$?
    [ "$rc" = 1 ] && [ ! -s "$SB/mutations" ] && [ "$(cat "$SB/members")" = rodbot ]
}
password() { refuse FAKE_PASSWORD 'not-*'; }
primary_gid() { refuse FAKE_PRIMARY_GID 461; }
primary_missing() { refuse NO_PRIMARY_GROUP 1; }
uid() { refuse FAKE_UID 461; }
shell() { refuse FAKE_SHELL /bin/zsh; }
home_mode() { refuse FAKE_HOME_MODE 755; }
acl() { refuse HOME_ACL 1; }
acl_probe() { refuse ACL_PROBE_FAIL 1; }
groups() { refuse FAKE_GROUPS 'zeo-ci everyone unlisted-rights-group'; }
group_probe() { refuse FAKE_GROUPS ''; }
sudo_grant() { refuse SUDO_POLICY grant; }
sudo_unknown() { refuse SUDO_POLICY unknown; }
sudo_passwordless() { refuse PASSWORDLESS 1; }
cannot_run() { refuse AS_USER_FAIL 1; }
listing_grant() { refuse CAN_LIST 1; }
listing_unknown() { refuse LIST_ERROR 1; }
ssh_missing() { refuse UNREADABLE_GROUP com.apple.access_ssh; }
admin_probe() { refuse UNREADABLE_GROUP admin; }
admin_member() { refuse MEMBER_OF admin; }
home_symlink() {
    reset
    mv "$SB/zeo-ci" "$SB/home-real"; ln -s "$SB/home-real" "$SB/zeo-ci"
    run grant; local rc=$?
    rm "$SB/zeo-ci"; mv "$SB/home-real" "$SB/zeo-ci"
    [ "$rc" = 1 ] && [ ! -s "$SB/mutations" ]
}
changed_source() {
    reset
    echo '# changed' >> "$SB/zci1-account-v5.sh"
    run grant; local rc=$?
    cp "$HERE/zci1-account-v5.sh" "$SB/zci1-account-v5.sh"
    [ "$rc" = 1 ] && [ ! -s "$SB/probes" ] && [ ! -s "$SB/mutations" ] || {
        # CI-4's explicit user-existence query precedes the adapter; no
        # baseline probes or mutation may follow a source-hash rejection.
        [ "$rc" = 1 ] && [ "$(wc -l < "$SB/probes" | tr -d ' ')" = 1 ] && [ ! -s "$SB/mutations" ]
    }
}
check_and_undo() { grant_ok && run check && run undo && [ "$(cat "$SB/members")" = rodbot ] && run check; }
old_pin() {
    reset
    sed 's/72f4b4fe4ea3a311ad6910bf97f0547e664bfe24/968e38314590ab6aeba08c640eeb1a45853071ae/g' "$SB/pomar/install-record" > "$SB/old-record"
    mv "$SB/old-record" "$SB/pomar/install-record"
    run grant; local rc=$?
    [ "$rc" = 1 ] && [ ! -s "$SB/mutations" ]
}
drain_missing() { refuse NO_DRAIN 1; }
check 'complete pinned CI-1 v5 baseline permits synthetic grant' grant_ok
check 'repeated grant revalidates without another edit' grant_twice
check 'password sentinel changed: no grant' password
check 'primary-group record changed: no grant' primary_gid
check 'primary-group record absent: no grant' primary_missing
check 'UID differs: no grant' uid
check 'login shell differs: no grant' shell
check 'home mode differs: no grant' home_mode
check 'home symlink: no grant' home_symlink
check 'home ACL exists: no grant' acl
check 'home ACL inspection failed: no grant' acl_probe
check 'effective group outside complete allowlist: no grant' groups
check 'sudo policy grants commands: no grant' sudo_grant
check 'sudo policy unknown: no grant' sudo_unknown
check 'passwordless sudo probe succeeds: no grant' sudo_passwordless
check 'cannot run as CI account: no grant' cannot_run
check 'CI account can list protected directory: no grant' listing_grant
check 'listing inspection fails without denial: no grant' listing_unknown
check 'missing SSH access group remains fail-closed' ssh_missing
check 'failed sensitive-group probe remains fail-closed' admin_probe
check 'sensitive-group membership remains refused' admin_member
check 'changed CI-1 source hash is rejected before baseline execution' changed_source
check 'check and undo retain qualified access readbacks' check_and_undo
check 'old daemon pin still refuses grant' old_pin
check 'missing drain state still refuses grant' drain_missing
echo "TOTAL pass=$PASS fail=$FAIL"
[ "$FAIL" = 0 ]

````

### File: inbox-failure-tests.sh (8329 bytes; SHA-256 3d45a74a4d2ec41171e28c5f013ec422dfa8d37a0fd7f28559100448e55ab2ba)

````bash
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

````

### File: gateway-public-tests.sh (6782 bytes; SHA-256 95ebab95a21deb2045546c79b4733caf8ead8d063ee73306e52e662a656987e8)

````bash
#!/bin/bash
# Actual gateway draft with private fixture paths and stubbed account/key tools.
# Public blob is the SSH wire encoding of a synthetic all-zero Ed25519 public
# value, not a real key. No private key generation, account change or network.
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
SOURCE=${GK_SOURCE:-$HERE/opGK-v3.sh}
SB=$(mktemp -d "${TMPDIR:-/tmp}/gkv3-tests.XXXXXX") || exit 1
trap 'rm -rf "$SB"' EXIT
mkdir -p "$SB/home/.ssh" "$SB/stubs" "$SB/prep" "$SB/tmp"
export SB
KEY=$SB/home/.ssh/pomar-gateway_ed25519
KH=$SB/home/.ssh/pomar-gateway_known_hosts
export BLOB=AAAAC3NzaC1lZDI1NTE5AAAAIAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
export FINGERPRINT=SHA256:kkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkk
export CANARY=SECRET_CANARY_MUST_NEVER_BE_PUBLIC_20261003
sed -e "s|H=/Users/rodbot|H=$SB/home|" \
    -e "s|/Users/Shared/zeo-prep|$SB/prep|g" \
    -e "s|/private/tmp/opGK|$SB/tmp/opGK|g" \
    -e "s|/usr/bin/ssh-keygen|$SB/stubs/ssh-keygen|g" "$SOURCE" > "$SB/op.sh"
stub() { cat > "$SB/stubs/$1"; chmod 700 "$SB/stubs/$1"; }
stub id <<'EOF'
#!/bin/bash
if [ "$1" = -u ]; then
    if [ "${AS_USER:-root}" = rodbot ] || [ "${2:-}" = rodbot ]; then echo 503; else echo 0; fi
else exec /usr/bin/id "$@"; fi
EOF
stub scutil <<'EOF'
#!/bin/bash
echo ENG-UK-0006
EOF
stub sw_vers <<'EOF'
#!/bin/bash
echo synthetic-mac
EOF
stub sudo <<'EOF'
#!/bin/bash
[ "$1" = -u ] && [ "$2" = rodbot ] || exit 99
shift 2
echo 'as-rodbot' >> "$SB/actors"
AS_USER=rodbot exec "$@"
EOF
stub stat <<'EOF'
#!/bin/bash
path=${@: -1}
mode=$(/usr/bin/stat -f '%Lp' "$path") || exit 1
owner=rodbot; uid=503
if [ "$path" = "$SB/home/.ssh/pomar-gateway_ed25519.pub" ] && [ "${WRONG_OWNER:-0}" = 1 ]; then owner=other; uid=504; fi
case "$2" in
  '%Su %Lp') echo "$owner $mode" ;;
  '%u %Lp') echo "$uid $mode" ;;
  *) exec /usr/bin/stat "$@" ;;
esac
EOF
stub cat <<'EOF'
#!/bin/bash
# Exercise the exact caller identity; never read the synthetic secret target.
if [ "${1:-}" = "$SB/home/.ssh/pomar-gateway_ed25519.pub" ] || [ "${1:-}" = "$SB/home/.ssh/pomar-gateway_known_hosts" ]; then
    echo "public-read-as-${AS_USER:-root}" >> "$SB/actors"
    [ "${AS_USER:-root}" = rodbot ] || exit 77
fi
exec /bin/cat "$@"
EOF
stub ssh-keygen <<'EOF'
#!/bin/bash
if [ "$1" = -q ]; then
    [ "${AS_USER:-root}" = rodbot ] || exit 99
    path=${@: -1}
    printf '%s\n' "$CANARY" > "$path"
    printf 'ssh-ed25519 %s ignored-comment\n' "$BLOB" > "$path.pub"
    chmod 600 "$path" "$path.pub"
    exit 0
fi
path=${@: -1}
if [ "$path" = /dev/stdin ]; then
    IFS= read -r line || exit 1
    [ "$line" = "ssh-ed25519 $BLOB" ] || exit 1
else
    # Old drafts use pathname validation; expose that unsafe behavior to tests.
    [ -f "$path" ] || exit 1
    line=$(/bin/cat "$path") || exit 1
    case "$line" in *"$BLOB"*) ;; *) exit 1 ;; esac
fi
[ "${FINGERPRINT_FAILURE:-0}" = 0 ] || { echo "256 $FINGERPRINT ignored (ED25519)"; exit 2; }
printf '256 %s ignored (ED25519)\n' "$FINGERPRINT"
EOF
stub ssh-keyscan <<'EOF'
#!/bin/bash
printf '%s ssh-ed25519 %s\n' "${@: -1}" "$BLOB"
EOF
export PATH="$SB/stubs:/usr/bin:/bin:/usr/sbin:/sbin"
PASS=0 FAIL=0
reset() {
    rm -f "$KEY" "$KEY.pub" "$KH" "$KEY".retired-* "$SB/actors" "$SB/secret"
    rm -rf "$SB/pubdir"
    printf '%s\n' "$CANARY" > "$KEY"
    printf 'ssh-ed25519 %s comment-%s\n' "$BLOB" "$CANARY" > "$KEY.pub"
    chmod 700 "$SB/home/.ssh"
    chmod 600 "$KEY" "$KEY.pub"
    unset WRONG_OWNER FINGERPRINT_FAILURE
}
run() { /bin/bash "$SB/op.sh" "$@" > "$SB/out" 2>&1; rc=$?; }
no_leak() { ! /usr/bin/grep -q "$CANARY" "$SB/out" && ! /usr/bin/grep -R -q "$CANARY" "$SB/prep"; }
check() {
    reset; rm -f "$SB/prep/"*
    if "$2"; then echo "PASS  $1"; PASS=$((PASS+1)); else echo "FAIL  $1"; sed -n '1,8p' "$SB/out"; FAIL=$((FAIL+1)); fi
}
valid_show() { run show; [ "$rc" = 0 ] && grep -q "ssh-ed25519 $BLOB" "$SB/out" && grep -q "$FINGERPRINT" "$SB/out" && no_leak; }
rodbot_reads() { run show; [ "$rc" = 0 ] && grep -q '^public-read-as-rodbot$' "$SB/actors" && ! grep -q '^public-read-as-root$' "$SB/actors"; }
refused() { run show; [ "$rc" != 0 ] && no_leak; }
symlink() { rm "$KEY.pub"; ln -s "$KEY" "$KEY.pub"; refused; }
dangling() { rm "$KEY.pub"; ln -s "$SB/missing" "$KEY.pub"; refused; }
directory() { rm "$KEY.pub"; mkdir "$KEY.pub"; refused; r=$?; rmdir "$KEY.pub"; return "$r"; }
fifo() { rm "$KEY.pub"; mkfifo "$KEY.pub"; refused; }
secret_text() { printf '%s\n' "$CANARY" > "$KEY.pub"; refused; }
multiline() { printf 'ssh-ed25519 %s\n%s\n' "$BLOB" "$CANARY" > "$KEY.pub"; refused; }
bad_blob() { printf 'ssh-ed25519 INVALID_%s\n' "$CANARY" > "$KEY.pub"; refused; }
wrong_owner() { export WRONG_OWNER=1; refused; }
wrong_mode() { chmod 666 "$KEY.pub"; refused; }
partial_fingerprint() { export FINGERPRINT_FAILURE=1; refused; }
retire_refused() { printf '%s\n' "$CANARY" > "$KEY.pub"; run retire; [ "$rc" != 0 ] && [ -f "$KEY" ] && [ -f "$KEY.pub" ] && no_leak; }
retire_valid() { run retire; [ "$rc" = 0 ] && [ ! -e "$KEY" ] && [ ! -e "$KEY.pub" ] && grep -q "retired key fingerprint: $FINGERPRINT" "$SB/out" && grep -q 'LOCAL retirement only' "$SB/out" && no_leak; }
host_valid() { printf 'matormini ssh-ed25519 %s\n' "$BLOB" > "$KH"; chmod 600 "$KH"; run show; [ "$rc" = 0 ] && grep -q "pinned host: matormini $FINGERPRINT" "$SB/out" && no_leak; }
host_symlink() { ln -s "$KEY" "$KH"; refused; }
host_secret() { printf '%s\n' "$CANARY" > "$KH"; chmod 600 "$KH"; refused; }
make_pin() { rm "$KEY" "$KEY.pub"; run make; [ "$rc" = 0 ] && no_leak || return 1; run pin matormini "$FINGERPRINT"; [ "$rc" = 0 ] && [ -f "$KH" ] && no_leak; }
check 'validated public fields/fingerprint omit untrusted comments' valid_show
check 'public bytes are read as rodbot' rodbot_reads
check 'public symlink to private canary is refused' symlink
check 'dangling public symlink is refused' dangling
check 'public directory is refused' directory
check 'public FIFO is refused without reading it' fifo
check 'substituted secret text never prints' secret_text
check 'multiline public file never prints' multiline
check 'malformed public blob never prints' bad_blob
check 'wrong-owner public file is refused' wrong_owner
check 'world-writable public file is refused' wrong_mode
check 'partial fingerprint output with failed status is refused' partial_fingerprint
check 'retire validates public bytes before moving either half' retire_refused
check 'retire retains synthetic halves and reports only validated fingerprint' retire_valid
check 'host pin uses the same validated public reader' host_valid
check 'host pin symlink never exposes target' host_symlink
check 'substituted host-pin secret never prints' host_secret
check 'synthetic make/pin/show success retains public-only output' make_pin
echo "TOTAL pass=$PASS fail=$FAIL"
[ "$FAIL" = 0 ]

````
