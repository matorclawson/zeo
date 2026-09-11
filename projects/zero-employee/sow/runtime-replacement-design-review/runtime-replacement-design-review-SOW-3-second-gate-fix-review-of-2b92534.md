---
sow: runtime-replacement-design-review
n: 3
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: ESCALATION
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-replacement-design-review-SOW-2-diff-and-proof-causality-grading-of-b80221b.md
restaufwand: 4
done_when: "Master/Principal accepts or rejects this grading of commits 7e7d40b/8a23718, and the Phase-C rehearsal-coverage gap in SOW-09 s8 is either accepted as a named limitation or answered with a revised rehearsal plan - grep ruling/ or a coordinator message citing this SOW's n is the stopping predicate"
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5 directive (Principal msg_b931756b item 4): re-review the corrected replacement diff (candidate 2b925345, relevant commits 7e7d40b and 8a23718) independently, explicitly framed against the lesson that this stream's own prior ACCEPT on b80221bd construction-graded sound but then failed the isolated gate - grade whether the absence-vs-unreadable fix is complete beyond its one site, whether Scenario A's control now differs from the test case in exactly one variable, whether the three orphan states are genuinely distinguishable by code rather than merely named, whether the EXCLUSIVE_SEATS bounded window would actually hold once wired, and whether SOW-09 s8's four-phase plan is written from observation or from code reading"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: ba79b99f6c68f3d55555f1f0be2eb6c8ac59f0530
last_head_work_repo: 2b9253459077738372b178535dfadecbf2ef00e5
issue_first: true
ledger:
  - claim: independent-review-not-a-sparring-verdict
    state: FINDING
    commit: none
    check: "none - carried forward unchanged from SOW-1/SOW-2. Credits none of this grading to the retired Runtime Sparring (zeoruntime-sparring-g5), per RULING-361 line 7 ('resolve before spawn')."
    gate: "none - identity/attribution statement"
  - claim: absence-vs-unreadable-fix-exhaustively-swept-no-second-instance-found-in-reachable-code
    state: FINDING
    commit: none
    check: "grep -rn ReadPrivateDocument (25 non-test call sites) and grep -rn IsNotExist (60+ hits) across the whole module, then every ReadPrivateDocument call site in internal/terminalactivation, internal/service and cmd/zeo (this design's entire reachable footprint) read in context. Two safe patterns confirmed present everywhere else: (a) collapse-without-distinguishing (Plan(), LoadSpec(), LoadRestoration(), WritePrivateArtifact's conflict check - never attempt os.IsNotExist on ReadPrivateDocument's own error, treat every failure as one generic sentinel), or (b) the CORRECT idiom already established pre-this-feature in allocation.go (lines 116-119, 137-147) and workspace_retirement.go (lines 98-104, 116-126) - call ReadPrivateDocument first, and on failure run a SEPARATE, FRESH os.Lstat to determine absence vs. unreadability, never testing os.IsNotExist on ReadPrivateDocument's own collapsed error. Zero instances of the actual bug pattern (os.IsNotExist tested directly against a ReadPrivateDocument-returned error) exist anywhere else in this design's reachable code. cmd/zeo/project_prepare.go and cmd/zeo/terminal_prepare.go's ReadPrivateDocument calls also collapse without distinguishing, same safe pattern. The fix at seat_replacement.go:197-206 is the only site that needed it and the only site that had it wrong."
    gate: "grep + read of every non-test ReadPrivateDocument call site across internal/terminalactivation, internal/service, cmd/zeo at work_repo 2b92534; packages owned by other streams (nativeci, localci, migrate, delivery, consolegeometry) were grepped for the same pattern and not found, but are outside this design's reachable footprint and outside this review's circle of control regardless"
  - claim: scenario-a-control-now-differs-from-the-test-case-in-exactly-one-variable-confirmed-by-trace
    state: FINDING
    commit: none
    check: "traced both fixtures' journal states at the moment rotate() is invoked, variable by variable. Replaced fixture: Master-original=Retired, Master-successor=Activated(alive, real /bin/sleep child), Sparring-original=Activated(alive, survivor). Control fixture (rebuilt via the same replacementFixture+activateSeat+retireSeat helpers, ReplaceSeatIdentity never called): Master-original=Retired, Sparring-original=Activated(alive) - no successor, no ledger entry. Old-35's advanceGeneration reads ONLY restoration.Specs()'s two ORIGINAL specs (confirmed byte-identical to 273dd90 across three review rounds now) - from that binary's own observable surface, the replaced and control fixtures present IDENTICAL two-spec states (one Retired, one Activated); the successor's existence is the ONLY variable that differs, and it is precisely the variable under test. Each replacementFixture(t) call uses its own t.TempDir()-scoped root so the two fixtures never share storage despite both plans using the fixed id 'runtime' from projectFixture."
    gate: "read of TestOldBinaryScenarioARefusesOnSurvivorLivenessNotLedgerAwareness in full at work_repo 2b92534, cross-referenced against replacementFixture/activateSeat/retireSeat's own bodies; no execution"
  - claim: three-way-orphan-classification-genuinely-discriminating-not-merely-named
    state: FINDING
    commit: none
    check: "OrphanedSeatReplacements now calls launches.Status(replacement.ConsoleID) per finding and branches on the result: Retired to RESOLVED, any other live state to LIVE_HAZARD, activation.intent_missing (the STORE's own dedicated, uniquely-valued not-found sentinel - confirmed by reading Store.current's exact two return paths, never returned for any other failure class in that function) also to RESOLVED, any other read failure to UNKNOWN. Both consuming tests were verified to assert DIFFERENT expected values on DIFFERENT underlying conditions, not the same shape twice: TestOrphanedSeatReplacementsDetectsGenerationMismatch (successor bootAndRetire'd - genuinely retired) asserts Status==RESOLVED; TestOldBinaryScenarioBAdvancesBlindAndDetectionCatchesIt (successor launched, activated, left alive, never retired) asserts Status==LIVE_HAZARD. This is the actual discriminating pair this stream's SOW-1 finding demanded - two tests producing two different, correct classifications from two different real conditions, not one shape asserted twice. Minor, non-blocking style note: the intent_missing branch matches on serr.Error() (a string comparison) rather than a typed sentinel/errors.Is - lower-grade fragility than the bug being fixed (Store.current's error is a dedicated, single-purpose sentinel, never a collapsed one, so the comparison is currently safe) but worth a future errors.Is migration."
    gate: "read of OrphanedSeatReplacements and Store.current (store.go) at work_repo 2b92534, plus both citing tests' full bodies; no execution"
  - claim: exclusive-seats-window-semantics-sound-in-structure-one-real-test-defect-and-one-soft-bound-found
    state: FINDING
    commit: none
    check: "register()'s polling loop re-evaluates list_instances(corpus) fresh each iteration and correctly exits early once the peer list clears, confirmed structurally sound for the intended semantics (a caller that opts in succeeds once the stale peer is actually reconciled, within the window). REAL DEFECT FOUND, not present in the reviewed prose: test_register_still_refuses_once_the_window_expires (tests/test_relay.py) passes sleep=lambda seconds: None - a true no-op that never advances any clock. Because the loop's own exit condition (time.monotonic() >= deadline) is checked against REAL wall-clock time, and NOTHING in this test advances it except the literal passage of time, this test does not run instantly the way test_register_reconciles_within_window_before_refusing does (whose fake_sleep calls the real relay.retire() and thereby changes the CONDITION being polled, not the clock) - it busy-spins on real disk I/O (list_instances) until reconcile_window_seconds=2.0 of ACTUAL wall-clock time has elapsed, contradicting the code's own comment ('sleep is injectable so a test never actually waits in wall-clock time') for this one test specifically. This would not show as a failure (the assertion is still correct, just slow) and is exactly the class of thing invisible to a green pytest summary in a 1191-test suite, which is the caution this round was framed around. SOFT BOUND, separately: if a future caller sets reconcile_poll_seconds greater than reconcile_window_seconds, the loop can oversleep by up to one full poll interval past the nominal window before the deadline check is next evaluated - a minor imprecision (harmless at the tested 12.0s window / 1.0s poll ratio) but the window is an approximate, not a hard, upper bound and should be documented as such if wired with different values later. ADVERSARIAL CHECK PERFORMED AND CLEARED: verified fake_sleep's call to the real relay.retire() in the OTHER test does not raise via its provisioning.retire_instance side effect for a synthetic, never-provisioned instance id - provisioning.py's retire_instance returns [] cleanly when no receipt directory exists, confirmed by reading it directly rather than assuming the mock is safe."
    gate: "read of register()'s loop (relay.py) and all three new tests (test_relay.py) at work_repo 2b92534; read of provisioning.retire_instance to rule out a raise in the other test's fake_sleep; no execution, no pytest run"
  - claim: sow09-s7-honestly-self-labeled-as-code-reading-s8-phase-c-rehearsal-has-a-structural-coverage-gap-on-the-single-riskiest-claim
    state: FINDING
    commit: none
    check: "SOW-09 s7's four boundary answers are each explicitly marked 'source read only... no live command issued' in their own ledger check text - self-aware, not overclaimed as observation. s8 Phase A's inertness claim (new source on disk cannot alter an already-running process's compiled behavior) is code-reading but near-tautological given how compiled binaries and OS process memory work, not a claim that needed runtime observation to trust. Phase B's Developer-ID-vs-ad-hoc consent comparison is explicitly hedged in the SOW's own text as 'a route to evaluate, not a proof' - also self-aware. THE GAP: Phase C's rehearsal (i)-(iii) verifies the NEW code path only - the successor's own boot, ConsoleProject's fallback, and a revert-back sanity check - and never verifies the single fact Master's message specifically flagged as inferred-not-demonstrated: that a full daemon restart correctly reattaches ALL PRE-EXISTING LIVE PANES without disturbance. That verification is deferred entirely to Phase D, which runs only AFTER the real, live transition - the one environment where a failure would actually cost something. A 'disposable, non-live environment' (Phase C's own description) structurally cannot contain the real 31 panes to rehearse their reattachment against, so this is not an oversight fixable by trying harder in the existing plan - it is a gap in what a disposable rehearsal CAN cover at all, as written. Phase D's own language ('recovered OR were individually reattached by their own supported procedure') uses 'or' precisely because which of those two outcomes actually happens is not established ahead of time by anything in Phase B or C - it will be discovered live. This is the single largest 'inferred rather than demonstrated' claim in the whole plan, and it is exactly the one the plan defers past the point where a bad answer is still cheap."
    gate: "read of SOW-09 s7-s8 in full, ledger entries cross-checked; a constructive settling step (synthetic decoy panes registered in the same terminal-activation journal shape as real seats, added to the disposable rehearsal environment specifically to exercise the daemon-restart reattachment mechanism before any live transition) is proposed, not built"
