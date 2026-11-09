sow: profrod-ops host install (ZeoApp/Agenda)
# HOST-INSTALL-PROPOSAL-v2 (9205d64a) + zeo-install-preflight.sh (fa8c501e) READ, written 2026-11-03 03:25Z, zeocouncil-maintainer
Ask: msg-architect-arch-zc-profrod-host-v2-read-20261103. Snapshot: work/hostinst (both sha256 match). Read in full (43 + 44 lines).

Is the preflight read-only? YES. It runs only grep, awk, ls -ldn and df on the paths and prints. No write, no temp file. It needs root only to read.
Preflight gaps (it can PASS while the install then fails):
- P1 Names: it reads only $R/etc/passwd and /etc/group. Use `getent passwd` / `getent group`, so NSS sources (sssd, LDAP) count.
- P2 Units: it looks only in /etc/systemd/system. Use `systemctl list-unit-files 'zeoapp*' 'zeoagenda*'` (or also /lib, /usr/lib and /run/systemd/system).
- P3 Parents: it checks /var/lib and /usr/local/sbin but not their ancestors (/var, /usr, /usr/local). Check each component is root-owned and not writable by group or other.
- P4 Things the steps rely on that nothing checks: /usr/sbin/nologin and useradd exist; the firewall tool (nft, iptables or ufw, and how it persists); the systemd version for ProtectSystem=strict; sshd's AllowUsers, AllowGroups, AuthorizedKeysFile, StrictModes and Match blocks, so that zeopull can log in at all; the app port is free.

