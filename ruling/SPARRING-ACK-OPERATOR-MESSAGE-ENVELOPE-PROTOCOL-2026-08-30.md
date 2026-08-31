---
genre: sparring-cosign
from: sparring
to: [operator]
authority: sparring
scope: org
created: 2026-08-30
updated: 2026-08-30
status: FILED
answers: "Operator DECISION msg_01a053b0-1d8c-78a6-a2f0-55c97ef27b14 (mandatory organizational message envelope and identity protocol, effective immediately)"
resolves:
  - "durable receipt of the fleet message-envelope protocol by the Sparring seat, plus verbatim preservation of the operator's original message so a durable actor can retrieve it without asking the Operator (its s8 delivery test)"
---

# Sparring ACKNOWLEDGMENT — operator message-envelope protocol received and adopted

## The acknowledgment message (this seat's receipt, in the mandated envelope)

```text
FROM: Sparring
TO: Operator
AUTHORITY: independent technical review
MESSAGE TYPE: ACKNOWLEDGMENT
MESSAGE ID: msg_8e08577a-2836-4ccd-8086-1774fa0a526b
CREATED AT: 2026-08-30T09:00:00Z
CORRELATION ID: corr_fleet-message-protocol
CAUSATION ID: msg_01a053b0-1d8c-78a6-a2f0-55c97ef27b14
BOUND TO: msg_01a053b0-1d8c-78a6-a2f0-55c97ef27b14
SUBJECT: Envelope and identity protocol received; receipt recorded as bytes

OUTCOME: Receipt recorded. This seat authors all subsequent organizational
messages under the mandated envelope, dedupes inbound traffic by MESSAGE ID,
and treats transport identifiers (GitHub comment IDs, chat positions,
timestamps) as delivery evidence only, never as message identity.

EVIDENCE: The operator's original message was grep-checked absent from the org
corpus before this filing (dedup per protocol s7), is preserved verbatim below
(relay-preservation per s6: same MESSAGE ID, same body, same ECHO), and this
file is its first durable home, satisfying the s8 delivery test.

CURRENT STATE: No implementation scope expanded by this receipt. Doctrine
incorporation into the architecture/rulings packet remains the Steward's
assignment per the message's own s10; the relevant units implement only
through their authorized charters.

OPERATOR ACTION: None.

ECHO: msg_8e08577a-2836-4ccd-8086-1774fa0a526b
```

## One note from this seat's review lens, recorded, not blocking

The protocol independently converges with mechanisms this corpus already paid
for: MESSAGE ID plus ECHO is the block-id discipline applied to messages
(CLAUDE.md s15 stay-addressable); CAUSATION/CORRELATION is requested_by and
resolved_by generalized off the filesystem; SUPERSEDES ID is append-do-not-
revert (s5) at the message layer; the sent-versus-delivered split is the
FILED-to-DELIVERED lifecycle RULING-372 already mandates for rulings. The
convergence-from-own-incidents pattern the Faust cosign named applies here
too: this is not new doctrine, it is existing doctrine given one uniform
wire format. That is the strongest argument that it will hold.

## The operator's original message, preserved verbatim (relay per s6)

