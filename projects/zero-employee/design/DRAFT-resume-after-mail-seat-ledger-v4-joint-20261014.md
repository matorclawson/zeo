---
design: resume-after-mail-seat-ledger-extension-v4-joint
project: zero-employee
genre: design
created: 2026-10-14
status: OPEN
---

QUESTION: Which remaining assignment, queue, p0-revival and Stop/outage rules should extend the approved seat-ledger v7 before the first installed Runtime/Messenger continuation slice?

APPROACHES:
- name: One writer with synchronous Stop decisions and reconciled lifecycle effects
  evidence: Runtime's published e9dbd756 pure package and shared20-case fixture express strict projection, continuation and refusal/receipt policies; Messenger revd atb278413e independently consumes that exact fixture. Actual writer, native event binding and effect adapters are not installed or qualified by those tests.
  tradeoff: Immediate continuation when an admitted native Stop event exists; requires durable same-writer decisions, event identity, rate limiting and actual managed-session receipts. An outage must permit bounded exit without inventing a resting state.
- name: One writer with external completion supervision and scheduled admitted turns
  evidence: Existing wake and endpoint mechanisms provide event-entry primitives, and the same projection/queue can describe reconciliation. This does not establish a released completion observer or managed-session contract.
  tradeoff: Can cover error/interruption paths and runtimes without an admitted native hook; requires explicit completion observations and capacity admission, and cannot synchronously veto an in-process Stop. It supplements a qualified native adapter rather than creating another ledger.

NOT DECIDING HERE: secret custody, service/account grants, gold releases, native vendor trust bypass, a new canonical SOW header, actual root/session/storage actions, transcript access or a second writer. This is a design comparison and decision request, not an activation order. Authoring remains canonical Rev17; wire protocolv2 is separate.

## Joint inputs and delivery boundary

This consolidates immutable draftv3 at orgbf0c4faebfba12bc9c82146607544476daee03f3, DRAFT-resume-after-mail-seat-ledger-v3-20261013.md, SHA602026a2e29143e2bad0b118ac7f3e7124fe5592595751c658eecbc2e2f05cc4, with Messenger's current contribution. The Council packet target is2026-10-14 14:00 UTC, requested by the Architect for parentzeo-rt#433 and ZEOMESSENGER-SOW-24.

Approved seat-ledger/controllingv7: org9a0f0a47dc3879f7d43c52dbdc6fb09a27601b9b:projects/zero-employee/design/DRAFT-seat-work-ledger-and-controlling-v7-20261013.md, SHA5437b599790253038430c696fab60981f65a9533760136d2cc4db9af7a145884. Replacement resume requirementv3 SHA203d939321e66a63baf2d14ea72fbd5363eaa4431b670c25d966d8169ccd2010 controls the lifecycle: online always retains an ACTIVE assignment; DONE selects a queued successor, otherwise verified handover/stop/slot release precede offline; queued work brings the seat back through admitted placement. IDLE is a trigger, never a steady state.

Messenger source-owned record: rodriveracom/org-zeroemployeeorg@b278413e2be1bd5a14f9036cd9da37be0e1db8af:projects/zeomessenger/sow/zeomessenger/ZEOMESSENGER-SOW-24-back-to-work-after-mail.md, independently fetched file SHA487bd356afffe4dc104179b4ea5ac36254afcef2671a5438724e4cd81d88e582. Its revd replaces earlier grammar and heartbeat-log proposals. Producer reports47 checks/20 fixture cases at forkffa7f30; Runtime has independently matched the old fixture at9e8912d, not replayed Messenger's native gate.

Runtime published preparation: matorclawson/zero-employee@e9dbd756482a868136b378409d13fb5caf81681e, PR251, preparatory Council approvalans_7737838664e16513. Original ENG25193 races/publication gate passed/native-wrapper0/normal22second release. This is a pure policy/projection library, not an installed status CLI, writer, hook or provider. The20-case fixture SHA8f58dcab3062ec01d47f5a7b6e6804d2f511abf6b3f2d74f11ab45c2ebc8f2cf is the currently published interop pin.

