#!/bin/bash
# Sandbox test of opCI4.sh (grant, check, undo), run as rodbot with no sudo.
# Paths are rewritten into a scratch directory; the directory service, sudo,
# pomar and the host's own tools are stubbed; STUB_* variables steer faults.
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
SB=$(mktemp -d "${TMPDIR:-/tmp}/ci4sb.XXXXXX"); SB=$(cd "$SB" && pwd -P)
PASS=0; FAILS=0
ok() { echo "PASS  $1"; PASS=$((PASS+1)); }
no() { echo "FAIL  $1"; FAILS=$((FAILS+1)); grep -E "^(FAIL|DONE)" "$SB/out" | sed "s/^/        /" | head -4; }
NEW=72f4b4fe4ea3a311ad6910bf97f0547e664bfe24; OLD=968e38314590ab6aeba08c640eeb1a45853071ae
mkdir -p "$SB/stubs" "$SB/shared" "$SB/pomar/run" "$SB/pomar/data/keys" "$SB/bin" "$SB/state" "$SB/zeo-ci"; : > "$SB/pomar/data/keys/result-signing.key"
ST=$SB/state; CTLP=$SB/pomar/run/ctl.sock; export SB ST NEW CTLP
sed -e "s|/Users/Shared/zeo-prep|$SB/shared|g" -e "s|/private/var/zeo-ci|$SB/zeo-ci|g" -e "s|/private/var/pomar|$SB/pomar|g" \
    -e "s|/usr/local/libexec/pomar|$SB/bin|g" -e "s|/bin/ls |$SB/stubs/ls |g" "$HERE/${OPP:-opCI4.sh}" > "$SB/op.sh"
s() { cat > "$SB/stubs/$1"; chmod +x "$SB/stubs/$1"; }
s id <<'X'
#!/bin/bash
[ "$*" = "-u" ] && { echo 0; exit 0; }; exec /usr/bin/id "$@"
X
s scutil <<'X'
#!/bin/bash
echo ENG-UK-0006
X
s sw_vers <<'X'
#!/bin/bash
echo 27.0
X
s dscacheutil <<'X'
#!/bin/bash
exit 0
X
# The directory: zeo-ci's attributes from STUB_* (absent with STUB_NO_USER); pomarctl's members in $ST/members.
s dscl <<'X'
#!/bin/bash
case "$3" in
  /Users/zeo-ci) [ -n "${STUB_NO_USER:-}" ] && exit 56
    case "${4:-}" in
      "") echo "RecordName: zeo-ci" ;;
      UniqueID) echo "UniqueID: ${STUB_UID:-460}" ;; PrimaryGroupID) echo "PrimaryGroupID: 460" ;;
      UserShell) echo "UserShell: ${STUB_SHELL:-/usr/bin/false}" ;; NFSHomeDirectory) echo "NFSHomeDirectory: $SB/zeo-ci" ;;
      IsHidden) echo "IsHidden: 1" ;;
    esac ;;
  /Groups/pomarctl) echo "GroupMembership: $(cat "$ST/members")" ;;
  *) exit 56 ;;
esac
X
s dseditgroup <<'X'
#!/bin/bash
case "$1 $2" in
  "-o checkmember") u=$4; g=$5
    [ "$g" = pomarctl ] && { grep -qw "$u" "$ST/members"; exit $?; }
    [ "$g" = "${STUB_IN_GROUP:-none}" ] && [ "$u" = zeo-ci ]; exit $? ;;
  "-o edit") [ -n "${STUB_EDIT_FAIL:-}" ] && exit 1
    if [ "$3" = -a ]; then echo "$(cat "$ST/members") $4" | xargs > "$ST/members.n"; else tr ' ' '\n' < "$ST/members" | grep -vx "$4" | xargs > "$ST/members.n"; fi
    mv "$ST/members.n" "$ST/members" ;;
esac
X
s dsmemberutil <<'X'
#!/bin/bash
u=$3; g=$5
if [ "$g" = "${STUB_PROBE_FAIL:-none}" ]; then printf 'The group %s cannot be found\nThere was an unknown error.\nGroup not found\n' "$g"; exit 7; fi
if [ "$g" = pomarctl ]; then grep -qw "$u" "$ST/members" && echo "user is a member of the group" || echo "user is not a member of the group"; exit 0; fi
[ "$g" = "${STUB_IN_GROUP:-none}" ] && [ "$u" = zeo-ci ] && echo "user is a member of the group" || echo "user is not a member of the group"
X
s stat <<'X'
#!/bin/bash
case "${@: -1}" in */zeo-ci) echo "zeo-ci:zeo-ci ${STUB_HOME_MODE:-700}" ;; *) exec /usr/bin/stat "$@" ;; esac
X
s sudo <<'X'
#!/bin/bash
[ "$1" = -u ] || exit 90
u=$2; shift 2
if [ "$u" = zeo-ci ]; then
  [ -n "${STUB_ASCI_FAIL:-}" ] && { echo "sudo: unknown user zeo-ci" >&2; exit 1; }
  if [ "$1" = /usr/bin/head ]; then [ -n "${STUB_CI_READ:-}" ] && exit 0; echo "head: ${@: -1}: Permission denied" >&2; exit 1; fi
