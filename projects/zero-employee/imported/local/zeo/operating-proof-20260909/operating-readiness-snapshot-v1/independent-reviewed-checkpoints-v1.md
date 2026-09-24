# Independent review checkpoint before the continuing-Master readiness addition


## 9128c4d5 projects/zero-employee/review/runtime-operating-12ad262-master-v1.md

# Master byte review — runtime `cdb47e6..12ad262`

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** ACTIVE
**Reviewer:** Master seat, GitHub identity `matorclawson` (verified this session via guarded `gh api user`, g3 shim)
**Work repo:** `rodriveracom/zero-employee` · **Head reviewed:** `12ad262f0d90e3c03e1c30f9ae848d556e020b71`
**PR:** 105, confirmed `OPEN` at `headRefOid` `12ad262f0d90e3c03e1c30f9ae848d556e020b71` — the reviewed head and the PR head are the same object
**Scope:** 3 commits, 6 files, +206/−23. Reviewed only `cdb47e6..12ad262`. Prior ranges reviewed separately.

## Disposition

**No blockers. All findings raised by this seat across the review series are closed.**
Four of the closures in this range are proven by execution, not by reading the diff.

This is a review disposition only. No approval, no merge, no push was performed by this
seat. Sparring's independent review remains outstanding and is a precondition to runtime
approval.

## Method

Behavioral, not grep-only. Full changed-surface suites run at the reviewed head under
`umask 022` (the condition that exposed D1): `internal/delivery`, `internal/service`,
`internal/service/launchd`, `internal/localci`, `internal/seatprofile`, `cmd/zeo` — all `ok`.
Worktree clean at start and end; `git status --short` empty; HEAD unchanged at `12ad262`.

Every new guard was A/A controlled: the fix was surgically removed in a disposable scratch
copy and the test re-run, to prove the test fails without it rather than passing vacuously.
The scratch was created with `tar --exclude=.git` so no scratch git operation could reach
the real worktree's shared gitdir. Disposable fixture runs used system `git` first on PATH,
because the console git shim correctly refuses the temp directories the fixtures create.

## Commit `25e9d71` — launchd Stop completion

`Manager.Stop` now polls `Status` after `bootout` until the service reports unloaded,
bounded by the caller's context and 10s, returning a wrapped error if it never unloads.

Verified `Status` maps service-not-found to `Loaded=false, err=nil`, so the fully-unloaded
state exits the loop cleanly. This was the one way the fix could have produced a false red;
it does not.

Fails closed: a still-loaded or unreadable service is an unresolved stop, never success.

**A/A control:** removing the wait loop (restoring `return nil`) fails both tests with the
correct messages — `stop returned before launchd unloaded`, and
`unresolved stop reported success: <nil> loaded=true`. Both arms load-bearing.

`TestStopObservesUnloadedBeforeImmediateStart` asserts the *consequence*, not just the wait:
after Stop, an immediate Start must `bootstrap` exactly once and must never `kickstart` a
stale registration. That is the exit-37 misclassification itself, under test.

## Commit `7b4c50c` — D1 private CI discovery fixture

Three lines, one test file, no production file touched (confirmed by `--stat`).

Cause traced rather than assumed: `profile.go:367` requires `Perm()&0o077 == 0` on the leaf,
and Go's `t.TempDir()` creates its final numbered directory with mode `0777`, which under
`umask 022` lands `0755` and fails the private-directory rule. Environment-dependent, which
is why it reproduced on Linux CI and in this seat's session but not in the authoring
environment. The checked `os.Chmod(s.Root, 0700)` matches existing in-repo precedent at
`internal/service/project_reopen_test.go:99`. `ValidatePrivateDirectory` and `validatePath`
are unchanged — no production permission relaxation.

**Consequence worth recording:** with the fixture repaired,
`TestCIDiscoveryShutdownDuringCredentialExchangeDoesNotRequireManualRepair` now actually
reaches `discoverCI`. The three cancellation guards there, which this seat could previously
verify only textually, are now behaviorally proven.

## Commit `12ad262` — R1 `observeCIRequest` extraction and parent cancellation guard

The finding: shutdown during `store.Recover`, for a request past
`CreatedAt + TimeoutSeconds + 1min`, skipped the within-window `continue` and persisted a
`CIHold` whose reason was a cancellation. `CIHeld` then made it sticky, requiring the manual
repair this work exists to eliminate.

**The extraction is behavior-preserving.** All four behaviors that lived in the moved block
were re-checked, because a behavioral fix landing inside a refactor is exactly where a
previously-cleared path changes quietly:

- the `CIKnownPublication || CIHeld` skip remains at the loop head, unmoved;
- the post-`Run` cancellation check is preserved — it now returns `false` and the caller
  `continue`s rather than returning directly, which is equivalent: the loop head re-checks
  `ctx.Err()` and returns, and an exhausted slice falls to `select` on `ctx.Done()`;
- the `ci.already_running` exemption from `CIHold` is preserved verbatim;
- the within-window `continue` is preserved.

**The new guard is on the parent `ctx`, not `observeCtx`.** This is the correct distinction:
a genuine 30s observation timeout, with the parent still live, still falls through to a real
hold. Only parent shutdown suppresses it.

**The seam does not widen production.** `ciExecutionStore` is unexported and therefore not
injectable from outside package `service`; the real `localci.Store` satisfies it.

**A/A control:** with the guard removed, `TestCIRecoveryShutdownPastDeadlineDoesNotPersistHold/shutdown`
fails with `shutdown=true held=true` — the defect reproduced exactly as reported — while the
`real_failure` arm continues to pass. The test asserts against the real `delivery.CIHeld`
reading a real file on disk, not a mock, and asserts `calls == 1` in both arms so a genuine
failure still holds without a blind retry.

## Non-blocking visibility residuals — CARRIED, NOT FIXED

These are recorded as open observations. Neither was addressed in this range and neither is
recast as closed. Both fail closed; both are observability gaps, not correctness defects.

- **R2** — `internal/service/local_ci.go:46-50`. The H1 `delivery.policy_inventory_unreadable`
  refusal is logged and skipped with no `CIHold`, while the adjacent publisher refusal at
  `:60-64` does persist one. An operator reading persisted CI state sees a request that never
  publishes, with the reason only in the daemon log.
- **R3** — `internal/service/local_ci.go:51-54`. A `store.Plan` error is a bare `continue`,
  no log and no hold. Pre-existing and untouched.

## Limits on this review

1. Scope was `cdb47e6..12ad262` only. Earlier ranges were reviewed in prior rounds; this
   document does not re-certify them.
2. The live launchd first-attempt stop/install/start proof and the relay
   RUNNING/DEGRADED/RUNNING observation are Principal-supplied evidence. This seat verified
   the code and the tests, not those live runs.
3. Deny-rule precedence for the scoped `--allowedTools` grants remains a documented-behavior
   claim, not one this seat proved by experiment. An attempt to probe the guard's refusal
   path was blocked by the harness permission classifier and was deliberately not retried
   through another transport.
4. `make verify` gate15 was not re-run whole by this seat; the six changed-surface package
   suites were run instead. The gate15 pass is Principal-reported.


## e330525a projects/zero-employee/review/runtime-operating-12ad262-sparring-v4.md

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

