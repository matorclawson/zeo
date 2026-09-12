#!/bin/bash
# Created 2026-09-12. Supersedes v1 with explicit payload directory permissions.
# Produces artifacts only: never installs, starts a daemon, grants TCC, or alters a live runtime.
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
[[ $# == 5 ]] || { echo 'usage: package-zeo-runtime-v2.sh INPUT BUILD_MANIFEST VERSION ARCH FRESH_OUTPUT_DIR' >&2; exit 64; }
INPUT="$1"
MANIFEST="$2"
VERSION="$3"
ARCH="$4"
OUT="$5"
[[ "$VERSION" =~ ^v?[0-9]+\.[0-9]+\.[0-9]+([+-][A-Za-z0-9.-]+)?$ ]] || exit 64
[[ "$ARCH" == arm64 || "$ARCH" == amd64 ]] || exit 64
[[ "$OUT" == /* && ! -e "$OUT" && ! -L "$OUT" ]] || { echo 'REFUSED: output must be a fresh absolute path.' >&2; exit 65; }
: "${ZEO_RELEASE_SUPPORT:?absolute built zeo-release-support path required}"
: "${ZEO_SIGNING_IDENTITY:?existing Developer ID Application identity required}"
: "${ZEO_INSTALLER_SIGNING_IDENTITY:?existing Developer ID Installer identity required}"
: "${ZEO_INSTALLER_CERT_SHA256:?reviewed installer leaf certificate SHA256 required}"
: "${ZEO_NOTARY_PROFILE:?existing notarization keychain profile required}"
[[ "$ZEO_RELEASE_SUPPORT" == /* && -x "$ZEO_RELEASE_SUPPORT" && ! -L "$ZEO_RELEASE_SUPPORT" ]] || exit 65
[[ "$ZEO_INSTALLER_CERT_SHA256" =~ ^[a-fA-F0-9]{64}$ ]] || exit 64
case "$ZEO_INSTALLER_SIGNING_IDENTITY" in
  'Developer ID Installer: '*'(4CY8NU24K8)') ;;
  *) echo 'REFUSED: expected Developer ID Installer team 4CY8NU24K8.' >&2; exit 64;;
esac
NAMES="$("$ZEO_RELEASE_SUPPORT" package-input "$MANIFEST" "$INPUT" "$VERSION" "$ARCH")"
/bin/mkdir -m 700 "$OUT"
# Explicit modes keep the installable hierarchy usable under a private umask.
/bin/mkdir -m 755 "$OUT/payload"
/bin/mkdir -m 755 "$OUT/payload/usr"
/bin/mkdir -m 755 "$OUT/payload/usr/local"
/bin/mkdir -m 755 "$OUT/payload/usr/local/bin"
printf '%s\n' "$NAMES" >"$OUT/executable-names.txt"
INPUT_DIR="$(cd "$(dirname "$INPUT")" && pwd)"
while IFS= read -r NAME; do
  ZEO_BINARY_BUILD_MANIFEST="$MANIFEST" "$SCRIPT_DIR/sign-zeo-binary-v5.sh" "$INPUT_DIR/$NAME" "$OUT/$NAME-signed"
  SIGNED_SHA="$("$ZEO_RELEASE_SUPPORT" sha256 "$OUT/$NAME-signed")"
  "$ZEO_RELEASE_SUPPORT" copy-binary "$OUT/$NAME-signed" "$OUT/payload/usr/local/bin/$NAME" "$SIGNED_SHA"
  /bin/chmod 755 "$OUT/payload/usr/local/bin/$NAME"
done <"$OUT/executable-names.txt"
/bin/ln -s zeo "$OUT/payload/usr/local/bin/sow-lint"
PKG="$OUT/zeo_${VERSION}_darwin_${ARCH}.pkg"
PKG_VERSION="${VERSION#v}"
PKG_VERSION="${PKG_VERSION%%[-+]*}"
/usr/bin/pkgbuild --root "$OUT/payload" --identifier "com.zeroemployeeorg.zero-employee.runtime.$ARCH" \
  --version "$PKG_VERSION" --install-location / --ownership recommended --timestamp \
  --sign "$ZEO_INSTALLER_SIGNING_IDENTITY" "$PKG" \
  >"$OUT/pkgbuild.stdout" 2>"$OUT/pkgbuild.stderr"
/usr/sbin/pkgutil --check-signature "$PKG" >"$OUT/installer-signature.txt" 2>"$OUT/installer-signature.stderr"
"$ZEO_RELEASE_SUPPORT" installer-signature "$OUT/installer-signature.txt" 4CY8NU24K8 "$ZEO_INSTALLER_CERT_SHA256"
/usr/sbin/pkgutil --payload-files "$PKG" >"$OUT/payload-files.txt"
"$ZEO_RELEASE_SUPPORT" payload "$OUT/payload-files.txt"
NOTARY_AUTH=(--keychain-profile "$ZEO_NOTARY_PROFILE")
if [[ -n "${ZEO_NOTARY_KEYCHAIN:-}" ]]; then NOTARY_AUTH+=(--keychain "$ZEO_NOTARY_KEYCHAIN"); fi
/usr/bin/xcrun notarytool submit "$PKG" "${NOTARY_AUTH[@]}" --wait --output-format json \
  >"$OUT/notarization.json" 2>"$OUT/notarization.stderr"
STATUS="$(/usr/bin/plutil -extract status raw "$OUT/notarization.json")"
if [[ "$STATUS" != Accepted ]]; then
  ID="$(/usr/bin/plutil -extract id raw "$OUT/notarization.json")"
  /usr/bin/xcrun notarytool log "$ID" "${NOTARY_AUTH[@]}" "$OUT/notarization-log.json" || true
  echo "REFUSED: notarization status $STATUS. Evidence retained at $OUT." >&2
  exit 70
fi
/usr/bin/xcrun stapler staple "$PKG" >"$OUT/staple.stdout" 2>"$OUT/staple.stderr"
/usr/bin/xcrun stapler validate "$PKG" >"$OUT/staple-validation.stdout" 2>"$OUT/staple-validation.stderr"
/usr/sbin/spctl --assess --type install --verbose=4 "$PKG" >"$OUT/gatekeeper.stdout" 2>"$OUT/gatekeeper.stderr"
/usr/sbin/pkgutil --check-signature "$PKG" >"$OUT/installer-signature-final.txt" 2>"$OUT/installer-signature-final.stderr"
"$ZEO_RELEASE_SUPPORT" installer-signature "$OUT/installer-signature-final.txt" 4CY8NU24K8 "$ZEO_INSTALLER_CERT_SHA256"
"$ZEO_RELEASE_SUPPORT" package-record "$PKG" "$OUT/payload/usr/local/bin" "$MANIFEST" "$VERSION" "$ARCH" "$OUT/provenance.json"
PKG_SHA="$("$ZEO_RELEASE_SUPPORT" sha256 "$PKG")"
printf '%s  %s\n' "$PKG_SHA" "$(basename "$PKG")" >"$OUT/SHA256SUMS.txt"
printf '%s\n' "$PKG" 'Receiving-machine qualification remains required.'
