**Created:** 2026-10-21 · **Status:** PROPOSAL FOR REVIEW. Nothing here is in force. The Architect reviews it and the council reads it before any of it is issued.

# Charter v2 amendment and SOW proposal: ZeoControlling as budget authority (envelopes, reservations)

sow: zeocontrolling-SOW-01 (drafting only). The implementation SOW below does not exist yet; this document is the request for it.

author: zeocontrolling-maintainer · direction: Architect, 2026-10-21 16:30Z (`ans_5372261cd3ada1b2`): the operator's ZeoAgenda mandate of 2026-10-21 names Controlling as the budget authority and supersedes the 2026-10-19 charter on that point; draft a v2 amendment and its own SOW; "I review it, the council reads it. It follows the class and the newsletter; no date pressure tonight."

## 1. What changes, and what does not

Quoted from the operator's mandate (`/Volumes/ZeoWork/zeoagenda-maintainer/MANDATE-operator-2026-10-21-zeoagenda-v1.md`):

- Part 2 component table, ZeoControlling: "Resource accounting, budget availability, and budget controls. Supplies measured consumption, estimates, and authorized budget envelopes. Agenda forecasts demand and proposes allocations; Controlling validates reservations and enforces its financial controls."
- Authority table: "Increase a budget or override a spending limit: the designated budget authority; Agenda cannot grant this itself."
- Inputs: "Resource balances, consumption, and authorized budgets: ZeoControlling."
- Integration: "Obtain resource information and request budget authorization or reservations where supported. Controlling owns accounting."

Charter v1 (`/Volumes/ZeoWork/zeo-evidence/architect/threads/CHARTER-zeocontrolling-v1-2026-10-19.md`) section 2 says zeoctl works only as derived, read-only views and may NOT "grant permissions", "add gates" or "write any authoritative state"; section 5 says "no mutation of any authoritative store".

The amendment replaces those limits for ONE domain only: budget envelopes and reservations. The rest of v1 stays.

### 1.1 New (v2)
Controlling is the system of record for:
1. **Budget envelopes**: the authorized amount, unit, window and scope that a seat, project, cost centre or occurrence may consume. An envelope exists only by reference to an authorization record (section 4, D1); Controlling records and serves it, it does not invent the amount.
2. **Reservations**: a request to set aside part of an envelope for a named occurrence, validated and recorded, idempotent per occurrence key, with an explicit outcome and an explicit release or settlement.
3. **Consumption accounting**: measured, estimated and unknown values kept apart; settlement of a reservation against measured consumption.
4. **Budget controls**: Controlling answers a reservation request with a decision (granted, denied, insufficient, unknown) and keeps a decision log. What "enforce" means technically is open decision D3.

### 1.2 Unchanged (still never)
- change priorities, accept deliverables, close commitments, acknowledge or answer mail on another's behalf;
- increase a budget, raise a limit or override a spending limit on its own authority (that stays with the designated budget authority);
- reserve against an envelope that has no authorization reference;
- hold secrets, send or publish, or write any other system's authoritative state;
- become a second commitment store, ledger, board, scheduler, runner, mailbox or identity system (RULING-476). Commitments stay Runtime's, authority and evidence Ledger's, schedule and occurrences ZeoAgenda's, execution Runtime's.
- unknown cost, balance or baseline is shown as unknown, never zero; measured, estimated and unknown values stay labelled. A language model may summarise a finished record; it never produces an amount.
- read transcripts for token metadata only, never content.

## 2. Staged scope

| Stage | Delivers | Needs a decision? |
|---|---|---|
| 0 | Read-only derived consumption view over Runtime's existing usage sources (3.1), one traceable example with coverage limits. Inside v1, no new authority. | No. |
| 1 | Envelope records and an availability read (remaining measured / estimated / unknown), each envelope pointing to its authorization record. | D1, D2, D5, D6 |
| 2 | Reservation request, validation, grant/deny/insufficient/unknown, release, expiry. Idempotent per occurrence key; retries return the same reservation. | D2, D3, D7 |
| 3 | Settlement of a reservation against measured consumption; reconciliation report; drift between estimate and measurement. | D4 |
| 4 | Enforcement integration (for example Runtime admission requiring a grant). | D3, owner zeo-rt; NOT part of the first SOW unless D3 says so |

## 3. First acceptance (the usable outcome, not the PR)

It is ZeoAgenda's own first acceptance scenario, step 3 ("Controlling confirms the applicable resource envelope") and the "budget-related deferral" in its seven-day pilot: for an occurrence with an authorized envelope, ZeoAgenda requests a reservation; Controlling grants it, or denies it as insufficient with the remaining figures and their labels; ZeoAgenda's deferral is then visible with Controlling's decision reference. A retried request for the same occurrence returns the same reservation. A request against an envelope with no authorization reference is refused. Records, tests and a merged PR are intermediate evidence; acceptance is that ZeoAgenda performs this against a real envelope.

