#!/bin/bash
# Assemble the first review build's inputs from a passing native gate, as the operator decided (ZEOAPP-SOW-24 §2.7),
# then run the repository's own scripts/release/prepare.sh. Runs on eng-uk-0006 as zeobuild. No credentials, no
# signing, no network, no publication: the prepared directory is handed to the operator, whose acts those are.
# usage: review-build.sh <gate dir under ~/zeoapp> <review number>
set -euo pipefail
G="$HOME/zeoapp/$1" N=$2
cd "$G/src"
source scripts/release/common.sh
H=$(git rev-parse HEAD)
R=$(cat ../make-verify.result)
LOG=$(shasum -a 256 ../make-verify.log | cut -d' ' -f1)
[[ "$R" == "head=$H "* && "$R" == *" exit=0 "* && "$R" == *" log_sha256=$LOG" ]] || die "the gate result is not a pass of $H with this log"
[ -z "$(git status --porcelain --untracked-files=normal)" ] || die 'the gate checkout is not clean'
APP=app/build/Zeo.app
TREE=$(tree_digest "$APP")
plist() { /usr/libexec/PlistBuddy -c "Print :$1" "$APP/Contents/Info.plist"; }
VERSION=$(plist CFBundleShortVersionString) BUILD=$(plist CFBundleVersion)
field() { sed -E "s/.*$1=([^ ]*).*/\1/" <<< "$R"; }
OUT="$HOME/zeoapp/review-builds"; mkdir -p "$OUT"
IN=$(mktemp -d "$OUT/inputs-$VERSION-$BUILD.XXXXXX")
jq -n --arg commit "$H" --arg tree "$TREE" --arg log "$LOG" --arg result "$R" \
      --arg start "$(field start)" --arg end "$(field end)" --argjson seconds "$(field seconds)" '{
  schema_version: 1, kind: "zeoapp-qualification-receipt", status: "PASSED",
  qualified_by: "the stream'"'"'s native gate, not by CI",
  decided_by: "the operator: \"The native gate, labelled\" (ZEOAPP-SOW-24, 2026-09-29)",
  source_repository: "rodriveracom/zeoapp", source_commit: $commit, app_tree_sha256: $tree,
  gate: {host: "eng-uk-0006", account: "zeobuild", command: "NO_LAUNCH=1 make verify", clone: "fresh, from a git bundle of the exact head",
         exit: 0, start: $start, end: $end, seconds: $seconds, log_sha256: $log, result_line: $result},
  artifact: "app/build/Zeo.app, built by that same make verify run (app/Operator/build-operator-shell-v3.sh), ad-hoc signed"
}' > "$IN/qualification-receipt.json"
jq -n --arg commit "$H" --arg version "$VERSION" --arg build "$BUILD" --arg tag "zeo-app-v$VERSION-review.$N" --arg tree "$TREE" \
      --arg receipt "$(sha "$IN/qualification-receipt.json")" \
      --arg runtime "contracts/runtime-interface-v1.json (sha256 $(sha contracts/runtime-interface-v1.json)): wire version 1, zero-employee df65a6c" '{
  schema_version: 1, kind: "zeoapp-release-input", source_repository: "rodriveracom/zeoapp", source_commit: $commit,
  version: $version, build: $build, tag: $tag, bundle_id: "org.zeroemployee.zeo.operator", executable: "ZEOPlayground",
  architecture: "arm64", app_tree_sha256: $tree, qualification_receipt_sha256: $receipt, runtime_interface: $runtime
}' > "$IN/release-input.json"
echo "inputs: $IN"
bash scripts/release/prepare.sh "$G/src" "$APP" "$IN/release-input.json" "$IN/qualification-receipt.json" "$OUT"
