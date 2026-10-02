#!/bin/bash
# Sandbox test of opP.sh (keys, keys-check, keys-undo), run as rodbot with no sudo.
# Paths are rewritten into a scratch directory; id, scutil, dscl, stat's owner
# names, sudo, ssh-keyscan and git are stubbed. ssh-keygen is real (test keys in
# the sandbox only, removed at the end). Prints one line per scenario and a total.
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
SB=$(mktemp -d "${TMPDIR:-/tmp}/psandbox.XXXXXX")
PASS=0; FAILS=0
ok() { echo "PASS  $1"; PASS=$((PASS+1)); }
no() { echo "FAIL  $1"; FAILS=$((FAILS+1)); }

mkdir -p "$SB/home" "$SB/shared" "$SB/stubs"
chmod 700 "$SB/home"
sed -e "s|/private/var/pomar/home|$SB/home|g" -e "s|/private/var/pomar-p-archive|$SB/archive|g" \
    -e "s|/Users/Shared/zeo-prep|$SB/shared|g" -e "s|chown root:wheel|true|g" "$HERE/${OPP:-opP-v2.sh}" > "$SB/opP.sh"

# Stubs. STUB_* variables steer them per scenario.
cat > "$SB/stubs/id" <<'EOF'
#!/bin/bash
case "$*" in
  "-u") echo "${STUB_UID:-0}" ;;
  "-u _pomar") echo 410 ;;
  "_pomar") echo "uid=410(_pomar) gid=410(_pomar) groups=410(_pomar)" ;;
  *) /usr/bin/id "$@" ;;
esac
EOF
cat > "$SB/stubs/scutil" <<'EOF'
#!/bin/bash
echo "${STUB_HOST:-ENG-UK-0006}"
EOF
cat > "$SB/stubs/dscl" <<EOF
#!/bin/bash
echo "NFSHomeDirectory: \${STUB_HOME:-$SB/home}"
EOF
cat > "$SB/stubs/stat" <<'EOF'
#!/bin/bash
/usr/bin/stat "$@" | sed -e "s/^$(/usr/bin/id -un)/_pomar/" -e "s/:staff /:_pomar /"
EOF
cat > "$SB/stubs/sudo" <<'EOF'
#!/bin/bash
# sudo -u USER [-H] CMD...: rodbot's read test fails (it cannot read _pomar's keys); the rest run as is.
[ "$1" = -u ] || exit 90
u=$2; shift 2; [ "${1:-}" = -H ] && shift
[ "$u" = rodbot ] && [ "$1" = test ] && exit 1
exec "$@"
EOF
cat > "$SB/stubs/ssh-keyscan" <<'EOF'
#!/bin/bash
echo "# github.com:22 SSH-2.0-stub"
echo "${STUB_SCAN:-github.com ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMqqnkVzrm0SdG6UOoqKLsabgH5C9okWi0dh2l9GKJl}"
EOF
cat > "$SB/stubs/git" <<'EOF'
#!/bin/bash
for a in "$@"; do
  case "$a" in
    ls-remote) case " $* " in *" -C "*) ;; *) echo "fatal: Unable to read current working directory: Permission denied" >&2; exit 128 ;; esac; [ "${STUB_READ:-ok}" = ok ] && { printf '0123456789abcdef0123456789abcdef01234567\tHEAD\n'; exit 0; } || { echo "ERROR: Repository not found." >&2; exit 128; } ;;
    push) case "${STUB_PUSH:-ro}" in
            ro) echo "ERROR: The key you are authenticating with has been marked as read only." >&2; exit 128 ;;
            rw) echo "To github-x:y.git" ; echo " * [new branch] HEAD -> pomar-readonly-probe"; exit 0 ;;
            unknown) echo "git@github.com: Permission denied (publickey)." >&2; exit 128 ;;
            *) echo "ssh: connect to host github.com port 22: Operation timed out" >&2; exit 128 ;;
          esac ;;
  esac
done
exec /usr/bin/git "$@"
EOF
chmod +x "$SB/stubs/"*
export PATH="$SB/stubs:$PATH"

run() { bash "$SB/opP.sh" "$@" > "$SB/out" 2>&1; echo $?; }
has() { grep -q -- "$1" "$SB/out"; }

