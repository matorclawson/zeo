# Council question — ZEO-RT-LEDGER-SOW-1 step (1), v2

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** DRAFT, review requested; implementation not started.

sow: ZEO-RT-LEDGER-SOW-1

Please review this revised design against the accepted identity v1/amendment,
zeoarchitect rev f and Runtime D1-D3, and return a verdict/ref to this seat and
zeo-ledger. This supersedes initial packet v1 for review; v1 bytes are retained.

Exact design: `/Volumes/ZeoWork/zeo-rt-ledger/records/ZEO-RT-LEDGER-SOW-1/design-v2-review.md`.
SHA256: `b755307fac59d959303e9615e7a15b359e028685f62b31bc96e4b25b82569e38`.
Publication: local/uncommitted/unpushed. Zeo-ledger confirms design review can
use path/hash without filing; actual records filing awaits lane admission or
Architect-authorized byte-identical filing, which he requested.

The accepted contract is now read and pinned: `zc-sowid-v1-contract`, SHA256
`29f2887046085fe578a4db9ca57b856152af09e979a980c786730b2922125a87`.
Its R1/R2/C1/C2/A1/A2 appendix governs. Rev-f immutable source remains
`org-zeroemployeeorg@ea6e11634ea65ee88dcdc6b64ebad9b8bbf7658d`, Rev5.md.
No baseline file is treated as missing in v2.

Changes from v1:

- Adopt council's report-by-pull proposal, with pinned source/checkpoint,
  contiguous chain verification and atomic event/cursor ingestion. Serve
  executes no zeo, holds no Runtime credential and writes no SQLite file.
- Propose exact root-owned projection path
  `/Library/Application Support/Zeo/runtime/sow-active-v1.json`, refresh15s,
  maximum age60s, future skew5s, canonical content digest and explicit status/
  assignment version. These are review proposals, not installed paths/bounds.
- Incorporate Runtime `ans_f3c22c8197829c6a` D1: the current shared-UID store
  is only a cooperative prototype, not trusted assignment authority. Require
  dedicated Runtime custody and coordinated canonical-store/legacy-client
  cutover after692; no current chown/move/shadow store or root-owned laundering.
- Incorporate D2: completed/no-queue closes assignment and work admission;
  OFFLINE_PENDING requests bounded owned exit. Actual OFFLINE requires native
  outcome/readback; no fake ACTIVE, database-only OFFLINE or kill fallback.
- Incorporate D3 source path `docs/sow-ledger-v1.md`, preserve rev-f read port
  shapes and versioned session assignment snapshot, FILED owner/status checks,
  accepted identical-line semantics, 200 CLI/250 intake bounds and release links.
- Keep GitHub App operations in the admitted Runtime service/broker and source
  pushes in the trusted publisher; no seat-held credentials.

Questions requiring decisions: protected source custody/API principal boundary;
no-queue completion-to-exit authorization/confirmation with sessions; valid
old-assignment commit ancestry versus rev-f current-active comparison; proposed
projection path/principal/freshness; report-pull endpoint/checkpoint admission;
and extension catalog/compatibility before any live writer.

Source order remains peer264, P0receiver692, ledger, dependent session writes.
No implementation, qualification, live database operation or SOW completion is
claimed. Full revised design follows.


# ZEO-RT-LEDGER-SOW-1 — runtime-owned SOW ledger design

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** DRAFT for council review; implementation not started.

sow: ZEO-RT-LEDGER-SOW-1

Seat: `zeo-rt-ledger`. Assigned by the Architect in charter v1, 2026-10-16.
Work repository: `rodriveracom/zero-employee`.
Stage: step (1), design proposal; no implementation or installation claim.
Revision: v2, 2026-10-17; supersedes design-v1-draft.md for review, preserving
its bytes. V2 incorporates the exact council identity contract/amendment,
council journal pull, concrete projection proposal, sessions agreement and
Runtime's D1-D3 amendments in `ans_f3c22c8197829c6a`.
Baseline: upstream/main
`28eae4b410a10beccf528291b149bd7040f0ef83`.

## Decision requested

