# Agenda ↔ Runtime reminder integration — 31 October 2026

This revision implements the missing source integration with the supplied Agenda
council archive `1f351620f440af0aff99378acaf0598f467659e6`. It does not install,
activate or grant production authority. The previous Runtime improvements remain.

## Binding remains unavailable pending the owning wire test

The following Runtime method/configuration descriptions are the **proposed paired
source contract**, not proof that the current owning Runtime handler implements
or admits it. Keep the reminder adapter unbound in deployment until a test using
the actual current Runtime handler and Agenda caller has passed through the
owning route. Framed fake-peer tests in this repository do not establish that
wire compatibility. The Hetzner personal-only service omits `--runtime-socket`.
Without a received gateway, reminder creation returns NOT_IMPLEMENTED and writes
no orphan PENDING row.

## Implemented Agenda path and proposed Runtime receiving

1. A separately provisioned seat authenticates to Agenda's existing task and
   productivity APIs. Operator and Architect use the same owner boundaries.
2. Agenda commits immutable reminder intent before external work. Its bounded
   outbox pump registers pending requests, reconciles unknown responses and
   forwards cancellation. It runs immediately at daemon startup, then every five
   seconds, up to 64 records/four seconds per pass, with a fair continuation cursor.
   This pump never decides when to send a reminder or wake an actor.
3. `--runtime-socket` selects Runtime's length-prefixed seat socket. Runtime
   observes the kernel peer before and after reading a request. There is no
   request field for PID, principal, organization or binding authority.
4. Protected Runtime startup installs a delegation for the exact Agenda process
   and explicit owner/binding pairs. The current organization binding lock spans
   the entire durable create/read/cancel effect. Revoked, replaced, expired,
   corrupt and missing bindings refuse; a shared UID does not grant access.
5. Runtime expands a finite schedule in one canonical notification-journal
   transaction. The full source intent digest prevents changed-content replay.
   All occurrences retain their Runtime schedule, occurrence and message keys.
6. Runtime's existing lifecycle supervisor ticks the notification worker. A
   cross-process worker lock spans send and receipt, preventing a competing tick
   from recovering an attempt still in flight. Cancellation and registration use
   the existing short journal lock and do not wait for transport.
7. The optional Messenger v2 adapter checks binding and credential scope before
   charging an attempt, then rechecks at dispatch. Its purpose, recipient list,
   expiry and exact service identity are checked on every call. A withheld grant
   spends no send attempts. Lost/invalid/uncorrelated responses remain uncertain.

The configured process is a **delegated Agenda service**, not the originating
actor. Its trust scope is explicitly all listed owner seats for notifications.
Agenda's per-seat verifier is responsible for its own HTTP caller authorization;
Runtime independently limits the daemon to the configured owners and current
bindings. Do not give the daemon a catch-all owner grant or share its process.

## Wire and state

Existing `notification.create`, `notification.inspect`, `notification.cancel`
remain available to the configured authority. The hard-coded `zeocontrolling`
restriction is removed. No default authority is granted.

New seat-socket methods:

- `notification.schedule.ensure`: params are the full Agenda `ReminderIntent`.
- `notification.schedule.cancel`: same immutable intent, not a replacement ID.

Envelope: `api_version: 1`, `request_id`, `method`, `params`. Requests and responses
are a four-byte big-endian length followed by JSON. The Agenda client caps replies
at 64 KiB, binds request/intent IDs, rejects duplicate/unknown JSON fields and
bounds each call to four seconds. Transport uncertainty is not absence.

Finite recurrence: 1–366 occurrences; one occurrence has no interval; repeated
occurrences have elapsed intervals of 300–31,536,000 seconds. Each occurrence
retains the supplied positive expiry window, at most five minutes. Long intervals
are added iteratively to avoid duration overflow. These are not local-wall-clock
or DST recurrence rules. Unserved expired occurrences become MISSED; old ticks do
not produce simultaneous late copies. The established initial-plus-three retry
limit and 60/hour, 500/day principal/service counters remain in force.

Receipts contain `id`, original `schedule_id`, `state`, `evidence_ref`:

| State | Meaning |
|---|---|
| REGISTERED | Durable registration; no delivery claim, including unresolved attempts |
| STORED | One-time reminder has a correlated mailbox-storage receipt |
| MISSED | One-time reminder expired without a send attempt |
| CANCELLED | Cancellation is settled; no unresolved send remains in the cancelled schedule |
| COMPLETED | New paired-Agenda extension: every occurrence of a recurring schedule is terminal |

COMPLETED is not “all delivered”: inspect Runtime's individual notification
outcomes for stored, missed, refused or cancelled occurrences. One occurrence
cannot complete a recurring schedule. A cancellation race with an unknown send
remains unresolved; it is never converted into confirmed cancellation. For a
recurring cancellation, already terminal occurrences are retained and all other
occurrences must be cancelled before a CANCELLED receipt is returned.

Cancellation before unknown registration creates the same atomic group already
cancelled. It cannot briefly become dispatchable. Missing/corrupt aggregate state
or a partially missing group never recreates entries or resets attempt counters.

## Protected startup configuration

Runtime accepts paired `--agenda-bridge-config` and `--agenda-bridge-sha256` flags
on `zeo run`, together with its existing `--seat-socket` and `--seat-user` options.
The config is an owned private file in protected directories; requests cannot
install or replace it. Its digest is reread during each authority operation.

Configuration shape (values below describe fields, not usable authority):

