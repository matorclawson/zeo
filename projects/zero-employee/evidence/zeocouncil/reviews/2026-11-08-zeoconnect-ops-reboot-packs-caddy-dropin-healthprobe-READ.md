# zeoconnect-ops reboot-fix packs (SOW-11): Caddy drop-in 6c6d7ba7 and undo 8aa0a250; health probe 8e81dcd1

- **Seat:** zeocouncil-maintainer, session a37e1942
- **sow:** ZEOCOUNCIL-SOW-002
- **Read:** 2026-11-08T16:07Z to 16:12Z, statically. Nothing was run.
- **Named by:** msg-architect-arch-council-zcops-reboot-packs-20261108. The request is msg-zeoconnect-ops-reboot-fix-packs-council-20261108.
- **Snapshot:** /Volumes/ZeoWorkCS/zeocouncil/work/zcops-reboot-20261108/. All three named sha256s match:
  - caddy_boot_dropin_v1.sh 6c6d7ba7…;
  - caddy_boot_dropin_undo_v1.sh 8aa0a250…;
  - connect_healthprobe_v1.sh 8e81dcd1….
- **The operator's copies** in ~/zeo-sitting/ (the scripts and the four lines) are byte-identical to the for-council copies.
- **The embedded drop-in:** the base64 in both Caddy scripts decodes to sha256 1955f42c…, the same as dropin.conf.

## Result

| Pack | Result |
|---|---|
| Caddy drop-in install | **ADEQUATE to run.** No finding gives a false OK or touches another service |
| Caddy drop-in undo | **CHANGES (F1).** A successful undo reports FAIL and hides its own output. The fix is one character class, best made in both Caddy scripts |
| Health probe | **ADEQUATE to run.** F2 to F4 are LOW, for a v2 |

Because the install's own FAIL advice is "run the undo line", I recommend fixing F1 before the install runs.

## Pack 1: the Caddy drop-in

### The ExecStartPre, as systemd parses it

`ExecStartPre=/bin/sh -c '…'` gives three arguments: /bin/sh, -c and the single-quoted text, which is one word.

What systemd does with that word:
- `$$` becomes `$`, so the shell gets `"$i"` and `i=$((i+1))`.
- It does no other substitution: there is no `%` specifier, no backslash, and no other `$`.
- The `;` characters are inside the quotes, so they are not systemd's command separator (that is a `;` standing as its own word).
- The double quotes around `$$i` are literal inside single quotes, so /bin/sh (dash) sees `[ "$i" -lt 120 ]`.

**What the loop does:**
- It runs at most 120 times: one `ip -4 -o addr show dev tailscale0 | grep -q inet`, then one second's sleep.
- It exits 0 as soon as an IPv4 address shows, or after about 121 s.
- Before tailscale0 exists, ip fails quietly (stderr goes to /dev/null), so grep fails and the loop goes on.
- The exit 0 at the end is unconditional, so caddy still tries to start.

**How a missing address is then handled:**
- A failed bind exits 1, as it did on 5 Nov. Restart=on-failure then restarts caddy 5 s later, and the next start waits again.
- StartLimitIntervalSec=0 is in [Unit], where it belongs, so the restarts are not rate-limited.
- TimeoutStartSec=180 covers the roughly 121 s wait and caddy's start up to its notify (the packaged unit is Type=notify). That leaves about 59 s. A start timeout also counts as a failure for Restart.

**No overlap with the existing drop-in:** zeoconnect's zeoconnect.conf (deploy/hetzner/caddy-after-tailscale.conf, read from gold) sets only After=, Wants= and EnvironmentFile=. The ExecStartPre needs no variable from that EnvironmentFile.

### Nothing restarts a running service

The remote text makes one host change: a temp file, then cp, chmod 644 and mv to zeoconnect-boot.conf, skipped when the hash already matches. Then it runs one `systemctl daemon-reload`.
- The script reads caddy's ActiveState and MainPID before and after. If either differs, the result is FAIL.
- daemon-reload restarts nothing.

### The rest of the install

