---
sow: runtime-unattended-bridge
n: 19
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 18
resolved_by: "ruling: RULING-444"
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "RULING-444 (commit 87fdb3a6, approving this stream's SOW-18 lean to extend Controller.Issue's mode gate to accept ModeUnmanaged endpoints when a capable driver is registered, naming the six binding conditions), condition 2 sharpened at 1dc458bd (rejecting a bare non-nil-driver presence test after Master's own counterexample that a stdio-only Claude driver is also non-nil and cannot service a native-interactive endpoint, requiring an explicit driver-declared capability instead), and Amendment 1 at e6c0dc95 (correcting this stream's own uncommitted first draft before it landed: capability must be checked at EFFECT TIME against the driver in the process running right now, not trusted from a registration-time historical fact; the ModeUnmanaged branch must not silently drop the three EndpointCapabilities requirements; BoundTerminalDriver's mode declaration must be verified against real transport semantics, not merely accepted for compiling; and a four-point counterexample test -- capable registration, a fresh stdio-only controller, Issue and Tick both refusing with no external effect, and correct routing under mixed managed/native modes -- is required before landing), all relayed by Master this session"
binds: [operator-runtime-restoration]
done_when: "the native courier package and BoundTerminalDriver's own call into it exist, the materialization/registration CLI flow for an existing native console exists and populates RelayInstanceID from a live canonical mapping, and an executed roundtrip (courier-exit, receiver-submit, watcher-restart, completion) is proven -- none of this is true yet, restaufwand below"
restaufwand: 4
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 44098f9f
last_head_work_repo: 2dd8a267f30b0f4a66abd835051d6961e79e653f
ledger:
  - claim: mode-unmanaged-admitted-only-on-explicit-driver-declared-capability-checked-at-both-registration-and-effect-time
    state: SHIPPED
    commit: "zero-employee@2dd8a267f30b0f4a66abd835051d6961e79e653f"
    check: "go test ./internal/lifecycle/ -run TestRestartedControllerCapabilityCheck -v -> PASS, exercising all four of Master's required points in one run: (1) a native endpoint registers against a capable driver; (2) a FRESH *Controller sharing the same Store but holding only a plain fakeDriver (no ModeCapableDriver -- the exact shape of a real stdio-only ClaudeDriver/CodexDriver) is opened, modeling an actual process restart; (3) both Issue and Tick on that fresh controller refuse with lifecycle.control_endpoint_unmanaged_driver_unavailable / a StateHeld transition reasoned 'provider driver does not support this endpoint's mode', and the stdio driver's own pollCalls/injections counters stay at zero, proving NO external effect reached it; (4) a third, mixed-provider controller (Codex managed via a plain fakeDriver, Claude native via a ModeCapableDriver-implementing fake) routes each of two endpoints through its own correct driver, asserted by checking each driver's injection list contains exactly the command meant for it and no other. Four more targeted tests (TestRegisterEndpoint_ModeManagedStdio_Unchanged, TestRegisterEndpoint_ModeUnmanaged_RequiresExplicitDeclaredCapability, TestIssue_ModeUnmanaged_AcceptedAndNeverStartsAProvider, TestRegisterEndpoint_RelayInstanceID_ImmutableOnceSet) and the pre-existing TestIssueRefusesUnmanagedEndpoint (updated to the new distinctly-named error, its own deliberate ruled consequence) all pass. Full internal/lifecycle suite run: every failure confirmed pre-existing and unrelated via a direct A/A diagnostic -- the exact same git-init seatprofile.action_directory_unassigned/tool_arguments_refused failures reproduce byte-for-byte against the unmodified controller.go with this stream's new test file removed, proving the seatprofile git wrapper's refusal of git init in scratch directories, not this change, is the cause."
    gate: "go build ./... && go vet ./... && gofmt -l . (all clean) && go test ./internal/lifecycle/... (only pre-existing, A/A-confirmed environmental git-init failures remain)"
  - claim: driver-supports-mode-declaration-priority-fixed-and-verified-against-real-transport-semantics
    state: SHIPPED
    commit: "zero-employee@2dd8a267f30b0f4a66abd835051d6961e79e653f"
    check: "driverSupportsMode now asks a ModeCapableDriver's own declaration for EVERY mode including ModeManagedStdio once a driver implements that interface at all, rather than short-circuiting ModeManagedStdio=true unconditionally for any driver -- the exact defect Master caught pre-commit, where BoundTerminalDriver would have been reported ModeManagedStdio-capable by the helper despite its own method saying otherwise. BoundTerminalDriver.SupportsEndpointMode's claim (ModeUnmanaged only, false for every other mode) verified against Inject's actual body: Inject's only effect path is d.Transport.Deliver, a paste into a bound terminal pane -- there is no branch, no app-server stdio call, nothing conditioned on Mode inside Inject or Poll at all. It cannot service ModeManagedStdio structurally, not merely by omission, confirming the declaration is accurate rather than a convenient two-value claim."
    gate: "none — read directly against the committed Inject/Poll bodies this round, not assumed"
  - claim: relayinstanceid-added-and-immutable-by-the-existing-store-contract
    state: SHIPPED
    commit: "zero-employee@2dd8a267f30b0f4a66abd835051d6961e79e653f"
    check: "TestRegisterEndpoint_RelayInstanceID_ImmutableOnceSet -> PASS: an identical re-registration is idempotent; a different RelayInstanceID for the same EndpointID refuses as ErrIdentityConflict via Store.PutEndpoint's existing writeImmutable, with the original value proven to survive the refused write by a fresh read back from the store"
    gate: "go test ./internal/lifecycle/ -run TestRegisterEndpoint_RelayInstanceID_ImmutableOnceSet -v"
