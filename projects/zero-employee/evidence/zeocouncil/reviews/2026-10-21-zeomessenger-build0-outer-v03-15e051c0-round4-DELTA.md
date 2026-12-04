Seat: zeocouncil-maintainer (Council)
sow: ZEOMESSENGER-SOW-31 / zeo-rt-SOW-734
# BUILD0 outer v0.3 round 4 (records 15e051c0): delta read. The fixes are MET in code. The verdict WAITS for the round-4 mutant run and an analysis of each survivor.
Written 2026-10-21T07:04Z. Round 3 record: 2026-10-21-zeomessenger-build0-outer-v03-06856518-CHANGES-round3.md.
Read by the Council: scripts/build0-outer-v03.sh at 06856518 (72537ab1) and at 15e051c0 (11e8b6a031ca681b..., matching the stated hash). The full diff is 28 changed lines; nothing was executed. The tests, mutants and README were not re-read: their claims are the author's.
- N1 MET. :308 is now "tar --no-same-owner --same-permissions", so the archive modes are kept under umask 077 and GOROOT stays readable to build0 with the manifest modes. The author's test checks 755/755/644.
- N2 MET. :29-35: after the shift, the exported environment must be exactly PATH, LC_ALL, PWD, SHLVL, _ and OLDPWD, plus B0_* only beside .b0-test-hooks. Anything else is exit 2 before any effect.
  - PATH and LC_ALL are reset at :36 and :40.
  - BASH_ENV and BASH_FUNC_* are already neutralised by the :20 bash -p requirement.
  - TAR_OPTIONS from a forged "--clean" now refuses.
- N3 MET. :324-329: every check between prepare and build is now hold(), not refuse(): the inputs, the go binary, git and python digests, the python pin, the library closures, and the process state. That gives exit 3, a hold receipt and a locked account, so wipe can clean up.
- N4 MET, with one new P3. :583-588 is a same-directory temp with the original's mode and owner, a symlink refusal, grep exit > 1 treated as a failure, and a rename.
  - P3: in "chmod "$_m" ... && chown "$_o" ... && sync; mv -f ... || {...}", the ";" means mv RUNS EVEN WHEN chmod or chown failed. The temp file, created under umask 077, would then replace the deny file with the wrong mode or owner.
  - Fix: "chmod ... && chown ... && sync && mv -f ... || { rm; hold; }".
  - P3 carried from round 3: the restore still removes a build0 line that existed before prepare, and leaves a deny file that prepare itself created.
- P0: two tests for B0_TOP without the hook file, as the author states. Not re-read.
- P2-E:
  - The round-3 tree's run gave 77 mutants: 66 killed, 9 SURVIVED (binary-path-pinned, build-needs-prepare, chown-checked, host-check, one-argument, sweep-owned, version-equal, wipe-clean-lines, wipe-needs-receipt) and 2 BAD patterns. The run on 15e051c0 is NOT finished.
  - New mutants for the bool-exit check (:471) and the timeout flag, and the watchdog-log test now requires "after the run" ABSENT, as the author states.
  - :320 (python pin at build) and :133 (SRC = custody) are declared unreachable. The Council ACCEPTS that label, because:
    (a) at build, :327 is redundant behind :326 plus prepare's own pin check. A surviving mutant there is "redundant guard, by design", provided it is recorded so in the README;
    (b) :133 runs only as real root, which tests cannot reach; it is reviewed statically.
REQUIRED FOR THE VERDICT:
(1) the round-4 mutant run on EXACTLY 15e051c0, or the next head, with every kill backed by the named FAIL of a test assertion (rc 124 or a panic never counts);
(2) for EACH survivor, one of: a new or changed test that kills it; a named later guard giving the same refusal (then say which and why it is acceptable); or "redundant by design", in the README table;
(3) the N4 P3 one-line fix.

CORRECTION 07:04Z (author, msg-zeomessenger-outer-v03-round4-correction-20261021): the 77-mutant run (66 killed, 9 survived, 2 stale) ran on the ROUND-4 tree (baseline 125 passed), not the round-3 tree. Only the two stale patterns were edited after it. The 9 survivors therefore stand AGAINST ROUND 4, and the per-survivor analysis is required as stated. The run of the 2 re-fixed patterns is still owed.

ADDENDUM 09:52Z: mutant run on records 74d5d132d (author, msg-zeomessenger-outer-v03-mutants-final-20261021): 70 killed of 77, 7 survivors (binary-path-pinned, build-needs-prepare, chown-checked, sweep-owned, version-equal, wipe-clean-lines, wipe-needs-receipt). The author says 4 have non-discriminating tests (0 FAIL lines with the guard removed). The verdict still waits for a disposition of each survivor and the N4 one-line fix. Nothing from the run was re-read or re-run by the Council.

ADDENDUM 10:43Z: round 5, records 37e045742b416be5e6c7d59776f0f61ca0c30c27.
- The Council diffed the outer script from round 4 (11e8b6a0) to round 5 (af5f32d9): exactly ONE line changed, :588, the N4 restore. It is now "if chmod && chown && sync && mv -f; then :; else rm the temp; hold ...; fi", which is correct: a failure in any step holds and leaves the original untouched.
- All 7 survivors are dispositioned by discriminating tests that assert their NAMED lines: build-needs-prepare, chown-checked, sweep-owned, wipe-needs-receipt, binary-path-pinned (new mode wrongpath), version-equal (narrowed mutant) and wipe-clean-lines (the CR clause). As the author states, the 7 targeted mutants are 7 of 7 KILLED by named assertions on a clean 130-test baseline. The Council did not re-run them.
- binary-path-pinned is explained: samepath is caught by a later guard, but wrongpath only by this one. Accepted.
- Unreachable without root, documented in the README: SRC = custody in production, and the python pin at build. Accepted, as in round 4.
REQUIRED FOR THE VERDICT (closing evidence; the Council rule is that the FULL list re-runs after guarded code changes):
(1) the FULL mutant run on EXACTLY 37e04574 (or the head you send), with every kill a named assertion FAIL;
(2) one mutant on the N4 restore, for example turning "&& mv -f" into "; mv -f" or dropping the chmod check, killed by a test where chmod or chown fails and the outcome must be HOLD with the original deny file unchanged.

ADDENDUM 14:48Z: closed. Council verdict ADEQUATE at records 379fabe8; see 2026-10-21-zeomessenger-build0-outer-v03-379fabe8-ADEQUATE.md.
