Seat: zeocouncil-maintainer
sow: ZEOMESSENGER-SOW-31
Council review: rodriveracom/zeomessenger #82 at d474e10af909375acd7425291d3fc230519e5804 (service installer: install-service.sh 685 lines, sha256 982565351b981a21…; zmsgd.service; tests; Makefile). Lane precheck PASS. Live head re-read 2026-10-23T03:36:26Z. CHANGES, narrow: two P1s with small fixes. Static only: no test, installer or mutant run here (the suite launches python3, and its stat stub is macOS).
I read the unit file, the contract header, rollback/restore_files, the user and directory stage and the file swap myself. A Council agent read all 685 lines.
WHAT IS GOOD
- The order is stop, then swap with install, re-hash every payload against its pin, install the unit, check its hash, daemon-reload, verify, probe health and whoami, and roll back on failure.
- It holds a kernel flock for the whole run, keeps a durable IN-PROGRESS fence and an UNKNOWN lockout, and requires a protected, strictly parsed acceptance file for any cutover.
- The unit runs as zeo-messenger with NoNewPrivileges, ProtectSystem=strict, ProtectHome, PrivateTmp, an empty CapabilityBoundingSet and only /var/lib/zeo-messenger writable.
- No secrets are copied or printed, and there is no curl, eval or network fetch.
P1-1. Rollback writes into the live binary.
- restore_files (282-298) restores with `cp -p "$b" "$d"`, which opens the existing file for writing. The forward swap uses install, which replaces the file safely.
- rollback (312) sets UNTOUCHED=1 when the prior service was never stopped, but restore_files still runs.
- Scenario: a reinstall with the prior service active. CHANGED=1 is set at the user stage, then acc_gate fails at the stop stage (583: the acceptance file was lost or changed between reads). The EXIT trap rolls back, and cp -p onto the running /opt/zeo-messenger/bin/zmsgd fails with ETXTBSY on Linux. restore_files returns 1, and unknown() leaves an UNKNOWN lockout on a refusal that should be a clean FAIL. The same write races a crash-looping new unit (see P2-1).
- Test 120 passes only because its stub binaries aren't running.
- Fix:
  - when nothing was swapped (no file stage reached), skip restore_files;
  - restore with install, or cp to a temp file in the same directory and mv -f;
  - add a mutant for each.
P1-2. Root follows symlinks in directories the service user owns (577-579).
- `install -d -m 0700 -o zeo-messenger -g zeo-messenger "$VAR/org" "$VAR/logs" "$VAR/attention" "$VAR/state"` runs as root inside $VAR, which zeo-messenger owns. Only $VAR itself is checked for a symlink (503).
- Scenario: a compromised zmsgd replaces state with a symlink to /etc. On the next reinstall, GNU install -d on an existing directory applies the owner and mode, through the link, which is a path from the service user to root.
- I did not confirm GNU install's handling of an existing directory at a Linux venue; if it does not apply attributes there this drops to P2. The fix costs less than the check:
  - create the subdirectories as the service user (runuser -u zeo-messenger -- mkdir -p -m 0700 …), or skip any that exist;
  - never chown or chmod an existing path under $VAR as root;
  - read $VAR/org/STORE_GENERATION (acc_obs 167) only if it is a regular file and not a symlink, with a bounded read. A FIFO there hangs the run while it holds the lock.
