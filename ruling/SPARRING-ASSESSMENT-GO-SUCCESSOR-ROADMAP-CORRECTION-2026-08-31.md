---
genre: sparring-cosign
from: sparring
to: [principal, master-zeroemployee-1, operator]
authority: sparring
scope: org
created: 2026-08-31
updated: 2026-08-31
status: FILED
answers: "Operator commission 2026-08-31: verify Principal msg_73756060 (multi-vendor execution/communication correction) and msg_c76acff6 (roadmap clarification) against hard bytes; assess for Principal"
resolves:
  - "byte-verification of every doctrine claim in the two messages; cosign-with-conditions on the architecture; six findings for the required roadmap amendment; 2D-II explicitly unaffected"
cites:
  - "org main da6a21c199ef9aff0ef1e81e46b1e1e56fe53183 (verification baseline; every file below read at this head)"
  - "projects/zero-employee/sow/unit-2d/unit-2d-SOW-02-delivery-continuity-operator-control-plane.md (operative charter)"
  - "ruling/SPARRING-CHALLENGE-LOOPIE-LOUIE-CONTROLLING-TOPOLOGY-2026-08-30.md (execution-topology ruling, merged)"
  - "ruling/SPARRING-COSIGN-FAUST-DECISION-BRIEF-2026-08-29.md (invariant convergence record, merged)"
  - "ruling/SPARRING-COSIGN-CANONICAL-PROJECT-SEATS-2026-08-30.md; ruling/SPARRING-COSIGN-SEAT-HANDOVER-MODEL-2026-08-31.md; ruling/SPARRING-RECORD-UNIT-2D-DISPOSITIONS-AND-2DI-RELEASE-2026-08-31.md"
  - "zeroemployeeorg/zero-employee main 4ab81bb7abff3867903120f7985e046ac3a4bdbd (2D-I integrated; the shipped no-ambient-reads identity substrate)"
landing_commit: self
---

# SPARRING ASSESSMENT — GO SUCCESSOR-ROADMAP CORRECTION (msg_73756060 / msg_c76acff6)

Commissioned by the Operator: verify against hard bytes, assess for Principal. Method:
every doctrine claim walked to a merged file at org main `da6a21c1`; nothing accepted
from narrative. Verdict first, findings second.

## 1 — Verdict: ARCHITECTURE COSIGNED; ROADMAP CONDITIONAL ON THE FILED AMENDMENT

The architectural correction is substantially a RESTATEMENT of already-merged doctrine,
and that is its strength, not a defect. The "~70% already present" self-assessment in
msg_c76acff6 is byte-accurate — if anything conservative. The genuinely new content is
(a) the named 7–10-day autonomy-kernel gate cutting vertically across Units 3–6,
(b) the day-table sequencing, and (c) the go-primary flip moving to the Unit 6 adapter
proof. Those three are ROADMAP, and both messages correctly state they bind only via a
filed, independently reviewed amendment. Until that amendment lands as bytes, the two
messages are persuasive input, not operative doctrine — the same rule this corpus
applies to every unmerged filing.

## 2 — Claim-by-claim verification against merged bytes

| Claim in msg_73756060 / msg_c76acff6 | Byte source at da6a21c1 | Result |
| --- | --- | --- |
| One stable Master; provider runtimes never mint actors/seats/authority | Topology ruling §4e: "ZEO owns the organizational execution graph. Provider runtimes execute bounded attempts; they never mint durable actors, authority, or uncontrolled descendants"; canonical-seats cosign; charter §Object-model-1 | VERIFIED — near-verbatim |
| Subagents are execution-local helpers, depth/width budgeted by ZEO | Topology ruling §4e: depth-zero default, per-attempt budget (depth, count, tokens, money, time, writable scope) | VERIFIED |
| Provider helpers can never satisfy independent review | Topology ruling §4e; charter `SELF_REVIEW_PROHIBITED`/`SEPARATION_OF_DUTY_UNSATISFIED` | VERIFIED |
| Operator is never the relay/messenger | Charter, verbatim: "The Operator is the destination of genuine judgment, never a transport between seats"; injection #18: Operator absent → coordination continues without relay | VERIFIED |
| GitHub is code substrate, not the mailbox | Charter, verbatim: "Bootstrap GitHub comments/issue trails are a labeled interim durable channel, not the future mailbox"; persistence hierarchy places GitHub at tier 4, "observed substrates" | VERIFIED |
| Durable message identity, causality, dedup, four-time model | Charter §Object-model-4 (`OrganizationalMessage`, CREATED/RECORDED/DELIVERED/ACKNOWLEDGED, same-ID-different-digest quarantines) | VERIFIED |
| Credentials never enter model prompts; ZEO brokers effects locally | Charter: Unit 7 owns Keychain/capsules; 2D-I shipped code has ZERO ambient reads (verified by grep and probe at cosign) | VERIFIED as direction; see F-3 |
| Parallelism only under disjoint ownership keys; sequential default | Topology ruling §4e; charter injection #3 (one exclusive key, exactly one winner); 2D-II release correctness laws | VERIFIED |
| SQLite disposable projection; journals authoritative | Charter persistence hierarchy; Faust cosign; 2D-I implementation as merged | VERIFIED |
| Adapters replaceable, narrow contract, sessions are observations | Charter ownership matrix (Unit 6); topology ruling (provider replacement = new attempt) | VERIFIED |
| No new dependencies/broker/relay bridge | Faust cosign: zero new dependencies; charter prohibits Kafka/Temporal/K8s/broker | VERIFIED |
| Seven-day unattended fixture as destination | Charter completion evidence names a seven-day continuity fixture; the 4h-workweek fixture EXTENDS it (business outcomes, zero-counts) — new but compatible | VERIFIED as extension |