---

# SOW — runtime-unattended-bridge · Rev 19 · RULING-444 (and Amendment 1) implemented and tested

## A. The mechanical, blocking act this rev exists to perform

RULING-444's own commit `87fdb3a6` (and its sharpening `1dc458bd`, and Amendment
1 at `e6c0dc95`) stay red on `resolved-by-missing-citation` until this stream's
own rev cites them back -- Master named this the fleet-wide push blocker,
stuck behind it since before this rev was written. This rev's frontmatter does
that (`resolved_by: "ruling: RULING-444"`, `status: SHIPPED`, a resting state).

## B. What shipped (work_repo `2dd8a267f30b0f4a66abd835051d6961e79e653f`)

- **`internal/lifecycle/controller.go`**: a new `ModeCapableDriver` optional
  interface (`SupportsEndpointMode(EndpointMode) bool`) and `driverSupportsMode`
  helper, the single place both admission sites ask "can this driver service
  this endpoint's Mode." `registerEndpoint` now switches on `endpoint.Mode`:
  `ModeManagedStdio` is byte-identical to before (same three capabilities, same
  error); `ModeUnmanaged` requires BOTH an explicit `CapabilityUnsupported`
  declaration on all three managed-stdio capability fields (never silently
  omitted) AND a driver registered for that Provider that explicitly declares
  `ModeCapableDriver` support -- a distinctly-named error separates the two.
  `Issue` re-checks the SAME driver-capability fact, not merely State/Mode,
  because (per Amendment 1) a registration-time check alone is a stale
  attestation once a process restarts holding a different driver.
  `tickCommand` -- the actual effect-time dispatch site, immediately before any
  `driver.Inject` call -- gained the check it was missing entirely: a driver
  present for the Provider but not declaring support for this endpoint's Mode
  now holds with no effect, closing the concrete failure Master named (a
  restarted process holding only a stdio driver silently routing a native
  endpoint through it).
