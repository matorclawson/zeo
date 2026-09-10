---
sow: runtime-unattended-bridge
n: 20
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 19
resolved_by: "ruling: RULING-444"
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "Master relaying isolated gate 25's failure (exact head 2a9c74ca334c720f7b9eef28c14b2a58eda77c27, raw log SHA256 1910491691eaaea67c538b0bddad80a55e2e9f1bcb39285ed234fde0087b9862, request db504033, Python 1277 passed with the one known sibling-hook skip, Go failing TestBridgeSubprocess_BoundTerminalDriver_CrashDuringSend_ReconciledAmbiguousAcrossRestart at subprocess_crash_test.go:854 expecting exit 91 and getting 3), with the falsify-first hypothesis that mode admission rejects the fixture before the actual send and the explicit constraint to preserve the crash/restart proof rather than weaken it; and RULING-444 Amendment 2 (e3f64a9d), rejecting this stream's own interim CapabilityUnsupported-for-three-fields choice as an unresolved new semantic claim and requiring each of EndpointCapabilities' six fields be resolved against its actual consumers before materialization is accepted"
binds: [operator-runtime-restoration]
done_when: "the native courier package and BoundTerminalDriver's own call into it exist, the materialization/registration CLI flow exists and populates RelayInstanceID from a live canonical mapping using the now-resolved six-capability shape, and an executed roundtrip is proven -- none of this is true yet, restaufwand below"
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 706001f5
last_head_work_repo: 14892f04d07d3c72307c8221e258175b68903363
ledger:
  - claim: gate-25-failure-falsified-to-its-true-cause-and-fixed-without-weakening-the-crash-restart-proof
    state: SHIPPED
    commit: "zero-employee@14892f04d07d3c72307c8221e258175b68903363"
    check: "Falsified directly, not inferred: read registerFixtureEndpoint's shared fixture (validEndpointAt, bridge_test.go) -- Mode: ModeManagedStdio -- and the tick_crash_during_bound_terminal_send helper step (subprocess_crash_test.go), which dispatches through a REAL *BoundTerminalDriver (SupportsEndpointMode declares ModeUnmanaged only). tickCommand's new capability check therefore held the command at StateHeld before driver.Inject/PasteMessage ever ran, so the helper fell through to its own exitCrashPointNeverReached=3 fallback instead of PasteMessage's exitCrashDuringInject=91 -- confirmed against the exact numeric constants (subprocess_crash_test.go:74-79), not merely the observed exit code. Fixed by adding registerFixtureUnmanagedEndpoint (Mode: ModeUnmanaged, the resolved six-capability shape, a capability-only driver wired at registration) and making the shared enqueue_then_exit helper step select fakeDriver vs a capability-only BoundTerminalDriver from the endpoint's own recorded Mode -- never touching the crashingDriver/fakeDriver-based fixtures the other five call sites of that step still use. go test ./internal/unattendedbridge/ -run TestBridgeSubprocess_BoundTerminalDriver_CrashDuringSend_ReconciledAmbiguousAcrossRestart -v -> PASS, meaning the test's own internal assertions all held: exit 91 fired (not 3), the sentinel file proving the transport send genuinely occurred exists, and the third-process reconciliation read AMBIGUOUS -- the property itself, unweakened. Full internal/unattendedbridge suite: ok. Full internal/lifecycle suite: only the same pre-existing, previously A/A-diagnosed git-init seatprofile failures remain."
    gate: "go build ./... && go vet (scoped to internal/lifecycle, internal/unattendedbridge, cmd/zeo -- internal/nativecourier is a sibling stream's own in-flight package sharing this worktree, its own vet failure is not this commit's) && gofmt -l . && go test ./internal/unattendedbridge/... && go test ./internal/lifecycle/..."
  - claim: amendment-2-six-capabilities-resolved-against-actual-consumers
    state: SHIPPED
    commit: "zero-employee@14892f04d07d3c72307c8221e258175b68903363"
    check: "Traced every consumer of all six EndpointCapabilities fields across the whole repo (grep for InjectIdleTurn/SteerActiveTurn/ObserveAcceptance/ObserveConsumption/ObserveContext/TerminateSession outside test files), documented at registerEndpoint's own ModeUnmanaged gate: InjectIdleTurn/ObserveAcceptance/ObserveConsumption stay the three gated, explicit-Unsupported fields -- their only other two consumers (RotationPlan.Successor, admission_effect.go's capsule-plan check) both already require Mode==ModeManagedStdio in the same condition, so a ModeUnmanaged endpoint was always excluded from those paths by Mode alone, and the real compensating consumption-proof mechanism is the already-built relay.py receiver-result contract. ObserveContext is left Unsupported but is NOT a new gate here -- Controller.ObserveContext (controller.go:553) already refuses via a type assertion against ContextObserver, which BoundTerminalDriver does not implement, independent of this field's value. SteerActiveTurn is set to CapabilityUnknown, matching the SAME convention both existing construction sites (cmd/zeo/main.go, admission.go) already use for EVERY endpoint regardless of mode, since no consumer anywhere has determined it either way. TerminateSession is Unsupported because this system never owns process lifecycle for an existing native console -- named as a forward constraint (gate it the same type-safe way as ObserveContext, never trust this field alone) for whenever a real termination action is added. All three ModeUnmanaged test fixtures (mode_admission_test.go, controller_test.go, subprocess_crash_test.go) updated to declare the full six-field shape consistently."
    gate: "none — a semantic resolution documented at the admission gate itself and verified by the same build/vet/test run as the claim above; no separate check"
