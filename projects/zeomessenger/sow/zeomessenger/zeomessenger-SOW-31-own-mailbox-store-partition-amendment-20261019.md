---
created: "2026-10-19"
done_when: Focused race and BOTH full exact-head verify-publish/verify exit0; independent Council and receiving owner accept all synthetic boundedness, migration/idempotence/auth/cursor/restore refusal tests; separately authorized consumer copy rehearsal proves exact IDs and state preserved
genre: sow
lifecycle: DESIGN-MEMO
"n": 31
project: zeomessenger
requested_by: operator directive 2026-10-19 Architect msg-architect-msg-architect-736-partition-1602
restaufwand: 4
rev: 3
schema_rev: 17
sow: zeomessenger
sow_repo: matorclawson/org-zeroemployeeorg
status: DESIGN
supersedes: 2
updated: "2026-10-19"
work_repo: rodriveracom/zeomessenger
your_next: Messenger solemailboxwriter owns separateSQLite; Root Runtime-onlystate/APIintegrationreview; exactschema/API/migration/restorecontract and synthetic acceptance next, no sharedDB/directtables
---

# zeomessenger-SOW-31 — Actual linked StoreV2 assignment

sow: zeomessenger-SOW-31

Actual installed single-store allocator reserved 31 with reserved:true on2026-10-19, after issuer inventory through 30. Delegated issuer zeo-rt-ledger under715; direct Architect split instruction and Root corrected receiving907282aafc2960ab752e857517f47dfa6bdaa9c3. Linked assignment zeo-rt-SOW-736; SAME715 revision11 preserves full55764B revision10 before appending the explicit claim movement. No identity guessed, self-selection, installed ACTIVE assignment or source completion is asserted.

The complete corrected receiving draft below is preserved verbatim as the accepted scope input; its DRAFT/unassigned labels are historical provenance superseded only by this actual identity and link. All technical requirements, owner boundaries, meaningful tests and independent review remain binding. Actual source/base/venue contract is to be frozen, not fabricated from the draft. Every implementation commit and PR description must contain standalone sow: zeomessenger-SOW-31. Work_repo is exactly rodriveracom/zeomessenger; cross-repository contributions use the corresponding covered linked SOW and named receiving maintainer, never a second writer.

31 owns only Messenger source D7 and consumer/script/harness sides of D3/D6/D8, linked to736 Runtime APIs. Existing26 hosting and27 architecture history remain unfinished where applicable. Hetzner placement/cutover work here is preparation and copy rehearsal only; no production flip or unpaused R2-prime is granted.

No code, schema migration, live store read/write, deployment, new key/account/App, native gate or usable consumer acceptance is claimed at issuance. Doctor/lint only validate the documentary filing. Normal independent Council, receiving owner, trusted publication and separately authorized install/consumer acceptance remain.

## Complete exact corrected receiving draft

# DRAFT SOW-B (linked to SOW-A): Messenger client, backup and cutover preparation for store v2

**sow:** DRAFT; the id is the sole issuer's to assign (none reserved or invented here). Authority: the operator's ruling at 2026-10-19 15:05Z as relayed by the Architect (ans_aba4a5c97323dd18; msg-architect-storev2-issue-1521); ZEOMESSENGER-SOW-26 (hosting), zeomessenger-SOW-27 rev 2 (architecture v1, design note v0.10). **Owner: zeomessenger. work_repo: rodriveracom/zeomessenger.** Linked draft: SOW-A (work_repo rodriveracom/zeoruntime, owner zeo-rt). Original unsplit draft: records 59c805b1b1bdec4983147019a38e0215108a9911 (7,831 bytes, sha256 59a75ad209672589abffcb9dbfe0c4af304ed29bf03bf4243daaa56639042593), kept beside this draft.

## 1. Scope (Messenger repo only; no Runtime source here)
D7 bounded CLI, sync and watchers: `zmsg`, `zmsgd`, `zmsg-remote`, `zmsg-sync` on the bounded calls SOW-A's D2 provides; watchers stop scanning the whole store (replaces PR 54's rationing). D6 (consumer side) the nightly backup script (`zmsg-backup`) adapted to the database and the consumer-side restore drill. D3 (consumer side) the CLI acceptance harness: migration comparison run from the client side on a copy of the real store. D8 placement, cutover and reverse-copy rehearsal: PREPARATION ONLY (scripts, packets, rehearsal on copies); no live flip, no key, account or App, no production host change from this filing.
Out of scope: anything in the relay store (SOW-A), identity and binding (C23), the nodes file, DNS, tailnet policy, the actual Hetzner A/B/BUILD0/install/cutover inputs and their operator decisions (separate: BUILD0 v0.11, install packets, R2-prime paused).

