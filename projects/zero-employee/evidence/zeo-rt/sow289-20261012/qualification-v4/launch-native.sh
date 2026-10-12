#!/bin/bash
set -euo pipefail
umask 077
root=/Volumes/AIPEMedia1/code/zeo-recovery-20261003/durable-continuation-20261012/ruleset-fixture-qualification-v4
opts=(-o BatchMode=yes -o StrictHostKeyChecking=yes -o ForwardAgent=no -o ConnectTimeout=10 -o UserKnownHostsFile=/Volumes/AIPEMedia1/code/zeo-recovery-20261003/eng-uk/remote-native-delegate-20261005/delegate-known-hosts)
set +e
ssh "${opts[@]}" zeobuild@100.125.183.112 'test "$(/usr/bin/shasum -a 256 /Users/Shared/zeo-host-lock-handoff-20261008-9c21b2f3/dt-host-lock.mjs | /usr/bin/cut -d " " -f1)" = 9c21b2f3e3afbe9fa91d7e5aa6ef293a6e6eb644611ee0dee551c9ca06f7559b && /Users/Shared/zeo-host-lock-handoff-20261008-9c21b2f3/node /Users/Shared/zeo-host-lock-handoff-20261008-9c21b2f3/dt-host-lock.mjs --job=zeo-rt-ruleset-operator-fixtures-20261012-v4 --admit-load=0.67 --admit-wait-min=10 -- /bin/bash /Users/zeobuild/zeo-rt-recovery-20261005/ruleset-operator-fixtures-20261012-v4/verify.sh' > "$root/native-queue.log" 2>&1
rc=$?
set -e
printf '%s\n' "$rc" > "$root/native-wrapper.exit"
printf 'RULESET_FIXTURE_WRAPPER_EXIT=%s\n' "$rc"
exit "$rc"
