sow: zeoapp-SOW-32

# Receiving note: authentication contract and review routing

This additive local receipt does not modify the issued SOW, canonical predecessor,
frozen source head or the one-file b49d9a09 carry packet. It is not filed evidence
until separately received through the admitted records route.

## Supported and missing interfaces

ZEOconnect owner message msg-zeoconnect-20261018T162544Z-bafb44 reports supported
source main af523e57. These are owner facts, not an independent execution result.

| Requirement | Reported source support | Disposition |
| --- | --- | --- |
| Verified human identity and active organization membership | GET /v1/human/organizations with the person's Supabase bearer; issuer/sub identity, authenticated audience, expiry and Auth-user checks | Existing capability; no credential obtained or call performed |
| Externally verifiable ZEOconnect session id | Not exposed; WEB cookie/session digest is internal | Required store proof unavailable |
| App-store audience and operation scopes | Broker tokens are limited to Broker endpoints/provider operations; no external store audience/introspection | Not an App-store authorization assertion |
| ZBS read/answer/new-version grant that excludes decisions | Non-Broker store grants unsupported | Mandatory producer boundary cannot yet be wired |

Do not treat subject prefix 2083dee0 as a full authenticated principal. A
caller-authored subject/session is never proof. No bearer, cookie, key, token,
provider credential or live identity was accessed for this note. No new App
per-actor credential or signed assertion design is adopted. Architect guidance
is requested on the owner and authorized design route for the missing contract.

## Review obligations

Council zc-zapp111-auth-f9bc-v1 (ans_6cead724c8587b63) agrees the authority addendum
with conditions: trusted server-side subject/session/audience/expiry/scope
validation; refusal of ZBS decision writes; exact-SHA decisions with head fence
and no inheritance; per-item hash chain plus trusted checkpoint; bounded
ZBS-published SHA references with no upload/picker API; durable idempotent receipt;
and no producer decision authority. These require implementation tests later,
not prose-only claims of completion.

Council ans_22447ac94bb1a286 routes the boards/workflows to zeoreviewer. Request
msg-zeoapp-app32-pr111-3079-boards-workflow-routing-20261018-v1 names draft PR111
at 3079de2c7292faaaa8211b3811318bea40d15f79 and the known mandatory next-head
App-store/reference-only corrections. The head remains frozen; C4 paths in any
incorporating head require fresh Council review. Current draft state and exact
head were checked through GitHub. No source approval transfers.

Ledger ans_f3a0e97413e2f031 verifies carry MANIFEST 796bb294 and SHA256SUMS abb0f568,
target 460a3463, and routes once to zeoreviewer. Carry is pending, not filed.
ZBS fit and exact fixtures remain explicitly deferred to 21 October 12:00 UTC.
Existing Monday/Tuesday Architect approval by exact episode SHA remains usable.

All four new p1 messages were answered once. Architect structured status and
precise decision request: msg-zeoapp-app32-auth-contract-gap-review-routing-status-20261018-v1.

## Validation and next step

Source/records were clean before this one-file addition. This is a local receiving
record only; validate diff whitespace before committing with the real SOW line.
No App code, candidate, native/GUI run, store mutation or Studio access occurred.
Next: receive review/contract decisions, then incorporate agreed boundaries in a
new source revision and request its own exact-head review.
