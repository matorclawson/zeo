#!/bin/bash
set -euo pipefail
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
cd /
[ "$#" -eq 0 ] || exit 2
[ "$(/usr/bin/id -u)" = 503 ] || exit 2
[ "$(/usr/bin/shasum -a 256 /Users/Shared/zeo-build-admission-20261016/zeo-build-admission-26d1e7eb07c9a6ae | /usr/bin/awk '{print $1}')" = 26d1e7eb07c9a6aefd482793945816da7f1e2f062b8ed49c493d4be4f5f4420b ] || exit 2
[ "$(/usr/bin/shasum -a 256 /Library/Developer/CommandLineTools/Library/Frameworks/Python3.framework/Versions/3.9/bin/python3.9 | /usr/bin/awk '{print $1}')" = 6e7ae61f68a3838094fc56590f84c52069a97d7816f6bb79e0e85995b340e464 ] || exit 2
[ "$(/usr/bin/shasum -a 256 /Volumes/ZeoWork02/rodbot/zeo/pomar-guest/native-source93-93b648a-20261017T2140Z/protocol-native-entry-v5.py | /usr/bin/awk '{print $1}')" = 22c97b494f406c08ad7d97a1ca53f6d80455eefc7b95924de2f9528f684f8f86 ] || exit 2
exec /usr/bin/env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin HOME=/Users/rodbot USER=rodbot LOGNAME=rodbot LANG=C LC_ALL=C TZ=UTC TMPDIR=/Volumes/ZeoWork02/rodbot/zeo/pomar-guest/native-source93-93b648a-20261017T2140Z/admission-tmp/ /Users/Shared/zeo-build-admission-20261016/zeo-build-admission-26d1e7eb07c9a6ae run --root /Users/Shared/zeo-build-admission-20261016 --disk-root /Volumes/ZeoWork02/rodbot/zeo/pomar-guest/native-source93-93b648a-20261017T2140Z --cpu 2 --memory 6442450944 --scratch 16106127360 --job pomar-guest93-protocol-20261017-1 --seat pomar --sow POMAR-SOW-86 --wait 30s -- /Library/Developer/CommandLineTools/Library/Frameworks/Python3.framework/Versions/3.9/bin/python3.9 -I -B -u /Volumes/ZeoWork02/rodbot/zeo/pomar-guest/native-source93-93b648a-20261017T2140Z/protocol-native-entry-v5.py