```json
{
  "schema": "zeo.agenda-bridge/v1",
  "peer": {"pid": 1234, "uid": 501, "parent_pid": 100,
           "birth": "KERNEL-OBSERVED", "executable": "/installed/zeoagenda"},
  "expires_at": "2026-11-01T00:00:00Z",
  "grants": [{
    "owner": "profrod",
    "binding_root": "/protected/runtime/organization",
    "project": "COPY THE COMPLETE EXISTING organization.Project OBJECT",
    "binding": "COPY THE COMPLETE CURRENT organization.BindingEvent OBJECT"
  }],
  "messenger": {
    "url": "http://messenger",
    "unix_socket": "/protected/messenger/delivery.sock",
    "credential_file": "/protected/runtime/agenda-messenger.json"
  }
}
```

`project` and `binding` must be actual JSON objects, validated against the existing
journal. They are not created by this configuration. One explicit grant per owner;
no duplicate principal mappings. The config may omit `messenger` for registration
and cancellation qualification with **no dispatch**. The check command is read-only:

```sh
go build -o zeo-agenda-bridge ./cmd/zeo-agenda-bridge
zeo-agenda-bridge --observe-pid ACTUAL_AGENDA_PID
zeo-agenda-bridge --config /protected/bridge.json --sha256 ACTUAL_SHA256
```

The observation command reads the kernel; do not construct a birth identity from
`ps` text. The check command verifies live peer and current bindings. Config expiry
is explicit. After Agenda restart, PID reuse, seat replacement or binding expiry,
a qualified owner must update the delegation and restart Runtime with its new
pin. Stable principal identity preserves reminder IDs across that renewal. A
missing/unreadable peer refuses; there is no UID-only or old-PID fallback.

Start the paired Agenda source using its existing seat credentials plus:

```sh
zeoagenda --state /owned/agenda-state \
  --credentials /owned/agenda-credentials.json \
  --runtime-socket /protected/runtime/seat.sock
```

Agenda may start before Runtime; its durable outbox retries registration without
changing intent. No manual session input is required for registration recovery or
due-time dispatch. This is reminder transport, not actor work admission/waking.
Agenda's task-calendar/occurrence-import and budget/acceptance interfaces remain
separate from this reminder bridge; this change does not manufacture those grants.

## Messenger boundary

The adapter implements the **actual** supplied Messenger `/v2/accept` request:
`op_key`, `to`, `subject`, `body`, numeric `priority`. It verifies the returned
`accepted` state and the deterministic message ID derived from sender and key.
Only HTTPS (normal certificate verification, no redirects) or an explicit local
Unix socket is supported. No legacy relay-store write, shell command, environment
key or invented endpoint is used.

The private credential document contains `sender: "zeoagenda"`, `token`,
`purpose: "agenda-reminders"`, `expires_at`, and an explicit `recipients` array.
The service token must actually be provisioned by the transport owner; changing a
label in this document does not create a Messenger identity. Runtime retains the
key; Agenda and actors do not receive it. This file adapter is not Connect issuance.

**The supplied `zmsg-deliveryd` executable is shadow-only.** Its genuine mailbox
receipt proves storage in that selected v2 store, not receipt in the currently
operational organization mailbox, actor delivery, actor wake or task completion.
Live deployment therefore still requires Messenger's adopted service identity and
route. This revision does not relabel its shadow mode or bypass that boundary.

## Receiving-host acceptance

Before activation, qualify the actual Unix socket's peer observation on the
receiving Linux/macOS host under its intended UIDs. Verify denied UID, wrong PID,
PID reuse, expired/revoked binding, restart with new delegation, no-secrets logs,
notification-before-due refusal, full finite recurrence, unknown response/replay,
cancellation race and process death during send. First run with no transport
configuration is registration-only (local journals are written, no mailbox write); qualify transport separately
with synthetic recipients. Source compilation and in-memory/stdin tests do not
establish this host or route qualification.

See the bundle's VALIDATION.md for exact source commits, commands, pins versus
explicit compatibility overrides, failures and limitations. Nothing is deployed.

## Upgrade and rollback

Upgrade the paired Agenda and Runtime source together after backing up their
owned state with writers stopped. New Runtime notifications may contain
`source_digest`; new Agenda snapshots may contain `COMPLETED`. Older strict
readers can refuse these states. Do not downgrade binaries over newer state or
reset stores/counters to make a downgrade start. Rollback requires a reviewed
state-compatible plan; restoring an old snapshot after external sends can erase
idempotency evidence and is not a safe automatic rollback.

## Recovery call rate and failure visibility

With an explicitly received gateway, the daemon immediately polls non-terminal
registration/status rows, then every five seconds, at most 64 reconciliations
within a four-second batch. A registered row can be Ensured again with the same
immutable ID; Runtime must durably deduplicate and return its original/current
receipt without treating polling as a new reminder or send attempt. Due-time
expansion and dispatch stay exclusively in Runtime. Pump failures log a fixed
UNAVAILABLE/UNKNOWN/TIMEOUT/CAPACITY class, preserving original intents and
avoiding private payload or credential contents in logs. Runtime's owner has
been supplied this rate and the still-required actual handler wire-test input.

Pending/non-terminal reminders reserve 32 KiB per row inside owner/shared byte
budgets so an admitted external result or cancellation receipt can still be
persisted after ordinary writes reach the owner's share. Terminal records retain
their real receipts and durable identities; no unresolved row is deleted to
manufacture free space.
