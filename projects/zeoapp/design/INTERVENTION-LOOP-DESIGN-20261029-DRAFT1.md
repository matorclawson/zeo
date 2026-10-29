sow: zeoapp-SOW-34 rev13, operator intervention-loop extension of 2026-10-29

# Operator intervention loop: design draft 1

Status: proposal for owner input and Council design read; no implementation approval inferred. Evidence cutoff: 2026-10-29, initial response to Architect20:26Z. Owner: zeoapp generation1, Codex/OpenAI session01a101c3-4a96-7933-b7b7-7914d9da286d.

## Outcome and authority

Rod sees uncertain ERP work under Needs you, opens the evidence, requests Locate work or Request checkpoint, sees delivery and accountable response, and sees a changed card only when App independently observes the matching artifact. A reply saying done cannot close it. Evidence observed by the source must reach the view within300 seconds when collection is functioning; old source evidence remains old after refresh. Missing collection visibly breaches freshness rather than manufacturing progress.

Binding source: /Volumes/ZeoWorkCS/zeo-evidence/architect/threads/DIRECTION-zeoapp-operator-intervention-loop-ephemeral-cards-2026-10-29.md SHA256 da3cead5bc77ac7540a4504735e095c2dbac889efc73fb900571239a62640945. Extends the26Oct web-first/Mantle/card mandate. ZeoApp owns the sole durable intervention record; source services retain their facts, policies and actual operations. Council reads data/action/card design BEFORE code. Design due Council/Architect30Oct12:00Z; first source loop/tests31Oct18:00Z. Live use follows separate v0 activation; existing C1-C6 holds are preserved.

## Durable data and field ownership

App stores intervention requests and append-only revisioned events transactionally, plus bounded derived source snapshots. It does not create a replacement project/seat/work registry. Candidate SQLite implementation reuses App service/store patterns; schema/migration and custody await review. No reset of existing conversation, usage, review or chart stores.

| Field group | Authoritative owner | Contract requirement |
| --- | --- | --- |
| project_id, seat_id, actor_id, assignment_id and alias relationships | Runtime/Seats with project owner | Stable opaque references; distinct entities, explicit resolution source/revision; unresolved ERP alias blocks targeting |
| assigned_work | assignment owner | assignment ref, scope and current revision; separate from observed actor execution |
| actor_availability | Runtime/Seats | observed actor/session and source time; running alone never proves progress |
| reported_blocker | reporting owner | attributed report, dependencies, release condition and receiving acknowledgement |
| observed_progress, delivery_stage | Controlling/source observations | artifact evidence and coverage; product outcome separate from administrative activity |
| artifact | owning repository/service | kind, repo, branch, exact commit/PR/deployment/local locator, visibility and observed revision; local-only is not published |
| freshness | each source | observed_at, fetched_at, coverage, error/conflict; unavailable/stale remains visible |
| commitments/forecasts | accountable owner | distinct type, deadline/timezone, scope and evidence; estimates are not promises |
| intervention record and event revisions | App ONLY | request_id, issuer, target refs, action_type, evidence snapshot refs, completion predicate, deadline, lifecycle facets, completion evidence |
| action authority | Connect plus operation-owning service | current principal/subject/action authority checked at dispatch; card/model output supplies none |
| delivery/reply receipts | Messenger | request correlation, durable message identity, delivered/acknowledged/uncertain state; App retains references, not a second mailbox |
| due/escalation notifications | Agenda | subscribes to App id/revision/deadline; idempotent reminders are events on existing request, not a competing request state |

Intervention record proposal: request_id UUID; revision integer; issuer principal ref; target object(project_id,seat_id,actor_id nullable,assignment_id); action_type enum; created_at; deadline nullable; evidence_snapshot(refs,source revisions,coverage); completion_predicate(type,required artifact scope); delivery(state,message_ref); response(state,reply_ref); outcome(state,evidence_refs,verified_at); escalation(event refs); last_event_id. Unknown values explicit, never inferred from names or prose.

Lifecycle is multiple facets, not one misleading linear flag: delivery pending/delivered/uncertain/refused; response awaiting/acknowledged/evidence_returned; outcome open/verifying/verified/failed/cancelled. Deadline overdue is independent. Out-of-order events retained by source id and request revision. Acknowledged never means accepted/completed. Only a matching completion predicate plus independent evidence yields verified.

## Eight actions and completion conditions

| Action | Completion evidence |
| --- | --- |
| Locate work | Correlated structured response identifies exact assignment and artifact location or explicit no-artifact state; App resolves accessible artifact metadata independently. Local location remains local-only and may raise checkpoint follow-up. |
| Request checkpoint | Checkpoint for exact assignment/revision appears at expected permitted publication destination, with exact commit/PR state and independently observed contents. A draft branch is labelled branch; merged acceptance requires merged evidence if predicate specifies it. |
| Request update | Structured current state from accountable owner, covering requested fields and evidence freshness; unknown fields remain unresolved. |
| Explain blocker | Attributed blocker with dependency owner, release condition, evidence and acknowledgement status; absence of acknowledgement stays visible. |
| Request unblock | Dependency-owning service reports actual release condition satisfied and App observes applicable outcome; asking another seat alone does not complete. |
| Verify delivery | Independent observation satisfies named consumer acceptance predicate; implemented/tested/reviewed/merged/installed/accepted remain separate. |
| Request recovery plan | Accountable owner supplies scope, executable next action, dependency/owner and commitment versus forecast; it is plan acceptance, not recovered delivery. |
| Escalate | Existing request is routed to authorised escalation owner with correlated receipt. Underlying request stays open until its own completion predicate; no duplicate original intervention. |

