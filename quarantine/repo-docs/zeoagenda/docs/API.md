# Task, calendar and Runtime integration API

All endpoints use the daemon's private Unix socket. Task and productivity calls
are POST with JSON and a bearer token when using the local credential adapter.
The containing application may supply its own verifier instead. Neither request
bodies nor seat headers establish identity. All examples are request bodies for
`agenda ... todo` or `agenda ... plan`; replace returned identifiers as indicated.

## Task actions: `/v1/todos`

Envelope: `contractVersion: "agenda-doorbell/v1-proposed"`, `requestId`, `action`,
`input`, and `expectedRevision` (zero for creates/reads).

| Action | Input | Effect |
|---|---|---|
| `todo.add` | `what`, UTC `due`, optional `targetSeat` | Creates own task or offers assignment within verifier-granted scope |
| `todo.accept` | `todoId` | Target owner accepts an offered assignment |
| `todo.move` | `todoId`, UTC `due`, `reason` | Changes deadline, retains history |
| `todo.done` | `todoId`, `evidenceRef` | Records owner's completion; not substantive independent acceptance |
| `todo.cancel` | `todoId`, `reason` | Records cancellation |
| `todo.inspect` | `todoId` | Owner inspection |
| `todo.list` | `{}` | All own tasks |
| `today.list` | `{}` | Own open/offered tasks due before next UTC midnight, including overdue |
| `overdue.list` | `{}` | Verified organization observer's overdue projection |

Task dates currently require UTC seconds `YYYY-MM-DDTHH:MM:SSZ`. Tasks need a due
value; a true undated inbox is not implemented. Move/done/accept/cancel require
the exact current revision. Retrying a mutation uses the original request ID and
identical payload. Fresh intentional edits use new request IDs.

## Planning actions: `/v1/productivity`

Envelope: `{ "action": "...", "input": {...} }`.
All productivity actions require a verified principal.

`plan.get` returns the calling seat's plan. A missing plan has revision zero.
`plan.put` replaces the whole plan; read-modify-write and provide its current
revision. The `plan.revision` field must be omitted or zero in writes. The
`expected_revision` belongs in the enclosing input, not the plan.

New plan request keys bind that expected revision: `plan-<expected_revision>` or
`plan-<expected_revision>-<nonce>`, with canonical decimal revision and a valid
nonempty nonce when supplied. Replay precedes CAS for the latest **four** results
per owner. Older operations return HTTP 410 `PLAN_REPLAY_EXPIRED`; they are never
silently applied again. An evicted key cannot be reissued against a newer
revision. Reconcile an unknown old result by reading the current plan; a fresh
intent requires its own current revision. Retained legacy unscoped keys can only
replay their original receipts; they cannot authorize new writes.

Each seat has a **2 MiB** budget for its encoded owned rows and authored
cross-seat replay/notices, including plans, reminders, series and task/history
payloads. The shared journal is **128 MiB**: 51 full owner shares use 102 MiB,
leaving 26 MiB of aggregate headroom. The owner share does not grow when the
aggregate grows. Reopen and complete encrypted backup use the same bound.
Pending/non-terminal reminders
reserve **32 KiB** each for the largest valid future receipt, and the shared
budget includes those reservations. New reminders are additionally limited to
**50 nonterminal rows per owner and 500 across the org**, the operator's intended
peak. PENDING, UNKNOWN, REGISTERED and CANCEL_REQUESTED count; registration is
not terminal. These counts do not override encoded byte admission: maximum-sized
message/history mixtures may hit the 2 MiB share first. At the count or byte
ceiling, HTTP 507 consumes no ID, revision or external effect; original immutable
replay still succeeds. Terminal receipts free count capacity, while their exact
rows and replay history remain retained. Legacy journals above the new counts
still reopen and can reconcile/cancel/replay, but cannot add new rows while full.
A separate **4,096 total retained reminder row** ceiling also remains until the
archive path is implemented; it includes terminal history and refuses new rows
with HTTP 507 `JOURNAL_STORAGE_LIMIT`. Releasing a nonterminal count slot does
not bypass this lifetime row ceiling, byte limits or retention requirements. Increasing the
aggregate fixes the 51-seat capacity partition only: terminal history is still
retained in the active journal, and retention/archive remains unfinished. It is
not safe to delete terminal rows or their replay/notices to recover space.
Owner quota errors return HTTP 507
`SEAT_STORAGE_LIMIT`; aggregate reservation/file exhaustion returns HTTP 507
`JOURNAL_STORAGE_LIMIT` on todo/productivity routes. Count limits are upper
ceilings, not promises that every maximum-sized record fits. A rejected mutation
is atomic and consumes no revision, replay key or external effect. Other owners
retain their own available share. Existing oversized legacy data may shrink or
replay, but its over-budget footprint cannot grow; replay compaction joins the
next successful transaction without resetting the plan or task history.

```json
{
  "action": "plan.put",
  "input": {
    "request_id": "plan-0-monday",
    "expected_revision": 0,
    "plan": {
      "items": [
        {"todo_id": "RETURNED_TASK_ID", "minutes": 60, "priority": 4, "rank": 10, "depends_on": []}
      ],
      "windows": [
        {"start": "2026-11-03T13:00:00Z", "end": "2026-11-03T17:00:00Z"}
      ],
      "blocks": []
    }
  }
}
```

Priority is 0–5, higher first. Rank is 0–1,000,000, lower first; ties use due time
then task ID. `not_before` is optional. Dependencies must be same-owner tasks and
acyclic; only DONE satisfies them. Each estimate is 1–1,440 minutes. Availability
windows must not overlap. Blocks refer to estimated tasks, fit inside a window,
and cannot overlap other blocks. Adjacent windows/blocks are valid. Windows use
absolute instants, including explicit offsets; clients choose their own local
day boundaries. Each window is at most 24 elapsed hours.

