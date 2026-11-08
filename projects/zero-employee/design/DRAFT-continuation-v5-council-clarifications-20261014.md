---
design: continuation-v5-council-clarifications
project: zero-employee
genre: design
created: 2026-10-14
status: OPEN
---

QUESTION: Do these explicit M1-M7 clarifications satisfy the Council's conditional v4 directions, including Q7's header rollout, before writer, queue and lifecycle build PRs?

APPROACHES:
- name: Clarify the existing writer and closed projection, with typed reconciliation refusal
  evidence: Council ans_532bc46537c46dba approves the six v4 directions conditionally; its later corrected decision keeps WAIT/BLOCKED/HELD offline with last_sow derived from the retained assignment. Existing fields support that projection, but grammar and fixtures need qualification.
  tradeoff: Retains one writer and current lifecycle values, while adding explicit admission, rest, fencing and error contracts. Transitional recovery returns a distinguishable typed refusal instead of an invented successful snapshot.
- name: Introduce a successor lifecycle/projection for each transitional or retained-assignment state
  evidence: Current e9 validation cannot represent DONE awaiting effects or arbitrary offline active_sow. A successor could represent those phases explicitly.
  tradeoff: Offers richer successful status during reconciliation, but expands state/consumer compatibility and fixture migration before installation. It is unnecessary for the bounded first slice if typed refusal is accepted.

NOT DECIDING HERE: canonical Rev19/Rev20 activation, actual role grants, release/deploy, private credentials, physical stop/release/revive operations, transcript access or native vendor bindings. This is the required clarification record and decision request, not a claim that the writer or changed fixture is built or installed.

## Immutable basis and qualification boundary

Frozen v4 stays unchanged at rodriveracom/org-zeroemployeeorg@f3ff583ee9202abe696567211761259721f345ac:projects/zero-employee/design/DRAFT-resume-after-mail-seat-ledger-v4-joint-20261014.md, SHA256 09c2cf0be070cdada1c8b0555a0add2e45be3ef7a63a9fee4e41c20657a08ddf. Its v7 and replacement requirement v3 pins remain the governing programme.

Council decision ans_532bc46537c46dba and full review SHA256 e48febd5723694da0d3eb94a030da2fd21814b921c2732e008ab54b10a1f62e5 approve Q1-Q6 conditionally with M1-M7. Architect ans_a0ce6b548d115a9a adds the two-hour rest and own-project incident-SOW admission rules. Council's initial PAUSED mapping in ans_d5c5969a918b67cc is explicitly superseded by msg-zeocouncil-zeocouncil-rt453-correction-a-prime-20261014: retain WAIT/BLOCKED/HELD offline, last_sow derived from the retained assignment, active_sow and paused_sow null. The appended review independently hashes to d4cc4d0b663788332c4eca9c5b042ef01f0d816b1ba8080c25f171c2821a9858. Runtime accepts this corrected mapping in ans_0b83752bc349b19d and notifies Messenger in rt455-council-corrected-offline-rest-mapping-20261014-v1. It supersedes the provisional OFFLINE holding-line proposal before a fixture freeze or source publication. The earlier owner addendum at org6c40cffb remains unchanged. None is an implementation or installation proof.

Published Runtime e9dbd756 and its 20-case fixture SHA256 8f58dcab3062ec01d47f5a7b6e6804d2f511abf6b3f2d74f11ab45c2ebc8f2cf remain preparatory only. Local a396dd54/21-case835f is unqualified and must change to satisfy this clarification before a new freeze. Messenger's d7258a5/53 checks are producer-reported, not independently replayed by Runtime or installed. ENG's admitted normal build volume is permitted by Architect ans_c6e4fe89c6e9b743; Mat working/temp/cache data stays on ZeoWork. Exact isolated source gates remain mandatory.

## M1: bounded rest and who may record it

Retain the own assignment while online WAIT, BLOCKED or HELD; ordinary work still needs a working disposition. Only an admitted Architect or operator principal may record HELD. A caller-declared role is not that principal. The writer validates authorization against the actual admitted transport/binding.

