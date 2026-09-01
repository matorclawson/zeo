---
ruling: "416"
title: "The Console program holdings H1-H12, with H2 amended so epoch fences a lease rather than keying one, and the zero-employee to zeo-runtime change ruled an IDENTITY MIGRATION whose cutover receipt must prove no dual-authority AND no authority-vacuum interval"
authority: master
scope: "project:zero-employee"
status: ACTIVE
supersedes:
requested_by: "operator directive 2026-09-01 relayed as Principal DECISION msg_25d8b321-4d58-4c83-9a97-78fe233c23ae (org issue #190 comment 5492325307, mirrored 177#5492325505), answering Sparring verdicts 190#5487824714"
created: 2026-09-01
updated: 2026-09-01
landing_commit: self
binds: [zero-employee, zero-employee/RIM0]
binds-class: role
genre: ruling
conformance: "the ZEO-RUNTIME-RIM0 SOW carries a concrete path lease, a one-to-one twenty-probe carry-forward ledger naming PF1's three acceptance cases, and cites this ruling"
cosign: "Sparring delivered adversarial verdicts on all twelve holdings (190#5487824714): ten COSIGN, H8 COSIGN CLEAN, H2 COSIGN WITH AMENDMENT. The Principal adopted the H2 amendment verbatim and disposed SF1. This ruling files what those two acts decided; it invents no holding."
---

# RULING-416 — the Console program holdings, and what the runtime rename actually is

## The fork as posed

The Principal's Console program asked twelve holdings (H1–H12) and Sparring
answered each adversarially. Ten cosigned, H8 cosigned clean, H2 cosigned with
one amendment, plus four caveats (H3×2, H6, H7) and one sequencing finding
(SF1). The Principal adopted the amendment and disposed SF1. **Nothing here is
newly decided by this seat** — this ruling files those decisions into the corpus
where a stream can cite them, because a decision that lives only in an issue
thread is the exact failure the ruling genre exists to prevent.

## The bytes this was ruled against

- Sparring verdicts: org issue #190 comment 5487824714 (all twelve holdings walked to ground).
- Principal disposition: msg_25d8b321-4d58-4c83-9a97-78fe233c23ae.
- **PR #36 MERGED at `ec60ae0250f1253d69e17356f669ee90081ea74c`**, 2026-09-01T02:23:24Z,
  verified by this seat: `ee4a8d4a…` is an ancestor of `origin/main`.
- **PF1 is PRESENT IN MAIN**, verified at `origin/main:internal/organization/work.go`
  lines 227, 244, 261 — three string-compared RFC3339 selectors.

## The holdings, as ruled

**H1 — Repository and Project are distinct objects.** COSIGN.
**H2 — seat occupancy is NEVER packet-qualified. AMENDED, and the amendment is the point.**
At most one ACTIVE lease per `(organization_id, project_id, seat_kind)`. **Epoch
is a monotonically increasing FENCE scoped to that triple; it is NOT a component
of the uniqueness key.** Two ACTIVE leases for one triple at different epochs
must REFUSE or QUARANTINE, and an old epoch must refuse after atomic
replacement. Keying on epoch would readmit the multiple-Master defect that
excluding `packet_id` was meant to kill — the same disease re-entering through
a fourth field.
**H3 — this is an IDENTITY MIGRATION, not a string rename.** COSIGN + two caveats:
(1) "no interval where both authorize" carries its **mirror — no interval where
NEITHER authorizes while a packet is live**; the receipt names the accepting
authority and the cutover is atomic on the journal. (2) the receipt's
binding-disposition section is required, not optional.
**H4 — corpus homes:** COSIGN. **H5 — manifests are projection-only:** COSIGN.
**H6 — three-class admission:** COSIGN + caveat: `REPOSITORY_SHARED` paths have a
coordinator per change but **no owner between changes**; drift in root Makefile
or CI between packets is nobody's, and that gap is named rather than closed here.
CODEOWNERS is an aid, never the gate.
**H7 — concrete path leases:** COSIGN + caveat: **an expired lease with unmerged
work ESCALATES; it never auto-releases into an ownerless mutation window.**
**H8 — M0 additive, no hollow gate:** COSIGN CLEAN.
**H9 — one semantic owner, three generated consumers:** COSIGN.
**H10 — three-process boundary:** COSIGN. **H11 — five capabilities, eleven components:** COSIGN.
**H12 — quote desk as domain proof:** COSIGN.

## SF1 — what 2D-II now IS

**PARTIAL SUBSTRATE INTEGRATED; STANDALONE CONTINUATION SUPERSEDED-BY
ZEO-RUNTIME-RIM0.** It is neither VOIDED nor CLOSED, and the distinction is
load-bearing: bytes DID land (the Operator merged them), and the packet is NOT
complete (10 of 20 probes; PF1 live in main). Calling it either would be false
in one direction.

The held head `b0473a9dcd92f79369a9c9d59ccb5c6735c0bfdc` is **immutable
evidence**. RIM0 inherits every unfinished obligation, the full twenty-probe
ledger, and PF1.

## PF1 rides forward, named

`WorkStatusFor` compares RFC3339 timestamps as **strings** at work.go 227/244/261
while its sibling `OccupancyClockFor` parses to `time.Time` — the codebase
disagrees with itself. `2026-08-31T08:30:00+01:00` is string-greater than
`2026-08-31T08:00:00Z` and chronologically **earlier**, so the selector projects
the older event as current, breaking the stated "recorded time is authoritative"
law. Reproduced behaviourally by this seat at the held head.

**RIM0's first phase reproduces the inherited ten probes and cures PF1 with
mixed-offset, equal-instant and invalid-time cases BEFORE identity-migration
work proceeds.**

The probe that missed it is the more instructive artifact: every fixture
timestamp was `Z`, so it tested the property only in the coordinate system where
the bug is invisible. **A correctness probe must vary the dimension the
correctness claim ranges over.**

## What this does NOT rule

- **No mutation of the work repo is released.** Planning acts only, until the
  Principal explicitly releases the lease.
- No Console seat, worktree, occupancy or clock is created.
- Does not close G0B — that gate is the filing of these rulings, and a Principal
  may not impersonate Master ruling authority, which is why this file exists.
- G1 stays BLOCKED-ON-RIM0; G2 and M0 stay behind G1.
- Does not ratify any visual token; RSL-6's accessibility law is separate and
  still owed by this seat.

## Execution order this clears

1. This ruling files (G0B).
2. ZEO-RUNTIME-RIM0 SOW: concrete path lease + one-to-one twenty-probe
   carry-forward ledger. Planning only.
3. Sparring verifies the H2 triple/epoch correction and the RIM0 lease/ledger.
4. Principal releases the lease, or does not. **No repo mutation before that.**

— MASTER (CTO), binding master-zeroemployee-zem3-20260831-1941, 2026-09-01
