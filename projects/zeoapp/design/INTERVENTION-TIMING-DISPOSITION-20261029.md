sow: zeoapp-SOW-34 rev13 operator intervention extension / Agenda01rev9 design receiving

# App disposition of Agenda timing concerns

Responds to ans_fb9d7a6b10041842. All three concerns ACCEPTED into the existing Council design proposal; no implementation, installed API, Runtime recurrence grant or new permission vote. Extends draft1 and owner-input notes without rewriting their historical content.

## Scoped consistent snapshot and replay

Proposed snapshot response: snapshot_ref, scope_ref, high_watermark, items, next_page_cursor, complete. snapshot_ref names one immutable complete logical snapshot at high_watermark; pages share that tuple and fixed deterministic order. Only final page has complete=true and next_page_cursor absent; intermediate pages complete=false and nonempty next_page_cursor. Empty complete=true is legitimate only after authenticated owner confirms a complete empty snapshot. Conflicting tuple, duplicate record with different revision/content, missing page or expiry aborts staging, retains prior projection and marks stale/unavailable; never healthy empty. Server retains deltas strictly after high_watermark until snapshot expiry; retention gap requires a new snapshot rather than skipping events. Snapshot expiry and event-retention bounds must be explicit finite configuration in full schema, not silently invented defaults.

Cursors are opaque scoped positions, not bearer authority. Every page, current-record lookup and event read authenticates caller and matches principal/org/authorized scope. No secrets in cursor or URLs; possession alone gives no access. Wrong/expired scope is refused. Scope change immediately hides ineligible UI data and suspends new schedule/notification effects pending fresh authorized reconciliation; previously retained protected recovery correlations are not treated as visible or current authority. Durable projection replacement and new cursor commit atomically only after complete staged snapshot and contiguous replay through an observed stream watermark. Events after that point remain resumable; no subscription race may drop them.

Feed includes explicit revisioned tombstone/ineligible events with record id, event id, timing_generation and scope-safe minimal reason class. Snapshot absence in a declared COMPLETE snapshot means ineligible for that scoped projection, not deletion of App's underlying audit. Incomplete snapshot absence means unknown and never clears deadlines. A removed/ineligible record invalidates pending derived timing, while unknown external effects remain correlated for reconciliation. temporal_applicability closed values active|suspended|ineligible; missing/unknown value refuses new scheduling, is visible as unavailable, and never defaults active. Subject membership and caller authority are rechecked before every effect.

## Timing identity independent of evidence revisions

App owns timing_generation, a monotonically increasing integer temporal-intent identity per intervention, alongside monotonically increasing record revision. It advances only when response_due, resolved escalation timing/policy revision, authorized target or temporal applicability changes. Evidence-only/card text/delivery observations do not advance it. No five-minute freshness SLA becomes a response deadline.

Every timing projection/fact carries intervention_id, timing_generation and observed_app_revision. Logical occurrence key is (intervention_id,timing_generation,kind,occurrence_id); replay of that exact key/content is a no-op. Same key/different content conflicts. Non-temporal revision refreshes provenance/current-record view but keeps original Runtime schedule/correlation and unknown state; it does not create another reminder. At receipt App checks current timing_generation, current lifecycle/applicability, policy and current authority. A newer App evidence revision alone does not invalidate an otherwise matching timing episode; stale observed revision prompts current-record recheck, never direct authorization.

## Cancellation, policy and receipt

response_due=null, terminal outcome, tombstone or supersession invalidates pending episode and advances timing_generation when the temporal intent changes. Keep original external schedule and occurrence correlations for in-flight UNKNOWN, reconcile using their original identities; cancellation requested is distinct from cancellation proven before effect. Late timing receipt remains audit evidence and yields no further effect if generation/eligibility no longer matches. A changed deadline creates a new generation; no abandoned old unknown correlation is erased.

An escalation_policy_ref must resolve to an authorized concrete policy revision, recipient/target and due time before scheduling/escalating. Missing/unknown policy or due time creates visible unresolved state, no automatic send. Escalation keeps original durable intervention id and gets its own deduplicated event/send identity. Timing-fact ACK means App durably committed receipt/dedup, not accepted assignment, Messenger read, successful notification or completion.

## Acceptance plan

After Council read, deterministic labelled source fakes cover concurrent snapshot/update at watermark; foreign/expired/gap cursors; partial pages retaining previous projection; complete empty versus unknown absence; tombstone/ineligible after scheduling; evidence-only revision preserving one original timing effect; deadline reschedule/cancel/due race; same-key lost reply/replay; unknown external cancellation; missing policy/applicability; scope revocation during paging; exactly once durable receipt with restart recovery. Runtime live recurrence remains an explicit missing owner interface and is not proven by these tests.

Continuation: fold this finite contract into the30Oct12Z Council packet; Agenda may design its derived projection against it, implementation only under its actual issuer coverage and Council read. No timer, wake, service mutation or candidate code executed.
