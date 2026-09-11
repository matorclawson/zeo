---
sow: runtime-unattended-bridge
n: 18
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 17
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
requested_by: "Master relaying the exact-12d fleet rehearsal finding (request 8ea84935, whole 14051 bytes SHA256 28b9581773ffc2baa328503e8224e34f9b3c661e32c3c6a23dd8da884ea7ceab, verified and read): the existing 31 native consoles carry zero lifecycle endpoints, bridgeEnqueueCommand requires an already-registered endpoint, Controller.Issue requires ModeManagedStdio, and RelayInstanceID has no production writer -- naming this a third instance of built-pieces-with-no-connection and expanding RULING-442 section 2.5 to cover a materialization/registration flow for an existing native console plus population of the immutable RelayInstanceID field, with four prohibitions (no seeded-precondition-only proof, no second provider, no mislabeling an interactive console as managed stdio, read the actual admission contract) and the explicit instruction to return a shared-contract departure here if the contract cannot stretch"
binds: [operator-runtime-restoration]
done_when: "Master rules on this SOW's recommended extension to Controller.Issue's mode gate -- ruling recorded in a superseding SOW rev with status != RULING-REQUESTED, after which this stream builds the registration flow against the ruled contract, never before"
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 37eb93f7
last_head_work_repo: d2bf669e3e90259c8181059db04adc268c277e48
ledger:
  - claim: registration-gap-traced-to-exact-source-lines-not-theorized
    state: FINDING
    commit: "none — recon, no code changed this round"
    check: "Read directly this round: cmd/zeo/bridge_watcher.go bridgeEnqueueCommand (--endpoint-id required, store.Endpoint(*endpointID) refuses if not already registered -- there is no register-on-enqueue path); internal/lifecycle/controller.go Controller.Issue line 111, '(endpoint.State != EndpointActive && !(...OrientSuccessor)) || endpoint.Mode != ModeManagedStdio' -- UNCONDITIONAL, no other Mode is ever accepted for issuance, including the already-existing ModeUnmanaged (EndpointMode = UNMANAGED_INTERACTIVE, types.go:33, already a recognized value in ActorEndpoint.Validate's allowed-mode list at types.go:144, but never accepted by Issue); internal/service/coordinator.go admitAndStartLifecycleEndpointWithRegistration (line 1021) calls Controller.RegisterEndpoint/RegisterProductionEndpoint (controller.go:42/48) THEN separately calls startLifecycleEndpoint -- registration and starting a provider are STRUCTURALLY SEPARABLE at the Controller layer even though the Coordinator's convenience wrapper couples them"
    gate: "none — recon"
---

# SOW — runtime-unattended-bridge · Rev 18 · the native-console registration gap, ruling requested

## A. The gap, traced to source (not theorized)

Master's relay of the exact-`12d` fleet rehearsal (verified, full log read) found
that all 31 running native consoles carry zero lifecycle endpoints. This SOW
traces exactly why, reading the code rather than inferring:

