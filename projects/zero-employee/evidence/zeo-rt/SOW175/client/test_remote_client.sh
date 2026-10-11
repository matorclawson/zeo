#!/bin/bash
set -euo pipefail
candidate=${1:-$(cd "$(dirname "$0")" && pwd)/zmsg-remote}
baseline=${2:-/Users/rodbot/.local/share/zeo/messenger/bin/zmsg-remote}
[ -f "$candidate" ] && [ -f "$baseline" ]
rt_case_dir=$(mktemp -d "${TMPDIR:?set TMPDIR to the approved scratch root}/rt-inbox-format.XXXXXX")
trap 'rm -r "$rt_case_dir"' EXIT
mkdir "$rt_case_dir/bin"
cat > "$rt_case_dir/bin/curl" <<'EOF'
#!/bin/bash
exec /bin/cat "$RT_TEST_RESPONSE"
EOF
chmod 755 "$rt_case_dir/bin/curl"
rt_jq=$(command -v jq)
rt_path="$rt_case_dir/bin:$(dirname "$rt_jq"):/usr/bin:/bin"
row='2026-10-11 04:13  p2  msg-fixture-dated  from fixture  Subject includes ans_decoy'
rt_pass=0
reset_case() { rm -f "$rt_case_dir/state/told-rt-fixture" "$rt_case_dir/state/wake-rt-fixture.pid"; }
response() { "$rt_jq" -n --arg text "$1" '{exit:0,output:$text}' > "$rt_case_dir/response"; }
run_client() {
  local script=$1; shift
  set +e
  env -i PATH="$rt_path" ZMAIL_INSTANCE=rt-fixture ZMAIL_URL=http://fixture.invalid \
    ZMAIL_STATE="$rt_case_dir/state" RT_TEST_RESPONSE="$rt_case_dir/response" \
    /bin/bash "$script" "$@" > "$rt_case_dir/stdout" 2> "$rt_case_dir/stderr"
  rt_exit=$?
  set -e
}
assert_exit() { [ "$rt_exit" = "$1" ] || { cat "$rt_case_dir/stderr" >&2; echo "FAIL: exit $rt_exit, wanted $1" >&2; exit 1; }; }
assert_told() { [ "$(cat "$rt_case_dir/state/told-rt-fixture")" = "$1" ] || { echo 'FAIL: told ID' >&2; exit 1; }; }
pass() { rt_pass=$((rt_pass+1)); printf 'PASS: %s\n' "$1"; }
response $'1 unread\n'"$row"
run_client "$baseline" wake --timeout 0 --interval 1; assert_exit 0; assert_told ''; pass 'deployed control silently skips dated row'
reset_case
run_client "$candidate" wake --timeout 0 --interval 1; assert_exit 2; assert_told msg-fixture-dated
[ "$(grep -cF "$row" "$rt_case_dir/stderr")" = 1 ]
run_client "$candidate" wake --timeout 0 --interval 1; assert_exit 0; assert_told msg-fixture-dated
pass 'dated wake records real ID and deduplicates'
reset_case; response $'1 unread\nans_fixture from fixture subject'
run_client "$candidate" wake --timeout 0 --interval 1; assert_exit 2; assert_told ans_fixture; pass 'legacy row with empty told state'
reset_case; marked=${row/p2/p0!}; response $'3 unread\n'"$marked"$'\n'"$marked"$'\nans_second from fixture'
run_client "$candidate" wake --timeout 0 --interval 1; assert_exit 2; assert_told $'msg-fixture-dated\nans_second'
[ "$(grep -cF "$marked" "$rt_case_dir/stderr")" = 1 ]; pass 'priority marker, mixed formats and duplicate row'
reset_case; response $'0 unread\nSubject: msg-decoy\n2026-10-11 04:13 p9 msg-bad from fixture\n2026-10-11 04:13 p1 msg-bad not-from fixture'
run_client "$candidate" wake --timeout 0 --interval 1; assert_exit 0; assert_told ''; pass 'headers and subject IDs are not rows'
reset_case; response $'[Zeo Messenger]\n'"$row"
run_client "$candidate" notify; assert_exit 0; assert_told msg-fixture-dated
response $'1 unread\n'"$row"; run_client "$candidate" wake --timeout 0 --interval 1; assert_exit 0
pass 'notify records dated ID, preventing repeated wake'
reset_case; hook=$("$rt_jq" -cn --arg row "$row" '{hookSpecificOutput:{additionalContext:$row}}'); response "$hook"
run_client "$candidate" notify --hook UserPromptSubmit; assert_exit 0; assert_told msg-fixture-dated
"$rt_jq" -e --arg row "$row" '.hookSpecificOutput.additionalContext == $row' "$rt_case_dir/stdout" >/dev/null
pass 'hook context retains output and marks real ID'
reset_case; response ''; run_client "$candidate" notify; assert_exit 0; assert_told ''; pass 'empty notification exits successfully'
[ "$rt_pass" = 8 ]; printf '%s/8 parser regressions PASS; no network, shared notification state or actor operation.\n' "$rt_pass"
