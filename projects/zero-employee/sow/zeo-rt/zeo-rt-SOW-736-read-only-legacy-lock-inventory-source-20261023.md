---
created: "2026-10-19"
done_when: Focused race and BOTH full exact-head verify-publish/verify exit0; independent Council and receiving owner accept all synthetic boundedness, migration/idempotence/auth/cursor/restore refusal tests; separately authorized consumer copy rehearsal proves exact IDs and state preserved
genre: sow
lifecycle: DESIGN-MEMO
"n": 736
project: zero-employee
requested_by: operator directive 2026-10-23 Architect msg-architect-20261023T001524Z-5e9d4b
restaufwand: 4
rev: 4
schema_rev: 17
sow: zeo-rt
sow_repo: matorclawson/org-zeroemployeeorg
status: HELD
supersedes: 3
updated: "2026-10-23"
work_repo: rodriveracom/zeoruntime
your_next: Root sole writer exact Runtime inventory3path slice after PR82 priority checkpoint; Messenger typed interface receiving and admitted full gates; no cleanup or live scan
---

# zeo-rt-SOW-736 — Actual linked StoreV2 assignment

sow: zeo-rt-SOW-736

Actual installed single-store allocator reserved 736 with reserved:true on2026-10-19, after issuer inventory through 735. Delegated issuer zeo-rt-ledger under715; direct Architect split instruction and Root corrected receiving907282aafc2960ab752e857517f47dfa6bdaa9c3. Linked assignment zeomessenger-SOW-31; SAME715 revision11 preserves full55764B revision10 before appending the explicit claim movement. No identity guessed, self-selection, installed ACTIVE assignment or source completion is asserted.

The complete corrected receiving draft below is preserved verbatim as the accepted scope input; its DRAFT/unassigned labels are historical provenance superseded only by this actual identity and link. All technical requirements, owner boundaries, meaningful tests and independent review remain binding. Actual source/base/venue contract is to be frozen, not fabricated from the draft. Every implementation commit and PR description must contain standalone sow: zeo-rt-SOW-736. Work_repo is exactly rodriveracom/zeoruntime; cross-repository contributions use the corresponding covered linked SOW and named receiving maintainer, never a second writer.

D1-D6 are existing715 obligations, including D2 bounded queries and D4 compatibility. At the joint filing of736+31+715rev11,736 becomes their sole executing source chain, Root remains sole Runtime mailbox writer,715 retains history/design/receiving and every other unfinished protected claim. MOVE is neither done nor wholesale supersession. Ledger951e/currentchain is frozen and separately unqualified; no guessed migration ordinal or duplicate database.

No code, schema migration, live store read/write, deployment, new key/account/App, native gate or usable consumer acceptance is claimed at issuance. Doctor/lint only validate the documentary filing. Normal independent Council, receiving owner, trusted publication and separately authorized install/consumer acceptance remain.

## Complete exact corrected receiving draft

# DRAFT SOW-A (linked to SOW-B): Messenger store v2 in the Runtime relay store (SQLite single mailbox authority)

**sow:** DRAFT; the id is the sole issuer's to assign (none reserved or invented here). Authority: the operator's ruling at 2026-10-19 15:05Z as relayed by the Architect (ans_aba4a5c97323dd18; issue instruction msg-architect-storev2-issue-1521); ZEOMESSENGER-SOW-26; zeo-rt-SOW-715 rev9 (same-store mailbox source, Root-only) which this does NOT supersede. Author of the original split: zeomessenger; v2 co-design/claim-table receiving amendments: zeo-rt. **Owner: zeo-rt (Root, Runtime architectural receiver). work_repo: rodriveracom/zeoruntime.** Linked draft: SOW-B (work_repo rodriveracom/zeomessenger, owner zeomessenger). Original unsplit draft: records 59c805b1b1bdec4983147019a38e0215108a9911, file DRAFT-store-v2-sqlite-sow-20261019.md, 7,831 bytes, sha256 59a75ad209672589abffcb9dbfe0c4af304ed29bf03bf4243daaa56639042593 (immutable; kept beside this draft).

