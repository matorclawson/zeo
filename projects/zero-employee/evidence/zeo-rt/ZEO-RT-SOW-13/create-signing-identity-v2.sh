#!/bin/bash
# create-signing-identity-v2.sh: prepared by ZEO-RT for the operator (R-31e.2,
# credentials are human-only). Run it from Terminal inside rodbot's logged-in
# desktop session (Screen Sharing is fine), not over ssh.
#
# Creates one self-signed code-signing identity, "ZEO Runtime Code Signing", in
# the login keychain (ZEO-RT-SOW-09, operator item 3).
#
# v2, after v1 failed with "SecKeychainItemImport: User interaction is not
# allowed" (it ran outside the desktop session):
#   (a) It refuses before generating anything unless all of these hold:
#       - it runs as rodbot, and rodbot owns the console;
#       - the launchd session is "Aqua" (the desktop, not ssh);
#       - the login keychain answers;
#       - no certificate or identity with this name exists yet.
#   (b) Private key material never touches a disk. The key and the .p12
#       exist only on a small RAM disk, which is detached on every exit,
#       success or failure. The .p12 password lives only in this shell.
#   (c) Before each step it says which macOS dialog to expect and what to
#       click.
#
# Dialogs you may see, in order:
#   1. When the RAM disk appears: '"Terminal" would like to access files on a
#      removable volume'. Click Allow; it is the temporary RAM disk.
#   2. On import, if the login keychain is locked: a password dialog for the
#      login keychain. Type your login password and click OK.
#   3. On trust: "You are making changes to your Certificate Trust Settings".
#      Enter your password (or use Touch ID), then click Update Settings.
# Nothing else should appear. If any other dialog does, click Cancel. The script
# then stops and detaches the RAM disk.
set -eu
umask 077

CN="ZEO Runtime Code Signing"
KC="$HOME/Library/Keychains/login.keychain-db"
OUT=/Volumes/ZeoWork/tmp/zeo-rt/signing
VOL=ZEOSIGNRAM
MNT=/Volumes/$VOL

refuse() { echo "REFUSED: $*"; echo "Nothing was generated or changed."; exit 2; }

# (a) Refuse unless this is rodbot's logged-in desktop session.
[ "$(id -un)" = rodbot ] || refuse "run as rodbot (now $(id -un))"
[ "$(stat -f %Su /dev/console)" = rodbot ] || refuse "rodbot does not own the console; log in at the desktop or use Screen Sharing"
SESSION=$(launchctl managername 2>/dev/null || true)
[ "$SESSION" = Aqua ] || refuse "launchd session is '$SESSION', not Aqua; run from Terminal in the desktop session (not ssh)"
[ -f "$KC" ] || refuse "no login keychain at $KC"
security show-keychain-info "$KC" >/dev/null 2>&1 || refuse "the login keychain does not answer; unlock it (Keychain Access, login) and rerun"
if security find-certificate -c "$CN" "$KC" >/dev/null 2>&1; then
  refuse "a certificate named \"$CN\" already exists; list it with: security find-certificate -a -c \"$CN\" -Z \"$KC\" (removing it is your act)"
fi
[ -e "$MNT" ] && refuse "$MNT already exists"
echo "Session checks passed: user rodbot, console rodbot, launchd session Aqua, login keychain answers."

# (b) RAM disk for all private material; detached on every exit.
DEV=""
cleanup() {
  if [ -n "$DEV" ]; then
    hdiutil detach -force "$DEV" >/dev/null 2>&1 || diskutil eject "$DEV" >/dev/null 2>&1 || true
    echo "RAM disk $DEV detached; no private key material remains."
  fi
}
trap cleanup EXIT INT TERM HUP

echo
echo "Step 1/4: creating a 16 MB RAM disk. Dialog 1 may appear: click Allow."
DEV=$(hdiutil attach -nomount ram://32768 | tr -d '[:space:]')
case "$DEV" in /dev/disk*) ;; *) echo "RAM disk attach failed: '$DEV'"; DEV=""; exit 2 ;; esac
diskutil erasevolume HFS+ "$VOL" "$DEV" >/dev/null
[ -d "$MNT" ] || { echo "RAM disk did not mount at $MNT"; exit 2; }
chmod 0700 "$MNT"

cat >"$MNT/openssl.cnf" <<EOF
[req]
distinguished_name = dn
x509_extensions = ext
prompt = no
[dn]
CN = $CN
O = zeroemployeeorg
[ext]
basicConstraints = critical, CA:false
keyUsage = critical, digitalSignature
extendedKeyUsage = critical, codeSigning
subjectKeyIdentifier = hash
EOF

echo "Step 2/4: generating the key and certificate on the RAM disk (no dialog)."
/usr/bin/openssl req -x509 -newkey rsa:3072 -sha256 -days 3650 -nodes \
  -config "$MNT/openssl.cnf" -keyout "$MNT/key.pem" -out "$MNT/cert.pem" 2>/dev/null
P=$(/usr/bin/openssl rand -hex 24)
/usr/bin/openssl pkcs12 -export -inkey "$MNT/key.pem" -in "$MNT/cert.pem" -name "$CN" \
  -out "$MNT/id.p12" -passout "pass:$P"

echo "Step 3/4: importing into the login keychain; only /usr/bin/codesign may use the key."
echo "          Dialog 2 appears only if the login keychain is locked: type your login password."
security import "$MNT/id.p12" -k "$KC" -P "$P" -T /usr/bin/codesign
P=""

echo "Step 4/4: trusting the certificate for code signing only."
echo "          Dialog 3: enter your password (or Touch ID), then click Update Settings."
security add-trusted-cert -r trustRoot -p codeSign -k "$KC" "$MNT/cert.pem"

# Only the PUBLIC certificate leaves the RAM disk.
cp "$MNT/cert.pem" "$OUT/zeo-runtime-code-signing.cert.pem"
chmod 0644 "$OUT/zeo-runtime-code-signing.cert.pem"
{
  echo "sha1   $(/usr/bin/openssl x509 -in "$OUT/zeo-runtime-code-signing.cert.pem" -noout -fingerprint -sha1 | cut -d= -f2 | tr -d : | tr A-F a-f)"
  echo "sha256 $(/usr/bin/openssl x509 -in "$OUT/zeo-runtime-code-signing.cert.pem" -noout -fingerprint -sha256 | cut -d= -f2 | tr -d : | tr A-F a-f)"
} >"$OUT/zeo-runtime-code-signing.cert.hashes"

echo
echo "Valid code-signing identities with this name:"
security find-identity -v -p codesigning "$KC" | grep "$CN" || { echo "RESULT FAILED: identity not valid for code signing"; exit 1; }
echo "Public certificate: $OUT/zeo-runtime-code-signing.cert.pem"
cat "$OUT/zeo-runtime-code-signing.cert.hashes"
echo "RESULT DONE: identity \"$CN\" created. Next: prove-stable-grant-v2.sh"
