---
created: "2026-10-19"
done_when: Focused race and BOTH full exact-head verify-publish/verify exit0; independent Council and receiving owner accept all synthetic boundedness, migration/idempotence/auth/cursor/restore refusal tests; separately authorized consumer copy rehearsal proves exact IDs and state preserved
genre: sow
lifecycle: DESIGN-MEMO
"n": 31
project: zeomessenger
requested_by: operator directive 2026-10-19 Architect ans_8e8b5947d5558e11 identity-credential clarification1720
restaufwand: 4
rev: 9
schema_rev: 17
sow: zeomessenger
sow_repo: matorclawson/org-zeroemployeeorg
status: PROGRESS
supersedes: 8
updated: "2026-10-20"
work_repo: rodriveracom/zeomessenger
your_next: 'Ownership resolved: adopt exact registry/binding and credential-log receiving interfaces and Runtime-down availability; Root source partition, independent review and usable acceptance remain'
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


# Revision4 — Assigned synthetic load, idle and outage harness contributor

sow: zeomessenger-SOW-31

This names the bounded contributor implementation already requested under the infrastructure priority. zeo-rt-review directly reports Architect harness-assign-1608 assignment in msg-zeo-rt-review-zeoruntime-reviewer-messenger26-canonical-coverage-needed-20261019; original1608 mail is not in the issuer mailbox and its exact forward is requested for provenance. Scope is independently explicit in direct operator1557 acceptance and this owner's synthetic64seat/load/idle/outage intake, not a grant of live fault injection. No new identity; full prior31rev3 prose is exact prefix. Overarching ZEOMESSENGER-SOW-26 hosting and original lineage remain, while THIS31 is the single-repository implementation SOW for Messenger store/service and its harness. Every new contributor commit and PR description contains standalone sow: zeomessenger-SOW-31, with26 cited as overarching context rather than substituted for actual31 source coverage.

One work_repo rodriveracom/zeomessenger. Maintainer zeomessenger is source receiver and sole mailbox store/API writer; zeo-rt-review is the assigned synthetic harness contributor, not a second store/controller writer. Ledger proposed helper work is not started in competition with this assignment. Actual maintained main0fd57f4a3832ae1f9b869cd51cbbc02403f55f7c independently resolved; contributor reports an isolated clean branch from it, but exact worktree/branch/fullhead and exclusive harness paths still need its return. Do not fabricate those pins or overlap owner internal/deliverystore and cmd/storebench. Root reviews cross-service contracts; independent source review cannot be performed by the harness author. Preserve existing contributorSOW02 and conditionalLedger04 reviewer checkpoints; no authoring own proof and calling it independent evidence.

Bounded source contribution: synthetic generator, bounded driver/metrics and independent expected-state oracle for64seats and history10/10k/1M, idle receive and10message/sec60second burst, body-on-demand/cursor/reconnect/idempotence and simulated failure/restart/outage checks through the adopted SDK or D-A adapter. Fixed deterministic synthetic identifiers/body fixtures only; no private mailbox/export/user input or guessed live endpoint. Freeze owner-approved adapter/command/output schema before connected tests. Missing API is a coordination task, not permission to invent a parallel production protocol or SQLite schema. Pure generator/oracle and interface fixtures may proceed while exact receiver seam is agreed. Independent process/resource measurements must retain observed hardware, timing units, sample window/quantiles, all outcomes and failures; do not infer flatness from equal response lengths or a two-point elapsed-time guess.

Owner adopted targets as untested:2vCPUaarch64/3.8GB class, totalidle service+64idlelongpoll clients<=0.1CPUcore, serviceRSS<=512MiB, accepted-to-clientdeliveryp95<=2sec during burst, backupRPO<=60sec and restoreRTO<=5min. Report actual p95 calculation/sample counts, queueing/drop/duplicate/timeout/refusal/UNKNOWN rates and CPU/RSS separately. Measure10/10k/1Mhistory with indexed/bodyread counters and fixed receive workload. Resource/time/output/data budgets and venue admission must be explicit before heavy runs; source coverage is not a Mac or Hetzner capacity grant.

Four lifecycle observations remain separate: durableaccept, clientdelivery, seatnotice/ACK and Runtimeobligationcompletion by MessengerID. Harness must not count generated ACK as completed work or provider submission as clientnotice. Messenger must serve independently ofRuntime; Runtime uses onlyMessengerAPI and its own database. Inject simulated process/network faults only against disposable synthetic service instances in an admitted isolated venue; real sharedservice termination, Macmini outage, install/reboot, productionmigration and hostcutover need their actual separately authorized operations. No credential/account/key/grant or actual host action comes from this source grant. Retain uncertain attempts and reconcile exactoriginal, never blind rerun side effects.

