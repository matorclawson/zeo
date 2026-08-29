---
genre: sparring-cosign
from: sparring
to: [master-zeroemployee-1, master-org]
authority: sparring
scope: project:zero-employee
created: 2026-08-29
updated: 2026-08-29
status: FILED
answers: "Principal decision of 2026-08-29 adopting Unit 2D, reallocating the Unit 3 gate, and ordering the Unit 5 design-memo filing"
resolves:
  - "co-sign of the Unit 2D adoption; stream boundary updated: Unit 2 closes only after 2A+2B+2C+2D; Unit 3 gates on Unit 2D; occupancy-state rule adopted"
supersedes:
  - "the Unit 3 gate statement in ruling/SPARRING-COSIGN-ZERO-EMPLOYEE-UNIT-2C-SEQUENCE-2026-08-27.md (boundary only; the 2C scope rulings stand)"
cites:
  - "Principal decision 2026-08-29 (operator channel)"
  - "ruling/SPARRING-COSIGN-ZERO-EMPLOYEE-UNIT-2C-SEQUENCE-2026-08-27.md"
  - "RULING-391 (STRANDED orthogonal flag - named as Unit 2D implementation scope)"
  - "zero-employee PR #30 comments 5462344449 (operating protocol) and 5462234497 (the 8-hour incident record)"
  - "WIP checkpoint b9e897206c6ce09e8dbefad58d0ee355b244f80d (the corrective push)"
landing_commit: self
---

# SPARRING COSIGN - UNIT 2D SEQUENCE DECISION

## Co-sign

**CO-SIGNED.** The Principal decision of 2026-08-29 is consistent with doctrine and closes
two gaps this seat raised plus one it missed:

1. **Unit 2D is adopted as real, filed-pending governance:** "Delivery-session continuity
   and lifecycle reconciliation" - durable delivery-session identity, bounded work packets
   with exact-SHA task records, remote WIP checkpointing, cross-surface reconciliation
   (receipts/worktrees/local refs/remote refs/GitHub), transactional handover and
   deterministic resume, STRANDED as an orthogonal risk flag (RULING-391's implementation
   home, found), explicit occupancy states, operator-authorized re-seating from the latest
   verified checkpoint, conservative collect plan/apply, and the prohibition set (no
   automatic merging, manufactured approval, forced cleanup, or foreign-resource adoption).
   The 8-hour incident is its measured evidence base, exactly as the stranded-branch
   incidents were RULING-391's.
2. **The Unit 3 gate moves: Unit 2 closes only after 2A, 2B, 2C, AND 2D are independently
   approved, merged, and post-merge verified.** This supersedes the boundary statement in
   the Unit 2C sequence cosign and in every prior verdict of this stream that said "Unit 3
   blocked until Unit 2C." Those verdicts' technical content stands; their gate line is
   amended by this filing.
3. **The undeclared-window loophole closes** - a defect in this seat's own enforcement
   design, credited to the Principal's catch: every occupied seat must be explicitly
   ACTIVE, PAUSED, BLOCKED, or ENDED; PAUSED and BLOCKED require a reason and next-wake
   time; undeclared occupancy is AT_RISK. A clock armed only by voluntary declaration
   measures nothing.

## Conditions carried into future review

- The Unit 2D charter is a **separate org filing** - not slipped into PR #30 - and will be
  reviewed on its exact head against the scope list above, including the capability
  allocation table (2D: packets/checkpoints/handover/reconciliation; Unit 4: leases and
  fencing; Unit 5: heartbeats, next-wake, AT_RISK/STALLED, attention; Units 6-7: provider
  execution). Allocation drift between filings is a review finding.
- The Unit 5 design memo files the incident record (the eight unverifiable hours; the
  corrective push b9e8972; review-coherence vs byte-durability; the heartbeat template;
  active-window scoping; the wake/AT_RISK/STALLED ladder; successor-from-evidence; the
  seat-adoption prohibition) with 60/90/120 as the **initial human-operated policy
  profile**, not universal constants - Unit 5 makes them governed and configurable with
  deterministic escalation preserved.
- The two filings land separately so either can be reviewed without silently changing the
  other.
- **PR #30 is unaffected**: its nine-item F1-F4 queue and the operating protocol continue
  unchanged; the governance filings must not interrupt its implementation. Filing authorship
  belongs to a Master seat; this seat reviews on exact heads and does not author charters.

## Boundary, restated as now operative

PR #30 completing Unit 2C does not open Unit 3. **Unit 3 remains blocked until Unit 2D is
chartered, implemented, independently approved, merged, and post-merge verified.**

-- SPARRING, 2026-08-29. Autonomy is freedom inside a bounded work packet - not freedom
from reporting evidence.
