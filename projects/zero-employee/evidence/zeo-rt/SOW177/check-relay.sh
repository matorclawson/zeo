#!/bin/bash
set -euo pipefail
base=/Users/rodbot/.local/share/zeo/messenger/bin
[ "$(/usr/bin/shasum -a256 "$base/zeo" | /usr/bin/awk '{print $1}')" = 6f4c7c74eda8b0f79593f221c7be0d42fa2b9ac97775092f0d0fadb96d636081 ]
[ "$(/usr/bin/shasum -a256 "$base/zmsg" | /usr/bin/awk '{print $1}')" = 081dc2b7d2f08179b70abfea1e2156035bc7dadd9d511ce2e94d1ce6e3eca8a1 ]
printf 'PASS: retained adjacent relay and original local CLI pins; no activation or removal.\n'
