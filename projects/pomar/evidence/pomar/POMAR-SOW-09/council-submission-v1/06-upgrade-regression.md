# Pomar council correction packet — part 6/7

Response to #764 comment 5969669866. New draft bytes from local records commit `11a94ec29574d01e95c300b676c4ef314e313b79`. No host execution or clearance. Target remains `72f4b4fe`; order remains review → corrected upgrade → CI-1 v5 → corrected CI-4 → publication.

Full broader upgrade regression harness and completed receipt: 81 passes, zero failures. This manages only its own synthetic listener/sleep children and private fixture files. No real service or account is changed.

### File: upgrade-integration-tests-v12.sh (35125 bytes; SHA-256 fb9ef79f9dae7e4a95e1297d90e8646049516f9d79b72d781873f6b6b5c7b182)

````bash
#!/bin/bash
# Sandbox test of opP-v12.sh (install, check, measure, reboot, upgrade, rollback,
# after-reboot, undo), run as rodbot with no sudo. Paths are rewritten into a
# scratch directory; every system command the script uses is stubbed, and a
# stub `pomar` keeps attempt state in a file. STUB_* variables steer failures.
# Prints one line per scenario and a total.
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
SB=$(mktemp -d "${TMPDIR:-/tmp}/p3sb.XXXXXX")
SB=$(cd "$SB" && pwd -P)
cleanup() { [ ! -x "$SB/stubs/launchctl" ] || "$SB/stubs/launchctl" bootout x >/dev/null 2>&1; rm -rf "$SB"; }
trap cleanup EXIT
PASS=0; FAILS=0
ok() { echo "PASS  $1"; PASS=$((PASS+1)); }
no() { echo "FAIL  $1"; FAILS=$((FAILS+1)); [ -f "$SB/out" ] && grep -E "^(FAIL|DONE)" "$SB/out" | sed "s/^/        /" | head -4; }
PIN=968e38314590ab6aeba08c640eeb1a45853071ae
KSHA=fb2cfb79eb1ae19447a85d75682d7fa5cfec97e24beb2609a492b806e8072c8d
mkdir -p "$SB/pomar/home/.ssh" "$SB/shared" "$SB/stubs" "$SB/libexec" "$SB/LaunchDaemons" "$SB/vtmp" "$SB/state"
chmod 700 "$SB/pomar/home"
touch "$SB/pomar/home/.ssh/config"
sed -e "s|/private/var/pomar-p-archive|$SB/archive|g" -e "s|/private/var/pomar|$SB/pomar|g" \
    -e "s|/usr/local/libexec/pomar|$SB/libexec/pomar|g" -e "s|/Library/LaunchDaemons|$SB/LaunchDaemons|g" \
    -e "s|/private/var/tmp|$SB/vtmp|g" -e "s|/Users/Shared/zeo-prep|$SB/shared|g" \
    -e "s|/opt/homebrew/bin/go|$SB/stubs/go|g" -e "s|chown root:wheel|true|g" \
    -e "s/^CTL_SETTLE=10\$/CTL_SETTLE=0/" -e 's/seq 1 120/seq 1 2/g' -e 's/seq 1 30/seq 1 2/g' "$HERE/${OPP:-opP-v12.sh}" > "$SB/opP.sh"
export SB PIN KSHA ST="$SB/state" CTLP="$SB/pomar/run/ctl.sock"

s() { cat > "$SB/stubs/$1"; chmod +x "$SB/stubs/$1"; }
s sleep <<'EOF'
#!/bin/bash
case "$1" in 3600) exec /bin/sleep "$@" ;; 0.5) exec /bin/sleep 0.1 ;; *) exec /bin/sleep 0.01 ;; esac
EOF
s id <<'EOF'
#!/bin/bash
case "$*" in "-u") echo "${STUB_UID:-0}" ;; "-u _pomar") echo 410 ;; "_pomar") echo "uid=410(_pomar) gid=410(_pomar)" ;; *) /usr/bin/id "$@" ;; esac
EOF
s scutil <<'EOF'
#!/bin/bash
echo ENG-UK-0006
EOF
s dscl <<'EOF'
#!/bin/bash
case "$*" in
  *"/Users/_pomar NFSHomeDirectory"*) echo "NFSHomeDirectory: $SB/pomar/home" ;;
  *"/Groups/pomarctl PrimaryGroupID"*) [ -f "$ST/gid" ] && echo "PrimaryGroupID: $(cat "$ST/gid")" || exit 56 ;;
  *"/Groups/pomarctl GroupMembership"*) [ -f "$ST/members" ] && echo "GroupMembership: $(cat "$ST/members")" || exit 56 ;;
  *"-search /Groups PrimaryGroupID 411"*) [ -n "${STUB_411_TAKEN:-}" ] && echo "somegroup PrimaryGroupID = (411)" ;;
  *"-search"*) ;;
esac
EOF
s dseditgroup <<'EOF'
#!/bin/bash
case "$*" in
  *"-o create"*) g=$(echo "$*" | sed 's/.*-i \([0-9]*\).*/\1/'); echo "$g" > "$ST/gid" ;;
  *"-o checkmember -m rodbot"*) grep -qw rodbot "$ST/members" 2>/dev/null ;;
  *"-o edit -a rodbot"*) printf '%s' "$(cat "$ST/members" 2>/dev/null) rodbot" | xargs > "$ST/members.new"; mv "$ST/members.new" "$ST/members" ;;