WAIT requires a typed writer record: wake kind from {pr_review, ci_job, message, owner_decision}, immutable observable reference, owner principal and deadline. The status wake_event stays its bounded opaque reference; the committed writer joins it to that typed record before projection. No free-form string may create an unbounded WAIT. If that join is unavailable or invalid, refuse projection. A future wire-object change requires a separate freeze; this proposal does not silently change wake_event's existing string type.

The writer records rest kind, rest start, relevant event identity and clock quality, keeping retained ownership distinct from a voluntary pause. The maximum no-event interval is two hours, or the earlier WAIT deadline. Only the awaited event or actual progress resets it; heartbeat answers, generic mail touches, polls, duplicate events and mutable prose do not. A deadline or clock uncertainty triggers reconciliation/chase; uncertainty is not proof that the interval has expired.

WAIT and HELD, as well as BLOCKED, carry the complete approved v7 checkpoint before an automatic transition: remaining steps, next command as inert argv or explicitly manual action, relevant worktree/branch bindings, observed dirty/untracked/stash/unpushed state or a named unknown, and remaining amount/unit. The automatic path cannot ask a stopped model to produce missing recovery data. Missing checkpoint refuses the transition and puts the seat on chase; unknown state is not cleanup permission. Past the verified bound, record handover and reconcile actual stop/slot release before physical offline. Until those receipts are verified, preserve online/rest projection or return the typed reconciliation error. Do not relabel retained rest as voluntary PAUSED.

An awaited event arriving before stop is issued cancels the offline intent through the same writer revision check. After stop issuance, finish stop and release, then re-admit under a new generation. The awaited event or Architect may request re-admission through the same queue and placement fences; mail wakes bind a specific message or thread id. No new turn starts with only an arbitrary notification.

A resting seat with an eligible queued SOW is on the chase list for authorized reassignment or pause/re-entry. Rest cannot silently suppress queued work forever. Stop/refusal policy must validate the authorized, bounded rest binding rather than allow every caller-recorded non-ACTIVE state, as the preparatory stop.go currently does.

## M2: authoritative queue and deterministic re-entry

Only the admitted Architect or an explicit ruling enqueues. A seat cannot promote a sender's SOW, invent an incident assignment or reorder entries by local preference. An own genuinely paused assignment re-enters with its original authoritative insertion sequence; a retained WAIT/BLOCKED/HELD assignment does not enter the paused-selection path before its awaited event. Starting an authorized queued B uses the writer's v7 atomic switch while preserving retained A, with only B's working grant active. Queue/admission decisions read the committed writer chain, never infer assignment from a status projection. Admitted incident SOWs rank before ordinary work at the existing v7 safe-boundary p0 switch; ordinary order is pinned stream Nutzwert, then insertion sequence, then deterministic SOW reference. Incomplete queue/eligibility/grant views are unavailable, never empty.

DONE requires a commit-bound DELIVERY. With queued entries but none eligible, record the all-ineligible outcome and reconcile handover, stop and release; then lifecycle is queued, with next_queued_sow naming the first stored candidate in authoritative order. It is not ACTIVE assignment or an eligibility/admission claim. An actually empty verified queue goes offline after the same receipts. Pending effects use M5, never a fabricated successful queued/offline snapshot. New work racing stop causes revision re-evaluation; a completed stop remains recorded and any new start uses a fresh admitted generation.

## M3: every stored p0 and durable notice chase

Record every stored p0 idempotently by admitted mailbox authority, target seat and message id, with the actual zmsgd storage receipt. Rate-limit effects, not recording or reconciliation. Keep the Architect notice on the chase list until the own-project incident SOW is admitted or explicitly declined. Retry does not mint another incident, erase the p0 or clear the chase.

Immediate path: store, remain offline, notify Architect, and await Architect admission of the target seat's own-project incident SOW. Sender SOW is requester accounting only. Where actual notice delivery is verified, the sender line is exactly `stored; awaiting SOW admission (Architect notified)`. Before delivery proof, use `stored; awaiting SOW admission (Architect notice pending)`; queued mail or unknown delivery cannot claim notification. This delivery qualification is explicit for Council confirmation.

The later automatic alternative reuses v7's existing INCIDENT path: one per p0 message id, non-renewable, one-hour bound, mail and diagnosis only. It is not a general implementation/deployment grant and is not enabled by this clarification. The admitted incident id must bind any existing null-requester-SOW p0 exception. An unadmitted incident cannot start a model turn or borrow the sender's grants.

