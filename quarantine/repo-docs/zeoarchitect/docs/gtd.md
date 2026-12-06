# Getting Things Done for the Architect

This is the Architect's personal productivity ledger in Go. Claude Code or
Codex continues to own the conversation, ZeoApp the UI, and the host/Agenda
wakeups. There is no new model runtime, daemon, message sender or CLI UI.

The workflow follows David Allen's capture, clarify, organize, reflect and
engage stages: https://gettingthingsdone.com/what-is-gtd/ . The Zeo priorities,
contexts and evidence requirements below are our application of the method.

## Start or resume

Set `ZEO_ARCHITECT_GTD` to an **Architect-owned private evidence directory** on
a persistent volume. For example, beneath the existing Architect evidence
folder, create `gtd` with mode 0700 and point the variable there. Never point
it at a seat's workspace, Downloads, a transient container filesystem, or the
signed journal. The tool requires this explicit binding; it cannot infer the
correct host mount or verify an organizational directory's owner from its name.

Run `zeoarchitect gtd contract --json`, then `gtd review daily --json`.
`ax bootstrap` and `ax context` expose the contract plus live counts and the
up to ten actions within an 8 KiB action budget when configured. An unreadable/missing ledger is explicit.
Run `gtd next --json` for its first bounded action page. Native chat is not parsed or
copied into GTD; native session history and durable checkpoints remain separate.

## Capture

```
zeoarchitect gtd capture --in docs/examples/gtd-capture.json --request-id intake-001 --json
zeoarchitect gtd capture --source zmsg --request-id mail-pass-001 --json
zeoarchitect gtd capture --source pr owner/repository#123 --request-id pr-pass-001 --json
zeoarchitect gtd inbox --json
```

Input is one strict JSON object, at most 64 KiB, with `items` (1–1000). Each
item has `source`, `source_id`, a safe `title`, optional `reference`, and
`priority` (operator, blocked, normal; defaults to normal). Unknown fields,
extra documents, empty batches and recognizable credential patterns are
refused. Use immutable source IDs/version IDs. A repeated source ID does not
reopen a clarified item; changed content under that ID is a conflict. Source
IDs are opaque, not executable instructions. Capture input and references
must exclude protected content; detection of credential shapes is not a
complete content classifier.

The zmsg adapter uses only `whoami` and `inbox --json --limit N` (1–200),
validates the returned seat, and captures p0/p1 message **references**, not
subjects or bodies. p0 starts as blocked priority; p1 as normal. Clarification
must promote actual operator requests to operator priority. Reader verdicts
arriving by mail are captured as references and still require source reading.
It never acknowledges, answers or deletes mail. Its `complete` field only
means this inbox response was not capped and did not omit unread messages.
A larger unread count or full window returns exit 1 and `complete:false`,
with the items it did commit. Do not discard those items on retry.

The current zmsg contract exposes no verified pagination interface. Therefore
this version cannot honestly claim to ingest all 720 historical messages
through that adapter. Import an authorized export in bounded batches, using
`source: "zmsg:<actual-seat>"` and the original message IDs for deduplication.
No automatic stale-mail disposal: classify each item using evidence. If no
export is available, backlog coverage remains an explicit operational blocker.

PR capture reads exactly one named PR through the existing allowlisted wrapper.
Its state/head/draft/merge snapshot is deduplicated; it is not a complete GitHub
event stream (a repeated identical snapshot is not a new transition). It
neither discovers repositories nor treats a merged PR as completion of a
personal commitment. Use immutable event IDs in input capture when complete
transition history is required. Failed source reads are never empty success.
A retry of a live-source pull may see changed input: inspect the ledger and
use a new pass ID if it reports a request conflict.

## Clarify and organize

Use the actual ID and revision returned by capture/show, not placeholders:

```
zeoarchitect gtd show ITEM --json
zeoarchitect gtd clarify ITEM --revision 1 --request-id clarify-001 \
  --as next --title 'Read the two reader verdict records' --context @review \
  --priority blocked --minutes 15 --json
```

| Disposition | Required meaning/fields |
|---|---|
| next | Concrete visible action; `--context @…` |
| wait | `--owner`, `--by RFC3339`; what is owed in `--title` |
| project | `--outcome`, initial `--next-action`, `--context`; both rows commit together |
| someday | Deliberately inactive possibility |
| reference | `--reference` to its safe record path |
| trash | Local inbox disposition only; source remains intact |
| done | A performed two-minute action, with `--evidence` |

