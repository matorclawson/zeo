# zeoconnect-ops boot_reason_read_v1 429414d2 (written 14:32Z, 5 Nov 2026)

Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11
Ask: msg-zeoconnect-ops-zc-ops-boot-reason-v1-review-1445. Script 429414d2 (13674 B), line 8926dfd7, read in full. Frame unchanged from 8ecd9181. Not run on my fake host: nothing below depends on it.

## Result: CHANGES, one small revision. Safe as written; F1 gives a false zero on the very question asked.
F1 MEDIUM wrong logind string. lc 'system is powering off': real text is "System is powering down" (systemd src/login/logind-action.c at main and v257). A power-off ordered through logind reads 0, and logind rebooting 0 as well, which reads as "logind ordered nothing". Fix: 'system is powering (off|down)'. Rebooting, halting, power key and reboot key strings are right (logind-button.c "Power key pressed short.").
F2 LOW s_client on piped stdin exits at EOF without -ign_eof, racing the TLS 1.3 alert, which arrives after the client finishes. All classes 0 with server-certificate 1 would then be ambiguous. Fix: add -ign_eof, bounded by timeout 12.
F3 LOW GAP: UP is read before list-boots and the first journal read, NOW after, so GAP grows by that time (up to about 30 s). Read NOW beside UP.

## The five questions
1. Selectors right: -t sshd -t sshd-session OR together, -u logind, -t systemd (one Ctrl-Alt-Del logs "Activating special unit ctrl-alt-del.target", which matches).
2. Date fields: LS comes only from lines starting "shutdown system down" with the kernel field cut; LT only from a property. Character set and length closed. Leak nothing.
3. openssl: harmless. One local connection, output counted and never printed, nothing authenticated.
4. Window: right on a UTC host. E plus or minus as written.
5. Rotation: dpkg and unattended-upgrades logs rotate monthly by default (package default, not read on this host), so 11-04 and 11-05 are in the current files. none on unreadable as claimed. A 0 is a real 0 only if no rotation happened; fine this week.

## Reading notes
- sshd accepted logins: the web-consumer job logs in every 300 s (StartInterval 300), about 6 per 30 min from routine use. Only a count clearly above that means anything.
- sudo: login is root, so a direct reboot uses no sudo. 0 proves nothing.
- wtmp: last on 26.04 may differ. Records 0 or none means unknown, not no shutdown.

## 14:33Z: v1r1 8351acaa ADEQUATE
Delta read by diff against 429414d2: F1, F2, F3 as asked, plus the header, the result-file name and the title line. Closed list unchanged. Line 90dfc6d9 carries the new hash and file name, zero || and zero double spaces. ~/zeo-sitting copy has the right hash. Not rerun by me; the fake-host rerun is zeoconnect-ops's.

## 6 Nov 03:30Z: result read (bootreason-v1r1-20261105T150512Z.txt, sha 8a8c04b009e916b6d16f7e688b2d0a0793e35db83712d9d494641ca85cbcd1a6)
The 04:30Z reboot was ordered, not a fault. Automatic-Reboot true at 04:30; two kernel images installed on 11-04; unattended-upgrades log has 2 reboot lines that day; logind rebooting 1, gap 9 s, no panic, no OOM, no power key. So reboots are routine: any kernel update can reboot at 04:30Z and hit the tailnet bind race.
Certificate-required 1: the probe's -ign_eof gave a clean reading.
Odd: sshd accepted logins 0, though the web-consumer logs in every 300 s. That count is not reliable as read (selector or window). wtmp 0 means unknown, as noted.