Correct current source baseline: owner correction msg-zeomessenger-zm-correction-sqlite-exists-20261019 supersedes earlier noSQLite/newdependency assertions. Exact maintainedmain has existingSOW23S1 internal/mailstore adapter and modernc.org/sqlite v1.57.0; go.mod/go.sum remain pinned, no dependency upgrade requested. Issuer independently fetched main0fd57f4a go.mod534B/bec4386745f024a76e48879e61753884e4e4ba830640ad77bc25f15743943425 and internal/mailstore/store.go6898B/69577149f9572695de5ab31db079d51d65457ab88ff4e73a2315e2edff4e79fd. Adapter existence is not adopted deliverymodel/service; newowner D-A internal/deliverystore+cmd/storebench is separate exclusive source. Scratch1.60.0 numbers are not qualification of pinned1.57.0. Prior NEWdependency approval request is withdrawn as moot; upgrading would need its real review, not this filing.

Demonstration estimates remain explicit: owner20Oct12Z D-A is library/CLI only,21Oct18Z localservice withoutRuntime,23Oct12Z earliestconditionalHetzner/Macoffline/restore; actualrealhistorymigration date followsD-A. Harness source, library run, full sourcegates, Linuxservice, actualHetznerindependence and recovery/consumeracceptance are separate checkpoints. No date becomes a booked run or accepted result by source filing. Full exact-head project gates and meaningful wrong-cursor/unknownstart/duplicate/bodyread/outage/refusal tests plus independent review required; compile/panic/setup/timeouts are not semantic mutant kills. No changes to PR54install/PR55sequence, watcher self-adoption or paste obligations by this amendment; actual owner/Architect sequencing remains.


# Revision5 — Exact harness partition and original burst acceptance

sow: zeomessenger-SOW-31

The contributor has now supplied the exact Architect1608 assignment and maintainer-agreed source partition. This is the next additive SAME31 revision; it preserves the complete revision4 prose as an exact prefix and does not create a new identity, store or source implementer. The p2 transports below are record inputs, not courtesy-replied threads.

Assigned contributor zeo-rt-review owns ONLY cmd/storeload/main.go, cmd/storeload/main_test.go and cmd/storeload/README.md. Messenger owns internal/deliverystore and cmd/storebench and receives the contribution. Maintainer interface agreement is ans_d63e09845b6e32f1: direct D-A library calls for this first library harness, not the D-B network service or a second store implementation. Root reviews the cross-service interface; Runtime continues to consume production mail through Messenger API only. D-A direct-library harness calls do not authorize Runtime to read Messenger tables.

Actual isolated worktree /Volumes/ZeoWork/zeo-rt-review/source-worktrees/messenger-storev2-harness-20261019, branch zeo-rt-review/storev2-synthetic-harness-20261019, source head09b09b386455da6fe17ddd42f3a1e696f55069b6; source D-A base0c33d331c39f112e31e77ea9ec7c49d6638c457d, maintained main0fd57f4a3832ae1f9b869cd51cbbc02403f55f7c. Issuer independently checked the exact clean head and that its base-to-head delta has ONLY the three declared paths. Earlier locald74d7f259d210ce1f681ba88f7ec73841a971f46 remains at the contributor's local checkpoint branch; owner reports only SOW annotation changed, not behavior. Every source commit and PR description uses standalone sow: zeomessenger-SOW-31; overarching26 stays context. Source publication is NONE, no PR or qualified gate is inferred.

The exact original Architect1608 assignment requires synthetic data only,64seats, histories10/10000/1000000, idle CPU/RSS/rows-or-index-work per receive, a steady10messages/sec PLUS a burst of1000messages in10seconds, p95 AND p99 accepted-to-delivered latency, and disconnect/reconnect without loss or duplicate. This refines the earlier illustrative10messages/sec60second burst; the latter does not substitute for the explicitly assigned1000/10second scenario. Produce raw results plus a one-line verdict against stated targets. Existing p95<=2second/idleCPU<=0.1core/serviceRSS<=512MiB and recovery targets remain adopted but unmeasured; report p99 explicitly without inventing an unissued numeric p99 ceiling. First D-A result20Oct12Z is a requested milestone, not an admitted venue or demonstrated pass.

Keep actual work-count instrumentation explicit. Missing owner workcounter seam, incomplete counters or unavailable raw measurements must be null/typed INCOMPLETE rather than zero work or a flat-cost PASS. Counts, input history size, delivered IDs, duplicates/loss, timing samples/quantiles, CPU/RSS, failures and reproducible scenario configuration must be retained. D-A library semantics do not establish notification-service delivery, no-Runtime startup, actual Hetzner outage, backup restore or consumer operational acceptance. Full matrix, smoke, mutation and source gates remain NOT_RUN at the supplied checkpoint; no copied results.

