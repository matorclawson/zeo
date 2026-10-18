---
created: "2026-10-18"
done_when: Exact-head notifier source passes required full gates and independent review; immutable recipient envelope replay and typed conflict fixtures pass; receiving receipt identifies actual source qualification, with live install separately gated
genre: sow
lifecycle: DESIGN-MEMO
"n": 29
project: zeomessenger
requested_by: Architect msg-architect-arch-commitments-capability-20261018; delegated sole executor zeo-rt-ledger under zeo-rt-SOW-715; notifier intake msg-zeo-rt-rt715-notifier-actual-source-coverage-aeae-existing-queue-20261018
restaufwand: 3
restaufwand_unit: design_source_qualification_receiving_stages
schema_rev: 17
sow: zeomessenger
sow_repo: matorclawson/org-zeroemployeeorg
status: HELD
updated: "2026-10-18"
work_repo: rodriveracom/zeomessenger
your_next: Preserve unfinished 27 and 28; agree integration-owner schema and actual store/API seam before implementation; qualify notifier adapter and inert test sink with exact-head evidence
---

# zeomessenger-SOW-29 — Durable commitment notifier outbox

sow: zeomessenger-SOW-29

## Reservation and authority

Installed zeo 0.13.0, release 3c94130e040815751ba9b0d261235c905c6d1a90, reserved n29 with reserved=true on 2026-10-18 through the ONE existing canonical issuer root and lock. Delegated executor zeo-rt-ledger acts on Architect capability request and Runtime715 handoff; principal routine issuance remains stopped. This is an actual new identity, not a backdated amendment of27 or28. One source repository: rodriveracom/zeomessenger. Reporting records are not a second work repository. HELD is documentary coverage pending the shared design/store seam and owner adoption, not a claim of an installed ACTIVE assignment. Preserve unfinished27/28 and frozen source/review receipts; do not overwrite or silently close them. Owner zeomessenger must reconcile the exclusive current assignment with Runtime before commencing source work.

## Bounded implementation

Implement the Messenger adapter for the ONE Runtime commitments ledger/outbox. Runtime retains authoritative commitment state, revisions, due revisions, leases, event history and atomic outbox generation. No second register, store, scheduler or competing writer is introduced. Existing registered zeomessenger is the approved notifier sender (Architect ans_b0504ae6c2e3c427); this grants no new identity, key or protected session access.

Consume a versioned immutable recipient envelope and preserve its exact recipient, subject, body, priority, applicable kind and schema. A stable recipient-specific key binds commitment, original event, escalation level and recipient. Delivery retry reuses the persisted original event/fanout and key; a repeated key with changed envelope is a typed conflict, never success, silent ignore or a new-key retry. Messenger exit8 conflict remains explicit. A mailbox storage acknowledgment proves storage only, not human notice, work acceptance or completion. Support pending/delivered/conflict/unavailable outcomes through the agreed shared client; do not infer success from a generic OK or transport health.

Meaningful synthetic qualification covers same-envelope replay, changed envelope conflict, partial recipient fanout retry, transport loss after storage acknowledgment, unavailable source and refusing test-to-real delivery. Test mode requires kind=test, a separately registered test owner and verified inert recipient sink, currently UNBOUND. It refuses real recipients and p0. No live synthetic tick or invented sink is authorized. The canonical store, authenticated API/read boundary, outbox/CAS schema and shared-client adoption remain actual owner inputs; define and review them with zeo-rt-ledger, Scheduler and Seats before implementation.

## Review, receiving and exclusions

Follow the existing Council commitments review route through zeo-ledger and ordinary exact-head source review. Current design revisions are proposals until the recorded AMEND items and owner seam bindings are resolved; this coverage does not declare Council approval. Every source commit and PR description carries sow: zeomessenger-SOW-29. Record source/base, complete required exact-head gates, fixtures, source review and receiving evidence separately. Do not transfer prior27/28 gate results.

No live installation, launchd change, host restart, unattended upgrade, production notifier activation, new credential/user/provider identity, arbitrary terminal injection or protected auth/session database read is authorized here. Any host change follows applicable Council/operator receiving and BUILD0 sequencing. No completion claim until actual evidence exists; installed receiving remains NOT_RUN at issuance.