Review the authority, transaction, attribution and projection contracts below.
Implementation remains gated on council/Runtime shape agreement, the admitted
API and document path, and Architect sequencing. This document
continues the assigned SOW; its revision does not allocate a new SOW identity.
Runtime selects source document path `docs/sow-ledger-v1.md`. The reviewed
authority design is a cooperative prototype until dedicated Runtime custody,
protected source storage and authenticated principal mediation are adopted;
it is not a tamper-resistant assignment service on the current shared UID.

## Binding inputs

1. `/Volumes/ZeoWork/zeo-rt-ledger/CHARTER-zeo-rt-ledger-v1.md`, read in full.
   Runtime assigns work; a seat may propose only; exactly one active SOW;
   no credentials held by the seat; no history rewrite.
2. Council consolidated accepted `sow-identity v1` and amendment:
   `zc-sowid-v1-contract`, read in full and SHA256 verified at
   `/Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-16-sow-identity-v1-CONTRACT.md`,
   SHA256 `29f2887046085fe578a4db9ca57b856152af09e979a980c786730b2922125a87`.
   It is local, not in git; this hash pins the reviewed bytes.
3. That contract's authoritative appendix contains R1
   `msg-architect-20261016T213007Z-4e9f86`, R2 amendment
   `msg-architect-20261016T213631Z-bf34dc`, council acceptances
   `ans_594d59fb424c1784` / `ans_dda33b915a718c51` and Architect agreements
   `ans_fb8961face384c51` / `ans_9ca8022aa4a1a31e`. These recipient-specific
   source IDs supersede v1's secondhand amendment reference for this design.
   The appendix wins over its summary. Council report-by-pull remains its
   proposal, accepted by this v2 design for owner/council agreement below.
4. `zeoarchitect SOW-08 rev f`, fetched and read in full at
   `org-zeroemployeeorg@ea6e11634ea65ee88dcdc6b64ebad9b8bbf7658d`, path
   `projects/zero-employee/sow/zeoarchitect/zeoarchitect-SOW-08-pr-lint-open-hook-Rev5.md`.
   Sections 10/11 define grammar and the read-only ledger port; council
   interface verdict is `zc-zarch-commit-sow-design-v1`. PR 264 supplies grammar
   first; baseline `docs/pr.md` still describes rev d. Preserve council-owned
   lint, `sow_matches_active`, `sow_fits_repo` and fail-closed exit 6 when wired.
5. Runtime `AGENTS.md`, `CONTRIBUTING.md`, `internal/survey/store.go`,
   `internal/survey/shared_store.go`, `internal/prlint/open.go`, and
   `internal/prlint/hook.go` at the baseline above.
6. Runtime owner response `ans_8cfbb0ac1bc7a032` under
   `ZEO-RT-SOW-692`: canonical database
   `/Users/rodbot/.local/state/zeoarchitect-survey/state/zeo/survey.db`, UID 501,
   mode 0600, selected by `/Users/rodbot/.config/zeo/shared-store.json`,
   schema `zeo.shared-store/v1`, `survey_store` field. Core migrations are
   1 `survey_store` and 2 `seat_observer`. No authoritative active-SOW resolver,
   assignment API, or adjacent cross-host session registry exists yet. This
   charter assigns the new writer/read port/index to ledger. Approved order:
   existing peer PR 264, P0 receiver SOW-692, ledger source, then dependent
   session-registry writes. Council design records may publish now.
7. Sessions coordination: `ans_5fadf33997ac20d4` from zeo-rt-seats agrees
   coordination, proposes sessions-owned tables in one Runtime SQLite store
   and ledger foundation before sessions list, subject to zeo-rt agreement.
   Our reply `ans_cfc92d2ba72ea175` proposes derived session active_sow.
   Its follow-up `msg-zeo-rt-seats-zeo-rt-seats-sow1-store-cli-boundary-v1`
   proposes preserving legacy session start forms and refusing mixed grammar.
   Our agreement is `ans_b6e5dc49646891d2`. Exact extension/API and document
   path still require owner agreement.
8. Sessions full-draft agreement `ans_201addeb74c9e493` requests preserved
   Active/Show shapes plus an owner-admitted versioned read snapshot with
   assignment occurrence/version and definition digest. Our agreement is
   `ans_1da6a4d3fba8f0cd`; no port existence is inferred.
