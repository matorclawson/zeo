#!/bin/sh
# zeoconnect-ops SOW 6, part A: the WEB consumer's host half and local install. NOTHING IS DEPLOYED, no launchd job is loaded.
# Usage: sh part_a.sh <full 40-hex commit of the gold main head the release was built from>
# Runs on matormini as the operator (typed with !). The root SSH key is the operator-provided zeoconnect-hetzner key
# (the consumer's own restricted key is created here and used only for read-backs).
# Every step is idempotent and reads back. It stops at the first failure.
set -eu

COMMIT="${1:?usage: part_a.sh <full commit>}"
case "$COMMIT" in [0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f]*) ;; *) echo "not a commit" >&2; exit 2;; esac
[ "${#COMMIT}" -eq 40 ] || { echo "need the full 40-hex commit" >&2; exit 2; }

D="$HOME/.local/share/zeoconnect-consumer"
KH="$HOME/.ssh/known_hosts_zeoconnect"
ROOTKEY="$HOME/.ssh/id_ed25519_zeoconnect_hetzner"
CKEY="$HOME/.ssh/id_ed25519_zeoconnect_consumer"
V="$D/installed/.venv"
UV="$(command -v uv)"
HOST="$(awk '!/^#/ && NF {print $1; exit}' "$KH" | sed 's/^\[//; s/\].*$//; s/:.*$//')"
[ -n "$HOST" ] || { echo "no host in $KH" >&2; exit 2; }
ROOTSSH="ssh -i $ROOTKEY -o IdentitiesOnly=yes -o UserKnownHostsFile=$KH -o BatchMode=yes root@$HOST"

step() { printf '\n== %s\n' "$*"; }

