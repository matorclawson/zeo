# ZEO Controlling — 2026-10-31

Mode: **fixture**. Source observed: 2026-10-31T02:00:00Z. Generated: 2026-10-31T02:00:00Z. Policy: fixture-policy revision 1.

**Decision: deny.** observe mode; no admission authority; decisions are recommendations. Approval authenticity is not verified by this report.

Coverage complete: true. Gaps: none declared in this projection. Input SHA-256: `be46a76d7bb21979ecfea46ce4b8b482c52e44485297caad0fbf87bb95ddbe8c`; actuals SHA-256: `not supplied`.

## Interventions

| Severity | Code | Owner / phase | Finding | Next action |
|---|---|---|---|---|
| warning | DELIVERY_LATE | fixture-render-seat / phase-aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa | Original deadline passed; forecast revisions do not erase it | Resolve delivery deviation |
| warning | FORECAST_SLIP | fixture-render-seat / phase-aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa | Current forecast exceeds original deadline | Review dependency and plan |
| warning | ESTIMATE_HIGH | fixture-render-seat / phase-aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa | Active-work estimate materially exceeds comparable P80; waiting time must be separate | Explain scope difference or revise estimate |
| warning | REMAINING_INCREASED | fixture-render-seat / phase-aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa | Remaining active work increased: DISCOVERED-WORK | Review explanation and revised forecast |
| deny | BUDGET_EXHAUSTED | fixture-render-seat / phase-aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa | Measured use reaches/exceeds total_tokens budget | Checkpoint; obtain authorized budget revision before further use |
| warning | PROJECTED_OVERRUN | fixture-render-seat / phase-aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa | Actual plus remaining tokens exceeds budget | Reduce scope or request explicit revised budget |

## Delivery and remaining work

Historical ranges describe comparable accepted work, including all attempts. Failed/abandoned samples are counted separately and are not evidence of successful completion. Remaining work is a dated owner estimate, never a percent inferred from commits.

| Work / owner | Status / original deadline | Active effort P50 / P80 / P95 | Remaining effort / trend | Tokens: known / projected finish | Blocker / next action |
|---|---|---|---|---|---|
| fixture-newsletter-render / fixture-render-seat | running; 2026-10-31T01:00:00Z; late | 1.00 / 1.17 / 1.50 h (n=5) | 0.50 h / increasing | 11000 / 16000 (complete: true) |  () / Complete render and obtain consumer receipt |

## Token consumption

Cache reads are repeated processing, not unique content. No provider price or subscription balance is inferred. Known totals are lower bounds when coverage is incomplete.

Request meters: 1; uncached input: 1000; output: 2000; cache read: 8000; cache write: 0; known total: 11000; complete: true. Unattributed requests: 0 (0 known tokens).
Session cumulative meters: 0 (not request counts).

## Kostenstellen / Kostenträger

Amounts are in currency micro-units (1,000,000 = one currency unit). These are supplied valuations, not recomputed provider prices. Billed and estimated values remain separate; allocation does not create another expense.

| Cost centre | Cost object | Currency | Basis | Attribution | Activity / resource | Amount (micros) | Sources |
|---|---|---|---|---|---|---|---|
| creative-production | newsletter-issue-1 | GBP | billed | direct | rework / model-tokens | 2400000 | fixture-provider-cost |

## Soll–Ist and flexible plan

| Cost object | Currency / basis | Original plan | Authorized plan | Flexible plan at actual volume | Known actual | Volume variance | Consumption variance |
|---|---|---|---|---|---|---|---|
| newsletter-issue-1 | GBP / billed | 2100000 | 2100000 | 1100000 | 2400000 (complete: true) | -1000000 | 1300000 |

## Schedule and evidence detail

Earliest serial finish is conditional on the referenced reservation and uninterrupted remaining work; it is not an assigned deadline or a capacity guarantee.

- fixture-newsletter-render: current declared forecast 2026-11-02T02:00:00Z; earliest serial finish 2026-10-31T02:30:00Z; observed attempts 1; calibration failures/abandonments 0; calibration evidence fixture:accepted-0, fixture:accepted-1, fixture:accepted-2, fixture:accepted-3, fixture:accepted-4.
