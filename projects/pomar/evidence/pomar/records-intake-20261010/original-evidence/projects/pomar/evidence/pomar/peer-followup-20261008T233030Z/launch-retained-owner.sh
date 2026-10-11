#!/bin/bash
set -euo pipefail
umask 077
stage=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/peer-updates-20261008T233030Z
[ "$(id -u)" = 503 ] || exit 1
cd "$stage"
printf '%s\n' "$$" > retained-owner.pid
exec "$stage/pomar-agent-host-69ec212" -config "$stage/retained-host-config.json" >> "$stage/retained-owner.log" 2>&1
