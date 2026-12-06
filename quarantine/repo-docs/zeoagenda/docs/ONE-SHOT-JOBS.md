# One-shot job service

This source adds an opt-in jobs-only daemon for one fixed publishing consumer.
It does not establish an installed service or grant authority to publish.

The jobs-only daemon opens one SQLite database containing jobs, attempts,
original-request dedupe and callback receipts. It does not open the legacy
calendar snapshot, credential registry, reminder pump or task routes. Legacy
flags combined with jobs-only flags are refused. Do not run a second legacy
service instance as a migration workaround. Legacy state beside this database
is refused; migration is outside this change.

The operator supplies two distinct opaque service credentials: a scheduling
credential for create/inspect and a timer credential for dispatch. Their SHA-256
hashes are in private, immutable deployment configuration. These credentials
are not social-network credentials, a device grant, or a user-selected owner.
The provisioning authority must accept this service-identity profile before
installation. A separate callback credential authenticates Agenda to the fixed
consumer. No arbitrary network address, command or callback URL is accepted.

## Process and commands

Daemon arguments: `zeoagenda --jobs-database ABSOLUTE_DATABASE --jobs-config
ABSOLUTE_PRIVATE_CONFIG`. Both flags are required; legacy `--state`,
`--credentials` and `--runtime-socket` are forbidden in this mode. The daemon
socket is `jobs.sock` beside the database. The existing parent must be owned,
canonical and mode 0700; the database and socket are mode 0600. The SQLite
file descriptor is exclusively locked for the daemon lifetime, before the API
socket is touched. An existing listener or ambiguous socket failure is refused.

Deployment configuration has exactly these keys: `owner` (the fixed consumer
identity), `creator_token_sha256`, `dispatcher_token_sha256`, `callback_socket`
and `callback_token_file`. Paths must be absolute and canonical. Configuration
and credential files must be private, owned, single-link regular files. Actual
account, paths, credential custody and host-timer definitions are installation
inputs, not established by examples or source tests.

The installed timer invokes this fixed argv, without a shell:

`agenda --socket ABSOLUTE_JOBS_SOCKET --token-file ABSOLUTE_TIMER_TOKEN
jobs-dispatch-once --limit 1`

The timer calls the daemon and never opens another database. Each invocation
selects at most one due job. A regular host timer supplies further invocations;
the daemon has no due-time loop and no seat actor is needed. The timer owner
must size its interval against the bounded delivery window and queue capacity. The initial profile polls every
15 seconds, admits only 300-second windows, and reserves nonoverlapping open
delivery windows service-wide. This is an admission restriction, not a promise
that an OS timer can survive arbitrarily skipped ticks. A current due window
is selected before expired backlog; spare ticks reconcile expired originals.
An invocation taking longer than its approved interval must not create another
dispatcher. The daemon's claim lease also fences concurrent clients.

`jobs-create` reads a single JSON request from stdin. `jobs-inspect` reads the
opaque job ID from stdin. The scheduling credential is required. No job
command accepts a caller-supplied owner. The APIs are POST `/v1/jobs`, GET
`/v1/jobs?id=...` and POST `/v1/jobs/dispatch-one` with an empty body.

## Immutable request and callback

A request contains `request_id`, `post_id`, `post_revision`, `approval_ref`,
`provenance_ref`, `run_at`, `time_zone` and optional
`delivery_window_seconds`. References are opaque ASCII identifiers of at most
128 bytes; revisions are positive integers within the exact JSON integer range.
`run_at` is whole-second RFC3339 with an explicit offset, and `time_zone` is an
IANA zone matching that local time and offset. Nonexistent local times and
mismatched offsets are refused. An explicit offset disambiguates a repeated
local time. The admitted UTC instant remains fixed across restart. The default
and required delivery window for this initial timer profile is 300 seconds.
Shorter explicit windows are refused before new admission.

An unchanged original request returns the saved result even after expiry or
when delivery is unavailable. A changed payload under the same key conflicts.
A new request key for the same owner/post/revision also conflicts: changing a
key cannot escape an uncertain outcome. Do not synthesize cancellation or
rescheduling by creating another key. Recurrence is not supported. A due event
is not a social-publication approval.

POST `/v1/agenda/publish-due` on the one configured private Unix socket sends
version 1, type `publish_due`, stable `delivery_id`, `job_id`, `job_revision`,
`post_id`, `post_revision`, approval and provenance references, and UTC scheduled
and not-after instants. Authorization is the separate callback bearer token;
`Idempotency-Key` is the stable delivery ID. No redirect or proxy is used. The
socket must be canonical, mode 0600 and owned by the dedicated service user.
Its parent must already exist, be canonical, owned by that same user and mode
0700, at configuration load, construction and every connection. Before sending
any HTTP bytes, the connected peer must have the daemon's effective UID, checked
with Linux SO_PEERCRED or macOS LOCAL_PEERCRED; unsupported platforms refuse.
The directory and socket identities are checked again after connecting. This
requires both services in the dedicated account and does not isolate them from
a malicious process already running as that account. The socket path cannot be
used as an authority grant. No callback listener is required at configuration
load, but parent custody must already be provisioned.
The callback has a two-second deadline and a 4096-byte response limit.

