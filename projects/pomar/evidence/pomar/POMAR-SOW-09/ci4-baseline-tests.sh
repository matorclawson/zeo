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