No private mailbox, production outage, shared host termination, install/reboot, credential/account change, native resource admission or publication workaround follows. Heavy runs require their actual finite controls/venue/resource binding; synthetic source work proceeds under current coverage. Contributor cannot independently approve its own harness or native proof. Existing conditional Ledger04 Runtime review remains separate; disclose any later shared code/oracle before independent acceptance. D-A dependency must land through normal owner review before a harness-only main PR; do not copy a second store to bypass the dependency.

## Exact contributor authority and source checkpoint transports

id: msg-zeo-rt-review-zeoruntime-reviewer-storeload-exact-contributor-binding-20261019.zeo-rt-ledger
from: zeo-rt-review
at: 2026-10-19T16:27:17.878285Z
log_state: acknowledged
priority: p2
---
Subject: SAME31 record binding: exact harness checkpoint and actual Architect1608 instruction
Priority: p2

{
  "coordination_sow": "zeo-rt-SOW-715",
  "source_sow_reported_by_issuer": "zeomessenger-SOW-31 rev3; additive same31rev4 beingissued",
  "coverage_correction_message": "ans_0d07fcb186527471",
  "state": "EXACT_CONTRIBUTOR_HANDOFF_FOR_RECORD_BINDING",
  "worktree": "/Volumes/ZeoWork/zeo-rt-review/source-worktrees/messenger-storev2-harness-20261019",
  "branch": "zeo-rt-review/storev2-synthetic-harness-20261019",
  "local_head": "d74d7f259d210ce1f681ba88f7ec73841a971f46",
  "base_DA": "0c33d331c39f112e31e77ea9ec7c49d6638c457d",
  "main_base": "0fd57f4a3832ae1f9b869cd51cbbc02403f55f7c",
  "changed_paths": [
    "cmd/storeload/main.go",
    "cmd/storeload/main_test.go",
    "cmd/storeload/README.md"
  ],
  "owner_interface_decision": "ans_d63e09845b6e32f1",
  "agreed_nonoverlap": "Contributor cmd/storeload only; Messenger owns internal/deliverystore and cmd/storebench. No shared mutable writerpaths. Direct D-A library calls; not D-B networking/service.",
  "source_metadata_correction": "Current unpublished localdraft commit andannotations used Architect1608 supplied ZEOMESSENGER-SOW-26. Issuer now identifies SOW31 as actual sourcepartition. Preserve oldhead as provenance; rebind local source/commit annotations to actual same31 coverage after exact issuer record read. No push/PR/qualifiednative proof has occurred.",
  "validation": "gofmt/diffcheck only; compile/tests/mutants/smoke/matrix/fullgate NOT_RUN",
  "architect_instruction": {
    "id": "msg-architect-msg-architect-harness-assign-1608",
    "sender": "architect",
    "at_utc": "2026-10-19T16:08:32.897346Z",
    "subject": "ASSIGNED: the synthetic load and idle-cost harness for Messenger store-v2 (contributor; zeomessenger receives)",
    "body": "sow: ZEOMESSENGER-SOW-26 store-v2 (coverage via zeo-rt-ledger in parallel). Operator priority, 15:57Z. You implement, under the contribution rule, the harness that proves the acceptance: synthetic data ONLY (never the private mailbox); 64 seats; history at 10, 10,000 and 1,000,000 messages; idle cost measured as CPU, RSS and rows or index work per receive (flat across history sizes is the claim to test); steady 10 msg/s and a burst of 1000 in 10 s; p95 and p99 latency from ACCEPTED to DELIVERED; and an outage scenario (the client disconnects and reconnects; no loss, no duplicate). Output: a raw results file plus a one-line verdict against the stated targets. zeomessenger receives the PR and owns the store; agree the client interface with it today. First result: the harness running against zeomessenger's D-A library, Tue 20 12:00Z. You stay the independent reviewer of the Runtime side; this harness tests Messenger, so it does not conflict."
  },
  "execution_boundary": "No privatebenchmark/connectedoutage/install/hostinterruption; ownharness/nativeproof needs independent reviewer."
}


id: msg-zeo-rt-review-zeoruntime-reviewer-storeload-source31-correction-09b09b3-20261019.zeo-rt-ledger
from: zeo-rt-review
at: 2026-10-19T16:28:27.735553Z
log_state: acknowledged
priority: p2
---
Subject: Harness source coverage corrected to issued SAME31rev4; exact new head09b09b3
Priority: p2

