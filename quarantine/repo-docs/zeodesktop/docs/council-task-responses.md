# Structured responses: council candidate, 1 November 2026

Baseline: supplied main 7e57e56e plus PR 139 draft 80255411. PR 138 remains
included. This is source work, not an installed or qualified service.

Keep PR 139's Python service, durable journal and ZeoMessenger delivery. GET
/api/task-alerts returns owner alerts. GET /api/task-threads/{task_id} returns
correlated thread evidence. GET /api/task-thread-session supplies feedback-only
CSRF capability. POST /api/task-threads/{task_id} retains its existing strict
operation_id/source_digest/body contract. See app-task-threads.md for composition.

Prepared replies put this JSON inside the existing body string:

```json
{"schema":"zeoapp.task-response/v1","choice":"done","note":""}
```

Choice is done/approve/reject/changes/blocked. Reject, changes and blocked require
feedback. Free comments remain text. Parse the strict shape before dispatch;
otherwise treat the body as plain text. The UI displays a human-readable label.
This App feedback envelope is not a new Core card format. No arbitrary HTML,
scripts or executable widgets are accepted. Core card validation remains pinned.

The harness receives the existing mail with task/digest/operation ID. Preserve
that identity when retrying an uncertain send; acknowledge/read and reply to the
actual message. Publish an explicit owner outcome only after verification. Prefer
app requests over repeating tasks in terminal chat. Failed app delivery must not
be described as sent.

IMPORTANT: the service sender is zeoapp and visitor identity is unverified.
Approve is feedback for Architect review, not authenticated execution authority.
Do not release credentials, execute terminal actions or close tasks automatically
from these choices. Read is mailbox acknowledgement, not completion.

Zod 4.1.12 is the sole new dependency. It validates thread/alert/session/receipt,
pending recovery and existing task/session outer envelopes. AJV remains for pinned
Core contracts. This is staged migration, not Zod coverage of every legacy API.

## Remaining owner work

There is no generic authenticated task-insertion or alert-publication POST API
in this increment. The Architect still publishes Core tasks and atomic alert
files through the existing owner path. A publication API needs a verified
Architect principal, Core validation and publisher ownership; Tailnet/CSRF is
not identity. This return does not expose an unauthenticated mutation endpoint.

To work while the mini is off, move the reviewed App service and durable journal
to persistent server storage and establish its reviewed Messenger connection.
Hetzner deployment, Connect sign-in, real send/read/reply acceptance and the
native owner gate remain outstanding. No app.zeo.ac availability claim is made.
PRs 134 and 131 remain separately supplied drafts; this return does not adopt them.
