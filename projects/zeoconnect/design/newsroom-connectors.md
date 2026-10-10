# Newsroom Gmail and newsletter draft connectors

`app.connectors.newsroom_registry.build_newsroom_connectors` is an explicit,
inert composition helper. It returns revisions, observation dispatchers, effect
dispatchers and reconcilers for the existing `MemberBroker`. It does not enable
member enrollment, deposit credentials, provision accounts or make provider calls.

| Private hosted operation | Behavior |
| --- | --- |
| `google.gmail.labels.list` | Lists label IDs and names under read-only Gmail consent. Newsroom resolves the exact `Newsletters` label. |
| `google.gmail.messages.read_page` | Reads a selected label inside a frozen window, retains raw MIME in a bounded page artifact and reports continuation explicitly. |
| `hubspot.newsletter.create_draft` | Uses Core's `EmailDraft` and HubSpot client; creates an unsent draft. |
| `kit.newsletter.create_draft` | Uses Core's `BroadcastDraft` and Kit client; creates a private unscheduled broadcast draft. |

These are private connector revisions over Core's existing hosted operation
protocol, not newly published Core capability IDs or copied Creator contracts.
HubSpot/Kit request schemas reuse the public Core provider models.

Use the returned maps when composing the broker's `ApiServices`. Gmail requires
an enrolled Google connection with `gmail.readonly`, the exact revision and
exposed operations, followed by selected-label resource admission. Existing
Google Drive/Docs consent is not Gmail consent. Marketing credentials must be
enrolled and verified through custody; the gateways accept OAuth material from
custody only. No environment-variable credential fallback was added.

Draft effects use the broker's existing exact browser approval and durable Core
execution journal. A new SQL table records the safe remote ID before success is
confirmed. The broker returns that result for exact replay without another
provider write. Apply migration `20260918193000_newsletter_effect_results.sql`
using the migrator identity before enabling these dispatchers.

A provider timeout or failure between creation and local confirmation remains
ambiguous. The reconciler does not claim absence or authorize blind retry;
inspect the provider and reconcile through the owning Runtime. No final send,
schedule, recipient modification or publication operation is registered here.

The tests use fake custody material, provider boundaries and HTTP transports.
They exercise label/resource admission, raw message bounds, exact draft approval,
replay and Core draft payloads for both vendors. They do not establish live
mailbox access, marketing account entitlement or end-to-end deployed enrollment.

Before final delivery, Runtime must bind real content/audience/render/test-send
evidence to the exact Core send request and its approval. This slice deliberately
does not equate draft creation or a model-generated reference with those proofs.

## Connected editorial exchange candidate (2026-09-18)

The single shared brief is owned in the companion Newsroom change at
`docs/handoffs/connected-editorial-brief.md`; its prepared canonical destination is
`projects/zero-employee/briefs/connected-editorial-v1-20260918.md` in the org repo.
ZEOconnect does not own editorial revisions, Today membership or Runtime decisions.

`editorial_gateway(client=...)` is an opt-in fixed-upstream routing surface. Compose
it with an explicitly configured private Newsroom HTTP client reachable from this
service host. It forwards a scoped Newsroom-audience grant and preserves receiving
service refusals; it cannot mint that grant, route arbitrary URLs, forward Runtime
synchronization callbacks or store editorial state. Production enrollment/transport
composition remains pending. No public-to-tailnet reachability is assumed.

The first destination is Kit. The dispatcher now commits an unknown dispatch marker
before provider access. An existing marker without a retained object ID refuses
another create. An exact saved result replays; the reconciler can recover a confirmation
lost after result persistence. If the provider response itself was lost, the outcome
stays unresolved. Absence of a saved ID is not evidence that nothing was created.
Core's Kit transport makes no automatic mutation retry.

`kit.newsletter.inspect_draft` is a new authorized read operation in the opt-in Kit
connector revision `kit.newsroom@2`. It binds the previous creation execution ID and
request digest to the current organization/connection before accessing custody. It
reads only that retained Kit object, saves immutable observations, and returns current
content/result digests and a version if the provider supplies one. Provider-side edits
change the observed digest; no observation grants publication authority. No send or
publication operation was added. Existing installations need explicit revision admission;
this change does not migrate connection entitlements or enroll accounts automatically.

Kit documents a `public_url` that can be null for an unsent draft. Consequently this
adapter returns the authenticated API resource URL after GET, labels its kind, and
leaves `verified_link` unset. It does not invent a browser editor URL. Live browser-link
qualification is still required for connected acceptance. Provider content may also be
unavailable; null content evidence is reported as unavailable, not as a verified match.
See https://developers.kit.com/api-reference/broadcasts/get-a-broadcast.

Apply `20260918220000_draft_observations.sql` using the existing migration owner before
composition: it admits broker updates to the dispatch-result document and retains
observations in a private table. No migrations or services were deployed by this work.

Offline verification adds lost-provider-response, saved-result confirmation recovery,
exact replay, scoped observation, provider-side content changes, real Core GET over mock
HTTP, and gateway refusal tests. The existing broker test still proves no draft effect
before approval and one effect on replay. These tests do not constitute live acceptance.