9. Zeo-ledger `ans_fe8aa251cbce51af`: council design review needs no filing;
   exact local path/SHA256 suffices. Records filing lacks a zeo-rt-ledger D2
   lane; the Architect has been asked to admit it or authorize byte-identical
   filing through zeo-ledger. No pushed records head is claimed.

Runtime `ans_f3c22c8197829c6a`: scope/extension/transaction/reconciliation
agree in principle, with D1 protected custody migration after692; D2 no queue
means OFFLINE, never keep completed work falsely ACTIVE; D3 source document
path above. Actual offline needs owned-process exit evidence, not a database
flag. Council/Architect must settle the lifecycle edge.

## Runtime is the only writer

Target custody contract: CLI clients, hooks and external reporters use zeo-rt's
admitted API; council specifically reports by the Runtime pull adapter below.
They never open the database for writes. Runtime owns startup configuration,
migrations, transactions and projection publication. Existing Git-backed work
records remain historical records; this ledger is the authoritative active
assignment and new activity-event store, not a rewrite of that history.
This authority claim is conditional on the protected custody cutover below;
before that it is only a cooperative prototype.

Authenticated caller scope comes from the owner-admitted transport/principal
binding. No active-assignment authority port is adopted at the baseline: this
is a new owner-reviewed API, not an invocation of an already authoritative
`zeo work`, `orient` or `LEGACY_UNLEASED` registry projection.
`ZMAIL_INSTANCE`, a seat argument, JSON role, a guessed valid SOW ID,
and a client-supplied digest confer no authority. A seat can read, propose a
draft, request completion of its own assignment, and report only its admitted
event types. Architect/dispatcher assignment, council verdict reporting,
Architect signature reporting and merger reporting are distinct capabilities.
Seats hold none of their credentials. Missing authoritative principal binding
refuses a write. Shared-UID seat labels are only a convention; owner co-design
must identify an actual admitted mediation boundary before claiming isolation.

The current database and its parents are UID501-owned and writable by every
shared-501 seat. API-only writes and SQLite append triggers cannot prevent
those seats from modifying source state directly. A root-owned projection
cannot launder that untrusted source into trusted assignment authority.
Before production enforcement, propose a coordinated migration of the ONE
canonical store to protected Runtime custody under a dedicated service owner
with non-seat-writable parents and authenticated principal mediation. The
exact protected path/UID and launch/transport policy are Runtime decisions;
there is no shadow authority database and no live move/chown/reinitialization
in this SOW's design step.

After P0receiver692, the custodian must inventory and drain every old client/
writer, quiesce all SQLite/WAL access, take and verify a consistent whole-store
backup, then move/cut over the canonical store and owner config under one
reviewed recovery plan. Mediate old readers/writers through admitted APIs or
bounded read-only projections before resuming them. Prove no split writers,
WAL preservation, old/new reader compatibility, restart behavior and failure
recovery before enforcement. A permission failure is not license for a new
per-seat database, direct file fallback or widening the protected directory.
No current-path change is performed now.

One shared SQLite store is selected by Runtime's owner-controlled configuration,
beside the session registry in the same database, with `sow_` and sessions-owned
namespaces. `internal/survey` already supplies SQLite/WAL, checksummed numbered
migrations, backups and a shared-store binding. Reuse the existing SQLite
dependency; do not introduce another database, create a store on read, guess a
production root, or mutate an installed store in this step. Runtime must name
the migration integration and API transport. The database path above is
owner-confirmed; it was not opened or written by this seat.

Propose a `sow_schema_migrations` extension namespace in that same database,
with immutable checksummed versions, owner-run backup and one transactional
upgrade. Keep core `schema_migrations` 1/2 unchanged: current readers refuse a
core version newer than 2. Sessions uses its own reviewed extension namespace;
neither seat independently allocates a competing core migration 3. Runtime
must agree this choice versus a coordinated core reader upgrade. Old/new
survey/observer readers and backups must preserve every extension table/event;
the whole-store backup is verified before any migration. Store open/read must
not silently initialize an extension. Do not use `internal/store/index.go`'s
rebuildable/replaced `index.db` for authoritative state. The parked/uninstalled
P0 `product_receipts` extension, `internal/productreceipts/observer.go` and its
worktree are outside this change.

