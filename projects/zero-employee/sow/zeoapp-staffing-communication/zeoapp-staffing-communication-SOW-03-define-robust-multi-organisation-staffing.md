---
sow: zeoapp-staffing-communication
n: 3
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: '2026-09-11'
updated: '2026-09-11'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator architecture review 2026-09-11
supersedes: 2
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING — adopted naming and communication direction; robustness architecture proposed for review

## Operator direction and scope

Supersedes staffing-communication SOW02. Operator adopts: one operator-facing ZEO communicates with organisation Architects; each Architect communicates with project Principals, now named Merovingians; Merovingians communicate with Oracles and Seraphs; Oracles and Seraphs communicate with each other; each Oracle communicates with N Keymakers. Keymakers are execution Masters that may execute directly or manage N subagents. Five named organisations remain self-contained. Operator requests a technically robust and reliable design, not merely a fictional naming hierarchy. Names are recorded as adopted design vocabulary, not claimed runtime registrations or deployed capabilities.

## Architectural recommendation

Preserve that accountability structure. Implement delivery and state transitions in a durable software control service rather than requiring models to forward every message. Within each organisation, records carry organisation, project, work-unit, stable seat, live instance/generation, authority, correlation and immutable artifact identity. The shared ZEO contact receives only the organisation access granted to it and maintains one durable operator conversation. Organisations can continue previously authorised work while ZEO is unavailable. A session or vendor replacement does not erase the request or broaden its permissions.

Merovingian owns scope, budget/risk authorisation, acceptance and progression within delegated limits. Oracle owns strategy and translates approved goals into plans and Keymaker coordination, but cannot approve its own plan or deliverable by implication. Seraph independently reviews plans and output against original evidence; factual findings cannot be suppressed or overridden by a manager's summary. Keymakers execute bounded assignments and return artifacts and receipts. All tiers remain constrained by the same authority and evidence rules. Communication permission is not mutation authority.

Add a direct evidence/review relationship between Seraph and Keymakers: read original artifacts, request reproduction, return findings, without granting Seraph execution ownership. Copy outcomes into the work record so Oracle and Merovingian see the same evidence. Merovingian remains decision owner; routine data movement does not consume a manager-model turn. Oracle/Seraph review loops have a round/time/token budget and explicit escalation to Merovingian on unresolved issues. A budget expiry cannot turn failure into acceptance.

## Required reliability contracts

1. Durable intent and state transitions, recoverable after any process restart. Persist the business request and pending dispatch atomically, or through an equivalent proven recoverable protocol. Append-only audit records; one authority for each status. Human-readable SOWs and GitHub views are projections/artifacts, not competing clocks or sole runtime state.
2. Delivery acceptance, actor consumption, result submission, independent verification and decision/closure are separate facts. A prompt in tmux or an ACK cannot imply work completed.
3. Stable business idempotency keys survive retry and runtime replacement. At-least-once delivery is safe only where effects deduplicate or can be reconciled. For an external action of unknown outcome, hold and reconcile before repeating; do not promise universal exactly-once effects.
4. Leased claims plus generation fencing at the actual mutation boundary. Old actor credentials/commands cannot keep committing after a successor takes ownership. An endpoint lease alone is not sufficient proof of filesystem or external-API write exclusion.
5. Explicit organisational authorization on reads, dispatch, tools, artifacts and credentials. A namespace or role label is not a security boundary. Cross-organisation staff/data/budget movement requires a recorded grant. A shared OS user exposes a broader trust boundary than separate runtime identities.
6. N independent Keymaker identities and work ownership, bounded concurrency and spend, cancellation and durable reassignment. Separate workspaces where appropriate; one responsible writer/integrator per shared integration target. Reassignment preserves history and revokes the previous claimant before new effects.
7. Independent review bound to artifact hash/head and relevant environment/policy versions. A material change invalidates stale approval. Verified acceptance and authorised execution of the release remain separate transitions.
8. Bounded retries with backoff, timeouts, visible blocked/unknown states, dead-letter triage and a reconciler comparing recorded intent against observed processes/artifacts. Authentication and policy refusals do not trigger blind retries. Backup and restore qualification must cover durable state and references to essential artifacts.