# 1. bad mode
[ "$(run nonsense)" = 2 ] && ok "a bad mode exits 2" || no "a bad mode"
# 2. not root
[ "$(STUB_UID=501 run keys)" = 1 ] && has "run it with sudo" && [ ! -e "$SB/home/.ssh" ] && ok "not root: refused, nothing made" || no "not root"
# 3. wrong host
[ "$(STUB_HOST=OTHER run keys)" = 1 ] && [ ! -e "$SB/home/.ssh" ] && ok "wrong host: refused" || no "wrong host"
# 4. _pomar's home not set by B2
[ "$(STUB_HOME=/var/empty run keys)" = 1 ] && has "run B2 first" && [ ! -e "$SB/home/.ssh" ] && ok "home not B2's: refused, nothing made" || no "home not B2's"
# 5. the live scan disagrees with the pin
[ "$(STUB_SCAN='github.com ssh-ed25519 AAAAWRONG' run keys)" = 1 ] && has "does not show the pinned key" && [ ! -e "$SB/home/.ssh" ] && ok "a host key mismatch stops it before anything is made" || no "host key mismatch"
# 6. keys, fresh
rc=$(run keys)
if [ "$rc" = 0 ] && [ -f "$SB/home/.ssh/pomar_zero-employee" ] && [ -f "$SB/home/.ssh/pomar_zeoconnect.pub" ] && has "settings/keys/new" && ! grep -q "PRIVATE KEY" "$SB/out" && [ "$(/usr/bin/stat -f %Lp "$SB/home/.ssh/pomar_zeoconnect")" = 600 ] && [ "$(/usr/bin/stat -f %Lp "$SB/home/.ssh")" = 700 ]; then
  ok "keys: two keys made (0600 in 0700), both .pub printed, no private key in the output"
else no "keys fresh (rc=$rc)"; fi
grep -q "IdentitiesOnly yes" "$SB/home/.ssh/config" && grep -q "Host github-zeoconnect" "$SB/home/.ssh/config" && grep -qx "github.com ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMqqnkVzrm0SdG6UOoqKLsabgH5C9okWi0dh2l9GKJl" "$SB/home/.ssh/known_hosts" && ok "config has a Host alias per repository; known_hosts holds the pinned key" || no "config or known_hosts"
pub1=$(cat "$SB/home/.ssh/pomar_zero-employee.pub")
# 7. keys again: kept, not replaced
[ "$(run keys)" = 0 ] && [ "$(cat "$SB/home/.ssh/pomar_zero-employee.pub")" = "$pub1" ] && has "kept the key made by an earlier run" && ok "run again: keys kept and reprinted, not replaced" || no "keys again"
# 8. a foreign file in .ssh
touch "$SB/home/.ssh/id_rsa"
[ "$(run keys)" = 1 ] && has "not one of this script's files" && [ "$(cat "$SB/home/.ssh/pomar_zero-employee.pub")" = "$pub1" ] && ok "a foreign file in .ssh stops it; nothing changed" || no "foreign file"
rm -f "$SB/home/.ssh/id_rsa"
# 9. an edited config
cp "$SB/home/.ssh/config" "$SB/config.bak"; echo "Host evil" >> "$SB/home/.ssh/config"
[ "$(run keys)" = 1 ] && has "config differs" && ok "an edited config stops it" || no "edited config"
cp "$SB/config.bak" "$SB/home/.ssh/config"
# 10. a .pub that does not match its key
cp "$SB/home/.ssh/pomar_zeoconnect.pub" "$SB/pub.bak"; cp "$SB/home/.ssh/pomar_zero-employee.pub" "$SB/home/.ssh/pomar_zeoconnect.pub"
[ "$(run keys)" = 1 ] && has "does not match" && ok "a mismatched .pub is a failure" || no "mismatched pub"
cp "$SB/pub.bak" "$SB/home/.ssh/pomar_zeoconnect.pub"
# 11. keys-check: read-only keys
[ "$(run keys-check)" = 0 ] && has "a push is refused: the key is read-only" && has "_pomar's key reads" && ok "keys-check: reads, and pushes are refused" || no "keys-check read-only"
# 12. keys-check: a key that may write
[ "$(STUB_PUSH=rw run keys-check)" = 1 ] && has "may WRITE" && ok "keys-check: a writable key is a failure" || no "keys-check writable"
# 13. keys-check: a key not yet added
[ "$(STUB_READ=no run keys-check)" = 1 ] && has "cannot read" && ok "keys-check: a key that cannot read is a failure" || no "keys-check unreadable"
# 14. keys-check: a network failure is not taken for read-only
[ "$(STUB_PUSH=net run keys-check)" = 1 ] && has "another reason" && ok "keys-check: a network error is not read as read-only" || no "keys-check network"
# 14b. keys-check: a key GitHub does not know is not taken for read-only
[ "$(STUB_PUSH=unknown run keys-check)" = 1 ] && has "another reason" && ! has "a push is refused" && ok "keys-check: publickey denied is not read as read-only" || no "keys-check unknown key"
# 15. keys-undo: moved aside, nothing deleted
[ "$(run keys-undo)" = 0 ] && [ ! -e "$SB/home/.ssh" ] && [ -f "$SB"/archive/keys-undo-*/ssh/pomar_zero-employee ] && ok "keys-undo: .ssh moved to the archive, nothing deleted" || no "keys-undo"
# 16. keys-undo again: nothing to undo
[ "$(run keys-undo)" = 0 ] && has "nothing to undo" && ok "keys-undo again: nothing to undo" || no "keys-undo again"
# 17. every log went to the log directory
ls "$SB/shared"/pomar-opP-*.log >/dev/null 2>&1 && ok "each run logged to the log directory" || no "logs"

echo "TOTAL pass=$PASS fail=$FAILS"
rm -rf "$SB"
[ $FAILS = 0 ]
