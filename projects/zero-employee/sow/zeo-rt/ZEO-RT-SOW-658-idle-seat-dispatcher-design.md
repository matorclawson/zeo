---
sow: zeo-rt
project: zero-employee
n: 658
rev: 1
supersedes: 657
schema_rev: 17
created: 2026-10-16
updated: 2026-10-16
requested_by: "Operator via Architect msg-architect-20261016T120726Z-27dc26"
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt-clean-corrected-20261012
last_host: matormini
last_head_sow_repo: ce556a1c0
last_head_work_repo: ce556a1c0
status: HELD
lifecycle: RECON
done_when: "File the existing-observer idle dispatcher design and close exact Council review with explicit provider prerequisites"
restaufwand: 1
restaufwand_unit: bounded_design_review_steps
next_three_acts:
  - "Obtain exact Council review of this design and resolve amendments"
  - "Resume SOW656 content-free activity integration when the owner API is installed"
  - "Implement reviewed dispatcher through a separate code delivery after activity view, before r5 callbacks"
---

# Extend the existing observer with idle-seat work dispatch

Created: 2026-10-16 · Last-updated: 2026-10-16 · Status: HELD on requested Council design review and the preceding activity-view delivery.

sow: zeo-rt#658, parent observer zeo-rt#656 and seat work ledger zeo-rt#358. This is the operator-requested design, not a deployed scheduler. Requirement answered ans_12dc8f4ef93f3cb3. SOW654 remains delivered; 656 content-free view is blocked on its installed metadata producer, and r5 remains later in the queue. Number658 appends the record chain; it does not close or replace the unfinished scopes of 656/657. No runtime delivery is claimed by filing a design.

All decisions filed: yes.

## Ground and scope

At Runtime source3c94130e, internal/seatobserver/engine.go runs the one five-to-ten-minute observation pass, derives inputs, commits ObserveSeats, then delivers durable notification intents. internal/survey/seat_store.go already owns append-only progress, observation, event, contradiction, notification outbox and receipt tables in the adopted shared survey SQLite. Reuse those paths and the existing caller. Do not create another observer, database, wake service or raw transcript reader. internal/workledger/query.go reads committed SOW chains but is not an installed per-seat queue/focus projection; #358 owns that missing contract. The first operational outside-in view at e5f29592 is PARTIAL: commit time, PR events and tmux window_activity do not prove either tool inactivity or per-pane output silence.

The frozen Messenger activity/v1 last-SENT API is also not a tool/output inactivity feed, unread-mail count, queue authority or wake actuator. It improves the activity view but alone cannot authorize this dispatcher. Missing installed sources produce named gaps and zero dispatch; they do not become IDLE. Manual Architect dispatch continues until actual provider bindings, exact source qualification and adoption are complete.

## One ordered work queue per seat

The seat declares an append-only revision through the existing admitted work-ledger authority: registered seat, queue generation/digest, zero-or-one ACTIVE SOW, ordered unique QUEUED SOW references and one standing BACKLOG SOW, plus each task's bounded next step and explicit workability/blocked reason. Bind all references to admitted records and distinguish declared proposal from admitted queue. An observer cannot promote repository filenames, message SOW hints or activity proxies into an admitted queue.

Backlog is standing ongoing work maintained by its seat; no fabricated infinite task generator. A missing, closed or unusable backlog emits one deduplicated gap to Architect, never asks the operator. New/mismatched seat identity, multiple ACTIVE entries, duplicate SOWs, nonexistent/terminal references, malformed or stale revision refuse queue selection. Seat additions/removals and backlog revisions carry a new generation. Runtime can deliver the selected next step and record its intent; authoritative ACTIVE transition/receipt uses the same ledger policy and must not silently create two ACTIVE SOWs. This design requests the #358 queue/read/assignment interface; it does not pretend the interface is installed.

## Exact idle predicate and selection

Every existing observer pass evaluates registered non-operator seats. Dispatch eligibility requires all of: a currently alive exact seat/session instance; fresh complete content-free tool and output observations covering the entire preceding ten minutes; neither tool nor output event within that interval; and an owner-supported fresh unread p0/p1 count of zero. A changed/restarted session begins a new instance and must establish coverage again. Unknown, partial, stale, future or clock-rollback timestamps fail closed with reason; a process existing or a lack of last-SENT mail is insufficient. Use observed event generation and monotonic elapsed time within one instance where available; a wall-clock jump cannot shorten the idle window.

