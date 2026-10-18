#!/bin/bash
# bind-check.sh UNSIGNED SIGNED: R-31b binding items 2-3 in shell (no Python).
# Strips scratch copies of both, then requires them to be thin arm64 Mach-O
# files of equal length that differ only inside the __LINKEDIT
# LC_SEGMENT_64 vmsize field, located by walking the load commands.
set -euo pipefail
u=$1 s=$2
work=$(mktemp -d "${TMPDIR:-/tmp}/zeo-bind.XXXXXX"); trap 'rm -f "$work"/u "$work"/s; rmdir "$work"' EXIT
cp "$u" "$work/u"; cp "$s" "$work/s"
for f in u s; do
  /usr/bin/codesign --remove-signature "$work/$f" 2>/dev/null || true
  [ "$(/usr/bin/lipo -archs "$work/$f" 2>/dev/null)" = arm64 ] || { echo "BIND FAIL $f not thin arm64"; exit 1; }
  lipo -info "$work/$f" | grep -q 'Non-fat' || { echo "BIND FAIL $f is fat"; exit 1; }
  if /usr/bin/otool -l "$work/$f" | grep -q 'cmd LC_CODE_SIGNATURE'; then echo "BIND FAIL $f still signed"; exit 1; fi
done
off() {
  /usr/bin/otool -l "$1" | awk '
    /^Load command/ { if (n) sum += size; n++; cmd=""; seg="" }
    $1=="cmd" { cmd=$2 }
    $1=="cmdsize" { size=$2 }
    $1=="segname" && cmd=="LC_SEGMENT_64" && $2=="__LINKEDIT" { found++; at=32+sum+32 }
    END { if (found!=1) exit 1; print at }'
}
ou=$(off "$work/u") || { echo "BIND FAIL no single __LINKEDIT in unsigned"; exit 1; }
os=$(off "$work/s") || { echo "BIND FAIL no single __LINKEDIT in signed"; exit 1; }
[ "$ou" = "$os" ] || { echo "BIND FAIL layout differs ($ou vs $os)"; exit 1; }
[ "$(stat -f %z "$work/u")" = "$(stat -f %z "$work/s")" ] || { echo "BIND FAIL stripped size differs"; exit 1; }
# cmp -l prints 1-based offsets of every differing byte.
bad=$(cmp -l "$work/u" "$work/s" | awk -v lo="$ou" '{o=$1-1; if (o<lo || o>=lo+8) print o}' | head -3 || true)
n=$(cmp -l "$work/u" "$work/s" | wc -l | tr -d ' ' || true)
[ -z "$bad" ] || { echo "BIND FAIL bytes differ outside __LINKEDIT vmsize at offsets $bad"; exit 1; }
echo "BIND OK vmsize_offset=$ou differing_bytes=$n"
