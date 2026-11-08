---
created: "2026-10-21"
updated: "2026-10-21"
status: DRAFT
lifecycle: DESIGN-MEMO
prospective_sow: zeoagenda-SOW-01
issuance: pending zeo-rt-ledger; no ordinal reserved by this draft
schema_rev: 17
requested_by: operator directive 2026-10-21 and CHARTER-zeoagenda-maintainer-v1.md
owner: zeoagenda-maintainer
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoagenda
work_worktree: /Volumes/ZeoWork/zeoagenda-maintainer/zeoagenda
branch: zeoagenda-maintainer/first-hour-alignment-20261021
last_head_work_repo: 2189c00ff2a7dfd9299d428e87ab2970b47f3964
issue_first: true
done_when: Eight controlled-clock acceptance steps pass, independent review accepts exact evidence, then seven real daily occurrences have accountable owners and explicit outcomes including recovery and budget deferral
next_three_acts:
  - Complete Runtime/Pomar alignment and budget-authority decision
  - Receive actual registration and issuer SOW coverage and freeze existing-contract reuse
  - Write failing controlled-clock acceptance cases before the bounded Go skeleton
ledger: []
---

# Prospective zeoagenda-SOW-01: durable temporal planning and recovery

This is a receiving draft for zeo-rt-ledger, not an issued SOW or source authorization. Canonical issuer fields, ordinal, report path and exact implementation/review allocation remain for the issuer. The first-hour investigation is authorized by the charter; no service implementation has started. `ALIGNMENT-zeoagenda-v1.md` records four owner returns and the two outstanding returns. Interface design remains conditional on completing that alignment.

## Outcome and first bounded deliverable

ZeoAgenda makes authorized obligations actionable at the right time, retains each occurrence across sessions and downtime, and exposes missed or endangered work. It owns the temporal plan and occurrence state. Seats own delivery; Runtime owns canonical work/claims/attempts and execution; Messenger communication; Ledger authority/evidence; Pomar environments; Controlling derived resource reporting under its presently reported remit. The budget-authority owner must be resolved explicitly.

After alignment, registration and actual issuance: first deliver a Go daemon skeleton with a controllable clock, durable temporal state, bounded recurrence/reconciliation and machine-readable API/CLI, with Runtime and Messenger adapters over existing agreed contracts. Implement failing behavior tests first. Persist the occurrence and original dispatch identity before any external request. Separate request, admission, start, reported result and authorized evidence acceptance.

Starting source is `rodriveracom/zeoagenda@2189c00ff2a7dfd9299d428e87ab2970b47f3964`, initial README/.gitignore only. No `make verify`, Go module or service exists at that base. Storage selection follows the canonical-store alignment: no second commitment register, direct peer database access, implicit migration or unreviewed database dependency. Any required peer extension gets a proposal, agreement, separate repo/SOW coverage, implementation by requester and receiving maintainer review.

## Logical model to reconcile with existing contracts

These are mandate concepts, not a new agreed schema or competing work-management model.

| Concept | Temporal facts Agenda needs | Existing identity to retain |
|---|---|---|
| Obligation | Stable owner seat, authority/procedure references, recurrence/timezone/window, preparation/deadline, estimates/dependencies, retry/overlap/missed-window and escalation policy, acceptance requirements | Runtime canonical commitment/work reference and Ledger authority; source of mutable fields must be agreed rather than copied as competing authority |
| Occurrence | One intended instance, unique logical schedule key and revision, planned allocation, due/deadline, current temporal state, risk/overdue separately, explicit outcome/reason/evidence | Original obligation plus canonical work/claim references; rescheduling and retry retain historical identity |
| Attempt correlation | Original request/idempotency identity and input digest, requested/admitted/started/result observations, interrupted/uncertain history, resource/evidence references | Reuse Runtime attempt identity; Agenda stores temporal correlation, not a second execution-attempt controller |

