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
