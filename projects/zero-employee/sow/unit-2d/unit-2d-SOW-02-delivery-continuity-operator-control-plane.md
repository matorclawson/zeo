---
sow: unit-2d
n: 2
identity_note: 'n: 2 is the identity reserved by zeo mint after the initial noncanonical n: 1 draft was rejected before filing; it is retained by mint receipt, not inferred from directory position.'
schema_rev: 17
project: zero-employee
status: DRAFT
lifecycle: DESIGN-MEMO
created: '2026-08-30'
updated: '2026-08-30'
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zeroemployeeorg/zero-employee
requested_by: msg_b024b235-af47-4059-a1f8-9ed12b75b65f
done_when: 'One documentation-only charter is independently approved on its exact head; implementation remains separately released.'
restaufwand: 1
---

# Unit 2D charter — delivery continuity and Operator control plane

## Status, outcome, and boundary

**Document status:** `DRAFT`; the surrounding work packet is `ACTIVE`. This is not
implementation authority.

Unit 2D makes organizational execution survive a provider-session death,
replacement, or disconnection without making the Operator reconstruct the state.
Its governing outcome is:

> ZEO identifies valid project seats, binds runtime sessions to them, issues bounded
> work packets, preserves recoverable delivery state, reconciles Git/provider/runtime
> evidence, re-seats work safely, and presents genuine Operator decisions without
> making the Operator the relay, scheduler, archaeologist, or worktree janitor.

Unit 2 closes only after 2A, 2B, 2C, and 2D are independently approved, merged,
and post-merge verified. Unit 3 is blocked by the Unit 2D gate.

This charter owns durable organizational objects and their rules. It does **not**
implement mailbox transport, autonomous scheduling, provider adapters, credential
provisioning, workspace execution, physical collection, or a final Operator UI.
Those remain owned by later units as specified below.

## Grounded baseline and source classification

The charter starts from fetched org `origin/main`
`8727a33e6dd423fdb8cd04483dc8c000a3dd75d3`. The work repository's fetched
`origin/main` is `4710a218dadb10dc839764fa336a576ce5bd2b45`, which contains
the accepted Unit 2C merge. Unit 2C is `CLOSED`; its integration receipts,
not this charter, remain the authority for that merge.

| Input | Class | Charter treatment |
| --- | --- | --- |
| Principal Unit 2D assignment `msg_b024b235-af47-4059-a1f8-9ed12b75b65f` | OPERATIVE | This charter's mandate and required scope. |
| Unit 2C closure `msg_31ba72d1-3e2f-4227-9f23-f5e790a5736a` and merge `4710a218dadb` | CLOSED | Boundary and integration point only. |
| `ruling/RULING-379-go-successor-runtime-compatibility-boundary.md` | OPERATIVE | Python 0.10.x coexistence and actor-provisioning fence. |
| `ruling/RULING-391-branch-durability-is-orthogonal-to-lifecycle.md` | OPERATIVE, with later Principal disposition | `remote_reachability` means connectivity only; generic remote-ref containment is a Unit 2D/7 concern. |
| Unit 2D sequence and Operator-control-plane cosigns | OPERATIVE | Unit 2D adoption, scope allocation, and Unit 3 gate. |
| Operator message-envelope directive and its filed acknowledgement | OPERATIVE | Canonical envelope and delivered-versus-sent rule. |
| Org PR #109 `2160120147646571aa97ef86d6dfbba5f015c5db` | PROVISIONAL | Delivery/message-identity design input; no doctrine is inferred from its open state. |
| Org PR #112 `6401d3624f8fd2ef40f61ae3460c0df9b70d7eb0` | PROVISIONAL | External-subject capsule design input only. |
| Org PR #113 `1a07036c69848309243f4708ed03615e8c1e3150` | PROVISIONAL | Canonical-seat design input only; the Principal's four-seat decision is authoritative. |
| Org PR #114 `3284371052a269199bebc636a261a3de6b62d383` | PROVISIONAL | Closure narrative only; the Principal closure is authoritative. |
| Unit 4, 5, 7, 10, and 11 implementations | QUEUED | Explicitly excluded capability owners. |

An open PR or sandbox document is persuasive evidence, not operative doctrine. An
unsupported fact remains `UNVERIFIED` and is quarantined rather than inferred.

## Object model

### 1. Project organization

`ProjectOrganization` is an immutable, versioned declaration containing project ID,
canonical seats, authority grants, capability delegations, separation-of-duty rules,
appointment rules, and allowed external-subject classes. For this project the only
declared seats are `Operator`, `Principal`, `Master`, and `Sparring`.

