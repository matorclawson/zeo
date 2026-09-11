---
sow: runtime-seat-replacement
n: 16
schema_rev: 17
project: zero-employee
genre: sow
status: SUPERSEDED-BY runtime-seat-replacement-SOW-17-three-items-confirmed-already-shipped.md
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-seat-replacement-SOW-15-survivor-guard-falsification-evidence-instrumented.md
resolved_by: "ruling: RULING-439"
restaufwand: 9
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5, across several rounds: rehearsal v4 (Principal msg, request 71c83893...) identifying the exec-vs-pre-exec-binding defect precisely; two corrections (the defect is production, not fixture, and the fleet preservation predicate was unproven, not proven, because NewStore failed before the SIGKILL line ever ran); the mechanize-then-compress instruction for four (not five) fixture-precondition defects; rehearsal v3's fleet failure at NewStore/activation.root_unsafe; the bounded fleet-size item after four synthetic panes were judged insufficient for 30+ scale; rehearsal v5's PASS confirming the five-step project replacement proof closed, with four explicit non-establishments to carry into this SOW; and full-gate v14 (request d89707a6..., FAILED exit 1, terminalactivation package specifically) catching a genuine Linux-vs-macOS canonical-executable-path mismatch in the new regression's own fixture, with an explicit circular-test warning on how to fix it"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 2a786439988ca5fb60c3f2cc92bfac4f10dd77c3
last_head_work_repo: f381cb9866d73b8e783c10af30ce7530cdd99aa9
issue_first: true
ledger:
  - claim: production-replace-seat-identity-exec-defect-fixed-and-proven-in-isolated-run
    state: SHIPPED
    commit: da61873
    check: "CONFIRMED by Principal's isolated rehearsal v5 (request 6fef587b..., completed 10:26:11.620392Z, log sha256 fcf9c99fc600d922fab6c42e9855a940d1fc39724c57d50ac2e119e2b2414778, accepted-35 receipt verified): PASS. This is a REAL PRODUCTION DEFECT (Master's own correction - not a fixture-precondition gap, no amount of fixture validation touches it): ReplaceSeatIdentity's survivor check (internal/terminalactivation/seat_replacement.go) compared event.Binding.Child - the PRE-EXEC identity captured once at Activated time - even for a survivor already in ProviderStarted state, where Binding.Child is SUPPOSED to differ (the wrapper execs into the real provider). A live rehearsal's own diagnostic (SOW-15) proved this precisely: PID, birth and ParentPID all matched: only Executable differed. Fixed by reading event.Provider - the settled, post-exec identity consoleStatus's own ProviderStarted branch already trusts - instead of Binding.Child whenever State is ProviderStarted. The guard itself (processidentity.Verify's full struct equality, including Executable) is byte-for-byte unchanged - not weakened, not bypassed. The required two-halved regression (TestReplaceSeatIdentityAcceptsRealProviderExecButRefusesAnImpostor) spawns a REAL two-stage process (a shell that blocks on its own stdin then execs into a different binary in its own place, confirmed live that PID/birth/ParentPID survive the exec and only Executable changes - the same shape the production rehearsal actually observed) and proves both halves: a survivor whose provider genuinely exec'd is ACCEPTED, and the SAME settled recording, once the process is killed, is still REFUSED - proving the fix did not make ProviderStarted survivors pass unconditionally. go build/go vet/gofmt clean (package-scoped, see s4 for why)"
    gate: "Principal's isolated rehearsal v5, PASS, exit 0 - the actual behavioral verdict for this specific fix, not this stream's own claim; go build+vet+gofmt non-executing on this stream's side"
  - claim: regression-fixture-canonical-executable-path-resolved-independently-not-circularly
    state: SHIPPED
    commit: f381cb9
    check: "Full-gate v14 (request d89707a6..., FAILED exit 1, 30 Go packages PASS, terminalactivation FAIL) caught this for real on the actual Linux isolated worker: both subtests of TestReplaceSeatIdentityAcceptsRealProviderExecButRefusesAnImpostor failed at RecordProvider (lines 722/739) with activation.provider_identity_refused, because the regression hardcoded the literal /bin/sleep as RecordProvider's expectedExecutable argument, and on that worker /proc/pid/exe resolves through a symlink /bin/sleep there does not traverse the same way - a genuine platform path difference, the guard correctly refusing exactly as designed. Fixed by canonicalExecutablePath, which resolves the executable's canonical path via filepath.EvalSymlinks ONCE, before any exec happens, entirely INDEPENDENTLY of processidentity.Observe (the same mechanism the guard itself uses to read the live process's own reported executable) - per Master's explicit circularity warning (CLAUDE.md §6's circular-test check): deriving the expected value from the SAME observation the guard makes would compare a value to itself, always agreeing regardless of whether the guard works, satisfying the accepts-half while silently destroying the refuses-half. Locally verified via a disposable go run snippet (not go test) that filepath.EvalSymlinks and a real spawned process agree conceptually on this host (macOS: /bin/sleep resolves to itself, no symlink indirection - platform-different from the Linux worker's own layout, but the RESOLUTION MECHANISM's correctness does not depend on which platform it runs on, only that both independent paths - standard-library symlink walking here, kernel /proc/pid/exe readback there - resolve the SAME symlink chain to the SAME real file). go build/go vet/gofmt clean, package-scoped; go test NOT run on this host - Principal's isolated worker is the actual verdict, owed"
    gate: "go build + go vet + gofmt, package-scoped, non-executing; one disposable go run sanity check outside the work tree confirming the resolution mechanism, not a substitute for the isolated gate; go test in any form NOT run on this host"
  - claim: four-fixture-precondition-defects-mechanized-not-five
    state: SHIPPED
    commit: affdb0e (then corrected f04d3c8)
    check: "internal/service/fixture_preconditions_test.go: ONE shared library of independently-callable precondition assertions for the FOUR genuine fixture-construction defects this rehearsal harness paid for across SOW-13/14/16 - missing LeaseEpoch (assertLifecycleEndpointFixtureValid), missing allocation-ID project-prefix (assertWorkspaceAllocationFixturesValid, which also checks pairwise Target()/key distinctness), the fake gh/ssh scripts not satisfying Loaded.Verify's contract (assertProfileFixtureVerifies), and the uncreated terminal-activation journal directory (assertPrivateJournalDirectory) - the exact rehearsal v3 failure (activation.root_unsafe at terminal_live_fleet_test.go:353, NewStore never given an existing directory). The exec/Binding.Child production defect is explicitly, by name, NOT included - the file's own header states why folding it in would have been exactly the collapse Master warned against. Wired into both terminal_live_fleet_test.go (journal directory, endpoint validity) and terminal_live_replacement_test.go (allocation validity+distinctness+prefix, profile Verify called immediately after the fake gh/ssh scripts are built, before any real launch is attempted) - replacing three prior inline ad-hoc checks with calls to the shared, named helpers. go build/go vet/gofmt clean, package-scoped"
    gate: "go build + go vet + gofmt on internal/service and internal/terminalactivation specifically, non-executing; an unrelated file from another stream's own in-progress work in this shared tree fails the whole-module build, confirmed isolated to that file and not touched"
  - claim: bounded-fleet-size-option-added-validated-like-the-reconcile-window
    state: SHIPPED
    commit: f04d3c8
    check: "fleetSizeFromEnv() (internal/service/terminal_live_fleet_test.go) replaces the prior hardcoded four-element slice literal. Reads ZEO_TEST_FLEET_SIZE, defaults to 4 when unset, rejects non-integer, zero, negative and out-of-range (>64) values with a specific named error - the identical discipline already proven on the Python reconcile-window fix (SOW-09/10): finite, bounded, invalid values refused rather than silently clamped. This package has no separate CLI layer the way Python did, so fleetSizeFromEnv IS the one entry point - called directly by both the real rehearsal test and two new always-runnable (no ZEO_RUN_CONSOLE_TEST gate, no live infrastructure) tests, TestFleetSizeFromEnvRejectsInvalidValues (nine invalid values, including whitespace-padded and scientific-notation forms) and TestFleetSizeFromEnvAcceptsValidValues (the default, both bounds, and 31 - the actual scale value Principal wants). A worker wanting the 30+ scale proof sets ZEO_TEST_FLEET_SIZE=31; the everyday rehearsal stays at the fast default. go build/go vet/gofmt clean, package-scoped"
    gate: "go build + go vet + gofmt, package-scoped, non-executing; go test in any form NOT run on this host - Principal's isolated worker is the only sanctioned executor"
  - claim: two-master-corrections-accepted-and-carried-forward-not-restated-as-fact
    state: FINDING
    commit: none
    check: "(1) The exec defect is production, not a fixture-precondition gap - already reflected in the SHIPPED claim above and in fixture_preconditions_test.go's own corrected header (commit f04d3c8), which now explicitly names FOUR fixture defects and explains why the fifth does not belong beside them. (2) The fleet rehearsal's protected pane was NOT proven to survive a coordinator SIGKILL in the run Master originally cited - that run failed at NewStore (line 353) before ever reaching the SIGKILL line, so the destructive act never ran and the preservation predicate was unproven, not proven. This stream made no claim of its own that the pane survived a SIGKILL in that specific run and is not retracting anything - the correction is recorded here for the chain's own accuracy, not because this stream needs to un-claim something"
    gate: "none - an accepted correction, not independently re-derived"
  - claim: four-non-establishments-carried-forward-per-masters-explicit-instruction
    state: FINDING
    commit: none
    check: "Per Master's explicit instruction not to let the v5 win widen past what it actually proves: (1) v5 proves the five-step project-replacement SEQUENCE at the RAW-CONSOLE/project layer with ONE successor - it does NOT establish 31-console old-to-new restart at scale (the bounded fleet-size option above makes that BUILDABLE, not yet RUN). (2) It does NOT establish host cutover readiness, separately gated on an exact host 31-identity snapshot/readback plus the signing and native-custody holds (RULING-440 §1/Amendment 1 A-D, owned by the provisioning stream, still open per Master's own delivery-chain note - step 1 of the launch dependency order, gating everything after it). (3) It does NOT establish actual Claude consumption - the bridge's receiver-bound acknowledgement is outside this proof entirely. (4) It does NOT establish final Sparring authority - the successor's projected write_authority: none is exactly what was tested and no more; a production-restored Sparring needs its own separately reviewed ruling-only binding, never inferred from a successor's mere presence in a passing rehearsal"
    gate: "none - explicit scope boundaries carried forward per instruction, not derived by this stream"
