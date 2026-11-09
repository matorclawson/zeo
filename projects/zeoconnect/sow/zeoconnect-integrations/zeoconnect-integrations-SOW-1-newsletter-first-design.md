---
sow: zeoconnect-integrations
project: zeoconnect
rev: a
n: 1
schema_rev: 17
incarnation: 9b39ccda
created: 2026-10-17
updated: 2026-10-17
requested_by: operator directive 2026-10-17
status: HELD
lifecycle: DESIGN-MEMO
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-integrations/org-records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-integrations/zeoconnect
branch: zeoconnect-integrations/inventory-20261017
last_host: Mac-mini.local
last_head_sow_repo: e4efbfe16e5d6e8e78e1141ead1f86863f0da4aa
last_head_work_repo: 31499d357047ae07a46fafdbe8c3ffd224ef4b2c
issue_first: true
restaufwand: 8
next_three_acts:
  - Read zeoconnect-integrations zmsg inbox and the council design verdict.
  - Refresh upstream and coordinate the maintainer PR slot before approved Gmail work.
  - Implement only the reviewed first slice and run make verify before a code push.
ledger:
  - claim: newsletter-first-design-and-owner-boundaries
    state: HELD
    commit: null
    check: Council design verdict and Architect signature required before implementation.
  - claim: existing-connectors-finished-end-to-end
    state: HELD
    commit: null
    check: Per-connector fixture acceptance, full code gate, review and separate ops receipts remain outstanding.
---

# ZEOCONNECT-INTEGRATIONS-SOW-1: newsletter-first completion design

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD for council design review, with the parent SOW ACTIVE.

Execution: AGENT. Author is the zeoconnect-integrations seat, not the Architect.
This is step (2) of the charter. It proposes an order and acceptance criteria;
it does not claim provider completion, permit activation, or alter ownership.
`restaufwand: 8` counts the eight adapter rows still needing charter qualification,
not estimated days. Some are deliberately inactive or held by policy.

## Decision requested

Council, through ZEO-LEDGER: review this completion order and first implementable
slice, with the maintainer retaining newsletter and auth work. Recommended first
slice for this seat is fixture qualification of the two existing Gmail label-read
operations, after the maintainer's reserved PRs and the necessary council review.
The Architect signs the design. Later connector activation needs its own ruling;
this design supplies no allowlist, provider-pin, control or service-start authority.

The parent charter's definition of done remains every existing connector finished:
provider-owned connect ceremony, admitted Broker operations, idempotency,
exact per-write approval, documented-contract fixtures and an exact status entry.
No scope is silently removed because an adapter is dormant. A dormant connector
stays explicitly unfulfilled until the Architect decides its completion path.

## Ground and recovery

Source is `rodriveracom/zeoconnect@31499d357047ae07a46fafdbe8c3ffd224ef4b2c`.
`git fetch upstream` after the drive outage returned this same main head. The
original inventory, runner and fixture log survived; all three SHA256SUMS match.
No failed test or write was found to rerun. An initial recovery fetch was run from
the evidence directory and failed because it was outside Git; it was rerun
successfully from the code checkout. No source change was made.

Evidence is in
`projects/zeoconnect/evidence/zeoconnect-integrations/ZEOCONNECT-INTEGRATIONS-SOW-1/`:
`connector-inventory-v1.txt`, `fixture-tests.log`, `run_offline.py`, `SHA256SUMS`.
The inventory is preserved verbatim as the first observation, including its
then-pending records lane. The ledger has since installed the approved lane in
D2 v28 (`msg-zeo-ledger-20261016T233738Z-e855e6`).

The targeted baseline was **371 passed, 1 deselected**, with socket connect and
connect_ex blocked; Revolut tests excluded, no PostgreSQL venue and no provider
accounts. That establishes selected fixture behavior, not the full code gate,
live admission or deployment qualification. No `make verify` pass is claimed.

The Architect accepted step (1) and directed step (2) in
`ans_a866829e69c66f3a`. Maintainer accepted the source inventory in
`ans_5d4f090deb6abc7d` and supplied boundaries in `ans_a64661182dc65861`.
UI's `ans_83412d3d4bf7ae8b` reserves an audit/design role, with shared auth/UI
coordination before changing `browser.py` or `base.html`.

## Ownership and serialized delivery

