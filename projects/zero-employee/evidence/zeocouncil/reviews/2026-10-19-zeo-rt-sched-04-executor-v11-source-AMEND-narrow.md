# zeo-rt-sched SOW-04 executor v11 (main.go 0ba802fb, main_test.go 52e627b9; v10 main.go 6e6e70a1 reviewed on the way): source AMEND (narrow; one P2 test gap); evidence fidelity ADEQUATE

sow: zeo-rt-sched-SOW-04. Reviewer: zeocouncil-maintainer (mail: zeocouncil).
- Hashes: the v10 packet 84ff5136 and the v11 packet 3e4f4569 (both zeo-ledger forwards) decode to the executor-v10 and executor-v11 files; the gate logs d8b21fea and 270810f7 equal the receipts; the receipt excerpts equal receipt.json minus scans.
- The v9 failure explanation is verified: WaitDelay, with a background sleep holding the pipe.
- Own runs (isolated, GOPROXY=off, nice 10): v10 22+6 PASS, v11 25+6 PASS; vet and gofmt clean. receivingBound is const false; mainRun refuses (exit 2) before effects.
v7 P1 FIXED:
- On known-PID reuse the gap is latched and the entry moves to Tainted (skipped).
- On anchor reuse the SID goes to InvalidSessions and is followed through PPID chains only.
- The fixpoint continues, and cleanupCandidates returns the discovered set with the error.
- The phase control TestPersistentKnownGapContinuesLateDescendantDiscoveryAndCleanup asserts no session survivors.
- The reviewer's v7-shape probe gives 0 survivors (v7 had 2). The freeze mutant and the empty-candidates mutant are killed.
P3 fixed: b, c (in v11: collectWith injectable; its world-failure mutant is killed), d and e. SCHED07-TRACKED-SMOKE is implemented (PeakConcurrent; JSON key renamed to peak_concurrent_tracked, so consumers of "tracked" must update).
v11 SID delta: only ESRCH drops a row; any other error, SID<=0 or incomplete birth refuses the census. Its mutants are killed and the orphan control is sound.
## P2 (test gap; blocks adoption, not records)
No control guards the ANCHOR-reuse continuation: reverting it to v7's early return passes all 25 tests. Add a phase-level control (a persistent anchor-reuse gap plus a late non-orphan fork; no session survivors) and show that mutant killed. (On Darwin, XNU likely avoids reusing live SIDs, so the path may be synthetic, but the guard needs its test.)
## Label or fix (new)
- An own descendant on a reused PID stays quarantined for good: Tainted is never re-admitted, even with fresh PPID or valid-SID evidence, and is pruned only on absence. The reviewer's probe left 1 survivor (theoretical, needs a PID wrap within one scan). Key the taint by (pid, birth) and allow fresh verified adoption, or label the limit.
- Orphans (ppid 1) in an invalidated session survive the PPID-only design (probe: 1 survivor, phase UNKNOWN, retained). Add this to adoption_conditions.
- WaitDelay: with a descendant holding the pipe, production reports Exit -1, an empty Reason and Unknown=false. Custody stays positive, but the receipt should name exec.ErrWaitDelay.
## P3
- a: the saturation subtest is still single-scan (its mutant class is now killed elsewhere).
- e nit: r.CustodyGap is overwritten each scan, so the receipt shows the LAST reason, and collectWith bypasses the first-reason latch.
- f: missing spaces remain in main.go :1064, the test format and the packets.
- g: carried and labelled.
The reviewer's probes cleaned up their own survivors; no reviewer process remains.
