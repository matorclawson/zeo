#!/bin/bash
set -euo pipefail
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
cd /
[ "$(/usr/bin/id -u)" = 503 ] || exit 2
[ "$(/usr/bin/shasum -a 256 /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/continuation-20261016/preflight-5565/continuation-4/finite-entry.py | /usr/bin/awk '{print $1}')" = ee54f56a812429a9a604baa7e1331f10cf3758784be47686c3854c33b4a85c0c ] || exit 2
exec /Library/Developer/CommandLineTools/usr/bin/python3 -u /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/continuation-20261016/preflight-5565/continuation-4/finite-entry.py
