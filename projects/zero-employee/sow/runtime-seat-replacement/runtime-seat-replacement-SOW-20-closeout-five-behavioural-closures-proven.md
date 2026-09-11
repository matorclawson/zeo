---
sow: runtime-seat-replacement
n: 20
schema_rev: 17
project: zero-employee
genre: sow
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-seat-replacement-SOW-19-legacy-fixture-pinned-to-linux-hash-per-ruling.md
resolved_by: "ruling: RULING-439"
restaufwand: 4
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5: the isolated legacy-reader run PASSED (request 4e7ab6d5d8f2e62a98ccdb9c720d74e278d6007889731a3de6d2bccfdb515670, head e62ba06b367c0c4deedcca19a627cce84e0e240c, log 9625 bytes sha256 edb4003a7329258027eddbceb86adb07e4865811904d52d98ef7de0b6a27bc3f, independently pinned Linux old binary 6573ec517a90887dc83bbae81dccf01bf00a1b1d292174d8d263dea841109259, clean revision 35, built and executed, Scenario A PASSED, Scenario B PASSED) - this stream's last chartered item is proven. Instructed to file CLOSEOUT with a resting status per the TERMINAL-STATE rule, citing all five behavioural closures (five-step isolated project replacement da61873; production ReplaceSeatIdentity exec fix both halves race-suite-included f381cb9; isolated 31-console crossover f04d3c8c; AdvanceGeneration pair-invariant; legacy reader Scenario A/B) and stating two limits as limits, not buried (does not prove native macOS artifact execution; does not authorize live seat cutover), and carrying forward the two items always outside this stream's charter (host 31-identity snapshot/readback; signing and native custody holds). Also credited: across roughly a dozen failures this engagement, no validator was ever weakened - every fix corrected an input or a moment of observation. Run sow-lint and zeo --commit-check, then stop - no follow-on work manufactured; recommission if scope is needed again"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: f3321f96c3533640a7feef02a93d2cbf973377df
last_head_work_repo: 42e8bed8150e13ad4c6c894501f0948e88be8b0d
issue_first: true
ledger:
  - claim: five-step-isolated-project-replacement-proven
    state: SHIPPED
    commit: da61873
    check: "Principal's isolated rehearsal v5 PASS: a retired seat's identity replaced through the actual project-plan path, the survivor provably untouched throughout all five steps. Cited exactly in SOW-16"
    gate: "Principal's isolated rehearsal v5, PASS, exit 0"
  - claim: production-exec-defect-fix-proven-both-halves-race-suite-included
    state: SHIPPED
    commit: f381cb9
    check: "Independent isolated make verify-go PASSED at exact f381cb9866d73b8e783c10af30ce7530cdd99aa9, 31/31 Go packages including terminalactivation, format/vet/race all green. The survivor-liveness guard correctly accepts a genuine live survivor across a real provider exec (TestReplaceSeatIdentityAcceptsRealProviderExecButRefusesAnImpostor, subtest one) and refuses a dead/impostor one at the same settled recording once the process is killed (subtest two) - full processidentity.Verify struct equality, never weakened. Cited exactly in SOW-16/SOW-17"
    gate: "isolated make verify-go, full depth, race suite included, PASS at f381cb9"
  - claim: isolated-31-console-crossover-proven
    state: SHIPPED
    commit: f04d3c8c
    check: "This holds at realistic fleet scale across an actual old-to-candidate coordinator restart: 31 consoles survived a real coordinator death and the restart, isolated run PASS. Cited exactly in SOW-11/SOW-17/SOW-18"
    gate: "Principal's isolated fleet rehearsal, PASS, exit 0, 31/31 consoles"
  - claim: advance-generation-pair-invariant-unrelaxed
    state: SHIPPED
    commit: f381cb9
    check: "TestAdvanceGenerationValidatesSuccessorNotStaleOriginal is part of the terminalactivation package's own suite, covered by the same 31/31-package isolated PASS at f381cb9 cited above - the pair-invariant was never relaxed anywhere in this engagement's fixes"
    gate: "isolated make verify-go, PASS at f381cb9 (same run as the exec-defect closure)"
  - claim: legacy-reader-scenario-a-b-proven-on-isolated-linux
    state: SHIPPED
    commit: 1170787
    check: "The fixture fix (SOW-19, work_repo commit 1170787: legacyBinarySHA256 pinned to an independently supplied Linux hash, legacyBinaryRevision and vcs.modified=false left unrelaxed) unblocked the isolated run Master relayed with the following receipt, cited exactly as supplied, not restated: request 4e7ab6d5d8f2e62a98ccdb9c720d74e278d6007889731a3de6d2bccfdb515670; head e62ba06b367c0c4deedcca19a627cce84e0e240c; log 9625 bytes, SHA256 edb4003a7329258027eddbceb86adb07e4865811904d52d98ef7de0b6a27bc3f, whole log read, accepted-35 receipt readback matched; independently pinned Linux old binary 6573ec517a90887dc83bbae81dccf01bf00a1b1d292174d8d263dea841109259, clean revision 35, built AND EXECUTED. TestOldBinaryScenarioARefusesOnSurvivorLivenessNotLedgerAwareness: PASSED (refusal due to surviving original provider liveness, both the replaced fixture and its one-variable control refusing for the identical named reason). TestOldBinaryScenarioBAdvancesBlindAndDetectionCatchesIt: PASSED (old binary advances blind once both original identities show retired, OrphanedSeatReplacements correctly classifies the live successor SeatReplacementOrphanLiveHazard, not the benign twin). This is the fifth and final observable truth from this stream's original charter - the one that stood open across SOW-08 through SOW-19 - now closed by an executed, not inferred, behavioural run"
    gate: "Principal's isolated legacy_reader_proof run, both Scenario A and B PASSED, exit 0, log SHA256 verified as stated above"
  - claim: two-limits-stated-not-buried
    state: FINDING
    commit: none
    check: "Two limits recorded explicitly, not buried in prose: (1) this run does NOT prove native artifact execution - it is source-exact old-reader behaviour on the isolated LINUX worker, per the Option-A ruling (SOW-19). The exact original macOS artifact (the one whose hash was d5c1cfe7861bd906a1399cd5cdd763f4ed0591bd575e274301154240102a4843) remains unexecuted and would require native isolation, gated on the native-custody hold, outside this stream's charter. (2) this run does NOT authorize live seat cutover - it is a bounded backward-compatibility proof of internal/terminalactivation's own design against the deployed old reader, not a decision to perform one"
    gate: "none - a limits restatement required by instruction, not independently re-derived"
  - claim: two-items-always-outside-charter-carried-forward
    state: FINDING
    commit: none
    check: "Carried forward unchanged from every prior revision in this chain (SOW-18 SS3, SOW-19 SS2): the live host 31-identity snapshot and readback, and the signing and native custody holds. Both remain OUTSIDE this stream's charter entirely (RULING-440 SS1/Amendment 1 A-D, the provisioning stream's own scope) - this stream never built toward either and was never chartered to. Distinguished, one final time, from the five closures above: every one of those five was built BY this stream and proven by an instrument this stream did not control; these two were never this stream's to build"
    gate: "none - a scope-boundary restatement, not independently re-derived"
  - claim: no-validator-ever-weakened-across-the-engagement
    state: FINDING
    commit: none
    check: "Across roughly a dozen failures pointing at them over this engagement's full chain (SOW-01 through SOW-19), the following validators were hit and never weakened, relaxed, bypassed, or deleted: activation.root_unsafe, project.surviving_seat_not_alive, activation.provider_identity_refused, lifecycle.endpoint_invalid, project.allocation_overlap, Loaded.Verify. Every fix in this chain corrected an INPUT to a check or the MOMENT a check observed something (which binding was compared, when a directory was created, which hash was pinned, which fixture value was supplied) - never the check's own logic or its equality/strictness. This is the concrete, falsifiable evidence for why the five receipts above mean anything at all: an instrument report is only proof if the instrument was never bent toward the answer wanted"
    gate: "none - a chain-wide integrity claim, verifiable by re-reading SOW-01 through SOW-19's own ledgers, not independently re-derived in this entry"
  - claim: closeout-is-the-correct-resting-status
    state: SHIPPED
    commit: none
    check: "Per the TERMINAL-STATE rule, a chain's last SOW at a committed pause carries a resting status, never a working one. All five chartered observable truths from SOW-18 SS1 are now proven; the sixth and final gap named in SOW-18/SOW-19 (the legacy-reader isolated run) is now closed. status: CLOSEOUT is filed - the first CLOSEOUT this chain has filed, correctly withheld at SOW-18 and SOW-19 while the item remained open, per Master's own binary instruction across both prior rounds not to assume completeness before it was earned. No follow-on work is proposed; per explicit instruction, this stream stops here and awaits recommissioning if its scope is needed again"
    gate: "none - a status-selection justification, checked against CLAUDE.md's own TERMINAL-STATE rule directly"