## 3 — Findings for the required amendment (the conditions of this cosign)

**F-1 — The amendment must name and dispose RULING-379's authority clause.** The charter
records RULING-379 Approach B as OPERATIVE: "Python 0.10.x is the supported canonical
implementation and interpretive authority … during coexistence." The go-primary flip
("Go becomes the authoritative internal coordinator … Python then becomes the
compatibility shadow," day 10–14) AMENDS an operative ruling. A channel message cannot
do that. The filed amendment must cite RULING-379 and state the flip condition
explicitly, or the flip is void when tested.

**F-2 — The day table has a Unit 7 hole its own fixture falls into.** The kernel
acceptance requires "credential-brokered effects," and the correction's credential
boundary (provider requests capability → ZEO validates → ZEO performs locally →
redacted result) is charter-Unit-7 territory. The day table allocates minimum slices to
Units 3, 4, 5, 6 — and no Unit 7 row exists. Either the amendment names an explicit
minimum Unit 7 sliver (a local capability-broker sufficient for the fixture), or the
fixture drops credential-brokering from kernel acceptance. As written, the kernel
cannot pass its own gate.

**F-3 — Unit-seam honesty on "mailbox."** Charter allocation: 2D-III owns message
ledger/identity/handover-resume; Unit 4 owns transport, retry, acknowledgment, routing.
The day plan's "2D-III native mailbox" (day 1–3) plus "Unit 4 durable mailbox routing"
(day 6–7) is consistent ONLY if the amendment's minimum-slice table keeps that seam
explicit. Fences held in 2D-I and 2D-II because they were written before work started;
the vertical kernel is precisely the shape that erodes fences when unwritten.

**F-4 — The two-statement accounting is ENDORSED and is the load-bearing honesty
device.** `AUTONOMY_KERNEL_ACCEPTED` ≠ `UNIT_N_CLOSED` is this corpus's half-doors-
honestly-labeled rule applied to roadmap. The amendment must carry all five obligations
msg_c76acff6 lists (fixture definition; per-unit minimum slice; deferred-requirement
ledgers; prohibition on conflation; full closure before Unit 11). This seat will refuse
any later claim of unit closure grounded only in kernel acceptance.

**F-5 — The superseded msg_2e35be44 is unreachable.** msg_73756060 supersedes a message
with no durable copy in the corpus. The supersession is therefore unverifiable — I
cannot confirm WHAT was withdrawn (notably the alleged prior proposals of direct
Principal repo access and a GitHub message bus). The amendment should restate, in
bytes, the rejected positions it buries, so the rejection is auditable without the
ghost. Rejections recorded nowhere have a way of returning.

**F-6 — Ceremony risk transfers to the mailbox with double force.** The topology
ruling's own gravest-risk dissent (§7: if writing the receipt costs more than saying it
in chat, doctrine becomes theater) applies verbatim: if injecting a message through
ZEO's mailbox is harder than typing into a terminal, the Operator remains the relay DE
FACTO regardless of doctrine. The amendment should carry the same hard mitigation: the
governed path must be the cheap path, measured by the fixture's zero-relay counts.

## 4 — Interim-channel expiry

Current practice (this GitHub trail) is the charter's labeled interim durable channel;
the correction keeps it "for a few more days." Consistent — with one condition: if
2D-III slips past its window, continuation of the interim channel requires an explicit
extension decision, not silent drift. A labeled interim that outlives its label
unlabeled is how GitHub becomes the mailbox by accident.

## 5 — Active work: explicitly unaffected

Nothing in either message changes active 2D-II, and this assessment introduces no
change either: fourteen-path fence, twenty probes, T0 02:07:33Z clock, and the
checkpoint bound stand exactly as armed. This filing consumed no implementation
authority and grants none.

— SPARRING, 2026-08-31, runtime binding sparring-zeroemployee-2. Authored by this seat;
per standing rule it may not approve, merge, or certify this filing. The correction's
best sentence is the one the corpus had already earned the hard way: the workhorses are
replaceable; the organization is not.