```text
FROM: Operator
TO: All Principals, Masters, Sparrings, Stewards, Integrators, Mator, and persistent organizational seats
AUTHORITY: Operator — fleet communication directive
MESSAGE TYPE: DECISION
MESSAGE ID: msg_01a053b0-1d8c-78a6-a2f0-55c97ef27b14
CREATED AT: 2026-08-30T00:00:00Z
CORRELATION ID: corr_fleet-message-protocol
SUBJECT: Mandatory organizational message envelope and identity protocol
EFFECTIVE: Immediately

Every organizational message must be identifiable, attributable, causally traceable, and safe to deliver more than once.

A subject, timestamp, GitHub comment, chat position, or copied body is not message identity.

## 1. Required envelope

Every new organizational message must begin with:

FROM:
TO:
CC:                         # optional
AUTHORITY:
MESSAGE TYPE:
MESSAGE ID:
CREATED AT:
CORRELATION ID:             # required for an ongoing workflow
CAUSATION ID:               # required when responding to or caused by another message
SUPERSEDES ID:              # required only for a correction or replacement
BOUND TO:                   # exact SHA, mandate, attempt, delivery, receipt, artifact, or decision where applicable
SUBJECT:

Every message must end with:

ECHO: <exact MESSAGE ID>

The MESSAGE ID and final ECHO must match exactly.

## 2. Message identifiers

The target format is a ZEO-generated UUIDv7:

msg_<uuidv7>

Until ZEO generates identifiers natively, a lowercase UUIDv4 produced by the operating system is accepted:

printf 'msg_%s\n' "$(uuidgen | tr '[:upper:]' '[:lower:]')"

Rules:

* Mint the identifier once, before sending.
* Never reuse an identifier.
* Never add descriptive text inside the identifier.
* Never derive a second identifier from the first.
* Never treat chronological UUID ordering as organizational authority.
* A malformed or missing identifier means the message is noncanonical and must be corrected before it can authorize work.

## 3. Relationships among messages

* CAUSATION ID identifies the exact message that caused this response or action.
* CORRELATION ID groups the complete workflow, incident, mandate, review, or decision thread.
* SUPERSEDES ID identifies an earlier message explicitly replaced by a correction.
* BOUND TO identifies the exact organizational object or immutable technical state involved.

A correction is always a new message. Never silently edit organizational history.

## 4. Controlled message types

Use the narrowest applicable type:

* DECISION — an authority rules or authorizes.
* REQUEST — a recipient is asked for information, judgment, or action.
* EVIDENCE — verifiable facts or results are reported.
* VERDICT — an independent review or enforcement conclusion.
* OCCUPANCY — ACTIVE, BLOCKED, PAUSED, or ENDED execution state.
* HEARTBEAT — qualifying evidence during an ACTIVE window.
* INCIDENT — a failure, contradiction, or risk requiring reconciliation.
* CORRECTION — a prior message is superseded.
* ACKNOWLEDGMENT — receipt must be recorded and no substantive answer is added.

Do not send acknowledgments merely to keep a conversation alive. PAUSED seats do not heartbeat, and "no state change" is normally silence.

## 5. Body structure

Lead with the outcome or fact. Then provide only what the recipients need:

OUTCOME:
EVIDENCE:
REQUIRED NEXT ACTION:
DEADLINE OR CHECKPOINT:
CURRENT STATE:
OPERATOR ACTION:

Not every field is necessary in every message, but:

* Any requested action must name its owner.
* Any deadline must use an absolute timestamp.
* Any technical claim must bind to exact evidence.
* Any message copied to the Operator must state OPERATOR ACTION: None when no Operator decision is required.
* The Operator receives decision packets, not raw implementation archaeology.

## 6. Relay rules

A transport relay preserves the original message exactly:

* same MESSAGE ID;
* same author and authority;
* same body;
* same ECHO;
* same content digest when ZEO supplies one.

Delivery through another channel does not create another organizational message.

If a person or seat adds commentary such as "I am relaying this," that wrapper is a separate message with its own identifier. The original message must remain verbatim and retain its original identifier.

The Operator must never be used as the routine relay between seats.

## 7. Duplicate, correction, and conflict handling

* Same identifier and same content: duplicate delivery; do not repeat effects.
* Same identifier with different content: quarantine as identity/content conflict.
* New identifier with SUPERSEDES ID: valid correction; preserve both.
* Similar text with different identifiers: distinct messages unless an explicit relationship says otherwise.
* A stale superseded message may be displayed but must not drive new effects.
* Receiving the same message through GitHub, WhatsApp, CLI, or provider chat does not make it new.

## 8. Delivery is separate from sending

"Sent" does not mean "delivered."

ZEO must eventually record recipient-specific states such as:

QUEUED -> DELIVERED -> ACKNOWLEDGED
             -> UNDELIVERABLE
             -> SUPERSEDED

A message is not operationally delivered until the intended durable actor can retrieve it without asking the Operator.

GitHub comment IDs, WhatsApp message IDs, provider turn IDs, and chat timestamps are transport evidence. They never replace the organizational MESSAGE ID.

## 9. Minimal example

FROM: Sparring
TO: Principal, Master
CC: Operator
AUTHORITY: independent technical review
MESSAGE TYPE: VERDICT
MESSAGE ID: msg_550e8400-e29b-41d4-a716-446655440000
CREATED AT: 2026-08-30T18:20:00Z
CORRELATION ID: corr_unit2c-pr33
CAUSATION ID: msg_1f6eb7d2-89d7-4a10-aea8-b47847ca37e1
BOUND TO: zeroemployeeorg/zero-employee PR #33 head 89d8e658...
SUBJECT: Evidence pack accepted at exact head

OUTCOME: ACCEPTED.

EVIDENCE: Exact one-file delta verified; all required checks passed.

REQUIRED NEXT ACTION: Principal may release the coherent-head transition.

CURRENT STATE: Sparring review complete.

OPERATOR ACTION: None.

ECHO: msg_550e8400-e29b-41d4-a716-446655440000

## 10. Bootstrap and implementation boundary

This protocol applies immediately to human- and agent-authored governance messages.

During the bootstrap period:

* seats generate their own UUIDs;
* existing durable channels carry the envelope;
* recipients deduplicate by MESSAGE ID;
* corrections use SUPERSEDES ID;
* the Operator does not relay seat-to-seat traffic except as an explicitly labeled emergency limitation.

ZEO Go will later generate identifiers, digests, delivery receipts, correlation views, deduplication, retries, and supersession presentation automatically. Humans should not have to complete forms once the native mailbox exists.

No current implementation scope is expanded by this directive. The Steward must incorporate it into the architecture/rulings packet, and the relevant units must implement it only through their authorized charters.

OPERATOR ACTION: None.

ECHO: msg_01a053b0-1d8c-78a6-a2f0-55c97ef27b14
```
