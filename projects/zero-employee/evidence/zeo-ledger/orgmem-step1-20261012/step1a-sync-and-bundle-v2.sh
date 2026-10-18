#!/bin/bash
# Step 1, part A of the org memory cutover (ZEO-LEDGER SOW-185), run by ZEO-LEDGER as rodbot. v2: with the Recorder key
# in file custody (ruling ans_a73f2337a23bdd14), only _zs-zeorecorder can mint, so this part syncs and verifies the
# twelve staged trees and writes them as git bundles that _zs-zeorecorder can read; part B pushes them as that account.
# Supersedes step1-orgmem-push-v1.sh, which pushed as rodbot through the login Keychain.
# Usage: ZEO_RECORDER=/path/to/zeo-recorder bash step1a-sync-and-bundle-v2.sh
set -euo pipefail
ZR=${ZEO_RECORDER:?set ZEO_RECORDER to a zeo-recorder built from zeorecorder main}
ORGMEM=/Volumes/AIPEMedia1/code/zeroemployeeorg/orgmem
LEGACY=/Volumes/ZeoWork/zeo-ledger/legacy
OUT=/Users/Shared/zeo-orgmem-bundles-$(date -u +%Y%m%d)
id _zs-zeorecorder >/dev/null 2>&1 || { echo "REFUSE: the role account _zs-zeorecorder does not exist yet" >&2; exit 1; }
[ ! -e "$OUT" ] || { echo "REFUSE: $OUT exists; part A writes a fresh folder" >&2; exit 1; }
mkdir -m 0700 "$OUT"
chmod +a "user:_zs-zeorecorder allow list,search,readattr,readextattr,readsecurity" "$OUT"
mkdir -p "$LEGACY"

while read -r org prefix legacy; do
  [ -n "$org" ] || continue
  echo "== $org"
  bare="$LEGACY/${legacy#*/}.git"
  [ -d "$bare" ] || git clone -q --bare "https://github.com/$legacy.git" "$bare"
  git -C "$bare" fetch -q origin '+refs/heads/main:refs/heads/main'
  main=$(git -C "$bare" rev-parse main)
  echo "$legacy main $main"
  "$ZR" import-sync -repo "$bare" -ref "$main" -org "$org" -prefix "$prefix" -legacy-repo "$legacy" \
    -mem "$ORGMEM/mem-$org" -tools "$ORGMEM/tools-$org"
  for kind in mem tools; do
    d="$ORGMEM/$kind-$org"
    if [ -n "$(git -C "$d" status --porcelain)" ]; then
      git -C "$d" add -A
      git -C "$d" commit -q -m "$kind-$org: synced by ZEO-LEDGER with zeo-recorder import-sync to $legacy ${main:0:12}; existing IDs kept"
    fi
  done
  "$ZR" import-verify -repo "$bare" -ref "$main" -org "$org" -prefix "$prefix" -mem "$ORGMEM/mem-$org"
  for kind in mem tools art; do
    d="$ORGMEM/$kind-$org"
    [ -z "$(git -C "$d" status --porcelain)" ] || { echo "REFUSE: $d is not clean" >&2; exit 1; }
    git -C "$d" bundle create -q "$OUT/$kind-$org.bundle" HEAD main
    git bundle verify -q "$OUT/$kind-$org.bundle"
    chmod 0400 "$OUT/$kind-$org.bundle"
    chmod +a "user:_zs-zeorecorder allow read,readattr,readextattr,readsecurity" "$OUT/$kind-$org.bundle"
    echo "$kind-$org $(git -C "$d" rev-parse HEAD) $(git -C "$d" rev-parse 'HEAD^{tree}')" >> "$OUT/HEADS"
  done
done <<'EOF'
zeroemployeeorg ZEO rodriveracom/org-zeroemployeeorg
profrodai PROFROD rodriveracom/org-profrodai
rasahq RASA rodriveracom/org-rasahq
ducktyperai DT rodriveracom/org-ducktyper-ai
EOF
chmod 0444 "$OUT/HEADS"
chmod +a "user:_zs-zeorecorder allow read,readattr,readextattr,readsecurity" "$OUT/HEADS"
( cd "$OUT" && shasum -a 256 ./*.bundle HEADS )
echo "PART A DONE: twelve bundles in $OUT, readable by _zs-zeorecorder"