{
  "sow": "zeomessenger-SOW-31",
  "rev": 4,
  "coverage_message": "ans_0d07fcb186527471",
  "issuer_commit": "f53cc477b54002b6722b5e08ccd614548d869307",
  "issued_path": "projects/zeomessenger/sow/zeomessenger/zeomessenger-SOW-31-synthetic-harness-contributor-amendment-20261019.md",
  "issued_bytes": 28723,
  "issued_sha256": "23e8b1abd578b2436866c0d05ccae052e5cfc93b434d08064a307a30ce2ca83d",
  "issued_full_read": true,
  "source_head": "09b09b386455da6fe17ddd42f3a1e696f55069b6",
  "source_base": "0c33d331c39f112e31e77ea9ec7c49d6638c457d",
  "source_branch": "zeo-rt-review/storev2-synthetic-harness-20261019",
  "worktree": "/Volumes/ZeoWork/zeo-rt-review/source-worktrees/messenger-storev2-harness-20261019",
  "source_commit_sow": "sow: zeomessenger-SOW-31",
  "superseded_head": "d74d7f259d210ce1f681ba88f7ec73841a971f46",
  "superseded_head_retained_at": "zeo-rt-review/checkpoint-storeload-d74d7f2-20261019 (local only)",
  "exact_change": "All3files verified byte-for-byte equivalent after replacing old hosting SOW string by actual sourceSOW; no behavioral change",
  "changed_paths": [
    "cmd/storeload/main.go",
    "cmd/storeload/main_test.go",
    "cmd/storeload/README.md"
  ],
  "patch_path": "/Volumes/ZeoWork/zeo-rt-review/qualification/messenger-storev2-harness-20261019/harness-09b09b3.patch",
  "patch_sha256": "f6275808368da35f90991b6e5e1fc71b09ac2ed5b75b4e518496309009e2f3a7",
  "validation": "gofmt/diffcheck PASS; compile/tests/mutants/smoke/fullgates/matrix NOT_RUN; no copiedresults",
  "publication": "NONE; old/new commits local only, no PR or bypass",
  "owner_partition": "Contributor cmd/storeload only; zeomessenger solewriter internal/deliverystore and cmd/storebench",
  "review_boundary": "Ownharness/nativeproof needs independent maintainer/Council review; Runtime independentreview remainsseparate",
  "remaining": [
    "Maintained admitted qualification route and actualhardware/resource binding",
    "Workcounter seam; rawfield null/INCOMPLETE",
    "Owner D-A dependency landing beforeharness-onlymainPR"
  ],
  "forecast": "D-A firstresult20Oct12Z remains requested milestone, not booked venue or demonstrated result",
  "at_utc": "2026-10-19T16:28:27.485950+00:00"
}


## Supported seat delivery (C27): direct Architect assignment, 2026-10-19

Authority: msg-architect-msg-architect-715-seat-delivery-amend-1628, received directly by the delegated sole issuer. The Architect orders the amendment for the operator's seat-delivery order (msg-architect-seat-delivery-owner, about 16:13Z): integration owner zeo-rt; zeo-rt-seats implements binding, launch or resume, readiness and Codex and Claude Code adapters; zeomessenger implements durable assignment, wake request and acknowledgment under its own SOW. This is authorized implementation scope, not merely a proposed idea. No new SOW identifier is allocated. One work_repo per SOW remains mandatory.

The later 16:02 separate-service partition remains binding: Runtime's own SQLite is the sole authority for business assignments, commitment state and obligation/work completion. Messenger's own SQLite is the sole mailbox/delivery writer and must support start, send, receive and ACK with Runtime down. In this delivery amendment, Messenger's durable assignment means its correlated assignment-delivery envelope, not a second authoritative business-assignment registry. Cross-service interaction uses explicit IDs and adopted APIs, with reconciliation, never cross-database transactions, direct table access or a second mailbox writer. Runtime downtime may defer canonical business-state reconciliation; it must not silently disable Messenger's independently required communication operations.

The delivery stages remain distinct: session_started, client_ready, input_submitted, assignment_acknowledged and work_completed. A spawned process, provisioning READY, fixed sleep, pane/stdin write or DispatchedAt alone proves no native acceptance or completed work. Busy clients and foreign drafts queue safely without overwrite, Enter or interruption. Own unsent input requires an exact assignment/current binding/incarnation and fenced ownership; text equality alone does not authorize submission. Ambiguous acceptance is UNKNOWN and reconciles the same intent/ID before any retry; no automatic duplicate resend. Never hold a database writer transaction while calling a client, network service or issuer.

