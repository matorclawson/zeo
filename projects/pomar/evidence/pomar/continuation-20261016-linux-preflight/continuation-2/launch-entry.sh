#!/bin/bash
set -euo pipefail
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
cd /
[ "$(/usr/bin/id -u)" = 503 ] || exit 2
[ "$(/usr/bin/shasum -a 256 /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/continuation-20261016/preflight-5565/continuation-2/finite-entry.py | /usr/bin/awk '{print $1}')" = 369360f55c74e581ce3e6477488f46fee0a25a4602a2e0acb71a91718adb7673 ] || exit 2
exec /Library/Developer/CommandLineTools/usr/bin/python3 -u /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/continuation-20261016/preflight-5565/continuation-2/finite-entry.py