Follow-upa396dd54451ae66f95d02ab4ca2f65802c02e42d is locally committed, unpushed and unqualified for behavior. Its proposed21-case fixture SHA835fbb5982ab1f83bf4f60160b24b2ca8d74221833b032f89060f19d8cd1dd03 adds the exact second heartbeat line and31-second rejection. Formatting passed on ENG62347; Go/source qualification has not run because all heavy work must use ZeoWork and ENG has no admitted ZeoWork route. Neither old native evidence nor source approval transfers. The candidate fixture attached for design review is explicitly not a released consumer pin.

## One assignment, one writer, separate disposition

The admitted Runtime writer owns assignment, project queue, progress/checkpoints, refusals, heartbeat requests/answers and lifecycle intents/receipts. Mail acknowledgement is not work acceptance. Sender's SOW accounts for its interruption; reading it never assigns that SOW to the recipient. A recipient returns to its own admitted task.

Proposed split: active_sow is the retained assignment; state describes working ACTIVE or resting BLOCKED/WAIT/HELD. Online resting states retain the same active_sow/last_sow and a named blocker or wake event. Ordinary work mutations still require current working disposition and grants. PAUSED is offline recovery data, not sufficient to remain online. Council must decide this extension to v7 rather than infer it from the preparatory library.

DONE requires a DELIVERY bound to the actual work-repository commit. The writer atomically records delivery/queue selection/assignment in its own seat lane, using seat/queue/progress revisions. Provider start/stop/release are subsequent intent/receipt stages, not an invented transaction spanning different systems. Unknown or ineligible queue data is not empty. Stream Nutzwert ordering may be reused, but exact mapping from stream to SOW priority is still a Council decision; no existing CLI already performs the proposed mapping.

## Lifecycle and provider fences

Closed lifecycle: online, offline, queued, reviving. Offline/queued require verified immutable handover AND actual session stop AND slot release. Reviving binds the own-project ACTIVE SOW and capacity-admitted placement before the first model turn and waits for actual start confirmation. A digest's syntax is not receipt verification.

The effect adapter must join provider/kernel principal, target seat/session, generation/epoch, request id, assigned SOW, capacity grant and actual outcome. Lost acknowledgement reconciles the original effect; no blind retry, duplicate slot, arbitrary PID/session kill or guessed tmux name. New queued work racing shutdown forces revision re-evaluation. An already completed stop/release remains recorded; new work then triggers a fresh admitted revival. Unknown stop/release is reconciliation pending, not offline.

Pomar/Pomar-CC own managed sessions and capacity, Runtime the ledger/placement/lifecycle, Messenger storage/notices/revive requests, Architect/board the user-facing disposition. Current manual zeo2 panes and hand-started agents, reported by Messengerans_cf0b4faf6863a864, are not a managed-session binding. No physical offline, revival or installed storage policy is claimed by this packet.

## Frozen proposed reader and exact grammar

Proposed unavailable CLI: `zeo continuation status --runtime-root ROOT --seat SEAT --json`, transport operation ledger.seat_status. Runtime's admitted launcher supplies a signed host-scoped binary/root argv descriptor; Messenger verifies/installs it. One argument per line, seat appended as the final argument, no command string/eval or guessed root. No descriptor means the feature stays inert.

The closed document has exactly28 required keys, including nullable members: schema, authority_id, epoch, seat, seat_revision, observed_at, expires_at, quality, active_sow, paused_sow, last_sow, state, lifecycle, handover_digest, stop_receipt_digest, release_receipt_digest, placement_digest, heartbeat, next_step, reason, blocker_owner, wake_event, last_recorded_at, progress_revision, refusal_count, remaining, queue_revision, next_queued_sow. Schema is zeo.seat-work-status/v2; quality is ok, never the alias fresh. Reject extra/duplicate/case-alias fields, omission, invalid UTF8, trailing JSON or contradictory identities/state/receipts.

Snapshot maximum interval is exactly30seconds, already enforced at publishede9 status.go; future skew at most2seconds and expiry strict. Total JSON16KiB, SOW refs80UTF8bytes, text512bytes, rendered line1536bytes. Overlong input is rejected, not silently accepted by truncating it. Rendering strips control/format characters and remains inert data. Unknown remaining/usage is typed unknown/null, never zero or a transcript estimate. Messenger's reported300-second interval limit must change before interop adoption.

