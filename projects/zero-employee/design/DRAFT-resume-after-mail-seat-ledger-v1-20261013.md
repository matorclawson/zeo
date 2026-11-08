---
design: resume-after-mail-seat-ledger-extension-v1
project: zero-employee
genre: design
created: 2026-10-13
updated: 2026-10-13
status: OPEN
---

QUESTION: Can Council approve this extension of the already-approved seat work ledger v7, with a shared resume projection, bounded native Stop adapters, queue advance and heartbeat accounting, while preserving the single writer and explicit activation dependencies?

APPROACHES:
- name: Native lifecycle hooks using the same Runtime ledger writer
  evidence: Current official Claude and OpenAI hook references provide synchronous Stop continuation; inspected Runtime77 has scoped ledger reads, not a global seat lifecycle read. Messenger's owner confirms its current hook-preserving upgrade and rollback path but no ledger reader.
  tradeoff: Lowest first-slice integration cost, shared state and counters. Actual ledger writer, provider binding, trusted install and fresh-session proof remain necessary; source fixtures alone protect no installed seat.
- name: Runtime turn-completion supervisor using that same writer
  evidence: Existing Codex wake delivers queued inputs and Runtime already owns endpoint/session bindings; event-based turn completion can schedule the next admitted turn. It does not itself veto an in-process native Stop.
  tradeoff: Covers harnesses without a qualified hook and catches failures outside Stop, but needs an adopted completion adapter and bounded scheduling. It cannot truthfully be called native Stop enforcement.

NOT DECIDING HERE: credential grants, authority failover, vendor trust bypasses, a second lifecycle ledger, schema-header activation, arbitrary next-command execution, or production deployment. This extends approved v7 at9a0f0a47/5437b599 and v2 requirement1e93dd4d; it does not replace them.

## Evidence and scope

Owners: Runtime zeo-rt#433, Messenger ZEOMESSENGER-SOW-24; Architect owns assignment/chase and App owns its view. Target joint Council packet 2026-10-14 14:00 UTC, qualified Claude source target12:00. Messenger owner input cdbba1f0b and ans_c149095329405477 is retained, not independently claimed deployed ledger coverage. Runtime source baseline77c719f4 on a stacked fork above readyPR250; existing consumed head stays immutable.

Requirementv1 hash4e6968f4 and replacementv2 hash1e93dd4d were independently matched. Existing Runtime internal/workledger records are SOW-scoped, sequence/content-addressed, and admitted; internal/service/work_ledger_read.go reads chain/since/rulings/lane/document under an endpoint/session binding. None is a global seat lifecycle status/Stop writer. Existing sessiontools.Stop performs session-cost/local Git advice and may read transcripts: it is not this proposed enforcement adapter and must not be reused for our no-transcript path. Canonical SOW authoring remains Rev17; proposed operational enums do not claim the org writer/header has advanced.

## Same-writer state and next step

Use the approved v7 seat-lane transition record in the same Runtime workledger. A checkpoint gains next_action with kind argv or manual, a bounded display string, and remaining typed value/unit/quality. Store argv as recovery data, never execute it because mail or a hook returned it. The admitted seat writes a checkpoint after real work or before pause/block/wait/hold; Runtime allocates revision, event id and timestamp. Mail attention/touch and cost records are separate from progress_revision and cannot reset a no-progress counter.

The seat record includes assigned project, active task, the ordered paused-task references with complete checkpoints, and pending queue. There is at most one ACTIVE admitted task. Last PAUSED means the latest eligible paused transition in the pinned seat chain, not file modification time; automatic resume excludes DONE, operator HELD, externally BLOCKED and event WAIT until their explicit resumption condition is satisfied. Reading another sender's sow never switches focus. An unavailable chain is not an idle seat.

Counter state, heartbeat requests/answers and task queue are records in that same writer/derived indexes, not independent host files. Local hook transport outbox contains only request/reply uncertainty and diagnostic rate-limit metadata. It cannot elect ACTIVE, record DONE or authorize a tool.

## One proposed read contract

Candidate CLI: zeo continuation status --runtime-root ROOT --seat SEAT --json. Candidate socket method: ledger.seat_status; both are NEW, unavailable in the installed binary. Runtime publishes a closed zeo.seat-work-status/v2 response (v2 includes requirementv2, not canonical doctrineRev). Fields: schema, authority_id, epoch, seat, seat_revision, observed_at, expires_at, quality, active_sow (nullable), paused_sow (nullable), last_sow (nullable), state, next_step, reason, blocker_owner, wake_event (nullable), last_recorded_at, progress_revision, refusal_count, remaining, queue_revision and next_queued_sow (nullable). Identity/ref fields are protocol identifiers; measurements are typed value/unit/quality objects. ACTIVE requires active_sow; PAUSED requires paused_sow; WAIT requires wake_event; BLOCKED requires reason and owner; HELD requires the pausing operator/Architect record; verified DONE binds delivery evidence. IDLE-no-work is encoded IDLE_NO_WORK and requires a checked empty queue. Unknown enum/schema/field or contradictory pointers refuses, never healthy empty success.