| Work | Owner and boundary | Dependency before this seat codes |
| --- | --- | --- |
| HubSpot newsletter; Kit draft/inspection path; intake; subject guard; HubSpot scopes; Google connect/scopes; rasahq move | zeoconnect maintainer. This seat supplies contract fixtures or findings by agreement, not competing edits. | Owner accepts exact slice; council/Architect clear credential or contract changes. |
| Owner-allowable operations | Maintainer and council only. The maintainer names `app/operations/owner_allowable.py` on pending work; it is not present at the inventoried main. | Review its merged bytes before proposing any addition; no implicit extension here. |
| Gmail label read dispatcher and its contract fixture qualification | Proposed zeoconnect-integrations slice. Google sign-in, token handling and grant recording stay owner-reviewed. | Council design verdict plus owner review of fixture shape; wait for the repository PR slot. |
| Connect wording, owner error/reconnect states, label picker presentation | zeoconnect-ui designs with maintainer auth ownership. | Agree the flow and shared-file order; no duplicate browser implementation. |
| Deployment and live receipts | zeoconnect-ops, under the operator's rulings. | Approved reviewed release and explicit configuration/admission rulings, outside this seat's work. |

Maintainer's last stated queue: open #150 operation selection/reauth, then subject
guard, create-organization, members, invocation-record. This is a dated mail
statement, not a new live PR audit. No integrations PR opens ahead of that queue
without resequencing by the Architect. One PR at a time for this repository.
Every code commit and PR names `sow: ZEOCONNECT-INTEGRATIONS-SOW-1`; PR body line
one is exactly that line. Push only to the fork, never gold; never merge.

## Ordered completion packages

| Order | Connector | Concrete deliverable | Exit criterion and unresolved dependency |
| --- | --- | --- | --- |
| 1 | HubSpot | Maintainer completes the chosen provider-owned connect flow, scope evidence and draft/readback/send boundary. This seat prepares agreed synthetic contract cases without editing reserved modules. | Button ceremony completes in a fixture-backed WEB/Broker journey; unknown scope evidence cannot imply an adequate grant; approved draft has one create and replay; send remains a separate exact effect. Maintainer must decide/account for unavailable scope evidence and provider account entitlement. |
| 2 | Kit | Maintainer completes provider-owned connection and qualifies unsent create plus scoped inspection. Later schedule/send is a distinct reviewed write package. | Synthetic wire fixtures prove no public publish and no send time on draft creation; inspection only follows the same tenant's confirmed create. OAuth app setup and callback/token lifecycle remain owner prerequisites. |
| 3 | Gmail label | This seat qualifies existing labels.list and messages.read_page, then fixes only defects that the evidence proves, in a reviewed small PR. | Frozen label/time/page/byte constraints; no unselected content or partial artifact; bounded errors; idempotent observation/replay; no retry around 401. Auth/lifecycle fixes found here route to maintainer. |
| 4 | YouTube | After an explicit owner/Architect assignment, complete served OAuth client resolution and WEB callback wiring, then qualify the ten operations and relay policy. | Configured client reaches a complete mocked browser-to-Broker journey; unconfigured path remains unavailable; exact approval for each write; restart/replay and chunk boundaries proved. Resolve 401 retry conflict first. Relay stays off. |
| 5 | Google Docs | Design selected-document grants and minimal scopes with maintainer; only after a specific activation ruling add a runtime revision/map. | One selected document read through member API; another document/org refused before custody; revoked scope cannot read; empty text remains valid. Currently deliberate non-activation. |
| 6 | Google Drive | Design selected-file scope and bounded download/export behavior, following the reviewed Docs resource model where applicable. | Runtime revision/map and one selected-file artifact journey, strict size/media/error bounds and tenant isolation. No broad arbitrary file/URL proxy. Currently deliberate non-activation. |
| 7 | Bluesky | Review provider-owned connect/app-password ceremony and exact post preview before composing its existing adapter. | One approved post, no post on deny/expiry, no repost on ambiguous outcome; durable recovery and sanitized identity failure. Currently deliberate non-activation. |
| 8 | Revolut Business | Report only: banking is held. | No requests, tests with real remotes, activation or fixes in this seat's programme. Architect must explicitly resolve its charter disposition; it is not called finished. |

GitHub and the three model double/store families remain visible in the inventory,
but belong to separate maintainer/Architect programmes. This seat neither adds
those providers nor claims the doubles are hosted connections. Any transfer of
that work requires an explicit scope/order ruling. The paused scheduled-operations
slice is not restarted by this design.

## Newsletter boundary and connection proposal

The code currently composes HubSpot draft creation, Kit draft creation/inspection,
and Gmail reads (`app/connectors/newsroom_registry.py:56,90`). It has no newsletter
send member operation. Draft results say publication is not authorized
(`app/connectors/newsletter.py:96`), and an interrupted create without a saved
remote ID stays unresolved (`app/connectors/newsletter.py:254`). Preserve both.

