# Sparring independent review v2: runtime af63c0d9..bbdd113 (managed review repairs)

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING
**Reviewer:** Sparring seat, generation-3 rotation of instance zeoruntime-sparring, GitHub identity verified this session via guarded `gh api user`: profrod-sparring (id 210677307) — same identity as the v1 reviewer.
**Commission:** SOW-08 managed review findings and completion repairs (Principal commission, 2026-09-09, operator Judge Dredd authorization). Execution model: AGENT.
**Supersedes relationship:** does NOT supersede `runtime-operating-af63c0d-sparring-v1.md` for the range it covered; it CORRECTS v1's §1 verdict where H1 lived, and reviews the new repair commit. v1 stays on disk unchanged (append-don't-revert).
**Attestation scope:** consistency with doctrine and with the SOW-05..08 stated decisions, verified at the bytes in the assigned workspace, corroborated by test runs this seat executed. Not a GitHub review; no approval is submitted by this document.
**Filing-home note:** BOOT-SPARRING §3 names `ruling/` as this seat's product home; this project's committed artifact chain (v1 at org commit e1fece7f) established `projects/zero-employee/review/` for these managed reviews. Artifacts win over the doc's paraphrase (BOOT-SPARRING's own rule); drift reported here rather than designed around.

## Ground reviewed

- Runtime: `af63c0d9e1bb05f6c1917a9e19853e174cc01778..bbdd11384a7f69960aa7dfef4ab607a9d77046fe` — exactly ONE commit (`git log af63c0d9..bbdd113` enumerates only bbdd113), 12 files, +397/−35, read whole in the assigned workspace `sparring-zeoruntime-repo2` (clean, head verified `bbdd11384a7f69960aa7dfef4ab607a9d77046fe`).
- Inputs: SOW-08 (including the verbatim Master console verdict for `ced44b78..af63c0d9`: H1, H2, M1–M3, L1 refuted, L2) and this seat's own v1 review.

## Self-correction first: why v1 missed H1

v1 §1 reviewed `authority_store.go` and cleared it — but it traced the paths the SOW chain CLAIMED (Claim permanence, recovery digest-binding, immutable conflict) and never adversarially enumerated the accessor surface. `Policies()` silently dropping a load-failed policy (`if p, err := s.Policy(id); err == nil` with no else) was sitting one function away from the bytes v1 quoted. Worse: it is the same defect class — an absent list rendered as a complete short one — as the `bypass_actors` fix v1 §4 explicitly praised. That is the confirm-the-summary failure §6 doctrine names; the FORCE stance was applied to the claimed paths and not to the file. Owned by this seat; this v2 was conducted defect-class-first (enumerate accessors, ask what each does with a failed element) rather than claim-first.

## Findings resolution, at the bytes

**H1 — RESOLVED.** `authority_store.go:157-168`: `Policies()` now fails closed — any per-policy error other than exactly `delivery.policy_revoked` / `delivery.policy_expired` refuses the whole inventory with `delivery.policy_inventory_unreadable` and returns `nil` (no partial list escapes). The revocation-tombstone stat moved ABOVE the body read in `Policy()` (`:115-119`), so an intentionally revoked policy with a malformed retired body classifies as revoked and cannot poison the inventory — exactly SOW-08's tombstone claim. All four consumers Master enumerated verified fail-closed on the new error: `service/delivery_queue.go:19-22,36-39` returns `delivery_authority_unavailable`; `delivery/local_ci.go` `DiscoverCI` (`:115-118`) propagates; `service/local_ci.go:63-67` logs and skips the tick without publishing. Tested: `TestPolicyInventoryNeverSilentlyDropsUnreadableAuthority` (both truncated-JSON and wrong-ID corruption, across restart, plus the tombstone repair path) and `TestExpiredPolicyIsNotAnUnreadableInventory` — both run PASS by this seat.

**H2 — RESOLVED.** `internal/service/project_reopen_test.go` (new, 127 lines) exercises the REAL authenticated `handleProject` handler with only the observation source substituted (`Coordinator.projectStatusSource`, an unexported in-package seam, nil in production — `project.go:79-82`). The test proves: attach precedes build validation (a `BuildIdentitySource` that calls `t.Fatal` is never reached), consoles are preserved verbatim and idempotently across two starts, zero allocations are written to the runtime root, peer authentication is still enforced on the attach path, and `PARTIAL`/`UNAVAILABLE`/`CONFIGURED`/`PREPARED` do NOT attach. This is the regression net Master found absent. Run PASS by this seat.