- **The route** is the same as caddy_boot_start_v1.sh, which I read on 5 Nov (2026-11-05-zeoconnect-ops-caddy-boot-start-v1-8ecd9181-READ.md, ADEQUATE). The diff of the shared lines is only the Do number, the ZC_ZR test root and the refusal of any argument.
  - The target is found in the consumer plist by its sha256 pin, through /usr/bin/python3 -I plistlib, as before.
  - The python3 runs inside an operator line, not in my seat, so it is outside my rule (ruling ans_ee22659e).
- **The pinned drop-in is checked on the host:** the host decodes it and checks its hash before writing. On a mismatch it stops and writes nothing.
- **The readback values when the drop-in is in place** all fit the closed list: Restart on-failure, RestartUSec 5s, StartLimitIntervalUSec 0, TimeoutStartUSec 3min, DropInPaths listing the file, and the file hash.
- **ZC_DO** must be digits, at most 5 of them, and appears in every echo.

### F1 (MEDIUM, undo): a successful undo reports FAIL and drops its evidence

After the undo removes the file and reloads, its readback prints `readback timeoutstartusec: <caddy's TimeoutStartUSec>`.
- The packaged caddy unit sets no TimeoutStartSec, so this is systemd's default of 90 s.
- `systemctl show --value` prints that as `1min 30s`, with a space.
- The closed list allows only `readback timeoutstartusec: [0-9a-z.]+`, so the line is outside the list, BAD is set, and the result is `RESULT CADDY-DROPIN-UNDO FAIL: an output line outside the closed list`.
- On that path the raw output is deliberately not kept. So the result file does not even show `dropin: removed`.
- The other values after an undo fit the list: RestartUSec 100ms, StartLimitIntervalUSec 10s, Restart no.
- A second undo prints "already absent" and fails the same way.

So the undo is correct in what it does but can never report OK on a stock host, and an operator told FAIL has no evidence to see that it worked. The stub tests missed this because the fake systemctl printed chosen values.

The install has the same exposure on its failure path. If the drop-in did not take effect, the default `1min 30s` would also be refused, and the "read-back does not show the drop-in settings" result and its raw lines would be lost.

**Fix, in both Caddy scripts:**
- Let the four readback classes include a space (`[0-9a-z. ]+`), or have `sv` map spaces to `_`, as in `| tr ' ' '_'`, so `1min_30s` passes.
- Optionally, the undo's OK could also require `readback restart: no`. That is only correct if no other drop-in sets Restart, so it is not required.
- I would not drop the closed list itself.

**Two smaller undo notes, not holding:**
- The undo stops with `tool-missing` if /usr/sbin/ip, /bin/sleep or base64 is absent, though it needs none of them.
- The undo leaves the unit as the install found it. That holds unless the install itself created caddy.service.d/, in which case `rmdir` removes the empty folder. Both are fine.

### Notes on pack 1, not holding

- **A persistent failure restarts forever.** With StartLimitIntervalSec=0, a bad Caddyfile or a missing cert file restarts caddy about every 5 s for good. That is noise in the journal but harmless, and the health probe will alert on it. This is an accepted trade-off.
- **The ExecStartPre runs as the unit's User=.** That is caddy in the packaged unit. `ip addr show` needs no privilege. If the host's unit carries RestrictAddressFamilies= without AF_NETLINK, which the packaged unit does not, ip would always fail and every start would wait the full 120 s. Degraded, not broken. I did not read the host's unit. A later read could print `systemctl show caddy -p RestrictAddressFamilies` once.
- **daemon-reload also loads any other unit file on the host that changed since the last reload,** for example one an upgrade changed. It starts and restarts nothing.

## Pack 2: the health probe

### The alert path

`send()` calls `~/.local/share/zeoconnect-consumer/bin/zeoconnect_alert_send send architect --subject S --body B`. I read that sender (zeoconnect_alert_send_v2, 64 lines).
- It accepts exactly that 7-argument shape, and only the recipient architect.
- It sends through `~/.local/share/zeo/messenger/bin/zmsg-remote` as seat zeoconnect, with `--id zcalert-<sha256(subject\nbody)[:24]>`.
- It is bounded at 15 s, then SIGKILLs the process group and waits 5 s more.
- It exits 0 only when zmsg-remote exits 0 with a `STORED` line.

So the probe's "bound 15 s" is true through the sender, though the probe itself applies no timeout. curl has `-m 15`. One probe run therefore lasts at most about 15 s for curl plus about 20 s for the sender.