Clarify operates once per inbox item. `update ITEM --revision N --request-id R --reason WHY --provenance RECORD`
changes an active item or promotes someday/reference; it is a **full replacement**
of editable fields, so read the current record first and supply fields to retain.
It can reschedule a waiting-for or renegotiate a promise by changing its due time
and recording the agreement reference. Updates never overwrite the event history.
Use `--project PROJECT_ID` to attach actions/dependencies to an active project.
Nested projects are intentionally unsupported. New project clarification requires
an initial action; completion can later leave it stalled, visible for replanning.

```
zeoarchitect gtd next --context @route --json
zeoarchitect gtd waiting --overdue --json
zeoarchitect gtd projects --stalled --json
zeoarchitect gtd list --kind someday --json
```

Next actions sort operator first, then blocked seats, then normal; within each,
overdue first, then deadline and creation order. Overdue waiting-fors appear
as `@chase` without rewriting or duplicating them. `waiting` lists others; `promises` lists waiting-on-me, with separate overdue
counts. Own promises appear as
`@commitment`. `--not-before RFC3339` defers next actions; `next --minutes N`
filters to known estimates that fit the available time. Unknown estimates are
excluded when that filter is used. Contexts are extensible; customary values
are @route, @rule, @operator, @sign, @chase, @review.

## Route an incoming ask

`zeoarchitect gtd route --in ask.json` (or piped stdin) classifies one ask at the lowest competent level: `decide-here`, `owner` or `operator`. Pass the facts, not prose: `id`, `this_seat`, and any of `needs_credential`, `content_approval`, `true_decision`, `covered_by_ruling`, `owner_component`, `within_charter`. The rules are one ordered table in `internal/gtd/route.go`; only a credential, a content approval or a true decision no ruling settles reach the operator, and an ask that matches no rule goes to the Architect as an owner route, never to the operator. Every classification is one line in `routing.jsonl` in the state directory (mode 0600) with its rule and reason; a retry with the same facts is not logged twice. The log is a record, not a queue, and arms nothing.

## Promises, completion and cancellation

```
zeoarchitect gtd promise 'Deliver the project status' --to operator \
  --by 2026-11-20T20:00:00Z --request-id commitment-001 --priority operator --json
zeoarchitect gtd complete ITEM --revision N --request-id finish-001 \
  --evidence RECORD_REFERENCE --json
zeoarchitect gtd cancel ITEM --revision N --request-id cancel-001 \
  --evidence WITHDRAWAL_REFERENCE --json
```

**Record a promise before communicating it.** The tool cannot intercept arbitrary
native chat or external sends. A harness/host that needs enforcement must invoke
this command as part of its existing outbound workflow; none is installed here.
Promises are waiting-on-me, with the recipient in `owner`. Deadlines are normalized to UTC; `due_original` preserves the supplied offset.
The weekly boundary is Sunday 00:00Z. No invented deadlines are added.

Completion/cancellation preserve the other editable fields and require evidence.
An evidence reference records the Architect's assertion, not independent proof
of an external effect. Use `reopen` with the latest event revision, a reason and supporting provenance
to reopen closed work explicitly. Use `correct` for an explicit correction;
`update` also requires a reason and provenance. These append events and retain
the replaced event ID in `supersedes`. A project cannot close while it has open children.
Cancellation is distinct from done. CAS and request IDs protect multi-harness
writes: a lost-response retry with identical input returns the original result;
a changed payload under the same request ID is refused.

## Reflect and engage

`gtd review daily --json` produces live counts, project health, ordered actions,
an outstanding checklist and `next_wake_at`. Run it at session start, compaction
and every few hours. `gtd review weekly --json` also includes someday/reference
review steps and atomically writes `operator-status.json` under the GTD directory.
It does not send that file. `complete:false` means producing a checklist is not
performing a review. Local counts do not establish freshness of external sources.

On Sunday, review all project outcomes against evidence, cancel obsolete work,
clarify inbox items and supply the next action for every stalled project. Use
next actions to engage after checking context, available time and the actual
hard calendar. The tool does not model calendar appointments; Agenda/calendar
remains authoritative. Keep its references in GTD where they matter.