**M1 — RESOLVED.** The `RelayError == ""` precondition is gone. `project.go:84` attaches on `CONSOLES_RUNNING` OR `CONSOLES_DEGRADED`; `projectHealth` (`:177-191`) demotes RUNNING to DEGRADED on relay error, CI error, seat error, missing workspaces, workspace error, or workspace `UNAVAILABLE` — which includes `project.workspace_binding_changed` (`project_workspace.go:45`), the drift Master found buried. So: a single bad relay record no longer flips attach into reprovision-then-`release_mismatch`, and workspace drift is now a TOP-LEVEL state, not a nested field. Critically, DEGRADED can only be derived from RUNNING, and RUNNING still requires both consoles `VERIFIED_RUNNING` with exact daemon-socket match (`project.go:141-144,164-168`) — so degraded-attach still means verified-live consoles, never a stale store read. `DIRTY` does not demote (`TestProjectTopLevelHealthExposesDependencyFailures` asserts it): a dirty but correctly bound workspace is normal live editing, per SOW-08. Run PASS.

**M2 — RESOLVED.** `relayHeartbeat` (`project_relay.go:199-204`) advances the timestamp only for state `"active"`, and `"active"` is set only on `observed.Process == "VERIFIED_RUNNING"` (`:145-147`) — so `LastHeartbeat` is now the last VERIFIED process observation, not the daemon's 10s poll clock. Both write sites use it (`:127` retirement path, `:161` monitor path). Zero means none recorded, and the code cannot invent one (`relayHeartbeat(time.Time{}, "faulted", …)` stays zero — asserted in `TestFaultedAndRetiredRelayHeartbeatDoesNotAdvanceAcrossPersistence`, which also proves stability across JSON persistence round-trips). Run PASS.

**M3 — RESOLVED.** `ProjectStatus` carries `console_runtime_release_sha`, `serving_runtime_release_sha`, `runtime_upgrade_available` (`project.go:32-34`), populated immediately after project load (`:115-117`) — so the early attach return carries them. The reopen test asserts `RuntimeUpgradeAvailable` survives attach. "Attached on a stale pin" is now visible and distinct from "started fresh." Run PASS.

**L2 — RESOLVED.** `SelectCIPublisher` (`delivery/local_ci.go:233-249`) requires exactly one matching repository/workspace policy: zero → `ci.publisher_unavailable`, two → `ci.publisher_ambiguous`, both order-independent (`TestCIPublisherSelectionRequiresOneExplicitMatchingPolicy` runs both orderings). The service loop (`service/local_ci.go:72-88`) routes selection failure into a persisted `CIHold` — a no-match, previously a silent fall-through, is now a recorded hold. Run PASS.

**L1** — was refuted by Master's own check at af63c0d9 (`send()` fails closed on non-active); correctly not in this commit's scope. Not re-litigated.

## Provider permission integration (the part that touches this seat's own future acts)

`consoleProviderArguments` (`cmd/zeo/terminal_provider_arguments.go:9-34`, wired at the single `syscall.Exec` in `terminal_console.go:166`):

