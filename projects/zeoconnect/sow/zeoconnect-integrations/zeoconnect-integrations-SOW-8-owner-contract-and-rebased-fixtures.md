---
sow: zeoconnect-integrations
project: zeoconnect
rev: h
n: 8
schema_rev: 17
created: 2026-10-17
updated: 2026-10-17
supersedes: g
requested_by: operator directive 2026-10-17
status: HELD
lifecycle: DESIGN-MEMO
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-integrations/org-records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-integrations/zeoconnect
branch: zeoconnect-integrations/gmail-label-fixtures-rebased-20261017
last_host: Mac-mini.local
last_head_sow_repo: 4ef81650e29c97e7b6a295b0758a4637e7264b56
last_head_work_repo: 9e4d4a705e10090578b8e526e853f6c8f8277634
issue_first: true
restaufwand: 8
next_three_acts:
  - Read council guidance on the proposed fixture-only PR and the queued auth design delta.
  - Coordinate the integration slot after members and invocation-record with the maintainer and Architect.
  - Qualify and obtain fresh source review at the final head including the actual numbered changelog before approval.
ledger:
  - claim: fixture-rebase-preparation
    state: HELD
    commit: null
    check: Rebased fixture branch prepared; fresh exact-head council review and slot required before PR.
  - claim: gmail-owner-contract-resolution
    state: HELD
    commit: null
    check: Maintainer terminal marker and enrollment policy settled; queued council design review still required before auth implementation.
---

# ZEOCONNECT-INTEGRATIONS-SOW-1: owner contract settled and fixture PR preparation

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD for council design and repository slot; parent programme ACTIVE.

Execution: AGENT. This records a completed owner-clarification and fixture
qualification slice, without opening a competing PR or implementing auth code.
SOW-7's terminal-mapping and enrollment questions are answered by the owner
below; its remaining design constraints carry forward unchanged.

## Worktree audit and current queue

Both trees were clean on entry. No uncommitted prior work needed rescuing.
Fresh fetches leave source main d4dcbe8906479b7f339da3c0c356b160d9c51e98 and
org main e4efbfe16e5d6e8e78e1141ead1f86863f0da4aa. Records entry head was
4ef81650e29c97e7b6a295b0758a4637e7264b56. The active charter still assigns
ZEOCONNECT-INTEGRATIONS-SOW-1; no replacement runtime mint is needed.