`Seat` is a durable organizational address. A provider model, process, tmux session,
or provider session is never a seat. Capabilities such as integration are exercised
under a declared seat's authority; they do not create an `Integrator`, `Steward`, or
successor seat. Re-seating changes a binding, never the durable seat identity.

The following pre-effect refusals are required:

`SEAT_NOT_DECLARED`, `SEAT_AUTHORITY_MISSING`, `SEAT_OCCUPANCY_UNVERIFIED`,
`PROVIDER_SESSION_BINDING_MISMATCH`, `SELF_REVIEW_PROHIBITED`,
`SELF_INTEGRATION_PROHIBITED`, and `SEPARATION_OF_DUTY_UNSATISFIED`.

### 2. Runtime seat binding and external subject

`RuntimeSeatBinding` binds a declared seat to an attempt, provider session, provider
model/runtime provenance, lease, activation receipt, and revocation state. It is not
the source of organizational authority. A resumed provider session under another seat
refuses; replacement creates a new binding/attempt and preserves the old evidence.

`ExternalSubjectBinding` binds a seat to immutable external subject identifiers for
an external effect. For GitHub, the numeric user ID is authoritative and login is
advisory. A shared subject cannot satisfy independent review. Unit 2D records and
validates the binding; Unit 7 owns Keychain provisioning, isolated `GH_CONFIG_DIR`,
SSH identities, and execution capsules. Ambient `gh auth switch`, shell variables,
or an observed login never alter organizational identity.

### 3. Work, delivery, and execution identities

`WorkPacket` is the bounded organizational mandate. It contains a stable ID,
governing mandate/SOW reference, outcome, owning seat, dependencies, starting evidence,
writable and read-only scope, acceptance requirements, needed authority, checkpoint
policy, retry/recovery policy, and terminal disposition. A prompt, chat request, or
provider task is not a work packet.

`DeliverySession` is the durable continuity envelope for one bounded delivery.
`Attempt` is one execution binding in that session. `ProviderSession` is one vendor
runtime used by an attempt. `Checkpoint` is recoverable durable state. `Delivery` is
an immutable proposed result evaluated by Unit 2C or its applicable domain evaluator.
These identities are distinct. Restarting a provider starts a new attempt/binding; it
does not mint a new mandate or discard the delivery session.

### 4. Occupancy, messages, decisions, and reconciliation

`OccupancyRecord` records only `ACTIVE`, `BLOCKED`, `PAUSED`, or `ENDED`, together
with seat, attempt, packet, reason/next wake where applicable, and durable receipt.
It is execution evidence, not business completion. A declaration exists only when
recorded in the governed durable channel; memory, undelivered chat, or recollection
cannot arm or backdate a clock. Unit 5 owns autonomous cadence enforcement,
attention policy, and escalations.

`OrganizationalMessage` contains message ID, declared sender/recipients, authority,
immutable content digest, correlation, causation, optional supersession, bound object,
and recipient-specific delivery state. Its time model keeps four distinct facts:
`CREATED AT` is sender-claimed creation time; `RECORDED AT` is governed
durable-channel ingestion time and is the authority for evidence clocks and
no-backdating; `DELIVERED AT` is recipient-specific delivery time; and
`ACKNOWLEDGED AT` is recipient-specific acknowledgement time. Causal order comes from
message relationships, not wall-clock comparison. A contradictory claimed time produces
`MESSAGE_TIME_INCONSISTENT` without erasing otherwise valid durable evidence.
Identifier-valued fields contain exactly one identifier. Channel-native IDs are transport
evidence, never message identity. Delivery state is `QUEUED`, `DELIVERED`,
`ACKNOWLEDGED`, `UNDELIVERABLE`, or `SUPERSEDED`; a message is not operationally
delivered merely because it was sent. Unit 4 owns transport, retry, acknowledgments,
and cross-session routing.

`OperatorDecisionPacket` contains Operator identity binding, decision request,
alternatives and recommendation, business consequence, risk/reversibility, deadline,
the Operator decision, decision receipt, and a governed invocation of an already
authorized effect. The Operator is the destination of genuine judgment, never a
transport between seats; a raw PR is not a decision packet.

`ReconciliationRecord` compares declared seat to provider binding, packet to active
attempt, handover claim to Git reachability, local branch to remote checkpoint,
worktree registration to filesystem reality, accepted delivery to integration branch,
external provider state to durable receipts, and sent to delivered message state.
Contradiction or missing evidence is quarantined and surfaced; it is never filled by
guessing.

