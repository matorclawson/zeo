#!/bin/bash
# After the governed signing step: write MANIFEST.json for a signed binary, then prove the release
# is installable by running `zeo install` on it against a disposable root in $ZEO_ROOT/tmp.
# The manifest pins the signed bytes; on macOS it also names the approved Team ID. A Linux
# release also needs MANIFEST.json.sig from the zeo-release key (docs/linux-release-signature.md),
# made after this script, so on Linux the check is skipped here and runs at install.
#
# usage: ZEO_ROOT=ABS_PATH scripts/release-manifest.sh RELEASE_DIR TOOL ZEO_BINARY
#   RELEASE_DIR holds the signed TOOL; ZEO_BINARY is the zeo that performs the check.
set -euo pipefail

: "${ZEO_ROOT:?set ZEO_ROOT to the host root}"
[ $# -eq 3 ] || { echo "usage: ZEO_ROOT=ABS_PATH $0 RELEASE_DIR TOOL ZEO_BINARY" >&2; exit 2; }
release=$1 tool=$2 zeo=$3
team=4CY8NU24K8
[ -f "$release/$tool" ] && [ ! -L "$release/$tool" ] || { echo "release-manifest: $release/$tool is not a regular file" >&2; exit 2; }
[ ! -e "$release/MANIFEST.json" ] || { echo "release-manifest: $release/MANIFEST.json exists" >&2; exit 2; }

hash=$(shasum -a 256 "$release/$tool" | cut -c1-64)
if [ "$(uname -s)" = Darwin ]; then
    printf '{"signed_sha256":"%s","team_id":"%s"}\n' "$hash" "$team" >"$release/MANIFEST.json"
else
    printf '{"signed_sha256":"%s"}\n' "$hash" >"$release/MANIFEST.json"
    echo "release-manifest: wrote $release/MANIFEST.json; sign it with the zeo-release key before install"
    exit 0
fi

check=$(mktemp -d "$ZEO_ROOT/tmp/zeo-release-manifest.XXXXXXXX")
trap 'rm -rf "$check"' EXIT
mkdir "$check/root"
ZEO_ROOT="$check/root" "$zeo" host init >/dev/null
if ! ZEO_ROOT="$check/root" "$zeo" install "$tool" check "$release"; then
    rm -f "$release/MANIFEST.json"
    echo "release-manifest: the signed $tool does not install; manifest removed" >&2
    exit 1
fi
echo "release-manifest: $release/MANIFEST.json written and verified by zeo install"