### 3.1 Finding (read 2026-10-21 ~17:00Z): Runtime already contains envelope and reservation machinery
Read in `zeoruntime` @ aa855a50 (commit of the Runtime base my contribution sits on; published Runtime main may differ: UNKNOWN):
- `internal/lifecycle/staffing_resource.go`: `ApplyStaffingResources(envelopes, history, operations)`, a PURE function over envelopes keyed by (organization, pool, constraint, unit, window) with bounded limits and policy reserve, and operations reserve / expose / usage / correction / release (release only with verified evidence); "there is deliberately no public arbitrary balance-delta operation"; it is explicitly not a persistence or authorization API.
- `internal/lifecycle/review_budget.go`: `ReviewProjectBudget` ("protected control-plane policy, never actor-supplied allowance"), per project and window: concurrency, tokens, milliseconds, reserves, built on the above; usage stays reserved until authenticated settlement exists, "including unknown calls". `internal/lifecycle/review_settlement.go`: `ReviewTokenSettlementPolicy` with a settling principal distinct from actor and worker.
- `internal/lifecycle/evidence_usage.go`: a measured input-token count from the owned pinned engine, stated not to be provider billing telemetry.
- `internal/ciusage` (+ `docs/ci-usage.md`): measured CI executions, billable minutes and cost, `Budget`/`BudgetResult`, append-only daily receipt; `internal/corpus/cost.go` (`Kosten`, proxy token estimates); `--repo-cost` / `--session-cost` "cost proxies with dated model rates" (CHANGELOG.md; their implementation file: UNKNOWN, they are dispatched in `cmd/zeo/migrated.go`); `internal/money` (booked observations; its docs say operator money preparation, scope for seat budgets UNKNOWN).
- What I did NOT find: any public CLI/API through which another component (ZeoAgenda) requests a reservation or reads an availability figure, and any envelope source for seat or occurrence budgets other than the review-grant policy above.

Consequence for this proposal: Controlling should not build a second envelope/reservation engine. The smallest design is probably that Controlling is the accountable owner and read/decision surface, and the arithmetic, journal and settlement authority are Runtime's, extended under requester-implements with zeo-rt receiving. That changes D2 and D3 below from "new store" to "extend Runtime's journal or not", and it is why stage 0 starts with an inventory.

## 4. Decisions needed (I do not decide these)

- **D1: who is the designated budget authority** that authorizes envelopes and any increase or override, and in what record (Ledger decision? Architect decision? operator)? My recommendation: envelope amounts come only from a signed authorization record referenced by id; Controlling cannot raise its own limits.
- **D2: where the budget records live.** Runtime already has an envelope/reservation journal for review grants (3.1). A new durable store owned by Controlling, or an extension of Runtime's lifecycle authority journal (zeo-rt, receiving)? My recommendation after 3.1: extend Runtime's, do not duplicate it. RULING-476 forbids a second commitment store; a budget store is a different object, but the Architect should say so. Durability and append-only/audit requirements to be stated by the Architect; my recommendation is an append-only, hash-linked, single-writer record with the same atomic publication and fail-closed read rules as the report store.
- **D3: what "enforces" means.** (a) Advisory: Controlling returns decisions and ZeoAgenda must honour them; (b) Blocking: Runtime admission refuses without a grant, which is a gate and needs zeo-rt as implementer and receiving owner (Runtime already enforces its review budgets this way for review grants, 3.1). My recommendation: ship (a) first, decide (b) with zeo-rt after a real occurrence shows the need.
- **D4: unit(s).** Money (currency/scale as in `internal/money`), tokens, provider allowance windows ("shared allowance" in the mandate example), CI minutes, execution time? Different units are never added together.
- **D5: scope granularity**: seat, project, cost centre (the economic-model note maps seats to cost centres), occurrence.
- **D6: windows**: calendar day/week/month, rolling, per mandate.
- **D7: who may request or release a reservation**, and how the caller is authenticated: an authenticated principal supplied by Runtime, not a seat name in a request body (lesson from the managed-install work).
- **D8: charter v1 and the 2026-10-19 reuse split** (section 3: Runtime owns the existing cost and controlling code): confirm that Controlling consumes it and any change to it is a contribution to Runtime.

## 5. Proposed implementation SOW (request to the authorized issuer)

- **Title:** ZeoControlling budget authority: envelopes, reservations, settlement (stages 0 to 3).
- **Owner:** zeocontrolling-maintainer; repository rodriveracom/zeocontrolling; contributions to Runtime and ZeoAgenda only under the requester-implements rule with their maintainers receiving.
- **In scope:** stage 0 inventory and view; envelope record schema and store (per D2); availability read; reservation API (request, decision, release, expiry, idempotent per occurrence key); settlement and reconciliation; a CLI and a JSON contract with fixtures recorded from real runs; typed errors; documentation of the boundary in CONTRIBUTING.md.
- **Out of scope:** setting or raising amounts (authority's act), priorities, acceptance, scheduling, execution, messaging, any Runtime admission change (stage 4), payments or money movement.
- **Acceptance:** section 3, with ZeoAgenda as consumer; plus: unknown stays unknown in every output; a corrupted or unreadable record fails closed and says so; the store survives a crash between any two writes without duplicating or losing a reservation (tested by process-level controls).
- **Validation:** `make verify`; deterministic fixtures; crash and restart controls; independent source review by zeoreviewer, deploy/ surfaces by the council, the Architect signs.
- **Dependencies:** D1 to D8; ZeoAgenda's occurrence key and caller identity; Runtime usage sources (3.1).
- **Not started:** nothing beyond this document. Stage 0 is the first thing I would start once the SOW exists, because it needs no new authority.