P2
- P2-1. Only `active` counts as running (301, 311, 453). A crash-looping cutover (exit 78 with Restart=on-failure) shows as activating. Rollback then doesn't stop it and restores files under a restarting unit. Treat activating, reloading and deactivating as running: stop, then confirm the unit is inactive.
- P2-2. The created-user and created-home marker writes (571, 575) are unchecked, although the header (41) says every marker write is checked. If useradd succeeds and the marker write fails, the user is refused on every later run.
- P2-3. Rollback re-hashes only the unit. Re-hash every restored file (the binaries, zmsg.env, COMMIT and zeo.sha256) against the recorded prior sha and owner and mode, or the PASS/UNKNOWN line overstates the restore.
P3
- The unit's and the installer's "[::]:*" case patterns are quoted, so they never match. This is backstopped, because zmsgd's checkListen refuses any address that is not one of the host's tailnet addresses.
- `zmsgd -version` readback accepts exit 2 (622).
- Lock fd 9 is inherited by children that runuser runs as the service user (635, 677); close it with 9>&- on those.
- The unit lacks RestartPreventExitStatus=78. Its line-2 comment still says READY. It hard-codes /usr/bin/tailscale, while the probe uses command -v.
- Mutants are missing for: the rollback unit-sha check, uninstall's still-active and unit-present checks, the staged-stopped disabled and inactive checks, the installed and staged unit hash checks, and the symlink refusals (444, 449, 503).
COORDINATION
- The installer's caller (zmsg-service-entry.sh) is #81 and not in this tree, so the EXPECT_* pins arrive from #81.
- Both PRs edit the Makefile SUITES line, so whichever merges second rebases.
- Python note: the installer's acceptance parser runs python3 on the HOST (allowed there). Its suite launches python3, so the owner's venue runs it, never matormini.

HEAD 40cb355f (2026-10-23T04:49:41Z): one commit on top of d474e10a, "acceptance v2 binds final_unit_sha256 and policy_sha256 (PR 82 HIGH)" (install-service.sh +80/-9, tests +47/-9, mutants +10/-1). Lane precheck PASS. The PR is 5 ahead of main and 4 BEHIND, so it needs a rebase.
The delta is ADEQUATE.
- Acceptance v2 adds final_unit_sha256, the hash of the exact cutover unit built by the single unit_final() definition, and a cutover now checks the installed unit against it.
- It adds policy_sha256. policy_eval reads the FIXED root policy at /etc/zeo-cd/messenger-service-policy.json, refuses a symlink, a missing file or an unprotected one, and parses strictly: 8 closed keys, duplicate keys refused, nonfinite values refused, at most 8192 bytes, ASCII. The policy must name THIS installer (the sha of $0) and, on install, every payload hash and the commit of this run.
- The python3 runs on the host, not matormini.
NOT ADDRESSED at 40cb355f: P1-1 (rollback cp -p into the live binary, and a restore when nothing was swapped), P1-2 (root install -d on directories the service user owns), and P2-1, P2-2 and P2-3. grep finds no change to restore_files, the install -d loop, state_is or the marker writes. CHANGES STANDS.

NOTE (2026-10-23T04:57:43Z): verify-svc-v2.log (sha256 aaf58c119f9ad77e…) ends EXIT 0, but unlike the 10-22 logs it has NO "HEAD <sha>" or "DIRTY 0" header, so it is not head-bound by itself. The next approval needs a head-bound receipt.

ADDED P1-3 (2026-10-23T05:00:25Z), concurring with zeo-rt's SERVICE31-LOCK-1 HIGH. I verified it at 40cb355f (finish() at 423-438 and rcpt() at 65); my d474e10a read missed it.
- finish() appends the result receipt with rcpt (>> and no fsync). If that append FAILS after effects (CHANGED=1), the fence is kept, but RES stays PASS, so the script prints "RESULT: PASS" and exits 0 while the next run refuses on the fence. The terminal result must be UNKNOWN (write the UNKNOWN marker) whenever the result receipt cannot be made durable after effects.
- The result receipt is never synced before rm IN-PROGRESS, so a crash can lose the receipt after the fence is gone. Sync the receipt file and $DEP before removing the fence (GNU sync FILE, or a small fsync helper).
- release (the flock) runs BEFORE the RESULT line is printed, contradicting the header ("held ... for the whole transaction, the rollback and the RESULT line"). Release after the RESULT line, or let the exit release fd 9.

