#!/bin/bash
set -euo pipefail
umask 077
root=/Volumes/AIPEMedia1/code/zeo-recovery-20261003/distributed-hosts-20261011/receipt-cancellation-prepared-v1
opts=(-o BatchMode=yes -o StrictHostKeyChecking=yes -o ForwardAgent=no -o ConnectTimeout=10 -o UserKnownHostsFile=/Volumes/AIPEMedia1/code/zeo-recovery-20261003/eng-uk/remote-native-delegate-20261005/delegate-known-hosts)
set +e
ssh "${opts[@]}" zeobuild@100.125.183.112 'test "$(/usr/bin/shasum -a256 /Users/Shared/zeo-host-lock-handoff-20261008-9c21b2f3/dt-host-lock.mjs | /usr/bin/awk "{print \$1}")" = 9c21b2f3e3afbe9fa91d7e5aa6ef293a6e6eb644611ee0dee551c9ca06f7559b && test "$(/usr/bin/shasum -a256 /Users/Shared/zeo-host-lock-handoff-20261008-9c21b2f3/node | /usr/bin/awk "{print \$1}")" = 27db838bb204ef7c21df2931f5656e4c8fb32e6e947f363a402b49714d32b5b1 && test "$(/usr/bin/shasum -a256 /Users/zeobuild/zeo-rt-recovery-20261005/receipt-cancellation-control-20261011-v1/verify.sh | /usr/bin/awk "{print \$1}")" = c5ed880e6e9d78ff4b56bca3d586ecfd1e9fc557826526f2e6c1c2a7905a1471 && /Users/Shared/zeo-host-lock-handoff-20261008-9c21b2f3/node /Users/Shared/zeo-host-lock-handoff-20261008-9c21b2f3/dt-host-lock.mjs --job=zeo-rt-receipt-cancellation-control-20261011-v1 --admit-load=0.67 --admit-wait-min=10 -- /bin/bash /Users/zeobuild/zeo-rt-recovery-20261005/receipt-cancellation-control-20261011-v1/verify.sh' > "$root/host-lock.log" 2>&1
rc=$?
set -e
printf '%s\n' "$rc" > "$root/wrapper.exit"
printf 'RECEIPT_CONTROL_WRAPPER_EXIT=%s\n' "$rc"
exit "$rc"
