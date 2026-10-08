#!/bin/bash
# Sandbox for opGK v1: a copy with the root, host and sudo checks and every
# path pointed into the sandbox, and stub ssh-keygen and ssh-keyscan. The
# stub's "private key" is a canary string: no key is ever made.
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
GK=${GK:-$HERE/opGK.sh}
SB=$(mktemp -d "$HERE/gsb.XXXXXX")
PASS=0 FAIL=0
ok() { if eval "$2"; then echo "PASS  $1"; PASS=$((PASS + 1)); else echo "FAIL  $1"; FAIL=$((FAIL + 1)); fi; }
FPKEY=SHA256:keykeykeykeykeykeykeykeykeykeykeykeykeykey1
FPA=SHA256:AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
FPB=SHA256:BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB
export SB FPKEY FPA FPB
mkdir -p "$SB/bin" "$SB/home" "$SB/prep" "$SB/tmp"

sed -e 's|^\[ "\$(id -u)" = 0 \].*|: root check off in the sandbox|' \
    -e 's|^\[ "\$(scutil --get LocalHostName)" = ENG-UK-0006 \].*|: host check off in the sandbox|' \
    -e "s|^U=rodbot|U=$(id -un)|" \
    -e "s|^H=/Users/rodbot|H=$SB/home|" \
    -e "s|/Users/Shared/zeo-prep|$SB/prep|g" \
    -e "s|/private/tmp/opGK|$SB/tmp/opGK|" \
    -e 's|sudo -u "\$U" /bin/sh|/bin/sh|' \
    -e 's|/usr/bin/ssh-keygen|ssh-keygen|' \
    "$GK" >"$SB/opGK.sh"
for want in 'root check off' 'host check off' "H=$SB/home" "$SB/prep" "$SB/tmp/opGK" "exec \"\$@\"' sh" ' ssh-keygen -q'; do
    grep -qF -- "$want" "$SB/opGK.sh" || { echo "FAIL  the sandbox copy lacks: $want"; exit 1; }
done
grep -q 'sudo -u' "$SB/opGK.sh" && { echo "FAIL  the sandbox copy still calls sudo"; exit 1; }

cat >"$SB/bin/ssh-keygen" <<'EOF'
#!/bin/bash
f=; gen=0; list=0
while [ $# -gt 0 ]; do case "$1" in -f) f=$2; shift ;; -t) gen=1; shift ;; -l) list=1 ;; esac; shift; done
if [ $gen = 1 ]; then
    [ -e "$f" ] && exit 1
    echo "-----BEGIN SANDBOX PRIVATE-CANARY-9f1e NOT A KEY-----" >"$f"
    echo "ssh-ed25519 AAAAsandboxpub pomar-gateway" >"$f.pub"
    exit 0
fi
if [ $list = 1 ]; then
    grep -q sandboxpub "$f" && { echo "256 $FPKEY pomar-gateway (ED25519)"; exit 0; }
    grep -q hostA "$f" && { echo "256 $FPA gw.example (ED25519)"; exit 0; }
    grep -q hostB "$f" && { echo "256 $FPB gw.example (ED25519)"; exit 0; }
    exit 1
fi
exit 2
EOF
cat >"$SB/bin/ssh-keyscan" <<'EOF'
#!/bin/bash
case "$(cat "$SB/scan")" in
    one) echo "# gw.example:22 SSH-2.0-OpenSSH"; echo "gw.example ssh-ed25519 AAAAhostA" ;;
    two) echo "gw.example ssh-ed25519 AAAAhostA"; echo "gw.example ssh-ed25519 AAAAhostB" ;;
    *)   ;;
esac
EOF
chmod +x "$SB/bin/"*
export PATH=$SB/bin:$PATH
K=$SB/home/.ssh/pomar-gateway_ed25519
KH=$SB/home/.ssh/pomar-gateway_known_hosts
gk() { bash "$SB/opGK.sh" "$@" >"$SB/out" 2>&1; }
mode() { stat -f '%Lp' "$1"; }

gk; ok "no mode: exit 2" '[ $? = 2 ]'
gk make extra; ok "make with an argument: exit 2" '[ $? = 2 ]'
gk pin gw.example; ok "pin without a fingerprint: exit 2" '[ $? = 2 ]'

gk make; rc=$?
ok "make: exit 0, ~/.ssh made 0700, the private half 0600 (umask 077 from its first byte)" '[ $rc = 0 ] && [ "$(mode "$SB/home/.ssh")" = 700 ] && [ "$(mode "$K")" = 600 ]'
ok "make: prints the public half and its fingerprint" 'grep -q "public half: ssh-ed25519 AAAAsandboxpub" "$SB/out" && grep -qF "key fingerprint: $FPKEY" "$SB/out"'
ok "make: the private half is never printed" '! grep -q PRIVATE-CANARY "$SB/out"'
SUM=$(cksum <"$K")
gk make; rc=$?
ok "make again: refused, the key unchanged" '[ $rc = 1 ] && grep -q "nothing replaced" "$SB/out" && [ "$(cksum <"$K")" = "$SUM" ]'

