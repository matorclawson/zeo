# Runtime/Messenger next-source seam, v1

Created/updated: 2026-10-09. Status: DESIGN; source review, not implemented or qualified.
Source: zero-employee@fde3836f1e8340d8c7bd5b835a25f3b12505a915, proven ancestor of fetched origin/main1d7e8e1cb759070f8a6e4b28175cff917d9cc0f1. Their trees are identical by git diff; no fresh merged-main gate is inferred.

## Concrete transaction seam

`internal/relay/log.go:121` takes principal.lock, then the exact post lock. `Post/postLocked` validates sender retirement/binding, recipient activity, reply project inheritance and stable retry identity before storing the logical post and completing each inbox entry. `Acknowledge:391` and `Answer:431` take the same global/post/inbox ordering and current-generation fence. Answer derives a stable reply ID, stores the reply before its entry transition and finishes that transition on retry. `Import:509` keys source-qualified identity; `LogStatus:536` includes original timestamps and carried work. Preserve these as one complete communication transaction, not independent copied verbs.

The current `Fence.Verify` signature takes `relay.Store`; it cannot become a public Messenger port unchanged. Use an operation-scoped Runtime adapter supplying current caller identity/generation verification and explicit address state. It must be evaluated while the compatible communication transaction holds its lock, with caller-observed generation, not latest-generation substitution. Tokens stay in the existing Runtime verifier; no export/store clone is needed. An unbound cooperative bootstrap address remains explicitly distinct from actor-bound authority.

`store.go:90` pins directories using openat/O_NOFOLLOW; reads are bounded and owned regular files; writes and cross-process flock operations at180/215 and principal.lock at243 are shared with existing callers. A package extraction must preserve the actual directory layout, descriptor-root validation, atomic durable writes, limits and cross-process lock files. A source move creates neither a second writer implementation nor another live store. Keep Runtime retirement callbacks and provider effects outside Messenger IO.

Runtime retains `BindEndpoint`, endpoint generation/lease/restart decisions and `ReconcileRecorder`. A communication projection/carry-forward primitive needs an explicit Runtime-approved current generation and disposition and the same transaction lock; it does not seat or increment an actor. Recovery DONE means consistent durable work assignment, not completed business obligations. Keep incomplete reconciliation blocking sends; resume original IDs, not uncertain provider injection.

`MarkDeliveryOverdue` preserves first timestamps for the same generation under the same lock/fence and does not change ack/answer state. Move its communication observation storage only with that invariant; deadline/silence diagnosis and recovery authority stay Runtime. `service.queueMessageDelivery`, `verifyMessageCommand`, lifecycle command admission and normal supervisor recovery remain Runtime.

## Required behavioural preservation

Move or adapt existing tests together: post fan-out/idempotent conflict; crash between stored post and inbox; explicit current-fenced repeatable ack; exactly-one answer and crash between reply post and entry; source-qualified import; project inheritance/refusal; stale bound process refusal; original overdue timestamp after reopen. Keep Runtime adapter interoperation tests for replacement carry-forward, faulted holder preservation, two replacements/one current holder, lost reconciliation notification, unfinished business permitting downstream requests after recovery, socket delivery/ack/answer, silence and predecessor fencing, interrupted lifecycle admission and dispatch/ack/restart ordering. Add cross-process mixed-caller lock/crash tests at the real shared IO seam, not a new in-memory transaction model.

These tests are required for the changed extraction head. Existing SOW73 and SOW76 receipts remain historical and do not qualify future commits. Heavy verification uses verified ENG-UK ordinary shared lock/admission, two workers and2GiB; no new job has started in this review.

## Independent App read-only prerequisite

App reply ans_5abb8e871b86f4f0 corrects sequencing: a bounded typed read-only catalog/body slice must not wait globally for the full post/ack/answer migration. The Messenger owner must adopt principal/scope plus stable dataset generation; exact record_ref/version/body digest and immutable body bytes; organization/project/stream and declared kind/chain/status with unknown preserved. First fixture set: final-page/cursor refusal, scope denial and body-digest mismatch before installing into existing SQLite. Withdrawal/gap/offline semantics are required before shipping resumable delta. No Runtime effect transaction, new store or original-operation repost is needed by this read-only slice.

## Wake adapter boundary

Existing Messenger Codex queue wake is owner-reported live. Do not install a competing watcher or rebind sessions. Runtime must validate an exact canonical endpoint/current generation and owned execution target before dispatching one stable wake command. Test wrong thread, stale generation, predecessor still authoritative, duplicate request and interruption around command/lifecycle admission. Existing development-native wake is a separately bounded Pomar original operation; its durable dispatch marker requires GET reconciliation and cannot be repurposed into generic uncertain POST retry.

Owner coordination for package reservation/current Messenger head and Pomar-CC receipt schema is requested by zmsg. Pending replies are unknown, not adopted contracts. No live writer cutover, store copy, coordinator restart, actor admission or credentials access is part of this source plan.
