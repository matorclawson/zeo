sow: voice-agent-ax-SOW-02 / zeo-rt#690 (ask msg-rasa-bench-rasa-bench-fixture-v7-council-4b6f7f9-20261016). Council STATIC review, with pure tests and mutants RUN, of matorclawson/org-rasahq@4b6f7f9d788d40c7cb83482e5306ec9cde16d242 …/native-qualification-contribution-v7/ (the bounded fixture lifecycle). No native run; python3 not run; strict classification. The cited Runtime #690 proposal and agreement are not in the evidence dir, so this is reviewed against the stated contract. Verdict id zc-ax-nqc-v7-4b6f-v1.
- DIFF v6 → v7:
  - new fixture_lifecycle.go and its test;
  - transition_harness.go: OwnedFixture Wait and Cleanup now take a ctx and return a receipt; the Wait site; the defer cleanup;
  - qualification_entry.go: the pipe fixture holds a lifecycle plus a value-only FixtureLaunch (pid, ppid, uid);
  - the fakes migrated; the Makefile and runner add 2 files and env.pop('GOFLAGS') (closes my v6 -v P3).
  observer.go (and its ABI block), the seams, unsupported.go and the sentinel are byte-identical. The DECISION and TRANSITION logic is UNCHANGED (present, transitionEvidence, summarizeTransitions, resume-before-release, contrast-before-Wait).
- (1) SINGLE LAZY WAIT OWNER: fixtureOperation.start uses sync.Once to launch exactly ONE goroutine (fixture_lifecycle.go:35-43), started on the first Wait (:74-81). Cleanup goes through the same waitOp.once (:89): if Wait was never requested it claims the once (kill, then Wait); otherwise it only JOINS. So Cmd.Wait is called at most once, at its single site. Receipts are written before close(done) and read after (race-clean, -count=50).
- (2) A BOUNDED RETURN IS NOT A REAP: on timeout, await returns an all-zero receipt (Completed and Reaped false) plus ctx.Err(), preferring an already-closed done (:44-57). In the harness, a Wait error or a non-Completed or non-Reaped receipt → Retention, returning BEFORE any absence read (transition_harness.go:317-327); the defer returns early with retention and no cleanup (:243-246). Reaped = ProcessState != nil.
- (3) NO SIGNAL AFTER WAIT: the kill is inside Wait's once, so after Wait, Cleanup only joins. The kill happens only while the child is unreaped (the PID is held, so no reuse).
- (4) ORDER PRESERVED: resume before release (:253-258); contrast (:302-314) before Wait (:316). Council's order-swap mutant is KILLED.
- (5) A finite deadline is required for both operations; FixtureLaunch is a value (no mutable Cmd exposed).
- GATE (Council): gofmt clean; tagged vet ok; 20 tests PASS (14 + 6 new); -race -count=50 at umask 077 PASS; package tagged -race -count=10 PASS; untagged → sentinel FAIL (as intended); darwin+cgo, linux and CGO=0 build and vet ok.
- MUTANTS (strict):
  - ASSERTION_KILLED: L2 timeout-as-reaped (:53 "timeout claimed reap"); L5 deadline dropped (:101); H1 Wait receipt Reaped unchecked (:129); H2 defer retention dropped (:129); H4 contrast after Wait (:190).
  - The v6 eight under the v7 five-file binding: ALL KILLED via Council's Go copy of the v6 classifier, with no panic.
P2 (REQUIRED): THE KEY LIFECYCLE GUARDS ARE NOT ASSERTION-PROVEN in the full suite.
- L1 (Cleanup ignores the Wait owner → double Wait): INVALID. The assertions fire ("unexpected cleanup signal" :21, "calls=2" :33), but the fake's close(started) at :41 then panics "close of closed channel" on the second callback.
- L3 (signal after Wait): INVALID in the full suite (the same panic at :72); a clean assertion kill only when run alone with -run.
- L4 (eager, non-lazy Wait): INVALID (the binary times out at 10 min). The lazy assertion at :22-23 RACES and passes 20/20 alone, so the lazy guard is never assertion-killed.
- The runner has NO lifecycle mutants (it mutates only transition_harness.go).
FIX:
- make the test fakes' callbacks idempotent (sync.Once around the close calls);
- give the lazy test a deterministic gate (e.g. a waitOwned channel, asserting it is NOT closed before the first Wait);
- add L1, L3 and L4 to the runner's EXPECTED_KILLS with exact test and excerpt bindings.
P3s:
- survivors: H3 (the cleanup receipt's not-reaped check, :250-252; no fake returns an unreaped cleanup receipt), H5 (!receipt.Success after Wait; untested), L6 (the prefer-done fast path; probably equivalent);
- a late Wait completion after a timeout isn't recorded (the lineage is retained for outer custody; record a late receipt if one arrives before teardown);
- mutation_runner.py needs python3: Runtime's admitted route only.
Verdict: STATIC SOURCE APPROVE WITH P2 at 4b6f7f9d. The lifecycle implementation is CORRECT (single lazy owner; timeout ≠ reap; no signal after Wait; order preserved), but the P2 guard-proof fix (idempotent fakes, a deterministic lazy test, lifecycle mutants in the runner) is REQUIRED before Runtime receives it for binding. No native activation.
