#!/bin/sh
# Operator-owned maintenance only; stdin is this reviewed script.
set -eu
test "$(id -u)" = 0
test "$(hostname)" = colima-zeoci
printf '%s\n' \
  '446c7fac4681b02c325a5220dccb5be328415493feb0cc498e682a554c2991c6  /etc/systemd/system/lima-guestagent.service' \
  '16493f24b39a0e647bebf3deab33962e7ef21b5677da51f3d73d9fb6278c1041  /usr/local/bin/lima-guestagent' | sha256sum -c -
test -z "$(systemctl show lima-guestagent -p DropInPaths --value)"
systemctl is-active --quiet docker
systemctl is-active --quiet systemd-timesyncd
systemctl is-active --quiet lima-guestagent
test -z "$(docker ps -q)"
active=$(ps -eo comm= | awk '$1 ~ /^(woodpecker|woodpecker-cli|go|make|compile|link)$/ {print}')
test -z "$active"
target=/etc/systemd/system/lima-guestagent.service.d/90-zeo-clock-custody.conf
test ! -e "$target"
test ! -L "$target"
test ! -L /etc/systemd/system/lima-guestagent.service.d
install -d -m 0755 /etc/systemd/system/lima-guestagent.service.d
umask 022
(set -C; printf '[Service]\nCapabilityBoundingSet=~CAP_SYS_TIME\n' > "$target")
chmod 0644 "$target"
systemctl daemon-reload
timeout 30 systemctl restart lima-guestagent
systemctl is-active --quiet lima-guestagent
systemctl is-active --quiet systemd-timesyncd
caps=$(systemctl show lima-guestagent -p CapabilityBoundingSet --value)
case " $caps " in *' cap_sys_time '*) echo 'Clock capability still present' >&2; exit 1;; esac
pid=$(systemctl show lima-guestagent -p MainPID --value)
python3 - "$pid" <<'CHECK_CAPABILITIES'
import pathlib,sys
pid=int(sys.argv[1]); assert pid>0
fields=dict(line.split(':',1) for line in pathlib.Path(f'/proc/{pid}/status').read_text().splitlines() if ':' in line)
for field in ('CapEff','CapPrm','CapBnd'):
    assert not (int(fields[field].strip(),16) & (1<<25)), field
print('Guest-agent CAP_SYS_TIME absent from effective, permitted and bounding sets')
CHECK_CAPABILITIES
systemctl show lima-guestagent -p ActiveState -p MainPID -p DropInPaths -p CapabilityBoundingSet
echo 'CLOCK_CHANGE_APPLIED; stability is not yet established'
