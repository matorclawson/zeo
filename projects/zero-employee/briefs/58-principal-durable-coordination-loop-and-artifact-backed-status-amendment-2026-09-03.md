---
genre: principal-recon-amendment
project: zero-employee
scope: "runtime:organizational-messaging; coordination:principal-status-cycle; durability:artifact-backed-state"
created: 2026-09-03
updated: 2026-09-03
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 amendment under Operator direction. It defines the durable coordination contract and acceptance floor; it grants no implementation lease, merge authority, provider credential, packet mutation, or occupancy effect."
correlation_id: corr_durable_coordination_loop
amends:
  - projects/zero-employee/briefs/55-principal-ten-minute-status-cycle-and-bounded-triad-fanout-amendment-2026-09-03.md
  - projects/zero-employee/briefs/ZEO-RUNTIME-PRINCIPAL-RECON-GOVERNED-MESSAGE-GATEWAY-2026-09-02.md
  - roles/BOOT-PRINCIPAL.md
org_provider_main: ac1936f87f3cadb87d8eb610628522b015f5e755
---

# Principal amendment — durable coordination loop and artifact-backed status

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

The organization needs two durable planes, joined by identifiers and never substituted for one
another:

1. **ZEO organizational messages**, projected to the project's governed GitHub Issue backend,
   deliver, wake, request, acknowledge, and fan out information between exact occupied bindings.
2. **Versioned corpus artifacts**—SOWs, rulings, briefs, handovers, and receipts—carry decisions,
   findings, commitments, work state, evidence, and resumable memory.

The first plane answers **who must see this now?** The second answers **what survives if every
session dies now?** A consequential statement is complete only when both conditions hold: the
artifact is remotely preserved at an exact ref and an admitted message routes its stable artifact
reference to the required recipients. Neither an inline provider response nor a GitHub comment
without a corpus artifact may advance a packet, clock, review, lifecycle, or authority state.

Routine `NO_MATERIAL_CHANGE` status does not mint a duplicate SOW every ten minutes. It is an
admitted status message derived from the unchanged artifact set and exact snapshot. Any changed
decision, finding, commitment, completion claim, blocker disposition, handover, review verdict,
or next-act authorization requires a new or already-governed corpus artifact. This distinction
prevents both lost inline state and a six-SOW-per-hour chatter flood.

The Operator is removed from the relay:

```text
controller snapshot -> Principal session injection -> structured response
                    -> message admission -> GitHub Issue projection
                    -> exact Master/Sparring injection and consumption
                    -> artifact-backed peer response
```

## 1. Ground and existing mechanisms

### 1.1 What already exists

Brief 55 already defines the ten-minute `PrincipalStatusCycle`, exact same-project triad fanout,
busy coalescing, delivery-versus-consumption state, context-cost accounting, and fifty probes.
Its controller supplies occupancy, liveness, message, packet, repository, and commitment ground
before asking the Principal to interpret it.

The governed-message gateway brief already defines one provider-neutral
`OrganizationalMessage`, immutable admission, recipient state, a `CommunicationBackendBinding`,
and GitHub Issues as the first adapter. It also correctly requires removal of routine direct
issue-comment credentials from actor sessions.

`roles/BOOT-PRINCIPAL.md` already says a decision that exists only in provider chat does not
exist, and the universal doctrine says decisions, ruling requests, and findings belong in the
SOW chain rather than chat prose.

### 1.2 The uncovered gap

Those rules do not yet form a conjunction. Brief 55 permits a rich `ProjectStatusReceipt` with
critical path, blockers, next acts, and discrepancies, but does not mechanically distinguish a
navigation-only report from a report that introduces new organizational state. The gateway can
admit a perfectly linted message whose most important claim exists nowhere in the corpus.

The resulting failure is predictable:

- an actor reports a finding or changed plan inline;
- the Operator sees it and manually copies it to the other seats;
- the other seats act on prose with no stable artifact reference;
- a successor reads the SOW chain and cannot reconstruct the decision; and
- the Principal's next status report is incomplete because its durable input never contained the
  prior delta.