esac
EOF
s dscacheutil <<'EOF'
#!/bin/bash
exit 0
EOF
s lsof <<'EOF'
#!/bin/bash
# The manager's own files: the control socket's path once (the listener), and once more
# per open connection; STUB_HELD_CONN holds one that never closes.
echo "COMMAND PID USER FD TYPE DEVICE SIZE/OFF NODE NAME"
echo "pomar 1 _pomar 8u unix 0x1 0t0 $CTLP"
[ -n "${STUB_HELD_CONN:-}" ] && echo "pomar 1 _pomar 9u unix 0x2 0t0 $CTLP"
exit 0
EOF
s pgrep <<'EOF'
#!/bin/bash
# STUB_SYNC_RUNNING: the manager has a git child (a mirror sync) that never ends.
[ "${1:-}" = -P ] && [ -n "${STUB_SYNC_RUNNING:-}" ] && { echo 4242; exit 0; }
exec /usr/bin/pgrep "$@"
EOF
s grep <<'EOF'
#!/bin/bash
# STUB_GREP_FAIL_KEY: the copy of the install record without that key fails to read (exit 2), as a read error would.
if [ -n "${STUB_GREP_FAIL_KEY:-}" ] && [ "${1:-}" = -v ] && [ "${2:-}" = "^$STUB_GREP_FAIL_KEY=" ]; then echo "grep: read error" >&2; exit 2; fi
exec /usr/bin/grep "$@"
EOF
s install <<'EOF'
#!/bin/bash
a=(); while [ $# -gt 0 ]; do case "$1" in -o|-g) shift 2 ;; *) a+=("$1"); shift ;; esac; done
if [ -n "${STUB_INSTALL_FAIL_NEW:-}" ]; then for x in "${a[@]}"; do case "$x" in */build/pomar) /bin/cp "$x" "${a[${#a[@]}-1]}"; echo "install: failed part-way" >&2; exit 1 ;; esac; done; fi
exec /usr/bin/install "${a[@]}"
EOF
s stat <<'EOF'
#!/bin/bash
# The designed owners, by path: the sandbox's files are all rodbot's.
p="${@: -1}"
case "$p" in /dev/console) echo "${STUB_CONSOLE:-root}"; exit 0 ;; esac
out=$(/usr/bin/stat "$@") || exit $?
case "$p" in *"/pomar/install-record"*|*"/libexec/"*) og="root:wheel" ;; *"/pomar/run"*) og="_pomar:pomarctl" ;; *) og="_pomar:_pomar" ;; esac
me=$(/usr/bin/id -un)
printf '%s\n' "$out" | sed -e "s/^$me:[^ ]*/$og/" -e "s/^$me /${og%%:*} /"
EOF
s sudo <<'EOF'
#!/bin/bash
[ "$1" = -u ] || exit 90
u=$2; shift 2; [ "${1:-}" = -H ] && shift
if [ "$u" = rodbot ] && [ "$1" = test ]; then [ -n "${STUB_RODBOT_READ:-}" ] && exit 0 || exit 1; fi
SUDO_AS=$u exec "$@"
EOF
s pomar <<'EOF'
#!/bin/bash
# A stand-in for the pomar CLI and its manager; attempts end at once.
L="$ST/attempts"; touch "$L"
has() { local k=$1; shift; case " $* " in *" $k "*) return 0 ;; esac; return 1; }
case "$1 ${2:-}" in
  "version "*) echo "pomar 0.0.0-dev" ;;
  "venue init") ;;
  "smoke fetch-kernel") echo "kernel_sha256=${STUB_KERNEL:-$KSHA}" ;;
  "base build") [ -n "${STUB_BASE_FAIL:-}" ] && { echo "base: failed" >&2; exit 1; }; echo "base: built" ;;
  "result verify")
    f=$(echo "$*" | sed 's/.*-reply \([^ ]*\).*/\1/')
    if [ -z "${STUB_VERIFY_ALWAYS:-}" ] && grep -q '"exit_code":1' "$f"; then echo "result verify: FAILED"; exit 1; fi
    echo "result verify: ok (key ${STUB_KID:-kid1})" ;;
  "attempt "*)
    if [ "${SUDO_AS:-}" = rodbot ] && has -root "$@"; then echo "manager not reachable: permission denied" >&2; exit 1; fi
    if has -socket "$@" && [ -S "$CTLP" ] && [ "$(/usr/bin/stat -f %Lp "$CTLP")" = 600 ] && [ "${SUDO_AS:-}" != _pomar ]; then echo "manager not reachable: dial unix: permission denied" >&2; exit 1; fi
    if [ -f "$ST/list-dead" ]; then echo "manager not reachable: connection refused" >&2; exit 1; fi
    case "$2" in
      capacity) if [ -n "${STUB_CAP_WRONG:-}" ]; then echo '{"class":{"name":"ci","vcpu":2,"memory_bytes":2147483648,"concurrency":7},"host":{"cpu_slots":14,"memory_bytes":42949672960}}'; else echo '{"class":{"name":"ci-zero-employee","vcpu":4,"memory_bytes":6442450944,"concurrency":3,"time_limit_s":1800},"host":{"cpu_slots":12,"memory_bytes":25769803776,"budget":true}}'; fi ;;
      signing-key) echo "{\"algorithm\":\"ed25519\",\"key_id\":\"${STUB_KID:-kid1}\",\"public_key\":\"PUB\"}" ;;
      evict|rm) [ -n "${STUB_CTL_WRITES:-}" ] && exit 0; echo "manager: 405 Method Not Allowed" >&2; exit 1 ;;
      list) printf '['; sep=""; { [ -n "${STUB_LIVE:-}" ] || [ -f "$ST/live-now" ] || { [ -n "${STUB_GAP_START:-}" ] && [ "${SUDO_AS:-}" = _pomar ]; }; } && { printf '{"attempt":"live1","state":"%s","exit_code":null}' "${STUB_LIVE_STATE:-running}"; sep=,; }; while read -r id st code; do printf '%s{"attempt":"%s","state":"%s","exit_code":%s}' "$sep" "$id" "$st" "$code"; sep=,; done < "$L"; echo ']' ;;
      start)
        id=$(echo "$*" | sed 's/.*-id \([^ ]*\).*/\1/')
        case "$id" in *-extra-*) [ -z "${STUB_EXTRA:-}" ] && { echo "manager: 503 Service Unavailable: capacity: refused (class-concurrency): 7 live" >&2; exit 1; } ;; esac
        code=0; [ -n "${STUB_GATE_FAIL:-}" ] && code=1
        [ -n "${STUB_GATE_TIMEOUT:-}" ] && { echo "$id timed-out null" >> "$L"; echo "{}"; exit 0; }
        echo "$id exited $code" >> "$L"; echo '{}' ;;
    esac ;;
  *) echo "stub pomar: $*" ;;