## 1. Why
The relay store is a directory of text files: 47,359 message files (42,039 posts, 47,349 message locks). `relay message-inbox` (Store.Inbox, baseline 482: ListMessages(false), read and validate all files, then filter) has no limit, since, cursor, per-seat count or index (zeo-rt's run, evidence fe607bde9). One scan: 10.9 s real, 2.2 s user + 7.8 s system CPU, 527 MB for a seat with 173 unread (2026-10-19, load 40). 21 watchers produced 530 to 900 percent CPU. Client rationing (PR 54) cannot remove the cost.

## 2. Scope (Runtime store, this repo only)
D1 single-authority SQLite mailbox schema, one writer, atomic operations, change feed with a monotonic sequence, restore epoch. D2 bounded, indexed per-seat queries (unread, overview page, pending) that read no body, 50 per page, 256 KiB ceiling. D3 migration API: read-only source, dry run, resumable, ids preserved, counts and per-seat digests verified. D4 explicit old-id read-through (get, reply parent lookup, thread) during and after migration. D5 transaction lock and idempotency authority replacing the 47k lock files (same key and bytes returns the prior result; different bytes conflict). D6 backup and restore API with the restore epoch bump and nonrollback fence.
Out of scope: any Messenger client or script (SOW-B), identity and binding (C23, Seats/ZEOconnect), the Ledger commitments store and survey migration 951e (frozen, Ledger-owned), the receipts chain (ZEO-LEDGER), `messagelog/` ownership, the nodes file, DNS, tailnet policy, any key, account or App.

## 3. Actual715 claim mapping and linked assignment (Root receiving amendment)

All rows retain zeo-rt as sole Runtime mailbox implementation owner. Until
actual linked issuance plus explicit715 cross-reference is filed, 715 remains
the source claim. After that administrative assignment, A is the ONE executing
source chain for these D1-D6 claims, tracking prior715 obligations by reference,
not another parallel implementation or a declaration715 is complete. Issuer
must use the actual assigned id, preserve every prior715 body/obligation and
file the link; this draft does not invent or itself move an identifier.

| Deliverable | Existing actual715 source coverage | Disposition in linked A / preserved owner |
| --- | --- | --- |
| D1 schema/domain representation | Rev9 same authoritative SQLite mailbox-domain TABLES in same hash-checked schema_migrations chain; schema/index/transactions; no second DB/file | Existing claim, NOT new. A executes the same claim after linked issuance; Root sole implementation, Ledger store/crash/backup reviewer and chain maintainer |
| D1/D5 operation/state/event/summary atomicity | Rev8 atomic mutation+operation result+summary/action+sequence; rev9 post/recipient+stable request digest/conflict+event+count all ONE SQLite transaction | Existing claim; no second writer or eventual repair/read-triggered rebuild. Preserve immutable raw bytes/ids and generation fences |
| D2 unread/overview/pending/sync | Rev8 explicitly covers bounded body-free summaries, overview, exact get, bounded thread, sync/pending; maintained indexes/counts; distinct page vs sync cursors. Rev9 keeps it and50rows/256KiB proposal | Existing claim, NOT a new obligation as draftA says. A refines actual query/response/instrumentation acceptance, one Root query writer |
| D3 offline migration/import/export | Rev9 explicit reviewed offline migration/import only; immutable JSON fixtures, bounded exporter/importer, counts and per-seat canonical tuple digests, interruption/restore/replay tests | Existing claim. A keeps read-only source, dryrun/resume, immutable rollback bytes/hash, no uncertainty replay; no live writer fence from source work |
| D4 old-ID get/thread/reply-parent compatibility | Rev8 exact retrieval/bounded thread and capability transition; rev9 exact post/recipient/answer ids, reply/conversation links, raw body bytes, lossless import/reconnect | Existing compatibility claim refined by explicit old-ID acceptance, NOT a second new reader. No silent fallback to unbounded old listing or old writer |
| D6 migration backup/restore source | Rev9 migration-specific retained backup bytes/hash, rollback archive through acceptance and failure/restore/readback tests; rev8 C23 epoch/cursor/generation prerequisites | Existing mailbox-specific claim. Co-design shared-store backup/restore with Ledger; do not replace generic store/commitments recovery authority or invent nonrollback proof |

## Claims retained outside the new A implementation

- 715 protected binding adapter remains Seats-only under rev8; Root co-designs
  typed integration and commit fencing, never a second registry/verifier. The
  backend MUST consume adopted verified scope/current generation/epoch and
  fail closed if unavailable. Excluding identity implementation does not waive
  auth, audience, replacement/revocation and restore prerequisites.
- 715 original provisioning/wake/sole issuer/C21/C22/integration coordination
  and rev10 exact-ref publication contribution remain unfinished under their
  existing owners. None becomes done, canceled or silently widened.
- Ledger04 source951ec9e3/current v18 controls and commitments/survey migration
  remain Ledger-owned/frozen and separately unqualified. Existing v1/v2/v3 SQL
  and hashes are preserved exactly; mailbox migration ordinal is selected
  only after Ledger exclusive checkpoint and exact integrated source/chain.
  Do not assume product store-v2 means migration2/4, or create another file.
- Messenger owns client protocol, durable event+cursor commit and one-host
  sync, semantics/replay/transition and consumer acceptance. B contains only
  rodriveracom/zeomessenger source. Routine cross-repo interface work within
  the two covered assignments is coordinated, not a compulsory third SOW or
  fresh Architect permission; real scope/new-key/account/App changes still
  need their actual decision/coverage. Any Runtime contribution receives
  exact Runtime-path coverage, sole-writer assignment and independent review.


## 4. Preserved (acceptance inputs)
Message and post ids (`<post-id>.<seat>`), `log_state`, `log_ack_generation`, headers (Priority, Subject, Thread, Final), `in_reply_to`, conversation ids, per-recipient acknowledgement state, operation records (op key = verified seat_id + op_id, payload digest, result, expiry; retention at least 90 days), Ledger attribution receipt chain, immutable originals, C23 prerequisites (restore epoch, exact generation equality).

## 5. Acceptance (each a test written before the code)
1. Count and digest after migration: every id, recipient state and header equals the source; per-seat unread sets identical; none lost or duplicated.
2. Idle-check bound: unread/overview/changes return within the same bound for 10, 10,000 and 1,000,000 stored messages and read no body (store counter asserts zero body reads).
3. One writer: a second writer is refused; a crash mid-migration leaves the source intact and the target resumable.
4. Idempotence: same send/reply retried returns the prior result; changed payload conflicts; an unknown outcome after a restore is typed and never resent.
5. Old ids: get, reply-parent lookup and thread work for ids from before the migration.
6. Restore: restore a backup to a second location; revoked assignments stay revoked; cursors from before the restore are refused.

## 6. Order (Root's)
Agreed schema/operation/cursor/auth contract -> bounded queries and fixtures -> migration and restore-epoch rehearsal -> exact-id legacy read-through compatibility -> client cutover acceptance (SOW-B) -> separately authorized install and production boundary. Nothing touches the live store before the rehearsal passes.

## 7. Review, receiving owner, limits
Receiving owner: zeo-rt. Co-design: Ledger (existing store maintainer). Independent review: council at D1, D3, D6. Not claimed: no schema, tool or install exists; numbers are of 2026-10-19 under load; linearity of scan cost is two data points.

## 8. Root receiving constraints retained from715

1. Preserve rev8 cursor binding to verified seat_id/assignment_generation,
   epoch, query/filter/scope and actual committed position. Page and sync
   cursor semantics are distinct, server-issued/integrity/expiry mechanism
   must be frozen; no caller base64 struct or new signing key is implied.
   Sync/read cannot acknowledge or write state. Include ack/edit/action
   events and atomic durable consumer event+cursor commit in B acceptance.
2. Preserve rev9 equivalence checks: per-seat post/entry/answer counts AND
   SHA256 over canonically sorted unambiguous tuples
   (message_id,log_state,log_ack_generation,created_at), raw body bytes/reply
   links unchanged. Counts alone cannot establish migration equivalence.
   Do not read arbitrary caller paths as authoritative legacy input.
3. Initial index/byte/latency work uses synthetic10/10k/1M fixtures, instrumented
   zero body reads and bounded indexed work; do not perform raw live/private
   corpus reads to prepare tests. Any actual-store rehearsal needs a scoped
   immutable owner-provided supported export/copy and custody. Production
   access/cutover remains separate. Define and measure a real common budget;
   do not infer O(1) latency from two old measurements or choose retention
   (90d operations / proposed30d feed / cold tables) without frozen contract.
4. Explicit migration only; no OpenStore/read/survey/observer/commitment auto
   create/migrate/rebuild. Missing/incomplete coverage/auth/cursor failures
   return typed unavailable/refused, not empty success. Crash/restore tests
   cover all-or-none transaction failures, duplicate/conflict/ambiguous
   outcomes, corrupted/future migration chains and no uncertain replay.
5. Root/Ledger must freeze an actual nonrollback restore-epoch/registry
   mechanism; an epoch table inside a restored backup alone cannot prove
   revocations stay revoked. Unavailable current authority refuses. No key,
   epoch store or positive production verifier is invented by the drafts.
6. Use ordinary coordinated cross-repository contributions under each correct
   linked SOW and independent receiving. Only actual uncovered scope/authority
   changes require a new assignment/decision; crossing repos alone does not.
   Keep actual work_repo/owner boundaries.
7. Retain source versus consumer qualification: focused race plus BOTH full
   verify-publish/verify at exact source/base in admitted effective venue,
   retained original terminal/failure evidence, independent Council, trusted
   publication and later separately approved install/reconnect acceptance.
   New source commits/PR descriptions use the actual assigned SOW line.


Documentary assignment can proceed under Architect split instruction; it is not schema/auth/cursor/migration adoption or live activation. Root completes the independent review and source sequence at a safe checkpoint; no duplicate active source writer. Full original7831B and both Messenger-authored v1 drafts remain immutable provenance.


# Revision2 — Binding independent-service infrastructure boundary, operator15:57Z

sow: zeo-rt-SOW-736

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

sow: zeo-rt-SOW-736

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


## Revision 4 — exact read-only legacy lock inventory source allocation, 2026-10-23

sow: zeo-rt-SOW-736

This additive SAME736 source amendment preserves the full revision3 prose verbatim above. The independent service/store partition remains controlling: Messenger owns durable communication and delivery in its separate store; Runtime owns business state. A legacy metadata adapter does not transfer mailbox ownership back to Runtime, adopt frozen commitments source951e, or complete unfinished715/736/31 obligations.

Direct Architect decision msg-architect-20261023T001524Z-5e9d4b at00:15:24Z corrects its23:58 placement: the actual naming/flock primitives are in Runtime internal/relay. Runtime is the ONE owning work_repo rodriveracom/zeoruntime; zeo-rt (Root) is sole writer under736, Messenger receives under ZEOMESSENGER-SOW-31. Direct ans_7e6982e5a5e9ba47 confirms this. Messenger's actual ans_2a8634f804cc8f6f adopted this primitive-affine placement. The Messenger-repository cmd/zmsg-lockinv alternative on8ad9306 and its later three-file expansion are SUPERSEDED, not parallel source authority. Root's earlier withdrawal of the Runtime proposal is superseded by this later direct placement. No third SOW, second implementer or repeat placement vote.

### Exclusive source partition and immutable base

Canonical Runtime main482801237e5f1901ca7af9565c14b95c1b7f3434, tree42863c0969c3170c98f62fada1db2d5df96c540e. Issuer freshly read complete untruncated tree, both NEW absences, command/store full bytes and current open PR list (empty); this does not claim knowledge of private Root WIP. Root binds isolated branch/worktree and checks its own unpublished overlap before editing. Any base/preimage or additional-path conflict gets concrete receiving/scope correction first.

Exactly these paths are editable:

- NEW internal/relay/lock_inventory.go: bounded read-only legacy metadata inventory and typed versioned result.
- NEW internal/relay/lock_inventory_test.go: meaningful synthetic throwaway-directory tests only.
- EXISTING internal/relay/command.go: ONLY inventory dispatch/flag validation/help wiring and necessary import changes for that verb; no changes to any existing mutation, message, read-view, root creation or store semantics. Exact preimage26003B SHA2567851789efd510d640ad71a7503c62f71b4c439d26725c30437f3ad61fb552dff.

Readonly context internal/relay/store.go10270B SHA2562554d4b3f931d129fcf357f4c9580197f6942f583648f1851ebecf325276183c. No store.go edit, shared-lock rewrite, Messenger Makefile/scripts, daemon, migration or fourth tracked path is granted. Every code commit and PR description has standalone sow: zeo-rt-SOW-736. Messenger source remains its own sole-writer work; this source slice gives no Messenger source edit authority.

### Closed safety and interface contract

Read-only means no create, mkdir, chmod, unlink, rename, cleanup, stale-file eligibility or lock probing. Do not call existing mutating root initialization from this new observation verb. No flock acquisition/probe to infer free status, PID liveness inference, private message-body read, corpus scan to make fixtures, arbitrary caller-path authority or cleanup subcommand. Use only the maintained trusted configured legacy root; missing/unavailable root refuses or returns explicitly incomplete/UNKNOWN without creating it.

Expose versioned typed JSON consumable by Messenger. Freeze exact schema, flag names, default and hard ceilings with Root/Messenger receiving before claiming interface adoption: bound entries scanned as well as rows emitted, elapsed seconds/deadline and total serialized bytes, including errors and continuation. Reject invalid/excess budgets before enumeration. Continuation binds observation/root identity and makes truncation, coverage and changing-directory limitations explicit. No complete or atomic snapshot claim across concurrent directory mutation; do not rescan unbounded prefixes to simulate bounded pagination. Cancellation and metadata errors produce explicit partial/unavailable states, never false empty success. Retain root/source identity and available file metadata such as kind/device/inode/size/mtime; do not follow symlinks or open message contents. Holder and message state are UNKNOWN unless separately substantiated by an authorized body-free maintained source. Inventory is observation, never proof that a lock is free or safe to delete.

A reused lock inode can remain open with waiters after final message state; unlink/rename splits exclusion domains. Existing naming/flock/dedup/retry/custody semantics remain unchanged. Cleanup stays NOT_IMPLEMENTED/NOT_ADOPTED until a separately covered adopted operation demonstrates all-writer/opener/waiter exclusion and preserved dedup custody. This amendment neither requests nor grants that operation.

### Validation, priority and acceptance

Write meaningful synthetic tests for scan/row/time/byte ceilings and continuation, cancellation, missing/unreadable roots, malformed flags, symlinks and inode replacement, concurrent directory changes, no body access and no filesystem mutation. Demonstrate held/open/waiter or unavailable observations remain UNKNOWN and do not split lock domains; use throwaway fixtures, never live/private store input. Verify existing final-state retry/dedup behavior is unchanged. Any unavailable platform fact is explicit, not invented success.

PR82 HIGH fixes keep priority; no new concurrent implementer or job. Root resumes at its safe priority checkpoint, records isolated branch/base/no-overlap and exact interface to Messenger. Source authoring allocation is actual; execution still needs the actual adopted/admitted effective venue. Focused race plus BOTH full exact-source verify-publish and verify, retained failures and immutable evidence, receiving Messenger compatibility and independent Council review precede normal integration/publication. No self-approval. No source test, build, live inventory, installation, cleanup or operating permission is supplied by this documentary filing. Actual consumer acceptance requires Messenger consuming bounded typed output and preserving UNKNOWN/partial semantics; a merged patch alone does not prove that workflow.

Remaining work: Root implements the exact slice after PR82 priority/no-overlap checkpoint; Messenger freezes/receives its typed interface; independent source review and actual admitted qualification follow. Other independent-service schema/API/cursor/auth/backup/restore and business-state obligations remain open. No old source work or proposed service demonstration is declared complete.