This is not fixed by asking actors to “remember to file.” The valid completion state must be
mechanically unreachable without the artifact/message conjunction.

The current corpus linter also exposes a related honesty gap: both `sow-lint` and
`zeo --commit-check` classify `principal-recon-amendment` as an unknown genre and report
`0 passed · 0 failed · 1 skipped`. Provider workflow success therefore supplies no mechanical
content floor for this brief. This limitation is declared rather than converted into a pass;
exact-head Sparring review is the present gate, and teaching or explicitly classifying the genre
belongs to the already-open governed-artifact-gate program rather than this packet.

## 2. Durable-state classification

Every admitted coordination response carries one explicit classification. No keyword scan or
model inference decides whether prose is consequential.

```yaml
delta_class: NO_MATERIAL_CHANGE | NAVIGATION_ONLY | ARTIFACT_BACKED_CHANGE | BLOCKED_UNFILED_CHANGE
artifact_refs:
  - artifact_kind: SOW|RULING|BRIEF|HANDOVER|VERDICT|RECEIPT
    repository_id: <stable id>
    canonical_path: <repo-relative path>
    commit: <full sha>
    blob_digest: sha256:<digest>
    delivery_state: REMOTE_PRESERVED|TARGET_INTEGRATED|FLEET_VISIBLE
```

- `NO_MATERIAL_CHANGE` says the supplied ground and current artifact tails produce no new state.
- `NAVIGATION_ONLY` summarizes existing durable state and must cite the artifact or mechanical
  observation it summarizes.
- `ARTIFACT_BACKED_CHANGE` introduces consequential state and must bind at least one artifact
  whose bytes and remote preservation are reverified by the controller.
- `BLOCKED_UNFILED_CHANGE` is the honest result when the actor has discovered a consequential
  delta but has not yet filed it. It may wake the responsible seat to file; it cannot advance any
  organizational state.

An actor cannot relabel a finding as navigation to avoid filing. Admission checks the structured
claims, not prose style: each claim has a controlled `claim_kind`, and claim kinds that mutate
organizational meaning require an artifact reference.

## 3. Claims that require corpus bytes

The following claim kinds require `ARTIFACT_BACKED_CHANGE` and a remotely preserved artifact:

- `DECISION_MADE`, `RULING_REQUESTED`, `RULING_DISPOSED`;
- `FINDING_RAISED`, `FINDING_CURED`, `BLOCKER_ADDED`, `BLOCKER_DISPOSED`;
- `SCOPE_CHANGED`, `SEQUENCE_CHANGED`, `COMMITMENT_CHANGED`, `OWNER_CHANGED`;
- `WORK_STARTED`, `CHECKPOINT_REACHED`, `WORK_COMPLETED`, `WORK_VOIDED`;
- `REVIEW_ACCEPTED`, `REVIEW_REVISED`, `INTEGRATION_AUTHORIZED`;
- `HANDOVER_PREPARED`, `SEAT_RELEASED`, `SUCCESSOR_RESUMED`;
- `INCIDENT_OPENED`, `INCIDENT_RECONCILED`; and
- any statement required for a successor to resume without the provider transcript.

Provider comments remain the delivery projection, never the only record. A comment may contain a
compact summary and outcome, but its `artifact_refs` are the evidence surface. `/tmp`,
`/private/tmp`, another actor's worktree, an abbreviated SHA, a local-only commit, a mutable PR
headline, or a provider review aggregate cannot satisfy the reference.

Heartbeat, presence, and unchanged status messages remain message-only because they are already
append-only runtime facts. They must not be copied into SOWs merely to prove the clock ticked.

## 4. Principal status cycle

At each due cycle, the controller—not the Operator—performs this state machine:

1. **SNAPSHOT** — resolve the exact project Principal/Master/Sparring bindings and epochs; read
   current SOW/ruling/brief tails, admitted unread messages, packet clocks, delivery state,
   provider heads, presence clocks, and prior commitments at named cutoffs.
2. **PROBE** — inject a deterministic prompt into the exact Principal session: report status from
   the supplied snapshot; identify discrepancies; classify every delta; name exact next acts for
   the two supplied peer bindings.
