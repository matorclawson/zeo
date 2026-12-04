# ZEO-RT-LEDGER-SOW-1 — council re-review request v3

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD on design re-review; assigned SOW remains active.

sow: ZEO-RT-LEDGER-SOW-1

Please re-review the exact v3 delta against ALL findings in
`zc-rtledger-sow1-v2-design-v1`; return verdict/ref to this seat and zeo-ledger.
No implementation/live-store approval or own SOW change is inferred.

Design composition, precedence v3 over conflicting v2 clauses:

- Frozen v2: `b755307fac59d959303e9615e7a15b359e028685f62b31bc96e4b25b82569e38`.
- V3 delta: `1c96c19c64aedd98b526e843e3b9d534774d2b836980841e986bc72e9d69c0df`.
- Local records commit: `443990d532f16a748b176897b01d4dc11c419f24`,
  branch `records/zeo-rt-ledger` in `/Volumes/ZeoWork/zeo-rt-ledger/records-repo`.
  The exact D2-v28 first-push invocation is requested from zeo-ledger. At this
  packet's creation, the commit is LOCAL/UNPUSHED, not an admitted filing.
- SOW record: `projects/zero-employee/sow/zeo-rt-ledger/zeo-rt-ledger-SOW-1-council-design.md`.
- Both design files and council v2 verdict are committed under
  `projects/zero-employee/evidence/zeo-rt-ledger/ZEO-RT-LEDGER-SOW-1/`.
  The v3 delta also lives at
  `/Volumes/ZeoWork/zeo-rt-ledger/records/ZEO-RT-LEDGER-SOW-1/design-v3-amendments.md`.

All 3P1/7P2/6P3 findings are adopted, by their IDs, with future qualification
requirements. Shared UID501 may request but cannot transition/assign/switch;
custody evidence gates extension creation, publisher and council activation;
FILED status changes/freshness are explicit. Ledger chain, remaining/switch,
90-day windows and observer precedence, lane-seat namespace, full journal over
protected service-UID sockets, durable SQLite settings/IMMEDIATE transactions,
retained verified backup/migration, and all P3 consumer/report fixes follow.

Primary accepted identity record is FILED at
`org-zeroemployeeorg@a6f046a48730903367cded0eb9b9ed2d3e538af2:projects/zero-employee/design/SOW-IDENTITY-v1-2026-10-16.md`,
SHA256 `d70a6c4275854fd7e7d8b570eedaa69308494685d9cacda4d97a34a786d23230`,
fetched/read in full. Rev-f `ea6e1163` and the consolidated council pin remain.

Recovery verified original frozen artifacts unchanged; upstream fetch succeeded
at the same source base. Canonical SOW lint passes 1/0/0; Git whitespace check
passes. Initial unfiled frontmatter syntax failure was corrected before commit.
Neither check qualifies implementation behavior. No source build/tests, source
commit/PR, current store write, service/root-file/permission/session operation
or credential read occurred. Source order peer264, P0receiver692, ledger,
dependent sessions is preserved. Full normative delta follows.


# ZEO-RT-LEDGER-SOW-1 — v3 council amendments

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** PROPOSED for re-review; no implementation or custody cutover.

sow: ZEO-RT-LEDGER-SOW-1

This is the normative v3 delta to frozen design v2, SHA256
`b755307fac59d959303e9615e7a15b359e028685f62b31bc96e4b25b82569e38`.
Read v2 plus this delta; where they differ, this delta replaces the v2 clause.
Unamended v2 scope, operation reconciliation, compatibility and no-history-
rewrite requirements remain. No new SOW identity or work is self-assigned.

Review input: `zc-rtledger-sow1-v2-design-v1`, CHANGES REQUIRED, file
`/Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-16-zeo-rt-ledger-sow1-design-v2-b755307f-DESIGN.md`,
SHA256 `4e9d3a6eaa9570b7e24ee7d6c384ceda9f6770142ebf832853bf733ff3c1a4a6`.
All 3 P1, 7 P2 and 6 P3 findings are adopted below. These are proposed fixes,
not a claim that the council has closed them or that tests have run.