## Authority and ownership matrix

| Concern | Unit 2D responsibility | Explicit owner outside Unit 2D |
| --- | --- | --- |
| Project seats, authority declarations, occupancy records | Define durable objects and validate declared-seat use | Unit 3 expands organization/business semantics. |
| Runtime binding, re-seat, delivery sessions, handover | Bind and reconstruct continuity evidence | Unit 6 executes provider adapters. |
| External subject identity | Record numeric-subject binding and separation predicates | Unit 7 provisions credentials/capsules and isolates CLI/SSH state. |
| Work packets/checkpoints | Define bounded packet and recovery objects | Unit 5 enforces autonomous clock/escalation policy. |
| Message identity and recipient resolution | Define message object, digest, identity and delivery states | Unit 4 transports, retries, acknowledges, and routes. |
| Reconciliation and stranded risk | Reconcile facts; classify and quarantine | Unit 7 performs repository/workspace execution and later generic containment tooling. |
| Conservative collection | Eligibility, windows, ownership, plan and receipt; never silently discard | Unit 7 workspace adapter performs physical worktree operations. |
| Operator control plane | Decision objects and governed invocation boundary | Unit 10/11 provide eventual UI and acceptance experience. |
| Exact-head integration | Consume Unit 2C receipts, never reimplement merge policy | Unit 2C governs evaluation/authorization/prepare/certify. |

## Lifecycle and persistence

### State transitions

| Object | Valid transition | Refusal / recovery rule |
| --- | --- | --- |
| Work packet | proposed → active → terminal (`SATISFIED`, `BLOCKED`, `CANCELLED`, `SUPERSEDED`) | Only its declared authority may transition it; unsupported state quarantines. |
| Delivery session | opened → checkpointed ↔ attempted → delivered → accepted/integrated or terminal | A new attempt retains predecessor receipts; no silent abandonment. |
| Runtime binding | issued → active → revoked/ended | Wrong-seat resume refuses before provider effect. |
| Occupancy | `ACTIVE` ↔ `PAUSED`/`BLOCKED` → `ENDED` | A durable declaration/receipt is required; `PAUSED`/`BLOCKED` retain reason and next wake. |
| Message delivery | queued → delivered → acknowledged | Duplicate same-ID/same-digest is idempotent; same ID/different digest quarantines both; supersession preserves history. |
| Collection | candidate → classified → planned → approved effect → receipted | Uncertain local bytes or ownership are quarantined; never delete or silently stash. |

Authoritative persistence is ordered as follows:

1. Append-only governed journals and immutable receipts.
2. Git-held mandates, policies, rulings, and settled receipts.
3. SQLite as a rebuildable operational index/projection.
4. GitHub, provider runtimes, worktrees, and processes as observed substrates.
5. Status summaries and dashboards as disposable projections.

SQLite loss must rebuild from journals and receipts. Unsupported gaps are quarantined,
not synthesized. Heartbeats do not create a Git commit each time.

## Handover, resume, and stranded-risk rules

A successor binding reconstructs from durable evidence without predecessor narrative:
packet identity/purpose, last recoverable checkpoint, exact branch and pushed SHA,
local-byte disposition, blockers, pending review/decision, registered worktrees, and
next bounded action. The address stays `Master`, never `Successor Master`.

The stranded-risk record distinguishes clean remote checkpoint, pushed-unintegrated
delivery, local-only commits, uncommitted bytes, missing/foreign worktrees, unreachable
handover commit, ambiguous repository identity, and hybrid-bare topology.
`REMOTE_REF_CONTAINMENT_MISSING` is a durable containment predicate. It must not be
confused with `remote_reachability`, which retains its RULING-391 connectivity meaning
and is never proof of pushed-byte durability.

Collection is conservative: it verifies eligibility, recovery window, ownership, and
local-byte class; records quarantine decisions, plans, and receipts; and never deletes
or stashes uncertain work. It remains correct without a Unit 7 workspace adapter.

## Command/API boundary

Unit 2D's eventual command/API surface manipulates durable objects only: declare and
inspect project organization; bind/revoke/re-seat runtime sessions; create/inspect
work packets and delivery sessions; checkpoint/handover/resume; reconcile; plan
collection; create/resolve messages; and create/record Operator decision packets.
Every command accepts/returns canonical IDs and receipts, supports deterministic
projection rebuild, and refuses undeclared identity or missing authority before effect.