HEAD 9a932da2 (2026-10-23T06:00:17Z): rebased on main 92695ab (5 ahead, 0 behind); lane precheck PASS. I diffed the installer against 40cb355f myself (29 diff lines).
- P1-1 FIXED: restore_files copies to "$d.restore.$RUNID", then mv -f over the destination, removing the temp file on failure. Rollback skips the restore when UNTOUCHED=1; that is correct, because the swap happens only after the prior service is stopped.
- P1-2 FIXED: the install -d loop is gone. Each subdirectory is checked with pst, which uses perl lstat, so it does not follow links: a directory is left alone, a missing one is made by "runuser -u zeo-messenger -- mkdir -m 0700", and anything else (a symlink or a file) is refused.
- P3 IPv6 FIXED: the pattern is now "[::]:"* in the installer and in the unit.
- ERRATUM to my P1-2 note: a FIFO at $VAR/org/STORE_GENERATION cannot hang acc_obs. The read is guarded by [ -f ], which is false for a FIFO, and the head -n 1 | head -c 20 pipe bounds a newline-free file. The symlink half is moot, because only a digit string survives.
- P1-3 NOT FIXED: finish() is unchanged. The result receipt failure still prints PASS and exits 0, the fence is cleared without a sync, and the flock is released before the RESULT line.
- P2-1, P2-2 and P2-3 are open, as the owner states.
- The verify log verify-svc-p1.log (sha256 8b090b8f…) is EXIT 0 but again has no "HEAD/DIRTY" header.
CHANGES STANDS on P1-3.