- Applies ONLY to managed Claude consoles (`--agent zeo-master|zeo-sparring`); a generic provider's pinned arguments pass through untouched (tested).
- Compiles ONLY `review` → `Bash(gh pr review *)` and `propose` → create/comment rules. `integrate` is deliberately NOT compiled — no automatic merge allowance (tested: "no automatic integration" case).
- Adds no `--permission-mode`, removes no deny/ask rule, adds no blanket Bash rule; the pinned `spec.Arguments` are copied, never mutated (tested).
- `WorkflowGrants` is NOT minted by this commit: verified byte-identical at `af63c0d9` (`terminalactivation/spec.go:29,54,57`), schema-gated to spec v3, validated by `seatprofile.ValidateWorkflowGrants`, installed at project-prepare (`propose` default, `review` for the reviewer seat). The commit compiles existing host-installed authority into harness syntax; it does not widen it.
- The allow rule is a DOOR, not the lock: beneath it the guarded `gh` still enforces, for `pr review`, exactly one verdict flag, a non-empty `--body-file`, and a 40-hex `--commit` compiled to the REST `commit_id` field so a concurrent head change cannot re-attach the review (`seatprofile/workflow.go:137-148,166+`), on top of profile identity and assigned-checkout checks. This is the half-door-honestly-labeled shape doctrine asks for: mechanism at both layers, each layer's scope stated truthfully.
- Corroborating live evidence from this very session: the guarded wrappers refused `git remote -v`, `git rev-list`, `git grep`, and `gh pr view` to this seat (`seatprofile.tool_arguments_refused`) while permitting the granted read/test surface — the deny side is demonstrably alive under the same profile family.
- `docs/operator-runtime-operations-v3.md` states the same limits the code has, including that existing consoles need explicit generation rotation to receive the new launch behavior — matching SOW-08's "changed, committed build and explicit generation rotation required before live review submission is retried."

## Non-blocking notes (ordinary follow-up, none blocks)

1. `service/local_ci.go:63-67`: when `Policies()` itself refuses (inventory unreadable), the request is logged and retried next tick but no `CIHold` is persisted, unlike selection failures. Fail-closed, not silent-drop (nothing publishes), but the hold record would make the stall durable and visible.
2. `authority_store.go:163` matches benign errors by `err.Error()` string comparison — consistent with the codebase's dotted-code style, but sentinel errors would survive a rewording.
3. An EXPIRED policy whose body is also corrupt classifies as `policy_unavailable` (body read precedes expiry check) and refuses the whole inventory until an explicit `Revoke` tombstone clears it. Fail-closed and repairable, so correct; noting because the repair path (revoke an already-expired policy) is non-obvious.
4. Carried from v1, still present, still non-blocking: duplicate check-run `diagCheckFetchFailed` misnomer; `zeo delivery validate` error strings saying "delivery integrate".

## Test evidence (run by this seat, 2026-09-09, in sparring-zeoruntime-repo2 at bbdd113)

- `go test -count=1 ./internal/delivery/ ./internal/service/ ./internal/localci/ ./cmd/zeo/` — all ok (27.8s / 22.1s / 5.3s / 3.1s).
- All 8 new tests run verbosely BY NAME and PASS (not inferred from package green): the 3 policy-inventory/publisher tests, the 4 reopen/health/heartbeat tests, the provider-arguments test with all 5 subcases.
- Instrument note: fixture tests run with system git first on PATH (`PATH=/usr/bin:$PATH`) because this console's guarded git correctly refuses test temp directories — the same A/A-diagnosed instrument condition Master and v1 both recorded; the guard working, not a defect.
- NOT re-run by this seat: the full `make verify` gate11 (SOW-08 records it passing before commit; relied upon, not certified here) and the org-side delta (out of this commission's stated range).

## Verdict

**ALL SIX ACTIONABLE MASTER FINDINGS (H1, H2, M1, M2, M3, L2) ARE RESOLVED AT THE BYTES, WITH REAL REGRESSION TESTS, AND NO NEW BLOCKER IS INTRODUCED BY af63c0d9..bbdd113.** The provider permission integration compiles existing host-installed grants only, adds no merge or blanket allowance, and leaves the guarded wrapper as the enforcing layer — consistent with the operator's standing authorization as SOW-08 states it, and with this org's layered-defense doctrine.

**What this verdict does and does not establish.** It attests byte-level consistency of the repair commit with doctrine and with the Master findings it answers, corroborated by named test runs. It does not attest: the full gate11 run (relied upon), PR105's live head (this seat's grant has no PR-read surface — `gh pr view` was correctly refused; the head must be confirmed by Principal), a reviewed protected merge, or live daemon behavior of the repaired build (no daemon was exercised by this review).

**Approval posture.** A head-bound GitHub approval by this seat is justified on this evidence **contingent on runtime PR105's head being exactly `bbdd11384a7f69960aa7dfef4ab607a9d77046fe`** and is WITHHELD until Principal reports the Master delta-review disposition and confirms final heads, per commission. Any other head requires re-review of the difference. No approval, comment, or other GitHub submission was made in producing this document.
