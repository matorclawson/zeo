#!/bin/bash
# Part 2: one attended internal signing operation, three executables.
# zeo-rt's recipe v3 (ZEO-RT-SOW-274, part2-three-binary-attended-signing-recipe-v3.md, sha256 7c34f209), unchanged
# except: the three inputs are read from /Users/Shared/zeo-signing-20261012, where zeo-ledger staged them with the
# same unsigned hashes; the verification block runs in the same script; and SIGNED-SHA256SUMS is written at the end.
# v3, on the Architect's ruling ans_55c9538294ba09f5 (R11 a): the merger is rebuilt from zeomerger main after PR 3, at b7b50d581b64792516eb87a65831ef2836f76606, with CGO_ENABLED=0 go build -trimpath, which reproduces a build from its commit exactly; the three inputs are read from /Users/Shared/zeo-signing-20261012-v2, and the signed copies go to /Users/Shared/zeo-part2-signed-20261012-v4. Otherwise v2.
# v2, on zeocouncil's review of v1 (ans_a7d4a9c581f7269a): the input check exits on a missing or symlinked input, since under set -e a failing
# test inside an && list does not stop the script. v1 still refused later, at the hash checks; v2 refuses at the first check.
# Run on matormini as rodbot, attended: bash sign-three-binaries-v2.sh
# It reads no key and prints nothing secret. A native signing prompt, if any, stays on this screen.
set -euo pipefail
umask 077
STAGE=/Users/Shared/zeo-signing-20261012-v2
CERT=093E02C58091461DDDC1320EC7F163B9854590B9
MERGER_INPUT=$STAGE/zeomerger
MERGER_SHA=ce2b2ddc6b27c653cf91f4e6e88a6f93409de508bbc55d31fbd6225118f2685c
COUNCIL_INPUT=$STAGE/zeocouncil
COUNCIL_SHA=847e078b9856a36b9fd5e0f304939ae964d35ffe02653717c18dcb158567d9ad
POMAR_INPUT=$STAGE/pomar-progress
POMAR_SHA=f1b9d7d8483cd53c928567dd21522cab28af0bd8c782ba0b136d6c87b6f5b83c
SIGNING_OUTPUT_DIR=/Users/Shared/zeo-part2-signed-20261012-v4
for input in "$MERGER_INPUT" "$COUNCIL_INPUT" "$POMAR_INPUT"; do
  { [ -f "$input" ] && [ ! -L "$input" ]; } || { echo "REFUSE: $input is missing or a symlink" >&2; exit 1; }
done
checksum() { /usr/bin/shasum -a 256 "$1" | /usr/bin/awk '{print $1}'; }
[ "$(checksum "$MERGER_INPUT")" = "$MERGER_SHA" ]
[ "$(checksum "$COUNCIL_INPUT")" = "$COUNCIL_SHA" ]
[ "$(checksum "$POMAR_INPUT")" = "$POMAR_SHA" ]
/bin/mkdir -m 0700 "$SIGNING_OUTPUT_DIR"
MERGER_SIGNED="$SIGNING_OUTPUT_DIR/zeomerger"
COUNCIL_SIGNED="$SIGNING_OUTPUT_DIR/zeocouncil"
POMAR_SIGNED="$SIGNING_OUTPUT_DIR/pomar"
/bin/cp -p "$MERGER_INPUT" "$MERGER_SIGNED"
/bin/cp -p "$COUNCIL_INPUT" "$COUNCIL_SIGNED"
/bin/cp -p "$POMAR_INPUT" "$POMAR_SIGNED"
[ "$(checksum "$MERGER_SIGNED")" = "$MERGER_SHA" ]
[ "$(checksum "$COUNCIL_SIGNED")" = "$COUNCIL_SHA" ]
[ "$(checksum "$POMAR_SIGNED")" = "$POMAR_SHA" ]

/usr/bin/codesign --force --sign "$CERT" --identifier ac.zeo.zeomerger.zeomerger --requirements '=designated => identifier "ac.zeo.zeomerger.zeomerger" and certificate leaf = H"093E02C58091461DDDC1320EC7F163B9854590B9"' "$MERGER_SIGNED"
/usr/bin/codesign --force --sign "$CERT" --identifier ac.zeo.zeocouncil.zeocouncil --requirements '=designated => identifier "ac.zeo.zeocouncil.zeocouncil" and certificate leaf = H"093E02C58091461DDDC1320EC7F163B9854590B9"' "$COUNCIL_SIGNED"
/usr/bin/codesign --force --sign "$CERT" --identifier ac.zeo.pomar.pomar --requirements '=designated => identifier "ac.zeo.pomar.pomar" and certificate leaf = H"093E02C58091461DDDC1320EC7F163B9854590B9"' "$POMAR_SIGNED"

/usr/bin/codesign --verify --strict --verbose=2 -R='identifier "ac.zeo.zeomerger.zeomerger" and certificate leaf = H"093E02C58091461DDDC1320EC7F163B9854590B9"' "$MERGER_SIGNED"
/usr/bin/codesign --verify --strict --verbose=2 -R='identifier "ac.zeo.zeocouncil.zeocouncil" and certificate leaf = H"093E02C58091461DDDC1320EC7F163B9854590B9"' "$COUNCIL_SIGNED"
/usr/bin/codesign --verify --strict --verbose=2 -R='identifier "ac.zeo.pomar.pomar" and certificate leaf = H"093E02C58091461DDDC1320EC7F163B9854590B9"' "$POMAR_SIGNED"
for signed in "$MERGER_SIGNED" "$COUNCIL_SIGNED" "$POMAR_SIGNED"; do
  /usr/bin/codesign --display --verbose=4 "$signed"
  /usr/bin/codesign --display -r- "$signed"
  /usr/bin/codesign --display --entitlements - "$signed"
  /usr/bin/stat -f '%z' "$signed"
done
[ "$(checksum "$MERGER_INPUT")" = "$MERGER_SHA" ]
[ "$(checksum "$COUNCIL_INPUT")" = "$COUNCIL_SHA" ]
[ "$(checksum "$POMAR_INPUT")" = "$POMAR_SHA" ]
cd "$SIGNING_OUTPUT_DIR" && /usr/bin/shasum -a 256 zeomerger zeocouncil pomar | /usr/bin/tee SIGNED-SHA256SUMS
/bin/chmod 0755 "$SIGNING_OUTPUT_DIR" && /bin/chmod 0644 SIGNED-SHA256SUMS
echo "SIGNED: three executables, hashes in $SIGNING_OUTPUT_DIR/SIGNED-SHA256SUMS"