Source gold has only [#154](https://github.com/rodriveracom/zeoconnect/pull/154),
members; org gold has [#872](https://github.com/rodriveracom/org-zeroemployeeorg/pull/872),
[#873](https://github.com/rodriveracom/org-zeroemployeeorg/pull/873),
[#874](https://github.com/rodriveracom/org-zeroemployeeorg/pull/874), and
[#876](https://github.com/rodriveracom/org-zeroemployeeorg/pull/876).
Both forks have no open PR. None belongs to this seat. Maintainer's latest
queue is members #154 -> invocation-record -> our fixture slice. Ask Architect
for guidance on the slot and any remaining UI interleave; do not infer a slot
from a merged earlier PR. No PR, merge or gold push is performed.

Ledger ans_a094dcadad514e00 confirms D2 v29 PASS at 4ef81650 (31 added paths)
and the design was routed ONCE as msg-zeo-ledger-20261017T163812Z-bbba7f.
This is not design approval. Council records adequacy at bc983e84 and source
approval at 3fa60908 retain their exact historical scope only. Council review
capacity notice still applies; no approval is inferred from silence. The new
owner answers are supplied as a delta on the existing route, not a repeated
request for an already completed review.

zeoconnect-tools ans_60d589265bbd78a2 confirms the loader design preserves
maintainer-owned revisions/dispatchers/reconcilers, admission separate from
discovery, custody and selected-resource fences, no dormant activation, and
our connector ownership. It does not treat SOURCE APPROVE or xfails as runtime
conformance, and starts no loader code before its own verdict and queue slot.

## Rebased fixture qualification completed

Preserved the frozen reviewed branch at 3fa60908. Created a separate fork
branch zeoconnect-integrations/gmail-label-fixtures-rebased-20261017 from
upstream/main d4dcbe89 and cherry-picked the test-only fixture commit without
conflicts. Its new head is **9e4d4a705e10090578b8e526e853f6c8f8277634**,
with the exact standalone `sow: ZEOCONNECT-INTEGRATIONS-SOW-1` commit line.
The three added fixture files match the reviewed version byte for byte; Gmail,
shared Google workspace and registry application files also compare unchanged
between the two heads. No auth implementation is included.

Exact-head **make verify PASS, exit 0**: **2283 passed, 470 skipped, 3 strict
xfails; 91.67% coverage**. Format/lint, mypy (279 source files), Go vet/race and
deploy-release self-test passed. The 470 skips are not venue qualification;
there is no migration in this slice. Three expected 401 failures retain the
defect; this does not claim no-retry conformance. Branch pushed to the fork
only after the gate passed. No source PR opened.

Evidence is committed under
`projects/zeoconnect/evidence/zeoconnect-integrations/ZEOCONNECT-INTEGRATIONS-SOW-1/gmail-fixture-rebased-9e4d4a7-v1/`:
full verify log with command/head/exit, source/tree/base metadata, ignored-file
status before and after, Python network guard, verified one-commit bundle,
qualification report, draft PR scope/body and complete SHA256SUMS. No .env or
.env.deploy existed. Remote Python TCP/DNS were denied, loopback/Unix retained,
UV_OFFLINE=1; this is not OS-wide network isolation. No production activity.
Historical mutation receipts are not relabeled as new runs. Raw log traceback
whitespace is preserved. No source approval carries across the rebase.

## Owner decisions added to the queued design

Maintainer `ans_422896d3c682654a` confirms FAILED_SAFE with the existing
NormalizedErrorCode.REQUEST_REFUSED on resource 401 and token-exchange 400/401.
Use the stable fixed marker `provider_authorization_refused`, with no colon,
provider text or credential content. It cannot collide with the Broker's
`stopped:<control>:<scope>` or `binding_mismatch:<field>` prefix handling.
Token transport outages remain PROVIDER_UNAVAILABLE. No new wire code, repair
mark, revocation or automatic retry is introduced.

Enrollment is explicitly different from invocation prepare. At main d4dcbe89,
`app/enrollment/google_connect.py:395-449` exchanges the authorization code with
the owner's before_exchange check, stores the grant, then reads labels under
custody `Control.ADMISSION` with the new connection's organization/secret_ref.
It has no device, application, invocation idempotency key or recorded replay.
Its label discovery must perform ZERO additional token exchanges: construct a
call-only credential from the just-issued access grant. An expired grant or
labels 401 follows the existing LABELS_FAILED/_drop path (:428, :451), giving
back the connection; no refresh or retry. Only GmailGateway.labels is shared,
not invocation prepare. If constructors change, account for
`app/enrollment/google_connect.py:422` and `app/intake/processor_cli.py:298`.

Invocation uses the SOW-7 explicitly controlled, at-most-one pre-read exchange.
Keep distinct constructors or injected preparation policies so enrollment
cannot accidentally take invocation REFRESH/device/replay semantics. Stored
OAuth material at `app/enrollment/oauth.py:658-666` omits expiry; enrollment
freshness comes from this immediate owner-checked exchange, not an assumption
that arbitrary stored access grants never expire. Reject known expiry before
resource HTTP; an already-expired grant discovered via provider401 drops the
flow without renewal. Do not fabricate a stored expiry or introduce a migration.

Required additional synthetic proofs: enrollment labels zero extra exchanges
on success; known expiry zero resource reads and LABELS_FAILED drop; first
labels401 exactly one resource request, zero refreshes and LABELS_FAILED drop;
ADMISSION stop no labels read; invocation REFRESH stop no token/resource call;
terminal provider marker distinct from stopped/binding markers and outages.
The underlying authorization-code exchange is not miscounted as a forbidden
refresh: zero refers to additional prepare/refresh exchanges for label discovery.

Everything else in SOW-7 stands: fixed token origin enforced in application
code, in-memory access only, no renewal state machine/migration, reject refresh
token replacement and report without material, call credential cannot refresh,
AuthorizedHttp refresh/retry disabled, fixed Gmail service/origin, no redirects,
whole-page failure without artifact/cursor, xfails removed in the SAME fix PR,
and no changes to Docs/Drive/YouTube. Council design verdict remains required
before auth code. This is a delta to the existing queued review, not another
review request or an approval inferred from silence.

## PR scope proposed for council discussion

There is no seat-owned open PR. The proposed NEXT source PR is fixture-only:
`tests/fixtures/gmail/label-read-v1.json`, `tests/gmail_contract_support.py`,
`tests/test_gmail_contract.py`, plus the actual numbered changelog fragment at
PR creation. Keep 18 synthetic fixture cases, real discovery/HTTP recording,
remote TCP/DNS denial in focused tests, bounds/label/artifact/idempotency tests,
and 3 strict expected 401 conformance failures clearly disclosed. No auth fix,
production runtime change, new migration, provider, scope or admission change.
PR body line 1 exactly `sow: ZEOCONNECT-INTEGRATIONS-SOW-1`; every commit has
that exact standalone line. The auth fix is a separate later PR, after DESIGN
approval and owner queue allocation, and turns the three xfails to plain tests.

The invalid-window assertion proves only input model validation, not an invoked
gateway refusal; council P3 remains disclosed. Private test helper imports remain
a P3. No old exact-head approval carries to the rebased head or later changelog.
At the assigned slot recheck main, integrate if needed, gate the final head,
and obtain the required fresh exact-head source review. No competing PR now.

Ask council whether to retain this fixture-only PR as the next integration
slice after the maintainer's invocation-record PR, and confirm its final scope.
Supply current PR inventory for awareness, without duplicating reviews already
owned by other seats. Ledger previously routed the auth design ONCE via
`msg-zeo-ledger-20261017T163812Z-bbba7f`; attach this owner clarification as a delta
on that route, not a second identical review request.

## Delivery and resume pointer

Notify council through Ledger of the live PR inventory and discuss this
fixture-only PR scope on the operator's explicit request. Include the new
rebased qualification identity; do not duplicate the old source verdict request.
Send the settled owner clarification as a delta to the already routed design.
Update Architect with clean-tree audit, source/records heads, current SOW and
next objective: final design verdict, slot allocation, and final-head source
qualification/review. Ask guidance; do not race the reserved invocation-record PR.

SOW-1 remains ACTIVE. Owner-only auth code awaits council; useful local fixture
rebase and full-gate preparation are complete and durable. No PR or merge is
claimed. All decisions/ruling requests this session are filed in the SOW chain: yes.