## Records and transactional invariants

The following is a logical schema for owner review, not an installed migration:

| Relation | Immutable facts or derived state |
| --- | --- |
| `sow_definition` | Runtime-approved ID, owner seat/stream scope, canonical work_repo, FILED SOW record_ref and digest, working status, definition revision |
| `sow_proposal` | Runtime-issued draft handle, proposing principal, draft content digest/ref, received time; never active |
| `sow_assignment` | Runtime-issued occurrence, seat, SOW ID and definition digest, assigning principal, preceding occurrence, request key |
| `sow_event` | Global sequence, event ID, SOW ID, assignment occurrence, type, source principal, source ID, occurred/received times, canonical payload and digest |
| `sow_active` | Transactionally maintained/rebuildable head: seat primary key, unique current occurrence, SOW ID, version |
| `sow_dispatch_queue` | Runtime-approved next assignments and deterministic order; a draft is not eligible until authorized |
| `sow_operation` | Prepared commit/PR intent, assignment version, content/head binding, idempotency key, reconciliation state |
| `sow_projection_outbox` | Committed store revision needing publication; rebuilt/retried by Runtime |

Definitions, assignments and events reject UPDATE/DELETE with append-only
triggers. Corrections append a superseding event referencing the original;
they never replace it. SQL constraints bind repository/object identities,
foreign keys and source idempotency keys. Triggers protect against accidental
statements only; protected custody supplies the malicious-writer boundary.
Mutable heads/queues/outbox are
internal indexes, not alternative history. Transactions serialize assignment
changes and fence on the expected current assignment version. Concurrent
requests cannot activate two SOWs for one seat. Proposal handles and operation
IDs are not authority tokens, even if unpredictable.

Repository identity is the Runtime-approved canonical owner/name mapped from
the served repo configuration, not basename matching or an arbitrary URL.
Each SOW definition has one work_repo. New scope/repository requires an
authorized definition revision or another assigned SOW; a seat cannot edit it.
The immutable definition digest used by each assignment/event remains visible
after any later authorized revision.
Admission resolves the FILED record at its exact immutable records reference,
requires its owner to equal the assigned seat, and verifies a working status.
Runtime approval cannot turn an arbitrary syntactically valid ID or an
unfiled draft into an assignment. Charter bootstrap is an explicit
Architect-authorized import/admission decision, not a seat self-report.

The accepted rev-f grammar is
`^sow: ([A-Za-z0-9][A-Za-z0-9-]*-SOW-[0-9]{1,5})( rev [a-z0-9]{1,8})?$`.
The first `sow:` line controls; branch names never supply it. The optional
`rev x` suffix identifies a document revision, not another active assignment.
Runtime returns the exact canonical ID and approved revision; clients do not
invent case/zero-padding aliases. A syntactic match proves neither existence,
current assignment nor repository scope. Commits dated by author time on or
after `2026-10-17T00:00:00Z` require grammar; merge commits are exempt, reverts
are not; retain the 200-commit refusal bound and council backdating audit.
Council intake separately refuses a PR with more than 250 commits as
`commits_incomplete`; advisory `--commits-file` remains strict JSON with at
most 200 entries, lowercase 40-hex IDs, UTC dates and 64 KiB messages.
Runtime event provenance is not inferred from client-controlled author time.

## Commands, API and completion

Proposed API names are review candidates on the existing admitted transport:

| CLI / producer | API operation | Authority and effect |
| --- | --- | --- |
| `zeo sow propose --file F` | `sow.propose` | Seat submits draft; Runtime returns proposal handle; no activation or reserved official ID |
| `zeo sow assign <seat> <id>` | `sow.assign` | Architect/dispatcher only; resolves approved definition; atomically appends assignment and advances head |
| `zeo sow show <id>` | `sow.show` | Read-only definition, assignment history, all event pages and current status |
| `zeo sow active --json` | `sow.active` | Authenticated own-seat `id`, `work_repo`, `state`; read-only |
| `zeo sow resolve <id> --json` | `sow.resolve` | Read-only `id`, `owner`, `work_repo`, `state`; rev-f `Ledger.Show` adapter |
| `zeo sow done` | `sow.done` | Own current occurrence only; Runtime validates completion and chooses next approved assignment |
| `zeo pr show <repo>#<n>` | `sow.pr.show` | Read-only immutable SOW/assignment binding plus commit, review, signature and merge events |
| Council / Architect / merger | `sow.event.report` | Each principal may append only its own admitted event classes |

