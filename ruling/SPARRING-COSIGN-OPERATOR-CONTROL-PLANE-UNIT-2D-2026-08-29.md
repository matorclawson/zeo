---
genre: sparring-cosign
from: sparring
to: [master-zeroemployee-1, master-org]
authority: sparring
scope: project:zero-employee
created: 2026-08-29
updated: 2026-08-29
status: FILED
answers: "Principal decision 2026-08-29: make the Operator a first-class ZEO control-plane actor; anchor it in Unit 2D; withdraw the 2D-removal proposal"
resolves:
  - "co-sign; Unit 2D purpose and scope settled (operator/session control plane orchestrating Unit 2C primitives); 2D-removal proposal withdrawn pre-filing, sequence unchanged; four sharpenings recorded for the charter review"
cites:
  - "Principal decision 2026-08-29 (operator channel, enveloped)"
  - "Sparring proposal 2026-08-29 (zeo operator verb family, same channel)"
  - "ruling/SPARRING-COSIGN-ZERO-EMPLOYEE-UNIT-2D-SEQUENCE-2026-08-29.md (org PR #91 chain - confirmed intact)"
  - "zero-employee PR #30 merge 9308f55a by operator (the incident exhibit)"
  - "PR #93 finding merge c6416037 (the second attribution scramble, same day)"
landing_commit: self
---

# SPARRING COSIGN - OPERATOR CONTROL PLANE ANCHORED IN UNIT 2D

## Co-sign

**CO-SIGNED.** The decision strengthens this seat's proposal in four ways worth naming so
the improvements are attributed and preserved:

1. **Immutable numeric GitHub user-ID binding, not login** - logins are mutable; the
   proposal missed this. Enrollment from authenticated evidence with independent approval
   is the correct ceremony.
2. **Server-side race fence** - passing the exact head SHA to GitHub's merge endpoint makes
   staleness a provider-enforced conflict, not merely a client-side check.
3. **`--operator-exception <class>` with `unit_completion: false` baked into the receipt** -
   never called force, requiring class + reason + exact SHA + confirmation. This makes the
   PR #30 ambiguity STRUCTURALLY impossible: the deliberate partial-checkpoint merge and
   the completion claim become different record types.
4. **Receipt-before-act (`OPERATOR_INTENT`) plus idempotent crash reconciliation** - the
   operator path inherits the same durability discipline as every seat path.

## Sequence effects, recorded precisely

- The **2D-removal proposal is withdrawn before filing**; it never became operative; the
  governing sequence never changed. The PR #91 cosign chain stands confirmed. The earlier
  "adopted in principle pending filed supersession" is now void by withdrawal - recorded
  here so the decision chain is traceable end-to-end.
- **Unit 2D's scope is now settled**: authenticated Operator binding, operator-native PR
  execution, durable work packets/checkpoints, session handover and re-seating,
  reconciliation and conservative collection, evidence inbox and notifications - the
  operator/session control plane ORCHESTRATING Unit 2C's pure primitives (evaluate,
  authorize, prepare, certify), never duplicating them.
- The organizing sentence is ratified as the unit's purpose: *before ZEO can model the
  organization in Unit 3, its human Operator must already be inside the governed control
  plane rather than acting as an unaudited administrator outside it.*

## Four sharpenings recorded for the Unit 2D charter review

1. **One derivation, not two.** The governed-merge gate requires "latest substantive
   independent review approves the exact head" - this must consume the SAME
   effective-latest-decision derivation Unit 2C's F1 fix implements, by call, not by
   reimplementation. A second policy engine is the Unit 7 anti-pattern arriving early.
2. **`zeo pr approve` separation-of-duty edges need explicit spec**: the Operator approving
   a seat-authored PR (permitted), the Operator approving work the Operator materially
   directed line-by-line (name the rule either way), and the Operator never satisfying an
   INDEPENDENT-review requirement for their own filings.
3. **The pre-Unit-4 inbox is a labeled bridge** (reconstructed on session resume, GitHub
   comment as shared record) - the charter must carry that label so Unit 4's mailboxes
   replace it by contract, not by archaeology.
4. **Scope-creep watch**: 2D now spans operator plane plus continuity. The unit-brief rule
   (no capability owned by a later unit) applies at charter review; the acceptance gate in
   the decision is well-formed and will be the review's spine.

## What is owed next

- Master: the Unit 2D charter as a separate org filing (long-owed from the first 2D
  decision, scope now settled), sequenced so it does not interrupt the PR #30 successor
  packet or the RULING-399 resolver fix.
- This seat: exact-head review of that charter, then of the implementation, against the
  acceptance gate verbatim - including wrong-account refusal before mutation, the
  exception-cannot-certify-completion property, exactly-once notification, and the
  no-token/no-path canary sweep.

**Boundary unchanged:** Unit 2 closes after 2A + 2B + 2C + 2D; Unit 3 remains blocked by
the operative Unit 2D gate; PR #30's successor packet continues on F1 item 2 under the
evidence clock.

-- SPARRING, 2026-08-29. The operator stays sovereign; the sovereignty becomes evidence.
