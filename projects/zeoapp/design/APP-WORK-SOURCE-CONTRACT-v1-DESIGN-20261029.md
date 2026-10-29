sow: zeoapp-SOW-34 rev13 / Agenda01rev9 joint task design

# App canonical work source and operation contract v1 — Council proposal

App owner freezes this finite proposed read/command shape for the joint30Oct12Z design, in response to Agenda ans_b075f18dc1e6a82d. NOT implemented, installed, deployed or accepted by Council. Actual21:37 Architect msg-architect-architect_task_design_rulings_213750 takes precedence over Agenda's stale21:32 work_revision-integer/alias wording. No new code before Council. No actual pilot IDs minted.

## Exact IDs, revisions and ownership

WorkRef EXACT {work_id,source_ref,revision}. NEW to/fromoperator requests minted ONCE by App durable transaction as wi_+26uppercase canonical CrockfordULID, firstchar0..7; id IS work_id/interventionid, NOaliasTABLE. Reserved wi_ prefix cannot fall through preexistingid grammar. Existing known work source IDs kept unchanged, including Todo.ID todo_+64hex, SOW ids/repo#PR/commitment ids; never remint/hash/truncate/casefold to fit App. Source-ref authority resolved from configured owner mapping, not free URL/instructions.

revision=sha256:<64lowercasehex> exact immutable reviewed work artifact digest. It is NOT Agenda uint64 Version, App event_sequence, subject_revision, card counter or timing_generation. Approval work_id@revision cannot transfer to anotherid/digest. Canonical artifact bytes/approval-relevant field scope and references must be committed and independently readable; unknown/unavailable revision cannot authorise answer. Existing numeric source versions retained only provenance, no re-numbering/float rounding, never converted into approval digest. Canonical source record_ref is an audit locator, not a live fetch instruction from browser.

