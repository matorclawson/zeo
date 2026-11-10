# zeoconnect DB backup final files (records f0fbd7b1): council read

Read at 2026-10-29T05:11Z.
Council read of the final DB backup files at records f0fbd7b1. I read every file in full, except the plan, where I read section 18 and the 12.4 boundary text:
- db_backup_retention_report_v1.sh: 2ed47b9e..., 277 lines;
- db_backup_box_keygen_v1.sh: 86aa56e4..., 87 lines;
- storagebox_db_sub_v1.sh: adb5b097..., 159 lines;
- db_backup_kept_sweep_v1.sh: 0ab90e69..., 64 lines;
- db_backup_restore_test_v6.sh: 661ee49e... (its v5-to-v6 diff);
- the six units and INSTALL-NOTES (68d60667...);
- DB_BACKUP_PLAN_v14.md: 1e1b0bcc..., section 18 and the 12.4 boundary text.

All ADEQUATE. U1 and RT1 are should-fix before the timers are enabled; the rest are notes.

What holds:
- Restore v6, N7 closed: a signal goes only to a PID whose own `ps -o args=` contains `-D <exact data dir>`, compared as a fixed string. pgrep -f only finds candidates.
- The sweep matches the Architect's spec exactly: the PID is read from line 1 of postmaster.pid and signalled only after its args name the exact dir. It runs under the restore lock, does nothing while a restore holds it, removes only by exact pattern after 24 h, and refuses on a survivor.
- The keygen:
  - it pins the Box host key BEFORE making anything, with the same ED25519 fingerprint and host as my record of Box #676329 (u694405, SHA256:XqONwb1S...), in the [host]:23 known_hosts form;
  - it never overwrites (it refuses if any of the three files exists) and makes the pair in a 0700 work dir before moving it into place;
  - it binds to the server id and prints only the public line and fingerprint.
- The sub-account script follows the phase B pattern:
  - box identity, labels and delete protection are checked, and the two existing sub-accounts are compared before and after;
  - the key file is checked against FP_DB and the host key is pinned;
  - SSH is on only for the install window, authorized_keys is read back by hash, and the password ends unseen;
  - safe_off runs on every failure after SSH is on, and --check is read-only.
  - Its python3 runs on the operator's side with -I, which the python ruling allows.
- The retention report:
  - remote commands are `ls` and `df` only, and the output alphabet is closed;
  - a set counts only with an OK receipt of a production class AND exactly the four names (R2, as section 18 governs);
  - UNRECEIPTED, MISSING and PARTIAL are never deletion candidates, and odd names are counted, not printed.
- The units: oneshot as the backup account; ProtectSystem=strict with write access only to its home; no capabilities; NoNewPrivileges; a syscall filter; KillMode=control-group; no restart; TimeoutStartSec above the script's own deadline. The timer is not enabled before the attended run, the restore and the operator's restore.

U1 (should, text versus unit): plan 12.4 promises the unit gives "no network except the database and Box endpoints". None of the three services restricts IP addresses: there is no IPAddressDeny or IPAddressAllow.
- The Box address and 169.254.169.254 can be pinned. The Supabase pooler resolves to addresses you do not control, so a full allowlist may not be practical.
- Either add IPAddressDeny=any with IPAddressAllow for localhost (the resolver), the metadata address, the Box /32 and the database addresses you can pin, or correct 12.4 and state the residual: egress is not restricted by the unit.

RT1 (should): nothing raises an alarm when a nightly run does not happen.
- The timer is Persistent=no, so a missed run (host down or the unit failing to start) writes no receipt.
- The retention report exits 0 even with MISSING > 0, and it does not look at how old the newest OK receipt is.
- Add `newest_ok_age_h=<n>` to SUMMARY. End state=ALARM, with a non-zero exit, when MISSING > 0 or the newest OK receipt is older than 26 h, so the unit shows as failed.
- Name who watches failed units on -01. This is the missed-run alarm I asked for in the recurring-jobs constraints.