## Fault-injection acceptance target

Start with one real operator request, the correctly scoped Architect/Merovingian/Oracle/Seraph and at least two Keymakers. Prove concurrent isolated work and reviewed integration, then inject: actor crash before and after an effect; duplicated/delayed/out-of-order delivery; expired lease with old process still alive; provider outage and authorised replacement; changed artifact after approval; conflicting Keymaker writes; coordinator restart; refused inbox query; and attempted cross-organisation read/write. Across cases, request is never silently lost, effect is not blindly duplicated, stale actor/review is rejected, and progress or an explicit recoverable block returns to the same ZEO conversation. Repeat organisation-boundary cases with a second organisation and a restart from backup. These tests are proposed, not run in this turn.

## Existing code ground and gaps

Read-only review support examined source main 2bcc12f and vendor candidate850d2c4. Durable command writes and file/directory sync exist at internal/lifecycle/store.go:337,612,625. Ambiguous dispatch becomes HELD at controller.go:441. However controller.go:785 makes a fresh id/idempotency key per newly constructed command: stable end-to-end business request identity is an additional contract.

Provider acceptance remains CONTROL_INJECTED at controller.go:436; internal/unattendedbridge/bound_terminal_driver.go:772 separately checks consumption and :834/:906 requires business result. Receipt identity checks at internal/lifecycle/types.go:439 do not themselves prove arbitrary factual correctness. The independent Seraph verdict contract is an additional layer.

Command org/project/seat/lease/generation fields and validation at types.go:260, recipient incarnation at bound_terminal_driver.go:401, and recorded fence generation at :755 provide existing protections. Candidate replacement requires exact spec digest and retirement at internal/terminalactivation/seat_replacement.go:352,373,384. Old commands deliberately do not transfer silently; explicit cancellation/reassignment semantics are needed.

Logical org scoping exists, but same-OS-user socket admission at internal/service/peer_darwin.go:28 and team routing by project ID at internal/service/project_team.go:13 do not establish five hard tenant boundaries. Production admission still expects Operator/Principal/Master/Sparring and exactly three actor endpoints at internal/lifecycle/admission.go:112,124. Duplicate active org/project/seat registrations are rejected at controller.go:229. Root independently read src/zero_employee/relay.py:49 EXCLUSIVE_SEATS master/sparring and schemas/relay.py:10 SeatKind master/sparring/stream/principal. Vendor flexibility is not N-Keymaker or full new-topology support.

Prior live dogfood defect remains relevant: the profrod Principal's seat-poll wrapper suppressed a seatprofile query refusal and appeared empty while cursor stayed stale, recorded in actor-vendors SOW05 and its own ResumeReceipt. Robustness requires preserving failure signals through adapters, not simply adding actors.

## Review and next decision

Bounded architecture review delivered to existing zeoapp-master as msg_7a47a68257014250 and zeoapp-sparring as msg_c135aaa541b144b3 in managed zeoapp relay; both actual sessions observed reading the request. No final co-sign is claimed yet. Existing candidate integration and guard blocks remain separate and untouched. No new actor registration, package installation or production change occurred.

Next implementation charter should close current transport/schema failures and model organisation/project/role/seat-instance separately, then prove the complete real request-to-reviewed-result path under fault injection. Do not create extra layers of model calls as a substitute for durable orchestration. Choose storage/workflow machinery after grounded comparison with existing code and deployment needs; no new dependency selected here.

Primary engineering references: https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/ for caller request identity and atomic side-effect bookkeeping; https://github.com/temporalio/temporal/blob/main/docs/architecture/README.md for separating durable deterministic orchestration from retryable or non-retryable activities; https://etcd.io/docs/v3.8/dev-guide/api_concurrency_reference_v3/ for lease-attached leadership. These inform the proposal, not a claim that any named product is installed or selected.
