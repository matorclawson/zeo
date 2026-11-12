#!/bin/bash
# remotion-shell-fetch.sh -- ONE bounded fetch of the Remotion headless Chrome shell on ENG-UK.
# sow: ducktyper-ops-SOW-1 / dt-clipping-SOW-04. Operator YES ~23:36Z 2026-10-26 (via Architect).
# Pins: Remotion 4.0.462, Chrome 149.0.7790.0 mac-arm64, GCS generation 1776096471215745.
# Refuses unless size, MD5 and CRC32C match. No retry loop. Prints a receipt.
set -u
umask 022
GEN=1776096471215745
URL="https://storage.googleapis.com/chrome-for-testing-public/149.0.7790.0/mac-arm64/chrome-headless-shell-mac-arm64.zip?generation=${GEN}"
WANT_BYTES=98080877
WANT_MD5=080824ad942cf2220fcbc2ea28f1256a
WANT_CRC=G10FjQ==
DEST=/Users/rodbot/zeo/shared/remotion-shell/4.0.462-chrome-149.0.7790.0
WORK=/Users/rodbot/zeo/seat-gates/ducktyper-ops/remotion-fetch
MADE_DEST=0
die() {
  echo "REFUSE: $*" >&2
  if [ "$MADE_DEST" = 1 ] && [ -e "$DEST" ]; then
    chmod -R u+w "$DEST" 2>/dev/null; rm -rf -- "$DEST"
    echo "REFUSE: removed the partial $DEST that this run created; the next run starts clean" >&2
  fi
  echo "RESULT: REFUSED ($*)"
  exit 2
}
[ "$(id -un)" = rodbot ] || die "run as rodbot"
[ ! -e "$DEST" ] || die "$DEST already exists; not overwriting"
mkdir -p "$WORK" "$(dirname "$DEST")" || die mkdir
cd "$WORK" || die cd
rm -f archive.zip
nice -n 10 /usr/bin/curl --fail --silent --show-error --proto '=https' --tlsv1.2 --max-time 600 -o archive.zip "$URL" || die "download failed (no retry)"
GOT_BYTES=$(stat -f %z archive.zip)
[ "$GOT_BYTES" = "$WANT_BYTES" ] || die "size $GOT_BYTES != $WANT_BYTES"
GOT_MD5=$(/sbin/md5 -q archive.zip)
[ "$GOT_MD5" = "$WANT_MD5" ] || die "md5 $GOT_MD5 != $WANT_MD5"
GOT_CRC=$(python3 -I - archive.zip <<'PY'
import sys, base64, struct
t=[]
for i in range(256):
    c=i
    for _ in range(8):
        c=(c>>1)^0x82F63B78 if c&1 else c>>1
    t.append(c)
c=0xFFFFFFFF
with open(sys.argv[1],'rb') as f:
    while True:
        b=f.read(1<<20)
        if not b: break
        for x in b: c=t[(c^x)&0xFF]^(c>>8)
print(base64.b64encode(struct.pack('>I',c^0xFFFFFFFF)).decode())
PY
)
[ "$GOT_CRC" = "$WANT_CRC" ] || die "crc32c $GOT_CRC != $WANT_CRC"
SHA=$(shasum -a 256 archive.zip | cut -d' ' -f1)
# P2-1: check the listing BEFORE extracting
if /usr/bin/zipinfo -1 archive.zip | grep -Eq '^/|(^|/)\.\.(/|$)'; then die "archive has an absolute or .. path entry"; fi
if /usr/bin/zipinfo archive.zip | grep -q '^l'; then die "archive has a symlink entry"; fi
rm -rf extract && mkdir extract && /usr/bin/unzip -q archive.zip -d extract || die unzip
# zip-slip guard: nothing may sit outside extract/
[ -z "$(find extract -type l -exec readlink {} \; | grep -E '^/|\.\./' )" ] || die "unsafe symlink in archive"
MADE_DEST=1; mkdir -p "$DEST" || die "mkdir dest"
cp -R extract/. "$DEST"/ || die copy
echo "$SHA  chrome-headless-shell-mac-arm64.zip" > "$DEST/ARCHIVE.sha256"
chmod -R a-w "$DEST"
BIN=$(find "$DEST" -type f -name chrome-headless-shell -perm -u+x | head -1)
[ -n "$BIN" ] || die "no chrome-headless-shell binary found"
VER=$("$BIN" --version 2>&1 | head -1)
echo "RECEIPT"
echo "path: $DEST"
echo "binary: $BIN"
echo "bytes: $GOT_BYTES md5: $GOT_MD5 crc32c: $GOT_CRC"
echo "observed sha256 (archive): $SHA"
echo "binary sha256: $(shasum -a 256 "$BIN" | cut -d' ' -f1)"
echo "version check: $VER"
case "$VER" in *149.0.7790.0*) echo "version OK";; *) die "version check printed '$VER', expected 149.0.7790.0";; esac
chmod -R u+w "$WORK"; rm -rf "$WORK"/extract "$WORK"/archive.zip
echo "RESULT: OK $DEST"