Choose the ACTIVE SOW if its admitted record explicitly remains workable. If it is done or explicitly blocked/unworkable, choose the first admitted workable QUEUED item in declared order; otherwise select the standing BACKLOG. Do not infer an unworkable ACTIVE from silence, an empty inbox, an open PR or waiting for a review. A still-valid pending review does not by itself disable independent next steps. When no admitted choice exists, record no-choice and flag Architect. No operator prompt.

## Durable dispatch and two independent receipts

In the existing SQLite observation transaction, create a dispatch intent containing dispatch id, seat and session instance, selected SOW and next-step digest, queue generation, activity generation, unread-mail reading, fixed reason, observed time and cost attribution. Add additive schema migration under the normal reviewed migration contract; never migrate implicitly in an observation or roll back an accepted live store. Extend the existing append-only event/outbox/receipt mechanism with a distinct dispatch kind and per-seat dispatch history. zeo seats projects last selection, reason, time and mail/front-door receipt states without exposing message or transcript contents.

A short transaction serializes concurrent passes and restart replay before any side effect. Persist pending intent before delivery. The intent reserves the seat even when a response is lost; no new id is minted because an ACK is absent. Before its first send, re-read/validate the queue, instance, tool/output generation and unread p0/p1 reading through owner interfaces. Cancel an obsolete unsent intent explicitly. Races after the reading are disclosed; the supported front door must compare the expected live instance/generation and refuse stale delivery, rather than force a running seat. Mail remains a queued next-step instruction, never permission to interrupt a current tool.

Deliver exactly one zmsg with first-line sow: and the bounded next step through an independently authorized service sender, with a stable --id derived from the durable dispatch id. No borrowing the zeo-rt or another human seat identity. The existing installed send --id contract provides same-body retry; conflicts refuse. STORED proves message storage only, not read/accepted or work started. Then one supported zeo front-door nudge for the same dispatch id; its actual supported command, identity ACL, expected-instance checks and idempotent receipt must be supplied by the front-door owner. Do not use tmux send-keys, Terminal keystrokes or raw process signals from another seat. If that endpoint is unavailable or cannot dedupe an uncertain response, activation is blocked; do not advertise at-most-once wake behavior without it.

Record mail and front-door receipts separately and resume only the missing side after a crash. If a call outcome is unknown, retain the pending operation and retry only the identical id/content where the receiving contract proves that safe. A mail receipt never stands for a nudge receipt, task acceptance or actual tool activity. No paid model/tool execution is caused by assignment alone.

## Suppression, bounds and privacy

Never create a second dispatch to the same seat within thirty minutes of the prior intent unless independently observed new tool/output activity occurred in between; the seat must then complete a fresh ten-minute idle interval. Pending or uncertain intents suppress replacements even after thirty minutes until reconciled. No cooldown reset merely from reading mail, own dispatch, a PR timestamp or a dispatcher-generated output event. Exclude dispatcher wake/echo events from work activity and preserve their provenance. At the boundary thirty minutes permits a new dispatch only if all current gates still pass. Repeated unchanged lack of backlog is one gap episode, not a mail loop.

Existing 256-seat/64KiB source bounds, five-to-ten-minute pass interval, closed metadata schemas, 800-pending pause/1000 transaction limit and 10000 unread-history bound remain in force. Dispatch intents count toward the same outbox budget. Do not silently delete accepted dispatch history or receipts to free space; pause with a named gap and use reviewed archival/index policy. Read only identities, timestamps, event kinds, SOW references, unread priority counts, declared next steps and typed receipts. No pane/transcript/message body scans for activity, no credential or provider traffic, no studio operation.

## Acceptance before runtime delivery

Required independent behavioral coverage: nine-versus-ten-minute boundary; tool-only/output-only activity; unread p0 and p1 veto; stale/partial/future coverage; restart and session replacement; operator exclusion; ACTIVE/QUEUED/BACKLOG order; done/blocked/missing/multiple ACTIVE; bad backlog gap dedupe; concurrent passes; exact thirty-minute boundary and fresh-activity exception; unchanged mail/echo not resetting suppression; cancellation before first send; mail-only/front-door-only failure; lost ACK, body conflict and restart replay with one durable mail and one idempotent nudge; rollback of an over-budget transaction; bounded history refusal and no transcript access. Actual isolated native integration must use the existing shared store and real supported endpoint contracts, followed by an approved operational proof. Doubles alone are not delivery.

Council asks: confirm/amend the queue authority and workability rules, strict idle predicate and source gaps, two-receipt crash protocol and thirty-minute suppression. Owner-bound interfaces required before implementation/adoption: #358 queue/admitted focus, actual tool/output coverage, Messenger unread p0/p1 counts and service sender, and supported zeo front door. No additional observer or live activation is requested here. Remaining design effort one exact review/amendment step; implementation effort is not counted as delivered design.