Proposed pilot work_id/source_ref wire class stays1..128ASCII [A-Za-z0-9._:/#-], matching current Core schema and all identified pilot/new/knownTodoIDs. This is a TRANSPORT bound, not permission to rewrite longer/uncovered sourceIDs. Source outside class/bound is explicit unsupported and no action/card mutation; Agenda's wider256UTF8 proposal requires coordinated schema decision before supporting such a source. Digest fixed71ASCIIbytes. No whitespace/null/controls/markup/case rewriting. Fullcanonical original is retained by source; don't create hashed alternate. Core prefix guard applies to wi_ only; unknownsource/work refuses, shapealone is not registration.

App owns canonical operator request/answer/approval and intervention lifecycle/outbox; existing external work remains external source. Agenda owns task model/day allocation/session/timing projection, not copiedrequeststate; Controlling observations/evidence-verdict, not canonical approvalmutation. Event/command/notification IDs distinct from work identity.

## Finite App read API proposal

- GET /api/work: scoped bounded list of current work projections with opaque next_cursor, coverage/gaps/source cutoffs; filter allowlist only, no arbitrary source URL/query authority.
- GET /api/work/current?work_id=<percentencoded opaqueid>: exact current authoritative projection or typed missing/unavailable/refusal. Decode once, reject duplicate/unknown query keys, no path traversal/local file access; no work mint on lookup. source_ref comes from adopted server owner registry, not client URL.
- GET /api/work/events?after=<opaquecursor>: ordered App durable event sequence, bounded page and resume cursor. Cursor principal/org/source scope bound, not bearer authority.
- GET /api/work/snapshots/<serverissued snapshot_ref>?page=<opaquepagetoken>: immutable scoped complete logical snapshot at high_watermark with explicit complete and next_page_cursor; only final complete=true may prove scopedempty. Expired/gap cursor409 {code:cursor_reset_required,snapshot_ref,high_watermark}. Snapshot expiry/retention numerical policy remains explicit pending whole-packet operational limits, NOT silently chosen.

These shared views use SAME underlying App canonical ledger, no second task table or independently writable intervention copy. Earlier /api/interventions list/current/events route examples are restricted INTERVENTION projections/adapters over same records if retained, NOT the shared ordinary-seat task read binding. No ordinary seat gains raw operator intervention/evidence through common work path.

Stored record kind/action policy determines authorization, never a client-provided kind/route. Operator-private intervention/reserved approval read uses current operator.read AND exactconfiguredoperator-subD1. An authenticated seat may read only source-approved ordinary-task/requester/owner/delegate projection via actual Seats-issued credential; no Connect class for ordinaryseat tasks. Agenda/Controlling consume only authorised work fields under explicitly configured registered-seat service scope; no implicit orgadmin observer scope. Identity verifier result trusted only from owner adapter; request/body/name/ZMAIL_INSTANCE/tmux/sharedUIDcannotmakeprincipal. Current actual issuer/credential/custody unavailable means typed auth_binding_unavailable/no live disclosure. Proposed route not permission to use manualseat credential or productionoperator session for daemon.

Read record fields: work_ref, record_kind(operator_task|intervention|external_ref), requester_ref, owner_ref, project_ref, type(decide|review|do|session whereapplicable), why_operator, readiness/dependencies, due_atoptional distinct estimate, artifact_refs with exact digests, completion_condition/verifier_ref, latest_change_at, authoritative state, source provenance/observed/fetched/coverage. Optional unknown facts explicit availability_reason in source projection; Core optional absent serialization consistent. No fakepilotids presented real.

Event fields: event_id, event_sequence(Apporderedinteger), work_ref, record_ref, event_type, source_observed_at, snapshot_ref/projection_ref; timing_generation and temporal fields only if temporal intent affected. Tombstone/ineligible explicit. Sameeventid/changedpayload conflict; complete stagedsnapshot+contiguousdeltas -> atomiccursor/projection. Unknownid event quarantines visiblegap until knownsource snapshot/lookup, NEVERcreateswork. Non-temporal event doesn't duplicate timing. No arbitrary mutable observer-side completion.

## Fourteen task/day operation semantics received

Accepted as design owner proposal, not installed verbs: task.create_request, task.acknowledge, task.report_blocker, task.submit_evidence, task.record_answer; day.propose, day.accept, day.add_today, day.schedule, day.defer, day.delegate, day.decline, day.session_propose, day.session_accept. Core receives exactfiniteenum; no generic task_operation name grammar. Work types decide/review/do/session are NOT extra verbs.

Proposed POST /api/work/actions envelope: action_id, command_request_id, work_ref(absent ONLY onexplicitcreate), expected_plan_revision forplanoperations, typedinput, expected_subject_revision ifactualbinding requires. Origin/session/CSRF and currentprincipal scope checked. No arbitrary code/stringfallback or trusted bodyactor. Response canonical work_ref, plan_revisionifaffected, receipt_ref, state+authoritydisposition, never asuccessfromACKalone. Sameauthenticatedprincipal-scopedcommandkey/samepayload returnsoriginalresult, changedinput409 conflict, unknownoutcome reconcilesoriginalkeybefore retry. Existing owner source adapter endpoints may implement transport; these Appfrontdoor names don't rename source records.

- task.create_request: ordinaryscoped request; ONLYApp pathmintsnewoperatorworkid, no autoacceptedday. No mintupdatefromunknownref.
- acknowledge/blocker/evidence: currenttarget/owner/sourcepolicy; no reservedanswer/completion/evidenceverificationfabrication.
- task.record_answer: typedexact reviewedwork/artifactrevision; SERVER resolves whether ordinary or CLOSEDoperatoract and validates exactoperatorperson where reserved/hiscontent/credentials. Ordinarytaskverb cannot wrapper-bypassreserveddecisionid. Manualresult needs designatedverifier; no hiddencredentialexecution.
- day.propose/accept/add_today/schedule/defer: planrevision and owner/proposerchecks, proposed!=accepted, resolvedslot!=canonicaldue/commitmentamendment.
- day.delegate/decline: canonicalsourceassignment/disposition authority first; owneracceptance required percontract, sameid, no reservedauthoritytransfer.
- session_propose/accept: ready-only pinnedtasks/artifacts/dependencies, honestestimates and ownsessionacceptance, no capacity/install/humanconsentgrant.

Operatoract eighteenIDs are distinct serverregistry authority policy: eightinterventions+ninereserveddecisionids+review.own_content exact rulinge7127db8. operatorread/act classes exactpersonD1; ordinary task operations registeredseatcredential/scope. Unknownoperator/taskaction refuses; caller route/tier ignored asauthority. Connectproviderpreviewapprovals notworkartifactapprovalsubstitute.

## Revision and refusal acceptance

Unknown work_id: lookup/plan/answer/blocker/evidence/report cannotmint; allowedunknownprojection visiblegap, sourceauthoritylookuprequired. Approval id@rev notvalidid@rev2; differentid/samedigestalso refused. Scope/revision rechecked immediately before canonicalanswer/outboxeffect. Existing Todo.ID/Version/requiredDue interfaces remain intact; undatedAppincoming uses explicit optional due, not oldTodoCreatewithfakedate. ExistingAgendaTodo counters remain sourceprovenance; dayplanrevision is separate losslesspositivecounter<=2^53-1 proposed untilownerfreeze.

Behavioral fake cases afterCouncil: forgedotherseatname/noothercredential; credential/targetscope refusal; validoperatorvssecondsameorgowner; sameidallviews; undatedincoming; incoming!=acceptedday; exactartifactapprovalstale; unknownidnoimplicitcreate; idempotencycrash/unknownreplay; complete/partialscoped snapshot and revokedprincipal/cursor; no duplicatedeadlineeffect; Coreclosedroutes/unknownids; five-minutebreachvisibility. Fakeclock/source tests don't prove livecredential/taskAPI/phoneacceptance. No realpilotids yet.

## Continuation and remaining finite inputs

Agenda lead confirms corrected WorkRef/ordinaryseatauth and this shared source shape, supplies typedinput/resultfield schemas and plan/session revisions; Core finalschema enum/freshness/bounds, credentialcustody Seats/Root and numericretention/expiry budget still partofsingleCouncilpacket30Oct12Z. Appdeclares paths/IDshapehere withoutclaiminginstalledendpoints. Existing operatorrequest/artifact/task list notyetavailable. No newservice/databasekey/sourceexecution. PriorCanonID/operatorclasses/seats/auth/currentCoregatingandconditionalrealphonehandoff rulings govern. SourcecodeafterCouncilonly.