Read body maximum16KiB, next_step maximum512 UTF-8 bytes, reason/wake each512; full checkpoint retains v7's16KiB and body1MiB limits. Snapshot validity30seconds with bounded clock skew; stale/expired/ambiguous data is UNAVAILABLE for enforcement. Single shared call uses a total2second deadline, not a per-call timeout that can exceed the hook budget. No private transcript or prompt body is opened/logged. Seat/session are bound by admitted Runtime endpoint/provider and kernel peer, not a model string; ZMAIL_INSTANCE/tmux is a local convention used by Messenger, never cross-seat authorization.

Closed nonzero errors: ledger.continuation_unavailable, ledger.seat_unknown, ledger.binding_refused, ledger.snapshot_stale, ledger.schema_unsupported, ledger.invalid_response, ledger.conflict, ledger.ambiguous_ack. Status success emits exactly one JSON document, errors leave stdout empty. Proposed exits0 success,2 usage/invalid request,3 unknown/refused binding,4 unavailable/stale/ambiguous; freeze actual implementation before consumer build. Known registered seat with no assigned/paused work is a distinct IDLE_NO_WORK record, not unavailable or fabricated null success.

## Messenger line, SOW attribution and heartbeat

Messenger sanitizes control/format characters, caps the displayed next step at512 UTF-8 bytes on rune boundaries, and prints data only. ACTIVE uses Back to work: <active_sow>, next: <next_step>. Eligible PAUSED uses Back to work: <paused_sow>, next: <next_step> with PAUSED shown and a resume requirement. Verified DONE with an admitted queued successor shows Next SOW: <sow>. WAIT/BLOCKED/HELD show the retained task, reason/owner or wake event; they do not say ACTIVE. IDLE_NO_WORK says no SOW and ask Architect. Unavailable lookup prints ledger unavailable, with no invented task. Append only after no p0/p1 answer remains; p2 remains read-only. Proposed line grammar is data, not a scheduler grant.

Require sow: on send/reply, with exactly the approved p0 incident exception. Preserve v7 grammar/dated bootstrap/warn-to-hard rollout and distinguish syntactic presence from Runtime existence/admission; no message-body claim becomes authority. Interruption/touch allocation uses sender's Kostenträger with claimed provenance until verified; replying does not make it the receiver's ACTIVE work. Unknown usage remains unknown, not zero or a transcript estimate.

Heartbeat request binds heartbeat_id, seat/task, epoch/seat revision, last_recorded_at and deadline. Text asks state (PROGRESS/DONE/BLOCKED/WAIT/HELD), work since that record, next step and Restaufwand. PROGRESS is a report kind that leaves operational ACTIVE; an answer is a checkpoint record joined to heartbeat_id, not a courtesy reply and not proof merely from delivery. Two distinct expired unanswered requests produce a measured chase finding; duplicate delivery/retries do not count twice. Architect's consumer owns chase and assignments. Outage or unknown delivery/clock is named, not silently counted as two missed answers.

## Stop contract and loop guard

Synchronous adapter receives bounded vendor JSON, ignores transcript_path/last-message/prompt text, and validates the admitted provider/session/turn binding. Claude has no documented turn_id: UserPromptSubmit/Runtime ingress needs an admitted begin-turn receipt tied to provider session; never invent it from a transcript offset. Codex provides turn_id, still checked against its admitted session. Each real Stop invocation mints a request id, retained across retries of that invocation; request replay returns the original decision. Concurrent callbacks share the writer's CAS sequence.

Native output on rejection is one JSON document with decision block and a bounded reason containing the back-to-work line; allow is an empty JSON object. Progress resets the no-progress guard but ACTIVE still must continue or record a valid resting state. A mail touch/empty inbox/changed prose does not count as work. A recorded DONE/BLOCKED/WAIT/HELD/IDLE_NO_WORK allows stopping. PAUSED with eligible work requests resume through the writer, never runs arbitrary argv.

First three consecutive no-progress ACTIVE Stop requests each atomically record a refusal and return block. On the next request the SAME writer records BLOCKED-stuck with task, original progress revision, reason and Runtime guard owner, then allows stop only on its durable receipt. Another progress/focus/epoch change wins by CAS and invalidates the stale stuck operation. No auto-close or DONE. Retries do not double count and stop_hook_active does not itself bypass the three-refusal policy. Count persists across mail turns and reconnects at the same focus/progress; mail cannot reset it.

