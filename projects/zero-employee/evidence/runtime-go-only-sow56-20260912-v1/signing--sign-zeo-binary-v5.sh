#!/bin/bash
# Created 2026-09-11. Supersedes v4; old artifacts remain for verified archive.
# Signs a fresh copy only. Go validates provenance and serializes the record.
# Native certificate-chain, fingerprint, source and DR checks remain mandatory.
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
[[ $# == 2 ]] || { echo 'usage: sign-zeo-binary-v5.sh INPUT OUTPUT' >&2; exit 64; }
INPUT_PATH="$1"
OUTPUT_PATH="$2"
: "${ZEO_RELEASE_SUPPORT:?absolute path to the built zeo-release-support binary required}"
: "${ZEO_SIGNING_IDENTITY:?existing Developer ID Application identity required}"
[[ "$ZEO_RELEASE_SUPPORT" == /* && -f "$ZEO_RELEASE_SUPPORT" && -x "$ZEO_RELEASE_SUPPORT" && ! -L "$ZEO_RELEASE_SUPPORT" ]] || exit 65
case "$ZEO_SIGNING_IDENTITY" in
  'Developer ID Application: '* ) ;;
  *) echo 'REFUSED: a Developer ID Application identity is required.' >&2; exit 64;;
esac
case "$ZEO_SIGNING_IDENTITY" in
  *[Tt]hrowaway*|*[Tt]est-[Ss]igner*|*[Tt]est\ [Ss]igner*) echo 'REFUSED: test signing identity.' >&2; exit 64;;
esac
[[ ! -e "$OUTPUT_PATH" && ! -L "$OUTPUT_PATH" && ! -e "$OUTPUT_PATH.signing-record.json" && ! -L "$OUTPUT_PATH.signing-record.json" ]] || { echo 'REFUSED: output or record already exists.' >&2; exit 65; }
INPUT_SHA256="$("$ZEO_RELEASE_SUPPORT" sha256 "$INPUT_PATH")"
MANIFEST="${ZEO_BINARY_BUILD_MANIFEST:-}"
IDENTIFIER=com.zeroemployeeorg.zero-employee.zeo
if [[ -n "$MANIFEST" ]]; then
  "$ZEO_RELEASE_SUPPORT" manifest-source "$MANIFEST" "$INPUT_PATH"
  IDENTIFIER="$("$ZEO_RELEASE_SUPPORT" signing-identifier "$MANIFEST" "$INPUT_PATH")"
fi
"$ZEO_RELEASE_SUPPORT" copy-binary "$INPUT_PATH" "$OUTPUT_PATH" "$INPUT_SHA256"
/usr/bin/codesign --force --options runtime --timestamp \
  --identifier "$IDENTIFIER" \
  --sign "$ZEO_SIGNING_IDENTITY" "$OUTPUT_PATH"
/usr/bin/codesign --verify --strict --verbose=2 "$OUTPUT_PATH"
CERT_DIR="$(/usr/bin/mktemp -d)"
SUCCEEDED=0
cleanup() {
  if [[ "$SUCCEEDED" == 1 ]]; then
    /bin/rm -rf "$CERT_DIR"
  else
    echo "Signing evidence and failed output preserved: $CERT_DIR ; $OUTPUT_PATH" >&2
  fi
}
trap cleanup EXIT
/usr/bin/codesign -d "--extract-certificates=$CERT_DIR/cert" "$OUTPUT_PATH" \
  >"$CERT_DIR/extract.stdout" 2>"$CERT_DIR/extract.stderr"
[[ -f "$CERT_DIR/cert0" && ! -L "$CERT_DIR/cert0" ]] || exit 71
CHAIN_ARGS=()
for cert in "$CERT_DIR"/cert[0-9]*; do
  [[ -f "$cert" && ! -L "$cert" ]] || exit 71
  CHAIN_ARGS+=(-c "$cert")
done
# Independently evaluate the extracted chain under Apple's code-signing policy.
/usr/bin/security verify-cert "${CHAIN_ARGS[@]}" -p codeSign -v \
  >"$CERT_DIR/chain.stdout" 2>"$CERT_DIR/chain.stderr"
/usr/bin/openssl x509 -inform DER -in "$CERT_DIR/cert0" -noout -fingerprint -sha1 \
  >"$CERT_DIR/fingerprint.txt" 2>"$CERT_DIR/fingerprint.stderr"
/usr/bin/codesign -dvvv "$OUTPUT_PATH" >"$CERT_DIR/display.stdout" 2>"$CERT_DIR/display.txt"
/usr/bin/codesign -d -r - "$OUTPUT_PATH" >"$CERT_DIR/requirement.txt" 2>"$CERT_DIR/requirement.stderr"
SIGNER_SCRIPT_COMMIT="$(/usr/bin/git -C "$SCRIPT_DIR/.." rev-parse HEAD 2>/dev/null || echo unknown)"
"$ZEO_RELEASE_SUPPORT" signing-record "$INPUT_PATH" "$OUTPUT_PATH" "$MANIFEST" \
  "$SIGNER_SCRIPT_COMMIT" "$CERT_DIR/display.txt" "$CERT_DIR/requirement.txt" "$CERT_DIR/fingerprint.txt"
[[ "$("$ZEO_RELEASE_SUPPORT" sha256 "$INPUT_PATH")" == "$INPUT_SHA256" ]] || { echo 'REFUSED: input changed during signing.' >&2; exit 70; }
SUCCEEDED=1
printf '%s\n' "$OUTPUT_PATH.signing-record.json"
