#!/bin/bash
# zeo-pinned-v1.sh — run the elders-admitted validator only (REQ-02 answer 1, org#734 comment 5806920287).
# Refuses unless the binary at its absolute path hashes to the admitted digest. Passes all arguments through.
set -euo pipefail
ZEO=/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
ZEO_EXPECTED_SHA256=54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1
export ZEO ZEO_EXPECTED_SHA256
actual=$(shasum -a 256 "$ZEO" | awk '{print $1}')
[ "$actual" = "$ZEO_EXPECTED_SHA256" ] || { echo "REFUSE: $ZEO hashes to $actual, not the admitted $ZEO_EXPECTED_SHA256" >&2; exit 3; }
exec "$ZEO" "$@"