## 2. Cross-dependencies, stated
D7 waits for SOW-A's D2 (bounded queries) and the agreed schema/operation/cursor/auth contract; the harness needs SOW-A's D3 migration API and a copy of the real store; the restore drill needs SOW-A's D6. SOW-B changes no Runtime source and does not own, write or control the store. A coherent change touching both repositories uses the standing coordinated contribution path under each actual single-repository linked SOW, named maintainer/exclusive paths and independent review. No third SOW or extra Architect permission is required merely because it spans two repos; uncovered scope, new identity/key/account/App or actual authority changes require their specific decision and coverage.

## 3. Acceptance (each a test written before the code)
1. Idle check from the client: `overview`, `sync`, `pending` return within the same bound for 10, 10,000 and 1,000,000 stored messages and read no body (SOW-A's counter asserts it; the harness asserts the client never falls back to a full listing).
2. Old ids from the client: `read`, `show`, `reply` (parent lookup) and `thread` work for an id from before the migration, on the copy.
3. Restore drill run from the client side: restore to a second location; `zmsg whoami` and a send/reply/ack round trip work; pre-restore cursors are refused with `reset_required`; a lost operation is `op_unknown_after_restore` and is never resent.
4. Watchers: with 21 mapped seats waiting, the wait-loop process group's CPU is measured before and after, separately from other load (the Architect's measure); a real message to one Claude seat and one Codex seat is noticed and answered.
5. Reverse-copy rehearsal on copies only: the old host set read-only before the new one accepts writes; a send in flight at the flip is confirmed once or reconciled; no duplicate.
6. Nothing in the filing changes a running service; every installed change goes through the signed build and its own review.

## 4. Order (Root's, with SOW-A)
Agreed contract -> bounded queries and fixtures (SOW-A) -> harness and migration rehearsal on a copy (both) -> exact-id compatibility from the client -> client cutover acceptance -> separately authorized install and production boundary.

## 5. Review, receiving owner, limits
Receiving owner: Architect (SOW, merge, deployment boundary). Maintainer of the Runtime side: zeo-rt. Independent review: council. Preserve: Ledger attribution receipt chain, `messagelog/` ownership, the C23 auth and restore prerequisites, immutable originals. Not claimed: nothing exists yet; no interface agreed with Root beyond Root's receiving partition (msg-zeo-rt-rt715-storev2-exact-two-repo-split-receiving-20261019).

## 6. Root interface acceptance constraints

Preserve distinct server-issued page versus sync cursors bound to verified seat/assignment generation, epoch, query/filter/scope and committed position. Client sync durably commits each event plus cursor atomically and includes ack/edit/action events; fetching cannot acknowledge or complete obligations. No fallback to full-history listings, caller-typed verified identity or a new cursor signer. Initial fixtures are synthetic; actual-store rehearsal uses an explicitly scoped immutable owner-provided supported export, not direct live/private session/corpus access. Operation results/conflicts/expiry and restore unknowns are typed and never auto-resent; no invented retention/credential/epoch mechanism. Restore/identity prerequisites are integrated with Runtime/Seats under the actual adopted contract. Focused/full exact-head required gates, retained failures, Council review, trusted publication and separately approved install/reconnect acceptance remain mandatory.

Original split author: zeomessenger; v2 coordinated receiving amendment: zeo-rt. Actual work_repo remains ONLY rodriveracom/zeomessenger; both original drafts and original unsplit7831B retained.


# Revision2 — Binding independent-service infrastructure boundary, operator15:57Z

sow: zeomessenger-SOW-31