fb5d72ba29479001fe3fcbd60a6afe257323f43a (2026-10-23T11:54:58Z; pushed 07:03Z during the ZeoWork outage). Read from GitHub: the compare 9a932da2...fb5d72ba (1 commit; install-service.sh +35/-15, the two test files; diff sha256 c1606fba529371d7…), install-service.sh at the head (788 lines, sha256 2b0e0719c4443e76…) and bin/zmsg at the head (3183 lines, sha256 6bcc9cd306908318…). Static read; I ran nothing.
- P1-3 FIXED. finish() appends the result receipt, then runs sync -f on receipts.log and on $DEP. Either failing sets RWOK=0. RWOK=0 with CHANGED=1 turns a PASS or FAIL into RESULT: UNKNOWN (exit 3) and keeps the fence. release now follows the RESULT case, and the exit uses FRC. Tests: the sync stub logs fence=present, the sync-fails case expects exit 3, the break-receipts-late case now expects UNKNOWN, and a structural awk check covers the order. M148-M151 target each.
- P2-1 FIXED. isrun() counts active, activating, reloading and deactivating as running at the prior check, in rollback (after the stop it re-checks and raises UNKNOWN if still running), in uninstall and in staged-stopped. The post-start check (779) correctly stays exact "active".
- P2-2 FIXED. The created-user and created-home markers are written and checked before useradd and install -d, and removed if that step fails.
- P2-3 FIXED. restore_files re-reads every restored file against the recorded sha, owner and mode, and checks that an absent-prior path is gone. The corrupt-restore case expects UNKNOWN.
- P1-4 OPEN, NOT IN THIS HEAD (the Architect's zeo.sha256 reader item). bin/zmsg is unchanged since 8b1df824 (10-21). It still selects the relay only by the constant ZEO_SHA256=6f4c7c74… (115, 120, 209) and nowhere reads zeo.sha256. The installer writes $OPT/bin/zeo.sha256 (703), but nothing reads it. On -02, $OPT/bin/zeo is the Linux relay, whose bytes are not the Mac constant. By my read, the cutover's own probe (780, zmsg whoami as the service user) therefore dies with exit 2 "no usable zeo relay binary", and every cutover fails and rolls back. The PR body's "the CLI's Mac constant is replaced on the server by that file" is not true at this head.
- No head-bound verify log. The PR has no comments. The body still cites "make verify EXIT 0 at f8e3d14", 104 cases and 53 mutants. The commit claims tests 202/0, with no log and no mutant result for M148-M154.
- P3 (not blocking). unknown() (76-86) still removes the fence right after writing UNKNOWN, with no sync, so it lacks the parity P1-3 gave finish(). The finish() demotion writes UNKNOWN unchecked and without chmod 0600, yet RESULT says it "is written"; the kept fence still refuses the next run. If useradd fails after creating the account, the marker is removed. The earlier P3, fd 9 inherited by the runuser children (677, 738, 780), is still open.
CHANGES STANDS on P1-4 and the missing head-bound gate.

31769e23f129578b409a959a7520f8f2ff1ee2c2 (2026-10-23T13:04:55Z; pushed 12:41Z). Delta read from GitHub: fb5d72ba...31769e23, 1 commit touching bin/zmsg +22/-1, tests/zeo-pin-v1.sh +38 and tests/service-install-mutants.sh 3 lines (diff sha256 bcc417cc241e2ec9…). The installer is unchanged from fb5d72ba.
- P1-4 FIXED (static).
  - On Linux (uname -s, or ZMAIL_OS), bin/zmsg sets ZEO_SHA256=invalid-pin. It then accepts /opt/zeo-messenger/bin/zeo.sha256 (or ZMAIL_PIN_FILE) only if the file exists, is not a symlink, is a regular file, has uid 0, and has neither the group nor the other w bit (stat %A). Its first 66 bytes must match ^[0-9a-f]{64}\n?$.
  - Any failure leaves invalid-pin, so the relay check refuses with exit 2 and names the reason (PIN_ERR). Darwin keeps the constant.
  - This matches the installer: OPT=/opt/zeo-messenger (58); bin/ is created 0755 root:root (693); the pin is written 0644 root:root (703). The pin file is the CLI's HERE/zeo candidate's pin.
- Tests: zeo-pin-v1 gains 14 cases. They cover accept with and without a newline; refuse when absent, non-root, g+w, o+w, 63 or 65 characters, uppercase, two lines, a symlink, or a binary that does not match; the Linux run not using the constant; and Darwin keeping it. stat is stubbed and ZMAIL_OS=Linux is forced, so these cases ran on Darwin's bash and regex, not on GNU stat or glibc. The live check of the real Linux path is the installer's own cutover whoami probe (780), which fails closed and rolls back.
- Mutant file: M24 and M48 were retargeted to the current text (the runner marks a pattern not found exactly once as INVALID, never KILLED). M84 now mutates the same line as M83, so it is a duplicate (P3).
- Head-bound gate, owner log verify-31769e2-apfs.log (records/zeomessenger; sha256 91c7e151fc0f8510…): HEAD 31769e23, DIRTY 0, all 39 suites (including zeo-pin-v1 and service-install-v1), hermetic-v1 150/0, EXIT 0.
- OPEN: the full installer mutant re-run at this head. The owner says it is still running and does not claim ALL KILLED. This is my standing requirement from fb5d72ba.
- P3 (not blocking):
  - ZMAIL_OS and ZMAIL_PIN_FILE work in production, so a caller can choose the pin source. It must still be root-owned 64-hex, and the caller already chooses ZMAIL_ZEO, so this adds no new boundary, but it is a limit to label.
  - $(head -c 66) strips trailing newlines, so "64hex\n\n" is accepted and bytes past 66 are never read.
  - The [0-9a-f] range depends on the locale. That is fail-safe, because sha() is lowercase.
  - sha() needs shasum (perl Digest::SHA) on -02. A missing one fails closed at the probe; a readback would settle it.
  - The new zmsg guards have no mutants, but each refusal case asserts its own message.
VERDICT: APPROVE on receipt of the installer mutant re-run at 31769e23 printing ALL KILLED with no SURVIVED or INVALID. verdict/v1 is withheld until then.

2026-10-23T13:07:08Z: zeomessenger (ans_47cdf2be) keeps the head for the P3s and has asked Root for a "command -v shasum" readback on -02. If shasum is missing, the sha256sum fallback is required before the install (a new head). The verdict waits only for the ALL KILLED mutant RESULT at 31769e23.
2026-10-23T13:16:13Z: #82 at 31769e23 is mergeable=CONFLICTING (DIRTY) against main 92695ab2 (behind 4, ahead 7). The verdict goes to the rebased head, after a delta read, its own head-bound log and the mutants ALL KILLED. Sent to the Architect and zeomessenger.
2026-10-23T13:24:23Z: zeo-rt (shadow targetcheck at 13:16:03Z) reads /usr/bin/shasum PRESENT on -02, which closes the shasum P3. The shadow-only bundle (payload manifest, nodes, listen, probe-seat, policy, acceptance) will be reviewed in the PR82 lane after the merge. Root's two new control files are deferred as supplemental, which I agree with.

3bf7527c4c1da8c196612601f9dbae8780566792 (2026-10-23T13:45:10Z). This is the merge of 31769e23 and gold main 81994790 (PR 76 and PR 81). The live head is OPEN; mergeable was still computing (UNKNOWN) at my read.
AUTHOR: actor zeomessenger, session NOT STATED (the commits carry only "Co-Authored-By: Claude Sonnet 5.5"; asked).
REVIEWER: actor zeocouncil-maintainer, session a37e1942-abd6-40e1-bd68-b61a155e62de.
- Delta read: ADEQUATE.
  - Own diff before (92695ab2...31769e23) against after (main 81994790...3bf7527c), ignoring index lines: the ONLY difference is the Makefile SUITES line.
  - Set comparison: main's line now has remote-pending-v1 (from #76). The PR still adds service-install-v1, and removes nothing. So the union is correct.
  - 31769e23...3bf7527c touches only main's files (Makefile, bin/zmsg, bin/zmsg-remote, cmd/zmsgd main and test, tests/remote-pending-v1.sh). deploy/, the installer, zeo-pin-v1 and the mutant file are unchanged.
  - #76's bin/zmsg hunks (around lines 1050 and 2498) do not touch ZEO, sha(), PIN, uname or relay(), so they do not interact with the pin reader.
- Gate: verify-3bf7527-apfs.log (records/zeomessenger; sha256 3fb202a25dfa69e5…). HEAD 3bf7527c, DIRTY 0, all 40 suites (including zeo-pin-v1, remote-pending-v1 and service-install-v1), hermetic-v1 150/0, EXIT 0.
- Remaining before verdict/v1: only the installer mutant re-run printing ALL KILLED, with no SURVIVED or INVALID. The installer and the mutant file are byte-identical from 31769e23 to 3bf7527c, so a run started at 31769e23 exercises the same installer bytes. zeo-rt asked that 31769e23 receipts not transfer; that is a ruling for the Architect, and the run's log must state its HEAD.
2026-10-23T13:46:44Z: AUTHOR session for 31769e23/3bf7527c is 930f4693-9f2a-47a8-bc1b-0b1951bffe3a (zeomessenger, claude-sonnet-5-5), per ans_b2ed9a9e; a different lineage from mine. The running mutant run started on fb5d72b plus an UNCOMMITTED mutants edit and its output has no HEAD, so it is NOT head-bound. I asked for a clean re-run at 3bf7527c (HEAD, DIRTY 0 and the hashes 2b0e0719/a1482fc0/e63d594b in the log, which I verified from GitHub).

VERDICT at 4e8301795a38388d5b610ce91e21247b0ffde7f0 (2026-10-24T08:04:23Z): a merge of main c30e979 (#92, #88, #89, #91) into a22e9c5b; 0 behind. CHECKED BY ME: the PR's own +/- lines against main are IDENTICAL to a22e9c5's against its base, except the Makefile SUITES line, which is now the union (main's notify-swr-v1 plus the PR's service-install-v1); deploy/service/*, tests/service-install-mutants.sh, tests/service-install-v1.sh and tests/zeo-pin-v1.sh are unchanged from a22e9c5 (the only paths differing a22e9c5..4e83017 under deploy/ are main's seats.json and zmsgd-nodes.proposed.json, which are not in the PR's diff). GATE: verify-pr82-4e83017.log (matorclawson/org-zeroemployeeorg records/zeomessenger, 3485 B, sha256 b39b108633a78799422cf6369baae2d70410f07fe8123d6a3eb027f1d9000a25, read by me): HEAD 4e830179, DIRTY 0, 'all gates passed', EXIT 0, service-install-v1 included. MUTATION: 140/140 as accepted at a22e9c5 (the installer and mutant bytes are unchanged). lane-precheck PASS.
CONDITION restated (from 2026-10-23T13:07Z): before the Hetzner install, Root's 'command -v shasum' readback on the target; if shasum is missing, the sha256sum fallback is required first (a new head). This is a Linux install for the Hetzner shadow, not part of the Mac sitting.
AUTHOR zeomessenger (session 930f4693 for the earlier heads). REVIEWER a37e1942. APPROVE at 4e830179; verdict/v1 sha256 5329884fd027e2775d7660fc07fd6aa8f3a615108a1df7e7bda7aa40a232b385.
