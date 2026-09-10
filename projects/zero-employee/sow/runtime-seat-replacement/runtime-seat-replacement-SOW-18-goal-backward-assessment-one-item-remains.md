---
sow: runtime-seat-replacement
n: 18
schema_rev: 17
project: zero-employee
genre: sow
status: SUPERSEDED-BY runtime-seat-replacement-SOW-19-legacy-fixture-pinned-to-linux-hash-per-ruling.md
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-seat-replacement-SOW-17-three-items-confirmed-already-shipped.md
resolved_by: "ruling: RULING-439"
restaufwand: 8
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5: confirmed closed (production ReplaceSeatIdentity exec defect at f381cb9, five-step isolated project replacement at da61873, isolated 31-console crossover at f04d3c8c, the three fixture items at affdb0e/f04d3c8), and an explicit self-correction that Master had asked this stream to build three things already shipped. Instructed to ASSESS AND REPORT rather than assume: walk the chartered scope goal-backward, not task-backward - what observable truths must hold for runtime-seat-replacement to be done, does each have a behavioural check behind it - name anything that remains rather than manufacture work, or file a CLOSEOUT with a resting status citing the receipts if scope is genuinely complete, explicitly naming what this stream's scope does not cover (the live host 31-identity snapshot/readback and the signing/native-custody holds)"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: d907943ee0618369284782f8c52a08bad0dd39f4
last_head_work_repo: b43b2bfae3990b5424dd7e1255e8bfd1d939d953
issue_first: true
ledger:
  - claim: goal-backward-audit-performed-four-of-five-observable-truths-proven
    state: FINDING
    commit: none
    check: "Walked goal-backward from the original charter (a bounded single-seat identity replacement mechanism for internal/terminalactivation, Master's own seat never disturbed, the AdvanceGeneration pair-invariant never relaxed, backward-readable by the already-deployed old-35b7d99f binary with zero code changes to it, proven via real not simulated old-binary execution), not task-backward from the SOW list. Five observable truths identified; four have isolated behavioural evidence, cited exactly: (1) a retired seat's identity can be replaced through the actual project-plan path while the survivor is provably untouched - v5 PASS at da61873. (2) the survivor-liveness guard correctly accepts a genuine live survivor across a real provider exec and refuses a dead/impostor one, full identity equality, never weakened - isolated make verify-go PASS at f381cb9, both halves, race-suite-clean. (3) this holds at realistic fleet scale across an actual old-to-candidate coordinator restart - 31-console crossover PASS at f04d3c8c. (4) the AdvanceGeneration pair-invariant is unrelaxed - TestAdvanceGenerationValidatesSuccessorNotStaleOriginal is part of the terminalactivation package's own suite, which passed as part of the 31/31-package run at f381cb9. The fifth is addressed in the next ledger entry"
    gate: "the four PASS citations above are Principal's own isolated-run receipts, already delivered and cited exactly by request id/hash where Master supplied them; this stream re-derived the claim mapping, not the underlying runs"
  - claim: fifth-observable-truth-old-binary-backward-compatibility-shipped-not-yet-executed
    state: FINDING
    commit: none
    check: "The original charter's own words, carried since this stream's first message: 'prove it via real (not simulated) old-binary execution.' internal/terminalactivation/legacy_reader_proof_test.go (build-tag gated, go:build legacy_reader_proof) implements this - TestOldBinaryScenarioARefusesOnSurvivorLivenessNotLedgerAwareness and TestOldBinaryScenarioBAdvancesBlindAndDetectionCatchesIt, shelling out to the real, sha256/vcs-revision-verified old-35b7d99f binary, fails closed (never t.Skip) if ZEO_LEGACY_ZEO_BINARY is unset. Re-confirmed present and clean this round: go vet -tags=legacy_reader_proof ./internal/terminalactivation/... exits 0, file unmodified since SOW-09's corrections (Scenario A control tightened to one variable, three-way orphan classification). NEVER confirmed by an actual isolated run in this entire session - absent from every one of Master's otherwise meticulous PASS/FAIL citations (which named exact request ids and sha256 hashes for the five-step sequence, the 31-console crossover, the exec-defect fix, and every fixture defect), absent from this stream's own restaufwand tracking in SOW-11 through SOW-17 (six consecutive revisions - a real gap in this stream's own hygiene, found by grep of its own filed chain this round rather than trusted from memory), and absent from org-zeroemployeeorg's own consolidated delivery packet (runtime-master-delivery-SOW-01) and the design-level impossibility proof (runtime-master-delivery-SOW-04, which is a DIFFERENT, earlier-stage static analysis of the old reader's canonical round-trip check - not this runtime execution proof). Its own exact command has been fully specified, unchanged, since SOW-08: ZEO_LEGACY_ZEO_BINARY=<verified old-35 binary path> go test -tags=legacy_reader_proof ./internal/terminalactivation/... -run 'TestOldBinary' -v. This is the one remaining item - not manufactured, not a fixture gap, not a design question: source shipped and unweakened, execution never requested"
    gate: "go vet -tags=legacy_reader_proof, package-scoped, non-executing, re-confirmed clean this round; the actual behavioural proof requires go test, which this stream must not run on this host in any form, and requires the old-35 binary itself, which lives under Principal's own isolated environment, not this stream's worktree"
  - claim: two-boundaries-outside-this-streams-charter-named-explicitly-per-instruction
    state: FINDING
    commit: none
    check: "Per Master's explicit instruction, named rather than left implicit: the live host 31-identity snapshot and readback, and the signing and native-custody holds, both remain OUTSIDE this stream's charter and separately gate the live transition (RULING-440 §1/Amendment 1 A-D, owned by the provisioning stream). These are NOT the same class of gap as the fifth observable truth above - this stream never built anything toward them and was never chartered to. The old-binary execution proof, by contrast, IS within this stream's charter (its own explicit original wording) and IS fully built by this stream; only its isolated execution, like every other behavioural proof in this engagement, is Principal's to run"
    gate: "none - a scope-boundary restatement, not independently re-derived"
  - claim: not-a-closeout-scope-is-not-yet-complete
    state: SHIPPED
    commit: none
    check: "Per Master's own binary instruction (complete -> CLOSEOUT with a resting status citing receipts; something remains -> name it), this SOW does NOT file CLOSEOUT, because the fifth observable truth above has shipped source with no isolated-run confirmation - filing CLOSEOUT now would be exactly the assume-rather-than-assess failure this round's own instruction was written to prevent. status: HANDOVER, a resting status under the TERMINAL-STATE rule, is filed instead, naming the one remaining item precisely rather than manufacturing adjacent work to appear busy - nothing else is proposed, invented, or expanded into this round"
    gate: "none - a status-selection justification, checked against CLAUDE.md's own TERMINAL-STATE rule directly"
