# dt-postit scheduling v1 — authentication and day-one clarification

November 20, 2026. Read this with the proposed v1 scheduling contract. This
addendum applies the Architect's explicit 18:41 ruling; it does not implement
an API or claim that a provider operation is installed. The original v1 bytes
remain preserved for the council and normal records carry.

## Credential boundary

The charter's no-credentials rule means no SOCIAL NETWORK credentials and no
STORAGE keys in dt-postit. Its own ZEOconnect paired-device credential is allowed
and required, managed as Connect prescribes under dt-postit's own macOS user.
Access/refresh tokens are secrets: keep them out of source, logs, callback bodies,
URLs, browser-visible configuration and shared files. Actual provisioning,
permissions, renewal and revocation are deployment-owner work, not a permission
to borrow another application's credential or identity.

This supersedes v1's blanket statement that dt-postit holds no bearer token and
that a token-free Connect invocation is already required. Outbound calls use the
real Connect device flow and operation contract. It does not turn an owner field,
shared OS user, loopback connection or arbitrary header into authorization.

The proposed Agenda-to-dt-postit callback authentication is still a separate
missing interface. A Connect API credential neither creates a callback service
nor authenticates arbitrary inbound callers. Do not forward or reuse that token
as a homemade shared webhook secret. No callback/proxy adoption is claimed.

## Day-one schedule and approval

The owner approves the exact content and due time WHEN the native Buffer post is
CREATED through Connect. Buffer subsequently fires the accepted provider schedule.
dt-postit runs no cron; Agenda is not the due-time executor for this first path.
A recorded provider schedule receipt, not a local calendar row, establishes that
a future provider job was accepted. Publication still needs its actual outcome.

Bind the owner decision and idempotency key to the same immutable post revision,
content, target account and due time. A material edit needs a fresh owning decision
and supported provider update/cancel flow. A lost create/cancel reply remains
unknown until owning provider reconciliation; do not create a replacement post
on an assumed failed request. Expose only operations actually supplied by Connect.
The precise Buffer operation/schema, account grant and live acceptance are not
invented by this addendum.

No new unattended approval class is granted. Do not save an old approval_ref and
use it to authorize a new public-post invocation at time T. If a future Agenda
callback queues a new Connect operation at T, that operation must follow the
then-applicable real approval contract; callback receipt itself grants nothing.
A new unattended class requires a separate operator ruling and implementation.

## Scope remaining

Agenda's proposed generic schedule/fire/callback contract remains the Phase 1
target. Its no-go for production callback readiness tomorrow is unchanged. The
accepted day-one route changes the first integration path, not the missing
callback API, timer binding, durable inbox or qualification evidence. Builders
implement against these contracts and actual provider schemas only.
