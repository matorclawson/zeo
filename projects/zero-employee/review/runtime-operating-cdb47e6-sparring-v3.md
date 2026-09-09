# Sparring independent review v3: runtime bbdd113..cdb47e6 + factual correction to v2

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING
**Reviewer:** Sparring seat, generation-3, GitHub identity profrod-sparring (id 210677307, verified via guarded `gh api user` this session series).
**Commission:** Principal, 2026-09-09: review ONLY `bbdd113..cdb47e6` plus one factual correction to v2. Execution model: AGENT.
**Chain:** follows `runtime-operating-bbdd113-sparring-v2.md` (org commit 646895c1), which is preserved unchanged; this document corrects one v2 claim and reviews the new delta. v2's findings-resolution verdict for `af63c0d9..bbdd113` stands.

## Factual correction to v2 (this seat was wrong about its own grant)

v2 claimed "this seat's grant has no PR-read surface — `gh pr view` was correctly refused." **The first half is FALSE.** Verified at the bytes: `internal/seatprofile/action_arguments.go:159` grammar-permits `pr view` with `--comments/--json/--jq` (and `pr list/diff/checks`, `issue list/view`, `run list/view` similarly). My refused invocation carried `--repo zeroemployeeorg/zero-employee` — a value the grammar does not allow, against a foreign owner — so the command-SHAPE guard refused it. The refusal was correct; my inference about its cause was not. This is this seat's own recorded lesson (read the gate before arguing with it, 2026-08-16) replayed: I read the refusal but guessed its ground. Corrected consequence: **this seat CAN and DID independently read the PR head.** From the assigned runtime workspace, `gh pr view 105 --json number,state,headRefOid,baseRefName,title` returned: number 105, state OPEN, base `main`, head `cdb47e618eff48eb6038482538b62d5e17aff28f` — exactly the reviewed head, byte-verified equal to the workspace HEAD.

## Ground reviewed

- Runtime: `bbdd11384a7f69960aa7dfef4ab607a9d77046fe..cdb47e618eff48eb6038482538b62d5e17aff28f` — exactly ONE commit (`git log` enumerates only cdb47e6), 5 files, +168/−4, read whole in the assigned workspace `sparring-zeoruntime-repo2`, verified clean at head `cdb47e618eff48eb6038482538b62d5e17aff28f`.

## The fix, at the bytes — consistent and correct

The claim: daemon shutdown canceling a Keychain lookup / App token exchange must not be persisted as an authentication failure. Verified at three sites, all using the same discrimination — `ctx.Err() != nil` at the persistence decision point, never suppressing a genuine failure:

- `internal/delivery/standing.go:125-128`: `Tick` returns `ctx.Err()` BEFORE `queueJSON(statusPath)` — a canceled exchange persists no `HELD` status; a genuine `diagInstallationTokenFailed` with live ctx still persists `HELD` and is not blind-retried (asserted by call-count in the test).
- `internal/delivery/local_ci.go:141-143,150-152,163-165`: `discoverCI` returns `ctx.Err()` instead of writing the `ci-monitor` hold file at all three failure points (client open, `OpenPulls`, per-pull fetch); genuine failures still hold and clear only through explicit `RetryCIDiscovery`.
- `internal/service/local_ci.go:43-45,79-81`: `runLocalCI` returns on canceled ctx after `store.Run` and after `PublishCIReceipt`, before any `CIHold` write — an interrupted run is left for the recovery path, not persisted as a failure.

**Edge chased and CLEARED — shutdown between successful publish and local record:** the post-publish `ctx.Err()` return skips `RecordCIPublication`, so restart re-publishes. Safe, because `publishCI` (`delivery/local_ci.go:48-102`) is idempotent by construction: deterministic `external_id` digest over (repo, head, check-name), PATCH-existing over POST-duplicate, `ci.check_conflict` refusal on any second same-app run, and an independent read-back requiring exactly one converged matching run. No duplicate check-run can be minted by shutdown timing.

**Test seams:** `StandingDelivery.openClient` and the `discoverCI` unexported wrapper are in-package, nil-defaulted to `OpenPolicyClient` in production (`standing.go:71-74`) — same honest seam pattern as bbdd113's `projectStatusSource`; exported behavior unchanged.