## M4: monotonic generation and actual effect reconciliation

Restore the v3 invariant: **stale generation cannot affect a newer session**. The Pomar managed-session contract requires a monotonic per-seat fencing token, checked on every start, stop and release, with operation idempotence by request id. Join actual principal, seat/session, authority epoch, generation, assigned SOW and capacity grant. A shape-valid token or digest alone proves none of those facts.

Revival stays blocked while previous-generation stop or release is unknown. Lost acknowledgements reconcile the original effect; there is no blind retry, arbitrary PID/tmux kill or guessed session binding. Actual provider receipts, including stale-stop/new-start and lost-ack witnesses, are required before installation. Provider source contributions follow their charter; operational custody stays owner controlled.

## M5: typed transition refusal, without a new lifecycle value

Choose `ledger.lifecycle_reconciling` for DONE awaiting stop/release and for unknown effect reconciliation. The status reader returns no success document, empty stdout and proposed exit 4 with the bounded typed error code on stderr/transport error. It must distinguish this code from generic `ledger.unavailable` in diagnostic/transport metadata; Messenger still renders the safe unavailable human line and preserves the mail command's exit result.

The committed writer remains the authority for phase, intent, original request and chase data. Recovery diagnostics use admitted read interfaces and do not convert partial effects into a fresh Snapshot. No success-lifecycle value or 29th status key is introduced. This is the proposed error contract for the missing reader, not behavior of an installed CLI.

## M6: closed state/lifecycle grammar and retained assignment

Exactly these state/lifecycle pairs are valid for a successful reader projection:

| Pair | Exact line |
| --- | --- |
| ACTIVE / online | Back to work: <active_sow>, next: <next_step> |
| ACTIVE / reviving | Reviving: <active_sow>; wait for admitted Pomar start |
| PAUSED / offline | Back to work: <paused_sow>, PAUSED; resume through the ledger, next: <next_step> |
| WAIT / online | WAIT: <active_sow>, wake: <wake_event> |
| BLOCKED / online | BLOCKED: <active_sow>, owner: <blocker_owner>, reason: <reason> |
| HELD / online | HELD: <active_sow>, owner: <blocker_owner>, reason: <reason> |
| WAIT / offline | WAIT: <last_sow>, wake: <wake_event> |
| BLOCKED / offline | BLOCKED: <last_sow>, owner: <blocker_owner>, reason: <reason> |
| HELD / offline | HELD: <last_sow>, owner: <blocker_owner>, reason: <reason> |
| DONE / queued | Next SOW: <next_queued_sow> (pending Runtime admission) |
| OFFLINE / offline | Offline: <seat>; handover and provider stop recorded; waiting for queued work |

Reconciliation is an error, not another successful row. The existing unavailable line remains `Back to work: ledger unavailable.`. PAUSED/offline remains genuinely paused recovery; OFFLINE/offline means no retained assignment and an empty verified queue. Retained offline rest uses WAIT/BLOCKED/HELD with last_sow equal to the writer's retained SOW, active_sow and paused_sow null, preserved reason/owner/wake/checkpoint and all three receipts. All offline/queued rows still require actual verified handover, stop and release. A retained reference grants no ordinary work while offline.

Reject every other pair, including DONE/offline, BLOCKED/WAIT/HELD with queued, and PAUSED/queued, even if each scalar enum is valid. Before a new freeze add positive retained WAIT/BLOCKED/HELD offline cases, preserve offline-active negative, reject PAUSED masquerading as retained rest, and include all unlisted pairs and transitional-error cases. Correct the queued fixture's misleading empty-queue label. Fixture container schema advances to v2 because expected_heartbeat_line is added; this does not itself revise canonical SOW or runtime Snapshot schema.

Every successful heartbeat line remains `Heartbeat <heartbeat_id>, answer by <UTC RFC3339Nano deadline>: <sanitized ask_text>`, absent when null. Freeze source/fixture bytes only after exact independent producer and consumer qualification. No old20/21-case receipt transfers to this successor.

## M7 / Q7: explicit header rollout decision