---

# SOW-3 — Second gate-fix review: candidate `2b925345`, commits `7e7d40b`/`8a23718`

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** RULING-REQUESTED (lifecycle: ESCALATION)

Supersedes SOW-2 (append-don't-revert). **This is still not a Sparring
verdict** — SOW-1 s0 stands, RULING-361 not re-litigated. **No push to
`work_repo` was performed this round**, per the coordinator's explicit
boundary change (the standing pre-push hook running the full Python suite
on this host is a RULING-435 host-isolation-boundary breach regardless of
being hook-invoked) — every finding below is from reads and `git diff`
against the already-pushed `2b9253459077738372b178535dfadecbf2ef00e5`.

## 0 — What a construction review can and cannot see, applied this round

The prior ACCEPT on `b80221bd` graded correctly against everything a static
read could show and still missed a bug the isolated gate caught by actually
running the suite. That is not evidence the construction review was
worthless — it is evidence of exactly where its blind spot sits: a static
read can confirm a mechanism is *structured* to do the right thing; it
cannot confirm the mechanism *executes* the right thing on the actual
runtime paths a test exercises, because this review never runs `go test` or
`pytest`. This round's method changes accordingly: instead of reading one
fix site and calling it done, item 1 below is graded by an *exhaustive
sweep* of every structurally-similar call site this design's own reachable
code contains, specifically because "read the one place I already know
about" is precisely the failure mode that let the original bug through
construction review the first time. Item 4 is graded the same way — not by
reading `register()`'s new loop in isolation, but by tracing what its own
*test* actually does when run, which is where the one real defect this
round found (§4) was located.

## 1 — The absence-vs-unreadable fix: complete, not just correct at its one site

Root cause confirmed exactly as SOW-09 states: `seatprofile.
ReadPrivateDocument` collapses every failure into one flat sentinel by
design, so `os.IsNotExist` on it is always false. The fix moves the
existence check to a fresh `os.Lstat` before the read.

**Swept the whole module, not just re-read the fixed line.** Every
non-test `ReadPrivateDocument` call site in this design's reachable
footprint (`internal/terminalactivation`, `internal/service`, `cmd/zeo`)
was read in context. The only two patterns present anywhere else are both
safe: collapse-without-distinguishing (the majority — `Plan()`, `LoadSpec()`,
`LoadRestoration()`), or the correct fresh-`Lstat`-after-failure idiom
already established in `allocation.go` and `workspace_retirement.go`
**before this feature existed** — this stream's own new code was the
outlier, not the norm it was written against. No second instance of the
actual bug (`os.IsNotExist` tested directly on a `ReadPrivateDocument`
error) exists anywhere reachable from this design.

## 2 — Scenario A's control: exactly one variable, confirmed by trace

Traced both fixtures' journal states at the moment `rotate()` runs, not
accepted from the diff's own comment. From old-`35`'s own observable
surface (`restoration.Specs()`'s two original specs only), the replaced and
control fixtures are now identical in every respect except whether a
successor/ledger entry exists at all — which is exactly the variable this
test exists to isolate. The independent, separately-rooted fixtures avoid
any storage collision despite sharing a fixed project id.

## 3 — Three-way orphan classification: genuinely discriminating

Confirmed by reading `Store.current`'s own two return paths that
`activation.intent_missing` is a dedicated, uniquely-valued sentinel — never
returned for any other failure class — so treating it as `RESOLVED`
alongside a confirmed `Retired` state is sound, not a second instance of
the collapsed-sentinel bug. The two consuming tests assert **different**
expected statuses against **different** underlying conditions
(`RESOLVED` for a properly-retired successor, `LIVE_HAZARD` for one left
alive) — this is the actual discriminating pair SOW-1 demanded, not the
same finding shape reused twice with a new label painted on.

## 4 — `EXCLUSIVE_SEATS`: sound in structure, one real test defect found

The polling loop's structure is correct: it re-reads `list_instances` fresh
each iteration and exits once the peer clears, which is what "would the
bounded behavior hold once wired" requires as a baseline. Grading it by
tracing what the tests actually *do*, not just what the loop's code reads
as, found one real defect and one soft-bound imprecision, detailed in the
ledger claim above:

- **`test_register_still_refuses_once_the_window_expires`'s `sleep=lambda
  seconds: None`** does not mock time — it removes the only thing that
  would make the loop exit *quickly*, leaving `time.monotonic()`'s real
  elapse as the sole exit condition. The test will busy-spin for
  approximately its own `reconcile_window_seconds` (2.0s) of real wall
  time before its assertion is checked. The assertion is still correct;
  the test's own promise of never waiting in wall-clock time is not kept
  for this one case, and nothing in a green suite run would surface that —
  it would just be one slow test among 1191.
- **The window is an approximate, not a hard, upper bound** if
  `reconcile_poll_seconds` is ever set larger than
  `reconcile_window_seconds` — worth documenting once wiring gives an
  operator a reason to choose those numbers themselves.

An adversarial hypothesis raised against the OTHER new test (does the real
`relay.retire()` call inside its `fake_sleep` raise via a provisioning
teardown side effect for a synthetic instance?) was checked and cleared:
`provisioning.retire_instance` returns cleanly when no receipt directory
exists, which is the case for a bare-registered test instance.

## 5 — SOW-09 §7/§8: honestly labeled, one structural rehearsal gap

§7 is explicitly self-labeled as code-reading in its own ledger text — no
overclaim found. §8 Phase A's inertness claim is code-reading but
near-tautological (new files on disk cannot alter an already-running
process's memory) and Phase B's signing-route comparison is already hedged
as "a route to evaluate, not a proof" in the SOW's own words.

**The gap:** Phase C's rehearsal, as specified, verifies only the new
code's own path (successor boot, `ConsoleProject` fallback, revert-back
sanity). It never verifies the fact Master's message named directly — that
a full daemon restart is *survivable* for the other, unrelated live panes
it also restarts — because a "disposable, non-live environment" cannot, by
construction, contain the real 31 panes whose reattachment is the actual
risk. That verification is deferred to Phase D, which runs only after the
live transition has already happened. Phase D's own "recovered OR were
individually reattached" phrasing is itself evidence the mechanism's
outcome is not known ahead of time. **Proposed, not built:** seed the
disposable rehearsal with synthetic decoy panes — journal entries in the
same terminal-activation shape as real seats, registered but not tied to
anything live — specifically to exercise the restart-reattachment mechanism
generically before the live transition, rather than learning it for the
first time on the panes that matter.

## 6 — Verdict

**ACCEPT** the Go-side gate fixes (`7e7d40b` — items 1–3). **ACCEPT** the
Python scope extension's structure (`8a23718`), **with one condition**: fix
`test_register_still_refuses_once_the_window_expires`'s busy-spin before
this is called complete, since it currently contradicts its own documented
guarantee. **HOLD** on §8's Phase C being read as a sufficient rehearsal
plan until the reattachment-coverage gap in §5 is answered — this is a
condition on the *future transition plan*, not a blocker on this diff's own
correctness, and nothing in this round found reason to doubt Phase A/B's
own content.

## 7 — restaufwand

1. Fix the busy-spin in `test_register_still_refuses_once_the_window_expires`
   (mock the clock alongside `sleep`, or restructure so a no-op sleep still
   exits promptly).
2. Document the reconcile window as an approximate, not hard, upper bound
   when `reconcile_poll_seconds` is exposed to a caller who might set it
   larger than the window.
3. Extend Phase C's rehearsal plan (or explicitly accept the gap as a named,
   Master/Principal-owned risk) to cover daemon-restart reattachment of
   pre-existing panes before any live transition, per §5.
4. Everything SOW-09 §10 already names as open (isolated `make verify`, the
   real old-binary proof run, the wiring of `reconcile_window_seconds` into
   an actual caller, Phase B's artifact) remains owed to Principal's
   isolated worker or to Master's stable-runtime-identity unit, unchanged
   by this round.