gk show; rc=$?
ok "show: exit 0, no host yet, the private half not printed" '[ $rc = 0 ] && grep -q "no host pinned yet" "$SB/out" && ! grep -q PRIVATE-CANARY "$SB/out"'

echo one >"$SB/scan"
gk pin 'gw;x' "$FPA"; ok "pin with a host name that is not plain: refused, nothing pinned" '[ $? = 1 ] && [ ! -e "$KH" ]'
gk pin gw.example SHA256:short; ok "pin with a malformed fingerprint: refused, nothing pinned" '[ $? = 1 ] && [ ! -e "$KH" ]'
gk pin gw.example "$FPB"; rc=$?
ok "pin when the host serves another key: refused, nothing pinned, told not to retry" '[ $rc = 1 ] && [ ! -e "$KH" ] && grep -q "do not retry" "$SB/out"'
echo two >"$SB/scan"
gk pin gw.example "$FPA"; ok "pin when the host serves two ed25519 keys: refused, nothing pinned" '[ $? = 1 ] && [ ! -e "$KH" ]'
echo none >"$SB/scan"
gk pin gw.example "$FPA"; ok "pin when the host serves none: refused, nothing pinned" '[ $? = 1 ] && [ ! -e "$KH" ]'
echo one >"$SB/scan"
gk pin gw.example "$FPA"; rc=$?
ok "pin when the host serves FPR: pinned, 0600, one line, no comment line" '[ $rc = 0 ] && [ "$(mode "$KH")" = 600 ] && [ "$(cat "$KH")" = "gw.example ssh-ed25519 AAAAhostA" ]'
gk pin gw.example "$FPA"; ok "pin again: refused, the pin unchanged" '[ $? = 1 ] && [ "$(cat "$KH")" = "gw.example ssh-ed25519 AAAAhostA" ]'
gk show; ok "show: both fingerprints, no FAIL" '[ $? = 0 ] && grep -qF "pinned host: gw.example $FPA" "$SB/out" && ! grep -q "^FAIL" "$SB/out"'

chmod 644 "$K"
gk show; ok "show with the private half 0644: FAIL" '[ $? = 1 ] && grep -q "^FAIL  the private half is" "$SB/out"'
chmod 600 "$K"
chmod 755 "$SB/home/.ssh"
gk show; gk pin gw.example "$FPA"
ok "~/.ssh open to others: pin refuses" '[ $? = 1 ] && grep -q "want .* 700" "$SB/out"'
chmod 700 "$SB/home/.ssh"


# retire: local retirement, kept aside, never deleted (the council's note of 2026-10-02 17:55Z §3)
gk retire; rc=$?
RK=$(ls "$SB/home/.ssh/" | grep -E '^pomar-gateway_ed25519\.retired-[0-9TZ]+$' | head -1)
ok "retire: exit 0, no key left at its path, both halves kept aside 0600" '[ $rc = 0 ] && [ ! -e "$K" ] && [ ! -e "$K.pub" ] && [ -n "$RK" ] && [ "$(mode "$SB/home/.ssh/$RK")" = 600 ] && [ -e "$SB/home/.ssh/$RK.pub" ]'
ok "retire: prints the retired fingerprint and says it is local only" 'grep -qF "retired key fingerprint: $FPKEY" "$SB/out" && grep -q "LOCAL retirement only" "$SB/out"'
ok "retire: the private half is never printed, and the host pin stays" '! grep -q PRIVATE-CANARY "$SB/out" && [ "$(cat "$KH")" = "gw.example ssh-ed25519 AAAAhostA" ]'
gk retire; ok "retire with no key: refused" '[ $? = 1 ] && grep -q "nothing to retire" "$SB/out"'
gk make; ok "make after a retire: a new key, the retired one untouched" '[ $? = 0 ] && [ "$(mode "$K")" = 600 ] && [ -e "$SB/home/.ssh/$RK" ]'

ok "no temporary directory is left behind" '[ -z "$(ls -A "$SB/tmp")" ]'
ok "no log holds the private half" '! grep -rq PRIVATE-CANARY "$SB/prep"'
ok "every run past the usage check was logged (17)" '[ "$(cat "$SB"/prep/* | grep -c "^INFO  opGK .* on macOS")" = 17 ]'

echo "TOTAL pass=$PASS fail=$FAIL"
find "$SB" -type f -delete && find "$SB" -depth -type d -exec rmdir {} \;
[ ! -e "$SB" ] && echo "PASS  the sandbox removed" || echo "FAIL  the sandbox left at $SB"
[ $FAIL = 0 ]