1. **`bridgeEnqueueCommand`** (`cmd/zeo/bridge_watcher.go:218-263`) requires
   `--endpoint-id` naming an ALREADY-REGISTERED endpoint (`store.Endpoint(*endpointID)`
   refuses outright if it isn't). There is no register-on-enqueue path.
2. **`Controller.Issue`** (`internal/lifecycle/controller.go:88-113`) refuses
   unconditionally unless `endpoint.Mode == ModeManagedStdio` (line 111). No
   other `EndpointMode` may ever have a command issued against it — not even
   `ModeUnmanaged` (`UNMANAGED_INTERACTIVE`, `types.go:33`), which **already
   exists** as a recognized value in `ActorEndpoint.Validate`'s own allowed-mode
   list (`types.go:144`) but is never accepted by `Issue`.
3. **Registration and starting a provider are structurally separable.**
   `Coordinator.admitAndStartLifecycleEndpointWithRegistration`
   (`internal/service/coordinator.go:1021`) calls `Controller.RegisterEndpoint`
   / `RegisterProductionEndpoint` (`controller.go:42`/`48`) — bare
   registration, no process launch — and only THEN, as a separate step, calls
   `startLifecycleEndpoint`. The Coordinator's convenience wrapper couples
   them; the `Controller` primitive does not.

**Fact 3 is the load-bearing one.** It means a materialization/registration
flow for an already-running native console CAN call `Controller.RegisterEndpoint`
directly, with an `ActorEndpoint{Mode: ModeUnmanaged, ...}`, and NEVER call
`startLifecycleEndpoint` at all — satisfying Master's "do not start a second
provider" prohibition by construction, not by discipline. **What remains
genuinely blocked is fact 2**: even a correctly-registered, never-started
`ModeUnmanaged` endpoint still cannot have a command issued against it,
because `Controller.Issue`'s mode gate excludes everything but
`ModeManagedStdio`.

## B. Why this is a ruling request, not a unilateral fix

`Controller.Issue` is shared machinery in `internal/lifecycle/controller.go` —
every consumer of the lifecycle package, not only this stream's bound-terminal
composition, is affected by widening its mode gate. Per RULING-442 §0, "a
choice that DEPARTS from the shared contract comes back for a ruling; a
choice that merely realizes it does not." Extending `Issue`'s accepted modes
departs from the existing contract. This stream's own `unattendedbridge`
package cannot resolve fact 2 without touching code it does not own.

## C. This stream's lean

**Extend `Controller.Issue`'s mode check to also accept `ModeUnmanaged`
endpoints, gated on a Driver actually being registered for that endpoint's
`Provider` in `c.Drivers`** (so an unmanaged endpoint with no capable driver
still refuses, rather than silently accepting a mode nothing can service).
Concretely, replace line 111's `endpoint.Mode != ModeManagedStdio` with a
check that accepts `ModeManagedStdio` unconditionally (unchanged behavior for
every existing caller) OR `ModeUnmanaged` when `c.Drivers[endpoint.Provider]`
is non-nil. This:

- **Reuses the existing `ModeUnmanaged` value** rather than inventing a new
  `EndpointMode` — it already carries exactly the right semantics ("an
  existing interactive console we do not manage the process lifecycle of"),
  and it is already accepted everywhere else `ActorEndpoint.Validate` is
  checked.
- **Satisfies "no second provider"** — nothing about registering a
  `ModeUnmanaged` endpoint or widening `Issue`'s gate calls
  `startLifecycleEndpoint`; that function is untouched by this proposal.
- **Satisfies "no stdio mislabeling"** — the endpoint is registered as
  `ModeUnmanaged`, its true transport, never `ModeManagedStdio`.
- **Gives `RelayInstanceID` a real production writer**: the materialization
  flow that calls `RegisterEndpoint` for an existing console is exactly where
  `RelayInstanceID` gets populated — resolved from a live, explicit
  console-to-relay-instance mapping at registration time (the same canonical
  mapping RULING-442 §2.5 already requires, never guessed from a name or
  suffix), not left as a type-only field with readers and no writer.

**What this SOW does NOT propose**: the materialization flow's own concrete
shape (what CLI verb, what input names an existing console, how the
console-to-relay-instance mapping is actually resolved at registration time
beyond "live and explicit, never guessed"). That is real design work this
stream will do once the `Controller.Issue` question is settled — building it
against an unsettled shared-contract question would risk exactly the
SOW-15-style rework this stream's own chain has already paid for twice this
session.

## D. The four prohibitions, addressed directly

- **No seeded-precondition-only proof.** Not claimed here — this rev is a
  recon-and-ruling-request, not a completion claim. The eventual proof this
  stream owes is a REAL materialization flow tested against an actual running
  console reachable through `zeo bridge enqueue` end to end, not a fixture
  that seeds `Store.Endpoint` directly.
- **No second provider.** Satisfied by construction (§A fact 3, §C).
- **No stdio mislabeling.** Satisfied by construction (§C: `ModeUnmanaged`,
  never `ModeManagedStdio`).
- **Read the actual admission contract.** Done this round (§A); the specific
  reason the contract does not currently stretch is `Issue`'s line-111 mode
  gate, named precisely rather than gestured at.

## E. Resume pointer

Blocked on Master's ruling on §C. Once ruled, build: (1) the
`Controller.Issue` mode-gate change if the lean is accepted (shared file,
Master's own touch or explicit clearance for this stream to make it — TBD by
the ruling itself), (2) the materialization/registration CLI flow for an
existing console, (3) `RelayInstanceID` population wired into it, (4) then the
native courier and the executed roundtrip proof this stream already owes from
SOW-17's restaufwand, which this registration gap sits directly upstream of —
a courier with nowhere to enqueue against proves nothing end to end no matter
how well it sends.

**Channel audit:** all decisions, ruling-requests, and findings from this
session are filed in this SOW chain — yes, this rev.
