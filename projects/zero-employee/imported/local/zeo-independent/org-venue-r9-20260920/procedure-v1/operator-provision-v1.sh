#!/bin/bash
# Review-only operator block CI-R9-PROVISION-01. Never invoked by Codex.
set -Eeuo pipefail
umask 077
P=/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/procedure-v1
cd "$P"
test "$(pwd -P)" = "$P"
COLIMA=/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima
export PATH=/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin
export COLIMA_HOME=/Volumes/ZeoOrg20260920/runtime-ci/colima
RUN="$P/provision-readback-v1"
test ! -e "$RUN"
mkdir "$RUN"
trap 'rc=$?; printf "CI-R9-PROVISION-01 STOPPED exit=%s; preserve records; no automatic retry\n" "$rc" >&2' ERR
shasum -a 256 -c "$P/prepared.sha256"
printf '55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf  %s\n' "$COLIMA" | shasum -a 256 -c -
test "$(id -u)" = 501
test "$(uname -m)" = arm64
test "$(sysctl -n hw.memsize)" -ge 34359738368
test "$(df -Pk /Volumes/AIPEMedia1 | awk 'NR==2 {print $4}')" -ge 301989888
/usr/sbin/diskutil info -plist /Volumes/AIPEMedia1 > "$RUN/parent-volume.plist"
test "$(/usr/libexec/PlistBuddy -c 'Print :VolumeUUID' "$RUN/parent-volume.plist")" = 8A5FA18C-96EE-3D0E-85CB-26CEF0389E85
test ! -e /Volumes/AIPEMedia1/zeo-org-20260920
test ! -e /Volumes/ZeoOrg20260920
mkdir -m 700 /Volumes/AIPEMedia1/zeo-org-20260920
hdiutil create -size 128g -type SPARSEBUNDLE -fs APFS -volname ZeoOrg20260920 /Volumes/AIPEMedia1/zeo-org-20260920/venue.sparsebundle > "$RUN/create-volume.txt"
hdiutil attach -nobrowse /Volumes/AIPEMedia1/zeo-org-20260920/venue.sparsebundle > "$RUN/attach-volume.txt"
test -d /Volumes/ZeoOrg20260920
mkdir -m 700 /Volumes/ZeoOrg20260920/runtime-ci
mkdir -m 700 "$COLIMA_HOME"
mkdir -m 700 "$COLIMA_HOME/wp-linux-org"
cp "$P/colima.yaml" "$COLIMA_HOME/wp-linux-org/colima.yaml"
chmod 600 "$COLIMA_HOME/wp-linux-org/colima.yaml"
"$COLIMA" start --profile wp-linux-org --mount none --activate=false --ssh-agent=false > "$RUN/start.txt" 2>&1
"$COLIMA" ssh --profile wp-linux-org -- sh -c 'set -eu; test "$(hostname)" = colima-wp-linux-org; test -z "$(findmnt -rn -t virtiofs,9p,fuse.sshfs)"; test -z "${SSH_AUTH_SOCK:-}"; test -z "$(docker ps -q)"; test "$(id -u)" = 501; install -d -m 0700 /home/rodbot.guest/org-worker-20260920/bin'
printf '0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831  %s\n' "$P/../upstream-agent/woodpecker-agent" | shasum -a 256 -c -
"$COLIMA" ssh --profile wp-linux-org -- sh -c 'set -eu; f=/home/rodbot.guest/org-worker-20260920/bin/woodpecker-agent; test ! -e "$f"; umask 077; cat > "$f"; chmod 700 "$f"; echo "0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831  $f" | sha256sum -c -' < "$P/../upstream-agent/woodpecker-agent"
"$COLIMA" ssh --profile wp-linux-org -- sh -c 'set -eu; test ! -e /etc/systemd/system/zeo-woodpecker-agent.service; sudo tee /etc/systemd/system/zeo-woodpecker-agent.service >/dev/null; sudo chmod 644 /etc/systemd/system/zeo-woodpecker-agent.service; sudo systemctl daemon-reload; test "$(systemctl show zeo-woodpecker-agent.service -p MainPID --value)" = 0' < "$P/worker.service"
"$COLIMA" ssh --profile wp-linux-org -- sh -s < "$P/check-clock-v1.sh" > "$RUN/clock-before.txt"
"$COLIMA" ssh --profile wp-linux-org -- python3 - < "$P/clock-trace-900-v1.py" > "$RUN/clock-trace.jsonl"
python3 - "$RUN/clock-trace.jsonl" <<'TRACE'
import json,sys
rows=[json.loads(x) for x in open(sys.argv[1])]
a=[x for x in rows if x.get('kind')=='complete']
assert len(a)==1 and a[0]['elapsed_seconds']>=900
assert a[0]['realtime_regressions']==0 and a[0]['monotonic_regressions']==0
TRACE
"$COLIMA" ssh --profile wp-linux-org -- sh -s < "$P/check-clock-v1.sh" > "$RUN/clock-after.txt"
"$COLIMA" ssh --profile wp-linux-org -- sudo journalctl -u lima-guestagent --since '30 minutes ago' --no-pager > "$RUN/clock-journal.txt"
"$COLIMA" stop --profile wp-linux-org > "$RUN/stop-for-persistence.txt" 2>&1
"$COLIMA" start --profile wp-linux-org --mount none --activate=false --ssh-agent=false > "$RUN/restart.txt" 2>&1
"$COLIMA" ssh --profile wp-linux-org -- sh -s < "$P/check-clock-v1.sh" > "$RUN/clock-after-restart.txt"
"$COLIMA" ssh --profile wp-linux-org -- sh -c 'set -eu; test "$(systemctl show zeo-woodpecker-agent.service -p MainPID --value)" = 0; test -z "$(docker ps -q)"; test -z "$(findmnt -rn -t virtiofs,9p,fuse.sshfs)"; sha256sum /home/rodbot.guest/org-worker-20260920/bin/woodpecker-agent /etc/systemd/system/zeo-woodpecker-agent.service; df -Pk / /var/lib/docker; sudo cat /etc/ssh/ssh_host_ed25519_key.pub' > "$RUN/guest-public-pins.txt"
diskutil info -plist /Volumes/ZeoOrg20260920 > "$RUN/venue-volume.plist"
test ! -e "$COLIMA_HOME/.zeo-worker-admission-owner.json"
printf '%s\n' 'CI-R9-PROVISION-01 COMPLETE; new agent is not registered, no worker service started. STOP for agent readback and the next reviewed block.'