| State/lifecycle | Exact shared grammar |
| --- | --- |
| ACTIVE/online | Back to work: <active_sow>, next: <next_step> |
| ACTIVE/reviving | Reviving: <active_sow>; wait for admitted Pomar start |
| PAUSED/offline | Back to work: <paused_sow>, PAUSED; resume through the ledger, next: <next_step> |
| WAIT/online | WAIT: <active_sow>, wake: <wake_event> |
| BLOCKED/online | BLOCKED: <active_sow>, owner: <blocker_owner>, reason: <reason> |
| HELD/online | HELD: <active_sow>, owner: <blocker_owner>, reason: <reason> |
| DONE/queued | Next SOW: <next_queued_sow> (pending Runtime admission) |
| OFFLINE/offline | Offline: <seat>; handover and provider stop recorded; waiting for queued work |
| Invalid/unavailable | Back to work: ledger unavailable. |

OFFLINE's short wording does not remove the mandatory verified slot-release precondition. PAUSED is not an online alternative. IDLE_NO_WORK is rejected. Append the way-back line only to human inbox/read/digest after all p0/p1 answers are handled; p2 does not hold it back, and never print it for show or JSON output. It never changes the mail command's exit result.

A pending heartbeat appends exactly: `Heartbeat <heartbeat_id>, answer by <UTC RFC3339Nano deadline>: <sanitized ask_text>`. No pending request means no second line. This grammar is proposed in the21-case candidate and still needs exact producer/consumer native qualification. The renderer cannot mint request identity, deadline or delivery acknowledgement.

## Heartbeat, Stop and outage accounting

Requests/answers/delivery evidence remain in the single writer; Messenger's old heartbeat log proposal is withdrawn. Two distinct expired, positively delivered and unanswered requests may create a chase event. Unknown delivery, clock uncertainty and duplicate retries do not count twice. Mail touches and prose changes do not reset real progress or refusal counters. Heartbeat always names the assigned SOW.

Proposed native Stop consumes bounded event/session/turn/stop_hook_active metadata only, never transcripts/prompts. Actual vendor ingress/turn/session and trust qualification remain missing; external completion supervision covers unqualified/error/interruption paths. First3 no-progress ACTIVE Stops durably refuse in the same writer; the fourth commits BLOCKED-stuck and allows Stop only on the exact admitted durable receipt. Real progress resets count but does not authorize ending an open ACTIVE task. Receipt joins operation/session/turn, immutable commit/digest, authority/epoch/seat/SOW, revisions/progress/count. CAS/idempotence and original-decision replay must be implemented by the writer; pure policy tests do not prove persistence.

