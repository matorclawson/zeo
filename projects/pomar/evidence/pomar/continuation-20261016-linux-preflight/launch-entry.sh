#!/bin/bash
set -euo pipefail
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
cd /
[ "$(/usr/bin/id -u)" = 503 ] || exit 2
[ "$(/usr/bin/shasum -a 256 /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/continuation-20261016/preflight-5565/finite-entry.py | /usr/bin/awk '{print $1}')" = 70f2f1147e7041aa892afb821d720653f83bbec6ad97555f16035b3b06693787 ] || exit 2
exec /Library/Developer/CommandLineTools/usr/bin/python3 -u /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/continuation-20261016/preflight-5565/finite-entry.py
