sow: zeoapp-SOW-34 rev13 operator21:26 task/intervention extension

# Binding21:37 joint-task rulings: App disposition

Actual primary msg-architect-architect_task_design_rulings_213750 at2026-10-29T21:37:53.811924709Z. Governs newer design over incompatible terminology in earlier draft1, task/day draft, joint-owner join and class addenda. Preserve those records with historical cutoff; include this explicit precedence in single30Oct12Z Council packet. No implementation or activation inferred.

## One minter and exact revision identity

NEW requests TO OR FROM operator: App alone mints canonical durable request id wi_ followed by a ULID. The id IS work_id and intervention id; no compatibility alias TABLE or second Agenda Todo. Replaying the same authenticated creation identity/content returns the same persisted work id, never another mint. Same key/different content conflicts; unknown external result reconciled before retry. Minter uniqueness/restart/crash controls and storage transaction require meaningful source tests after Council read, not execution here.

Pre-existing work retains its source id (SOW id, repo#PR, commitment id). Exact shared WorkRef is {work_id,source_ref,revision}. revision is the ARTIFACT DIGEST, not an integer or modified label. Approval binds work_id@revision. Remove work_revision as an invented competing field in joint schema; adapters may preserve source counters under their correctly named provenance but never interpret them as approval revision.

App work artifact schema/digest scope must be frozen explicitly in Council packet: exact immutable reviewed artifact identity/content and typed decision choices/target artifact references, not title or current page text. Changed reviewed artifact digest cannot inherit prior approval. App re-resolves trusted artifact content/ref before accepting answer; browser/card digest cannot assert its own match. Source absence/unreadable/corrupt/mismatched artifact means not ready/unverified, never a fabricated digest. Digest is immutable content identity, not monotonic time/cursor. Full digest algorithm/encoding and canonical hashed bytes must be explicit (current artifacts SHA256), no truncated commit/timestamp substituted.

Keep separate App durable event_sequence/record counter, source/subject/assignment versions, timing_generation, schema version, Core WidgetUpsert presentation revision and request/message idempotency keys. Evidence-only update may advance event sequence without changing reviewed artifact digest or timing intent. Timing_generation advances only temporal intent; plan/session reorder alone never constitutes approval or verified completion. No cross-comparing digest lexicographically to a numeric counter. Snapshot/cursor replay/gap semantics preserve both artifact identity and ordered App events.

Canonical wi_ULID contains underscore and standard ULID letters may be uppercase. Do not coerce/lowercase/remint it to satisfy existing lowercase widget/Ident grammar; work_ref is opaque canonical id, Core presentation widget_id has separate compliant identity. Pre-existing repo#PR IDs also need a work-id grammar distinct from short Evidence OwnerRef. Short data/evidence refs may point at canonical records rather than truncate canonical IDs. No candidate model executed; final registered model must cover these exact forms and refusal tests.

## Owners, no duplicate work

App owns request/answer/approval records. Agenda owns day allocation/sessions/timing and task-model design, projects same work id. Controlling owns observations and verified-resolution VERDICT, not App mutation of approval/answer. Connect owns operator-authority check. Core owns registered card schema+renderer. Preexisting source owns its work/artifacts; App does not import a new authoritative copy. A schedule, ACK or actor event never independently resolves work; final report cites actual predicate evidence.

## Authority names and strict boundary

Rename exactly TWO proposed new delegation class values BEFORE migration: operator.read and operator.act, replacing intervention.read/intervention.issue everywhere prospective (code/SQL/fixtures/documentation/registration), not adding four coexisting classes. Old source names not active/granted and historical notes retained as superseded. Existing Connect SQL CHECK/register/grant/token/service/wording audit, NEW migration/PG17 receipt and Council migration-read requirements unchanged. Owner-role checks plus exact App configured operator delegated-sub D1 remain required for EVERY relevant operator read/act call; a second owner SAMEorg still refused by App. Missing actual config/delegation/registration/pins fails closed.

operator.act covers a CLOSED list: eight interventions, HIS NAMED reserved decisions, approvals of HIS own content. Not all arbitrary operations/decision strings or any seat-owned content. Names/types/target policy supplied by authoritative task contract; absent named action binding is unavailable/refused, no generic text executor. App compares exact work_id@revision and approved operation semantics before effect. Source owner rechecks its operation policy. Connect generic valid:false leaks no reason and not_verified blocks; no owner-allowable operation class or grant/activation created.

Ordinary scoped seat operations (create request, acknowledge assignment, report blocker, submit evidence, plan OWN day) use REGISTERED SEAT IDENTITY from Seats at App/Agenda backend, not a Connect browser-delegation class. Authenticated requester/owner/delegate role and target scope decided there with refusal tests. Never trust seat header/body/sharedUID/fixture marker/queue as identity. Actual D1 issued/adopted pins/current authenticated service route still unavailable, so labelled source fakes remain separate from live acceptance. A seat cannot self-declare delegate, target another owner, mark approval/release, relabel intervention as ordinary task or expose operator-private intervention data. Retain scoped requester waiting projection distinct from reserved operator read. No invented ordinary-task Connect class or bypass.

## Core sequencing and real-loop date

Real registered Core cards mandatory; own App-only renderer not completion. Core S1 schema/registry/fixtures/tests receives Scheduler priority immediately after Friday Council read AHEAD of voice gates, superseding owner21:33 voice-ahead expectation. This is priority sequencing, not admission to execute unready source/no tests or waiver of required gate/review/merge. Core sends Architect actual earliest gate-ready time after design read. Core S2 renderer remains needed for actual phone flow; priority of S1 alone does not prove live rendered surface.

Real three-task phone loop target31Oct18Z stands IF S1 gated and merged by then; otherwise loop runs FIRST HOUR AFTER S1 MERGES, with actual authority/renderer/live readiness honestly verified, not fake substituted acceptance. Architect communicates actual time to operator Friday30Oct18Z. App cannot promise S1 gate/merge or conceal other actual prerequisites; report concrete conflicts through existing owner path. Earlier ERP source/fake test target remains31Oct18Z and distinct from real phone acceptance. No new job/native allocation/source edit started here.

## Tests required in the Council acceptance plan

- Create same operator request with repeated/concurrent/unknown-reconciled key produces one wi_ULID, no second Agenda id or alias row; preserve preexisting source ids.
- Canonical work_id with uppercaseULID/underscore and legitimate source ids survives card/projection/round-trip unchanged; no lowercase identity collapse.
- Approval exact artifact digest accepted only for reviewed work id; changed digest/ref/options/current predicate refused. Ordered event counter never used in approval digest comparison; benign planning/evidence events do not silently transfer approval or duplicate timing.
- Every operator.read/act exact person test; sameorg SECOND owner valid:true denied; missing config fails closed. Closed named operation/ref refusal; unknown class names not accepted.
- Ordinary seat identity forged/stale/missing/crossorg/crossowner or unauthorized delegation denied; legitimate scoped request/ack/blocker/evidence/selfday accepted; no source fake becomes live authority.
- Real Core cards and actual phone operation/Agenda sameid update/Controlling independent release measured; schema-local/gated/merged/installed/consumer accepted distinct.

Continuation: single working packet and original owner threads; no extra general permission vote. Joint-owner correction msg-zeoapp-app-2137-ruling-contract-realignment-20261029 sent to Agenda/Controlling/Connect/Core/Seats. Source only after Council design read. Actual issuer/live authority/installed App/three task artifacts remain named owner prerequisites, not erased by ruling.