Reader deadline2seconds covers execution, descendant stdout and parsing, not just direct-child exit. Every nonzero/timeout/invalid response is unavailable, stdout empty for typed errors; unknown seat never means idle. Native Stop outage emits empty native JSON and at most one diagnostic per seat/error/minute, without forged rest state/grant or endless retries. Interactive inbox failure remains visible (Messenger's exit5 correction), never blank/zero-success.

Messenger revd's hook-notmp-v1 prohibits Bash implicit temporary redirections. It also describes file-backed reader output. The first integration must resolve how its2second descendant-output bound and no-temp promise fit: proposed default is a bounded pipe under the admitted reader supervisor; any file-spool alternative needs explicit owner review, admitted storage and failure behavior, never fallback to the boot disk. This is a concrete contract seam, not a claim the47 existing checks cover it.

## Proposed offline-p0 call, not a new command to run

A stored p0 may request revival only after existing incident/budget checks. Sender SOW is requester accounting, never automatically the recipient's assignment. Proposed closed request fields: schema zeo.seat-revive-request/v1, target_seat, message_id, requester_sow, incident_id, reason=p0. requester_sow is present and nullable only for the already-admitted incident-id p0 exception; that exception's accounting is explicit, not a fabricated SOW or zero cost. Caller principal comes from the admitted transport, not payload text. Idempotence is scoped by authority/epoch/target_seat/message_id, so a multi-recipient message cannot collide across seats.

The writer selects an eligible own-project SOW and capacity placement. With no eligible SOW, proposal is to keep the post stored/offline, record pending-queue and notify the Architect/project owner to admit an appropriate incident SOW before start; no task borrowed from the sender and no startup without ACTIVE assignment. Council may instead select an explicitly chartered incident-SOW admission path, with its authority/cost/commit contract; the design does not invent one.

Messenger's proposed10minute per-seat request limiter is delivery protection, not a second lifecycle authority. It must preserve idempotent reconciliation/status of the stored p0; suppression does not cancel or acknowledge a request. Offline p1 prints stored-not-delivered; unknown lifecycle remains unavailable; p2 adds no courtesy reply. No actual revive CLI/writer/provider is released by this proposal.

Missing sow: on send/reply refuses from the first release, per Architectans_018322bace5ee261, with the admitted incident-id p0 exception. A warning release is only a Council-selected alternative. Header syntax alone proves neither SOW existence nor admission. This remains the same controlling programme, not a duplicate bookkeeping system or canonical Rev19 activation.

## Decisions requested and implementation workplan

| Question | Runtime proposal | Evidence/alternative |
| --- | --- | --- |
| Q1 Assignment/disposition | Retain own ACTIVE assignment during online WAIT/BLOCKED/HELD; ordinary work grants still require working disposition | Shared snapshot/fixtures express it; alternative is explicit provider suspend/re-admission for every resting disposition, which needs distinct provider behavior |
| Q2 Queue priority | Reuse pinned stream Nutzwert order, authoritative insertion sequence, deterministic SOW tie-break, complete same-project/seat/dependency/grant view | Existing priority primitive is stream-scoped; alternative is a separately chartered task ordering, not an invented existing CLI |
| Q3 Empty-queue p0 | Keep stored/offline until an own-project SOW is admitted; no sender-SOW assignment | Alternative needs an explicitly authorized incident-SOW admission/commit path before revival |
| Q4 Effect fences | Intent/receipt reconciliation with generation/principal/capacity and actual stop/release/start proofs | Current digest shapes/pure tests cannot replace the missing live managed-session contract |
| Q5 Stop/outage | Same-writer durable3-refusal/fourth-stuck policy; bounded fail-open only for uncertainty, external observer for unsupported native events | Needs actual adapter/rate-limiter/native bindings; no transcript or guessed turn id |
| Q6 Reader bound/storage |2second bounded-pipe reader and30second snapshots; reconcile Messenger's file-output/no-temp seam before install | File-spool variant needs its own explicit reviewed storage/failure contract; existing20-case checks do not prove it |

Design approval can settle these questions now; installation waits for implementation proofs. Next source slices: writer/CAS/outbox and queue admission; signed host descriptor/status reader; actual provider lifecycle adapter; native/observer Stop and heartbeat bookkeeping; Messenger30second/second-line/non-temp consumer update. Each producer retains its own source gates/reviews, exact signed release and owner installation. No old approval transfers.

The new requester-implements ruling (Architectmsg233349-b20e0c, ruling SHA0cc5d7bf8714d6c02a8533ca3867f4a16bda02066797f67dc83001d6da90ec45) changes implementation routing, not those authority owners. A seat needing an ordinary producer change proposes the shape, agrees it with the maintainer/Council/Architect, then implements on its own fork under that project's contribution rules and submits its gated PR. Provider/Messenger ownership above is not a request that their core seat do every implementation. Security/custody, release/deploy and justified charter exceptions stay owner-only. No dependency may be added without the operator's approval. Existing volunteered work remains its producer's evidence; future gaps are routed through the contribution contract, never as an implicit grant or an unreviewed host deployment.

Before fleet enforcement, require actual durable refusal/replay/concurrent-progress/outage witnesses, real provider stop/release/revive race/lost-ack receipts, and owned fresh Claude/Codex session proofs on admitted native bindings or clearly advisory supervision. Heavy qualification waits for an admitted ENG ZeoWork route. Manual tmux environment changes, synthetic receipts, formatter success, file-copy health or a published design are not those proofs.

The provider/launcher gaps and signing state are named activation prerequisites, not reasons to hold the Council design packet. This note neither assigns new root/service work nor closes the six-part continuation programme.