---

# SOW-18 — goal-backward assessment: four of five observable truths proven, one remains

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** SUPERSEDED-BY SOW-19 (legacy fixture pinned to Linux hash per ruling)
(lifecycle: HANDOVER) · **Resolved by:** `RULING-439` (unchanged)

Supersedes SOW-17 (append-don't-revert). Binds `operator-runtime-restoration`.
**No new commits this round** - this is an assessment, performed goal-
backward from the original charter rather than task-backward from the SOW
list, per explicit instruction not to assume completeness.

## 1 — The five observable truths, walked goal-backward from the charter

The original charter (this stream's very first message) named, in its own
words: a bounded single-seat identity replacement mechanism; Master's own
seat never disturbed; the `AdvanceGeneration` pair-invariant never
relaxed; and backward-readability by the already-deployed old-`35b7d99f`
binary with zero code changes to it, **proven via real, not simulated,
old-binary execution.** Five observable truths follow from that charter:

1. **A retired seat's identity can be replaced through the actual
   project-plan path, survivor provably untouched.** PROVEN - v5 PASS,
   `da61873`.
2. **The survivor-liveness guard correctly accepts a genuine survivor
   across a real provider exec and refuses a dead/impostor one, full
   identity equality, never weakened.** PROVEN - isolated `make verify-go`
   PASS, `f381cb9`, both halves, race-suite-clean.
3. **This holds at realistic fleet scale across an actual old-to-candidate
   coordinator restart.** PROVEN - 31-console crossover PASS, `f04d3c8c`.
4. **The `AdvanceGeneration` pair-invariant is unrelaxed.** PROVEN -
   `TestAdvanceGenerationValidatesSuccessorNotStaleOriginal`, part of the
   31/31-package isolated PASS at `f381cb9`.
5. **Backward-readability by the real old-`35b7d99f` binary, proven via
   real execution.** **NOT YET PROVEN** - see §2.

## 2 — The fifth truth: shipped, unweakened, never executed

`internal/terminalactivation/legacy_reader_proof_test.go` implements this
exactly as chartered: Scenario A (refuses on survivor liveness, not ledger
awareness the old binary structurally cannot have) and Scenario B (old
binary advances blind, the resulting orphan correctly detected and
classified `LIVE_HAZARD`), shelling out to the real, digest-and-revision-
verified old binary, failing closed rather than skipping if unset.
Re-confirmed present and clean this round (`go vet -tags=legacy_reader_proof`
exits 0), unmodified since SOW-09's corrections.

**It has never been confirmed by an actual isolated run.** This is not an
inference from silence alone - it is absent from every one of Master's
otherwise meticulous PASS/FAIL citations this entire session (exact
request IDs and hashes for the five-step sequence, the 31-console
crossover, the exec-defect fix, every fixture defect), absent from this
stream's own restaufwand across **six consecutive revisions** (SOW-11
through SOW-17 - found by `grep` of this stream's own filed chain this
round, not trusted from memory, the exact discipline Master just credited
this stream for applying to *Master's own* list), and absent from
`org-zeroemployeeorg`'s own consolidated delivery packet. The exact command
has been fully specified, unchanged, since SOW-08:

```
ZEO_LEGACY_ZEO_BINARY=<verified old-35 binary path> \
  go test -tags=legacy_reader_proof ./internal/terminalactivation/... -run 'TestOldBinary' -v
```

This is **the one remaining item.** Not a fixture gap, not a design
question, not manufactured to appear busy: source built and unweakened,
execution never requested. This stream cannot run it (`go test` in any
form is prohibited on this host, and the old binary itself lives under
Principal's own isolated environment) - exactly the same shape as every
other proof in this engagement, which is why this SOW names it rather than
attempts it.

## 3 — Two boundaries named explicitly, distinguished from the fifth truth

Per instruction: the live host 31-identity snapshot/readback and the
signing/native-custody holds remain **outside this stream's charter**
entirely (RULING-440 §1/Amendment 1 A-D, the provisioning stream's own
scope) - this stream never built toward them and was never chartered to.
The fifth truth above is a **different kind of gap**: it IS within this
stream's charter, IS fully built by this stream, and awaits only the same
isolated-execution step every other proof in this engagement already
received.

## 4 — Not a CLOSEOUT

Per Master's own binary instruction, this SOW does not file `CLOSEOUT`.
Scope is not yet complete. `status: HANDOVER` is the correct resting
status under the TERMINAL-STATE rule for a chain that is paused, not done.

## 5 — What this round did not do

No new source changes. No live restart. No host mutation. No daemon
action. No signing operation. No work-repo push beyond what was already
pushed in prior rounds. Master (PID 93826) and the real daemon (PID
89190) were not touched.

## 6 — restaufwand

1. **The one remaining item**: `legacy_reader_proof_test.go`'s Scenario
   A/B, executed against the real old-`35b7d99f` binary via the command in
   §2 - Principal's isolated worker, the only sanctioned executor. On its
   PASS (or an explicit ruling that this proof is no longer required for
   closeout), this stream would be ready to file `CLOSEOUT`.
2. **Root's 31-console fleet run**, unblocked (SOW-17).
3. **`runtime-principal-definition`'s own Python failures** (full gate
   v15) - a different stream's scope, unchanged.
4. **RULING-440 §1/Amendment 1 A-D authority obligations** - provisioning
   stream's own scope, unchanged.
5. **The exact host 31-identity snapshot/readback and the signing/native-
   custody holds** - unchanged, named again in §3 for completeness.
6. **Sparring's own separately-reviewed `ruling-only` authority binding**
   for a production-restored successor - unchanged.
7. **Re-review of the exec-defect diff** by
   `runtime-replacement-design-review` - unchanged.
8. **launchd-supervision rehearsal** and **RPC-availability-gap
   measurement** - unchanged, still deliberately unattempted.
