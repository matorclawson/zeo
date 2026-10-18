#!/bin/bash
set -euo pipefail
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
cd /
[ "$(/usr/bin/id -u)" = 503 ] || exit 2
[ "$(/usr/bin/shasum -a 256 /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/continuation-20261016/preflight-5565/continuation-3/finite-entry.py | /usr/bin/awk '{print $1}')" = 1301f8119e2351b9989d4a9a50981b1bc47a72deddcfad89b261d78fda0d53bc ] || exit 2
exec /Library/Developer/CommandLineTools/usr/bin/python3 -u /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/continuation-20261016/preflight-5565/continuation-3/finite-entry.py