Proposed mandate lifecycle to map after alignment: planned, ready, dispatched, running, awaiting_acceptance, completed; explicit blocked/deferred/cancelled/skipped/unsuccessful conditions and reasons. Deadline/risk is orthogonal. Work states and source SOW states remain owned by their existing writers. A completed later occurrence cannot conceal an earlier missed one.

## Decision rights and recovery invariants

- Trigger only under standing authorization, current resources and the obligation's policy. No live dispatch if authority or budget is unknown.
- Notify-only stays communication-only. Message delivery/read/reply and process exit never independently establish accepted completion.
- Retry only within authorized retry/overlap/budget limits, after reconciling the original Runtime request. Lost response or absent observation is not proof of no execution; retain uncertainty and exclusivity.
- A changed request under the same key is a conflict. Never use a fresh key to evade a conflict or possible earlier external effect. External publishing duplicate protection belongs to the owning integration.
- Reorder flexible work only within the seat's agreed priorities. Deadline/deliverable changes require the owner and affected parties; cross-seat conflicts go to Architect with recommendation and decision deadline.
- Never grant budget, seats, authority or capacity. New durable seats and structural changes belong to Architect. No direct process, guest, session, wake or terminal control.
- Restart reconciles persisted identities and explicit catch-up/skip/escalate policy using the agreed clock/timezone rules. Clock rollback, partial/stale sources and DST ambiguity cannot silently produce a healthy empty agenda or duplicate occurrence.

## Interface requirements for owner agreement

Requested date for every row: 2026-10-21. Target decision checkpoint: 18:30Z. These are named requirements, not invented API contracts. Freeze actual contract names, versions, dated owner acceptance and immutable source only after alignment.

| Requirement name | Owning/receiving component | Needed behavior | Current status / implementer |
|---|---|---|---|
| Runtime execution and original-request reconciliation | zeo-rt, with zeo-rt-sched/zeo-rt-ledger | Stable seat/work/occurrence/attempt correlation; admission/start/result; inspect original uncertain request; current capacity and reservation semantics | UNKNOWN actual port; Runtime answer pending. Agenda consumes/wraps or proposes the smallest extension; Runtime binds writers |
| Runtime temporal ownership and persistence | zeo-rt-sched / zeo-rt-ledger, Root receives | Reuse overdue/outbox/claims, avoid second scheduler or commitment store; settle occurrence/work linkage and storage seam | Scheduler03/work-management04/Runtime742 exist as records, not evidence of installed ports |
| Messenger notification and condition observation | zeomessenger with Runtime/Connect identity owners | Stable-ID p1 send, conflict refusal, authorized message/reply status with freshness/completeness | Existing CLI/REST send and own-seat polling; feed and service identity not yet received; Agenda adapter, owner fixtures agreed separately |
| Ledger authority and accepted evidence | zeo-ledger; issuer zeo-rt-ledger for SOW | Exact record_ref/v1 bytes/current disposition; distinguish branch filing, source merge and accepted authority/evidence | Git references exist; accepted-authority/evidence resolution is open; Agenda proposes minimum convention, Ledger receives |
| Resource reports and budget decision | zeocontrolling for derived reports; Architect designates authority; Runtime execution admission | Measured/estimated/unknown/freshness distinctions; explicit authorized denial/deferral, no grant by Agenda | Reports exist, envelopes/reservation do not. BUDGET-OWNER-01 escalated; implementer unbound pending decision |
| Environment capacity and result provenance | Pomar through Runtime | Known capacity coverage, original-ID reconciliation, independently bound result evidence | Source docs inspected; owner/Runtime bridge return pending; no direct Agenda execution adapter |
| Human agenda presentation | zeoapp | Later authorized read-only Agenda projection, stale/unavailable status and preserved local drafts | No dependency for first deliverable; separately commissioned adapter only |

## Controlled-clock acceptance