Primary binding identity record is now FILED and read in full at
`rodriveracom/org-zeroemployeeorg@a6f046a48730903367cded0eb9b9ed2d3e538af2:projects/zero-employee/design/SOW-IDENTITY-v1-2026-10-16.md`,
SHA256 `d70a6c4275854fd7e7d8b570eedaa69308494685d9cacda4d97a34a786d23230`.
The council consolidated contract pin `29f28870…` and zeoarchitect rev f
`ea6e11634ea65ee88dcdc6b64ebad9b8bbf7658d` remain the same v2 inputs.

## P1-1 — requesting completion never authorizes a transition

On the current shared UID501, `zeo sow done` can only append an untrusted
`completion_requested` report. Its supplied seat/occurrence is a claimed
target, never authenticated ownership. It cannot close work admission, end an
assignment, dequeue/assign the next SOW, publish a changed active row or request
another process's exit. A success response explicitly says REQUESTED, not DONE.
The same restriction applies if UID501 claims to be the Architect. No seat
gets an assignment-writing capability, even after per-seat identity exists.

Only a Runtime-admitted authenticated Architect/dispatcher act can execute
`assign`, `switch` or the completion/next/no-queue transition. Admit either an
existing verifier's envelope signed by an independently pinned Architect key,
or a dispatcher service user with peer UID distinct from501. Signatures bind
principal, action, subject seat, exact old occurrence/version, target queue
entry if applicable, request nonce, expiry and canonical payload digest;
replay returns the original result and changed-input replay refuses. Pinned
verification policy and principal enrollment are owner-controlled. This seat
holds no private key, App credential or dispatcher identity. Missing admission
refuses, rather than accepting an environment label, branch prefix or UID501.

Until real per-seat principals are adopted, hook lookups are convenience reads;
the admitted PR broker/publication operation must independently bind the seat
and exact head through the authenticated dispatcher act. Shared UID plus a
branch prefix cannot authorize opening/pushing work as another seat. No live
privileged API or broker is enabled before that boundary is qualified.

Authenticated completion validates the retained request, completion policy,
expected version and unresolved operations. It also refuses while ANY PR
opened under the occurrence remains open; an unavailable PR readback is not
proof of closure. Then one transaction closes the old assignment and either
activates the Runtime-approved successor or closes work admission and appends
OFFLINE_PENDING with an owned-exit intent. Sessions still requires its admitted
confirmation, idle/ownership checks and graceful native exit. Only native
terminal/readback evidence yields actual OFFLINE. Unowned, busy, unsupported or
ambiguous exits stay HELD/pending with claims retained. No kill fallback or
database-only offline assertion. Council/Architect retain the lifecycle ruling.

Required tests: UID501 cross-seat done appends only a claimed request and
leaves both assignments/admission/processes unchanged; UID501 assign/switch
refuse even with Architect labels; forged/stale/replayed/changed signed acts
and wrong dispatcher UID refuse; open/unknown PR closure blocks transition.

## P1-2 — custody is an enforcement gate and prototype rows never gain trust

No root publisher is installed, no bytes are written at the pinned projection
path, and no council ledger rule is enabled before the coordinated canonical-
store cutover is proven. The proof must bind dedicated service UID, exact
store/parent/socket identities and permissions, no UID501 write via ownership,
groups or ACLs, drained clients/WAL, verified backup, compatibility and recovery.
Council enables its ledger rule only through a reviewed install citing that
exact evidence. Missing proof is a hard refusal, not a prototype warning.

The root publisher connects ONLY to the custody service's Unix socket in a
protected, non-501-writable directory and checks peer UID against the separately
pinned dedicated service UID. It never reads the UID501-writable database,
owner config, export file or a socket in a seat-writable directory. A replaced
socket, incorrect peer UID or changed custody evidence refuses publication.
The service/export endpoint itself must be admitted; root ownership cannot
launder arbitrary rows from an untrusted producer.

Choose the no-import path: create the `sow_` extension only AFTER proven
custody cutover. Any prototype experiment uses a disposable test store, never
the canonical source of authority. Prototype artifacts remain explicitly
`provenance=prototype` and cannot enter active assignments, approved revisions,
trusted status history or council projection. If any prototype rows are ever
found during cutover, hold activation; do not silently migrate them into trusted
history. A later Architect-signed re-admission would require a separate reviewed
plan, not this migration. There is one canonical store and no shadow authority
database. No live move/chown/initialization is performed by this design.

