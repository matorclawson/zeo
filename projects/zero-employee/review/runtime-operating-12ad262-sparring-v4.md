# Sparring independent review v4: runtime final candidate 12ad262 (delta cdb47e6..12ad262)

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING
**Reviewer:** Sparring seat, generation-3, GitHub profrod-sparring (id 210677307), identity verified via guarded `gh api user` this session series.
**Commission:** Principal, 2026-09-09 (operator-authorized independent approval workflow). Execution model: AGENT.
**Chain:** follows v1 (`af63c0d9` + org `f1172fca`), v2 (`bbdd113`, org 646895c1), v3 (`cdb47e6`, org f8de9bc1) — all preserved. This is the final-candidate review and the committed approval body for runtime PR105.
**Attestation scope:** consistency with doctrine and the SOW-05..08 decision chain, verified at the bytes in the assigned runtime workspace, corroborated by test runs this seat executed. Master's independent disposition (org 9128c4d5, no blockers, A/A-controlled) was read AFTER this seat's own byte descent and test runs were planned; it is corroboration, not substitution.

## Ground reviewed

- Runtime: `cdb47e618eff48eb6038482538b62d5e17aff28f..12ad262f0d90e3c03e1c30f9ae848d556e020b71` — exactly THREE commits (25e9d71, 7b4c50c, 12ad262), 6 files, +206/−23, read whole in the assigned workspace `sparring-zeoruntime-repo2`, verified clean at head `12ad262f0d90e3c03e1c30f9ae848d556e020b71`. Everything up to `cdb47e6` carries this seat's v1–v3 verdicts, including v3's sole defect D1, whose repair is IN this delta.

## Commit 25e9d71 — launchd Stop completion

`Manager.Stop` (`launchd.go:306-326`) now polls `Status` after `bootout` until the service reports unloaded, bounded by BOTH the caller's context and 10s; a still-loaded or status-unreadable service returns an error, never success. Fail-closed on every path. `TestStopObservesUnloadedBeforeImmediateStart` asserts the consequence that mattered — an immediate Start after Stop bootstraps exactly once and never `kickstart`s a stale registration — and `TestStopCancellationDoesNotReportUnloaded` proves an unresolved stop cannot report success (`DeadlineExceeded`, still loaded). Both run PASS by this seat. The live first-attempt stop/install/start proof is Principal-supplied evidence of the running system; this seat verified the code and tests, not that run.

## Commit 7b4c50c — D1 repair (this seat's v3 finding)

Exactly the predicted shape: a CHECKED `os.Chmod(s.Root, 0700)` in the test fixture (`discovery_shutdown_test.go:65-67`), three lines, no production file touched, matching the in-repo precedent this seat cited (`project_reopen_test.go:99`). `ValidatePrivateDirectory`/`validatePath` unchanged — no production permission relaxation, verified in the diff. **Closure verified against the exposing condition:** `TestCIDiscoveryShutdownDuringCredentialExchangeDoesNotRequireManualRepair` was run by this seat at this head under umask 022 on the SAME machine where v3 recorded its failure — now PASS. The repair also un-hollows that test: the three `discoverCI` cancellation guards v3 could only clear textually are now behaviorally exercised.

## Commit 12ad262 — R1 repair (Master's finding; a path this seat's v3 walked past)

On the record, again: R1 lived in the file v3 reviewed — shutdown during `Recover` for a past-deadline request fell through to the `CIHold` writer — and v3 did not flag it. Master's independent eyes did. This v4 therefore verified the repair path-exhaustively:

- **Extraction is behavior-preserving**, checked line-against-line: post-`Run` ctx guard preserved (`return false` + caller `continue` is equivalent — the request loop re-checks `ctx.Err()` at its head); 30s `observeCtx` window preserved; within-deadline `continue` preserved; `ci.already_running` hold exemption preserved verbatim; `CIKnownPublication || CIHeld` skip unmoved at the loop head.
- **The new guard keys on the PARENT ctx, not `observeCtx`** (`local_ci.go`, comment "Parent shutdown is not a failed guest observation, even after its deadline") — so a genuine 30s observation timeout with a live parent still produces a real hold. Correct discrimination.
- **The test proves the strong form:** the fake `Recover` returns a real-looking failure error while the parent is canceled — so the guard is proven to key on parent ctx state, not error-type sniffing; hold-file presence is asserted with the real `delivery.CIHeld` on disk, both arms; `calls == 1` in both arms (no blind retry). `TestCIRecoveryShutdownPastDeadlineDoesNotPersistHold` run PASS by this seat, both subtests.
- **The seam does not widen production:** `ciExecutionStore` is an unexported interface satisfied by the real `localci.Store`.

## Hold-writer path enumeration (the v3-miss discipline, applied)

Every route into `CIHold`/`queueJSON(hold)`/`statusPath` persistence at this head was walked: `observeCIRequest` failure path (parent-ctx guarded, this delta); publish/selection failure path (`local_ci.go:60-64`, live-ctx real failures only — the post-publish ctx guard from `cdb47e6` precedes it); `discoverCI`'s three hold writes (ctx-guarded at `cdb47e6`, now behaviorally tested via D1's repair); `StandingDelivery.Tick`'s status write (ctx-guarded at `cdb47e6`, tested). No remaining path persists a cancellation as a failure.

## Non-blocking residuals — CARRIED, NOT FIXED, exactly as dispositioned

- **R2** (`local_ci.go:46-50`): the H1 inventory-unreadable refusal logs and skips with no persisted `CIHold` — convergently this seat's own v3 note #1. Observability gap; fails closed.
- **R3** (`local_ci.go:51-54`): a `store.Plan` error is a bare `continue`, no log, no hold. Pre-existing, untouched.
Neither is recast as fixed by this range; both remain open observations for ordinary follow-up. v3's other notes (error-string matching; expired-and-corrupt tombstone repair path; earlier diagnostic misnomers) likewise carry, all non-blocking.

## Test evidence (run by this seat, 2026-09-09, workspace at 12ad262, umask 022, system git first on PATH for fixtures)

- All five new/repaired delta tests run verbosely BY NAME, all PASS: the D1-repaired discovery test, `TestCIRecoveryShutdownPastDeadlineDoesNotPersistHold` (both arms), both launchd shutdown-transition tests.
- `go test -count=1 ./internal/delivery/ ./internal/service/ ./internal/service/launchd/ ./internal/localci/` — all ok (26.3s / 20.5s / 0.7s / 4.6s), under umask 022, the condition that exposed D1.
- Relied upon, not re-run whole: gate15 (Principal-reported green under umask 022); Master's A/A guard-removal controls (read in the committed disposition at org 9128c4d5, method sound, not re-executed); the live daemon/launchd first-attempt evidence and hosted-check results (Principal-supplied).

## Verdict

**NO BLOCKERS FOUND** in `cdb47e6..12ad262`. D1 — this seat's only open defect — is repaired in the precedented minimal form and verified closed against its exposing condition on the machine that found it. R1 is repaired with the correct parent-ctx discrimination inside a behavior-preserving extraction. The launchd stop wait fails closed both ways. R2/R3 are honestly carried, not claimed. Combined with v1–v3 over the prior ranges and Master's independent no-blocker disposition, the full PR105 content is consistent with doctrine and the SOW chain.

**Approval basis.** This review justifies a GitHub approval of runtime PR105 bound to exactly `12ad262f0d90e3c03e1c30f9ae848d556e020b71`; any other head voids it. Submitted through the guarded review workflow (possession-proving fetched head ref; exact-head `--commit` compiled to the provider's `commit_id`; committed body — this file). No merge is performed or requested by this seat; delivery is the standing App's act under its own policy checks.
