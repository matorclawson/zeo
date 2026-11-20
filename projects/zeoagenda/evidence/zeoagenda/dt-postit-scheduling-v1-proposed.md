# dt-postit scheduling contract — proposed version 1

Date: November 20, 2026. Owner: Agenda maintainer. Consumer: dt-postit.
Status: design proposal for builder implementation against mocks; NOT an implemented,
adopted or installed API. Architect acceptance and the named dependency owners'
interface agreement are required before production binding. Existing reminder
methods must not be passed off as this job service.

## Purpose and boundary

Agenda owns the durable scheduled job, its logical time, ordering and delivery
receipt. The host-timer service owns actor-independent due-time activation and
supervision. dt-postit owns posts, their calendar, user/agent provenance, approval,
media staging and a durable publication-intent inbox. ZEOconnect owns identity,
allowed operations, account access and actual social-network effects. A timer
calls a programmatic worker, never a seat session or a model. dt-postit has no
cron and holds no credentials, bearer tokens or storage keys.

A callback means "enqueue this approved post revision for publishing," not "the
social network has published it." Callback receipt, publication attempt and
confirmed social-network publication are separate records.

## What is already present, and what is missing

Source inspected: integrated Agenda Go source at cea37cc3e193fc64c819bd739be82004440d98e4.
Later license/changelog merges change documentation/metadata only. No installed
Agenda job or callback service is asserted. Sizes are engineering scope, not
promised calendar dates: S = bounded local change; M = durable API/module work;
L = cross-component implementation and failure/restart qualification.

| Capability | Existing source | Gap for dt-postit | Size and owner |
|---|---|---|---|
| Durable intent and owner isolation | Typed journal, single writer, atomic replacement, replay checks, limits | A typed publish-job aggregate and immutable callback identity; do not create hidden Todo rows or put commands in reminder text | M, Agenda |
| Schedule at an instant | reminder.create binds an existing open owned Todo, a future due instant, expiry and immutable request ID | General job API without a Todo requirement; timezone validation and consumer/post references | M, Agenda |
| Reschedule | Todo deadlines can move; reminder intent cannot be edited | Revision-checked job rescheduling and stale-dispatch fencing | M, Agenda with timer owner |
| Cancel/list | reminder.cancel/list exist; cancellation may remain pending until gateway evidence | Job-specific cancellation race semantics, pagination and terminal history | M, Agenda |
| Time zones | Time instants exist; reminder intervals are elapsed seconds, not wall-clock rules | IANA-zone/offset validation and pinned timezone-data tests; v1 is one-shot only | S, Agenda |
| Due-time execution | Existing daemon pump registers/reconciles reminders; it does not fire callbacks | Programmatic host timer plus durable worker, startup catch-up, leases, clock-health refusal and supervision | L, timer owner/Runtime with Agenda |
| Callback | Reminder adapter registers notification schedules, with mailbox-storage receipts | Authenticated dt-postit event transport, inbox acknowledgement and reconciliation | L, Agenda, Connect, dt-postit |
| Retry/recovery | Reminder adapter has immutable IDs and UNKNOWN outcomes; current pump retries registration/status | Callback-specific attempt journal, bounded backoff, late/unknown outcomes and outage alerts | M, Agenda plus timer/Connect |
| Publishing effects | None in Agenda | Approval gate, durable publish intent and Connect account operation; no credentials in app | L, dt-postit/Connect; separate owning contract |

Overall delivery is L. The existing source is useful infrastructure, not a ready
webhook service. The builder may implement the types, API client port, inbox,
calendar states and tests now; actual timer/identity/transport wiring is blocked
on owner agreement and implementation. This document requests no production job.

## Proposed API surface

Paths below are proposed relative routes on the authenticated local Agenda API;
there is no supplied hostname, port or deployed endpoint. A Connect/Runtime-
verified service binding authenticates calls. Caller scope supplies organization
and scheduling owner; body fields never grant them. Operations are restricted to
the registered dt-postit consumer. No arbitrary callback URL, shell command,
executable path, message recipient or network destination is accepted.

