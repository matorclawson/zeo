---
brief: zero-employee-go-remaining-program
n: 10
slug: unit-9
project: zero-employee
genre: brief
created: '2026-08-31'
updated: '2026-08-31'
status: ESTATE-PERSUASIVE
prepared_by: 'principal zep1-predecessor (runtime lost 2026-08-31; roles/ORG-CHART.md)'
provenance: 'Operator-stored Principal estate. Body bytes are the original document, unmodified. Frontmatter added by sparring/zes2 for gate conformance only and carries no endorsement: PERSUASIVE until the live Principal re-decides (PRINCIPAL-SEAT-MEMORY-2026-08-31.md).'
---

# Unit 9 — Mator decision packets and portfolio projection

Authority: **PROPOSED**. Existing roadmap bytes must be checked for naming/numbering collision before this title is minted.

## Outcome

Mator presents the organization to the Operator as a chief of staff: concise briefings, material decisions and portfolio outcomes—not raw PRs, SHAs, seat chatter or infrastructure alarms.

## Objects

`PortfolioProjection`, `Briefing`, `DecisionPacket`, `JudgmentPrompt`, `MaterialAlert`, `DrilldownReference`, `OperatorResponseReceipt`.

Interaction kinds: acknowledgment, answer, briefing, decision request, judgment request, material alert and capability-consent request. Repair is a material-alert subtype, not a separate organizational kind.

## Decision packet contract

Question; why now; business consequence; evidence summary; options; recommendation; reversible/irreversible classification; standing policy; dissent; deadline/default; exact authority requested; natural-language response route; drill-down links. Numbered choices accelerate but never become mandatory forms.

## Portfolio projection

Shows mandates by outcome, confidence, material exception, allowance use, attention cost and next decision. It hides routine retries, transport noise and technical implementation unless requested. “No news” is not success: non-delivery and stale evidence surface mechanically.

## Vertical slice

Mator sends one morning briefing covering three mandates, one taste judgment with comparison, one blocked external dependency and one completed outcome. Operator answers naturally once; the answer becomes a bound decision/judgment receipt and work continues.

## Acceptance probes

Raw PR approval requested; SHA shown without drilldown; technical uncertainty laundered into confidence; recommendation lacks dissent; irreversible default; expired packet answered; duplicate answer; ambiguous natural language; changed mind; alert storm; unreadable chart; missing textual conclusion; provider outage hidden; completed claim without acceptance receipt.

## Closure gate

Operator can understand and govern a real portfolio in under fifteen minutes without terminal access. No routine technical review or relay appears in the interaction trace. Every displayed claim resolves to receipts.

## Non-goals

No general BI suite, Prometheus/Grafana replacement, chat channel implementation or arbitrary dashboard builder.

## Projection contract

This unit is a read/decision surface over authoritative receipts. Projection generation records a cutoff journal position and every source receipt. It may summarize but cannot synthesize completion, confidence or urgency without a named rule. Stale projections display their cutoff and refuse authority-sensitive answers until refreshed.

Portfolio row fields: mandate ID/title, purpose, accountable seat, current accepted outcome, technical assurance, qualitative judgment, delivery/integration state, allowance trend, material blockers, attention deadline, last evidence time and next governed act. These dimensions remain separate; no traffic-light color collapses them without drill-down.

## Interaction schemas

Briefing: audience, period/cutoff, ordered conclusions, changes since last briefing, outcomes, exceptions, upcoming decisions, resource/value questions, sources and rendering hints.

DecisionPacket: decision ID, exact authority requested, question, why-now, business consequence, options with reversible/irreversible effects, recommendation, dissent, evidence/limitations, standing policy, deadline, safe default and response interpretation policy.

OperatorResponseReceipt: original packet, immutable response utterance, interpretation proposal, ambiguity disposition, deciding identity, effective time and allowed downstream effects. Ambiguous response requests clarification and causes no effect.

## Commands and refusal codes

```text
zeo portfolio project --organization ID --cutoff RECORD
zeo briefing create --audience operator --period 24h
zeo decision-packet render --decision ID --channel neutral
zeo operator-response ingest --decision ID --body FILE
zeo projection drilldown --claim ID
```

Codes: `PROJECTION_SOURCE_MISSING`, `PROJECTION_STALE`, `PROJECTION_CLAIM_UNGROUNDED`, `DECISION_AUTHORITY_UNCLEAR`, `DECISION_OPTION_EFFECT_UNBOUND`, `DECISION_DEFAULT_UNSAFE`, `OPERATOR_RESPONSE_AMBIGUOUS`, `OPERATOR_RESPONSE_DUPLICATE`, `DRILLDOWN_UNAVAILABLE`.

## Packetization

- **9A**: receipt-grounded portfolio projection and drill-down.
- **9B**: briefing generation/delta from prior cutoff.
- **9C**: decision packets, response ingestion and authority binding.
- **9D**: qualitative/visual render hints and attention-cost dogfood.

## Expanded closure evidence

Missing/stale source receipt; contradictory technical/judgment states; raw PR hidden by default; irreversible unsafe default; ambiguous natural response; changed mind; duplicate response; inaccessible chart fallback; decision deadline; false completion; Operator portfolio session measured under fifteen minutes; and zero routine technical/reconciliation actions assigned to Operator.
