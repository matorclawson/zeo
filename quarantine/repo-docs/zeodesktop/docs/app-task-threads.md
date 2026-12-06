# Task threads and alerts: first App-service increment

`sow: zeoapp-SOW-34 rev15`. This increment depends on PR138 (d823286).
It is source work, not an installed service or connected acceptance receipt.
The existing readonly preview entry stays readonly. The explicitly composed
`app/ConversationWeb/task_threads_preview.py` enables feedback only on the
existing HTTPS preview origin after ordinary qualification and install review.
It grants no personal notes, task mutation, approval, actor input or terminal.

Every published task gains a thread. Send stores the original operation ID,
source digest and exact body durably before a fixed `zeoapp -> architect` p1
org-mail request. The sender is the App service; the Tailnet visitor is not an
authenticated operator. The body is untrusted user text. Source changes refuse
new sends and retain the old original. An uncertain reply retains the same ID
and exact bytes. Refresh reconciles; explicit retry uses Messenger's same-key
idempotency. A different body with that ID is refused. Browser storage failure
blocks sending. Device-local response drafts remain separately labelled.

This reuses ConversationWeb's strict JSON/identifier checks and `outbox.freeze`
and the native `OperatorMessaging`/`OperatorThreadsStore` persist-before-send,
receipt, and parent-message correlation semantics. It does not impersonate the
Connect-delegated conversation interface. Messenger's maintained REST sends
`json:true`, returns `{exit, output}`, and export takes `mode`, not `direction`.
GET message is show, not read. This increment performs no incoming read ACK;
its read indicator is the Architect recipient's actual `log_acked_at`.

## Architect: replies and alerts

Reply to the actual feedback mail:

```
ZMAIL_INSTANCE=architect zmsg reply msg-zeoapp-app-task-fb-<operation-id> --body "Your answer"
```

The App matches the exact outgoing ID and `in_reply_to`, from the Architect's
claimed seat, and exposes only that task's correlated replies. Sent means a
stored receipt; read means mailbox acknowledgement; neither is acceptance or
completion. Outcome is shown from explicit resolved alerts and the published
task's state. There is no outcome inferred from answer text.

Write the following owner-published, bounded, regular same-UID file (0644 or
0600; no group/world writes) at the existing threads directory:

`/Volumes/ZeoWorkCS/zeo-evidence/architect/threads/OPERATOR-ALERTS.json`

```json
{
  "schema": "zeoapp.task-alerts/v1",
  "updated_at": "2026-11-01T19:00:00Z",
  "alerts": [{
    "id": "tuesday-workshop-input",
    "task_id": "do-51",
    "at": "2026-11-01T19:00:00Z",
    "urgency": "p1",
    "text": "Please confirm the Tuesday workshop plan in this task's thread.",
    "state": "open",
    "outcome": ""
  }]
}
```

Use the real current task ID, not this illustrative one. Publish atomically.
`p0`, `p1`, `p2` are supported. Set `state: resolved` and a nonempty `outcome`
when actually done; then the banner clears and the outcome appears in its task.
No expiry, message ACK, local checkbox or refresh clears an open alert. A missing
or malformed source reports unavailable, not all-clear. Open alerts cannot silently disappear: omission refuses the new snapshot.
The server returns its last durable alerts with source_state unavailable,
including after service restart and cold browser reload; the warning never
replaces the unresolved text or task action. Resolved
outcomes are retained across service restarts in the bounded journal. Maximum 100 alerts, 128KiB, 4096 UTF-8 bytes per text/outcome.

## Boundaries and remaining acceptance

Origin/Host, strict framing/content type and an expiring SOP-protected nonce
protect the feedback POST. This is CSRF control, not login. Only the fixed
published task/digest is allowed; no browser-specified recipient/seat/priority.
Journal is private SQLite (0700 directory/0600 DB, full synchronous commit),
500 feedback entries, 16KiB UTF-8 text per entry and a 128KiB JSON
wire cap that accommodates maximum valid JSON escaping. It fails closed when full;
no retention deletion is inferred. State root is fixed at
`/Volumes/ZeoWorkCS/zeoapp/task-thread-state` and created only at explicit launch.

Status refresh is at most once per task per 30 seconds. Repeating the original
creation lower bound observes changes to older sends; no advancing watermark
can hide read transitions. Messenger's 500-item/4MiB export bound or credential
scan can refuse a range. Then retained evidence is labelled unverified, never
empty or accepted; long-lived filtered status needs an owner-supported extension.
No background collector, scheduler, broad inbox export endpoint or mail bodies
outside the exact thread are exposed to the browser.

Remaining: native focused and unchanged whole gate, independent source and
placement review, explicit reviewed install/rollback, real browser including
phone and actual send/read/Architect reply/explicit-resolution readback. Do not
call fixtures connected success. Preserve the current installed repository view
and the existing preview sunset. The external Council archive is supplied by the
Architect; inspect that archive's brief rather than create a second package.

## Council T1–T5 successor (before merge/install)

The Architect20:20 ruling is displayed beside the reply box: any tailnet device
or local seat can read/write; these are unverified ordinary requests. The
Architect takes no signature, install, spend, credential or production step on
this path alone. Do not post secrets. ZEOconnect identity is the next step for
threads to carry verified authorship; ordinary effect controls still apply.

T2: new journal rows and every outbound attempt share durable service-wide
rolling caps:3/minute,12/hour,48/day. Checks occur before new journal insertion
and dispatch; old stored/refused originals never dispatch again. Retry attempts
consume the same budget. Only rate-counter metadata older than24h is pruned,
never feedback originals. Limits survive restart and apply across anonymous
visitors. Stateless expiring HMAC nonces replace the256-entry map: GET floods
cannot consume a fixed pool or invalidate an earlier valid nonce. This is CSRF
control, not an authentication claim or a complete network denial-of-service
defence. Slow mail calls still hold the existing service lock (T6 limitation).

T3: binding is the SHA256 of a versioned array of the task's semantic fields
(source_id/project/label/title/state/instructions/copy/owner/deadline/source_url).
Whole-file digest, observed/fetched times and freshness collection fields are
excluded. Shared Python/browser vectors pin UTF8 and null serialization. Raw
Core source_digest remains the unchanged file provenance; no Core schema is
rewritten. A meaningful changed task refuses an original that never dispatched;
refusal is durable. An uncertain original retries only its exact original
snapshot/body/key, even after a republish; it never silently retargets new text.

Explicit Set original aside asks the server to fence the original forever. It
can mark absent/prepared/refused originals terminal; unknown/sent originals
cannot be set aside. Durable tombstones prevent a delayed original POST from
then sending. Client keeps the exact text and ID in bounded history before
clearing pending; a new reply requires a new ID and review of the current task.
A refreshed matching stored receipt can settle an uncertain local original.

T5: actual supported own-seat mode-all export timed out45s waiting for response;
mail/day remains UNKNOWN, not assumed below500. Measurement failure and request
app139-council-t5-filtered-thread-read-and-counts-20261101 are retained. Existing
GET messages reads only received mail and is not a sent-status replacement.
Installation stays held for actual bounded status/reply evidence or the owning
Messenger supported filtered-read capability; no unbounded fallback, identity
switch or direct store access. T2/T3 source work proceeds independently.