Required tests: missing cutover proof prevents publisher/install activation;
tampered501 source, socket squat, wrong peer, writable ancestor/ACL or prototype
row cannot reach a trusted projection; failed cutover leaves one recoverable
canonical store and no second active writer.

## P1-3 — authoritative filed status is append-only and freshness bounded

Add append-only `sow_status` events in the same global event chain. An admitted
records ingestor resolves each update from a FILED SOW at a new exact immutable
records ref and raw-record digest, or an authenticated Architect act supplies
the status transition. It verifies owner/ID/revision/repository binding; a seat
cannot import an arbitrary record as authority. Corrections append, never alter
the original definition/status event. The latest accepted status event supplies
projection status and approved revision state.

Closed known status enum: DRAFT, DESIGN, PROGRESS, RULING-REQUESTED, HELD,
BLOCKED, SHIPPED, FINDING, CLOSEOUT, HANDOVER, SUPERSEDED, VOIDED, STALE.
Only DESIGN, PROGRESS and RULING-REQUESTED are eligible working statuses here;
DRAFT remains a proposal until the authenticated dispatcher admits its filed
definition as DESIGN. All others, unknown values and missing status are
non-working. Assignment state ACTIVE does not override that classification.
Status updates that become non-working immediately close work admission and
invalidate new PR operations; they do not fabricate process exit.

The admitted records source must be freshly checked at least every15s, even
without a change. Keep status_checked_at and the verified records ref separate
from the event's original occurrence time; no synthetic status-change events
are generated for a quiet source. Maximum authoritative status-read age is60s,
pinned in council policy. Failed or older reads produce status_fresh=false and
non-working for enforcement, even if the projection heartbeat is fresh. An
authenticated Architect status event is ordered in the same chain; subsequent
reconciliation of disagreement requires an authenticated correction rather
than silently overwriting it from an older records head.

Required tests: FILED VOIDED/CLOSEOUT/SUPERSEDED appears in the next snapshot;
unknown, stale and unavailable source refuse work; heartbeat cannot refresh
stale status; conflicting source/owner or backward refs require correction.

## P2-1 — ledger chain and projection checkpoint

Every `sow_event` has global seq, prev_hash and chain_hash. Define genesis as
32 zero bytes under schema `zeo.sow-event/v1`. For sequence1 onward:
chain_hash = SHA256(raw32(prev_hash) || canonical_event_bytes). Canonical bytes
are fixed-field-order UTF8 compact JSON excluding chain_hash but including
schema, seq, prev_hash, all identity/provenance/payload fields and payload
digest; absent optionals are explicit null, numbers are integers, no newline.
Reject duplicate/unknown JSON fields and noncanonical values. The protected
transaction appends the event, advances heads and updates outbox atomically.
Definition/proposal/assignment/status records reference their chain event.

Projection adds ledger_head={seq,chain_hash}; serve retains and records it with
the projection digest/revision. A chain alone is not authorization or protection
from wholesale rewrite without an independently retained checkpoint. Publisher
and consumer retain admitted checkpoints and refuse regression/conflict.

## P2-2 — visible remaining work and authenticated switch

Completion, replacement and switch events require remaining: either bounded
nonempty text, an immutable record_ref/digest, or the literal `none`. Runtime
shows it in `sow show`; omission refuses. It is the trusted transition actor's
statement, not authorization inferred from a seat's completion request.
`switch` is an authenticated Runtime act limited to an assignment already
authorized or queued by the Architect/dispatcher for the same seat. It records
the old occurrence, remaining, reason, approved target and new occurrence in
one version-fenced transaction. UID501 cannot switch. Ordinary `done` still
does not accept a preferred-next ID. No history changes.

## P2-3 / Q3 — occurrence history and immutable commit attribution

The projection includes every occurrence intersecting the preceding90 days
and the current active one, with occurrence, SOW ID, exact lane seat, work_repo,
Runtime-received started_at and nullable ended_at, definition digest and
approved revisions. Retain the complete underlying history in the ledger;
this is a bounded publication window, never history pruning. Proposed cap:
10,000 projected occurrences and4MiB total file; if exceeded, publication
fails visibly rather than truncating a required window. Older needed windows
yield unavailable coverage/refusal until a reviewed history path is admitted.