fi
SUDO_AS=$u exec "$@"
X
s ls <<'X'
#!/bin/bash
if [ "${SUDO_AS:-}" = zeo-ci ]; then
  [ -n "${STUB_LS_OK:-}" ] && exit 0
  [ -n "${STUB_LS_OTHER:-}" ] && { echo "ls: ${@: -1}: Operation not permitted by policy" >&2; exit 1; }
  echo "ls: ${@: -1}: Permission denied" >&2; exit 1
fi
exit 0
X
# pomar: the control socket admits rodbot, and zeo-ci only while in pomarctl.
cat > "$SB/bin/pomar" <<'X'
#!/bin/bash
has() { local k=$1; shift; case " $* " in *" $k "*) return 0 ;; esac; return 1; }
val() { local k=$1; shift; while [ $# -gt 0 ]; do [ "$1" = "$k" ] && { echo "$2"; return; }; shift; done; }
if [ "$1" = attempt ] && has -socket "$@"; then
  if [ "${SUDO_AS:-}" = zeo-ci ] && ! grep -qw zeo-ci "$ST/members"; then echo "manager not reachable: dial unix $CTLP: connect: permission denied" >&2; exit 1; fi
  case "$2" in
    capacity) [ -n "${STUB_NO_DRAIN:-}" ] && echo '{"live":0}' || echo '{"live":0,"draining":false}' ;;
    start) c=$(val -class "$@"); i=$(val -id "$@")
      if [ "$c" != ci-zero-employee ] && [ -z "${STUB_OTHER_CLASS:-}" ]; then echo "manager: 400 Bad Request: manager: no job class \"$c\" on this manager" >&2; exit 1; fi
      echo "manager: 400 Bad Request: manager: invalid attempt id \"$i\"" >&2; exit 1 ;;
    drain) [ -n "${STUB_CTL_DRAIN:-}" ] && exit 0
      [ -n "${STUB_DRAIN_PERM:-}" ] && { echo "manager not reachable: dial unix: connect: permission denied" >&2; exit 1; }
      echo "manager: 404 Not Found: " >&2; exit 1 ;;
    evict) echo "manager: 404 Not Found: " >&2; exit 1 ;;
  esac
  exit 0
fi
[ "$1" = attempt ] && has -root "$@" && { [ -n "${STUB_OWNER:-}" ] && exit 0; echo "manager not reachable: dial unix: connect: permission denied" >&2; exit 1; }
exit 0
X
chmod +x "$SB/bin/pomar"
export PATH="$SB/stubs:$PATH"
run() { bash "$SB/op.sh" "$@" > "$SB/out" 2>&1; echo $?; }
has() { grep -q -- "$1" "$SB/out"; }
rec() { printf 'pin=%s\ncheck_ok=20260929T060000Z %s\n' "$1" "$2" > "$SB/pomar/install-record"; }
reset() { echo rodbot > "$ST/members"; rec $NEW $NEW; }