`assign` accepts no seat principal, even for a different seat. An active
assignment cannot be casually overwritten: an authorized replacement must
append its reason and end/supersession event, with the expected old version.
The initial import of this seat's charter assignment belongs to Runtime under
Architect authority; running `assign` ourselves is forbidden.

`done` has no `--next`, `--sow`, free-form next ID or seat-selected queue. The
Runtime checks the authorized completion policy and unresolved external
operations, ends the old occurrence, selects the next approved queue entry,
appends the new assignment and changes the active head in one transaction.
A retry returns the same transition; an old request cannot complete the new
assignment. Completion is not a council verdict, signature, merge or deployment.
Events before the transition remain on the old SOW; subsequent work uses the
new assignment. Delayed external reports use their original operation binding.

If work passes completion policy but no authorized successor exists, adopt
Runtime's operator-rule amendment: close the finished assignment and close
work admission atomically; append `offline_requested` with state
`OFFLINE_PENDING`, not a fake ACTIVE assignment or an asserted process exit.
The seat cannot commit/open work or invent a successor. Runtime notifies the
Architect and requests the sessions owner's bounded exit of this exact owned
incarnation. `done` returns the durable transition/exit-operation identity;
only verified actual exit may report OFFLINE. A policy failure or unresolved
commit/PR operation still refuses completion before closing the old assignment.

Sessions retains native idle/confirmation requirements, exact-incarnation
checks and provider-supported graceful exit, never kill fallback. An inherited
or unowned process, busy/unknown agent, missing admitted remote exit route or
lost acknowledgement leaves visible `OFFLINE_PENDING/HELD`; it does not clear
conversation ownership or assert OFFLINE from a database state. Runtime records
the original provider/process terminal outcome and independently observed
absence/claim-release evidence before the final offline event. Request retries
reconcile the same exit, never launch or blindly repeat control input. The
completion-to-exit authorization/confirmation and readback protocol needs
explicit sessions/council/Architect agreement before implementation.

Exactly one active SOW applies while work admission is open. Unprovisioned,
retired and completed/no-queue seats have closed admission and no fabricated
placeholder SOW. The no-queue process may remain pending exit, which is distinct
from actual OFFLINE. This refines the charter's next-assignment flow at the
explicit no-successor edge and requires the council/Architect ruling.

Existing `zeo sow new|draft|set|add|remove|from-intake|doctor` are corpus authoring
verbs. Add exact ledger subverb dispatch without silently reinterpreting their
existing behavior. Corpus authoring cannot activate assignments or override the
ledger through a legacy route. Sessions already has corpus start/status/resume;
zeo-rt-seats owns the explicit compatibility decision for its new session CLI.

## Commit and PR attribution

Rev-f `Ledger.Active(ctx, seat)` and `Ledger.Show(ctx, id)` are read-only ports
over this API; the caller's `seat` parameter must match its admitted identity.
Unwired grammar-only rollout remains `info: not checked`, never `ok`; once
wired, unavailable/malformed/untrusted authority is exit 6 with no fallback.

`prepare-commit-msg` reads the authenticated seat's current assignment from Runtime,
checks the clone's canonical work_repo, and writes exactly one canonical
`sow: <active-id>` line into a message that has none. It accepts one matching
line, with an approved optional document revision, and `commit-msg` validates
the final message. To satisfy this charter's writing requirement, commit-msg
uses the same writer if the line is absent, then validates the exact final
bytes. The first SOW line controls; any later different ID refuses as ambiguous.
Repeated identical claims never grant additional authority and need no new
refusal beyond the accepted grammar. An unknown/unapproved document revision
is unresolved, not another active assignment. It does not silently
replace a mismatch, assign work, amend past commits, or derive SOW from branch
names/environment/user input. Missing runtime, inactive assignment, wrong repo
and concurrent assignment change fail closed. Existing hooks are preserved;
foreign/shared/symlink hook paths require an owner-approved composition route.