Missing mailbox/ledger, unsupported schema or unknown commit ack follows the explicitly requested outage exception: bounded log at most once per minute per seat/error, exit0 with empty JSON. Queue only an uncertainty diagnostic and schedule bounded reconciliation/Architect chase when connectivity returns; do not call that a successfully recorded resting state. Local fail-open never authorizes ordinary mutations; v7 mutation gates still deny absent admission. This exception is explicit so the rest-state-only policy is not overstated.

## DONE and automatic project queue advance

Use existing corpus.PriorityWithEstimator ranking policy, not a second score. Source77 analytics.go ranks STREAMS by existing Nutzwert, not individual SOWs; snapshot source/default-branch commit/time/policy and complete ranked stream order. Proposed SOW queue uses that stream order, then authoritative queue insertion sequence within each stream (deterministic ref tie-break only for equal admission sequence). Restrict candidates to same seat/project, current scope grants, required dependencies and known complete checkpoints; no invented work. This mapping is an explicit Council decision, not claimed current CLI behavior. Estimated token terms in the current policy are marked claimed estimates, never measured controlling costs.

Verified DONE and selecting/starting the first eligible queued SOW commit in ONE seat-lane transaction under expected seat/queue/progress revision. Revalidate delivery according to v7, current owner/project/priority snapshot and membership under the checkout lock. Lost ack reconciles original operation and never replays delivered work. Genuine empty admitted queue records IDLE_NO_WORK with Architect assignment owner. Nonempty but ineligible/unreadable queue records BLOCKED with dependency/owner or unavailable; it is not empty. Completing a local report or PR review alone never triggers operational DONE or auto-advance.

## Codex, install and first slice

Current official [OpenAI Hooks](https://learn.chatgpt.com/docs/hooks#stop) documents synchronous Stop JSON continuation and turn_id; non-managed definitions need exact trust, changed definitions are skipped pending review. Local installed codex-cli0.160.0 is observed, not a real hook qualification. [Claude Hooks](https://code.claude.com/docs/en/hooks#stop) documents Stop block/reason and stop_hook_active; Stop does not cover interrupts/API failure. Use the native Codex adapter where qualified; otherwise existing codex-wake carries the line as advisory delivery and the Runtime completion supervisor is separately admitted. Never claim Claude-only enforcement covers Codex; no hook-trust bypass, Goal creation or vendor change from this note.

Messenger's currently owner-supported zmsg upgrade --install/--rollback preserves/repins existing Stop entries, backs up settings, refuses malformed/symlink settings and restores previous build. PR37 A/B installer remains unmerged; do not treat it as installed. New exact Runtime hook artifact must be signed/released, pinned in the Messenger producer release, reviewed with its setting delta, and positively exercised in an owned fresh Claude session before fleet claims. Rollback restores all prior pins/entries. No parallel reordering/removal of wake/notify, current provider custody or live session kill. Runtime source preparation is ENG-only; actual production hooks are not installed by the development seat.

First source slice now: shared closed projection/decision/renderer with fake admitted authority tests and explicit missing-authority refusal/fail-open; Messenger line tests against the same pinned fixture. That is preparatory source, not deployed enforcement. First installed Claude slice depends on the approved v7 single-writer seat lifecycle read/guard, begin-turn/provider bindings, exact install/release and actual negative Stop proof. This dependency is presently missing in both repositories. The proposed source cannot quietly replace it with user-editable local SOW files.

Fixtures: return to own ACTIVE after foreign mail; last PAUSED vs HELD/WAIT; no active known idle vs unknown seat/outage; controls/UTF-8 bounds/unknown fields; ACTIVE with real progress still requires resting state; three blocks then one durable stuck transition; duplicate Stop/concurrency/CAS-progress race; outage no fabricated state/rate limit; verified DONE+same-project queue atomicity and lost ack; nonempty ineligible queue; heartbeat duplicate/unanswered/late answers; exact Claude/Codex JSON stdout and trust/pin rollback. A qualified fake is not live admission. Each producer release/source PR retains its own gate and voices.

## Review questions

Council: approve stream-rank-to-SOW queue mapping; progress resets the guard but is not a standalone terminal permission; explicit infrastructure fail-open without forged ledger state; first deployment dependency on the same writer and admitted bindings. Messenger: confirm proposed schema/line/rest-state/error/heartbeat integration and pin transport. Shared draft contribution is proposed until both owners review exact bytes. Joint packet due Oct14 14:00; no schema adoption or live enforcement implied.