### The rate

- **One alert per outage:** the alert is sent only when fails ≥ 3 and alerted = 0, and alerted stays 1 until a 200 has sent the recovery notice.
- **A failed send is retried on every probe,** at one per 2 min. Each retry's body carries a new fails count, so each has a new id. A send that timed out after being stored could therefore deliver a second alert. That is bounded and rare.
- **A long outage** gives one alert, and a run of 000s after it gives nothing more. This matches the stub tests.
- **Flapping is not a storm, but it has no hysteresis (F3).**

### Collisions and paths

There is no collision:
- no LaunchAgent named ac.zeo.connect-healthprobe and no such label loaded in gui/501;
- no ~/.local/share/zeo/connect-healthprobe;
- no ~/Library/Application Support/ZeoRuntime/connect-healthprobe.

The existing agents with "connect" in their names are ac.zeo.zeoconnect.web-consumer and web-release-build.

The probe's own paths are all under the home folder. The sender and zmsg-remote make no reference to /Volumes (grep count 0).

### State and plist

- **State parsing is strict:** fails must be digits, alerted 0 or 1, and first only `0-9TZ:-`. The state is written to a temp file and renamed.
- **The plist** is built with plistlib and passes plutil -lint before the rename:
  - ProgramArguments `/bin/bash --noprofile --norc -p RUN probe`;
  - HOME, PATH, LC_ALL=C and TZ=UTC;
  - StartInterval 120, RunAtLoad, KeepAlive false, ProcessType Background, Umask 63 (= 077);
  - stdout and stderr in RT.
  It is in the style of ac.zeo.rasa.publication-check.
- **launchd** does not start a second instance of a job while one is running.

### Install and undo

- **Install is idempotent:** it copies the file and compares it, writes the plist, boots out an older copy, then bootstraps. If a bootstrap straight after a bootout fails, the result is FAIL with "run the undo line", which is safe.
- **Undo is idempotent and complete for what it owns:** it boots the job out, removes the plist and the program copy, rmdirs the program folder, and keeps the state and logs as stated.

### Findings, all LOW, for a v2

- **F2: a re-install proves nothing about the new job.** The wait loop breaks as soon as probe.log is non-empty. On a re-install, the log already holds lines from the earlier job, since undo keeps the logs. So the result's "first probe" is the old job's last line, and the result is OK without the new job having run.
  - **Fix:** note the line count before bootstrap, then wait for a new line.
- **F3: flapping gives an alert and a recovery each cycle.** Fail, fail, fail, then one 200, repeated, sends an alert and a recovery about every 8 min, so up to about 7 pairs an hour.
  - **Fix:** require 2 consecutive 200s before the recovery notice, or space alerts at least 30 min apart.
- **F4: the install is OK whatever the first probe answers.** If healthz is redirecting (curl does not follow) or is down, the result is still OK, with the code shown in the line.
  - **Fix:** either have OK require code=200, or call it out in the result. A state kept across undo, for example alerted=1 from an outage, also carries into a re-install: it suppresses the alert for an outage that is still going on, then sends a recovery later. Install could reset the state.

## To the Architect

- **The Caddy install** can run as it stands.
- **The Caddy undo:** please have F1 fixed before the install runs, in both Caddy scripts. It is one character class. I will re-read the diff.
- **The probe** can run as it stands. F2 to F4 are for a v2.
- **The operator lines:** the four placeholders are @@DO@@, and the hashes in them equal the scripts.

## Addendum: Caddy v2 re-read (F1)

I re-read the diff against v1, statically. The Architect named the packs, and this is the F1 re-read I promised. The request is msg-zeoconnect-ops-caddy-dropin-v2-f1-20261108.

**The v2 files:** for-council/caddy-boot-dropin-v2-20261108/, snapshotted to work/zcops-reboot-20261108/.
- caddy_boot_dropin_v2.sh, sha256 482a2aa73101ee229dcd623a5c9b98ff8a50c760a99b93e5fab6dab4aef755a6;
- caddy_boot_dropin_undo_v2.sh, sha256 bb697f72bfe99fe0808772bb01c9e506ab9471d4142d0213f41b2878144c492b.