- POST /v1/jobs/schedule — create one job, return 201 (or replay 200).
- POST /v1/jobs/{job_id}/reschedule — compare-and-swap to a new time, return 200.
- POST /v1/jobs/{job_id}/cancel — cancel if still safely cancelable, return 200.
- GET /v1/jobs/{job_id} — inspect own job and delivery outcome, return 200.
- GET /v1/jobs?state=...&limit=...&cursor=... — list caller-owned jobs, return 200.

Mutations require an opaque request_id, scoped to caller and operation, and an
identical body on replay. Reuse with different bytes/meaning returns 409
IDEMPOTENCY_CONFLICT. Replay is checked before revision comparison, so a lost
successful response can be recovered with the original request. The result and
canonical body digest are committed before replying. If an old replay record is
no longer retained, return 410 REPLAY_EXPIRED; never treat it as a fresh mutation.
This is new job replay behavior, not a claim about every existing reminder API.

Example schedule request (example identifiers, not authorization):

```json
{
  "api_version": 1,
  "request_id": "schedule-request-001",
  "consumer": "dt-postit",
  "post_id": "post-001",
  "post_revision": 3,
  "approval_ref": "approval-001",
  "provenance_ref": "requester-001",
  "when": {
    "run_at": "2026-11-25T09:30:00+00:00",
    "time_zone": "Europe/London"
  },
  "delivery_window_seconds": 300
}
```

No post text, social credential, media bytes, media URL or storage key is stored
in the job. approval_ref/provenance_ref are opaque dt-postit records, not bearer
authority. dt-postit must keep their audit history and recheck current approval
before queuing a publish. Connect independently checks allowed social accounts.

Job response includes api_version, job_id, revision, state, post_id,
post_revision, run_at_utc, time_zone, delivery_deadline_utc, created_at_utc,
updated_at_utc, and nullable next_attempt_at_utc, delivery_id,
last_delivery_outcome and failure_code. Original request time and previous job
revisions stay in history; observed delivery is never inferred from due time.
No response contains a token, key or raw upstream error with private content.

### Time and timezone rules

run_at is an RFC3339 timestamp with explicit offset and whole-second precision.
time_zone is a real IANA zone. Validate the supplied offset and civil time against
that zone at the resolved instant. Invalid zones, nonexistent DST local times and
zone/offset mismatches return 422 INVALID_TIME. An ambiguous local time is resolved
only by an explicitly supplied valid offset; never select a fold silently.
Store the normalized UTC instant, original offset/civil representation, IANA
zone and timezone-data version. Subsequent timezone-database changes do not move
an accepted one-shot job. No local-machine timezone is used implicitly.

New or rescheduled jobs must be strictly in the future at commit. Expiry is
run_at_utc plus delivery_window_seconds, an integer 1..300 (default 300). Never
claim exact-second delivery: the guarantee is no intentional start before due,
then a best-effort attempt within the window when the host and dependencies are
available. The actual launch-latency target requires measured owner acceptance.
Daily/weekly cron expressions and timezone-sensitive recurrence are out of v1;
future recurring features require a separate explicit policy, not every_seconds.

### Reschedule, cancel and listing

Reschedule body: api_version, request_id, expected_revision, when and optional
delivery_window_seconds. It atomically fences the old scheduled revision and
commits the replacement. Success increments revision, invalidates the previous
event and yields a new delivery_id when that revision fires. The post revision
and provenance are unchanged; changing content requires a new approved post
revision and an explicit new schedule request.

Reschedule is allowed only while SCHEDULED or RETRY_WAIT with every prior attempt
known not accepted. An IN_FLIGHT, UNKNOWN, DELIVERED or EXPIRED_UNKNOWN job returns
409 OUTCOME_NOT_SETTLED. Do not invent a new event identity to escape an uncertain
prior effect. A social-network request already in flight cannot be undone.

Cancel body: api_version, request_id, expected_revision. Canceling a safely
unclaimed job durably returns CANCELLED and fences future claims. Replaying that
request returns the original result. An in-flight or ambiguous effect returns
409 OUTCOME_NOT_SETTLED; it does not claim cancellation. A delivered callback
returns 409 CALLBACK_ALREADY_ACCEPTED; dt-postit/Connect must separately cancel
an unpublished publish intent if their owning contract permits it. Cancellation
of a schedule never means deletion of a published social post.