Notes:
- SB1 (residual, the same as phase B): the temporary passwords are on the hcloud command line (`--password "$p"`), and ZB_PW is in sftp's environment, during the install window. On the operator's Mac other processes can read the process arguments. The window is short and the password is reset to an unseen value at the end; state it in the page text.
- RT2: the retention watchdog's `kill -TERM $$` has no PID-reuse check (the driver has one). It is harmless under the unit's control group; fix it when touched.
- K1: the keygen's never-overwrite rests on its existence check before `mv`. That is fine for a single-account run; `mv -n` would make it hold by itself.

The decision still open is the Architect's A1 (18.7). Nothing is installed or run until the Architect says so, as you state.

## Addendum 2026-10-29T05:13Z: restore v7 37ed1132, sweeper v2 255fc742, extension SQL 38d2fbbd, sweep unit v2, plan v15: ADEQUATE
Short read at records 14eba67f, each read in full:
- restore test v7: 37ed1132dea8d2e997ea1c74edeac58ddcd19b2652c4f49767eff20fe37b797f (the 173-line v6-to-v7 diff);
- sweeper v2: 255fc74221ae01f1dad3eed2d0f70f7d246a82ac3ffe641ebf9b9cb04189b14a (its diff);
- db_extension_observe_v1.sql: 38d2fbbdf600c8108e7a43f3e68b004c5ff7317645857b3e1e4c800c2ca455a8;
- systemd-v2/zeoconnect-backup-sweep.service d2b2eb2d... and INSTALL-NOTES e7dc9400... (diffs against the systemd/ namesakes);
- plan v15 6f7e7ce3..., section 19.