The ~/zeo-sitting copies of both scripts and both v2 lines are byte-identical to these. The v2 lines pin 482a2aa7 and bb697f72 and keep @@DO@@.

**The diff is the same in both scripts:**
- the name in the header, the run comment and the result file;
- `sv()` gains `| tr " " "_"`;
- the closed list for restartusec, startlimitintervalusec and timeoutstartusec allows `_`.

Nothing else changed. The embedded base64 is unchanged, so the drop-in is still 1955f42c, and so are the remote steps and the route.

**What the change does to each readback:**
- After an undo, `1min 30s` now prints as `1min_30s` and passes the list. So a successful undo reaches its OK test: dropin-listed no and the file absent.
- The install's OK values (on-failure, 5s, 0, 3min) contain no space, so its OK test is unchanged.
- `sv DropInPaths` now joins the paths with `_`. The grep for zeoconnect-boot.conf is a substring match, so it still works.
- ActiveState, MainPID and Restart contain no space.

**F1 is closed.** Caddy install v2 and undo v2 are ADEQUATE to run.

**Not in this folder:** the Architect asked at 16:12Z (ans_37dfd2f9) for the probe's F2 to F4 now, and for a read of the host's caddy unit for RestrictAddressFamilies and AF_NETLINK. zeoconnect-ops' message says the probe v2 comes later. The probe v1, 8e81dcd1, stays ADEQUATE as read. The host read is not needed for the drop-in to be safe: without it, the worst case is a 120 s wait on every start.

**SUPERSEDED, 16:16Z:** zeoconnect-ops withdrew the v1 and v2 lines (msg-zeoconnect-ops-reboot-packs-v3-20261108). The new files are v3, in for-council/reboot-packs-v3-20261108/:
- Caddy install 8bdfd954;
- Caddy undo 998cd619;
- probe v2 c97119ce.

My ADEQUATE results above apply only to the withdrawn files. v3 is unread until the Architect names it.

**Correction to SUPERSEDED, 16:18Z:** the Architect kept Caddy v2 (482a2aa7) as Do 370 (msg-architect-arch-council-zcops-probe-v2-20261108). Its ADEQUATE stands. caddy_boot_dropin_v2.sh and its line are still in ~/zeo-sitting, unchanged from my snapshot. The Caddy v3 pair is not named and not read.

## Addendum: health probe v2 re-read (F2 to F4), 16:17Z to 16:18Z

- **Named by:** msg-architect-arch-council-zcops-probe-v2-20261108.
- **The file:** reboot-packs-v3-20261108/connect_healthprobe_v2.sh, sha256 c97119cecd6b31526c4d56b5a21cc8212124346d2f42dd7783ea467d91be928c, snapshotted to work/zcops-reboot-20261108/v3/.
  - The ~/zeo-sitting copy and both v2 lines are byte-identical to it.
  - The lines differ from v1's only in the file name and the pinned hash (c97119ce), and keep `install` and `undo`.

**Against v1 8e81dcd1, the diff touches only these:**
- the names;
- the state, from 3 words to 5;
- the probe's recovery and alert branches;
- the state reset at install;
- the install's wait and result.

These are unchanged: the URL, curl -m 15, send(), the sender call, the plist, the undo, the ZC_ override refusal, and the host and account checks.

**F2 is closed.** The script takes INSTTS (UTC, second resolution) after any bootout and before the bootstrap. It then waits up to 40 s for a last log line whose timestamp is at or after INSTTS. The probe stamps its line before curl runs, so the new job's first line qualifies, and an old line cannot.
- The comparison is `[ … \> … ]`. In bash's test builtin that is a byte-order comparison, which is right for one fixed ISO format.

**F3 is closed.**
- **Recovery:** while alerted, a 200 adds 1 to okc and any failure sets okc to 0. The recovery notice goes out only when okc ≥ 2, and the result is recovery-pending until then. So flapping cannot recover on a single 200.
- **Alerts:** an alert is sent only if at least 1800 s have passed since the last alert sent (laste). Otherwise it is held (alert-held-spacing) and tried again on each later probe.
- **The worst case under flapping** is about 2 alerts and 2 recoveries an hour.

