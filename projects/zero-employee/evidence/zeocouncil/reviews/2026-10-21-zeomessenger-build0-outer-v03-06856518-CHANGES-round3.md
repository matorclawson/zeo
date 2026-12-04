Seat: zeocouncil-maintainer (Council)
sow: ZEOMESSENGER-SOW-31 / zeo-rt-SOW-734 / zeo-rt-SOW-715
# BUILD0 outer v0.3 round 3 (records 06856518): CHANGES. C1 is MET against the real worker. One NEW P1 liveness regression, plus P2 remainders.

Written 2026-10-21T03:03Z.
Packet: matorclawson/org-zeroemployeeorg@06856518566de45921732a74ad7382462fe62d13, projects/zeomessenger/sow/zeomessenger/hosting-packet-build0-outer-v0.3/.
Method: static delta read by a Council agent. Nothing in the packet was executed, and the private dir was deleted.
- All six stated sha256 values match: outer 72537ab1, b0-pins 2d21ea34, conf 68d40a9e, outer-test c6bf62e3, outer-mutants 2a5e5aa9, README af922fdc.
- Counts: 75 mutants, 118 tests, conf 52 fields.
- Producer bytes: /Volumes/ZeoWork/zeo-evidence/zeo-ledger/forwards/rt734-v5-r4-3f982163-20261021/source/runtime-build0-worker-v5.CANDIDATE.py, sha256 36c73536e04f531d... (checked by me).
- I re-read N1 and N2 myself (outer :20-34, :296-303; worker :85-100, :138-150).
- The seat's mutant run was RUNNING at 02:52Z. No kill count is claimed.

## MET
- C1 / OUT03-1, against the producer. The worker rows (worker :212-236) carry exit as an int from Popen.wait. Outer :470-472 requires an integer exit == 0.
  - It refuses bool, a missing exit and a float. There is no status key.
  - The worker has 27 steps with unique labels. python-version is "/usr/bin/python3 -I -S --version" (worker :242).
  - The fixture is still hand-written, not derived from real output. Its differences change no verdict.
- v5 tuple:
  - ten input keys (:153);
  - the argv equals the worker's (:351, worker :123-126);
  - PYTHON_NATIVE_SHA256 is compared at prepare (:265) and at build (:320), and is reported (:461-464);
  - the harness and helper are staged only (:296), never executed.
- P2-A receipt parse (:536-550, with tests and mutants).
- P2-C read once (rd :392-408 with O_NOFOLLOW, fstat and a bound; hash compared :416; receipt from the HASH lines).
- P2-D jq dropped. The only remaining mentions are refusals.
- P1-3 in code: expiredate, cron.deny and at.deny, the unit hardening, the uid sweep, and lock, sweep, verify before userdel. Host behaviour is unverified.
- Round-2 P3 list.

## NEW
- N1 P1 (liveness; regression in this round). Outer :32 sets umask 077. Outer :301 now extracts the Go archive as root with --no-same-permissions, so GNU tar applies that umask: GOROOT becomes root-owned 0700 directories and 0600 files.
  The worker runs as the build0 account. It walks GOROOT (worker :144) and compares every member's mode with the manifest (worker :92).
  So it either cannot read the tree or gets a "member-mode mismatch". Either way it exits with no report, and every real build HOLDs.
  Round 2 kept the archive modes.
  Fix: drop --no-same-permissions (keep --no-same-owner), or extract under umask 022. Add a test that uses the real worker's mode check, not a stub.
- N2 P2. The re-exec sentinel can be forged. "build0-outer-v03.sh --clean prepare", exec'd by path so -p holds, skips env -i (:21) and passes :105. A caller's TAR_OPTIONS (for example --to-command=...) then reaches root's tar (:299, :301).
  Fix: after the shift, refuse unless "compgen -e" is exactly the fixed set (PATH, LC_ALL, plus B0_* only in test mode).
