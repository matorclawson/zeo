#!/bin/bash
# Unsigned half of a release (SOW 28, 14 Dec): build one commit twice, from clean clones at paths
# of different lengths, and refuse unless every release binary matches byte for byte and carries
# no build path. The matching binaries are staged for the governed signing step at
#   $ZEO_ROOT/jobs/zeo-release-<commit12>/unsigned/<tool>
# with UNSIGNED.sha256, SOURCE-COMMIT and both build logs. Nothing here signs.
#
# usage: ZEO_ROOT=ABS_PATH scripts/release-candidate.sh [COMMIT]   (default HEAD)
set -euo pipefail

: "${ZEO_ROOT:?set ZEO_ROOT to the host root}"
tools=(zeo zeo-lint)
repo=$(git rev-parse --show-toplevel)
commit=$(git -C "$repo" rev-parse --verify "${1:-HEAD}^{commit}")
out="$ZEO_ROOT/jobs/zeo-release-${commit:0:12}"
if [ -e "$out" ]; then
    echo "release-candidate: $out exists; a candidate is never replaced" >&2
    exit 2
fi

work=$(mktemp -d "$ZEO_ROOT/tmp/zeo-release-candidate.XXXXXXXX")
trap 'rm -rf "$work"' EXIT
for side in a bb; do
    git clone -q --no-checkout "$repo" "$work/$side"
    git -C "$work/$side" checkout -q --detach "$commit"
    if ! env -u CARGO_TARGET_DIR -u RUSTFLAGS make -C "$work/$side" release >"$work/release-$side.log" 2>&1; then
        tail -20 "$work/release-$side.log" >&2
        echo "release-candidate: make release failed in clone $side" >&2
        exit 1
    fi
done

for tool in "${tools[@]}"; do
    a="$work/a/target/release/$tool"
    b="$work/bb/target/release/$tool"
    if ! cmp -s "$a" "$b"; then
        echo "release-candidate: $tool differs between the two clean builds" >&2
        exit 1
    fi
    if grep -q -a -F -e "$work/a" -e "$work/bb" "$a"; then
        echo "release-candidate: $tool contains a build path" >&2
        exit 1
    fi
done

stage="$work/stage"
mkdir -p "$stage/unsigned"
for tool in "${tools[@]}"; do
    cp "$work/a/target/release/$tool" "$stage/unsigned/$tool"
done
cp "$work/release-a.log" "$work/release-bb.log" "$stage/"
printf '%s\n' "$commit" >"$stage/SOURCE-COMMIT"
(cd "$stage" && shasum -a 256 unsigned/* >UNSIGNED.sha256)
chmod -R go-w "$stage"
mv -n "$stage" "$out"
cat "$out/UNSIGNED.sha256"
echo "release-candidate: two clean builds of $commit match; staged at $out"
