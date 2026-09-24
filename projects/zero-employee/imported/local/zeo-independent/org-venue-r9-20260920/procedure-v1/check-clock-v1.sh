#!/bin/sh
set -eu
test "$(hostname)" = colima-wp-linux-org
systemctl is-active --quiet lima-guestagent
systemctl is-active --quiet systemd-timesyncd
test "$(cat /etc/systemd/system/lima-guestagent.service.d/90-zeo-clock-custody.conf)" = "$(printf '[Service]\nCapabilityBoundingSet=~CAP_SYS_TIME')"
test "$(systemctl show lima-guestagent -p DropInPaths --value)" = /etc/systemd/system/lima-guestagent.service.d/90-zeo-clock-custody.conf
caps=$(systemctl show lima-guestagent -p CapabilityBoundingSet --value)
case " $caps " in *' cap_sys_time '*) exit 1;; esac
pid=$(systemctl show lima-guestagent -p MainPID --value)
python3 - "$pid" <<'CAP_CHECK'
import pathlib,sys
pid=int(sys.argv[1]); assert pid>0
fields=dict(line.split(':',1) for line in pathlib.Path(f'/proc/{pid}/status').read_text().splitlines() if ':' in line)
for name in ('CapEff','CapPrm','CapBnd'):
    assert not int(fields[name].strip(),16)&(1<<25), name
print('Clock-setting capability remains absent from lima-guestagent')
CAP_CHECK
test "$(timedatectl show -p NTPSynchronized --value)" = yes
timedatectl timesync-status