The message hook runs before the final commit object exists. It prepares a
Runtime operation bound to assignment version, work_repo, parent/tree and
canonical message digest; an admitted post-commit observer reports the final
object and verifies the binding. A failed commit cancels the preparation with
an appended outcome. A lost acknowledgement reconciles the same operation.
An unresolved prepared operation fences assignment completion rather than
silently attributing a later commit to a new SOW. Expiry alone cannot prove a
commit did not happen; owner-mediated reconciliation must resolve uncertainty.
The hook is an ergonomic check, not the sole enforcement boundary: publication
and council intake verify attribution against Runtime too. Hook bypass cannot
create a valid assignment or authorize another SOW.

`zeo pr open` obtains the current assignment and creates a temporary request
body whose first line is exactly `sow: <active-id>`. It preserves the author's
remaining prose, refuses conflicting SOW claims, verifies canonical
work_repo and binds the current fork head. It does not edit the source body
file or an existing PR to conceal a mismatch. Council precheck retains the
single rule source; no new local copy of council policy is introduced.

The CLI is a client of Runtime's admitted PR broker. It holds no GitHub App
credential and does not turn baseline GHCLI calls into a seat-side credential
path. Runtime's service user performs the one authorized GitHub create under
the seat's admitted App identity and retains the result. Fork publication
still requires the exact isolated-worker receipt and trusted publisher; this
design does not grant a second push path. Broker/service and credential
adapters remain owner co-design/implementation boundaries. Permission-standard
denial of direct seat `gh` PR writes follows the Architect's rollout, not a
credential or permission change performed by this seat.

Prepare an operation bound to assignment, repository, fork/head SHA and final
body digest before the external POST. Pin the version through reconciliation;
`done` cannot race a stale PR into the next assignment. Runtime records the
observed repository/number/head under that original assignment. Lost POST
response is reconciled by exact repository/head and existing-operation binding;
do not issue a blind second create. Existing PR success must first return and
verify its historical SOW binding, never short-circuit validation or relabel it
using today's active SOW. This explicitly changes the unconditional existing-PR
early return at baseline `internal/prlint/open.go`.

PR attribution includes the contributing commit bindings. An earlier valid
commit stays on its original SOW, even when included in later work. Council
must confirm the multi-SOW/base-commit handling required by accepted rev f;
no rule requiring a history rewrite is proposed.

## Append-only activity reports and reads

Event classes include proposal/assignment/completion, commit prepared/recorded,
PR prepared/opened/head observed, council verdict, Architect signature,
merge outcome and release. Reports carry SOW ID, assignment occurrence or original PR
binding, canonical repository, exact commit/head, source event identity,
record_ref/evidence digest and occurrence time. Runtime sets received time and
source principal; client time cannot reorder authority decisions. Review,
signature and merge reports bind the exact reviewed head and verdict/signature
references; stale-head success cannot authorize a later head.

Commit events come from an admitted Runtime Git observer; council reports its
verdict, the Architect's admitted signing path reports its signature, and the
merging app reports actual merges. No seat may manufacture those event types.
Merge intent/uncertain result and confirmed merge are separate facts.
Council and merging app never share a writable SQLite file with the ledger.

Accept council C2's report-by-pull proposal: a Runtime-owned adapter reads
serve's append-only journal through an owner-pinned read-only endpoint,
proposed `GET /v1/sow-events?after=<cursor>&limit=<bounded>`. Serve never execs
zeo, never holds a Runtime credential, and never calls a mutation endpoint.
Runtime ingests those reports through its own event API, retaining the
verified council source identity rather than a caller-supplied role. Council
owns the journal endpoint/schema; this path is a concrete proposal, not a
claim that the endpoint is installed.

Each page binds journal/source identity, cursor range, previous chain hash,
event payload/hash and next cursor/hash. Runtime pins an independently
admitted genesis/checkpoint and endpoint provenance, verifies contiguous
links and exact PR/head/SOW references, then atomically appends imported
events and advances its durable cursor. Crash/replay cannot skip events or
double-count them. Gaps, forks, rollback below a retained checkpoint,
source-identity changes and conflicting payloads hold ingestion with visible
error; a timeout is not an empty successful page. Historical unbound events
remain pending/unattributed until an authorized explicit binding exists;
the importer never guesses today's active SOW. A hash chain detects changes
relative to retained trust, not the identity of an arbitrary network server.
Endpoint access/provenance, checkpoint bootstrap, journal retention and byte/
page bounds need owner/council admission. No seat may redirect this importer.