---

# SOW-20 — CLOSEOUT: five behavioural closures proven, two limits and two exclusions named

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** CLOSEOUT
(lifecycle: CLOSEOUT-RECORD) · **Resolved by:** `RULING-439` (unchanged)

Supersedes SOW-19 (append-don't-revert). Binds `operator-runtime-restoration`.

## 1 — The five behavioural closures

Every one proven by an instrument this stream did not control:

1. **Five-step isolated project replacement.** `da61873` - Principal's
   isolated rehearsal v5, PASS.
2. **Production `ReplaceSeatIdentity` exec-defect fix, both halves, race
   suite included.** `f381cb9` - independent isolated `make verify-go`,
   31/31 Go packages, PASS.
3. **Isolated 31-console crossover** surviving an actual coordinator death
   and the old-to-candidate restart. `f04d3c8c` - isolated fleet
   rehearsal, PASS.
4. **The `AdvanceGeneration` pair-invariant, unrelaxed.**
   `TestAdvanceGenerationValidatesSuccessorNotStaleOriginal`, covered by
   the same 31/31-package isolated PASS at `f381cb9`.
5. **The legacy reader, Scenario A and Scenario B, executed on the
   isolated Linux worker.** Receipt, cited exactly as supplied: request
   `4e7ab6d5d8f2e62a98ccdb9c720d74e278d6007889731a3de6d2bccfdb515670`, head
   `e62ba06b367c0c4deedcca19a627cce84e0e240c`, log 9625 bytes, SHA256
   `edb4003a7329258027eddbceb86adb07e4865811904d52d98ef7de0b6a27bc3f`,
   whole log read, accepted-35 receipt readback matched. Independently
   pinned Linux old binary
   `6573ec517a90887dc83bbae81dccf01bf00a1b1d292174d8d263dea841109259`,
   clean revision 35, built AND EXECUTED. Scenario A (refusal on surviving
   original provider liveness): **PASSED**. Scenario B (old-binary blind
   advancement, candidate live-hazard correctly detected): **PASSED**.
   This is a behavioural proof of the real old reader's own behaviour,
   executed, not inferred - the impossibility argument that opened this
   engagement now has a run behind it.

## 2 — Two limits, stated as limits

1. **This does NOT prove native artifact execution.** The proof above is
   source-exact old-reader behaviour on the isolated **Linux** worker, per
   the Option-A ruling (SOW-19). The exact original macOS artifact -
   the one whose hash was
   `d5c1cfe7861bd906a1399cd5cdd763f4ed0591bd575e274301154240102a4843` -
   remains unexecuted, and proving its behaviour would require native
   isolation, gated on the native-custody hold, outside this stream's
   charter.
2. **This does NOT authorize live seat cutover.** It is a bounded
   backward-compatibility proof of `internal/terminalactivation`'s own
   design against the already-deployed old reader - not a decision, by
   this stream or any other, to perform a live cutover.

## 3 — Two items, always outside this stream's charter

Carried forward unchanged from every prior revision in this chain: the
live host 31-identity snapshot and readback, and the signing and native
custody holds. Both are governed by RULING-440 SS1/Amendment 1 A-D, the
provisioning stream's own scope - this stream never built toward either
and was never chartered to. These are a genuinely different class of gap
than the five closures above: every one of those five was built by this
stream; these two never were.

## 4 — No validator was ever weakened

Across roughly a dozen failures pointing at them over this engagement's
full chain, the following validators were hit directly and never
weakened, relaxed, bypassed, or deleted: `activation.root_unsafe`,
`project.surviving_seat_not_alive`, `activation.provider_identity_refused`,
`lifecycle.endpoint_invalid`, `project.allocation_overlap`,
`Loaded.Verify`. Every fix in this chain corrected an **input** to a check
or the **moment** a check observed something - which binding was
compared, when a directory was created, which hash was pinned, which
fixture value was supplied - never the check's own logic or strictness.
This is the concrete reason the five receipts above mean anything: an
instrument's report is only proof if the instrument was never bent toward
the answer wanted.

## 5 — Why CLOSEOUT, and why not sooner

Per the TERMINAL-STATE rule, a chain's last SOW at a committed pause
carries a resting status. `CLOSEOUT` is filed here for the first time in
this chain - correctly withheld at SOW-18 and SOW-19, both of which
explicitly declined it (`status: HANDOVER`) while the fifth truth remained
open, per Master's own repeated instruction not to assume completeness
before it was earned. It is earned now.

## 6 — What this round did not do

No new source changes. No live restart. No host mutation. No daemon
action. No signing operation. No work-repo push beyond `1170787` (already
committed in SOW-19). No follow-on work is proposed - per explicit
instruction, this stream stops here.

## 7 — restaufwand (none of it this stream's to act on)

1. **`runtime-principal-definition`'s own Python failures** (full gate
   v15) - a different stream's scope, unchanged.
2. **RULING-440 SS1/Amendment 1 A-D authority obligations** - provisioning
   stream's own scope, unchanged.
3. **The host 31-identity snapshot/readback and the signing/native-custody
   holds** - unchanged, outside this stream's charter (SS3 above).
4. **Sparring's own separately-reviewed `ruling-only` authority binding**
   for a production-restored successor - unchanged.

If something later needs `runtime-seat-replacement`'s scope again, this
stream is recommissioned; it does not manufacture work to stay busy in the
meantime.