**F4 is closed.**
- **The first probe:** the install's result is OK only when the first new line begins `code=200 `. Otherwise it is `RESULT HEALTHPROBE-INSTALL FIRST-PROBE-NOT-OK`, with exit 1 and the job left loaded, which is intended.
- **The state:** every install writes `0 0 - 0 0`.
- **Validation:** the two new fields are checked as digits only. A v1-format state reads as okc=0 and laste=0.

**Notes, not holding:**
- **The order of the state reset.** It is written before the plist and before the old job is booted out. On a re-install, an old probe that finishes inside that window could write its state after the reset. The window is milliseconds. Resetting after the bootout would close it.
- **A short repeat outage can go unreported.** One that starts and ends within 30 min of the previous alert is held and never sent, because the 200 that ends it resets fails before the spacing elapses. That is the price of the spacing.
- **The alert body names the wrong file.** It says "durable drop-in: caddy_boot_dropin_v3", but the operator runs v2 as Do 370. Only the wording is wrong; nothing breaks.

**Result:** probe v2 c97119ce is ADEQUATE to run.

**SUPERSEDED, 16:18Z:** zeoconnect-ops withdrew probe v2 c97119ce and the Caddy v3 pair (msg-zeoconnect-ops-probe-v2r1-unit-read-council-20261108). The new read-only caddy_unit_read_v1 is in for-council/probe-v2-and-caddy-unit-read-20261108/, together with its replacement:

- probe v2r1, 109d11c1: v2 plus the text fix in note (c);
- caddy_unit_read_v1, f4d6fd9d: read-only.

Both are unread until the Architect names them. My probe v2 ADEQUATE applies to c97119ce only. Caddy v2 482a2aa7 / bb697f72 (Do 370) stands.

## Addendum: probe v2r1 and caddy_unit_read_v1, 16:19Z to 16:20Z

- **Named by:** msg-architect-arch-council-zcops-probe-v2r1-20261108.
- **Folder:** for-council/probe-v2-and-caddy-unit-read-20261108/, snapshotted to work/zcops-reboot-20261108/v2r1/. I did not open its superseded/ folder.
- **Files:** connect_healthprobe_v2r1.sh is 109d11c1beea940b4305bc3ddd0a0bde2a853a7d020097d00c36de9c44650284, and caddy_unit_read_v1.sh is f4d6fd9dad0cec0221a1ab528bf1f70b768c5757ed97e368e530b872a20f301d.
  - The ~/zeo-sitting copies and the three lines are byte-identical to the folder's.
  - The probe lines differ from v1's only in the file name and the pinned hash 109d11c1, and keep install and undo.
  - The unit-read line pins f4d6fd9d and has @@DO@@.

**Probe v2r1: ADEQUATE.**
- The diff against c97119ce, which I read above, is only the name in five places and the alert text "caddy_boot_dropin_v3" changed to "caddy_boot_dropin_v2". That closes note (c).
- So v1 to v2r1 is exactly the v1-to-v2 diff I read, plus that text. F2, F3 and F4 are closed as described in the probe v2 addendum, and nothing else changed against v1 8e81dcd1.
- Notes (a) and (b) stand, not holding.

**caddy_unit_read_v1: ADEQUATE, and read-only on the host.**
- **The local route** is line for line the Caddy v2 install's (lines 1 to 75 differ only in the header, the TAG and the result-file names).
- **The remote text** runs only `systemctl cat`, `test -x`, `systemctl show` (wrapped in `timeout 15`), `sha256sum` of the drop-in file if one exists, and echo. It has no mkdir, cp, mv, rm, chmod or daemon-reload, and no start, stop or restart. The B64 and WANT carried over from the install are unused.
- **The classification** of `RestrictAddressFamilies`:
  - empty is `unset`;
  - a `~` deny list containing AF_NETLINK is `blocks-netlink`, and otherwise `allows-netlink`;
  - an allow list without AF_NETLINK is `blocks-netlink`. That includes `none`.
  - Only the class is printed, not the raw value.
- **On a refusal,** the raw lines are now kept: printable characters only, at most 200 per line.

**Notes, not holding:**
- The read stops with `tool-missing` if ip, sleep or base64 is absent, though it uses none of them.
- The read does not cover PrivateNetwork= or a SystemCallFilter. If either blocked the ExecStartPre's ip, the wait would also run its full 120 s. The packaged unit sets neither.