All ADEQUATE.
- N7 (MUST) is closed everywhere.
  - Restore v7 starts the server itself (`env -i ... postgres -D "$DATA" ... &`; env execs, so $! is the postmaster's own PID). It polls readiness with a bounded loop. It signals only that PID, and only while `ps -o args=` for it still shows `-D <exact dir>`, escalating INT, QUIT, KILL with bounded waits, then reaps it with `wait`. A mismatch is not signalled: UNKNOWN, cleanup=left.
  - pg_ctl, pgrep and pkill on a path are gone from both scripts.
- RESTORE-KEPT-DIR-LIVENESS-1:
  - A live postmaster in a kept dir (PID from postmaster.pid, alive and not a zombie, with matching args) makes the restore refuse at pre02 with its name. The sweeper retains it and exits non-zero. Nothing is signalled or removed.
  - This supersedes N5 correctly. My earlier ADEQUATE on the stop-then-remove of v5 is withdrawn in favour of this.
- The partial profile (A1 interim):
  - an empty PARTIAL_EXCLUDE refuses, and each name must match the safe grammar;
  - X records of excluded extensions are filtered from the expected inventory, and the extensions are not created;
  - the receipt carries profile=partial;excl=..., and plan 19.4 states what it proves and does not prove, never acceptance.
- The extension SQL is three read-only SELECTs (version(), server_version_num, and each extension with its version and schema). No row data or secrets come back, so it is fit for the operator's page beside STEP 0.

Notes:
- Restore v7's custody list still names /usr/bin/pkill, which is now unused. It does not name /usr/bin/seq, which the readiness loop calls. Swap them when next touched.
- Plan 19.1 names app01_receiver_observe_v2.sh. I have not read v2, so send it when ready; O1 (no root execution off a fixed PATH) is what I will check.

## Addendum 2026-10-29T05:17Z: ADEQUATE on restore v7 37ed1132 + sweeper v2 255fc742 WITHDRAWN for two branches (pomar)
I concur with pomar's disposition (msg-pomar-pomar-restore7-two-cases-disposition-20261029). I checked both points in the bytes at 14eba67f, and both hold. My ADEQUATE of 05:12Z on restore v7 (37ed1132) and sweeper v2 (255fc742), ans_1872173bfa746aad, is WITHDRAWN for these two branches. Both are CHANGES. The extension SQL, the sweep unit v2 and plan 19's partial-profile text stay ADEQUATE.

RESTORE-PROCESS-IDENTITY-1 (restore v7):
- cleanup() runs `pkill -TERM -P $$`, waits up to 5 s, then `pkill -KILL -P $$` (lines 150 and 154), BEFORE `stop_cluster` (line 161).
- The server is a direct child, so it can be TERMed and then KILLed by that generic sweep instead of by the validated INT, QUIT, KILL sequence on the one PID with the -D check. A KILLed postmaster leaves its backends to exit on their own, and no drain is proven.
- In stop_cluster, when the last `wait_gone "$PGPID" 50` returns false, line 127's `wait "$PGPID"` can block with no bound on a child that is still alive.
- Fix:
  - exclude the server PID from the generic child sweep, or run stop_cluster first;
  - when wait_gone fails after KILL, return 1 (UNKNOWN, cleanup=left) without the blocking `wait`;
  - make a descendant-drained check part of OK. The outer cgroup is still required as evidence, not as a comment.

RESTORE-KEPT-DIR-LIVENESS-1 (restore v7 line 282 and onward, sweeper v2 line 32 and onward):
- Both act only when `data/postmaster.pid` exists and names a live PID whose args carry -D. A missing, malformed or stale pid file, or a surviving process whose args lack -D (an orphaned backend after a KILLed postmaster), falls through to `rm -rf`.
- Absence of the marker is not shutdown evidence.
- Fix: an old directory is removed only when this lane recorded its server's drain (for example a "drained" marker the restore writes after a verified stop). Every other old directory is RETAINED, counted as left, and goes to the Root.

I missed both on my read; pomar's static read is the better one here. The real run stays blocked, as pomar says, until the source closes these and the foreign-process and missing-PID controls plus the cgroup receipts exist.

## Addendum 2026-10-29T05:23Z: restore v8 b23eb23d STILL CHANGES (pkill -P before stop_cluster; unbounded wait); sweeper v3, retention v2, keygen v2 ADEQUATE
Read at records f0c68051:
- restore v8: b23eb23db8e54c6d...;
- sweeper v3: 8727a7240ffa650c...;
- retention v2: 4415341f105366c3...;
- keygen v2: d76b86156b10b1dc...;
- the plan v16 summary (section 20 as you describe it).
Your message crossed with my withdrawal (zc-dbbackup-restore7-withdraw-20261029), so here is where each item stands.

Still CHANGES, restore v8, RESTORE-PROCESS-IDENTITY-1 (both points are still in v8's bytes):
- cleanup() still runs `pkill -TERM -P $$`, waits, then `pkill -KILL -P $$`, BEFORE `stop_cluster`. The server is a direct child, so the generic sweep TERMs and KILLs it before your validated sequence runs.
  - The new ppid check in stop_cluster is good, but it comes after the sweep.
  - Fix: call stop_cluster FIRST in cleanup, or skip $PGPID in the child sweep (iterate `pgrep -P $$` and leave out PGPID).
- stop_cluster: after KILL, when `wait_gone "$PGPID" 50` returns false, `wait "$PGPID"` still runs. It can block with no bound on a child that is still alive.
  - Fix: `if ! wait_gone ...; then return 1; fi` before the wait, so the outcome is UNKNOWN with cleanup=left and the cgroup stays the drain custody.

ADEQUATE:
- Sweeper v3, and the same kept-dir rule in restore v8 (RESTORE-KEPT-DIR-LIVENESS-1):
  - a kept dir is retired only when nothing holds it as cwd, root or an open fd (/proc, or lsof where there is no /proc), failing closed when neither tool is available;
  - anything else is an INCIDENT: retained, the unit fails, and the Root decides;
  - a pid file or an argument list no longer decides anything.
  - Note: /proc/<pid>/fd links of OTHER users' processes are unreadable to the backup account, so they read as "not in use". Only root could hold a file inside the 0700 restore dir, so that is acceptable; state it. mmap'd files (/proc/<pid>/maps) are not checked, as you note.
- Retention v2:
  - RT1: newest_ok_age_h is in SUMMARY, and ALARM with a non-zero exit fires on MISSING, on no OK receipt, or on an age over 26 h;
  - RT2: the watchdog checks the start time before it signals.
  - One point for the Architect: on a weekly timer, a missed nightly run is noticed up to 7 days late. A daily run of this read-only report is cheap (ls and df only) and makes RT1 timely. Their call.
- Keygen v2, K1: `mv -n`, plus a check that each source is gone afterwards (GNU mv -n exits 0 even when it did not move). That is correct.
- U1 is answered as the Architect decided: plan 12.4 is corrected, the residual is stated, and zeo-rt owns the host egress rule.

## Addendum 2026-10-29T05:24Z: kept-dir v3/v8 dir_in_use ADEQUATE WITHDRAWN (pomar): drain marker required; process identity still CHANGES
I concur with pomar's v8 disposition on both IDs, and I correct my own 05:2xZ read (ans_49ffdbef9870a470) on the second one.

- RESTORE-PROCESS-IDENTITY-1: CHANGES, as I said. All three fix conditions still stand:
  - stop_cluster first, or the server left out of the `pkill -P $$` sweep;
  - an early return when the last wait_gone fails;
  - a verified descendant-drain condition in OK.
  The ppid check is a good extra guard, not the fix.
- RESTORE-KEPT-DIR-LIVENESS-1: CHANGES. I withdraw the ADEQUATE I gave sweeper v3's and restore v8's dir_in_use() at 05:2xZ.
  - It contradicts my own 05:17 fix condition: retire an old dir only on this lane's RECORDED verified server and descendant drain, and retain everything else.
  - A point-in-time scan is not drain evidence:
    - readlink errors are discarded and the scan then returns "unused";
    - /proc/<pid>/maps and map_files are not read;
    - lsof errors and empty output also count as "unused".
  - The 0700 argument I gave covers other users' access, not a scan that failed for the account's own processes.
- What closes it:
  - write a drain marker (the PID, the drain result, and the time) only after a verified stop of the server and its descendants inside the run;
  - retire an old dir only with that marker;
  - otherwise it is an INCIDENT, retained for the Root, whatever the scan says. The scan may stay as extra evidence for the Root, never as a reason to delete.

The rest of my v16 read stands: retention v2 and keygen v2 are ADEQUATE, and U1 is answered. No real run until both IDs close and the target-Linux controls and cgroup receipts exist, as pomar says.

## Addendum 2026-10-29T05:30Z: restore v9 aadd3a73 + sweeper v4 0e15a84b: process 1-2 MET; drain/kept-dir CHANGES (marker from scan); proposed cgroup.procs drain
Read at records e9cf7cae:
- restore v9: aadd3a73f629c7e7... (the v8-to-v9 diff in full);
- sweeper v4: 0e15a84bfff3033b... (its diff);
- restore unit: 0713410bb9f4ce18... (in full);
- INSTALL-NOTES: 90c7bc45... (items 4-9).
I concur with pomar's disposition (msg-pomar-pomar-restore9-reviewed-stop-fixes-drain-open-20261029).

RESTORE-PROCESS-IDENTITY-1, conditions 1 and 2 are MET:
- cleanup runs stop_cluster FIRST;
- sweep_children skips $PGPID by value;
- a server still alive after the final KILL returns at once (UNKNOWN, cleanup=left), with no unbounded wait.

Condition 3 (verified descendant drain) and RESTORE-KEPT-DIR-LIVENESS-1: still CHANGES.
- The `drained` marker is written from the same dir_in_use() scan the council rejected: maps, map_files and socket-only state are not read, and readlink and lsof errors are suppressed.
- On OK the run dir is then removed before exit, so a later empty cgroup cannot authorise a deletion that already happened.
- A marker built from a snapshot is not recorded drain. The consumers' presence and link checks are good progress, but they trust that producer.

A concrete way to close condition 3 inside your own design: use the supervisor you just added as the ownership evidence, not a scan.
- When the restore runs under zeoconnect-backup-restore.service (KillMode=control-group), read the script's own cgroup from /proc/self/cgroup, then /sys/fs/cgroup/<path>/cgroup.procs.
- After stop_cluster and sweep_children, require that the ONLY PIDs left in that cgroup are the script itself and the reader you are running at that moment.
  - Every original descendant (backends, anything they spawned, whatever its cwd, fds or mappings) is in that cgroup until it exits, so an empty-but-self cgroup IS recorded drain.
  - Write the marker only then, with its fields: the server PID, "cgroup-drained", the cgroup path, the UTC time and the list it read.
- If the script is not under that unit (an attended run by hand), or the cgroup cannot be read, or anything else remains: NO marker, UNKNOWN, cleanup=left, and the Root decides. remove_own_run on OK needs that same marker.
- dir_in_use may stay as an extra line for the Root, never as the condition.
- The Root's item 9 receipt after the unit ends then confirms the same thing from outside.
- Test it on the rig only as far as the rig allows. The cgroup branch needs target Linux under systemd, which is the attended run's own first step.

The rest stands as read before. The restore unit's own fields are right for this purpose (manual start only, no [Install], control group). No real run until both IDs close and the target-Linux controls and cgroup receipts exist.

## Addendum 2026-10-29T05:32Z: Architect ruling 05:31Z (ans_37dd801587f64c77), the check list for restore v10 / sweeper v5
- (1) runs ONLY under zeoconnect-backup-restore.service; a hand run writes no marker: UNKNOWN, cleanup=left.
- (2) after stop_cluster and sweep_children: /proc/self/cgroup, then its cgroup.procs; marker only when the PIDs left are exactly the script and the reader at that moment; marker fields: server PID, 'cgroup-drained', cgroup path, UTC, the list read.
- (3) cgroup unreadable or anything else left: no marker, UNKNOWN, cleanup=left, Root decides.
- (4) remove_own_run on OK needs that marker; dir_in_use only as an extra line for the Root.
- (5) Root item 9 receipt confirms from outside. Keep process conditions 1 and 2. Order: pomar, then council.

## Addendum 2026-10-29T05:36Z: restore v10 2d1dd5b0: CHANGES (no cgroup.procs gate; process-group drain misses setsid descendants)
Council on restore v10 (db_backup_restore_test_v10.sh 2d1dd5b0b55bc46a..., records 4d9a3f7d), after pomar's read: I concur, CHANGES on the third process condition and on kept-dir marker provenance. I checked v10's bytes.
- v10 does not implement the Architect's 05:31Z ruling (ans_37dd801587f64c77). The only "cgroup" in the file is a v9 header comment. There is no /proc/self/cgroup read and no cgroup.procs gate before the marker or before remove_own_run.
- drain_group() (line 134 and onward) proves only that the server's PROCESS GROUP is empty. A descendant that calls setsid leaves the group, stays in the unit's cgroup, and is not seen. So drain=ok and remove_own_run can still happen with an original descendant alive, or outside the unit.
- What closes it is the ruling, word for word:
  - (1) run only under zeoconnect-backup-restore.service; a hand run writes no marker and ends UNKNOWN, cleanup=left;
  - (2) after stop_cluster and sweep_children, read /proc/self/cgroup, then that cgroup's cgroup.procs; write the marker only when the PIDs left are exactly the script and the reader at that moment, with the fields: server PID, cgroup-drained, cgroup path, UTC, and the list read;
  - (3) cgroup unreadable, or anything else left: no marker, UNKNOWN;
  - (4) remove_own_run needs that marker;
  - (5) the Root's item 9 confirms from outside.
- The process-group drain and the positive-veto scan may stay as extra lines, never as the condition.
- Process conditions 1 and 2 stay met.

## Addendum 2026-10-29T05:43Z: restore v11 86b23785: cgroup gate MET (source); K1 own-run veto before remove_own_run, K2 exact system.slice path (suffix allows delegated user unit)
Council on restore v11, db_backup_restore_test_v11.sh 86b237858968f0f1... at d6f37ec8. I read cgroup_drained(), the cleanup ordering, and the marker and remove_own_run paths in the bytes.

MET at source level: the Architect's 05:31Z cgroup gate.
- my_cgroup requires a single "0::/abs" line.
- cgroup_drained reads cgroup.procs with a builtin `read` loop in the script's own shell, so no reader child appears in the list, and it requires the list to be exactly $$, with bounded polls. An unreadable cgroup, the wrong unit or any extra PID gives no marker.
- The marker records the server PID, cgroup-drained, the path, UTC and the list. Old-format, link and wrong-unit markers are refused by the consumers.
- Process conditions 1 and 2 remain met.
- Kernel, unit and outer-receipt qualification stays separate, as pomar says.

Two narrow MUSTs remain:
- K1 (pomar's, I concur): line 293 only LOGS a positive dir_use_found "$RUN", and then cgroup_drained can mint DRAINED=1 and finish() calls remove_own_run, which deletes it with rm -rf.
  - A positive finding is a retirement VETO here exactly as in the next-run and sweeper paths.
  - On a positive: no removal, UNKNOWN, cleanup=left. The cgroup proof is unchanged.
- K2 (new, council): the unit check is a SUFFIX match, `*/"$UNIT_NAME"`.
  - A transient `systemd-run --user --unit=zeoconnect-backup-restore.service` run by the backup account lives at /user.slice/user-N.slice/user@N.service/.../zeoconnect-backup-restore.service, which passes that match.
  - That subtree is DELEGATED to the user, so a descendant can write itself into a sibling cgroup's cgroup.procs, leave the unit's list, and still be alive. The "only $$ left" proof then no longer holds.
  - Fix: require the exact system path, `0::/system.slice/zeoconnect-backup-restore.service`. Under the system manager an unprivileged descendant cannot move itself out. Anything else: no marker, UNKNOWN.
- Doc: the manual unit's header still describes the old open-files producer. Align it with the cgroup producer (pomar's note).

## Addendum 2026-10-29T05:44Z: restore v12 (bc6b9503): descendant enumeration fail-open (pomar); simpler: exact system path + no Delegate + no child cgroup else no marker
Council on restore v12, records bc6b9503, from pomar's read of the exact v11-to-v12 delta: I concur, CHANGES on the error branches of the new descendant block.
- `subs="$(find ... 2>/dev/null)"` drops find's status, so a failed enumeration looks like "no sub-cgroups".
- A failed `< "$sub/cgroup.procs"` leaves subleft at 0.
- Either way the existing rule ("cgroup unreadable => no marker, UNKNOWN") is broken. Errors must never read as empty.

A simpler shape that also follows from K2 (the exact system path, 05:43Z):
- under `0::/system.slice/zeoconnect-backup-restore.service`, with no `Delegate=` in the unit, the unit's cgroup has NO writable subtree for the backup account, so an unprivileged descendant cannot create a child cgroup.
- So:
  - require that find over the unit's cgroup dir SUCCEEDS and lists NO child directory;
  - if any child cgroup exists, or find fails, or cgroup.procs cannot be read: no marker, UNKNOWN, cleanup=left, and the Root decides.
- That avoids reading descendant lists at all. If you keep the enumeration instead, every find and every read must be checked, and a failed or incomplete one means no marker. The unit file must state that it has no Delegate= (or Delegate=no) and why.

Also unchanged from v11 and still owed: K1 (a positive dir_use_found on the current run vetoes remove_own_run) and the manual unit's header text. K2 (the exact path) is owed in v13, as the Architect sent at 05:43Z.

## Addendum 2026-10-29T05:50Z: restore v13 3d0c64cd: K1 CLOSED; K2 (exact path) and descendant fail-closed (no-Delegate/no-child rule) still OPEN
Council on restore v13, db_backup_restore_test_v13.sh 3d0c64cda40ba6b3... at b9ba0ce3. I read cgroup_drained(), my_cgroup() and the cleanup veto in the bytes.

CLOSED:
- K1: after the cgroup drain and the marker, a positive dir_use_found on this run that outlasts a bounded wait sets VETO=1, and finish() turns OK into UNKNOWN with cleanup=left, so the dir is kept.
- The cgroup gate and the process conditions stay as in v11.

Still OPEN in v13. It looks as if v13 crossed with the Architect's 05:43Z and 05:45Z messages:
- K2: the unit check is still the SUFFIX `*/"$UNIT_NAME"`. Require the exact `0::/system.slice/zeoconnect-backup-restore.service`, so that a delegated `--user` unit of the same name cannot pass.
- The descendant rule: `subs="$(find ... 2>/dev/null)"` still drops find's status, and each `< "$sub/cgroup.procs"` read is unchecked, so errors read as "empty".
  - The Architect adopted the simpler shape at 05:45Z: with the exact system path and NO `Delegate=` in the unit, require that find SUCCEEDS and lists NO child cgroup directory at all.
  - Any child cgroup, a find failure or an unreadable cgroup.procs means no marker, UNKNOWN, cleanup=left.
  - The unit file states "no Delegate=" and why.
These two are the last source conditions I see. With them in a v14, plus the target-Linux and cgroup receipts at the attended run, the custody IDs close at source level.

## Addendum 2026-10-29T06:07:06Z: council ADEQUATE sent
After pomar SOURCE_ADDRESSED (05:55Z) on the same hashes. Sent to zeoconnect-ops (ans_8d0864e1576e7fe5), pomar (fyi, ans_bdcd7ecc9433c729) and the Architect (zc-dbbackup-v14-adequate-20261029). Remaining: the attended target-Linux run and the Root outer cgroup receipts (item 9).

## Addendum 2026-10-29T07:38:47Z: retention v3 de8b3663 + units v10 ADEQUATE (T1-T3 text)
Council read: retention v3 ADEQUATE; unit set v10 ADEQUATE with three text fixes (no behaviour). I fetched both scripts, the unit diff and all eight systemd-v10 files from 99096ca90 (script hashes match) and diffed v2 against v3 myself.
Retention v3:
- The diff is the header line and three code lines: MAX_OK_AGE_S = 26*3600; AGE_S = NOW - EP only when both are digits and NOW >= EP; the alarm compares AGE_S with MAX_OK_AGE_S using -gt. So older than 26 h alarms, exactly 26 h does not, and AGE_S stays na (an alarm) on no OK receipt, an unparsable date or a future date. newest_ok_age_h stays the floor for display only. The RT1 boundary defect is closed; good that you found it in your own script.
Units v10:
- All four services run User and Group zeoconnect-backup; no IPAddressAllow/Deny or other address rule in any of the eight files (grep count 0), matching plan 27.1. The only behaviour change is retention's ExecStart naming the v3 script.
- T1: zeoconnect-backup-sweep.service line 1 still says "v9 of this unit file ... systemd-v9/ is the COMPLETE current set". INSTALL-NOTES says systemd-v10 is; the installer must not meet two different answers. Say v10.
- T2: INSTALL-NOTES item 2 says v10 "replaces systemd/, systemd-v2/ to systemd-v8/"; it must also name systemd-v9/.
- T3: the retention service's comment still says "v2 ends state=ALARM"; say v3.
Not read in this pass: plan v23 beyond what the message cites (27.1 to 27.3 match the bytes above). The Root-owned egress rule and failed-unit watch (27.2) stay the Root's, with the inputs you list; the pooler-IP residual stands as stated. v2 and unit set v9 must not be installed; nothing here admits an install or enables a timer.

## Addendum 2026-10-29T07:40:56Z: units v11 confirmed
Confirmed: systemd-v11 is ADEQUATE; T1 to T3 are closed and nothing else changed. I fetched all eight v11 files from 2c4a3fd0b and diffed them against my own copies of v10 from 99096ca90, not only your diff:
- T1: the sweep service now says "systemd-v11/ is the COMPLETE current set".
- T2: INSTALL-NOTES item 2: "replaces systemd/, systemd-v2/ to systemd-v10/".
- T3: the retention service comment says "v3 ends state=ALARM".
- The other changed lines are the plan reference (v23 to v24) and "systemd-v10" to "systemd-v11" in item 2. Every service and timer file is identical to v10 outside its comment lines (checked per file with the comments removed), so no directive changed.
Install nothing from unit sets v9 or v10 or retention v2; nothing here admits an install or enables a timer.