PR body must name the CURRENT active SOW. Judge only commits in
merge-base(base,head)..head; never re-judge main's ancestors. A protected
observer's exact commit-to-occurrence binding wins when present. Otherwise
the post-cutoff commit's author date must lie in an occurrence window
[started_at,ended_at), with matching seat, SOW and PR work_repo. Never-assigned,
out-of-window, ambiguous or missing coverage refuses. Backdating into the same
seat's earlier valid window remains a stated attribution limit, not new
authority; committer date after that window produces audit info. Preserve
the existing pre-cutoff-author/post-cutoff-committer audit as well. No amend or
rebase is required to relabel valid old commits.

## P2-4 — one explicit seat namespace

Projection seat keys are EXACTLY the lane seat IDs in serve's reviewed seat
list/branch prefixes. The canonical mapping comes from admitted configuration;
no case folding, basename match, mailbox alias or caller string creates a seat.
Unknown, duplicate or unmapped seats refuse. The namespace identifies the row;
it does not replace authenticated principal binding for mutations or the broker.

## P2-5 — full journal feed and authenticated service identity

Replace the v2 filtered loopback feed with a bounded FULL journal feed on a
Unix socket in a directory owned by `_zs-zeocouncil` (UID453), not writable by
UID501. Puller checks peer UID453 from the connected socket; the installed
socket path, source ID and public genesis checkpoint are independently pinned.
The initial checkpoint is a journal head hash in council evidence. A local TCP
port, arbitrary endpoint URL or an unsigned supplied head is not admission.

Proposed read operation `journal.events(after,limit)` returns every full journal
entry in the contiguous range, including non-SOW entries needed to verify the
original chain. Proposed page bounds: at most200 entries/1MiB; an indivisible
oversized entry refuses and holds the cursor, never silently drops it. Council
owns the exact endpoint/schema co-change and checkpoint evidence. Decisions
carry the PR body's actual sow: line, exact head, projection content_digest,
source_revision and ledger_head. Runtime verifies all links, records lineage
for irrelevant entries, and atomically appends admitted SOW events plus the
cursor/head. Partial pages, gaps, forks, changed source, rollback and timeout
hold ingestion. No credential is transferred to serve or to this seat.

## P2-6 — durable, serialized SQLite mutation contract

On each mutating connection set and READ BACK foreign_keys=ON,
journal_mode=WAL, synchronous=FULL, busy_timeout=5000,
recursive_triggers=ON and trusted_schema=OFF. Refuse unexpected values before
changing state. Use BEGIN IMMEDIATE for assign, authenticated completion,
switch, status import and journal ingest; bounded retry occurs before the
transaction/effect and preserves the same idempotency key. Never retry an
ambiguous external effect from a SQLite busy error.

Ban INSERT OR REPLACE and REPLACE in all ledger mutation/migration SQL, use
plain INSERT with explicit unique-conflict handling, and keep immutable-table
UPDATE/DELETE refusal triggers. recursive_triggers=ON also ensures a REPLACE
attempt cannot silently delete protected history. Required mutations exercise
each pragma removed/wrong, deferred transaction substituted, power-loss recovery
around acknowledged/exported commits, and REPLACE attempting an existing row.

## P2-7 — separate extension migration and verified retained backup

Only a custodian migration verb, after proven custody and with ALL writers
drained/quiesced, creates/upgrades the extension. OpenStore and every ordinary
read/write operation refuse an absent/newer/unknown extension; they never run
this migration. Preserve core schema versions1/2 and one shared owner catalog.
DDL creates only sow_-prefixed objects, including extension migration metadata;
it must not alter the existing survey/seat/core objects. The dependency on
sessions is the owner-reviewed catalog/read port, never a second SOW writer.

Use a consistent whole-store backup while quiesced; validate integrity_check,
per-table row counts, schema/digests and a restore check before DDL. Retain its
receipt and immutable copy OUTSIDE the existing last-three backup rotation.
Upgrade transaction failure rolls back; if post-DDL qualification fails,
restore the verified whole-store backup while all clients remain quiesced,
then independently verify it before resuming the single writer. Ordinary
OpenStore, list/show and old binaries must preserve extension rows without
initialization. Tests prove these paths and failed-upgrade recovery.

## P3-1 through P3-6 — exact consumer and report details