step "A1/9 build the release into the feed (local, from gold main, hash-pinned)"
mkdir -p "$D/feed" "$D/logs" "$D/state"
[ -x "$V/bin/zeoconnect-web-consumer" ] || { echo "no installed consumer at $V (install from the previous release first)" >&2; exit 3; }
"$V/bin/zeoconnect-web-consumer" build --feed "$D/feed" --mirror "$D/mirror.git" --uv "$UV"
ENTRY=""
for e in "$D"/feed/*/; do
  c="$(python3 -c 'import json,sys;print(json.load(open(sys.argv[1]))["commit"])' "$e/release.json")"
  [ "$c" = "$COMMIT" ] && ENTRY="${e%/}"
done
[ -n "$ENTRY" ] || { echo "no feed entry for commit $COMMIT; gold main may have moved, rerun with the new head" >&2; exit 4; }
echo "feed entry: $(basename "$ENTRY")"
(cd "$ENTRY" && shasum -a 256 -c SHA256SUMS)

step "A2/9 install the released copy locally from that entry (hash-pinned requirements, then the wheel)"
WHEEL="$(ls "$ENTRY"/*.whl)"
"$V/bin/python" -m pip install --quiet --require-hashes -r "$ENTRY/requirements.txt"
"$V/bin/python" -m pip install --quiet --no-deps --force-reinstall "$WHEEL"
[ -f "$D/state/generation" ] || printf '1\n' > "$D/state/generation"
echo "generation: $(cat "$D/state/generation")"

step "A3/9 take the actuator and the ssh-gate from the same wheel, and print their sha256"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
python3 - "$WHEEL" "$TMP" <<'PY'
import sys, zipfile
wheel, out = sys.argv[1:3]
z = zipfile.ZipFile(wheel)
for name, dest in (("app/consumer/actuator.py", "web-actuator"), ("app/consumer/ssh_gate.py", "ssh-gate")):
    open(f"{out}/{dest}", "wb").write(z.read(name))
PY
ACT_SHA="$(shasum -a 256 "$TMP/web-actuator" | cut -d' ' -f1)"
GATE_SHA="$(shasum -a 256 "$TMP/ssh-gate" | cut -d' ' -f1)"
echo "actuator $ACT_SHA"
echo "ssh-gate $GATE_SHA"

step "A4/9 host: python3 is 3.14 or newer, then install the actuator and the generation file"
$ROOTSSH 'python3 -c "import sys; assert sys.version_info >= (3, 14), sys.version; print(\"python3\", sys.version.split()[0])"'
$ROOTSSH 'install -d -o root -g root -m 0755 /usr/local/libexec/zeoconnect && install -o root -g root -m 0755 /dev/stdin /usr/local/libexec/zeoconnect/web-actuator' < "$TMP/web-actuator"
$ROOTSSH 'test -e /etc/zeoconnect/web-consumer-generation || { printf "1\n" > /etc/zeoconnect/web-consumer-generation; chown root:root /etc/zeoconnect/web-consumer-generation; chmod 0644 /etc/zeoconnect/web-consumer-generation; }; stat -c "%U:%G %a %n" /etc/zeoconnect/web-consumer-generation; cat /etc/zeoconnect/web-consumer-generation'

step "A5/9 host: the ssh-gate"
$ROOTSSH 'install -o root -g root -m 0755 /dev/stdin /usr/local/libexec/zeoconnect/ssh-gate' < "$TMP/ssh-gate"

step "A6/9 the consumer's own key, restricted by the gate (the key is created here, never printed)"
[ -f "$CKEY" ] || ssh-keygen -q -t ed25519 -N '' -C 'zeoconnect-web-consumer' -f "$CKEY"
PUB="$(cut -d' ' -f1,2 "$CKEY.pub")"
LINE="command=\"/usr/local/libexec/zeoconnect/ssh-gate\",no-pty,no-port-forwarding,no-agent-forwarding,no-X11-forwarding $PUB zeoconnect-web-consumer"
printf '%s\n' "$LINE" | $ROOTSSH 'umask 077; mkdir -p /root/.ssh; read -r l; grep -qxF "$l" /root/.ssh/authorized_keys 2>/dev/null || printf "%s\n" "$l" >> /root/.ssh/authorized_keys; grep -c zeoconnect-web-consumer /root/.ssh/authorized_keys'

step "A7/9 the intake unit from the release commit (resolved release path), and the alert unit; reload systemd"
UNIT="$(git --git-dir="$D/mirror.git" show "$COMMIT:deploy/hetzner/zeoconnect-intake.service")"
printf '%s\n' "$UNIT" | grep -q 'readlink -f /srv/zeoconnect/current' || { echo "the release's intake unit has no resolved-path ExecStart" >&2; exit 5; }
printf '%s\n' "$UNIT" | $ROOTSSH 'cat > /etc/systemd/system/zeoconnect-intake.service.new && chmod 0644 /etc/systemd/system/zeoconnect-intake.service.new && mv /etc/systemd/system/zeoconnect-intake.service.new /etc/systemd/system/zeoconnect-intake.service'
$ROOTSSH 'cat > /etc/systemd/system/zeoconnect-alert@.service.new <<"EOF"
[Unit]
Description=ZEOconnect alert: unit %i failed

[Service]
Type=oneshot
ExecStart=/usr/bin/logger -p user.err -t zeoconnect-alert "unit %i failed"
EOF
chmod 0644 /etc/systemd/system/zeoconnect-alert@.service.new && mv /etc/systemd/system/zeoconnect-alert@.service.new /etc/systemd/system/zeoconnect-alert@.service && systemctl daemon-reload'

step "A8/9 read back: the actuator and gate are the wheel's, the restricted key can run only the gate's commands, units are as filed"
REMOTE_ACT="$($ROOTSSH 'sha256sum /usr/local/libexec/zeoconnect/web-actuator' | cut -d' ' -f1)"
REMOTE_GATE="$($ROOTSSH 'sha256sum /usr/local/libexec/zeoconnect/ssh-gate' | cut -d' ' -f1)"
[ "$REMOTE_ACT" = "$ACT_SHA" ] && echo "actuator on host matches the release" || { echo "ACTUATOR MISMATCH" >&2; exit 6; }
[ "$REMOTE_GATE" = "$GATE_SHA" ] && echo "ssh-gate on host matches the release" || { echo "GATE MISMATCH" >&2; exit 6; }
CSSH="ssh -i $CKEY -o IdentitiesOnly=yes -o UserKnownHostsFile=$KH -o BatchMode=yes root@$HOST"
GATED="$($CSSH 'sha256sum /usr/local/libexec/zeoconnect/web-actuator' | cut -d' ' -f1)"
[ "$GATED" = "$ACT_SHA" ] && echo "restricted key reaches the actuator's sha256 through the gate" || { echo "GATE PATH FAILED" >&2; exit 6; }
if $CSSH 'id' >/dev/null 2>&1; then echo "RESTRICTED KEY RAN A SHELL COMMAND" >&2; exit 6; else echo "restricted key is refused a shell command (good)"; fi
$CSSH '/usr/local/libexec/zeoconnect/web-actuator status'
$ROOTSSH 'systemctl cat zeoconnect-intake.service | grep -c "readlink -f /srv/zeoconnect/current"; systemctl cat "zeoconnect-alert@.service" | grep -c logger'

step "A9/9 one clean intake run on the installed unit"
$ROOTSSH 'systemctl start zeoconnect-intake.service; systemctl show zeoconnect-intake.service -p Result -p ExecMainStatus'
$ROOTSSH 'systemctl show zeoconnect-intake.service -p Result -p ExecMainStatus' | grep -qx 'Result=success' || { echo "INTAKE RUN NOT SUCCESS" >&2; exit 7; }

printf '\ndone. Part A installed. No launchd job is loaded and nothing was deployed. Next: part B, after the migration stack is applied and zeoconnect gives its go.\n'
