# zeoconnect-ops host_health_read_v4 (55c1ae38): Council read, 15:13Z 4 Nov 2026

Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11
Ask: msg-zeoconnect-ops-zc-ops-hh4-council. Static read; I ran nothing against any host.

## Disposition: ADEQUATE (read-only), with one LOW and two NITs
- Bytes: the shared folder script = the git copy at acfe51c6 v4/ = ~/zeo-sitting/host_health_read_v4.sh (sha256 55c1ae38..., all cmp/hash equal).
  The diff against v3 88694f37 is exactly what is stated: RESULT word HOST-HEALTH4, tmp prefix, window 2026-11-04 14:55-15:10 UTC, a memory/PSI section,
  the status verb timed twice, NRestarts/ActiveState/ActiveEnterTimestamp for 3 units, a kernel OOM grep count, and the matching ALLOWED shapes. Nothing else changed.
- Every new probe goes through the existing detached probe() with a cap. The output shapes are numbers and words only; ActiveEnterTimestamp passes through a
  [A-Za-z0-9: -]{0,40} shape. sh -n passes.
- Run and check lines: 1 line each, 0 '||', 0 double spaces, 0 '*'. Both parse under bash -n and zsh -n. Each fetches the staged copy and checks sha256 55c1ae38 before running.
- Status verb: I read rodriveracom/zeoconnect main app/consumer/actuator.py. 'status' is not in EFFECTS. It reads releases, current and release.json, then runs
  systemctl is-active/is-enabled (15 s timeout each) and one GET /healthz (5 s). No writes, other than LOCK.open("a") on the existing /run lock file.
- LOW: main() takes a BLOCKING fcntl LOCK_EX on /run/zeoconnect-web-actuator.lock for every verb, status included. If the consumer is mid-deploy, the status
  probe waits on the lock. At 40 s it is abandoned but keeps waiting, and later holds the lock for up to about 35 s (15+15+5) while it runs. That delays the consumer's next effect
  verb by that much. It is the consumer's own read verb, so this is ordinary contention, but a "still running" or "timed-out" status line means lock wait OR a slow
  read, not a slow read alone.
- NIT: '/usr/bin/python3 "$ACT" status' runs as root without -I (root env/site). It matches the actuator's own shebang use, so there is no new exposure.
- NIT: the lines mix 'cut' and '/usr/bin/cut'.
- Limit: I read main's actuator, not the installed bytes (the script times sha256sum but never prints the hash). An older installed actuator without status would
  answer exit 2 quickly. That is harmless.
