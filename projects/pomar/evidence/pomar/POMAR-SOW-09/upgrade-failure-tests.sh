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