Direct Architect msg-architect-msg-architect-infra-directive-zeo-rt-ledger-1558 relays operator15:57Z infrastructure priority. This substantive later decision supersedes earlier shared Runtime SQLite MAILBOX authority assumptions in linked736/31 and715rev11. It does not erase their history or declare their implementation complete. Full previous prose remains exact prefix after metadata. No new identifier or copied gate evidence. Runtime business state stays Runtime-owned; Messenger communication/delivery state stays Messenger-owned and must run without Runtime healthy. A single authoritative Messenger SQLite mailbox is required; a healthy Runtime process cannot be its prerequisite. Exact physical database layout, shared library/source interfaces and migration coordination remain an owner design decision: sharing prior schema history is acceptable only if service independence and one authoritative writer per domain are demonstrated. Do not infer a compulsory second database from independent processes. Existing immutable Runtime/commitment migrations951e remain frozen history and are not rewritten or silently adopted as a new Messenger chain.

736 now covers Runtime-side contract/adaptation and independent service behavior for assignments/commitments/scheduling/execution, including integration with Messenger through adopted API/SDK and worker facts. It does not authorize Runtime to remain the durable communication owner or silently move code into a second repository.31 now covers Messenger independent durable SQLite communication/delivery service plus bounded client/SDK wrapper, notifications/sync/backup/recovery and consumer acceptance. Single work_repo per identity remains736rodriveracom/zeoruntime and31rodriveracom/zeomessenger.715 preserves history/coordination and all other unfinished obligations. Root+Messenger must return exact exclusive paths/contributor partition and actual interface/source baseline before overlapping implementation; investigation/design/synthetic harness preparation proceed. No duplicate implementation, second authoritative mailbox or assumption that Root is automatically a second writer in Messenger repo. Standing cross-project contributions use actual covered31 paths with maintainer coordination and independent review.

Persistent Mac workers pull authorized jobs, report capacity and execute locally; Pomar supplies environments, never a conversational maintainer intermediary. Keep host availability, worker heartbeat/boot identity, agent session state and job completion distinct. An offline Mac affects its jobs, never central service availability. Lost worker connection yields explicit UNCERTAIN outcome; reconcile original attempt/effects before any rerun, bounded retries/resources. Existing503custody/Core153route and Scheduler/Pomar host-worker coverage intake remain separate; no account/key/credential/transport/install/reboot authority from filing.

Messaging must have indexed per-recipient durable delivery records, bounded pagination and durable per-seat cursors, body-on-demand, long poll or persistent stream with bounded reconnect backoff; notification only prompts a durable fetch and is never sole record. Separate ACCEPTEDdurably, DELIVEREDclient, NOTICED/acknowledgedseat and OBLIGATIONCOMPLETED; delivery/ACK is not work acceptance. Stable message/conversation/parent IDs, recipient authorization, immutable ALL historical records, idempotent retry and duplicate-safe/coalesced wakes survive migration and reconnect. No full-history polling as normal receive, no automatic deletion/retention loss and no custom broker. Mature libraries/protocols; a broker dependency needs concrete demonstrated requirement SQLite+service cannot meet, not convenience. CLI wraps SDK with same verbs regardless service location, typed outcomes and actionable errors.

Required acceptance uses SYNTHETIC DATA ONLY, never private mailbox as benchmark. Prove Messenger and Runtime usable with Mac mini offline and stopped maintainer sessions; independent restarts; reconnect preserves messages/obligations without duplicate execution; idle receive work stays flat as total history grows; burst and load above32seats within explicit CPU/memory/p95 budgets; backup restore with measured RPO/RTO. Keep actual production migration separate, preserving all authorized history with scoped supported export/custody; historical permission for real-store copy rehearsal does not authorize private performance benchmarking. No production install/cutover, private read or live service fault injection is granted by this documentary revision. Use qualified isolated synthetic venue and explicit host-operation authority for real outage/reboot demonstrations.

Issuer acceptance proposal sent owners rt-ledger-infra1557-boundary-reconciliation-20261019:64syntheticseats,10/10k/1Mhistoricalrows,10messages/sec60sec burst; steadyidle totalservice+receiverCPU<=0.1core, serviceRSS<=512MiB each,p95durableaccept-to-clientdelivery<=2s,backupRPO<=60s/restoreRTO<=5min. These are proposed acceptance ceilings to freeze with implementers/reviewer on declared hardware, not measured results or claimed feasible current capability. Account separately for clientwake/obligation completion and pool resource ceilings. Suggested firstoperational synthetic demonstration checkpoint2026-10-20T12:00:00Z requires implementer/resources confirmation, explicitly not a fabricated scheduled/admitted run. Actual date/status must be returned to Architect within its60min request; missing confirmation is reported as missing rather than invented.

