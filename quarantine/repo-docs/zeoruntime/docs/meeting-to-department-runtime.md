# Meeting-to-department runtime

<!-- DOC-DATE: 2026-09-05 · LAST-REVIEWED: 2026-09-05 · (Rev 1) -->

This is the beginner guide to the zeo-runtime half of the first ZEO App → zeo-runtime →
ZeoCore business workflow.

## What works now

zeo-runtime can:

1. admit an explicitly supplied local transcript as a private, immutable meeting artifact;
2. admit a summary and action candidates only when every material claim has transcript spans;
3. record an Operator confirmation or refusal bound to an exact interpretation revision;
4. authorize one exact, allow-listed ZeoCore operation using an existing capability lease;
5. prevent a repeated authorization from looking executable again;
6. admit provider receipts and require read-back reconciliation after an ambiguous result;
7. turn a confirmed action into a WorkPacket through the existing organization binding fence; and
8. reconstruct the complete meeting snapshot for ZEO App after restart or cache loss.

It does not yet transcribe audio, summarize with a production model, call ZeoCore, create a Notion
page, read Google data, or create a Gmail draft. Those are separate app and ZeoCore adapters. The
runtime owns their authorization and receipts; it does not pretend their provider effects happened.

## Safety model in plain English

- The app sends transcript text, not a path that lets the service read arbitrary files.
- Only `IMPORTED_TRANSCRIPT` and `ZOOM_LOCAL_TRANSCRIPT` are accepted source classes.
- The transcript is data. Text saying “send this now” cannot call a tool.
- An action needing clarification cannot be confirmed.
- A confirmation names the exact interpretation and must pass the current Operator binding fence, so later model output or a stale caller cannot change what was approved.
- Gmail sending and Calendar mutation are absent from the v1 allow-list.
- The first authorization says `EXECUTE`. A repeated request says `RECONCILE` or `REPLAY_FINAL`.
- A provider timeout is `AMBIGUOUS`; it must be read back before any retry.
- A WorkPacket carries the immutable Operator-binding receipt as its authorization and still needs a current owner-seat binding, capsule and provider subject. Meeting text grants none.

## Verify it from a clean checkout

You need Go 1.27 as declared in `go.mod`.

```bash
make meeting-runtime-test
```

That focused target compiles the JSON schema, validates every sanitized fixture, runs the meeting
ledger refusal tests, and performs a real request/response round trip over a mode-0600 Unix socket.

Before committing any repository change, run the complete runtime gate:

```bash
make verify-runtime
```

## The app-facing sequence

ZEO App talks to the existing socket at `<runtime-root>/service/zeo.sock`. Every request uses the
existing envelope:

```json
{
  "api_version": 1,
  "request_id": "request_0123456789abcdef",
  "method": "meeting.artifact.admit",
  "params": {}
}
```

Use the sanitized payloads in [`../protocol/fixtures/`](../protocol/fixtures/) as examples. Do not
put a real transcript, Sheet row, email address, token or provider response in a fixture.

The normal order is:

```text
meeting.artifact.admit
meeting.interpretation.admit
meeting.snapshot
meeting.action.decide
meeting.action.release
capability.lease.create
meeting.capability.authorize
ZeoCore executes only when disposition = EXECUTE
meeting.capability.receipt.admit
meeting.capability.reconcile when the receipt is AMBIGUOUS
meeting.snapshot
```

## How ZeoCore must use an authorization

`meeting.capability.authorize` returns:

- `EXECUTE` — this exact invocation may run once;
- `RECONCILE` — do not repeat the effect; inspect the provider and file reconciliation evidence; or
- `REPLAY_FINAL` — the runtime already has a terminal receipt or reconciliation; do nothing again.

The closed operation set is:

```text
notion.page.upsert
sheets.values.read
calendar.events.list
gmail.draft.create
gmail.draft.get
gmail.draft.reconcile
```

Any other operation refuses before the capability lease is consumed.

## Where local state lives

Under the configured runtime root:

```text
meetings/
  artifacts/<meeting-id>/artifact.json
  artifacts/<meeting-id>/transcript.txt
  interpretations/
  action-decisions/
  action-releases/
  invocations/
  invocation-receipts/
  invocation-reconciliations/
```

Directories are mode `0700`; transcript and JSON files are mode `0600`. Git never owns this data.

## What the first Rasa dogfood still needs

Before a real run, the Operator selects:

1. the Rasa organization/project;
2. the Notion parent and permission to store the full transcript;
3. the participant Sheet, tab/range and column meanings;
4. the Calendar, timezone, working hours, duration and number of slots;
5. whether drafts contain slots, a booking link, or both;
6. the first canary recipient count; and
7. which proposed actions become WorkPackets.

The first run creates drafts only. Sending remains a later, separately governed irreversible effect.
