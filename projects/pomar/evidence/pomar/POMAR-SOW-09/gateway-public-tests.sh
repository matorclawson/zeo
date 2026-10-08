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