```json
{"action":"plan.preview","input":{"start":"2026-11-03T00:00:00Z","end":"2026-11-04T00:00:00Z"}}
```

The bounded preview (maximum 31 elapsed days) reports capacity, booked/free time,
ready estimated workload, blockers, unestimated tasks, existing blocks, suggested
blocks and unscheduled tasks. `late` lists suggestions ending after their task's
deadline. It packs remaining estimated work into the first fitting free interval,
without task splitting, and subtracts existing blocks in the requested interval.
It does not infer progress from elapsed past bookings. Preview never changes state.
To accept suggestions, read the plan, append the desired blocks and use `plan.put`
with the read revision. A concurrent edit returns 409; reread rather than overwrite.

## Recurring tasks

```json
{"action":"series.register","input":{"request_id":"daily-council","title":"Council report","runtime_loop_id":"REAL_RUNTIME_LOOP_ID"}}
```

Registration records an immutable binding. It does not create a Runtime loop or
assert that the loop exists. `series.list` shows the calling seat's series.

```json
{"action":"series.refresh","input":{"id":"RETURNED_SERIES_ID","start":"2026-11-03T00:00:00Z","end":"2026-11-10T00:00:00Z"}}
```

The injected `TaskCalendar.Occurrences` must verify loop ownership and return
bounded original Runtime `Due` records within the requested interval. Agenda
atomically creates one task per original occurrence, with its deadline as task
due time. Repeated refreshes keep original IDs and completed state. Changed dates
for an already imported occurrence are a conflict, not a silent rewrite.
`series.cancel` with `{ "id": "..." }` stops future imports; existing tasks remain.
It does not cancel the owning Runtime loop. Missing adapter returns 503.

## Reminder registration, inspection and cancellation

```json
{
  "action":"reminder.create",
  "input":{
    "request_id":"report-reminder-1",
    "todo_id":"RETURNED_TASK_ID",
    "message":"The council report is due in five minutes.",
    "due":"2026-11-03T14:55:00Z",
    "expires":"2026-11-03T15:00:00Z",
    "count":1
  }
}
```

One-time reminders use count 1 and no `every_seconds`. Finite elapsed-interval
schedules use count 2–366 and `every_seconds` 300–31,536,000. Expiry is a delivery
window of at most five minutes; the gateway must apply that window relative to
each recurring occurrence. These are elapsed intervals, not timezone-sensitive
wall-clock recurrence. DST-safe daily/weekly rules belong to Runtime.

`reminder.list` reads durable owner-scoped records. `reminder.cancel` records a
cancellation request. `reminder.reconcile`, both using `{ "id": "..." }`, calls
the injected gateway. A Runtime supervisor can call the same service method; the
API does not introduce a background polling scheduler.

The adapter contract is **new and not claimed to match a deployed Runtime wire**:

- `Ensure(context, immutable intent)` deduplicates by exact ID and full payload,
  returns the original schedule ID, and returns current registration status on
  retry. It must never create a new delivery key following response loss.
- `Cancel(context, immutable intent)` serializes against send commitment and
  returns the real result. Agenda preserves cancellation requests during an
  in-flight registration. The supervisor must reconcile again if it remains pending.
- A receipt binds Agenda ID, original Runtime schedule ID, state and evidence ref.
  `REGISTERED` is not delivery. `STORED` is mailbox storage only. `MISSED` and
  `STORED` are terminal here only for a one-time reminder; one occurrence cannot
  complete a recurring schedule. `CANCELLED` requires Runtime evidence.
- The gateway owns identity, send quotas, initial-plus-three retry policy,
  deadline enforcement, reconciliation, Messenger authentication and retention.
  These are not inferred from a fixture or enforced by this intent store.
- Lost responses persist UNKNOWN. Cancellation of unknown registration uses the
  same ID and intent. No unavailable adapter, 503 or retry budget establishes
  definitive non-delivery.

`--runtime-socket /absolute/seat.sock` now installs `Adapters.Reminders` using
Runtime's framed `notification.schedule.ensure/cancel` methods. The daemon's
bounded outbox pump automatically recovers pending registration/cancellation and
refreshes receipts; Runtime owns due-time dispatch. Without the flag reminders
remain durable but unforwarded. `Adapters.Calendar` remains a separate integration.

The paired Runtime adds `COMPLETED` for a finite recurring reminder only after
**every** occurrence is terminal. It does not mean every occurrence was delivered.
Agenda stops polling that completed group. One-time reminders never accept this
state. STORED still means mailbox storage only.

## Operational boundaries

- `Adapters.Verify` grants task/plan identity; `Adapters.Personal` separately grants
  the private personal document. The old execution API additionally requires
  `Adapters.Authorize`, Runtime, Budget and Acceptor implementations.
- Public health only establishes a readable store, not live integrations.
- Agenda plans do not reserve CPU/RAM/tokens, place Pomar instances, wake actors,
  issue Messenger credentials or accept delivered substantive work.
- No implicit operator or Architect superuser exists. All seats can use the same
  interfaces when their verifier credentials are provisioned.

## Runtime integration update — 31 October

Use the paired Runtime revision documented in `docs/RUNTIME-INTEGRATION.md`.
It removes the single-owner restriction, configures a protected process delegation,
observes the kernel peer and holds the current organization binding across the
effect. It supports finite recurrence and shorter expiry windows. A forwarded
owner string alone never creates authority. Live host/socket and Messenger route
qualification remain required; no deployment is claimed.

A missing reminder gateway refuses `reminder.create` with HTTP 503
`NOT_IMPLEMENTED` before any pending intent is written. Synthetic test gateways
and source-level framed tests do not qualify a production Runtime binding.