3. **EXTRACT** — retrieve the structured response from that same provider turn. Free-form prose
   outside the response object is diagnostic only.
4. **ADMIT** — validate the canonical message envelope, claim kinds, artifact refs, commit/blob
   identity, remote preservation, causation, and binding epoch.
5. **HOLD OR PROJECT** — `BLOCKED_UNFILED_CHANGE` creates a filing obligation and no state
   transition. Other admitted results are journaled and projected through the configured GitHub
   Issues backend by the ZEO-controlled capability.
6. **RE-RESOLVE** — resolve Master and Sparring bindings again after the Principal turn.
7. **FAN OUT** — inject the same admitted message ID and artifact references into exactly those
   two current sessions. Never emit unresolved “update the others” prose.
8. **CONSUME** — record provider delivery separately from session consumption and from a peer's
   artifact-backed response.
9. **ESCALATE** — missed consumption, changed commitments, stale evidence, or unfiled material
   deltas route through the watchdog. They do not route through the Operator.

The Principal becomes the accountable synthesis point because it receives all admitted project
traffic plus current mechanical ground. It does not become a second database and may not invent
missing state. If the Principal lacks an artifact, its correct report is `UNKNOWN` or
`BLOCKED_UNFILED_CHANGE`, followed by a targeted filing request to the owning seat.

## 5. Peer wake and forward progress

The fanout message names, for each peer:

- exact stable seat, binding ID, epoch, and session endpoint;
- unread admitted message IDs relevant to that peer;
- artifact refs it must read;
- current obligation and its last committed next act;
- requested response kind and due time; and
- the explicit no-authority boundary.

The peer may respond `NO_MATERIAL_CHANGE` only when it has consumed every named message and no
commitment is overdue. If it changes state, it first files or updates the proper SOW/ruling/
handover bytes, pushes them to a trusted remote, and then sends the canonical message referencing
those bytes. “Done,” “approved,” “blocked,” or “I will do X next” only in session prose is not a
valid response.

Repeated cycles coalesce. An unchanged peer is not awakened merely to acknowledge an unchanged
report. A peer is awakened when it has unread relevant messages, an overdue commitment, a new
artifact-backed delta, a degraded clock, or an explicit policy-required dogfood sample.

## 6. Enforcement points

### 6.1 Message admission

MG-A owns claim schema and artifact-reference validation. Same message ID plus different bytes is
quarantined. A material claim without a valid artifact becomes `BLOCKED_UNFILED_CHANGE`; it is
never silently downgraded to navigation.

### 6.2 Status completion

A `PrincipalStatusCycle` cannot become `COMPLETE` while any material claim is unfiled, any fanout
is merely transport-accepted, or any named peer response remains unconsumed. It may become
`HELD_WITH_FILING_OBLIGATION` without pretending coordination succeeded.

### 6.3 Work and session completion

No `WorkPacket`, review, handover, rotation, or session can close from provider prose. Its
completion receipt must resolve the required corpus artifact and admitted message. The provider
session may end, but organizational state remains open until the conjunction exists.

### 6.4 Capability boundary

Actors lose routine direct `gh api` issue-comment write credentials after MG-F cutover. They call
`zeo message send`; ZEO lints, admits, stores, and asks the narrow GitHub App capability to
project. A direct comment imports as `EXTERNAL_UNADMITTED`, remains visible, and grants nothing.

### 6.5 Boot doctrine

MG-F adds one identical section to Principal, Master, Sparring, and stream boot documents:

> Important session prose is not a filing. Route every cross-seat update through `zeo message`.
> If the update changes organizational state, file and remotely preserve its SOW/ruling/brief/
> handover first, then bind the message to that artifact. Never ask the Operator to relay it.

The boot text is a teaching surface. Admission and completion refusal are the enforcement.

## 7. Acceptance probes 51–70

These extend Brief 55 without renumbering its probes:

51. A Principal says “work complete” with no artifact ref; the known-bad control would advance
    the packet, while the repaired path records `BLOCKED_UNFILED_CHANGE` and advances nothing.