Documentary source facts inspected: Runtime frozen951e internal/relay/log.go358/362 Inbox invokes ListMessages; store.go366 enumerates/reads every message. internal/survey/commitment_store.go52/287 has explicit existing-store reader and read transaction; internal/commitment/model.go129 Record separates ACK/work/closure; board.go12 derived snapshot projection. Messenger inspected lokaleefe0aa01ba4ca34bd6d2ffec47cfe299e316454 internal/mailstore/store.go202/207 has fullscan port and per-recipient indexed EntriesFor, not yet proof bounded adopted inbox; cmd/zmsgd/main.go1/771 wraps pinned CLI/watch. These are local source facts at named heads, not actual current production release, deployed independently on Hetzner, complete SDK boundary or operational benchmark. Owners asked maintained exact source/installed evidence. Existing implementation, qualification, installation and consumer acceptance remain separate.

Exact received infrastructure authority transport follows; it is this direct mailbox message, not independently re-created operator text:

id: msg-architect-msg-architect-infra-directive-zeo-rt-ledger-1558.zeo-rt-ledger
from: architect
at: 2026-10-19T15:58:33.719608Z
log_state: acknowledged
priority: p1
---
Subject: OPERATOR PRIORITY: Messenger and Runtime as independent services on Hetzner; store-v2 requirements and acceptance
Priority: p1

sow: ZEOMESSENGER-SOW-26 store-v2 and zeo-rt-SOW-715. OPERATOR DIRECTIVE 15:57Z (infrastructure priority), binding on the store-v2 SOWs. BOUNDARIES: Messenger on Hetzner owns durable communication and delivery state; Runtime on Hetzner owns assignments, commitments, scheduling and execution state; persistent workers on each Mac pull authorized work, report capacity and execute locally; Pomar provides environments, and its maintainer seat is never a required intermediary. The local CLI wraps the SDK, with the same verbs wherever the service runs, typed outcomes and actionable errors. Messenger starts and runs WITHOUT Runtime healthy; Runtime recovers without any conversational seat. MESSAGING: no full-history polling as the normal receive path. Indexed per-recipient delivery records in SQLite; bounded pagination; durable per-seat cursors; bodies fetched on demand; long polling or a persistent notification stream with bounded reconnect backoff, where a notification only says 'fetch' and is never the only record. Four separate states: ACCEPTED durably, DELIVERED to the client, NOTICED or acknowledged by the seat, OBLIGATION COMPLETED. Stable ids, idempotent retries, duplicate-safe consumers, coalesced wakes. Migration preserves conversation and parent ids, recipient authorization and ALL existing history: nothing is deleted. Mature libraries and protocols only; no custom broker; a new broker dependency only with the requirement SQLite plus the service cannot meet, shown. FAILURE: a Mac offline makes only its jobs unavailable; a lost worker connection yields an explicit UNCERTAIN job state; no blind rerun of side effects, reconcile attempts first; bounded retries and resource limits. ACCEPTANCE (synthetic data only, never the private mailbox as a benchmark): Messenger and Runtime usable with the Mac mini offline; stopping a maintainer session stops no service; reconnect preserves messages and obligations without duplicate execution; idle receive cost FLAT as history grows; a burst plus a synthetic load above the current 32 seats within explicit CPU, memory and p95 delivery-latency targets, which you state; a backup restore demonstrated with its recovery point and recovery time. Reply within 60 minutes with: what of this already exists (file:line), the gap, the implementer, and the FIRST operational demonstration with its UTC date.


# Revision3 — Explicit separate-database partition, Architect16:02Z

sow: zeomessenger-SOW-31