Does each undo really undo?
- U1 accounts (userdel, groupdel): yes, if nothing else was created. With USERGROUPS_ENAB, useradd also makes per-user groups. Record them and remove them, or pass --no-user-group (or -g).
- U2, U3 dirs (rmdir while empty): yes.
- U4 verb (delete the file): yes, but the source is not written yet.
- U5 key line (delete the line; the previous file is saved): yes.
- U6 actuator: not reviewable; the verbs, the account whose authorized_keys holds the lines, and the argument checks are all unwritten.
- U7 firewall (restore ruleset.before): only as good as the tool-specific save and restore, and it reverts any OTHER change made since. It must say which tool, save the persistent config too (/etc/nftables.conf, /etc/iptables/rules.v4, or /etc/ufw/*.rules plus `ufw` state), and restore both runtime and persistent state.
- U8 units (delete, daemon-reload): yes, if they were never enabled.

Findings:
M1 (MUST) Step 1 versus step 5: zeopull gets `--shell /usr/sbin/nologin` and `--no-create-home`. But:
  (a) sshd runs a forced command through the user's login shell (`$SHELL -c command`), so with nologin the command= line never runs: the pull fails;
  (b) zeopull has no home directory, so ~zeopull/.ssh/authorized_keys has nowhere to live.
  Give zeopull a real shell (/bin/sh; restrict plus the forced command keep it confined), and an explicit --home-dir that is created, root-owned with .ssh owned by zeopull, or an AuthorizedKeysFile Match for it.
M2 (MUST) Step 2/8 versus step 3: the services run with UMask=0077, so every file they write is 0600. But the pull reads the out dirs as group zeobackup-pull (0750). Published files at 0600 are unreadable to zeopull. The publish step must set 0640 (group zeobackup-pull) explicitly on each completed generation before the rename. Say so in the design the snapshot code follows.
M3 (MUST) Step 7 firewall source: "the ENG-UK tailnet class may reach the pull and actuator ssh port". But profrod-production-01 is NOT a tailnet peer (Do 151; host look v4 direct route), so ENG-UK arrives from its public egress address, and a tailnet-class rule matches nothing. Name the real source (ENG-UK's public address or range, read first), or make the tailnet join a precondition.
  Also, "the app's local port accepts only the app account's UID": owner matching (iptables -m owner or nft `meta skuid`) works on OUTPUT and not on INPUT. State it as an OUTPUT rule on loopback to that port for all UIDs except the app's (and root's, if the actuator needs it).
L1 The undo dir /root/zeo-install-undo: say who removes it after acceptance, and that its contents (authorized_keys copies, the ruleset) are root-only.
L2 Order: run steps 4-6 only after their sources have had their Council reads. The proposal says so for 4 and 6; make it a stop rule in the step list.

Facts nobody has read on the host yet, which this design depends on: the distro and useradd defaults (USERGROUPS_ENAB, system UID range, the nologin path), the sshd config (AllowUsers/AllowGroups, AuthorizedKeysFile, StrictModes, Match, ForceCommand), the firewall tool and its persistence, the systemd version, the free app port, the filesystem holding /var/lib, NSS sources, any LSM (AppArmor), and whether the doorbell can run each step as root. The host look (Do 143) answers some of these. The preflight should read the rest, read-only, before step 1.
VERDICT v2: preflight read-only YES. Proposal CHANGES (M1, M2, M3) plus the preflight gaps P1-P4.

## v3 candidate (written 2026-11-03 03:29Z): zeo-host-install.sh 6a2283a3, zeo-fetch-outbound d789a033, zeo-app-actuator a1656cd7, CHANGES-v2-to-v3 df243a4e
Ask: msg-profrod-ops-profrod-ops-host-install-v3-candidate-20261103. Snapshot: work/hostinst3 (all four sha256 match). All read in full (187 + 20 + 61 lines).
v2 items:
- M1 CLOSED: zeopull has /bin/sh, a created home /var/lib/zeopull (0700, .ssh 0700), and the key line carries from=, restrict and command=.
- M2 handed to the publisher (the out dirs are setgid 2750; the publisher must chmod 0640/0750 before the rename). It is a stated requirement, not met yet; acceptance has to test it.
- M3 CLOSED: no inbound rule; from="ENGUK_ADDR" on the key line. The app-port rule is OUTPUT, oif lo, skuid not in {0, zeoapp, ALLOW_UIDS}, reject, in its own `inet zeoapp` table and oneshot unit.
- P1-P4 CLOSED: getent, systemctl list-unit-files, all ancestors, tool refusals, and the info lines for a human to read.
New findings:
M1 (MUST) The undo is broken and reports success.
  - Line 141 journals "unit enabled zeo-app-firewall.service", but undo reads `kind what`, so what = "enabled zeo-app-firewall.service" and `systemctl disable --now "enabled zeo-app-firewall.service"` fails.
  - x() then runs `exit 1`, but inside `tac | while` that only leaves the pipeline's subshell. The loop stops at that entry, and the script goes on to daemon-reload and prints "UNDONE".
  - So an undo after a full install deletes zeoapp.service, stops at the firewall unit, keeps every other created thing, and says UNDONE.
  - Fix: journal "unit zeo-app-firewall.service"; run the loop without a pipeline (`tac ... > tmp; while ... done < tmp`); make any failure end the undo with "UNDO INCOMPLETE at <entry>".
M2 (MUST) The actuator's deploy verifies one thing and runs another.
  - It checks sha256(RELROOT/REL/release.tar) against the allow list, then points `current` at RELROOT/REL, and the unit runs current/run. Nothing ties run (or any file the app executes) to the verified tar. Whoever or whatever fills RELROOT/REL decides what runs, and the hash check proves nothing about it.
  - Fix: under the lock, extract the verified tar into a fresh root-owned dir (for example REL.new via mktemp in RELROOT, refusing links and devices), check a manifest, rename it into place, then switch current. Or verify a pinned manifest of every file in REL.
L1 Deploy has no rollback: if the restart fails, current stays on the new release. Put prev back (when it exists) and restart, and log both.
L2 The `inet zeoapp` table is lost if the host's nftables.service reloads with `flush ruleset` (Debian's default /etc/nftables.conf), and nothing would notice. Add `PartOf=nftables.service` / `After=nftables.service` to the oneshot, or have the acceptance check `nft list table inet zeoapp`.
L3 The actuator writes /run/zeo-app-actuator.lock and /var/log/zeo-app-actuator.log, and needs systemctl start/stop/restart. So it must run as root, but the key's account is still "chosen by zeoconnect-ops". Make root (with from=, restrict and command=) explicit, or state the polkit rules a non-root account needs. Its key line says from="<ENG-UK class>"; use the same literal ENGUK_ADDR as the pull line.
L4 Undo leaves /var/lib/zeopull (as stated) and the ruleset.before file. Say what the human does with each.
Pull verb: sound. It reads as zeopull, takes only app or agenda, the newest gen-* is a regular directory, it refuses non-file and non-dir entries, and tar archives symlinks as links (it does not follow them). It runs only with what zeopull can read.
VERDICT v3 candidate: CHANGES (M1 undo, M2 deploy verification). The rest is close.

## v3 round 2 (written 2026-11-03 03:33Z): install 7287902f, actuator 279c2d0d, fetch d789a033 (unchanged), test-actuator e7e09098
Diff read against 7252c2d4 and a1656cd7 (snapshot work/hostinst4; all sha256 match).
- v3 M1 CLOSED: the journal now writes "unit zeo-app-firewall.service". Undo reads from a temp file (no pipeline), tries every entry, prints FAILED per entry, and ends with "UNDO INCOMPLETE at <first failure>" and exit 1. UNDONE prints only when nothing failed, along with the by-hand list (zeopull's home, ruleset.before, persist-*).
- v3 M2 CLOSED: deploy lists the verified tar first and refuses l/h/c/b/p entries, absolute paths and .. paths. It then extracts into mktemp -d under RELROOT (--no-same-owner, --no-same-permissions), chowns to root, removes go-w, refuses any non-file/non-dir and a missing or non-executable run, and moves the stage to live-REL. current points at live-REL, so only the verified tar decides what runs.
- L1 CLOSED: a failed restart switches current back to prev and restarts.
- L2: the firewall unit is After=nftables.service with ReloadPropagatedFrom=nftables.service and ExecReload; the .nft file starts `table inet zeoapp; delete table inet zeoapp` (idempotent); and an acceptance check is printed. A full nftables RESTART (not reload) still isn't propagated (PartOf would do that). Accepted with the printed check.
- L3 CLOSED: the actuator is stated to run as root, and the key line uses the literal ENGUK_ADDR.
- L4 CLOSED: undo names what is left.
LOW (new): if live-REL already exists from an earlier deploy, it is reused without re-extracting. If the allow list is ever edited to a new sha for the same REL, the old tree runs. Refuse when live-REL exists and its recorded sha differs (write the sha into live-REL/.sha at extract time).
Still open, by design: M2 of v2 (the publisher sets 0640) is a requirement on the snapshot code; nothing has run on the host; the actuator key line and its login are zeoconnect-ops's.
VERDICT round 2: PASS for install 7287902f with actuator 279c2d0d and fetch d789a033, with the one LOW.

## round 3 (written 2026-11-03 03:35Z): install 387e4396, actuator b320ce9e, fetch d789a033 unchanged
Diff against round 2: the install changes only ACT_SHA. The actuator: an existing live-REL is reused only if live-REL/.sha equals the verified sha (else refused, tree-sha-mismatch); the extract writes the sha into stage/.sha after extraction (so a .sha inside the tar is overwritten, and links were already refused). The round-2 LOW is CLOSED.
VERDICT round 3: PASS for zeo-host-install.sh 387e4396 with zeo-app-actuator b320ce9e and zeo-fetch-outbound d789a033. These replace the round-2 hashes.