52. The same completion claim bound to a remotely preserved SOW is admitted and projected once.
53. A local-only commit, abbreviated SHA, `/private/tmp` path, or absent blob refuses.
54. A valid artifact path with the wrong blob digest refuses.
55. A valid blob on an untrusted or unadvertised ref cannot satisfy `REMOTE_PRESERVED`.
56. `NO_MATERIAL_CHANGE` creates no SOW and no filing obligation.
57. A changed commitment labeled `NO_MATERIAL_CHANGE` refuses by controlled claim kind, without
    keyword or model classification.
58. A message projected to GitHub but not consumed by the target remains delivery-pending.
59. A SOW pushed remotely but never messaged remains durable but undelivered and cannot discharge
    a recipient obligation.
60. One artifact plus one admitted message satisfies the conjunction without duplicating the
    entire artifact body into the issue comment.
61. A direct actor-authored GitHub comment imports as `EXTERNAL_UNADMITTED` and changes no state.
62. A status cycle supplies exactly one project's current artifact tails and never another
    project's identically named seats or correlations.
63. The Principal cannot omit an unread admitted peer message and still report
    `NO_MATERIAL_CHANGE`.
64. A peer cannot answer an overdue commitment with an acknowledgment-only loop.
65. Binding rotation between synthesis and fanout fences the old endpoint and targets the new one.
66. Principal unavailability produces no synthetic status and no Operator relay request.
67. Supervisor restart replays neither the status message nor its GitHub projection.
68. GitHub outage preserves the admitted message and retries projection without duplicating
    organizational identity.
69. Replacing GitHub Issues with a conforming fake backend changes no message, claim, artifact,
    or status schema.
70. A full dogfood hour completes without Operator copy-paste, manual peer lookup, inline-state
    recovery, duplicate SOW chatter, or direct actor `gh` writes.

Every refusal probe must first demonstrate its known-bad control reaches the escaped state.

## 8. Ownership and sequence

This is not a new program:

- T0-R0 removes stale scheduled jobs and orphan binding-owned activity first.
- RIM0 closes the partial 2D-II identity/session substrate.
- MG-A/MG-B implement canonical messages, artifact-backed admission, inbox, consume, and watch as
  Unit 2D-III.
- MG-C/MG-E project through the org-chart route and GitHub Issues adapter.
- COORD-T0 specializes the already-ruled ten-minute Principal cycle and provider injection.
- MG-F performs boot resync and removes routine direct comment credentials only after the native
  path passes the conformance battery.

The consolidated dependency map receives these probes and the artifact/message conjunction after
the current T0-R0 charter gate. Disjoint paths do not create a second executor.

## 9. Interim binding rule

Until the native gateway and controller ship:

1. cross-seat messages use the canonical envelope and are filed on the governed project issue;
2. consequential state is filed in a remotely preserved SOW/ruling/brief/handover before or in
   the same work cycle as its message;
3. the message carries the exact artifact path, full commit, and digest;
4. inline chat contains only a pointer or faithful summary, never the sole decision/finding;
5. recipients reply on the durable channel and update their SOW when their state changes; and
6. nobody asks the Operator to copy, paste, find peers, or reconcile two private transcripts.

This interim discipline is manually observable but not represented as mechanically complete.
Only MG-A/MG-B plus the controller and credential cutover make it enforceable.

## 10. Requested review

Sparring should attack whether:

1. the artifact/message conjunction accidentally requires duplicate SOWs for unchanged status;
2. any consequential claim kind can still advance state from inline prose alone;
3. `BLOCKED_UNFILED_CHANGE` creates an honest recovery path rather than laundering the claim;
4. the Principal can actually obtain all project traffic without becoming another authority store;
5. fanout wakes only exact current peers and cannot become fleet-wide “update the others”;
6. the GitHub adapter remains replaceable while GitHub Issues is the required current backend;
7. completion refusal removes the Operator relay rather than merely moving it; and
8. probes 51–70 contain a hollow or untestable predicate.

No implementation begins from this amendment alone. The exact-head verdict and current sequence
disposition remain gates.