The merger and release/signing producers report through their separately
admitted API identities or similarly reviewed Runtime pull adapters. Costs
are linked only from authoritative receipts; no transcript-derived usage or
invented cost figures. No producer obtains the SQLite path as a write surface.

Uniqueness is `(authenticated source, source_event_id)`: replay of identical
canonical payload returns the original event; replay with different bytes
refuses `event_conflict`. Schema/version, size and required identity fields
are validated before committing. Unknown SOW/repository/head, wrong producer,
broken evidence reference or conflicting PR binding is a deterministic refusal.
A PR's canonical `(repo, number)` has one immutable opening SOW binding; its
later events cannot reassign it based on whatever SOW happens to be active.

`sow show` lists every event, with bounded pages and a stable sequence cursor/
snapshot revision so consumers can retrieve the complete history. `pr show`
shows its opening SOW, contributing commit bindings, exact-head reviews,
signatures and actual merge status. Historical/unattributed records stay
explicit; no guess from a branch or arbitrary syntactically valid identifier.
Reads neither create a database nor perform migrations.

## Council projection

Runtime publishes `zeo.sow-register/v1`: sorted entries with `seat`, `owner`,
`active_sow`, `work_repo`, working `status`, assignment `state`, occurrence,
assignment_version and definition `digest`, plus envelope schema, generation,
source_revision, generated_at, expires_at and content_digest. `status` retains
the filed record status; assignment `state=ACTIVE` never makes a terminal
record a working one. One consistent transaction snapshot supplies the entire file; readers
never combine old assignment with new repository/digest. No credentials,
transcripts, arbitrary event payloads or private filesystem paths are exported.

Concrete path proposal for acceptance:
`/Library/Application Support/Zeo/runtime/sow-active-v1.json`. It is a proposed
installation contract, not a discovered/live path. After owner/council
acceptance, serve pins this one absolute path; caller flags/environment cannot
redirect it. A root-owned publisher, installed by the Runtime custodian, pulls
only the owner-admitted Runtime export snapshot and writes only this protected
destination. It accepts no seat-supplied rows, file contents or destination.
The trusted source transport/service principal must be established independently
of same-UID seat names; root-owning arbitrary seat output would confer no trust.

Propose root-owned, non-seat-writable ancestor directories and directory0755/
file0444, verified no-symlink/regular-file opens. Runtime exports on every
assignment/status change; publisher refreshes within 15 seconds. Serve reads
at start, every reconcile, precheck and each intake. Maximum age is 60 seconds;
future generated_at beyond 5 seconds, age over 60 seconds, expires_at outside
the declared 60-second window, clock regression or invalid bounds refuse as
`sow ledger unavailable`. These are proposed explicit bounds for review.
Generation/source revision regression below a retained checkpoint refuses.
No privilege or installation act occurs in this design step.

Define digest bytes explicitly: SHA256 over UTF-8 compact JSON with fixed
schema field order, integer versions, lexically sorted unique seat entries,
and no whitespace/newline; omit content_digest itself. Optional fields are
represented consistently, not omitted by consumer preference. Definition
digest is SHA256 of the exact FILED source-record bytes and has a different
field name. The versioned fixture must pin both byte streams before code.
Serve returns projection content_digest/source_revision alongside its existing
config_digest metadata; changing projection state must not disappear inside
an apparently unchanged precheck answer.

Publish with an exclusive temporary file in the protected directory, explicit
read-only mode, fsync and atomic rename. A committed outbox revision makes
publication retryable after crash. The database stays authoritative: the file
is a read-only cache, never an assignment input or writable return channel.
A failed publication is surfaced, and stale/missing/malformed projections
refuse council intake. The projection digest detects inconsistency, not an
unauthorized writer; actual ownership and admitted publication are essential.
Council must pin the revision/assignment used by precheck and revalidate at
intake to address the interval between projection refreshes.

