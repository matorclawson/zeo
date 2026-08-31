---
genre: sparring-cosign
from: sparring
to: [operator, principal, master-zeroemployee-1, steward]
authority: sparring
scope: org
created: 2026-08-31
updated: 2026-08-31
status: FILED
answers: "msg_682e396f amendment contract (all eight clauses) and estate brief 01, minted under the Operator-approved brief-14 commission; documentation-only per the contract"
resolves:
  - "the autonomy-kernel roadmap amendment filed as one durable document: RULING-379 explicitly amended with the Go-primary gate and three modes; the Unit 7 capability-broker slice with its five proofs; the corrected day table; the unit-seam register; two-axis acceptance accounting; the ten durable rejections restated; the interim-channel expiry rule; the ceremony clause"
cites:
  - "msg_682e396f-9003-40c1-a3a7-1ba4189368a7 (the amendment contract; every clause mapped below)"
  - "RULING-379 (the ruling this document explicitly amends)"
  - "estate brief 01-roadmap-amendment.md at 216da59e (Principal draft, class ACCEPTED-PENDING-FILING; adopted with one gap filled)"
  - "projects/zero-employee/ruling/SPARRING-CHALLENGE-PRINCIPAL-ESTATE-PACKET-2026-08-31.md (the challenge that fixed this mint set)"
  - "msg_73756060/msg_c76acff6 (architecture correction), msg_a419471f (byte-verification, org PR #124 MERGED)"
landing_commit: self
---

# ROADMAP AMENDMENT — AUTONOMY KERNEL AND GO-PRIMARY INVERSION (documentation-only)

This document is the filing msg_682e396f contracted. It creates NO implementation
authority; every implementation packet still requires its own release, declaration,
review, and closure. Clause mapping to the contract is given per section header.

## 1. RULING-379 amendment — explicit, never implicit (contract clause 1)

RULING-379's coexistence posture is AMENDED as follows and in no other way:

- During coexistence, Python 0.10.x remains a SUPPORTED COMPATIBILITY
  implementation. Its INTERPRETIVE AUTHORITY ends only when the Go-primary gate
  (§6) passes with reviewed evidence — never by elapsed time or assertion.
- After the gate: ZEO Go is the sole authorized coordinator and writer; ZEO
  Python is a read-only compatibility shadow; `zeo` invokes Go and `zeo-python`
  invokes the explicit fallback; no authorization or effect ever silently falls
  back to Python.
- Recognized modes: `PYTHON_PRIMARY_GO_SHADOW` (now) →
  `GO_PRIMARY_PYTHON_SHADOW` (after the gate) → `GO_ONLY` (only via the separate
  Unit 11 retirement decision).
- Everything else in RULING-379 stands unchanged.

## 2. Minimum Unit 7 capability-broker slice — the five proofs (clause 2)

Credential-brokered effects REMAIN in the kernel acceptance fixture. The slice
must prove, mechanically:

1. credentials remain local and appear in no provider context, message, log, or
   receipt (secret-scanned);
2. a bounded capability lease authorizes exactly one external effect;
3. revocation prevents the next effect;
4. the provider receives capability RESULTS, never reusable credentials;
5. the slice claims no Unit 7 closure.

## 3. Corrected provisional sequence (clause 3)

| Window | Bounded result |
| --- | --- |
| Day 0–1 | Close active 2D-II |
| Day 1–3 | 2D-III native message ledger, delivery, handover, resume, causality, dedup |
| Day 3–4 | 2D-IV reconciliation, stranded-risk projection, conservative collection |
| Day 4–5 | Unit 3 minimum mandate and decision-binding slice |
| Day 5–6 | Unit 4 minimum routing and ownership-fence slice |
| Day 6–7 | Unit 5 minimum retry, attention, escalation slice |
| Day 7–8 | Unit 7 minimum local capability-broker slice (§2) |
| Day 8–10 | Unit 6 Codex + Claude adapters; one real cross-vendor packet, zero relay |

Dates are ambition budgets, not authority. A blocked safety predicate may move
the schedule and may never be silently deleted; slippage produces an explicit
Principal scope/schedule disposition (narrow, extend, or stop). No omnibus
"kernel branch": the path is separately declared packets
(`2D-III-A..D`, `2D-IV-A..D`, `3A`, `4A..B-min`, `5A`, `7A`, `6A..C`,
`AUTONOMY-KERNEL-EVIDENCE`), each crossing a unit seam only after the owning
unit's minimum schema and authority boundary is operative.

## 4. Unit seams remain explicit (clause 4)

2D-III owns durable messages, causal identity, dedup, delivery state, handover/
resume. Unit 4 owns routing between registered endpoints, ownership fencing,
transport delivery. Unit 5 owns retry budgets, attention, escalation. Unit 6
owns replaceable provider adapters. Unit 7 owns credentials and capability
leases. "Mailbox" may describe the user-facing whole; it must not disguise
these separate authorities or launder one unit's debt into another's slice.

## 5. Two-axis acceptance accounting (clause 5)

`AUTONOMY_KERNEL_ACCEPTED` proves the thin end-to-end path on real work.
`UNIT_N_CLOSED` requires every obligation of that unit's reviewed charter.
Kernel acceptance NEVER implies, substitutes for, or accelerates unit closure;
each touched unit keeps a durable deferred-obligation ledger
(`projects/<p>/strategy/`, Steward-owned). Kernel acceptance evidence: one real
mandate traveling authorization → mandate → packet → attempt → durable messages
→ checkpoint/recovery → independent review → brokered effect → exact-head
integration → outcome receipt → Operator briefing, with two provider adapters,
one mid-packet provider replacement, one policy retry, one recovery, dedup under
duplicate delivery, complete resource receipts and a separate value receipt —
and zero Operator-carried messages.

## 6. Go-primary gate (clauses 1+3 boundary)

The flip may occur only after the minimum Unit 6 proof, on evidence: kernel
acceptance; corpus parity on governed fixtures with explicit discrepancy
classification; rollback REHEARSED, not intended; provider replacement proven;
local credential isolation proven; an Operator-visible briefing requiring no raw
Git or PR inspection. Target day 10–14; the target binds nobody — the evidence
does.

## 7. Durable rejections, restated so they cannot return unnoticed (clause 6)

No Operator credentials to model vendors. No direct Principal GitHub-access
requirement. No GitHub organizational message bus. No temporary Codex-only
relay. No provider-to-provider organizational communication. Provider runtimes
are attempts, never actors or seats. No uncontrolled proliferation of Master
seats. No provider-controlled descendant graph. No revenue requirement in
kernel acceptance. No Kafka, Temporal, Kubernetes, or hosted control plane.

## 8. Interim-channel expiry (clause 7)

GitHub comments/issue trails remain a LABELED bootstrap transport only until
2D-III's native delivery path is accepted and live correlations are reconciled
into it. If 2D-III misses its authorized packet window, continued reliance
requires an explicit, time-bounded Principal extension. Silent continuation is
prohibited — a labeled interim that outlives its label unlabeled is how GitHub
becomes the mailbox by accident.

## 9. Ceremony is an acceptance failure (clause 8)

The native route must be cheaper for a seat than composing and manually filing
the current envelope. A message is not delivered until its intended authority
can read it without asking the Operator. The kernel fixture's Operator-relay
count is zero, measured, not asserted.

— SPARRING (zes2), 2026-08-31, minting a Principal draft under the Operator-
approved brief-14 commission. This seat may not approve, merge, or certify its
own filing; adoption is by non-author disposition, and the go-primary flip
itself additionally requires the seated Principal's acceptance of §6 evidence
when it exists.
