---
brief: zero-employee-go-remaining-program
n: 02
slug: unit-2d-iii
project: zero-employee
genre: brief
created: '2026-08-31'
updated: '2026-08-31'
status: ESTATE-PERSUASIVE
prepared_by: 'principal zep1-predecessor (runtime lost 2026-08-31; roles/ORG-CHART.md)'
provenance: 'Operator-stored Principal estate. Body bytes are the original document, unmodified. Frontmatter added by sparring/zes2 for gate conformance only and carries no endorsement: PERSUASIVE until the live Principal re-decides (PRINCIPAL-SEAT-MEMORY-2026-08-31.md).'
---

# Unit 2D-III implementation charter — organizational messages, handover, resume and delivery continuity

Status: **PRINCIPAL DRAFT — IMPLEMENTATION NOT AUTHORIZED**  
Precondition: Unit 2D-II closed, integrated and operative.  
Owning seat: Master. Independent acceptance: Sparring. Closure: Principal.  
Boundary: durable communication and seat continuity only; no generic transports, retry policy, provider adapters, credentials, worktree provisioning or UI.

## 1. Business outcome

The Operator stops being the normal communications bus. A message for Principal, Master or Sparring is durable before delivery, remains pending across runtime death, is deduplicated across repeated transports, and is delivered only when the addressed authority can consume it. A stable seat can be reoccupied by another runtime/vendor from one handover reference without narrative reconstruction.

Acceptance scenario:

> Kill Sparring while it enforces a Master packet. Start a fresh runtime with only the handover reference. Within ten minutes it verifies the handover, re-observes exact packet/head/clock, refuses stale claims, publishes a ResumeReceipt and issues the next correct event. Operator carries no message and explains nothing.

## 2. Normative aggregates

### 2.1 OrganizationalMessage

```yaml
schema: zeo.organization-message/v1
message_id: msg_<uuidv7>
organization_id: org_<uuid>
correlation_id: corr_<stable-string>
causation_id: msg_<uuidv7> | null
supersedes_id: msg_<uuidv7> | null
from: {seat_id: seat_<uuid>, runtime_binding_id: binding_<uuid>}
to: [seat_<uuid>]
cc: [seat_<uuid>]
authority: <registered-authority-code>
message_type: DECISION|REQUEST|EVIDENCE|VERDICT|OCCUPANCY|HEARTBEAT|INCIDENT|CORRECTION|ACKNOWLEDGMENT
subject: <1..180 UTF-8 chars>
body: {media_type: text/markdown, sha256: <64 lowercase hex>, bytes: <integer>}
bound_objects:
  - {kind: mandate|work_packet|attempt|repository|commit|review|receipt|artifact|handover, id: <exact id>}
created_at: <sender RFC3339 observation>
delivery_policy: REQUIRED|BEST_EFFORT|INFORMATIONAL
```

Body bytes are immutable content-addressed data. Identifier fields contain identifiers only. Sender seat grants no authority by itself; admission checks the 2D-I capsule.

### 2.2 MessageLedgerRecord and four times

Fields: record ID, message/envelope/body digests, `received_at`, `recorded_at`, `effective_at`, admission disposition, binding evidence, previous digest and record digest.

- `created_at`: sender claim; never drives enforcement clocks.
- `received_at`: transport observation.
- `recorded_at`: authoritative journal append time; drives deadlines.
- `effective_at`: decision effect time, default recorded time.

`MESSAGE_TIME_INCONSISTENT` attaches on excessive skew or causal inversion. It does not corrupt the seat; recorded time still governs.

### 2.3 Delivery stream

```text
PENDING → LEASED → DELIVERED
             ├──→ RETRYABLE
             ├──→ UNDELIVERABLE
             └──→ QUARANTINED
PENDING|LEASED|RETRYABLE → SUPERSEDED
```

State is per message/recipient and append-only. A provider comment is `TRANSPORT_ACCEPTED`, not `DELIVERED`, until the target seat acknowledges consumption or its governed inbox records a read.

### 2.4 SeatHandover

```yaml
schema: zeo.seat-handover/v1
handover_id: handover_<uuid>
organization_id: org_<uuid>
seat_id: seat_<uuid>
outgoing_binding_id: binding_<uuid>
cutoff_record_id: rec_<uuid>
cutoff_recorded_at: <RFC3339>
supersedes_handover_id: handover_<uuid> | null
occupancy_at_cutoff: ACTIVE|PAUSED|BLOCKED|ENDED
active_correlations:
  - correlation_id: <id>
    obligation: <next owed act>
    authority_source: <exact id>
    exact_bindings: [<immutable refs>]
    clock: {state: <state>, armed_at: <time|null>, elapsed_ms: <int>, next_deadline: <time|null>}
open_packets: [<refs>]
repository_observations: [<registry id + exact refs>]
known_blockers: [<code + evidence + unblock authority>]
falsified_premises: [<claim + disproving evidence>]
must_not_restart: [<already-consumed acts>]
pending_decisions: [<ids>]
limitations: [<known uncertainty>]
manifest_sha256: <digest>
```

Bundle: `handover.yaml`, `orientation.md`, `manifest.sha256`. Prose explains; structured fields and receipts bind. Secrets are forbidden. Uncommitted work is referenced by quarantine/checkpoint artifact digest.

### 2.5 ResumeReceipt