---

# SOW — runtime-unattended-bridge · Rev 20 · gate 25 fixed by falsification; Amendment 2 resolved

## A. Falsify first — and it held

Master's instruction was explicit: falsify the "mode admission rejects the
fixture before the send" hypothesis against the fixture's actual Mode and the
actual error, never infer from the exit code alone. Reading
`registerFixtureEndpoint`'s shared `validEndpointAt` fixture confirmed
`Mode: ModeManagedStdio`; reading the `tick_crash_during_bound_terminal_send`
helper step confirmed it dispatches through a REAL `*BoundTerminalDriver`,
whose `SupportsEndpointMode` declares `ModeUnmanaged` only. The hypothesis
was correct, and confirmed by the exact numeric exit-code constants
(`exitCrashPointNeverReached = 3`, `exitCrashDuringInject = 91`,
`subprocess_crash_test.go:74-79`) matching gate 25's report precisely.

## B. The fix preserves the property, not the green

Per Master's constraint, the crash/restart proof was never touched. The
fixture's endpoint Mode was wrong -- a bound-terminal-dispatched endpoint was
always semantically `ModeUnmanaged`, mislabeled `ModeManagedStdio` only
because admission never checked Mode against the actual dispatching driver
before RULING-444 existed. Fixed by adding a sibling fixture
(`registerFixtureUnmanagedEndpoint`) with the correct Mode and a capability-
only driver wired at registration, and making the ONE shared helper step this
test also uses (`enqueue_then_exit`) select its driver from the endpoint's
own recorded Mode -- the other five call sites of that step, all
`ModeManagedStdio` fixtures, are untouched. Rerun confirms the test passes
for the RIGHT reason: exit 91 fires, the sentinel proving the transport send
genuinely occurred exists, and reconciliation reads AMBIGUOUS.

## C. Amendment 2 -- six capabilities, not three, resolved against consumers

See the ledger's second claim for the full trace. In brief: three fields
(`InjectIdleTurn`/`ObserveAcceptance`/`ObserveConsumption`) are the only ones
ANY admission gate has ever enforced, for either mode, and their compensating
mechanism for `ModeUnmanaged` is the already-built receiver-result contract.
`ObserveContext` already has a real, independent, type-safe gate
(`Controller.ObserveContext`'s assertion against `ContextObserver`) that
needed no duplicate here. `SteerActiveTurn` matches the existing
`CapabilityUnknown` convention every endpoint already uses. `TerminateSession`
is `Unsupported`, named as a forward constraint for whenever a real
termination action is built. This resolution lives in `registerEndpoint`'s
own doc comment (`internal/lifecycle/controller.go`), not only in this SOW,
so the next reader of the admission gate finds it in place.

## D. Restaufwand (3) — unchanged in kind, reduced by one item

1. The `BoundTerminalDriver`→`internal/nativecourier.Runner.Send` call and
   the single-send-per-dispatch guard.
2. The materialization/registration CLI flow, now unblocked -- it can build
   against the resolved six-capability shape (§C) and the settled admission
   contract (SOW-19).
3. RULING-442 SS2.6's executed roundtrip proof.

## E. Resume pointer

Next act: the materialization flow (§D item 2), now that both its blockers
(the admission gate itself, and Amendment 2's capability semantics) are
resolved and committed.

**Channel audit:** all decisions, ruling-acknowledgments, and findings from
this session are filed in this SOW chain — yes, this rev.