It does not provide chat-channel commands, schedule/wakeup commands, provider-launch
commands, credential setup, ambient account switching, worktree mutation, or a final
Operator UI. Those effects require their owning unit's adapter and an already-authorized
invocation.

## Compatibility and Unit 2C integration

RULING-379 Approach B remains binding: Python 0.10.x is the supported canonical
implementation and interpretive authority for existing Python corpora during
coexistence. Unit 2D preserves compatible organizational meaning and provenance but
does not cut over Python, retire it, replace its CLI, or modify/wrap Python
`zeo seat launch`. Go actor provisioning and runtime supervision remain later explicitly
ruled work.

Unit 2D consumes Unit 2C's immutable governance receipts for an accepted delivery:
exact-head review, authorization, preparation, provider merge, certification, and
containment evidence. It does not rederive latest substantive review, merge settings,
or structural merge policy. Its role is to bind these receipts to delivery continuity,
handover, reconciliation, and Operator-facing decision evidence.

## Failure-injection acceptance matrix

The later implementation must prove the following, not merely name them.

| # | Injection | Required result |
| --- | --- | --- |
| 1 | Master provider dies after pushed checkpoint | A new binding resumes without predecessor narrative. |
| 2 | Handover names unreachable commit | Reconciliation refuses completion. |
| 3 | Two attempts claim one exclusive key | Exactly one acquires it. |
| 4 | Provider resumes under wrong seat | Launch refuses. |
| 5 | Message targets `Integrator`, `Steward`, or `Successor Master` | Recipient resolution refuses undeclared seat. |
| 6 | Sender lacks claimed authority | Refuses before effect. |
| 7 | GitHub subject mismatches seat binding | External effect refuses. |
| 8 | One external subject supplies both sides of review | Independent review refuses. |
| 9 | SQLite projection is deleted | Rebuild from authoritative records produces the runnable state. |
| 10 | Lease expires with uncommitted worktree bytes | Collection quarantines. |
| 11 | Handover omits local-byte disposition | Re-seat refuses or enters explicit recovery. |
| 12 | Same message arrives twice | One organizational effect. |
| 13 | Same message ID has different content | Both forms quarantined. |
| 14 | Correction supersedes message | History remains retrievable. |
| 15 | Filed verdict cannot be read by recipient | It remains undelivered, never silently counted. |
| 16 | Global `gh auth switch` occurs | Bound organizational identity is unchanged. |
| 17 | Repository target and ambient directory differ | Execution refuses. |
| 18 | Operator is absent | Internal coordination continues without Operator relay. |

## Non-goals and declared limitations

Unit 2D does not implement WhatsApp/Telegram adapters; mailbox transport; autonomous
attention scheduling/evidence-clock enforcement; provider-specific execution adapters;
Keychain provisioning; GitHub account switching via shell state; final worktree
sandboxing/physical garbage collection; hosted coordination services; final Operator UI;
organization-wide mandate migration; Unit 3 semantics; or Unit 4/5/7/10/11 capability
under a Unit 2D name. Kafka, Temporal, Kubernetes, service mesh, broker,
Prometheus/Grafana stack, and companion database service are prohibited.

Bootstrap GitHub comments/issue trails are a labeled interim durable channel, not the
future mailbox. External-subject capsules are required data/validation in Unit 2D, while
their protected provisioning is a Unit 7 concern. The full Operator experience, transport
delivery, and autonomous enforcement remain unavailable until their owning units land.

## Implementation sequencing and completion evidence

1. This charter receives exact-head independent review and Principal disposition.
2. Principal releases a separately bounded Unit 2D implementation packet.
3. Implementation defines schemas, append-only journals, receipts, rebuildable index,
   deterministic APIs, and migration/recovery tests without absorbing later units.
4. The implementation passes the eighteen failure injections, compatibility/redaction
   checks, and a no-phantom-seat/seven-day continuity fixture with the later-unit parts
   supplied only by authorized test doubles.
5. Independent review, authorized integration, post-merge certification, and a
   containment receipt close Unit 2D; only then can complete Unit 2 and Unit 3 advance.

Completion evidence for this charter is: an exact documentation-only diff at this path;
source classification preserved; all twelve capabilities, persistence hierarchy,
boundaries, refusal codes, eighteen injections, compatibility statement, and Unit 2C
integration point present; independent exact-head Sparring verdict; and Principal
disposition. It is not a claim that the implementation exists.
