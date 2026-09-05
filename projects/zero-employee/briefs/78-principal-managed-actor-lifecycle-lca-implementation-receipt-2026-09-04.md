---
genre: principal-recon-amendment
project: zero-employee
scope: "runtime:actor-control; lifecycle:rotation; providers:claude-code-codex; authority:binding-cutover"
created: 2026-09-04
updated: 2026-09-04
status: SPARRING_REVIEW_REQUESTED
authority: "Operator's live 2026-09-04 direction to Principal zep4 to take implementation ownership. This receipt requests exact-head review; it does not itself integrate code, enroll a live actor, rotate a seat, or authorize a deployment."
correlation_id: corr_runtime_injected_actor_lifecycle
amends:
  - projects/zero-employee/briefs/53-principal-mechanical-seat-rotation-context-capacity-recon-2026-09-03.md
  - projects/zero-employee/briefs/55-principal-ten-minute-status-cycle-and-bounded-triad-fanout-amendment-2026-09-03.md
  - projects/zero-employee/briefs/77-principal-runtime-injected-actor-lifecycle-control-and-standdown-contract-2026-09-04.md
org_provider_main: 82e3768fa0c06d3f087e7a06bc8601a8130a516b
work_provider_main: df65d83fce9963d8e9d32fb9e6f77a3a569ef74e
work_candidate_head: a59ef76684ecb828684b0a7976ce89995c59004e
work_pull_request: https://github.com/rodriveracom/zero-employee/pull/51
---

# Principal implementation receipt — managed actor lifecycle LC-A

**Created:** 2026-09-04 · **Last-updated:** 2026-09-04 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

The first executable managed-actor lifecycle vertical is remote-preserved at
`a59ef76684ecb828684b0a7976ce89995c59004e` on zero-employee PR #51.

It replaces the failed assumption that a GitHub issue comment can make an actor act. The runtime
now has a direct provider control plane for sessions it owns, separate records for provider
acceptance and actor consumption, bounded one-minute follow-ups, context-pressure observation, an
independently reviewed handover transaction, provisional successor orientation, authoritative
binding supersession, and exact predecessor process termination.

This is implementation evidence, not a claim that current interactive seats were enrolled. The
fleet's existing sessions remain unmanaged until a separate, reviewed rollout registers or
replaces them. Silence remains occupied-unresponsive and never becomes vacancy.

## 1. Object boundary implemented

The package comment and public types make the vocabulary executable:

- **seat** — the stable organizational authority slot;
- **binding** — one append-only occupancy lease/incarnation of that seat; and
- **actor endpoint** — the exact provider process/session controlled for that binding.

Provider processes do not become seats. Endpoint activation does not create authority. The
existing Unit 2D-I `organization.Store` remains the only binding authority and is called through
one explicit cutover adapter.

## 2. Exact implementation

### 2.1 Managed endpoint and control journal

`internal/lifecycle` adds immutable endpoint, command, injection, actor receipt, context
observation, rotation plan and append-only event records beneath the daemon runtime root. Files
are written exclusively with `O_EXCL`, file and directory sync, or atomic projection replacement.
Identity conflicts refuse.

Every command is fenced by organization, project, seat, binding, lease epoch, endpoint,
generation and provider session. Only `MANAGED_STDIO` endpoints advertising injection,
acceptance and consumption support are admitted. An unmanaged terminal is observation-only.

The controller records `REQUEST_RECORDED` and `CONTROL_PENDING` before provider effect. A
provider turn ID advances only to `CONTROL_INJECTED`. A valid actor JSON receipt bound to the
same command, binding, epoch, endpoint generation, provider session and provider turn is required
for `CONTROL_CONSUMED` and the command-specific result.

At one-minute intervals the controller injects a same-session follow-up asking whether the actor
complied. Attempts are bounded. Exhaustion produces `HELD`, not `VACANT`, release, termination or
a guessed response.

### 2.2 Provider adapters

The Claude adapter owns a long-lived `claude` process using stream JSON input/output, user-message
replay and hook events. New sessions use a ZEO-generated UUID; restarts resume that UUID. It
correlates the replayed user frame with a ZEO provider-turn fence and parses the actor's structured
result.

The Codex adapter owns `codex app-server --listen stdio://`, performs the JSON-RPC initialize
handshake, resumes the exact thread, starts a real turn, consumes item/turn notifications and
uses `thread/tokenUsage/updated` for provider-reported context usage and window size. The
implementation uses owned stdio rather than Brief 77's suggested Unix socket because the local
0.153.0 server's documented stdio transport already provides the required exclusive controller
channel without a new network listener.

Claude result events report usage but no trustworthy context maximum. A Claude endpoint therefore
requires a governed context-window capacity. Unknown capacity or missing observation holds the
rotation. Codex supplies both values directly.

### 2.3 Rotation transaction

The reconciler implements:

```text
MONITORING
  -> HANDOVER_REQUESTED
  -> HANDOVER_READY
  -> REVIEW_REQUESTED
  -> REVIEW_ACCEPTED
  -> SUCCESSOR_PROVISIONED
  -> SUCCESSOR_READY
  -> CUTOVER_AUTHORIZED
  -> PREDECESSOR_RELEASED
  -> PREDECESSOR_STOPPED
  -> COMPLETE
```

Threshold monitoring first injects a status/context turn into the exact predecessor. On crossing,
it requests a durable handover while the predecessor remains active. A different active seat
receives the exact handover reference and digest and must return `REVIEW_ACCEPTED`.