First implementation activates only Locate work and Request checkpoint after design review and supported authority. Remaining action ids may be displayed as unsupported with reasons until their owners/contracts exist; no text-generated operation executes.

## Typed action API proposal

GET /api/interventions and GET /api/interventions/{id}: authenticated derived Needs you lists/detail, bounded pagination, source timestamps, coverage and revisions. GET /api/interventions/{id}/events: ordered App revision cursor with resume and deduplicated event refs. These are proposed App routes, not installed endpoints.

POST /api/interventions accepts typed action_id, canonical subject refs, expected_subject_revision, evidence_snapshot_ref, deadline and idempotency_key. Server resolves issuer from authenticated context, validates CSRF/origin, supported action and current Connect authority, resolves target identity, rereads current state. If already satisfied, return existing verified evidence without sending. Stale subject ->409/current card; missing authority ->403; unresolved target ->409; missing live owner binding ->503 with explicit unavailable state. Tailnet read-only viewer identity by itself does NOT authorise sending or waking.

Within one durable transaction App inserts request+outbox and enforces unique issuer/subject/action/completion-scope active dedupe and idempotency-key/content digest. Same key/same content returns original; same key/different content is conflict. Duplicate mobile taps/concurrent workers cannot create two interventions. Dispatch after commit uses same persisted Messenger correlation identity. On uncertain send, reconcile exact original delivery before any resend. Crash between send and local receipt must not make a new request. No auto-renewed deadline or escalation on every refresh.

Structured reply ingestion is an authenticated owner-adapter operation, not arbitrary browser-supplied completion. Validate request/target/message correlation, schema and revision; persist raw reference and bounded typed fields. Independent artifact observer reads allowed source through supported credentials, limits redirects/size/hosts and rejects fabricated/stale/mismatched/cross-assignment evidence. No arbitrary URL fetching or local path traversal from model text. Immutable revisions and superseding observations remain auditable.

## Six situation cards and rendering seam

Needs you groups: needs a decision; needs follow-up; waiting for response. Each card has plain problem, short evidence, owner, one primary supported action, accessible details. Situation selects work-location, checkpoint, blocker, decision, request-status or outcome. Revisioned durable request survives card removal/reissue. Standard navigation remains directly usable without conversation.

Required semantic payload shared by six cards: subject_ref, subject_revision, request_id when present, evidence_refs, source freshness/coverage, supported_action_ids and one primary action. These are SEMANTIC REQUIREMENTS pending exact zeocore registry mapping, NOT a new wire schema. Current exact registered envelope and JSON examples are deliberately not invented: zeocore was asked for repository/head/path and six-component claim. Council packet must include valid JSON for all six using that actual contract before design is considered complete. Unknown-key/unknown-component handling and text fallback follow zeocore validator. No arbitrary HTML/script, generated instructions, model-supplied authorities or model-made action buttons.

Deterministic exception rules choose cards without Mantle calls. Mantle can explain the same facts or guide selection through supported typed tools, with existing managed-worker budget/custody rules retained. Current managed worker is not live; labelled fakes test it without borrowing keys, launching obsolete environment-based worker or blocking deterministic read/first loop.

## First ERP loop and tests after Council read

Use one canonical ERP assignment resolved by Seats/project owner, not an assumed equivalence between zeoerp and zeoerp-maintainer. Controlling raises unknown/local-only work observation. App selects work-location card. Operator authorised Locate work -> App durable request -> Messenger receipt -> structured ERP response -> App verifies location. If only local, checkpoint card offers Request checkpoint; App tracks it to publication and independently reads exact artifact; request-status changes to outcome card within300s of source observation under functioning collector. Show source lag separately from transport/render lag. Offline view says stale and retains existing request.

Source tests with deterministic fake services/clock cover: canonical alias ambiguity refusal; stale revision and revoked authority on click; concurrent taps; idempotency conflict; crash before/after send and unknown-delivery reconciliation; unrelated/wrong-target reply; done without evidence; inaccessible/local-only artifact; mismatched commit/assignment; publication independently observed; overdue escalation on original id; out-of-order/duplicate events; restart/replay durability; stale source timestamp after refresh; card update budget<=300s and visible overdue collection; no model call needed; unsupported card/action refusal. Fakes are labelled, never reported live integration. Native/full gate uses admitted UID504 venue and current controls, never matormini candidate execution or old clock-unqualified controller reuse.

## Dependencies, decisions and continuation

Exact input requested: zeocore registered card/action contract; Messenger correlation/reconciliation; Connect action-time authority; Controlling observation shape; Seats ERP identities/wake; Agenda subscription; Rasa managed tool seam. Request refs: msg-zeoapp-app-interventions-card-contract-20261029; msg-zeoapp-app-interventions-source-contracts-validseats-20261029. An earlier send with unregistered zeoagenda recipient was refused422; corrected send uses zeoagenda-maintainer and was STORED. No hidden duplicate job.

Acceptance for next increment: replace semantic card requirements with actual existing-contract JSON for six cards; pin every upstream contract and annotate live/missing/fake status; agree reply and authority interfaces; send complete design to Council through Ledger and Architect before30Oct12Z. No code until design read. Operator required source dates accepted in ans_ea196af18e8f6564. Existing Messenger wakes continue this work on owner inputs; no native job running. v0 source merged PR130; deployment C1/C4/private-boundary evidence remains Root-owned, C2 communication received and C3 actual operator admin path recorded without inventing SLA. These do not block design or fake source tests after design review.