esac
EOF
s curl <<'EOF'
#!/bin/bash
echo '{"result":{"attempt":"x","exit_code":0,"state":"exited"},"signature":"c2ln","key_id":"'"${STUB_KID:-kid1}"'"}'
EOF
s launchctl <<'EOF'
#!/bin/bash
# launchd as it behaves: bootout of a job that is not loaded fails (3); a
# loaded job may have no process. STUB_NEW_REFUSE: the new build is refused
# at bootstrap; STUB_NEW_CRASH: it loads, but its manager never opens a socket.
new=0; grep -q "built at 72f4b4fe4ea3a311ad6910bf97f0547e664bfe24" "$SB/libexec/pomar/pomar" 2>/dev/null && new=1
case "$1" in
  bootstrap)
    [ -f "$ST/loaded" ] && { echo "Bootstrap failed: 5: Input/output error" >&2; exit 5; }
    [ $new = 1 ] && [ -n "${STUB_NEW_REFUSE:-}" ] && { echo "Bootstrap failed: 5: Input/output error" >&2; exit 5; }
    touch "$ST/loaded"
    [ $new = 1 ] && [ -n "${STUB_NEW_CRASH:-}" ] && exit 0
    mkdir -p "$SB/pomar/data/manager"; [ -z "${STUB_NO_BV:-}" ] && echo "{\"event\":\"base-verified\",\"time\":\"$(date -u +%Y-%m-%dT%H:%M:%S).9Z\",\"detail\":\"ci-zero-employee\"}" >> "$SB/pomar/data/manager/events.jsonl"; mkdir -p "$SB/pomar/data/keys"; chmod 700 "$SB/pomar/data/keys"; touch "$SB/pomar/data/keys/result-signing.key"; chmod 600 "$SB/pomar/data/keys/result-signing.key"; mkdir -p "$(dirname "$CTLP")"; (cd "$(dirname "$CTLP")" && exec /usr/bin/nc -lU ctl.sock) >/dev/null 2>&1 & echo $! > "$ST/nc"; sleep 0.5; chmod 660 "$CTLP"; sleep 3600 >/dev/null 2>&1 & echo $! > "$ST/pid" ;;
  print)
    [ -f "$ST/loaded" ] || exit 113
    if [ -f "$ST/pid" ] && kill -0 "$(cat "$ST/pid")" 2>/dev/null; then printf 'state = running\n\truns = 1\n\tpid = %s\n' "$(cat "$ST/pid")"; else printf 'state = not running\n\truns = 3\n'; fi ;;
  bootout)
    [ -f "$ST/loaded" ] || { echo "Boot-out failed: 3: No such process" >&2; exit 3; }
    for f in pid nc; do [ -f "$ST/$f" ] && kill "$(cat "$ST/$f")" 2>/dev/null; rm -f "$ST/$f"; done; rm -f "$CTLP" "$ST/loaded" "$ST/list-dead" ;;
esac
EOF
s ps <<'EOF'
#!/bin/bash
case "$*" in
  *"-o user= -p"*) echo "${STUB_DAEMON_USER:-_pomar}" ;;
  *"-o comm= -p"*) echo "$SB/libexec/pomar/pomar" ;;
  *"-axo user=,args="*) echo "${STUB_HELPER_USER:-_pomar} /x/pomar-host helper --attempt a"; echo "_pomar /System/Library/Frameworks/Virtualization.framework/com.apple.Virtualization.VirtualMachine" ;;
  *) /bin/ps "$@" ;;
esac
EOF
s git <<'EOF'
#!/bin/bash
case "$*" in
  clone*) mkdir -p "${@: -1}" ;;
  *rev-parse*) cat "$ST/head" 2>/dev/null || echo "$PIN" ;;
  *"status --porcelain"*) ;;
  *checkout*) echo "${@: -1}" > "$ST/head" ;;
esac
EOF
s go <<'EOF'
#!/bin/bash
o=$(echo "$*" | sed 's/.*-o \([^ ]*\).*/\1/'); cp "$SB/stubs/pomar" "$o"; echo "# built at $(cat "$ST/head" 2>/dev/null)" >> "$o"; if [ -n "${STUB_LIVE_DURING_BUILD:-}" ]; then touch "$ST/live-now"; fi; if [ -n "${STUB_LIST_DEAD_AFTER_BUILD:-}" ]; then touch "$ST/list-dead"; fi; exit 0
EOF
s file <<'EOF'
#!/bin/bash
echo "$1: ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), statically linked"
EOF
s swift <<'EOF'
#!/bin/bash
case "$*" in *--show-bin-path*) echo "$SB/vtmp/swiftbin" ;; *) mkdir -p "$SB/vtmp/swiftbin"; cp "$SB/stubs/pomar" "$SB/vtmp/swiftbin/pomar-host"; echo "# host built at $(cat "$ST/head" 2>/dev/null)" >> "$SB/vtmp/swiftbin/pomar-host"; echo "Build complete!" ;; esac
EOF
s codesign <<'EOF'
#!/bin/bash
case "$*" in *"-dvvv"*) echo "CDHash=cd$(shasum -a 256 "${@: -1}" | cut -c1-8)" >&2 ;; *"--entitlements -"*) echo "[Key] com.apple.security.virtualization" ;; esac
EOF
s xattr <<'EOF'
#!/bin/bash
[ -n "${STUB_QUARANTINE:-}" ] && { echo "0081;x"; exit 0; }; exit 1
EOF
s fdesetup <<'EOF'
#!/bin/bash
echo "stub authrestart" > "$ST/rebooted"
EOF
s sysctl <<'EOF'
#!/bin/bash
echo "{ sec = ${STUB_BOOT:-1}, usec = 0 } Sat Sep 26 00:00:00 2026"
EOF
s sshd <<'EOF'
#!/bin/bash
echo "passwordauthentication no"; echo "kbdinteractiveauthentication no"; echo "authenticationmethods publickey"
EOF
export PATH="$SB/stubs:$PATH"

run() { bash "$SB/opP.sh" "$@" > "$SB/out" 2>&1; echo $?; }
has() { grep -q -- "$1" "$SB/out"; }
R=$SB/pomar/install-record