**Doctrine fit:** the two-sided tests encode §8's auth rule mechanically — a real auth failure holds without blind retry (call-count asserted); a shutdown is not evidence about credentials. `docs/operator-runtime-operations-v4.md` is honest, including that pre-fix holds need the explicit probe/retry repair and that the daemon must run to discover.

## ONE DEFECT FOUND — D1: the new CI-discovery regression test is umask-conditional (environment-dependent gate)

`TestCIDiscoveryShutdownDuringCredentialExchangeDoesNotRequireManualRepair` **FAILS on this machine** under the default shell umask 022: `discovery_shutdown_test.go:76: ci.root_unsafe` at `ci.Install(plan)`.

Falsification-protocol diagnosis, executed:
1. **Hypothesis 1 (instrument/environment — TMPDIR ancestry):** REFUTED. Re-run with a controlled `TMPDIR` of verified 0700/no-symlink ancestry — identical failure.
2. **Hypothesis 2 (umask):** CONFIRMED. `localci.Store.init()` → `seatprofile.ValidatePrivateDirectory` (`profile.go:350-378`) requires the root's LEAF mode to satisfy `perm&0o077 == 0`. Go's `t.TempDir()` creates its numbered subdirectory with mode `0777` masked by process umask: umask 077 → 0700 → PASS (re-run confirmed PASS); umask 022 → 0755 → refuse. A/A on the same head, same command, only umask flipped.
3. **Classification:** TEST defect, not product defect. Production directories are created 0700 explicitly (`store.go:28,31`, `WritePrivateArtifact`); only the test's fixture root inherits umask. The companion `TestStandingShutdownDuringCredentialExchangeDoesNotBecomeAuthHold` PASSES under both umasks (the authority store does not leaf-validate its root the same way).
4. **Blind spot:** I did not determine the builder's umask; gate12's green plus this red implies the build environment runs umask 077 (or equivalent). Not verified directly.

**Why it matters beyond the red:** the repair-side regression net for this fix only RUNS on machines whose umask happens to be restrictive — on any default-umask developer or CI machine, `make verify` at this head is red, a false RED that (per doctrine) gets the same scrutiny as a false GREEN, and that would misattribute failure to the next unrelated change. The in-repo pattern for exactly this is already established — explicit `os.Chmod(root, 0700)` after `t.TempDir()` — in five existing tests including `project_reopen_test.go:99` from this same delivery series; the new test omitted it. **Repair is one line in the test.** No product code changes needed.

## Test evidence (run by this seat, 2026-09-09, workspace at cdb47e6, system git first on PATH for fixtures)

- `TestStandingShutdownDuringCredentialExchangeDoesNotBecomeAuthHold` — PASS (umask 022 and 077, controlled-TMPDIR run included).
- `TestCIDiscoveryShutdownDuringCredentialExchangeDoesNotRequireManualRepair` — **FAIL under umask 022** (`ci.root_unsafe`), PASS under umask 077. See D1.
- `go test -count=1 ./internal/service/ ./internal/localci/` — ok (26.1s / 6.9s). `./internal/delivery/` — fails ONLY on the D1 test under this umask; `TestStanding…` and the full bbdd113 test set within it pass.
- Relied upon, not re-run: full gate12 (reported passed pre-commit — now known to be environment-conditional at this head, per D1); the live-daemon evidence (hold mtimes matching shutdown, current credential-probe success) is Principal's observation of the running system, outside this seat's reach.

## Verdict

**The shutdown-vs-auth-failure fix itself is CONSISTENT WITH DOCTRINE and correct at the bytes** — fail-closed preserved for genuine failures, no blind retry, no invented evidence, idempotent republication protecting the one edge the new returns open. **One defect, D1:** the CI-discovery regression test is umask-conditional and red under the default umask; a one-line, precedented test repair is required for the gate to mean the same thing on every machine. Nothing in D1 impugns the shipped runtime behavior.

**Approval posture.** WITHHELD, per commission, pending Master review completion and final PR heads — and this seat additionally flags D1 for disposition (repair, or an explicit ruling that the gate's umask precondition is accepted and documented) before a head-bound approval is submitted. PR105's head was verified by this seat's own granted read to be exactly `cdb47e618eff48eb6038482538b62d5e17aff28f` at review time; any later head requires re-review of the difference. No approval, comment, or other GitHub submission was made in producing this document. No guarded-tool refusals occurred this round.