A success response is HTTP 200 or 202 and an exact versioned receipt binding
the delivery ID, job ID and revision. `queued` or `duplicate` requires a bounded
`publish_intent_id`; `ignored` requires a bounded reason and no intent ID.
The consumer must authenticate this caller and atomically save its inbox receipt
and intent in its own SQLite database before acknowledging. A replay of the
same delivery must return that original receipt; a changed event under that
identity must conflict. Receiving this receipt means durable consumer intake,
not provider publication. Provider approval, suppression, edits and social
outcomes remain the consumer/router's responsibility.

## Cancel and reschedule

These controls are a source follow-up to the first candidate. The immutable
v0.1.0-rc.1 candidate does not include them; use the installed version's contract.

The scheduling credential may POST `/v1/jobs/cancel` with `job_id` and
`expected_revision`. POST `/v1/jobs/reschedule` adds `run_at`, `time_zone` and
optional `delivery_window_seconds` using the existing flat format. No owner,
request key, nested time object, or callback address is accepted. The response
is the same Job object as create/inspect; `expected_revision` is its current
`state_revision`, a positive integer. Stale changes return409, missing or
cross-owner jobs404, wrong roles403, invalid fields400 and overlapping windows429.

Only a never-attempted SCHEDULED job whose delivery window is still open can change.
At or after its current deadline, both controls refuse409 even before a timer
has recorded MISSED. Refusal preserves the original; dispatch later reconciles
it as MISSED without a callback. An expired original cannot be revived. Cancel and reschedule serialize
with dispatch's durable claim in the same SQLite transaction. If cancellation
commits first, state becomes CANCELED and no callback can start. If a firing
claim commits first, both controls refuse409 even if the caller supplies the
new in-flight revision. This cannot retract a callback that already started.
Unknown/retry/terminal history cannot be erased with a control or replacement ID.

Rescheduling retains the job ID, original `request` and its digest, content,
approval and provenance references. `schedule` is the separate effective time
and zone; `due_utc` and `deadline_utc` follow that schedule. The operation advances
`job_revision`, delivery identity and `state_revision`, atomically releasing the
old reservation and checking the new300-second nonoverlapping window. Repeating
the exact still-future effective schedule is a no-op, returning the same revision.
Rescheduling refuses429 before consuming the state-revision reserve needed for
firing, bounded retries and cancellation. No callback fires at the old time. A normal acknowledged attempt fires at the
new time; ambiguous retries reuse the same event and delivery identity rather
than claiming exactly-once transport. `job_revision` stays stable through claims
and retries while `state_revision` changes. Callback acknowledgements must bind
the event's job revision, not a later state revision.

If a control response is lost, inspect the job to reconcile its current revision
and schedule. A retry with the old revision refuses rather than mutating twice.
An original create replay returns the current saved job, including controls;
it never restores the original schedule. The fixed client exposes `jobs-cancel`
and `jobs-reschedule`, each reading that JSON object from stdin with the
scheduling token. Caller-supplied owner flags remain refused.

Schema2 stores these controls in the same database. Normal service startup
refuses schema1. After stopping the sole old daemon and preserving a compatible
backup, an accepted offline operator step may run the newer `zeoagenda` with
its usual `--jobs-database` and `--jobs-config` plus `--jobs-upgrade-v1`. It takes
the writer lock, migrates the existing typed rows/attempts/receipts transactionally,
validates them, closes the database and exits without a listener or dispatcher.
It never creates a missing journal. A precommit validation or write failure rolls back. A commit or closing failure
can leave an unknown outcome: preserve the journal and reconcile its schema
before any retry or downgrade. Unknown or inconsistent schemas are not reset. Start the service separately after successful
upgrade and receiving. Older schema1 binaries cannot read schema2; rollback
requires a reviewed compatible restore, never a silent downgrade or fresh DB.

## Failure and bounds

The database transaction commits an IN_FLIGHT attempt before a callback.
A lost response, non-success HTTP status or invalid receipt remains UNKNOWN.
Restart retains the claim and waits for the ten-second lease; replay uses the
same event identity. At most four attempts are allowed, with delays of five,
30 and 120 seconds. These are next-eligible minima, not exact callback times.
A later definite refusal never erases earlier uncertainty.
Never-attempted expiry is MISSED; unresolved prior delivery is EXPIRED_UNKNOWN.
An exhausted ambiguous job is FAILED_UNKNOWN. Do not treat any of these as a
license to publish again. A durable consumer acknowledgement is DELIVERED.

Capacity is bounded to 50 open jobs per owner and 500 service-wide, with eight
KiB of logical retained-growth accounting per immutable job, including four
attempts and the receipt. Retained terminal jobs still count; there is no silent
replay eviction. Owner accounting is two MiB and service accounting is 16 MiB.
SQLite uses 4096-byte pages with 4096 pages maximum, a two-MiB page cache, no
mmap, WAL and FULL synchronous commits. These settings are bounds, not a measured
peak-memory or disk-use qualification. Backup/retention requires separately
accepted online SQLite backup and restore procedures; copying a live DB file
alone is not a backup contract.

Run `make verify` on the approved Linux gate host. Tests cover transactional
claim failure, lost responses, invalid acknowledgements, restart leases,
expiry, role and owner separation, duplicate request fields and capacity.
Control tests cover firing races, stale/owner refusal, old/new schedule effects,
restart, explicit schema migration and rollback, plus direct HTTP/client binding.
Native tests and an installation/real non-publishing callback receipt must be
reported separately; source examples are not that evidence.