---

# SOW-16 — the five-step replacement proof closes; four fixture defects mechanized; bounded fleet size added

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER
(lifecycle: HANDOVER) · **Resolved by:** `RULING-439` (unchanged, confirmed
landed in prior revisions)

Supersedes SOW-15 (append-don't-revert). Binds `operator-runtime-restoration`.
Three new commits on `master/zeoruntime-repo2`, **all committed locally,
deliberately NOT pushed** per RULING-437: `da61873` (the production fix and
its two-halved regression), `affdb0e` (the four-defect fixture-precondition
helper), `f04d3c8` (the bounded fleet-size option and an attribution
correction to `affdb0e`'s own header).

## 1 — The production defect, fixed and proven

`ReplaceSeatIdentity`'s survivor check compared the wrong binding - the
pre-exec `Binding.Child` instead of the settled `event.Provider` once a
seat reaches `ProviderStarted`. This is a **real production defect**, per
Master's own correction, not a fixture-precondition gap; no fixture helper
proves it fixed. Fixed at its source, with a dedicated two-halved
regression (a real two-stage exec spawned and observed, not simulated),
and **confirmed by Principal's isolated rehearsal v5: PASS.** The survivor
guard itself - full `processidentity` struct equality, including the
executable comparison - is untouched throughout every round of this fix.

## 2 — The regression fixture's own bug, caught by the exact gate it was written for

Full-gate v14 failed `terminalactivation` specifically:
`activation.provider_identity_refused` on both subtests of the new
regression, because it hardcoded the literal `/bin/sleep` as the executable
handed to `RecordProvider`, and the actual Linux isolated worker resolves
`/proc/pid/exe` through a symlink that literal path does not traverse the
same way there - a genuine platform difference, the guard correctly
refusing it. Per Master's explicit circular-test warning (CLAUDE.md §6):
the fix must NOT derive the expected value from the same observation the
guard makes (that would compare a value to itself, proving consistency
rather than correctness, and pass even if the guard were broken). Fixed
with `canonicalExecutablePath`, resolving the path via `filepath.
EvalSymlinks` - independently, before any exec happens, using a completely
different resolution mechanism than the guard's own kernel-read
`processidentity.Observe`. The two independent paths still have to agree,
platform by platform, which is what makes the comparison meaningful. A
disposable `go run` sanity check (not `go test`) confirmed the mechanism
locally before trusting it.

## 3 — Four fixture defects, mechanized (corrected from an initial five)

Master's own correction, accepted without argument: the exec defect above
was initially miscounted as a fifth fixture-precondition failure. It is
not. The mechanized helper (`internal/service/fixture_preconditions_test.go`)
now names exactly four - missing `LeaseEpoch`, missing allocation-ID
project-prefix, the fake `gh`/`ssh` scripts not satisfying `Loaded.Verify`,
and the uncreated journal directory (rehearsal v3's own failure,
`activation.root_unsafe`, fixed here by creating the directory before
`NewStore` requires it, validator unchanged) - and its own header now
states explicitly why the exec defect does not belong beside them.

## 4 — Bounded fleet size, validated like the reconcile window

Four synthetic panes were correctly judged insufficient to speak to 30+
scale. `fleetSizeFromEnv()` replaces the hardcoded four-pane slice with a
validated, bounded `ZEO_TEST_FLEET_SIZE` parameter (default 4, bounds
`[1, 64]`), rejecting non-integer/zero/negative/out-of-range values with a
specific error - the identical discipline already proven on the Python
reconcile-window fix. Two always-runnable tests (no live infrastructure
required) exercise the exact same function the real rehearsal calls. An
isolated worker wanting the actual 30+ proof sets
`ZEO_TEST_FLEET_SIZE=31`; nothing about this is itself that proof yet - it
is the buildable path Master named.

## 5 — Two corrections accepted, not restated as fact

(1) The exec-defect miscount, addressed in §2. (2) The fleet rehearsal's
protected pane was **not** proven to survive a coordinator `SIGKILL` in the
run Master originally cited - that run failed at `NewStore` before ever
reaching the `SIGKILL` line, so the destructive act never executed and the
preservation predicate is unproven. This stream made no independent claim
to correct here; recorded for the chain's own accuracy.

**A build-tooling note, not a defect of this stream's own work:** the
whole-module `go build ./...`/`go vet ./...` sweep this stream has used all
session is currently blocked by an unrelated file from another stream's own
in-progress work in this shared tree. Every claim above is verified
**package-scoped** (`./internal/service/...`, `./internal/terminalactivation/...`),
confirmed clean in isolation, with the foreign file left untouched per the
standing peer-preservation rule.

## 6 — Four things v5's PASS does not establish

Per Master's explicit instruction, carried forward rather than left to
erode: (1) **not** 31-console restart at scale - now buildable via §3, not
yet run. (2) **not** host cutover readiness - separately gated on an exact
host 31-identity snapshot/readback plus the signing and native-custody
holds (RULING-440 §1/Amendment 1 A-D, still open, owned by the
provisioning stream, gating everything after it). (3) **not** actual Claude
consumption - outside this proof entirely. (4) **not** final Sparring
authority - the tested `write_authority: none` is exactly what was tested
and no more; a production Sparring binding needs its own separate review,
never inferred from a successor's presence in a passing rehearsal.

## 7 — What this round did not do

No live restart. No host mutation beyond source edits and package-scoped
static checks. No daemon action against a real PID. No signing operation.
No work-repo push (three commits held locally). Master (PID 93826) and the
real daemon (PID 89190) were not touched.

## 8 — restaufwand

1. **An isolated 31-console (or other bounded) crossover run**, now
   buildable via `ZEO_TEST_FLEET_SIZE` - not yet executed.
2. **RULING-440 §1/Amendment 1 A-D authority obligations** (provisioning
   stream's own scope) - step 1 of the launch dependency order, still
   open, gates everything after it including this stream's own eventual
   live-cutover relevance.
3. **The exact host 31-identity snapshot/readback and the signing/native-
   custody holds** - host-cutover-gating, unchanged, not this stream's to
   resolve alone.
4. **Sparring's own separately-reviewed `ruling-only` authority binding**
   for a production-restored successor - not inferred from this proof.
5. **Isolated `make verify`/`go test`** against `f381cb9` - full-gate v14
   ran against `da61873` and FAILED specifically on the new regression's
   own hardcoded-path fixture bug (terminalactivation package; 30 other Go
   packages and Python both passed), now fixed non-circularly at `f381cb9`
   (ledger entry above) - owed as the next full-gate confirmation.
6. **Re-review of this exact diff** by `runtime-replacement-design-review`.
7. **launchd-supervision rehearsal** and **RPC-availability-gap
   measurement** (unchanged, still deliberately unattempted).
8. **The three survivor-identity captures and hard-stop-on-loss preflight**
   for the LIVE production restoration (unchanged, distinct from this
   disposable rehearsal's own fixtures) - Principal's/root's to run.
9. **The unrelated whole-module build breakage** in another stream's own
   files - named for visibility, not this stream's to fix.