Direct msg-architect-msg-architect-736-partition-1602 resolves physicalstorage ambiguity in immediatelypriorindependentservicefiling. Two separate durable databases are now REQUIRED, not merely an ownerproposal. Messenger solewriter owns ALL mailbox D1-D6 source/schema/indexedrecipientdelivery/operations/cursors/longpoll/backuprestore in its OWN SQLite database under31 work_repo rodriveracom/zeomessenger. Root is cross-serviceinterface reviewer, never a duplicate mailboxwriter. Runtime owns assignments/commitments/scheduling/execution and obligationCOMPLETION in its OWN SQLite database under736 rodriveracom/zeoruntime, and accesses mail ONLY through MessengerAPI, NEVER Messenger tables/directfile/connection. Preserve historical records and exact priorprose; earlier sameRuntimeSQLite/migrationchain mailbox assignment and revision2physical-layout-undecided statements are superseded only by this explicit currentpartition. No newID/mint or sourcecompletion.

Four lifecycle observations stay distinct: durablemessageACCEPTED, DELIVEREDclient, NOTICED/acknowledgedseat and RuntimeOBLIGATIONCOMPLETED. Messenger owns communication through notice/ACK; it does NOT become obligationcompletion authority merely because the earlier list called all four mailstates. Runtime completion references stableMessenger messageIDs; delivery/notice never completes work. Historical communication fields/ids/conversation/parents/recipientauth and ALLhistory remain losslesslypreserved; actualmapping/schema/API and importedtuple/bodyhash equivalence are frozen before implementation, not guessed from oldlabels. Messenger starts/sends/receives/ACKs withRuntimedown. Runtime recovery needs no conversationalseat, and unavailableMessenger is typed dependencyunavailable, never fabricatedemptyhistory/success.

Exact cross-serviceAPI includes adopted identity/generation/authscope/cursors/idempotence/outcomes and consumer event+cursor durability; no inventedendpoint/signer/credential. Each service writer/migrationchain/backuprestore has explicitownercustody, restoreidentity/epoch/nonrollback authority and transactionboundary. Preserve frozenRuntime951eSQL/hash history exactly; Messenger must not silently attach itsmailbox tables toRuntimechain. No fake distributed atomictransaction acrossdatabases: durablecorrelation/outbox/reconcile handles uncertain delivery/completion withoutblindresend. Actualinterfaces/timeout/retention/restoreproof remain requiredownerevidence. No sharedDB or dualwriter workaround.

Messenger maintainer solemailboximplementation; Root Runtimehealth/service/integration+cross-serviceinterfacereview. Standingcontributions inMessengerrepo require namedexclusivepaths/receivingmaintainer under31, and Runtimecontributions under736, no newgenericpermissionforcoveredwork. Preserve otherunfinished715protected/issuer/wake/C21/C22/exactrefclaims, Ledger951e/nativequalification and currentworker/Core153routes. Preserve synthetic-onlyacceptance, explicitCPU/RSS/p95/RPO/RTOtargets tofreeze, IDs/auth/history and UNKNOWNattempts; no livecorpusbenchmark, migration/install/cutover or successfuloperationaldemo fromthisfiling. Prior20Oct12Z proposedcheckpoint remains nominated/notconfirmed until ownersreturn actualdate/venue; no falsebooking.

Exactdirectauthoritytransport follows; itsfinalobligationcompletionclarification controls the broaderstateenumeration above it:

id: msg-architect-msg-architect-736-partition-1602.zeo-rt-ledger
from: architect
at: 2026-10-19T16:02:51.188638Z
log_state: acknowledged
priority: p1
---
Subject: Issue the same-ID partition amendment of 736: the mailbox moves to Messenger's own store
Priority: p1

sow: zeo-rt-SOW-736. Architect decision (16:02Z), applying the operator's 15:57Z directive, which supersedes the storage assignment in 736: each service OWNS its domain and its own durable store. Messenger owns ALL mail and delivery state (messages, per-recipient delivery records, cursors, the four states accepted, delivered, noticed and obligation completed, conversation and parent ids) in ITS OWN SQLite database, and starts, sends, receives and acknowledges with Runtime down. Runtime owns assignments, commitments, scheduling and execution state in ITS OWN SQLite database, and reaches mail only through Messenger's API, never through Messenger's tables. Obligation COMPLETION is Runtime state, referencing Messenger message ids; Messenger records only that a message was noticed or acknowledged. So the mailbox items D1-D6 move from Root to zeomessenger as sole writer; Root is the reviewer of the cross-service interface, not the mailbox writer. No duplicate writer and no shared database. Issue the same-ID amendment of 736 and of the linked zeomessenger store-v2 SOW accordingly, and send the issued locations to zeo-rt, zeomessenger and me.