# 1. install with no keys: refused before anything
mv "$SB/pomar/home/.ssh" "$SB/ssh.aside"
[ "$(run install)" = 1 ] && has "no deploy keys" && [ ! -e "$SB/libexec/pomar" ] && ok "install without keys: refused, nothing made" || no "install without keys"
mv "$SB/ssh.aside" "$SB/pomar/home/.ssh"
# 2. check with nothing installed
[ "$(run check)" = 1 ] && has "nothing installed" && ok "check before install: refused" || no "check before install"
# 3. a foreign install in the way
mkdir -p "$SB/libexec/pomar"
[ "$(run install)" = 1 ] && has "did not install it" && [ ! -f "$R" ] && ok "a foreign install in the way: refused, untouched" || no "foreign install"
rmdir "$SB/libexec/pomar"
# 4. pomarctl already has another member
echo 412 > "$ST/gid"; echo "someone" > "$ST/members"
[ "$(run install)" = 1 ] && has "members are" && ok "pomarctl with another member: refused" || no "pomarctl other member"
rm -f "$ST/gid" "$ST/members"
# 5. a wrong kernel stops the install
[ "$(STUB_KERNEL=deadbeef run install)" = 1 ] && has "does not match its pin" && [ ! -e "$SB/LaunchDaemons/org.zeroemployee.pomar.manager.plist" ] && ok "a wrong kernel stops before the daemon" || no "wrong kernel"
# the half-install above left a record: undo it the way Rod would
[ "$(run undo)" = 0 ] && [ ! -e "$SB/libexec/pomar" ] && [ ! -f "$R" ] && ok "undo after a failed install: binaries and record archived" || no "undo after failed install"
# 6. install, fresh (411 taken: it takes 412); the failed install above made a group, which undo keeps
rm -f "$ST/gid" "$ST/members"
rc=$(STUB_411_TAKEN=1 run install)
[ "$rc" = 0 ] && ok "install: exit 0" || { no "install fresh (rc=$rc)"; grep -E "^FAIL" "$SB/out"; }
[ "$(cat "$ST/gid" 2>/dev/null)" = 412 ] && [ "$(cat "$ST/members")" = rodbot ] && ok "pomarctl made at the first free gid (412), rodbot its only member" || no "group"
grep -q "^pin=$PIN" "$R" && grep -q "^sha256_pomar=" "$R" && grep -q "^cdhash_pomar-host=cd" "$R" && grep -q "^key_id=kid1" "$R" && grep -q "^check_ok=" "$R" && grep -q "^concurrency=7 clean twice" "$R" && ok "the record: pin, sha256, CDHash, key id, check_ok, concurrency" || { no "record"; cat "$R"; }
P="$SB/LaunchDaemons/org.zeroemployee.pomar.manager.plist"
plutil -lint "$P" >/dev/null && [ "$(plutil -extract UserName raw "$P")" = _pomar ] && grep -q -- "-sign-results" "$P" && grep -q "git@github-zeoconnect:rodriveracom/zeoconnect.git" "$P" && grep -q -- "-class-concurrency</string><string>7" "$P" && ok "plist: _pomar, -sign-results, both mirror URLs, concurrency 7" || no "plist"
for m in "the result verifies" "a hand-edited copy" "refuses a delete" "refuses eviction" "rodbot cannot read the signing key" "rodbot cannot reach the owner's socket" "no quarantine tag" "CDHash matches" "the helper and the VM service ran as" "is refused: (class-concurrency)" "concurrency 7 is clean twice"; do has "$m" || no "install output lacks: $m"; done
has "concurrency 7 is clean twice" && ok "install ran the readbacks and the measurement" || true
# 7. install again: straight to the readbacks
[ "$(run install)" = 0 ] && has "already installed" && ok "install again: already installed, readbacks pass" || no "install again"
# 8-14. check with one fault at a time
[ "$(STUB_GATE_FAIL=1 run check)" = 1 ] && has "the gate did not pass" && ok "a failing gate fails the check" || no "gate fail"
[ "$(STUB_RODBOT_READ=1 run check)" = 1 ] && has "rodbot can read the data root" && ok "rodbot reading the data root fails the check" || no "rodbot read"
[ "$(STUB_VERIFY_ALWAYS=1 run check)" = 1 ] && has "hand-edited result VERIFIED" && ok "an edited result that verifies fails the check" || no "edited verifies"
[ "$(STUB_CTL_WRITES=1 run check)" = 1 ] && has "evicted caches through the control socket" && has "deleted a record" && ok "control-socket writes fail the check" || no "ctl writes"
[ "$(STUB_QUARANTINE=1 run check)" = 1 ] && has "carries a quarantine tag" && ok "a quarantine tag fails the check" || no "quarantine"
[ "$(STUB_HELPER_USER=rodbot run check)" = 1 ] && has "ran as" && ok "a helper as rodbot fails the check" || no "helper user"
[ "$(STUB_KID=kid2 run check)" = 1 ] && has "the key changed" && ok "a changed key fails the check" || no "key changed"
cp "$SB/libexec/pomar/pomar" "$SB/pomar.bak"; echo "# changed" >> "$SB/libexec/pomar/pomar"
[ "$(run check)" = 1 ] && has "is not the recorded" && ok "a changed binary fails the check" || no "changed binary"
cp "$SB/pomar.bak" "$SB/libexec/pomar/pomar"
[ "$(STUB_DAEMON_USER=root run check)" = 1 ] && has "not alive as _pomar" && ok "a daemon not running as _pomar fails the check" || no "daemon user"
# 15. measure with an 8th start accepted
[ "$(STUB_EXTRA=1 run measure)" = 1 ] && has "was not refused" && ok "measure: an accepted 8th start fails" || no "measure extra"
[ "$(STUB_GATE_FAIL=1 run measure)" = 1 ] && has "was not clean twice" && ok "measure: failing gates are not clean" || no "measure gate fail"
# 16. reboot, then after-reboot
[ "$(run reboot)" = 0 ] && [ -f "$ST/rebooted" ] && grep -q "^reboot_requested=" "$R" && ok "reboot: authrestart called, request recorded" || no "reboot"
req=$(grep "^reboot_requested=" "$R" | cut -d= -f2)
[ "$(STUB_BOOT=$((req - 100)) run after-reboot)" = 1 ] && has "no reboot since the request" && ok "after-reboot before a reboot: refused" || no "after-reboot early"
[ "$(STUB_BOOT=$((req + 60)) run after-reboot)" = 0 ] && has "key is unchanged across the reboot" && has "the gate passed" && has "the result verifies" && has "run count: 1" && has "no base re-verify at the manager.s start" && has "SSH   rodbot: passwordauthentication no" && grep -q "^reboot_ok=" "$R" && ok "after-reboot: identity, daemon, key unchanged, an attempt, the SSH line" || { no "after-reboot"; tail -12 "$SB/out"; }
[ "$(STUB_BOOT=$((req + 60)) STUB_KID=kid9 run after-reboot)" = 1 ] && has "the key changed across the reboot" && ok "after-reboot: a changed key fails" || no "after-reboot key"
# 16b. after-reboot with a base-verified event after the boot (a build with #27)
mkdir -p "$SB/pomar/data/manager"; echo "{\"event\":\"base-verified\",\"time\":\"$(date -u -r $((req + 120)) +%Y-%m-%dT%H:%M:%S).5Z\",\"detail\":\"ci\"}" > "$SB/pomar/data/manager/events.jsonl"
[ "$(STUB_BOOT=$((req + 60)) run after-reboot)" = 0 ] && has "the base was re-verified at the manager.s start after the boot" && ok "after-reboot: a base-verified event after the boot is reported" || no "after-reboot base-verified"
rm -f "$SB/pomar/data/manager/events.jsonl"
# 16c. upgrade and rollback (v5)
NEWPIN=72f4b4fe4ea3a311ad6910bf97f0547e664bfe24
rm -f "$SB/pomar/data/manager/events.jsonl"
cp "$R" "$SB/rec.before"; oldsha=$(grep '^sha256_pomar=' "$R" | cut -d= -f2); oldhost=$(grep '^sha256_pomar-host=' "$R" | cut -d= -f2)
[ "$(STUB_LIVE=1 run upgrade)" = 1 ] && has "attempt(s) live" && grep -q "^pin=$PIN" "$R" && ! grep -q "^prev_pin=" "$R" && ok "upgrade with a live attempt: refused, nothing changed" || no "upgrade live"
[ "$(run rollback)" = 1 ] && has "nothing to roll back to" && ok "rollback before any upgrade: refused" || no "rollback early"
rc=$(run upgrade)
[ "$rc" = 0 ] && ok "upgrade: exit 0" || { no "upgrade (rc=$rc)"; grep -E "^FAIL" "$SB/out"; }
grep -q "^pin=$NEWPIN" "$R" && grep -q "^prev_pin=$PIN" "$R" && grep -q "^prev_sha256_pomar=$oldsha" "$R" && grep -q "^prev_cdhash_pomar-host=cd" "$R" && grep -q "^key_id=kid1" "$R" && ok "the record: the new pin, the old pin, hashes and CDHashes kept, the key id unchanged" || { no "upgrade record"; cat "$R"; }
[ "$(grep '^sha256_pomar=' "$R" | cut -d= -f2)" != "$oldsha" ] && [ "$(grep '^sha256_pomar-host=' "$R" | cut -d= -f2)" != "$oldhost" ] && [ "$(shasum -a 256 "$SB/libexec/pomar/pomar" | cut -d' ' -f1)" = "$(grep '^sha256_pomar=' "$R" | cut -d= -f2)" ] && grep -q "built at $NEWPIN" "$SB/libexec/pomar/pomar" && ok "the installed binaries are the new build, and the record's hashes are theirs" || no "new binaries"
A="$SB/archive/build-$PIN"
[ -f "$A/pomar" ] && [ -f "$A/pomar-host" ] && [ -f "$A/pomar-shim-linux-arm64" ] && [ -f "$A/plist" ] && [ "$(shasum -a 256 "$A/pomar" | cut -d' ' -f1)" = "$oldsha" ] && grep -q "^prev_archive=$A" "$R" && ok "the old build and its plist are archived, its hash the recorded one" || no "archive"
grep -q -- "-class-name</string><string>ci-zero-employee" "$P" && grep -q -- "-budget-vcpu</string><string>12" "$P" && grep -q -- "-budget-memory-gib</string><string>24" "$P" && grep -q -- "-class-time-limit</string><string>30m" "$P" && grep -q -- "-sign-results" "$P" && grep -q "git@github-zeoconnect" "$P" && ! grep -q -- "-class-concurrency</string><string>7" "$P" && ok "plist: the named class, the budget, the time limit, still signing, both mirrors" || no "upgrade plist"
for m in "the base was re-verified" "the result verifies" "the key is unchanged" "concurrency 3 is clean twice" "no attempt is live"; do has "$m" || no "upgrade output lacks: $m"; done
has "concurrency 3 is clean twice" && grep -q "^concurrency=3 clean twice" "$R" && ok "upgrade ran the readbacks and re-measured at 3" || no "upgrade measure"
[ "$(run check)" = 0 ] && ok "check passes after the upgrade" || no "check after upgrade"
[ "$(run upgrade)" = 1 ] && has "upgrade expects the installed build" && ok "upgrade twice: refused" || no "upgrade twice"
[ "$(run rollback)" = 0 ] && grep -q "^pin=$PIN" "$R" && grep -q "^sha256_pomar=$oldsha" "$R" && [ "$(shasum -a 256 "$SB/libexec/pomar/pomar" | cut -d' ' -f1)" = "$oldsha" ] && grep -q -- "-class-concurrency</string><string>7" "$P" && ! grep -q -- "-budget-vcpu" "$P" && grep -q "^rolled_back=" "$R" && has "the key is unchanged" && has "the result verifies" && ok "rollback: the old pin, binaries, hashes and plist back, key kept, readbacks pass" || { no "rollback"; tail -8 "$SB/out"; }
[ "$(run check)" = 0 ] && ok "check passes after the rollback" || no "check after rollback"
# the archive tampered with: rollback refuses before stopping anything
[ "$(run upgrade)" = 0 ] || no "second upgrade"
echo "# changed" >> "$A/pomar"
[ "$(run rollback)" = 1 ] && has "does not match the recorded earlier build" && grep -q "^pin=$NEWPIN" "$R" && ok "a changed archive: rollback refused, the new build left running" || no "rollback tampered"
# a manager without the base re-verify: the upgrade fails and says so
cp "$SB/rec.before" "$R"; cp -p "$A/plist" "$P"; for b in pomar pomar-host pomar-shim-linux-arm64; do cp "$A/$b" "$SB/libexec/pomar/$b"; done
sed -i '' '$d' "$A/pomar"; cp "$A/pomar" "$SB/libexec/pomar/pomar"
rm -rf "$A"; rm -f "$SB/pomar/data/manager/events.jsonl"
[ "$(STUB_NO_BV=1 run upgrade)" = 1 ] && has "no base-verified event since" && ok "no base re-verify after the upgrade: it fails" || { no "upgrade no bv"; tail -5 "$SB/out"; }
[ "$(run rollback)" = 0 ] && grep -q "^pin=$PIN" "$R" && ok "rollback after a failed upgrade" || no "rollback after failed"
rm -f "$SB/pomar/data/manager/events.jsonl"
# 16d. v6 (ruling of 15:54Z §2): the daemon already down, timed-out, states not named
if [ -n "${SKIP_TIMEOUT:-}" ]; then echo "SKIP  the timed-out gate (SKIP_TIMEOUT)"; else t0=$SECONDS; [ "$(STUB_GATE_TIMEOUT=1 run check)" = 1 ] && has "the gate did not pass: timed-out" && [ $((SECONDS - t0)) -lt 60 ] && ok "a timed-out gate fails the check at once, by its name" || { no "timed-out gate ($((SECONDS - t0)) s)"; }; fi
[ "$(STUB_LIVE=1 STUB_LIVE_STATE=queued run upgrade)" = 1 ] && has "attempt(s) live" && grep -q "^pin=$PIN" "$R" && ok "upgrade with an attempt in a state not yet named: counted live, refused" || no "upgrade unknown state"
[ "$(STUB_LIVE=1 STUB_LIVE_STATE=timed-out run upgrade)" = 1 ] && no "a timed-out attempt was counted live" || true
has "no attempt is live" && ok "a timed-out attempt is terminal, not live" || no "timed-out not terminal"
[ "$(run rollback)" = 0 ] || no "rollback after the timed-out upgrade"
# the new build refused at bootstrap: the daemon is down and not loaded; rollback restores it
[ "$(STUB_NEW_REFUSE=1 run upgrade)" = 1 ] && has "the new build did not start" && [ ! -f "$ST/loaded" ] && grep -q "^pin=$NEWPIN" "$R" && ok "the new build refused by launchd: the upgrade stops, the daemon down, rollback named" || { no "new refuse"; tail -5 "$SB/out"; }
[ "$(run check)" = 1 ] && ok "check fails while the daemon is down" || no "check while down"
[ "$(run rollback)" = 0 ] && has "already stopped" && grep -q "^pin=$PIN" "$R" && [ "$(shasum -a 256 "$SB/libexec/pomar/pomar" | cut -d' ' -f1)" = "$oldsha" ] && has "the key is unchanged" && has "the result verifies" && ok "rollback with the daemon not loaded: the old build back, readbacks pass" || { no "rollback down"; grep -E "^FAIL" "$SB/out"; }
[ "$(run check)" = 0 ] && ok "check passes after that rollback" || no "check after rollback down"
# the new build loads but its manager never opens the socket: loaded, no process
[ "$(STUB_NEW_CRASH=1 run upgrade)" = 1 ] && has "no control socket" && [ -f "$ST/loaded" ] && ok "the new manager never starts: the upgrade stops, launchd still has the job" || { no "new crash"; tail -5 "$SB/out"; }
[ "$(run rollback)" = 0 ] && has "daemon stopped" && grep -q "^pin=$PIN" "$R" && has "the result verifies" && ok "rollback with the job loaded but not running: the old build back, readbacks pass" || { no "rollback crash"; grep -E "^FAIL" "$SB/out"; }
# 16e. v7 (ruling of 17:21Z §2): each fix, each failing against v6
running() { [ -f "$ST/pid" ] && kill -0 "$(cat "$ST/pid")" 2>/dev/null; }
# 1. an identity mismatch (a CDHash) stops the upgrade before anything is built or changed
cp "$R" "$SB/rec.v7"; sed -i '' 's/^cdhash_pomar=.*/cdhash_pomar=cd00000000/' "$R"
[ "$(run upgrade)" = 1 ] && has "nothing was built or changed" && grep -q "^pin=$PIN" "$R" && running && [ "$(shasum -a 256 "$SB/libexec/pomar/pomar" | cut -d' ' -f1)" = "$oldsha" ] && ! has "clean checkout at" && ok "a CDHash mismatch: the upgrade stops at step 0, nothing built, the daemon untouched" || { no "identity mismatch"; grep -E "^FAIL" "$SB/out" | head -3; }
cp "$SB/rec.v7" "$R"
# 2. a start during the build: refused just before the daemon stops
[ "$(STUB_LIVE_DURING_BUILD=1 run upgrade)" = 1 ] && has "just before the daemon stops" && grep -q "^pin=$PIN" "$R" && running && [ "$(shasum -a 256 "$SB/libexec/pomar/pomar" | cut -d' ' -f1)" = "$oldsha" ] && ok "a start during the build: refused before the daemon stops, the old build still running" || { no "start during build"; grep -E "^FAIL" "$SB/out" | head -3; }
rm -f "$ST/live-now"
# 3. a record write that fails: the upgrade stops with the daemon still running and the old build installed
chmod 555 "$SB/pomar"
[ "$(run upgrade)" = 1 ] && has "the install record did not take" && running && [ "$(shasum -a 256 "$SB/libexec/pomar/pomar" | cut -d' ' -f1)" = "$oldsha" ] && ok "a record write that fails: stopped, the daemon running, the old build in place" || { no "record write fails"; grep -E "^FAIL" "$SB/out" | head -3; }
chmod 755 "$SB/pomar"
# 4. a failed upgrade, then a reboot request: refused, since no readback speaks for what is installed
[ "$(STUB_NEW_REFUSE=1 run upgrade)" = 1 ] && ! grep -q "^check_ok=" "$R" && ! grep -q "^concurrency=" "$R" && ok "a failed upgrade clears check_ok, reboot_ok and concurrency" || no "validation cleared"
rm -f "$ST/rebooted"
[ "$(run reboot)" = 1 ] && has "have not passed on the installed build" && [ ! -f "$ST/rebooted" ] && ok "reboot after a failed upgrade: refused, no restart" || no "reboot after failed upgrade"
[ "$(run rollback)" = 0 ] && grep -q "^check_ok=.* $PIN\$" "$R" && ok "rollback: check_ok set again, for $PIN" || no "rollback after refuse"
# 5. a wrong class in capacity fails the upgrade and skips the measurement
[ "$(STUB_CAP_WRONG=1 run upgrade)" = 1 ] && has "the class or budget is not as installed" && ! has "concurrency 3 is clean twice" && ok "a wrong class in capacity: FAIL, and no measurement" || { no "wrong class"; grep -E "^FAIL" "$SB/out" | head -3; }
[ "$(run rollback)" = 0 ] || no "rollback after wrong class"
# 6. /private/var/pomar goes to 0711 with the upgrade
[ "$(run upgrade)" = 0 ] && [ "$(stat -f %Lp "$SB/pomar")" = 711 ] && has "the class and budget are as installed" && grep -q "^check_ok=.* $NEWPIN\$" "$R" && ok "upgrade: the data root's parent 0711, the class asserted, check_ok for $NEWPIN" || { no "upgrade v7"; grep -E "^FAIL" "$SB/out" | head -3; }
[ "$(run reboot)" = 0 ] && ok "reboot after a passed upgrade: allowed" || no "reboot after upgrade"
[ "$(run rollback)" = 0 ] || no "final rollback"
chmod 755 "$SB/pomar"
# 16f. v8 (external adviser's note of 18:19Z §1): each fix, each failing against v7
ctlmode() { /usr/bin/stat -f %Lp "$CTLP" 2>/dev/null; }
nrec() { wc -l < "$R" | tr -d ' '; }
# §1.1 a read error while setrec copies the record: the record survives whole, and the upgrade stops with the daemon running
cp "$R" "$SB/rec.v8"; n0=$(nrec)
[ "$(STUB_GREP_FAIL_KEY=prev_pin run upgrade)" = 1 ] && has "did not take prev_pin" && [ "$(nrec)" = "$n0" ] && grep -q "^pin=$PIN\$" "$R" && [ "$(grep "^prev_" "$R")" = "$(grep "^prev_" "$SB/rec.v8")" ] && grep -q "^key_id=" "$R" && running && [ "$(ctlmode)" = 660 ] && ok "setrec with a read error: the record left whole ($n0 lines), the daemon running" || { no "setrec read error"; echo "        record now $(nrec) lines"; grep -E "^FAIL" "$SB/out" | head -3; }
cp "$SB/rec.v8" "$R"
# §1.1 the same for clrrec (reboot_ok is only ever cleared in an upgrade)
[ "$(STUB_GREP_FAIL_KEY=reboot_ok run upgrade)" = 1 ] && has "did not drop reboot_ok" && grep -q "^pin=$PIN\$" "$R" && grep -q "^prev_pin=$PIN\$" "$R" && [ "$(nrec)" -ge $((n0 - 1)) ] && running && [ "$(ctlmode)" = 660 ] && ok "clrrec with a read error: the record left whole, the daemon running, the socket 0660 again" || { no "clrrec read error"; echo "        record now $(nrec) lines"; grep -E "^FAIL" "$SB/out" | head -3; }
cp "$SB/rec.v8" "$R"
# §1.2 an install that fails halfway, then reboot: refused, since validation was cleared before the swap
rm -f "$ST/rebooted"
[ "$(STUB_INSTALL_FAIL_NEW=1 run upgrade)" = 1 ] && ! grep -q "^check_ok=" "$R" && [ "$(run reboot)" = 1 ] && [ ! -f "$ST/rebooted" ] && ok "an install that fails halfway: check_ok already cleared, reboot refused" || no "install halfway then reboot"
[ "$(run rollback)" = 0 ] && grep -q "^check_ok=.* $PIN\$" "$R" && ok "rollback after the half install: the old build back, checked" || no "rollback after half install"
# §1.3 a dead socket in upgrade is a FAIL, before the daemon stops
[ "$(STUB_LIST_DEAD_AFTER_BUILD=1 run upgrade)" = 1 ] && has "does not answer: the upgrade stops before the daemon does" && grep -q "^pin=$PIN\$" "$R" && running && [ "$(ctlmode)" = 660 ] && ok "a dead socket in upgrade: FAIL, the daemon still running, the socket 0660 again" || { no "dead socket upgrade"; grep -E "^FAIL" "$SB/out" | head -3; }
rm -f "$ST/list-dead"; cp "$SB/rec.v8" "$R"
# §1.4 a submitter is blocked during the window: the socket is 0600 and rodbot cannot connect
[ "$(STUB_LIVE_DURING_BUILD=1 run upgrade)" = 1 ] && has "the control socket is 0600: pomarctl cannot open new connections" && has "the control socket is 0660 again" && [ "$(ctlmode)" = 660 ] && ok "the window: 0600 before the last idle check, 0660 again when the step stops" || { no "socket window"; grep -E "^FAIL" "$SB/out" | head -3; }
rm -f "$ST/live-now"; cp "$SB/rec.v8" "$R"
# §1.5 a class mismatch, then check: check fails and issues no check_ok
[ "$(STUB_CAP_WRONG=1 run upgrade)" = 1 ] && [ "$(STUB_CAP_WRONG=1 run check)" = 1 ] && has "not as installed" && ! grep -q "^check_ok=" "$R" && ok "a class mismatch, then check: check fails, no check_ok for $NEWPIN" || no "class then check"
# §1.3 a dead socket in rollback: it goes ahead and records rolled_back_blind
touch "$ST/list-dead"
[ "$(run rollback)" = 0 ] && has "adopted blind rollback goes ahead only after its record is durable" && grep -q "^rolled_back_blind=" "$R" && grep -q "^pin=$PIN\$" "$R" && has "the result verifies" && ok "a dead socket in rollback: it goes ahead, recorded as rolled_back_blind, and its readbacks pass" || { no "dead socket rollback"; grep -E "^FAIL" "$SB/out" | head -3; }
rm -f "$ST/list-dead"
# a whole upgrade still passes, with the window shown
[ "$(run upgrade)" = 0 ] && has "the control socket is 0600: pomarctl cannot open new connections" && [ "$(ctlmode)" = 660 ] && grep -q "^check_ok=.* $NEWPIN\$" "$R" && ok "a whole upgrade under v8: the window, the class, check_ok for $NEWPIN" || { no "v8 upgrade"; grep -E "^FAIL" "$SB/out" | head -3; }
[ "$(run rollback)" = 0 ] || no "v8 final rollback"
chmod 755 "$SB/pomar"
# 16g. v10 (adviser, 2026-09-30 21:10Z §1): settle between the socket closing and the last idle check
[ "$(STUB_GAP_START=1 run upgrade)" = 1 ] && has "no start is mid-admission" && has "live (just before the daemon stops)" && has "0660 again" && running && grep -q "^pin=$PIN\$" "$R" && [ "$(ctlmode)" = 660 ] && ok "a start that reached the gap: seen by the last idle check, the upgrade stops, the socket 0660 again, the old build running" || { no "gap start"; grep -E "^FAIL" "$SB/out" | head -3; }
cp "$SB/rec.v8" "$R"
[ "$(STUB_SYNC_RUNNING=1 run upgrade)" = 1 ] && has "still syncing a mirror" && has "0660 again" && running && grep -q "^pin=$PIN\$" "$R" && ok "a mirror sync that never ends: the upgrade stops before the daemon does, the socket 0660 again" || { no "sync running"; grep -E "^FAIL" "$SB/out" | head -3; }
cp "$SB/rec.v8" "$R"
[ "$(run upgrade)" = 0 ] && has "no start is mid-admission" && ok "a whole upgrade settles before the last idle check" || { no "settle in upgrade"; grep -E "^FAIL" "$SB/out" | head -3; }
[ "$(run rollback)" = 0 ] && has "no start is mid-admission" && ok "rollback settles too, while a manager runs" || { no "settle in rollback"; grep -E "^FAIL" "$SB/out" | head -3; }
chmod 755 "$SB/pomar"
# 16h. v11 (council, 2026-10-01 23:11Z §1): no connection may stay open on the control socket
[ "$(STUB_HELD_CONN=1 run upgrade)" = 1 ] && has "still has 1 open connection" && has "0660 again" && running && grep -q "^pin=$PIN\$" "$R" && [ "$(ctlmode)" = 660 ] && ok "a connection held open across the window: the upgrade stops before the daemon does, the socket 0660 again" || { no "held connection"; grep -E "^FAIL" "$SB/out" | head -3; }
cp "$SB/rec.v8" "$R"
[ "$(run upgrade)" = 0 ] && has "no connection is open on the control socket" && ok "a whole upgrade checks that no connection is open" || { no "conn check in upgrade"; grep -E "^FAIL" "$SB/out" | head -3; }
[ "$(run rollback)" = 0 ] && has "no connection is open on the control socket" && ok "rollback checks it too" || { no "conn check in rollback"; grep -E "^FAIL" "$SB/out" | head -3; }
chmod 755 "$SB/pomar"
# 17. undo: archived, data kept
[ "$(run undo)" = 0 ] && [ ! -e "$SB/libexec/pomar" ] && [ ! -e "$P" ] && [ ! -f "$R" ] && [ -d "$SB/pomar/data" ] && ls "$SB"/archive/undo-*/bin/pomar >/dev/null 2>&1 && ok "undo: daemon stopped, plist, binaries and record archived; data kept" || no "undo"
# 18. keys mode still reaches the keys section (not the v3 guards)
[ "$(STUB_UID=501 run keys)" = 1 ] && has "run it with sudo" && ok "keys mode is untouched by v3's guards" || no "keys mode"
[ "$(run bogus)" = 2 ] && ok "a bad mode exits 2" || no "bad mode"
ls "$SB/vtmp"/pomar-p-* >/dev/null 2>&1 && no "a scratch dir was left behind" || ok "every run removed its scratch dir"