## Acceptance and refusal evidence required after design approval

| Scenario | Required evidence |
| --- | --- |
| Seat guesses another existing ID or sets role/seat environment | No activation; authoritative principal refusal |
| Two assignment/done requests race, process crashes at transaction boundaries | One committed active occurrence; complete old/new events or rollback; replay stable |
| Seat proposes valid draft or names its preferred next SOW | Draft only; next selection cannot be influenced by seat input |
| Completion policy fails or a prepared commit/PR is unresolved | Refuse before completion; original assignment/admission preserved |
| Completed work has no approved successor | Atomically close assignment/work admission; OFFLINE_PENDING; actual OFFLINE only after owned exit evidence |
| No-queue exit is busy/unowned/unsupported/ambiguous | HELD with claims retained; no fake ACTIVE, fake OFFLINE or kill fallback |
| Commit/PR with no line, matching/repeated identical line, conflicting line or wrong repo | Writes canonical missing line; accepted exact grammar; refuses every mismatch without external create |
| Assignment changes during commit/PR preparation; POST acknowledgement lost | Original attribution reconciles; no duplicate create or reassignment |
| Existing-PR lookup returns an old/unattributed/different SOW | Historical binding shown; current identity never silently overwrites it |
| Forged verdict/signature/merge, stale reviewed head, duplicate/conflicting event | Only admitted producer accepted; exact-head checks; identical replay stable, changed replay refused |
| Council journal gap/fork/checkpoint rollback, timeout or crash after import | No skipped event/cursor; exact source provenance; replay idempotent; no serve-held Runtime credential |
| SQL update/delete; backup/migration failure; newer schema | History immutable, no partial migration, explicit refusal |
| Session starts/lists/reconciles active_sow | Reads ledger binding; no session-owned SOW writer |
| Projection crash, symlink/seat-owned parent, stale file, revision mismatch | No torn snapshot; deterministic unavailable/refused; no local policy fallback |
| Shared UID tampers with current prototype DB; protected custody cutover fails | Prototype confers no trusted enforcement; coordinated migration never splits stores or launders source state |
| Existing authoring/session/prlint behavior | Exact compatibility checks; old commands cannot activate a SOW |

Candidate behavior, migration tests and mandatory `make verify` and
`make verify-publish RELEASE_BASE=<approved exact base>` run only through the
admitted isolated worker. Keep original terminal results and exact-head
receipts. No checks have run for unimplemented behavior; no qualification,
publication, deployment or root ownership is claimed by this design.

## Ordered delivery and open decisions

1. Submit frozen exact path/digest under the existing assigned SOW to council
   and Runtime; design review needs no filing. Request immutable records filing
   through zeo-ledger after the Architect admits our lane or authorizes his
   byte-identical filing. Do not bypass D2. Exact v1/amendment/rev-f inputs are
   now read and pinned above; Runtime/Architect settle the items below.
2. After owner/council agreement: shared migration, assignment/proposal/show/
   done API and exact dispatch, with meaningful authority/concurrency tests.
3. Commit-msg attribution and `zeo pr open` body writing, operation reconciliation,
   wrong-repo refusal and existing-PR compatibility; coordinate council integration.
4. Producer reports, `pr show`, projection publication and council consumer
   qualification. Architect signs; merging app merges through admitted route.

Open decisions blocking implementation: owner-approved extension migration,
protected canonical-store migration and API principal boundary;
no-queue completion/owned exit policy; multi-SOW commit ancestry; fixed root-owned
projection path and publishing principal/freshness; CLI compatibility details;
report-pull endpoint/checkpoint admission; and admitted worker/publisher route.
Grammar rollout preserves ready history, rechecks open PRs on re-review and
requires the council-requested one-day notice; Architect/zeo-ledger determine
notice ownership. No hook requires an uninstalled serve rule or ledger port.
The agreed source queue is peer PR 264,
P0 receiver SOW-692, then ledger source and dependent session-registry writes;
Runtime may separately schedule read-only list/attach. No source PR will be
opened until Runtime clears its queue.

This seat implements only assigned `ZEO-RT-LEDGER-SOW-1`. It requests decisions
from the Architect/council and does not assign work to itself or other seats.