Proposed provider-owned button ceremony, for maintainer review: an owner starts
from the selected organisation, consents at a provider-allowlisted location,
and returns to a one-use session bound to that owner/organisation/provider.
Broker exchanges and verifies the grant, binds provider account identity,
records the actual granted scopes and lets the owner confirm/select resources
before activation. WEB handles only the existing approved relay shape; no
credential enters a WEB page, log, argv or message. Fixed callback origins,
bounded session life, replay refusal, ownership recheck and cleanup/revocation
are required. Provider-specific PKCE/client authentication must match its
documented flow; do not assume every provider accepts Google's parameters.
This proposes no new endpoint names, dependency or migration yet: the maintainer
must approve the concrete provider design before those are specified in code.

Kit documents OAuth for apps and API keys for personal automation. Its create
broadcast contract separates a draft (`send_at` null) from scheduled sending,
and public web publication is another field. The fixtures must prove the draft
adapter cannot cross either effect boundary.
Sources: [Kit authentication](https://developers.kit.com/api-reference/authentication),
[Kit create broadcast](https://developers.kit.com/api-reference/broadcasts/create-a-broadcast).

HubSpot's current latest create documentation shows a `2026-09` route, while this
source's revision declares `2026-03` (`app/connectors/newsroom_registry.py:147`).
That difference is a version-qualification question for the maintainer; it does
not establish that the deployed endpoint is broken or authorize a version bump.
Pin the version/URL used by a fixture rather than writing tests against a moving
latest page. Source: [HubSpot create email](https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-emails/create-email).

Known maintainer addition to inventory: HubSpot admits when scope inspection is
unreadable (`app/connectors/hubspot_enrollment.py:347,402`). Maintainer owes a
recorded `scopes_unknown` shape and requires provider documentation plus one
redacted real response before code. This seat cannot collect that response:
an authorized owner/ops path must supply a sanitized structure with no credentials
or customer content. This remains an explicit unmet prerequisite, not permission
to exercise a real account. Design unknown/missing/known scopes distinctly.

Any later send/schedule package must name operation and closed input/result
schemas, account, recipients/audience, exact content/digest, sender, intended
time/timezone and provider object/version in the preview. A person's approval
of that exact effect is required. Recheck current grants, controls and binding
immediately before provider dispatch; changed content/audience/time means a new
approval. Record dispatch durably before the effect, retain ambiguous outcomes,
reconcile without a blind repeat, and keep draft authority separate from send
authority. This is a design requirement for the maintainer's subsequent proposal,
not an admitted send operation or standing grant.

## First proposed implementation: Gmail fixture qualification

Scope: `app/connectors/gmail.py`, a dedicated synthetic Gmail fixture corpus,
and focused tests in `tests/test_newsroom_connectors.py` or a separate connector
test file. No initial auth, custody, tenancy, schema, deployment, contract or
owner-allowable change. A defect requiring those areas is handed to the owner.

Keep existing member IDs and request/output shapes:
`google.gmail.labels.list` accepts an empty object and returns label metadata;
`google.gmail.messages.read_page` accepts selected label ID, timezone-aware
starts_at/ends_at, opaque cursor, page_size and maximum_bytes. It returns a
tenant-bound JSON artifact, not mailbox content inline. A label listing exposes
mailbox label names; the single-label promise applies to message reads.

The official list contract returns message identities plus a next-page token;
full messages require get. Google supports labelIds and epoch-second search
bounds. The Broker additionally enforces exact milliseconds and chosen-label
membership after get (`app/connectors/gmail.py:83,109,113`). Those are Broker
checks, not a provider promise of snapshot isolation. Scope remains read-only;
Google's grant is mailbox-wide, not restricted to the selected label.
Sources: [list](https://developers.google.com/workspace/gmail/api/reference/rest/v1/users.messages/list),
[filtering](https://developers.google.com/workspace/gmail/api/guides/filtering),
[get](https://developers.google.com/workspace/gmail/api/reference/rest/v1/users.messages/get),
[scopes](https://developers.google.com/workspace/gmail/api/auth/scopes).

| Case | Required observation |
| --- | --- |
| Empty list; terminal/nonterminal page | Correct empty artifact or opaque cursor; complete only without a next token. |
| Exact window edges, non-UTC offsets and subsecond times | Keep starts_at inclusive, ends_at exclusive; expanded provider search never leaks out-of-window content. |
| Label removed between list/get; unexpected message identity | Fail the page and produce no artifact/cursor progress. |
| Unselected label, foreign organisation/connection, revoked grant | Refuse before credential use; assert zero fake provider calls at the applicable precheck. |
| Repeated or malformed cursor; oversized raw payload; bad base64; missing fields | Bounded sanitized failure, no partially published artifact. |
| 401 at list, get, or label enumeration | Exactly one attempted provider request at the failing boundary; no forced refresh/repeat and no success after denial. Inspect real installed transport behavior with synthetic HTTP, not only a fake execute method. |
| 403, 429, timeout, 5xx | Stable errors; no in-dispatch retry or hidden cursor advancement; caller decisions do not imply automatic retry permission. |
| Same idempotency key/request; changed body under key | Broker replay semantics, with call counts proving behavior; changed request refused. Reads have no write approval. |
| Stop or binding change between stages | Prove existing fence/stop contract at each required boundary; any discovered missing per-call check routes through owner review. |

Retain best-effort mailbox consistency: no promise of an immutable snapshot or
globally exact-once enumeration while labels/messages change at the provider.
Do not rename an opaque cursor into a durable exactly-once checkpoint.

## Fixture provenance and verification

Each fixture has a stable case ID, operation, source-document URL and inspected
date/version, synthetic provenance, expected HTTP method/path/status and safe
request/response fields. Use invented account/message IDs and content. No real
authorization header, raw account capture or provider token is stored. A synthetic
fixture derived from documentation is labelled synthetic; it is never described
as a recorded real-provider response. Owner-supplied redacted evidence is kept
distinct and checked before entering any corpus.

Review assertions against the provider contract rather than deriving expectations
from the adapter output. Run the real pinned Core/Google transport against a
recording fake HTTP boundary, with all network egress blocked. Keep fake SDK unit
tests as component tests, not as proof that actual HTTP or auth retry is correct.
For security-relevant fixes, remove the specific check temporarily in an isolated
working copy and demonstrate that the boundary test fails; restore before gate.

Before any code push: complete `make verify` on committed bytes with a log whose
first line is the full head. Any new migration is a new file, qualified on an
authorized disposable PostgreSQL 17 venue at committed bytes with its required
receipt. Tests must not point at production. A passing SQLite suite is not a
PostgreSQL receipt. No production access or migration is planned for this first
slice. Records use the ledger's D2/council route, not the code release gate.

## Policy conflicts and gates

F1 remains unresolved: YouTube relay retries after 401
(`app/connectors/youtube_relay.py:238`), with tests requiring that behavior
(`tests/test_youtube_relay.py:560`). Revolut's read/credential path also repeats
after rejection (`app/connectors/revolut_read.py:164`;
`app/connectors/revolut_credentials.py:1118`). Maintainer knows no exemption.
Recommend preserving the no-401-retry rule and assigning the YouTube fix for
review before any activation. Banking remains held; this seat makes no Revolut
request and does not repair its path under this proposal. No policy exception is
inferred from code, passing fixtures, or a provider's general retry guidance.

Before claiming a connector finished, record separately: adapter built, runtime
composed, provider-owned connect flow qualified, fixture contract qualified,
approval/replay qualified, operator admission ruled, and ops live receipt supplied.
Unknown remains unknown. This seat can prove local qualification; ops supplies
live evidence. Account consent, real provider setup/spend and publication remain
outside this seat's authorization.

No new dependency, production setting, provider pin, allowlist, service start or
provider is requested by the first Gmail fixture slice. Resource admission for
Docs/Drive/Bluesky and the remaining auth/operation designs require later concrete
proposals. All eight adapter completion obligations remain visible above.

## Council questions and resume pointer

1. Approve or amend this ordered design and the first Gmail fixture-only slice,
   preserving maintainer newsletter/auth ownership and the serialized PR queue.
2. Confirm the future disposition/order for deliberate Docs/Drive/Bluesky
   non-activation before this seat prepares their concrete admission designs.
3. Assign the YouTube 401-policy resolution and missing served OAuth wiring;
   retain relay-off and the banking hold. No exception is assumed.

These are design questions for the council/Architect, not operator questions.
Send the pushed records head to ZEO-LEDGER for D2 and council routing; do not open
a competing records PR. After the design verdict, refresh source and owner queue,
then implement only the approved slice. Until then, read-only research and
synthetic fixture preparation may continue without crossing the auth/admission
fences. This HELD design does not pause or close the ACTIVE parent SOW.

All decisions/ruling requests this session are filed in this SOW chain: yes.
