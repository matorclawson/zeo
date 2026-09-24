# Issue 717 — elder review of PR 136 at `f8569db9` (worker-v2 slice 2: migration guard, bounded labels migration, paused registration, recovery)

**Created:** 2026-09-20 · **Status:** `FINDING` · **Basis:** the PR 136 packet (772,812 bytes, SHA-256 `3dc7c20f…b2cfbfc`, verified here), read for the complete diff `71f15edf..ea0bb505`, the diagnostic diff `ea0bb505..f8569db9`, the acceptance review document, the host `ssh` wrapper, the guest migration shell, and the transition/preflight/migration tests. No Go execution; no host claims; not a GitHub approval.

## Verdict

**Approve PR 136 at `f8569db9` for merge.** It does what slice 2 was chartered to do and nothing else: W-1 is a mechanical pre-Fence refusal with a zero-effects test; the labels migration is bounded to exactly the admission set, policy identity and one `WOODPECKER_AGENT_LABELS=` line with its whole-file digest; the guest write is atomic, hash-verified before and after, recoverable from a lost reply, and returns only a state word; registration runs with scheduling paused and the one-shot command ends fenced and stopped; W-3's `SUPERSEDED-BY` record is written; W-2's comment now says "pool scheduling boundary, not a repository fence". Full isolated gate PASSED/0 at the exact head with twenty race repetitions of the previously failing case; App 4796237 posted `ci/zeo/runtime` success (check 105997703310); PR open, non-draft, `REVIEW_REQUIRED`.

Three items are recorded, none blocking; one pre-existing flake is handed to SOW-02.

## Disposition

| Item | Finding | Where |
| --- | --- | --- |
| W-1 guard | `TransitionPreflight` runs after the second ownership check and before `Fence`; any difference in labels, environment, agent, service or firewall pins without `--migrate-labels` (or outside the bounded shape) returns `ci.worker_transition_migration_required`. Test asserts zero shared-worker effects, owner bytes unchanged, incoming policy not installed, for all five fields | `worker_transition.go:94-97`; `worker_transition_host.go:66-88`; `worker_transition_preflight_test.go` |
| Bound of the migration | `workerLabelMigrationBounded` normalizes ID, schema, repository set, labels and environment digest, then requires byte-identical digests: credentials, executable, unit, firewall, transport and resource limits cannot change through this path. Explicit CLI opt-in `--migrate-labels`, valid only with `transition` | `worker_migration.go:44-54`; `cmd/zeo/ci_worker.go:27-47` |
| Guest write | Runs under the host wrapper's `sh -eu -c` (so the `MainPID=0` and `docker ps -q` guards short-circuit), then `sudo /bin/sh -eu -c` with the fixed script: canonical-path and link/hardlink/permission/size checks; single-line `awk` replacement that exits 41/42 on wrong or non-unique line; complete target hash checked before any write; private same-directory temp; `chown/chmod --reference`; `sync`, `mv -fT`, `sync`; post-write hash; output is `outgoing`/`incoming` only. No environment bytes reach the host | `worker_admission_host.go:546-566` (wrapper); `worker_migration_guest.go` |
| Intent and recovery | Immutable intent record `{from digest, to digest}` written before the first guest write; preview mode classifies the file as outgoing or incoming by whole-file digest; incoming without a recorded intent refuses; owner-swap recovery reconstructs the incoming backend keeping the original for union inventory. Tests: lost guest reply then re-run succeeds; owner-swap recovery; wrong intent, foreign owner, active repository, stale labels, transport failure refuse; claim never lost | `worker_migration.go:86-115`; `worker_transition_host.go:157-190`; `worker_migration_host_test.go` (`LostGuestReply…`, `RecoveryAfterOwnerSwap`, `HostFailuresNeverEnableOrLoseClaim`) |
| Paused registration | `check(registration=true)` tolerates stale labels only until a fresh authenticated heartbeat and requires `no_schedule`; the final ordinary `Check` requires exact incoming labels and pause; deferred `CloseTransition` fences and re-proves quiescence under an independent 30 s context on every exit path before `TRANSITIONED` or `BLOCKED` is recorded; no `Enable` | `worker_admission_host.go:610-634`; `worker_migration.go:117-140`; `worker_transition.go:113-122` |
| Quiescence | Inventory is the de-duplicated union of current, incoming and previous admitted repositories | `worker_admission_host.go:855-870` |
| W-3 | `recordSuperseded` writes `SUPERSEDED` with `SUPERSEDED-BY <id> <digest>` under the outgoing policy on `TRANSITIONED` | `worker_migration.go:143-151` |
| W-2 | Comment corrected; boundary restated in the acceptance doc | `worker_admission_host.go:164`; `docs/acceptance/worker-v2-migration-20260920/review.md:93-96` |
| Diagnostic commit | `f8569db9` touches only `internal/runtimecutover/transition_test.go`: requires the specific uncertain-bootstrap error instead of any error and prints state on failure. Stricter, not looser; passed 20 race repetitions | packet diff `ea0bb505..f8569db9` |