P3-1: CR is allowed only as a line terminator, not embedded in an ID/prose.
The first sow: line is authoritative; any later DIFFERENT ID or MALFORMED
sow: line refuses. Identical repeats pass. Refusals name the expected exact
grammar and show the offending line with bounded control/credential sanitizing.
Both prepare-commit-msg and commit-msg refuse differing lines. Hook bypasses
(hooksPath, commit-tree, fast-import, cherry-pick/am/rebase, web/API edits) do
not create authority; publication and intake remain the actual gates. A PR body
edited after opening is journaled and compared with its immutable opening
binding, and a mismatch refuses rather than relabeling the historical PR.

P3-2: Publisher fsyncs the temporary file, atomically renames, then fsyncs the
protected directory before success. Serve opens O_NOFOLLOW and checks on that
same fd root owner, regular file, nlink1, no group/other write and file size
at most4MiB; every ancestor is root-owned and not group/other writable. No
symlink/TOCTOU shortcut. Old or new whole snapshot is observed, never partial.
Pinned path remains `/Library/Application Support/Zeo/runtime/sow-active-v1.json`.

P3-3: Publish a heartbeat AT LEAST every15s even with no ledger mutation;
source_revision/ledger_head remain unchanged while generated_at and publication
generation advance. The60s age and5s future-skew bounds live in council's
lane-v1.json under config_digest and cannot be enlarged by expires_at.
Reject same generation with different content_digest, any retained generation/
revision/head rollback, and heartbeat with stale authoritative status checks.
Refresh on every assignment/status mutation as well. A well-formed no-active
seat exports active_sow=null and OFFLINE_PENDING/OFFLINE/admission state;
serve returns distinct sow_no_active rather than sow_ledger_unavailable.

P3-4: Architect signature events derive ONLY from verified signed envelopes
in the pulled council journal, using the existing admitted signature verifier;
drop the separate Architect signature-report producer. Merger reports use the
same full-journal protected-service-UID pull pattern from its OWN service
user/socket and independently pinned checkpoint; zeo-ledger supplies that
contract. No ledger credential sits beside either App key. Assignment/status
authorization acts in P1-1 are distinct from PR signature event provenance.

P3-5: sow_proposal is append-only, protected by the same UPDATE/DELETE/
REPLACE refusal policy; acceptance/rejection/withdrawal append linked events.

P3-6: Each projected definition/window carries approved document revisions
and their immutable record refs/digests. A rev suffix must be in that admitted
set, not merely match the regex. Unsupported revision or missing coverage
refuses; no optional revision string can change the assignment identity.

## Evidence, sequencing and decisions still required

Required qualification adds cross-seat UID501 refusal; custody-before-publish;
status freshness/voiding; ledger chain mutation/truncation/checkpoint; remaining
and switch;90-day boundary/missing-window/observer precedence; unknown seat;
socket squatting/full-feed continuity; each SQLite pragma/transaction mutation;
retained-backup restore/no-implicit-migration; malformed later SOW line; file/
directory durability and open checks; idle heartbeat/policy bounds/generation
conflict; signed-journal/merger provenance; append-only proposal; and approved
revision fixtures. These are future meaningful tests, NONE run for this design.

After the drive outage, original frozen v2/source copy and packet SHA256
matched their saved hashes. Fetch upstream succeeded with the same source base.
No failed source write required replay. Records fetch succeeded; no-checkout
clone was deliberately materialized into a separate sparse own records branch.
No live DB, owner permissions, service, session, root projection or credential
was touched. No code/build/behavior qualification or source PR is claimed.

Council is asked to re-review this exact delta against all findings. Architect/
Runtime still select/admit dedicated custody/dispatcher principals and cutover,
exact read/mutation/records-source contracts and lifecycle authorization;
council owns its feed/install and policy; zeo-ledger owns the merger feed.
No source implementation begins before shape agreement. Source order remains
peer264, P0receiver692, ledger, then dependent session writes; Runtime clears
source PR opening. Worker/publisher qualification and all approvals remain.

The D2 v28 lane now admits this seat's own sow/evidence/learnings paths;
records filing uses records/zeo-rt-ledger, never main or another seat's lane.
All decisions/ruling requests in this revision are recorded here and referenced
from the assigned SOW's filed revision. The active assigned SOW is unchanged.
