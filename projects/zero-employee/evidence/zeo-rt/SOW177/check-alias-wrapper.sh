#!/bin/bash
set -euo pipefail
base=/Users/rodbot/.local/share/zeo/messenger/bin
[ "$(/usr/bin/readlink /Users/rodbot/.local/bin/zmail)" = "$base/zmail-notify-recovery-20261011" ]
[ "$(/usr/bin/shasum -a256 "$base/zmail-notify-recovery-20261011" | /usr/bin/awk '{print $1}')" = 1f1c7d010a4792a902f474c9fb1a4f7f4fa0e4703d139540cc62a75221a64e2b ]
[ "$(/usr/bin/shasum -a256 "$base/zmsg-remote" | /usr/bin/awk '{print $1}')" = a121106a3738fbb4aac1e3d3d023538dd475bc848c2ab4c4c3dbd0660b8d7c68 ]
printf 'PASS: zmail alias, recovery wrapper and its network client pin; delivery unproved.\n'