Use isolated temporary state and inert adapter fixtures. No real seat trigger, message fanout, publication, host restart or budget grant is required by these tests. Fixtures must clearly report synthetic authority/resource responses; they do not qualify installed peer services.

1. Create a recurring obligation through the service API with stable owner, explicit authority and completion requirements; CLI reads the same facts.
2. Advance the clock to its window. Exactly one persisted occurrence precedes one Runtime request; request/admission/start are separately observable.
3. Reopen durable state after daemon restart and replace the fixture agent session. Obligation, original attempt correlation and next recurrence retain identity.
4. Lose the execution response, restart and reconcile the original request. Duplicate triggers/concurrent ticks do not launch another possibly live original; changed payload conflicts.
5. Interrupt an attempt. Within-policy retry remains on the same occurrence and retains earlier evidence; uncertainty, budget denial and prohibited overlap refuse retry.
6. Advance across missed windows and downtime. Catch-up, skip or escalation is explicit per occurrence; include clock rollback and Europe/London DST boundaries with declared fold/gap policy.
7. Reject completion without required evidence, wrong subject/revision or unauthorized acceptance. Record correct accepted evidence independently of message/process status.
8. Inspect accountable owner, history, all attempts/correlations, original timestamps, reasons, risk/overdue, resource observations and next occurrence through API/CLI after restart.

Additional core controls: durable-write failure prevents dispatch; duplicate persistence refuses changed content; partial/stale owner data stays unavailable; a no-reply condition cannot fire from inaccessible state; notify-only never dispatches work. The adopted gate must include format, lint, vet, race tests and meaningful scheduler-core mutants. No new mutation tool/dependency without council review. Exact validation venue and approved tools must be bound before candidate execution; this draft claims no gate pass.

## Seven-day real recurring pilot after controlled acceptance

Pilot selection, actual dates, owner consent, policy/authority, resource envelope, inert versus external effects and receiving owner must be agreed before activation. Do not backdate or compress the seven real days into the controllable-clock run. Prefer a bounded nonproduction workflow; publication requires its separate standing authority and duplicate-safe integration.

| Pilot day | Controlled operational condition | Required retained outcome |
|---|---|---|
| 1 | Normal authorized occurrence | Owner, actual start/result and acceptance evidence |
| 2 | Session replacement | Same obligation/occurrence and preserved original execution identity |
| 3 | Planned service downtime | On recovery, explicit policy-driven catch-up/skip/escalation |
| 4 | Missed execution window | Miss remains visible with accountable owner and reason |
| 5 | Duplicate-trigger/lost-response handling | Reconciled original; no duplicate effect asserted without owning evidence |
| 6 | Budget-related deferral | Denial from designated authority, explicit owner-approved deferral and retained original deadline |
| 7 | Recovery/normal next occurrence | Explicit result plus a complete seven-day history; no missing or silently reset occurrence |

One occurrence may remain deferred past day7; that is an explicit accountable outcome, not completed delivery. The report must preserve open recovery work and actual authority. Pilot disturbances require owner-approved receiving steps; first-hour authorization does not authorize service downtime or production acts.

## Review, delivery and remaining inputs

Independent source review: zeoreviewer or council, Architect signature, zeomerger integration; exact reviewer/venue/slots remain to be received. Every eventual commit and PR carries the actual issued `sow:`; PR body line1 is exactly `sow: <issued id>`. One open PR per repo, from the fork, only after merger lists `zeoagenda-maintainer/`. Upstream push is disabled and remains so. Source merge, deployment and pilot acceptance are separate milestones.

Remaining before implementation: Runtime/Pomar returns, budget ownership, accepted evidence semantics, actual seat registration/SOW issuance, owner-agreed reuse and exact storage/adapters, qualification venue/tools, and independent review route. Missing capabilities are proposed to their owners and requester-implemented under proper receiving scope; silence is escalated at the named checkpoint, never answered with a parallel implementation.