The host can use `next_wake_at` (nearest future deadline/deferral, capped at four
hours) as a scheduling hint. It is **not** an armed timer. Existing Agenda/Pomar
integration must execute the review and deliver the result; a wakeup alone is
not acknowledgment, progress or completion. No autonomous message or seat action
is performed by this tool.

## Persistence, recovery and custody

`gtd.db` is a separate private SQLite database (schema 2, WAL). The append-only `events` table
and derived `items` table update in one transaction with full synchronous commits.
Writes acquire a reservation before reading revisions. SQL triggers reject event
updates/deletes. A newer schema version is refused. There is no change to the
signed review journal, conversation schema or Agenda state, and no new dependency.

`gtd check --json` compares the derived items against event history. `gtd export
--json` atomically writes a JSONL audit snapshot (`journal.jsonl`); repeat it to
refresh. SQLite is the authority. The export may lag and is never a second
independently written source of truth. This deliberately replaces the SOW's
JSONL-authority/derived-file design with transactional SQLite, as requested in
the implementation brief, avoiding a crash between two authoritative writes.

Back up the closed database plus audit export using the host's existing private
backup mechanism. Do not copy a database during writes without a SQLite-aware
backup. To restore, stop all writers and restore the consistent database backup,
then run `gtd check`. Corruption is reported, never automatically discarded.
`gtd rebuild` reconstructs all projections from authoritative SQLite events in
one transaction. Existing schema-1 stores require explicit `gtd migrate`; routine
open refuses rather than silently undertaking an expensive migration. Historical
event bytes remain intact; derived item revisions become their latest event IDs.
These are maintenance commands, as are full integrity check and streaming export.
JSONL remains an export and is never imported as a competing authority.

All commands support `--json` (`zeoarchitect.gtd/v2`); operational failures carry
`ok:false` and an exit code. Parse failures retain the existing stderr/exit-2
convention. On partial live-source capture inspect `data.stored` and `complete`.
`gtd contract` plus `help --json` are the onboarding entry points for any harness.


## Responsiveness and bounded reads

Routine show, capture deduplication, inbox, waiting, promises, projects, next
actions and bootstrap no longer traverse the event history or deserialize every
item. Indexed projections serve queries; transactional counters serve summary
counts. Project child checks use the project index. Database open does no replay.

Lists default to 50 rows (`--limit 1..200`) and at most 256 KiB of row data.
The JSON envelope includes `page.next_cursor`, `snapshot_event`, and `as_of`.
Supply `--cursor` with the same filters and limit for subsequent pages. Cursors
are key-based, time-stable and refused after a ledger change; restart the list
after refusal. Text mode also includes page metadata when more rows remain.

GTD bootstrap retrieves at most ten actions and emits at most 8 KiB of action
content. Reviews include bounded action/project pages with explicit continuation
and per-page snapshot IDs; counts are separate as-of reads, not a claim of an
atomic audit across external services. A weekly status file can therefore be
partial and its continuations must be followed for a complete project inventory.

The interactive acceptance target is p95 below one second, including CLI startup
and JSON output, on the deployment host and representative data. Qualification
uses 100,000 active items and 1,000,000 historical events. See delivery performance
reports for measured results and hardware/cache limitations. Run the opt-in test:

```
ZEO_GTD_SCALE=1 go test -v ./internal/gtd -run '^TestScaleLatency$' -count=1 -timeout 180s
```

SQLite lock waits are bounded to 200 ms; read queries have 750 ms cancellation
budgets. These are individual database-operation bounds, not a guarantee against
slow disks, overloaded hosts or process scheduling. Failed/busy operations must
be retried with the same request ID; they are not counted as successful latency
samples. WAL permits concurrent readers and a serialized writer on one host.
Do not share the database directly over a network filesystem.

Network source capture, bulk import, migration, replay, backup and full export
are explicit maintenance/refresh operations outside the interactive latency SLO.
Use local GTD views while refreshing separately. `ax inbox --no-pull` is the
existing local-only conversation inbox option; its default remote pull is not
a sub-second operation. Persisted source pagination still requires the actual
Messenger pagination contract, which was not supplied.