reset
[ "$(run bogus)" = 2 ] && ok "a bad mode exits 2" || no "bad mode"
[ "$(STUB_NO_USER=1 run grant)" = 1 ] && has "CI-1 makes it" && [ "$(cat $ST/members)" = rodbot ] && ok "no zeo-ci: refused, nothing changed" || no "no user"
[ "$(STUB_SHELL=/bin/zsh run grant)" = 1 ] && has "not as CI-1 makes it: shell" && [ "$(cat $ST/members)" = rodbot ] && ok "a login shell: refused" || no "shell"
[ "$(STUB_UID=461 run grant)" = 1 ] && has "not as CI-1 makes it: uid" && ok "another uid: refused" || no "uid"
[ "$(STUB_IN_GROUP=admin run grant)" = 1 ] && has "in-admin" && [ "$(cat $ST/members)" = rodbot ] && ok "zeo-ci in admin: refused" || no "admin"
[ "$(STUB_HOME_MODE=755 run grant)" = 1 ] && has "not as CI-1 makes it: home" && ok "a home open to others: refused" || no "home"
rec $OLD "$OLD"; [ "$(run grant)" = 1 ] && has "run the upgrade first" && [ "$(cat $ST/members)" = rodbot ] && ok "the old build: refused" || no "old build"
rec $NEW "$OLD"; [ "$(run grant)" = 1 ] && has "run opP check first" && ok "check_ok for the old build: refused" || no "check_ok old"
reset; [ "$(STUB_NO_DRAIN=1 run grant)" = 1 ] && has "no drain state" && [ "$(cat $ST/members)" = rodbot ] && ok "a daemon without the drain: refused" || no "no drain"
echo "rodbot someone" > "$ST/members"; [ "$(run grant)" = 1 ] && has "not rodbot alone" && [ "$(cat $ST/members)" = "rodbot someone" ] && ok "pomarctl with another member: refused, not added to" || no "other member"
reset; [ "$(STUB_EDIT_FAIL=1 run grant)" = 1 ] && has "could not add" && ok "a failed add: FAIL" || no "edit fail"
reset; [ "$(run grant)" = 0 ] && [ "$(cat $ST/members)" = "rodbot zeo-ci" ] && has "zeo-ci joined pomarctl" && has "zeo-ci reaches the control socket" && has "cannot reach the owner's socket" && has "cannot open the signing key (Permission denied)" && has "cannot list the data root (Permission denied)" && has "cannot list" && has "admitted to ci-zero-employee.s validation" && has "another class is not available" && has "drain is unavailable" && has "eviction is unavailable" && ok "grant: zeo-ci joins, reaches the control socket, and nothing else" || no "grant"
[ "$(run grant)" = 0 ] && has "already in pomarctl" && [ "$(cat $ST/members)" = "rodbot zeo-ci" ] && ok "grant again: already in, readbacks pass" || no "grant again"
[ "$(run check)" = 0 ] && has "members are rodbot and zeo-ci" && ok "check as a member" || no "check member"
[ "$(STUB_CI_READ=1 run check)" = 1 ] && has "zeo-ci can open the signing key" && ok "zeo-ci opening the signing key fails the check" || no "ci read"
[ "$(STUB_CTL_DRAIN=1 run check)" = 1 ] && has "a drain through the control socket as zeo-ci" && ok "a drain that succeeds through the control socket fails the check" || no "ctl drain"
[ "$(STUB_DRAIN_PERM=1 run check)" = 1 ] && ok "a drain refused for another reason (a permission failure, not 404) fails the check" || no "drain answer"
[ "$(STUB_OTHER_CLASS=1 run check)" = 1 ] && has "was not refused as no such class" && ok "another class that is accepted fails the check" || no "other class"
[ "$(STUB_OWNER=1 run check)" = 1 ] && has "zeo-ci and the owner's socket" && ok "zeo-ci on the owner's socket fails the check" || no "owner"
[ "$(STUB_LS_OK=1 run check)" = 1 ] && has "can list" && ok "zeo-ci listing /private/var/pomar fails the check" || no "ls"
[ "$(run undo)" = 0 ] && [ "$(cat $ST/members)" = rodbot ] && has "zeo-ci left pomarctl" && has "cannot connect to the control socket (permission denied)" && ok "undo: zeo-ci leaves, and can no longer reach the control socket" || no "undo"
[ "$(run undo)" = 0 ] && has "nothing to undo" && ok "undo again: nothing to undo" || no "undo again"
[ "$(run check)" = 0 ] && has "only member is rodbot" && ok "check as a non-member" || no "check not member"
# v4 (the council's note of 2026-10-02 05:57Z §2): a failed probe is never absence or denial
reset; [ "$(STUB_PROBE_FAIL=admin run grant)" = 1 ] && has "unreadable-admin" && [ "$(cat $ST/members)" = rodbot ] && ok "a membership probe that fails on admin: refused, not read as 'not a member'" || no "probe admin"
reset; [ "$(STUB_PROBE_FAIL=pomarctl run check)" = 1 ] && has "could not tell whether zeo-ci is in pomarctl" && ! has "only member is rodbot" && ok "a membership probe that fails on pomarctl: FAIL, no readbacks chosen from it" || no "probe pomarctl"
reset; [ "$(STUB_ASCI_FAIL=1 run check)" = 1 ] && has "nothing runs as zeo-ci" && ! has "cannot list" && ok "nothing runs as zeo-ci: FAIL, not read as 'cannot'" || no "as_ci fail"
reset; [ "$(STUB_LS_OTHER=1 run check)" = 1 ] && has "not a permission refusal" && ok "a listing refused for another reason: FAIL, it proves nothing" || no "ls other"
reset; mv "$SB/pomar/data/keys/result-signing.key" "$SB/k.away"; [ "$(run check)" = 1 ] && has "does not exist" && ok "a missing signing key: FAIL, 'cannot open' would prove nothing" || no "key missing"; mv "$SB/k.away" "$SB/pomar/data/keys/result-signing.key"
echo "TOTAL pass=$PASS fail=$FAILS"
[ $FAILS = 0 ]