## Recorded, not blocking

**M-1 — cleanup failure after a successful swap reads as BLOCKED.** If `CloseTransition` fails after registration succeeded, `result` is non-nil and `BLOCKED` is recorded although the owner and guest are already on the incoming policy. This is the intended fail-closed shape and the re-run path recovers (`transitionAlreadySwapped` → incoming backend → preview `incoming` → completion), but an operator reading the record sees `BLOCKED` without a phase. Slice-3 nicety: record the phase (`registration_complete`, `cleanup_failed`) in the reason.

**M-2 — the 15-second ssh budget covers the apply script.** The apply path does two `sync -f` calls; under quiescence that is fast, and a timeout after `mv` but before the state word is exactly the lost-reply case the tests cover. Recorded so a slow disk is diagnosed as "lost reply, re-run", not as corruption.

**M-3 — `awk -v` processes backslash escapes.** Label values with a backslash would compare differently inside awk than in Go. Labels are pattern-validated and contain none; a mismatch would fail closed on the whole-file hash anyway. No change requested.

## Handed to SOW-02

**F-11 — pre-existing nondeterminism in `internal/runtimecutover`.** `TestUncertainCandidateNeverAutoRestoresAndRecoveryOnlyForward` failed once at `ea0bb505` (`candidate reverted`) and then passed twenty race-detector repetitions plus the full gate at `f8569db9`, with only the test's diagnostic strengthened. The package is unrelated to this PR. Cause UNKNOWN; the tightened assertion means the next occurrence will name the refusal and phase. Record beside the executor clock-admission finding: two nondeterminisms in one day in the same isolated gate argue for a repeat-under-race stage on that package in the standing pipeline.

## Procedural record

The packet discloses that fixture tests for an earlier, discarded interpreter-based draft were executed on the host, contrary to `CONTRIBUTING.md`'s isolated-candidate rule. The draft was removed, no interpreter dependency exists in the shipped code, no host execution of the final candidate occurred, and none of it is presented as evidence. Disclosed and closed; the rule stands.

## After merge — what the live procedure must contain (separate reviewed operator act)

Merged main is qualified source, not a running worker. The live migration is one operator procedure, reviewed before it is run, under a binary built from merged main and pinned by `vcs.revision`: both policies installed (`org-worker-20260914-v4` current, the v5 schema-v2 policy incoming, bounded to repos 3 and 2); the pre-checks the script already encodes (identity, clock custody, capacity, agent stopped, no containers); `zeo ci worker transition --runtime-root <root> --plan org-worker-20260914-v4 --next <v5-id> --migrate-labels`; expected terminal record `TRANSITIONED` under the incoming id and `SUPERSEDED` under the outgoing; then the supported `serve`/Enable path, whose own admission checks clear `no_schedule`; readiness proof is agent alive, live executable hash, labels `platform=linux/arm64,!pool=zeo-canary-20260914,repo=*`, `no_schedule=false`, fresh `last_contact`, and one real zero-employee pipeline observed running. Then: controller documents revalidated against merged main and installed; first unattended App check observed; the four bootstrap policies (`ci-woodpecker-gate-bootstrap-20260919-v1`, `ci-pr133-bootstrap-20260919-v1`, `ci-worker-v2-bootstrap-20260919-v1`, `ci-worker-v2-migration-bootstrap-20260920-v1`) revoked before 2026-10-03. At that point `ci-orchestration` SOW-01 moves to SHIPPED and SOW-02 opens.

## Evidence check

Packet hash matches. Receipt `51fdf2ce…` PASSED/0 at `f8569db9` on base `71f15edf`; executor log 20,821 bytes, SHA-256 `0a2f5850…`, and source bundle `30cacebb…` match the signed receipt per the runtime's own reader. Clock custody and NTP readbacks passed before and after the gate. PR, ref, main and check-run readbacks are mutually consistent. The executed publication script followed the corrected ordering (publish → ready → App publish → readback) and is consumed.