- **`internal/lifecycle/types.go`** (SOW-16's own commit, unchanged this rev):
  `ActorEndpoint.RelayInstanceID`, proven immutable once set by the existing
  `Store.PutEndpoint` -> `writeImmutable` contract -- no new enforcement code
  needed, a fresh test proves the existing mechanism actually covers the new
  field.
- **`internal/unattendedbridge/bound_terminal_driver.go`**: `BoundTerminalDriver.
  SupportsEndpointMode` declares `ModeUnmanaged` only -- verified, not merely
  asserted, against `Inject`'s actual body (see ledger claim 2).
- **`cmd/zeo/bridge_watcher.go`**: `bridgeEnqueueCommand`'s Controller now wires
  a capability-only, zero-valued `BoundTerminalDriver` for both Providers --
  Master's explicit instruction that a driverless enqueue path is "a WIRING
  PROBLEM TO SOLVE EXPLICITLY... not grounds to replace a current-capability
  check with a historical assumption." `SupportsEndpointMode` is a pure
  function of the enum value; `Issue` never calls `Inject`/`Poll`, so the
  driver's other, unwired fields are never reached from this path.
- **`internal/lifecycle/mode_admission_test.go`** (new) and an update to the
  pre-existing `TestIssueRefusesUnmanagedEndpoint` in `controller_test.go` --
  see ledger claim 1 for the full account, including
  `TestRestartedControllerCapabilityCheck`, Master's required four-point
  counterexample, "the whole ruling in executable form."

## C. Self-corrections caught before commit -- named, not buried

Two real defects in this stream's own uncommitted first draft were caught by
Master's review and fixed before anything landed, per this chain's own
`SELF-CORRECTION` discipline:

1. **Presence was not capability.** The first draft's `driverSupportsMode`
   accepted a bare `c.Drivers[Provider] != nil` for admission purposes in one
   early sketch, and separately, even after adding `ModeCapableDriver`, still
   short-circuited `ModeManagedStdio` to `true` for ANY driver including one
   that explicitly declares otherwise -- a latent wrong answer. Both fixed:
   presence alone is never sufficient, and a driver that opts into declaring
   capability at all is asked directly for every mode, never defaulted around.
2. **A registration-time check was trusted at effect time.** The first
   draft's `Issue` accepted `ModeUnmanaged` on the endpoint's stored Mode
   alone, reasoning it was "durably proven" by an earlier `registerEndpoint`
   call -- Master's correction: capability is a fact about the CURRENT
   driver in the CURRENT process, not a historical attestation. Fixed at both
   `Issue` and, more importantly, at `tickCommand` -- the actual dispatch
   site -- which had NO capability check at all before this rev.

## D. The courier interface: this stream's confirmation

Master relayed the supervisor's proposed `internal/nativecourier` contract
(package `internal/nativecourier`, work_repo `bd42d10`) and two live
corrections. Recorded here as this stream's explicit agreement, since Master
asked for confirmation "not a discussion" and this chain's own channel
discipline puts agreements in the SOW, not chat:

- **Durability stays entirely on this stream's side.** Dispatch intent is
  persisted BEFORE any call into the runner -- this is exactly
  `BoundTerminalDriver.Inject`'s existing freeze-before-effect sequence
  (`Fences.Mint` then `Messages.SendMessage`/`BeginDelivery`, both before any
  transport effect); the existing `DispatchFenceRecord.Fence` value serves as
  the runner's `Dispatch.DispatchID` with no new field needed.
- **At-most-one CALL per dispatch is this stream's guarantee** (the still-
  outstanding single-send-per-dispatch guard, SOW-17's restaufwand item 2);
  at-most-one SEND per call is the runner's.
- **AMBIGUOUS is handled as a first-class outcome, never collapsed to
  failure and never blind-retried** -- this maps directly onto relay.py's
  EXISTING ambiguous-attempt machinery (`delivery_attempt_status: "ambiguous"`,
  `reclaim_expired_delivery_attempt`, `authorize_replay_of_ambiguous`),
  already proven this session's earlier phases; the runner's AMBIGUOUS
  outcome is what triggers consulting that durable record rather than
  inventing a parallel ambiguity concept.
- **A returned `Outcome` is evidence to verify, never self-authenticating**
  -- Master's own retraction, agreed: this stream will check observed
  recipient and payload byte-for-byte against what it dispatched, plus the
  native `msg_id`, the allowing hook id, and the guard digest, before
  treating any `SUCCESS` as real.
- **`Dispatch.Target` is the canonical native ref-qualified recipient, never
  a relay instance id** -- confirmed as this stream's own boundary: the
  materialization flow (§E below, not yet built) is exactly what resolves a
  relay instance id to that native ref, per RULING-442 SS2.5's mapping
  requirement, before ever calling the runner.
- **Capability declaration's home: `BoundTerminalDriver.SupportsEndpointMode`
  (this stream's package), never the courier package.** The proposed courier
  signature (`Dispatch{Target, Payload, DispatchID}`) carries no
  `EndpointMode` concept at all -- it is a transport executor, not an
  admission gate. `lifecycle.ModeCapableDriver` is specifically a
  `lifecycle.Driver`-facing query; `BoundTerminalDriver` is the `Driver`
  implementation that will call the runner, so the declaration stays there,
  already built and verified (§B, ledger claim 2).

## E. Restaufwand (4) — named, not built this round

1. `BoundTerminalDriver`'s own call into `internal/nativecourier.Runner.Send`,
   replacing (or composing with) `BoundTerminalTransport.Deliver` for the
   send half.
2. The single-send-per-dispatch guard (this stream's at-most-one-CALL
   guarantee named in §D).
3. The materialization/registration CLI flow for an existing native console,
   populating `RelayInstanceID` at registration from a live, explicit
   console-to-relay-instance mapping (never a name or suffix), and resolving
   `Dispatch.Target`'s native ref-qualified form from that same mapping at
   dispatch time.
4. The RULING-442 SS2.6 / RULING-444-required executed roundtrip proof
   (courier-exit -> receiver-submit -> watcher-restart -> completion).

## F. Resume pointer

Next act: begin the materialization flow (§E item 3), since it is the one
piece both the courier's `Dispatch.Target` resolution and the registration
gate this rev just opened both depend on. `ZEO_RELAY_ROOT` is set in this
shell's environment to the real production relay root; any direct in-process
`relay.py` exercise for verification MUST run with it unset
(`env -u ZEO_RELAY_ROOT`) against a `scaffold.init_corpus`-initialized temp
directory.

**Channel audit:** all decisions, ruling-acknowledgments, agreements, and
findings from this session are filed in this SOW chain — yes, this rev,
including the courier-interface confirmation in §D.