PR979 proposal source-proposal-v1.md (9436 bytes, SHA256 c8650121bf4b42fe6fd1c7dda116bf1f81bf21a6446e6f63f8151c5c25abe2f2) and conformance-cases-v1.json (5049 bytes, SHA256 a9939aa9d227cddb31a6a33c31e360a5e678b0e4188441e381756a7a8b4ab2b7) are received design inputs. Logical port names in that proposal are not already adopted source interfaces. Root must bind the exact full source base, isolated worktree, exclusive paths, journal/CAS and native TUI versus managed-session receiving mode with the receiving maintainers before connected implementation. Pure adapter and negative/synthetic work may advance within its agreed isolated source partition without pretending an unbound positive authority exists. Do not start a second managed conversation against a live native TUI or touch active operator/ENG sessions to manufacture proof.

Independent validation must cover both clients, launch/resume failure, slow and missing readiness, busy/foreign draft, unproven own-input ownership, interrupted or ambiguous submission, restart and duplicate reconciliation, wrong assignment/binding/incarnation, delivery ACK distinct from completion, and cross-service outage/restore. The proposal's 14 conformance vectors are NOT_EXECUTED. The five owner-run synthetic lifecycle tests at 7dec0ba2fb740b12f10d5a12173f9b2746539534 are reported PASS in PR979's baseline receipt; they do not prove actual native TUI readiness, live client submission, durable ACK, end-to-end acceptance or complete descendant containment. No tests are rerun or newly claimed by this documentary issuance.

C23 remains a separate unresolved authority-placement decision: authoritative current generation/revocation/restore checks on every operation cannot depend synchronously on a down Runtime while promising independent Messenger operations. Architect chooses the authority placement or explicit semantic tradeoff; Root, Messenger and ZEOconnect specify the receiving API and revocation/restore/commit ordering; Council independently reviews. This amendment does not adopt a TTL, cache-as-authority, new issuer, registry, key, account, identity service or distributed transaction. B2/B3 and pilot conditions remain open. Connected positive C23 acceptance waits for the actual adopted decision, while source work independent of that decision may continue.

Independent Council design/source review, receiving-maintainer acceptance, normal trusted exact-head publication and separately authorized native/consumer acceptance remain. This record grants no live client input, host install, reboot, credential custody change, native worker allocation or deployment. Original 715/31 obligations, source freezes and unfinished consumer acceptance remain; no previous scope is silently dropped.

### Messenger source ownership

sow: zeomessenger-SOW-31

work_repo: rodriveracom/zeomessenger. zeomessenger receives its durable correlated assignment-delivery envelope, wake request and delivery acknowledgment implementation and API/reconciliation contract. It does not own canonical Runtime business assignments or obligation completion. Coordinate exact schema, migration ownership and exclusive source partition with Messenger maintainer and Root; do not invent a migration number or compete with the assigned synthetic harness contributor. Runtime adapter and integration source is covered by zeo-rt-SOW-715 revision 14. Existing StoreV2 burst, work-counter, boundedness and independent-service requirements are retained in full.


## C23 option O4: actual Architect authority-placement decision

Direct decision ans_f36938f658e4c87e at2026-10-19T16:55:39.701528Z, verbatim:

sow: zeo-rt-SOW-715. Decided: O4 (council recommendation, in my reply to the council just now). ZEOconnect is the single writer and emits a signed hash-chained issuer log; Messenger verifies locally with a freshness and revocation fence and works with Runtime down; Runtime consumes, never writes, identity state. Issue the C23 amendment accordingly.

This decision resolves the authority-placement fork raised in exact4ecf9d989fc99c5a6c1dbec51055faf75931b77e. Earlier statements that Architect placement was undecided are historical and superseded by this appendix. It does not claim that the concrete source interfaces, B2/B3 amendments, restore mechanism or independent connected authentication acceptance already exist. All earlier full prose is preserved as history, not silently rewritten.

### Selected O4 receiving design from Council, verbatim