Council recommendation adopted as the proposal: missing `sow:` refuses from the first release. Shape and SOW-existence checks remain warnings until Rev20 under approved v7; they do not silently become additional first-release hard blocks. The p0 exception is bound to the existing incident-id rule, never an unaccounted blank header or sender-assignment shortcut. Header presence proves neither actual SOW existence nor admission.

Q7 asks the Council to confirm this separation explicitly, because v7 returns changes in what blocks to Council. No canonical authoring revision or fleet enforcement is activated by the wire design.

## Build conditions L1-L6 and closed revival result

Count a Stop refusal only once its actual delivery is positively recorded; lost acknowledgement reconciles the original operation rather than inflating the count. Three delivered no-progress refusals precede fourth durable BLOCKED-stuck. Unknown heartbeat delivery does not count as unanswered delivery; consecutive unknown deliveries produce their own typed chase reason and retain identity/clock evidence. Proposed initial threshold is two distinct consecutive unknown delivery operations, for Council confirmation; duplicate retries do not increase it.

Messenger owns one consumer supervisor for raw argv supplied by Runtime's signed host binary/root descriptor. It uses an owned session/process group, one two-second bound from spawn through EOF and exit 0, and reads at most16,385 bytes to detect over16KiB. Oversize, timeout, incomplete EOF or nonzero is refused; partial buffers are never parsed. Cleanup is scoped to the owned reader session, never another seat. Actual descendant/cleanup/native witnesses remain required. The status CLI projects only from a committed pinned writer head. hook-notmp-v1 covers hook/reader paths; writers retain atomic temp + fsync + rename or ref CAS in their admitted storage.

The same writer owns versioned typed records and validators for queue entry/admission, heartbeat request/answer/delivery, Stop refusal/stuck, lifecycle intent/receipt, and notice/incident decisions. Validators enforce authorization, identity, revision and replay bindings before commit. Record-kind schemas and mutation fixtures are implementation deliverables; names alone are not admission.

Proposed revival request additionally requires the admitted stored-p0 zmsgd receipt; incident_id is mandatory when requester_sow is null. Caller principal derives from the transport. Receipt validation and original-message lookup precede any effect; caller-supplied digest text is not authenticated storage proof.

Proposed closed result schema `zeo.seat-revive-result/v1` has these required keys, nullable only where specified by status: schema, authority_id, epoch, target_seat, p0_message_id, stored_p0_receipt_digest, request_id, status, reason, incident_id, admitted_sow, placement_digest, start_receipt_digest, notice_status, p0_disposition, record_ref. No free-text extra fields or executable argv. Result limits and bounded string rules reuse the reader's16KiB envelope,80byte SOW and512byte inert text; required identity references remain validated opaque data.

| status | Positive evidence and nullable fields |
| --- | --- |
| stored_pending_sow | Verified stored p0 and committed pending/chase decision; admitted_sow, placement_digest and start_receipt_digest null |
| revive_requested | Own incident SOW and actual placement admitted, start intent durably recorded; admitted_sow/placement_digest present, start_receipt_digest null |
| revive_refused | Actual admission-attempt refusal and closed reason such as no_incident_sow; no start receipt; a refusal does not delete the stored p0 or independently close its chase |
| revived | Actual joined start receipt present together with admitted_sow and placement_digest; no inferred start from a queued request |

notice_status is pending, delivered or unknown; p0_disposition is pending, admitted or declined from the writer's own decision. An effect refusal may leave the underlying p0 pending. Once decided, the recorded original request and receipt are replayed idempotently; rate limiting does not hide reconciliation. These reply names and fields are proposed to Council/Messenger, not an installed call to execute.

Next implementation work stays within the approved single programme: exact closed projection/fixture and bounded rest policy; durable authorized writer/CAS/outbox/queue; actual provider session/capacity fences; signed descriptor and reader; native/observer Stop and heartbeat delivery/acknowledgement; Messenger exact consumer and controlled installation. Each source slice keeps meaningful race/replay/refusal/mutation witnesses and its own admitted qualification/release boundary. Ordinary changes are requester-built after maintainer/Council/Architect shape agreement. Actual custody, grants, release and deployment remain owner-only. The six-part operator goal is still open until those proofs exist.