Fields: resume ID, handover ID/digest, incoming binding, verification time, re-fetched observations, discrepancies, adopted/refused obligations, first action, resulting occupancy and digest. Unresolved authority/head/clock contradiction refuses; resume never chooses the convenient narrative.

## 3. Persistence

```text
<state>/organizations/<org-id>/
  journals/messages/<yyyy-mm-dd>.jsonl
  journals/deliveries/<yyyy-mm-dd>.jsonl
  journals/handovers/<seat-id>.jsonl
  bodies/sha256/<aa>/<digest>
  exports/receipts/<receipt-id>.json
  projection/organization.db
```

Journal records are canonical JSON chained by digest. Journal durability precedes projection update and receipt emission. Crash after journal append/before SQLite converges by replay; crash before append creates no event.

SQLite projections: `messages`, `message_recipients`, `delivery_events`, `seat_handovers`, `resume_receipts`, `correlations`, `inboxes`, `quarantine`, `projection_checkpoint`. Bodies remain content-addressed files.

## 4. Algorithms

### Admit message

1. Parse with duplicate-key rejection and size limits.
2. Validate IDs, controlled type and body digest.
3. Resolve sender seat/binding and authority.
4. Resolve recipients; unknown required recipient refuses.
5. Existing ID + same digest returns idempotent receipt; different digest quarantines.
6. Validate causation/supersession existence, same correlation and acyclic graph.
7. Compute time findings.
8. Append ledger record and per-recipient PENDING events durably.
9. Update projections and emit receipt.

### Deliver

Lease `(message, recipient)` with fencing token; revalidate endpoint; transport using idempotency key `message_id/recipient_id`; record observation; mark delivered only on consumption. Lost acknowledgment reconciles by the same key, never a new message ID.

### Supersede

A correction supersedes exactly one message and never edits history. Pending delivery may become superseded only under equal/greater authority. A consumed effect requires compensation, not supersession.

## 5. CLI contract

```text
zeo message emit --envelope FILE --body FILE --format json
zeo message inbox --seat SEAT --after RECORD --format json
zeo message consume --message ID --seat SEAT --format json
zeo message reconcile --correlation ID --format json
zeo handover issue --seat SEAT --output DIR --format json
zeo handover inspect --handover ID --format json
zeo handover resume --handover ID --binding BINDING --format json
```

Success exits 0. Governed refusal emits one deterministic receipt and exits 2. Internal failure emits no partial JSON and exits 1. Inspect is snapshot-proven write-free. One mutating verb has one effect.

## 6. Stable refusal codes

`MESSAGE_SCHEMA_INVALID`, `MESSAGE_ID_BODY_CONFLICT`, `MESSAGE_CAUSATION_MISSING`, `MESSAGE_CAUSATION_CYCLE`, `MESSAGE_CORRELATION_MISMATCH`, `MESSAGE_SUPERSESSION_INVALID`, `MESSAGE_RECIPIENT_UNKNOWN`, `MESSAGE_AUTHORITY_REFUSED`, `MESSAGE_TIME_INCONSISTENT`, `DELIVERY_ENDPOINT_UNBOUND`, `DELIVERY_ACK_AMBIGUOUS`, `DELIVERY_ALREADY_CONSUMED`, `HANDOVER_DIGEST_MISMATCH`, `HANDOVER_REFERENCE_UNREACHABLE`, `HANDOVER_STALE_OBSERVATION`, `RESUME_SEAT_MISMATCH`, `RESUME_BINDING_CONFLICT`, `RESUME_RECONCILIATION_REQUIRED`.

## 7. Packetization

- **2D-III-A**: schemas, journal admission, dedup and four-time model.
- **2D-III-B**: recipient delivery streams, local inbox and consumption.
- **2D-III-C**: handover issue/inspect, content-addressed bundle, recovery handover.
- **2D-III-D**: resume reconciliation, crash matrix and ten-minute dogfood.

## 8. Acceptance matrix

| Injection | Expected | Forbidden |
|---|---|---|
| same ID/same bytes twice | one message + duplicate receipt | second effect |
| same ID/different body | quarantine, exit 2 | overwrite |
| recipient “Integrator” | refuse before append | invent seat |
| sender clock 3h fast | finding; recorded time governs | sender deadline |
| cross-correlation cause | refuse | silent reassignment |
| correction after consumed effect | preserve; compensation required | undo effect |
| crash journal→SQLite | replay exactly once | loss/duplicate |
| crash transport→ack | reconcile same key | new-ID resend |
| target cannot read provider comment | not delivered | accepted=delivered |
| runtime dies before handover | RecoveryHandover from journals | invented story |
| missing commit in handover | resume refuses | assume claim |
| two exclusive resumes | one wins binding fence | both active |
| omitted dirty worktree | block/quarantine | cleanup |
| consumed review in `must_not_restart` | no repeat | duplicate review |
| delete SQLite | identical replay | truth loss |
| Operator absent | normal delivery continues | relay request |

## 9. Closure evidence

Schema vectors; journal crash/replay; state-transition proof; CLI exit tests; real runtime-death handover; ten-minute cold orientation; duplicate transport; unreadable-channel proof; secret scan; SQLite destruction/rebuild; limitations; and predicate-to-test map. Closure follows integration/post-merge replay. The first production use must carry 2D-IV without Operator relay.