echo "TOTAL pass=$PASS fail=$FAILS"
launchctl bootout x >/dev/null 2>&1
[ $FAILS = 0 ]

````

### File: upgrade-integration-tests-v2.out (5103 bytes; SHA-256 1acd782f0ef7f51dc52b1867412140fe9fbe50fcbad00e7115839937f4d9337e)

````text
PASS  install without keys: refused, nothing made
PASS  check before install: refused
PASS  a foreign install in the way: refused, untouched
PASS  pomarctl with another member: refused
PASS  a wrong kernel stops before the daemon
PASS  undo after a failed install: binaries and record archived
PASS  install: exit 0
PASS  pomarctl made at the first free gid (412), rodbot its only member
PASS  the record: pin, sha256, CDHash, key id, check_ok, concurrency
PASS  plist: _pomar, -sign-results, both mirror URLs, concurrency 7
PASS  install ran the readbacks and the measurement
PASS  install again: already installed, readbacks pass
PASS  a failing gate fails the check
PASS  rodbot reading the data root fails the check
PASS  an edited result that verifies fails the check
PASS  control-socket writes fail the check
PASS  a quarantine tag fails the check
PASS  a helper as rodbot fails the check
PASS  a changed key fails the check
PASS  a changed binary fails the check
PASS  a daemon not running as _pomar fails the check
PASS  measure: an accepted 8th start fails
PASS  measure: failing gates are not clean
PASS  reboot: authrestart called, request recorded
PASS  after-reboot before a reboot: refused
PASS  after-reboot: identity, daemon, key unchanged, an attempt, the SSH line
PASS  after-reboot: a changed key fails
PASS  after-reboot: a base-verified event after the boot is reported
PASS  upgrade with a live attempt: refused, nothing changed
PASS  rollback before any upgrade: refused
PASS  upgrade: exit 0
PASS  the record: the new pin, the old pin, hashes and CDHashes kept, the key id unchanged
PASS  the installed binaries are the new build, and the record's hashes are theirs
PASS  the old build and its plist are archived, its hash the recorded one
PASS  plist: the named class, the budget, the time limit, still signing, both mirrors
PASS  upgrade ran the readbacks and re-measured at 3
PASS  check passes after the upgrade
PASS  upgrade twice: refused
PASS  rollback: the old pin, binaries, hashes and plist back, key kept, readbacks pass
PASS  check passes after the rollback
PASS  a changed archive: rollback refused, the new build left running
PASS  no base re-verify after the upgrade: it fails
PASS  rollback after a failed upgrade
PASS  a timed-out gate fails the check at once, by its name
PASS  upgrade with an attempt in a state not yet named: counted live, refused
PASS  a timed-out attempt is terminal, not live
PASS  the new build refused by launchd: the upgrade stops, the daemon down, rollback named
PASS  check fails while the daemon is down
PASS  rollback with the daemon not loaded: the old build back, readbacks pass
PASS  check passes after that rollback
PASS  the new manager never starts: the upgrade stops, launchd still has the job
PASS  rollback with the job loaded but not running: the old build back, readbacks pass
PASS  a CDHash mismatch: the upgrade stops at step 0, nothing built, the daemon untouched
PASS  a start during the build: refused before the daemon stops, the old build still running
PASS  a record write that fails: stopped, the daemon running, the old build in place
PASS  a failed upgrade clears check_ok, reboot_ok and concurrency
PASS  reboot after a failed upgrade: refused, no restart
PASS  rollback: check_ok set again, for 968e38314590ab6aeba08c640eeb1a45853071ae
PASS  a wrong class in capacity: FAIL, and no measurement
PASS  upgrade: the data root's parent 0711, the class asserted, check_ok for 72f4b4fe4ea3a311ad6910bf97f0547e664bfe24
PASS  reboot after a passed upgrade: allowed
PASS  setrec with a read error: the record left whole (21 lines), the daemon running
PASS  clrrec with a read error: the record left whole, the daemon running, the socket 0660 again
PASS  an install that fails halfway: check_ok already cleared, reboot refused
PASS  rollback after the half install: the old build back, checked
PASS  a dead socket in upgrade: FAIL, the daemon still running, the socket 0660 again
PASS  the window: 0600 before the last idle check, 0660 again when the step stops
PASS  a class mismatch, then check: check fails, no check_ok for 72f4b4fe4ea3a311ad6910bf97f0547e664bfe24
PASS  a dead socket in rollback: it goes ahead, recorded as rolled_back_blind, and its readbacks pass
PASS  a whole upgrade under v8: the window, the class, check_ok for 72f4b4fe4ea3a311ad6910bf97f0547e664bfe24
PASS  a start that reached the gap: seen by the last idle check, the upgrade stops, the socket 0660 again, the old build running
PASS  a mirror sync that never ends: the upgrade stops before the daemon does, the socket 0660 again
PASS  a whole upgrade settles before the last idle check
PASS  rollback settles too, while a manager runs
PASS  a connection held open across the window: the upgrade stops before the daemon does, the socket 0660 again
PASS  a whole upgrade checks that no connection is open
PASS  rollback checks it too
PASS  undo: daemon stopped, plist, binaries and record archived; data kept
PASS  keys mode is untouched by v3's guards
PASS  a bad mode exits 2
PASS  every run removed its scratch dir
TOTAL pass=81 fail=0

````