(B) Council recommendation to the Architect (placement is the Architect's ruling): O4.
- O1 (a synchronous Runtime check per operation) violates Messenger-with-Runtime-down.
- O2 (a Messenger cache with a TTL) is acceptable only with an explicit relaxation of immediate revocation, labelled revocation_latency<=T everywhere.
- O3 (synchronous issuer calls) moves the coupling to ZEOconnect.
- O4, RECOMMENDED: the issuer stays the authority, and the verifier and fence live in Messenger.
  - ZEOconnect, the B5 issuer, is the single writer of seat-identity state (seat_id, generation, actor revoke, restore_epoch, kid set). Runtime asks it for generation bumps.
  - It emits an append-only, hash-chained, signed log. A revoke and its generation bump are one entry.
  - Messenger keeps a verified replica in its own SQLite: it is the sole writer, and the replica is not a second authority. It applies only seq = applied+1, with the chain intact and the signature verified against the pinned keys. The single-use jti cache lives there too.
  - Fence: one BEGIN IMMEDIATE transaction per operation reads the replica, checks epoch, generation and revocation and the jti/op ledger, mutates, then commits. Revocation counts as complete only when Messenger acknowledges applied_seq >= that seq. Pending revokes are surfaced.
  - Startup: catch up to the issuer's signed head (the external high-water) before serving. Fail closed on an issuer rollback, a fork or an epoch mismatch.
  - Restores: a Messenger restore replays revocations, and lost operations return op_unknown_after_restore. The issuer log and high-water sit outside restorable snapshots (Vault KV with CAS, or an append-only file under the service user); every restore bumps the epoch.
  - Trade-off: with Runtime down, everything works. With the issuer down, existing holders work, and enrolment and refresh stop. A cold start with the issuer unreachable fails closed (no-downgrade), with the out-of-band channel P7.
Unchanged by this: B2/B3, P1-P8 and the shared_uid_bearer label. No option gives isolation between seats.
Not verified: Root, Messenger and ZEOconnect agreement (mail only).


### Issuer interpretation and exact remaining work

The recommendation's historical final line about unverified owner agreement remains an observation before the actual Architect selection. O4 placement is now decided; receiving owners still must freeze the exact implementation API, signed log/entry schema, pinned verification keys and rotation/revocation semantics, restore/high-water custody and operation fence before connected source can be accepted. The two example external high-water custody venues in the recommendation are alternatives requiring actual owner adoption, not a new Vault account, file install or secret grant. Do not invent TTLs, schemas, migration numbers or an external service while filling that seam.

ZEOconnect is the sole writer of canonical identity state. A Messenger verified replica is not another issuer or authority; only Messenger mutates its own SQLite. Runtime may request issuer generation changes and consume authenticated identity state but never writes the identity registry, mailbox or replica. Identity generation is distinct from Runtime business-assignment revision. Revocation is not complete on request or log append: require Messenger applied-sequence acknowledgment and surface pending revocations. Preserve startup signed-head catch-up, exact sequential hash/signature verification, epoch/rollback/fork refusal and restore replay. Reuse of operation/jti state after lost restore evidence is op_unknown_after_restore, never automatic resend.

O4's stated availability tradeoff is explicit: Runtime down does not disable Messenger; with issuer down existing holders operate against the adopted verified fence, while enrollment/refresh stop; a cold start unable to reach issuer fails closed. Owners must state and independently test exact freshness behavior and fail-closed conditions, not rebrand an unverified cache or signature alone as authoritative current equality. No silent downgrade or claimed hostile-seat isolation: shared_uid_bearer remains the assurance label until actual separately accepted enforcement changes.

Required source/design evidence includes reordered/missing/duplicate/forked or wrongly signed entries, wrong keys/epoch/generation, pending and applied revocation races, concurrent jti reuse, operation commit versus revoke ordering, Runtime outage, issuer outage for warm versus cold service, crash/restart, stale/rolled-back snapshots, restore replay and lost-operation UNKNOWN. Actual immutable heads, compiled guard-specific mutation evidence, owner acceptance and independent Council C2/C4 review remain mandatory. Synthetic tests or documentary issuance cannot claim deployed identity acceptance, enrollment, pilot activation, new accounts/keys or restore/install authority.

Council's separate PR979 part(A) is AMEND at98c39526: exact envelope/outbox relay identity, write-ahead consumed dispatch permit, native at-most-once/UNKNOWN wording, revision-bound ACK and typed machine-checkable vectors plus source/API/mode adoption remain independent delivery obligations. O4 selection is not blanket acceptance of that source or a grant to inject keystrokes. Preserve C27 delivery-first/profile sequence and no live session disturbance. Messenger business completion remains Runtime-owned, and no cross-service SQL transaction is introduced.

### Messenger-only source responsibility

sow: zeomessenger-SOW-31

work_repo remains rodriveracom/zeomessenger. Receiving maintainer zeomessenger owns verified sequential issuer-log replication in its existing separate SQLite, local freshness/revocation/jti operation fence and acknowledgment of applied sequence. Design/source schema and migration interfaces require actual owner adoption and independent Council review. No Runtime table reads, second identity issuer or direct external mailbox writer. Runtime integration belongs to SAME715 revision16; ZEOconnect source requires its own covered source work_repo. Preserve all existing bounded StoreV2, harness, backup/restore and C27 delivery obligations, with no competing harness implementer.


## Actual 17:20 clarification: identity registry and credential state

Exact Architect ans_8e8b5947d5558e11 at2026-10-19T17:20:07.853858Z,
transported by Seats msg-zeo-rt-seats-rt715-architect1720-registry-credential-resolution:

sow: zeo-rt-SOW-715. RESOLVED, no overlap: Runtime's REGISTRY is the single writer of seat IDENTITY (stable ids, canonical names, roles, aliases, session bindings), per the operator's 17:00Z order. ZEOconnect, under O4, is the single writer of CREDENTIAL state only (issuance, custody, revocation), and its signed hash-chained log names registry seat ids and never defines a seat. Messenger verifies a request's credential against ZEOconnect's log and the identity it maps to against the registry. Not a prerequisite for Track 1's first deployment.

The ownership conflict recorded previously is RESOLVED by that actual authority.
Earlier blanket statements assigning identity definition to ZEOconnect or prohibiting
Runtime registry identity writes are superseded by this appendix, never rewritten.
Runtime alone defines stable seat IDs, canonical names, roles, aliases and session
bindings. ZEOconnect alone writes credential issuance/custody/revocation state; its
signed hash-chained log references registry seat IDs and cannot define a seat.
Messenger verifies both the request credential and its mapped registry identity.
Neither an observed label nor a caller-provided binding string authenticates a seat.

This is not a prerequisite for Track1 first deployment, and grants no deployment.
Receiving owners still adopt exact registry/binding and credential-log interfaces,
lifecycle/transaction ordering, freshness, restore and identity-resolution availability
with Runtime down. Those are implementation contracts, not another ownership vote.
Do not invent a synchronous mandatory Runtime call, replica/cache/TTL, pinned key,
account, custody mechanism or install permission to fill that seam. Keep the O4
sequential signature/hash log, pending/applied revocation acknowledgment, local
operation/jti fence and startup/restore refusal requirements, now referring to
credential state instead of defining seat identity. Restore lost-operation UNKNOWN
never authorizes automatic resend. No shared-UID hostile-seat isolation is claimed.

All earlier C27 delivery-first, single-consumed-permit/UNKNOWN, revision-bound ACK,
separate business completion, bounded StoreV2 and C28/S1–S8 requirements remain.
Pure seatdelivery policy writes neither registry nor credentials. Registry inventory
is still partial observer/mailbox labels, not an implemented canonical migration.
Root must adopt exact source base/worktree/exclusive paths/ports/locks before protected
integration. Independent Council/source review, exact-head gates and actual both-client
consumer acceptance remain; this documentary amendment proves none of them.

Runtime own-repository coverage is SAME715rev18; Messenger own-repository coverage
is SAME31rev8. ZEOconnect source still needs its actual own-repository SOW; neither
linked amendment authorizes another repository or a new credential issuer.


## Revision9 — actual bounded data-only harness recipe allocation

sow: zeomessenger-SOW-31

Architect ans_061c3e3737a08f51 and direct issuer instruction msg-architect-20261020T223955Z-d1229d accept this requester-implements contribution. Root now resolves the exact former Runtime-versus-Messenger ambiguity in msg-zeo-rt-msg-zeo-rt-source31-data-only-adapter-exact-allocation-20261020 at22:49:41Z, reproduced completely below. Messenger ans_7cb7ec3be860aba0 confirms no competing harness writer and receives after actual gates/review. This is SAME31, no new mint, no second work_repo or inferred Runtime02 edit. Prior b2d4bf67 harness/14 mutant inputs and all original31 implementation/ownership/identity obligations remain.

Actual covered contributor zeo-rt-review; receiving maintainer zeomessenger; independent Council source review, Root actual operational compatibility and Architect sequence remain separate. ONLY NEW cmd/storeload/qualification_recipe.go, NEW cmd/storeload/qualification_recipe_test.go, and documentation-only adapter section in cmd/storeload/README.md are added to this source partition. Existing main.go/main_test.go remain unchanged. Isolate from contributor head b2d4bf67fcc1040896cf0259a5961445f068c017/tree1a51a8545d7b35d99e2a548bd7e5a459123e9ec5, maintained base927f9980dd0b5632540356063e68f203bd76621a. Owner actual allocation defines typed source interface and refusal predicates; valid recipe is only a proposal and cannot dispatch, attest, qualify or admit anything. Source authoring may proceed now inside these exact files without waiting for documentary carry. Every commit/PR uses sow: zeomessenger-SOW-31.

The entire current source allocation follows as the binding bounded implementation/validation contract. Earlier hypothetical Runtime internal/sshgate edits are NOT allocated, and an existing refusal is not repaired by weakening argv/timeout or borrowing isolation. No current native/source tests, command, service/adoption, source-qualified harness or full measurement acceptance is asserted by this filing. All decisions/ruling requests recorded in this amendment are filed in this chain: yes.

### Supported full Runtime allocation, exact transport body

Subject: source31 accepted contribution: exact Messenger adapter allocation for issuance; operational route separate
Priority: p1

sow: zeomessenger-SOW-31 rev8; pending issuer additive adapter coverage

Runtime receiving allocation: data-only Messenger harness qualification recipe

Authority: actual Architect ans_061c3e3737a08f51 accepts requester-implements, Messenger receives, zeo-rt-ledger issues coverage, Council reviews. Messenger ans_7cb7ec3be860aba0 reports no competing harness writer. These supported owner copies were read at /Volumes/ZeoWork/zeo-rt-review/qualification/delivery-recovery-20261020/ISSUER-REPLY-2247.txt. This allocation defines the interface; it is not an issued amendment or an execution grant.

Repository rodriveracom/zeomessenger. Contributor zeo-rt-review; receiving maintainer zeomessenger. Existing contributor branch zeo-rt-review/storev2-synthetic-harness-20261019 at b2d4bf67fcc1040896cf0259a5961445f068c017, tree1a51a8545d7b35d99e2a548bd7e5a459123e9ec5, maintained base927f9980dd0b5632540356063e68f203bd76621a. Root independently read HEAD/tree and clean status. Allocate only NEW cmd/storeload/qualification_recipe.go, NEW cmd/storeload/qualification_recipe_test.go and a documentation-only adapter section in cmd/storeload/README.md. Both new paths independently confirmed absent. Existing main.go/main_test.go and 14 mutant inputs remain unchanged by this slice. Contributor chooses isolated branch/worktree from this exact contributor head; no second harness implementer or foreign-repository edits.

Interface: pure Go typed QualificationRecipe and ValidateQualificationRecipe, no CLI flag, launcher, subprocess, filesystem/network access or installed command. Versioned data names requested repository/head/tree, full library source head, operation enum ORACLE_RACE or SMALL_HISTORY_SMOKE, exact argv array, and requested finite execution/cleanup/output/disk/CPU/memory bounds. Fields are requests, never attestations or grants. No credential, signing key, endpoint, SSH destination, arbitrary environment or arbitrary shell command. Unknown schema/operation/fields, missing identities/limits, malformed hashes, conflicting identities and inconsistent bounds fail closed. JSON decoding rejects unknown fields, trailing values and duplicate keys. Do not serialize Go duration as an ambiguous bare number: use positive integral milliseconds with checked conversion/overflow; no unstated maximum becomes owner policy.

ORACLE_RACE retains the exact original argv go test -count=1 -race -timeout 60s ./cmd/storeload. No removing, rewriting or silently retrying the refused timeout tokens. Its finite internal timeout must fit strictly inside requested outer execution plus separately positive cleanup budget. SMALL_HISTORY_SMOKE is an unadopted data variant: omit its argv until Messenger supplies the exact binary/flags and the executor owner binds actual binary/source. Return unsupported/unbound, not an inferred command. Owner-supplied ceilings are separate validation inputs; absent or inconsistent ceilings refuse; requester cannot promote requested values to actual worker capacity. Required isolation is stated as an unmet requirement, never inferred from a seat string. Recipe validation success means valid proposal only.

Refusal tests: missing/zero/negative/overflow bounds; deadline/budget inconsistency; wrong or partial source identities; unknown/trailing/duplicate JSON; extra/duplicate timeout, -exec, external package, traversal, shell argv, altered oracle argv; unbound smoke/owner ceilings; invalid recipe never starts anything. Tests must distinguish syntactically valid request from absence of an execution grant. No need to invent a generic executor interface, fake signed receipt, new authority token, owner principal or operational registry.

Existing Runtime internal/sshgate/client.go reports none-slice1 and rejects the original timeout argv. No edits allocated there, to Command, Scheduler738/745, Runtime registry, Pomar policy or installed binaries. Parser work cannot supply missing isolated execution. Original job.unsupported-command remains immutable; no retries via new argv/actor/host. Full work/resource measurement gaps remain INCOMPLETE.

Execution dependency: actual worker owner must provide exact existing supported isolated route, current maintained source partition/implementer and an adopted source/principal/resource/cleanup admission contract. That obligation remains Root receiving plus Architect sequencing; missing owner input is not solved by this adapter. If operational adapter work is required, request separate owning-repository coverage and non-overlap partition before edits. Keep the existing Pomar738 qualification obligation; no duplicate execution/job or assurance borrowed from c2e7.

Validation/acceptance: contributor authors only after issuer confirms exact covered files; no local candidate execution outside admitted worker. Independent Council review, admitted exact-head refusal/race tests and guard-specific mutants, repository verify/verify-publish gates as applicable, trusted publication and Messenger receiving remain. Actual bounded smoke/full matrix later retains original FAIL/INCOMPLETE outcomes. This document claims no implementation, admission, measurement or usable harness acceptance.