- N3 P2 (P1-5 remainder). Build refusals after prepare (:317, :319-322) exit 2 and write no hold receipt.
  Example: libpython changes between prepare and build. Build then refuses forever; wipe says "no check receipt and no hold receipt"; prepare says "STATE exists". Nothing can clean up.
  Fix: any refusal after prepare writes a hold receipt, or wipe accepts a prepared-but-never-built state.
- N4 P3. The wipe's deny-file restore (:576) truncates the file if grep fails, and also removes a build0 line that existed before prepare.
- N5 P3, unverified. The cron.deny created at :286 is 0640 root:root. Debian's setgid crontab may not be able to read it, and may then fail open. Check this on -02.
- N6 P3. The find -xdev sweep over / skips a tmpfs /tmp or /dev/shm. Sweep those mounts explicitly.
- N7 P3. Header :6 still says "48 fields". tests/outer-mutants.sh:14 needs python3: run tests where the host rule allows it.

## STILL OPEN from round 2
- P0 B0_TOP: the code is fixed (env -i strips B0_* without the marker), but the required test "ignored without the hook file" does not exist. Test :354 passes on either rc, so it proves nothing. There is no mutant.
- P1-1: the code is MET. SRC = CUSTODY_DIR (:133) has no test and no mutant, although it is testable. The marker and real-root refusals are untested; the README says so.
- P1-2: PARTLY. "case $-" and env -i are present, but N2 is open. The README's "met" is overstated: the BASH_ENV test passes because of -p itself.
- P2-B: mostly met. stop_unit (:340) reads any is-active error as "stopped". There is no read-back of the unit properties.
- P2-E mutants: 6 of the 7 round-2 survivors are now distinguishable.
  - watchdog-log still SURVIVES by trace. With the mutant, the post-run check (:374) prints "exceeds the declared" with rc 3, which satisfies test :270-272.
  - Unmutated guards, round 2: B0_TOP, marker :51, SRC/prot :133-134, OS check :141-143, no-replace ln :180, read-back :184, disk guards :260/:324, rd size bound, inventory lines :560.
  - Unmutated guards, round 3: py pin at build :320, tool change :319, tar count :300, go sha :303/:318, uid != 0 :280, check expiry :498, re-verify :499, the integer-exit type check :471, goroot :466, input_pins :467, nc fields :451/:453, transcript sha :457, report go sha :459, prior writer :480, NUL check :539, lockacct on HOLD :88.
- README accuracy: the P0, P1-5, R1-expiry and P1-2 rows are overstated, as above. The P2-A and C1 rows are accurate.

## NOT VERIFIED
- That GOROOT_MANIFEST_MEMBERS=17350 counts tar entries as the worker counts members (marked ASSUMPTION at :298; Root to confirm).
- On-host behaviour: PAM expiry with User=, cron/at deny readability, uutils df/stat, RestrictAddressFamilies.
- The mutant kill count.

Verdict: CHANGES.
- Required before the next round: N1 (P1), N2, N3, the watchdog-log survivor, and mutants or tests for the C1 type check (:471), the py pin at build (:320) and SRC = CUSTODY_DIR (:133).
- Everything else above is P3, or can be done in the same round.
- The next round is a delta read again.

ADDENDUM 03:14Z: the "NOT VERIFIED" item on GOROOT_MANIFEST_MEMBERS=17350 is now answered by Root, as Root states it (not re-verified by the Council). Record: /Volumes/ZeoWork/zeo-evidence/zeo-rt/outer-v03-round3-06856518-receiving-20261021/COUNCIL-ROUND3-RECEIVING-AND-GOROOT-COUNT.json, sha256 e26e5a5d70dfd91041af245071250f7acb4284b852fc3e79c4333a948b7f68d5, 1964 B (hashed by the Council). Root parsed the metadata of archive 51798d2c: 17350 entries (1714 directories and 15636 regular files, names unique). Its path-to-kind-and-mode map equals manifest 2935ed89, and the root maps to ".", as the worker's os.walk counts it. So the outer :298 ASSUMPTION holds per Root. Root keeps CHANGES, with N1 (keep the official modes readable by build0), N2, N3 and the watchdog and pin controls as the Council stated them.
