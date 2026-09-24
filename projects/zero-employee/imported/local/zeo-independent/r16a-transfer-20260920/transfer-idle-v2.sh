#!/bin/bash
set -Eeuo pipefail
umask 077
P=/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920
C=/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima
IMAGE=sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562
DONOR=/Volumes/ZeoCI20260914/runtime-ci/colima
TARGET=/Volumes/ZeoOrg20260920/runtime-ci/colima
# No donor service, claim, file, container or credential mutation.
env COLIMA_HOME="$DONOR" "$C" ssh --profile wp-linux-canary -- sh -c 'test -z "$(docker ps -q)"'
env COLIMA_HOME="$DONOR" "$C" ssh --profile wp-linux-canary -- docker ps --format '{{.ID}} {{.Image}} {{.Names}} {{.Status}}' > "$P/donor-before.txt"
mkdir "$P/image-transfer-claim"
env COLIMA_HOME="$DONOR" "$C" ssh --profile wp-linux-canary -- docker image inspect "$IMAGE" > "$P/image-before.json"
env COLIMA_HOME="$DONOR" "$C" ssh --profile wp-linux-canary -- sh -c 'set -eu; test -z "$(docker ps -q)"; if command -v ionice >/dev/null 2>&1; then exec nice -n 19 ionice -c3 docker save sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562; else exec nice -n 19 docker save sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562; fi' > "$P/runtime-image.tar"
env COLIMA_HOME="$DONOR" "$C" ssh --profile wp-linux-canary -- docker ps --format '{{.ID}} {{.Image}} {{.Names}} {{.Status}}' > "$P/donor-after.txt"
shasum -a 256 "$P/runtime-image.tar" > "$P/image-archive.sha256"
env COLIMA_HOME="$TARGET" "$C" ssh --profile wp-linux-org -- sh -c 'set -eu; test "$(systemctl show zeo-woodpecker-agent.service -p MainPID --value)" = 0; test -z "$(docker ps -q)"; umask 077; set -C; cat > /home/rodbot.guest/org-worker-20260920/runtime-image.tar; sha256sum /home/rodbot.guest/org-worker-20260920/runtime-image.tar' < "$P/runtime-image.tar" > "$P/image-guest-before.sha256"
test "$(awk '{print $1}' "$P/image-archive.sha256")" = "$(awk '{print $1}' "$P/image-guest-before.sha256")"
env COLIMA_HOME="$TARGET" "$C" ssh --profile wp-linux-org -- docker load -i /home/rodbot.guest/org-worker-20260920/runtime-image.tar > "$P/image-load.txt"
env COLIMA_HOME="$TARGET" "$C" ssh --profile wp-linux-org -- sha256sum /home/rodbot.guest/org-worker-20260920/runtime-image.tar > "$P/image-guest-after.sha256"
test "$(awk '{print $1}' "$P/image-archive.sha256")" = "$(awk '{print $1}' "$P/image-guest-after.sha256")"
env COLIMA_HOME="$TARGET" "$C" ssh --profile wp-linux-org -- docker image inspect "$IMAGE" > "$P/image-after.json"
python3 - "$P" <<'CHECK'
import json,sys
from pathlib import Path
p=Path(sys.argv[1]);a=json.loads((p/'image-before.json').read_text());b=json.loads((p/'image-after.json').read_text())
assert len(a)==len(b)==1 and a[0]['Id']==b[0]['Id']
print('Image ID preserved:',b[0]['Id'])
CHECK