List is sorted by run_at_utc then job_id, with state/post_id filters and opaque,
caller-bound snapshot cursor. Default limit 50, maximum 100. Unknown/expired
cursor returns 410 CURSOR_EXPIRED; no cross-owner enumeration. Terminal records
are inspectable until an explicit retention policy expires them. They are not
silently removed to free admission capacity.

## Callback and authentication

Proposed callback: POST /internal/schedule-events in dt-postit, JSON only.
The relative route is implemented by dt-postit, registered by deployment and
reached through a Connect-owned, allowlisted local delivery adapter. Agenda
chooses the fixed consumer operation, never a caller-supplied URL.

Proposed transport binding: a protected local proxy verifies the scheduling
worker's current service principal and dispatch delegation, then forwards to
dt-postit's private listener with verified, request-bound caller context. The
application accepts only that registered transport and scope. Shared OS UID,
loopback address, an owner string or a spoofable HTTP header alone is NOT
authentication. dt-postit stores no signing/bearer secret. Exact binding proof,
revocation, service endpoint and authority verifier must be supplied/accepted by
Connect and Runtime; they are NOT available from the present Agenda reminder
adapter. No homemade HMAC key or invented production credential is prescribed.

Example callback payload:

```json
{
  "api_version": 1,
  "event_type": "publish_due",
  "delivery_id": "delivery-001",
  "job_id": "job-001",
  "job_revision": 1,
  "post_id": "post-001",
  "post_revision": 3,
  "approval_ref": "approval-001",
  "provenance_ref": "requester-001",
  "scheduled_for_utc": "2026-11-25T09:30:00Z",
  "not_after_utc": "2026-11-25T09:35:00Z"
}
```

The transport also supplies authenticated organization/consumer context; it is
not selected from JSON. delivery_id is stable for job_id plus job_revision for
all attempts, retries and restarts. Attempt number is transport telemetry and
does not change the logical event or its digest. Reject unknown fields,
duplicate JSON keys, unsupported versions and mismatched digest/identity.

Before acknowledging, dt-postit atomically commits an inbox row unique on the
authenticated organization, consumer and delivery_id, the canonical event digest,
and a durable publish-intent outbox record. It must check current post revision,
current approval and any revoked/canceled post before starting a new intent.
It uses delivery_id as the publication operation key through Connect. Connect
must define how each social network's uncertain effects reconcile; Agenda does
not promise exactly-once social posting.

A successful acknowledgement is 200 or 202 only after durable commit, with
api_version, delivery_id, job_id, job_revision, outcome and publish_intent_id.
outcome is queued or duplicate, with the original publish_intent_id returned on
replay. A known obsolete/revoked post is acknowledged as outcome ignored with
an explicit reason and no publish_intent_id; it is never posted. The replay of
an existing delivery ID with a different digest returns 409 DELIVERY_CONFLICT
and never replaces its existing work. No raw content is echoed.

Agenda records a valid acknowledgement as DELIVERED plus its actual outcome;
that word refers to callback delivery only. The dt-postit calendar must show
queued/ignored/failed/published from dt-postit's own receipt chain, not turn
DELIVERED into published. Missing, invalid or uncorrelated acknowledgements are
UNKNOWN, not success and not proof that no effect happened.

## Delivery, ordering, retries and downtime

Guarantee: durable intent with duplicate-permitting, at-least-once ATTEMPTS while
within the delivery window and the attempt budget. It is not unconditional
at-least-once receipt, exactly-once callback execution, or exactly-once social
posting. Four total attempts maximum: initial due attempt, then delays 5, 30 and
120 seconds measured after each completed failed attempt. Each call has a
10-second deadline. Stop before starting an attempt at/after not_after_utc.
One durable lease/claim per job revision; expiry/restart may cause replay, never
new logical event IDs. Persist attempt outcome and next eligible time before
releasing the claim. Lease/clock-failure handling must be qualified by the host
worker owner before activation, not inferred from a process being alive.

Retry connection failure, timeout, invalid/lost acknowledgement, 408, 429 and
5xx with the SAME delivery_id and payload. A bounded valid Retry-After may defer
the next retry beyond the normal delay but not beyond expiry; it does not add
attempts. An uncertain prior effect remains flagged UNKNOWN until a valid
acknowledgement or definitive owner reconciliation resolves it. Other 4xx
fail closed with a nonsecret reason. They become FAILED only when no earlier
effect remains ambiguous; otherwise retain UNKNOWN/EXPIRED_UNKNOWN. A delivery
conflict or authentication/integrity failure also produces an operator alert. Transport
must distinguish a verified application refusal from an unverified intermediary
response before labeling any prior effect absent.