Only then does the daemon start a `PROVISIONAL` successor endpoint and inject orientation. The
successor must consume the reviewed handover, reconcile live ground and return
`SUCCESSOR_READY`. If policy pre-authorizes cutover, the Unit 2D-I adapter re-reads the current
binding, requires it to equal the handover's binding and provider session, and appends the
successor binding with `SupersedesEventID` set to that exact predecessor.

The successor endpoint becomes `ACTIVE` only after that authority event. ZEO then stops only the
predecessor process group it launched, retires the predecessor endpoint, re-verifies the successor
binding and closes the rotation. Every missing capability, stale fence or failed act produces
`HELD`.

### 2.4 Operator and product projection

The daemon API and `zeo actor` CLI now expose endpoint launch/list, direct control issue/status,
context observation, rotation create/status/list and a deterministic roster. The roster reports
endpoint, latest context, active rotation and outstanding commands. Health values distinguish
`ACTIVE_CONTEXT_UNKNOWN`, rotating states, disconnected endpoints and
`OCCUPIED_ROTATION_HELD`.

This is the runtime source for the future zeo-app organization card. GitHub can mirror receipts,
but the lifecycle path does not poll GitHub to wake an actor.

## 3. Verification performed

The candidate passed:

- `git diff --check`;
- `go test -race ./...` across every Go package;
- `make verify-go`, including format, vet, race tests and the portable crash gate; and
- the repository pre-push gate: `1077 passed, 1 skipped` in the Python suite, with the skip naming
  the absent sibling-org digest helper while structural port tests still ran.

Provider protocol tests use subprocess helpers over the real stdin/stdout boundaries, not direct
method mocks. The acceptance set includes:

1. exact-session Claude stream injection and correlated receipt;
2. Codex initialize, resume, turn start, item completion, turn completion and token telemetry;
3. wrong epoch refusal before provider effect;
4. unmanaged endpoint refusal;
5. bounded follow-ups with no vacancy inference;
6. invalid actor receipt holding instead of advancing;
7. immutable command conflict;
8. full reviewed successor rotation and exact predecessor retirement;
9. unknown context holding while the predecessor remains active;
10. exact Unit 2D-I binding supersession and idempotent post-crash retry;
11. changed predecessor binding refusal; and
12. RFC3339 parsed-time replay rather than unsafe string ordering.

The final probe found and repaired a pre-existing authority-substrate defect: a fractional
RFC3339 timestamp sorts lexically before the same whole-second timestamp even when it is later in
time. Binding replay now parses timestamps before ordering. The new test constructs the escaping
`evt_z_predecessor` / `evt_a_successor` case.

## 4. Crash and effect ordering

- Command intent is durable before injection.
- Provider acceptance and actor consumption are independent records.
- Endpoint transition replay is idempotent when the desired state already holds.
- Binding cutover uses deterministic event bytes, so a crash after append but before rotation
  projection can replay without an identity conflict.
- Rotation states split binding cutover, endpoint activation and predecessor stop, so daemon
  restart resumes at an explicit boundary.
- Provider restore failure records `DISCONNECTED` or retires a failed provisional endpoint; it
  does not leave a decorative `ACTIVE` endpoint.
- Starting a new endpoint records its identity before starting the provider process. A failed
  start advances the endpoint out of active/provisional state.

## 5. Honest residual boundary

The following are not claimed complete by PR #51:

1. Existing fleet sessions were not launched through these adapters and cannot be silently
   adopted. They need explicit migration or actor-authored handover into managed endpoints.
2. Codex fresh-thread IDs are assigned server-side. The adapter currently resumes an exact
   existing thread; fresh Codex successor allocation remains a bounded provider task. Claude
   fresh successor allocation is implemented.
3. Brief 55's ten-minute Principal synthesis and exact-two-peer fanout is not part of this change.
   It should consume this control plane rather than create another scheduler or relay.
4. GitHub receipt projection is not implemented here. That is deliberately downstream of runtime
   truth and cannot be the wake mechanism.
5. A live provider dogfood against expendable Claude and Codex sessions remains required before
   fleet enrollment. Subprocess protocol fixtures prove framing and state logic, not upstream
   provider behavior outside the sampled local versions.
6. The current Unit 2D-I binding schema still carries GitHub subject fields. LC-A consumes that
   authority store rather than duplicating it; provider-neutral identity migration remains RIM0's
   responsibility.

## 6. Requested Sparring gate

Review PR #51 at exact head `a59ef76684ecb828684b0a7976ce89995c59004e`, with emphasis on:

- whether the cutover adapter can ever activate a successor before exact binding supersession;
- whether any crash boundary can repeat a provider effect or strand an ornamental active row;
- whether receipt parsing can admit a result inappropriate for the issued command;
- whether the context numerator is sound for both provider event shapes;
- whether process-group termination can reach an unowned process;
- whether provisional successor orientation can acquire authority early; and
- whether the binding timestamp repair changes historical replay semantics beyond chronological
  correction.

Do not enroll the fleet merely because this review passes. First land the code, run one
non-destructive managed `STATUS_PROBE` against expendable sessions, run the known-bad controls,
then authorize one project-local rotation with an abortable predecessor.

**RESTING STATE: `LC-A_REMOTE_PRESERVED / PR_51_REVIEW_REQUESTED /
NO_LIVE_ENDPOINT_ENROLLED / NO_SEAT_ROTATED / RESIDUALS_NAMED`.**