If dt-postit is down, the queue persists and these same retries apply. If it
returns before expiry, it durably deduplicates the replay. Startup catch-up
claims overdue jobs only inside their original window, without changing the
original due time. If no attempt could have been accepted, expiry becomes
MISSED; if any effect remains ambiguous, it becomes EXPIRED_UNKNOWN. Never
label an uncertain callback as definitively missed, cancel it and submit a new
publish automatically. Attempt exhaustion with known refusal becomes FAILED.

After expiry, a reconciliation read may recover an already-committed inbox
receipt, but cannot create a fresh publish intent. dt-postit returns the old
receipt for an existing matching delivery_id even after the window; a new event
past the deadline is refused. Definitive absence must be obtained from the
owning inbox, not inferred from network silence. UI surfaces missed, failed and
unknown outcomes for a human/agent decision; resubmission needs explicit fresh
approval. Failures alert through an owning route outside the unavailable app;
no seat or model is needed for retry, catch-up or alert emission.

Eligible claims are ordered by due time then stable job ID, with bounded fair
rotation between scheduling owners. Per-owner ordering of external social
network completion is not guaranteed. dt-postit must encode any required
per-account sequencing in its publication queue and Connect operation contract.

## Proposed pilot limits, error handling and retention

These are proposed job ceilings, not newly available capacity: 50 open jobs per
authenticated scheduling owner, 500 across the service and 4,096 retained rows,
subject to earlier aggregate/per-owner byte refusal. They match present reminder
count ceilings but are NOT granted by reminder admission. Before enablement,
account for job rows, retained replay keys and worst-case receipts inside the
shared journal budget; do not double-count a separate 500-job allowance alongside
500 reminders. Larger calendars require an explicit capacity decision.

Request body maximum 8 KiB; callback maximum 4 KiB; opaque identifiers maximum
128 UTF-8 bytes; no content/media fields. No arbitrary custom callback payload.
Requests over bounds return 413/422. Identity/permission refusal is 401/403;
missing own job 404; replay/revision/unsettled-effect conflict 409; expired replay
or cursor 410; capacity 507 with retryable=false; unavailable authority, timer
or callback binding 503 before new dispatch is accepted. A lost response after a
possible commit is returned/reconciled as UNKNOWN, not an asserted no-op. A
known suspended consumer can inspect/cancel settled jobs without new admission.

Successes persist before response; retention must keep idempotency records at
least through delivery, reconciliation and consumer inbox retention. The exact
retention duration and archive operator are unresolved deployment prerequisites.
No automatic compaction or deletion is authorized by this proposal. Saturation
refuses new work and raises a nonsecret capacity alert; existing uncertain work
must not be evicted. "Healthy" is not inferred from socket presence alone.

## Acceptance, unresolved bindings and ownership

Before the builders call this production-ready, require:

1. Agenda/Connect/timer owners accept the endpoint names, authorization context,
   limits and proposed attempt/window semantics. Return actual deployment bindings
   and revocation behavior; otherwise routes remain explicitly unavailable.
2. Independent Go/TypeScript contract fixtures cover IANA/DST offsets, identical
   replays, changed-payload conflicts, stale revisions, lease/cancel races,
   duplicate callbacks, unsupported fields, approval revocation and expiry.
3. Exact Linux gates test journal reopen and crash before/after the send and
   before/after inbox commit. The original event must survive every uncertain
   response; a restart must not publish a second intent for the same event.
4. A stopped dt-postit test proves retry, missed-versus-unknown classification,
   owner alert and recovery without a live seat. Timer restart and clock rollback
   are included. Qualification must involve the real owning transport, not only
   fake adapter success.
5. Show a real approved post progressing scheduled -> callback-queued -> Connect
   operation -> confirmed social publication (or a truthful failure), with media
   cleanup under the separate Connect contract. Scheduling receipt alone fails
   this acceptance condition.

This is the first finite co-design artifact, not authority to install a new
scheduler, mint credentials, run a second app timer, or make a private repository
public. Implementation follows contract acceptance and registered work claims.
