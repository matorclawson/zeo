---
sow: zeoconnect-integrations
project: zeoconnect
rev: g
n: 7
schema_rev: 17
created: 2026-10-17
updated: 2026-10-17
supersedes: f
requested_by: operator directive 2026-10-17
status: HELD
lifecycle: DESIGN-MEMO
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-integrations/org-records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-integrations/zeoconnect
branch: zeoconnect-integrations/gmail-label-fixtures-20261017
last_host: Mac-mini.local
last_head_sow_repo: 04385108b48dc0f20171d12b8c84b8be53fa3bb9
last_head_work_repo: 3fa60908a3bb40bfa5a2e014524e58832b063fb6
issue_first: true
restaufwand: 8
next_three_acts:
  - Read the maintainer's terminal mapping and enrollment-boundary decision.
  - Obtain council design verdict and Architect sequencing guidance without duplicating queued requests.
  - At the allotted source slot rebase fixtures, re-gate and obtain fresh exact-head source review before a PR.
ledger:
  - claim: gmail-call-credential-amended-design
    state: HELD
    commit: null
    check: Owner amendments incorporated; council DESIGN verdict and contract clarification required before code.
---

# ZEOCONNECT-INTEGRATIONS-SOW-1: amended Gmail call design

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD for design review and source sequencing; parent programme ACTIVE.

Execution: AGENT. This supersedes SOW-5's optional freshness/persistent-renewal
proposal with the maintainer's explicit amendment in `ans_246558259abde707`.
It records the operator's worktree audit and the newly received council verdicts.
No authentication implementation is authorized by this record alone.

## Audit and exact-head reviews

Both worktrees were clean on entry; no uncommitted work needed rescuing. Source
head remains `3fa60908a3bb40bfa5a2e014524e58832b063fb6`. Records entry head is
`04385108b48dc0f20171d12b8c84b8be53fa3bb9`. Fetch completed for both repositories:
source upstream/main is `d4dcbe8906479b7f339da3c0c356b160d9c51e98`; records
upstream/main remains `e4efbfe16e5d6e8e78e1141ead1f86863f0da4aa`.

Council `ans_0fd6e314fc314e1f`, verdict **zc-zcint-3fa6-source-v1**, gives
**SOURCE APPROVE at exactly 3fa60908**, static review only, no P1/P2. It does
not approve a later rebased head. P3 carry-forward: the invalid-window test
only proves model validation, not gateway refusal; importing private helpers
from other tests is brittle. Do not overstate that assertion as dispatch proof.

Council `msg-zeocouncil-zc-zcint-sow1-bc98-rec-v1`, verdict
**zc-zcint-sow1-bc98-rec-v1**, gives **RECORDS ADEQUATE at bc983e84**, static
review only, no P1/P2. It confirms fixture bundle/hash coverage and honest 401
xfail labeling. It does not approve SOW-5 onward or this design. Future gate
receipts must record exact commands, mutant diffs, exit codes and
`git status --porcelain --ignored`; differing mypy file counts in earlier lanes
are not evidence of a known cause. Ledger D2 PASS at d7bc7991 is an instrument,
not a design verdict. Neither verdict request is being resent.

The prior source gate is still 2222 passed, 388 existing venue skips, 3 strict
401 xfails, 91.80% coverage. No fresh source gate or no-retry conformance pass
is claimed. No source file changed in this continuation.

## Maintainer-amended design for council

The custody-owned prepare step performs **at most one explicit token exchange
per invocation**, before the first Gmail resource read. Keep the resulting
access grant only in memory for that invocation; store nothing. No renewal
state machine, expiry persistence, concurrency lock or migration is proposed.
Legacy envelopes missing expiry take the same explicit exchange path; they
are neither assumed immortal nor implicitly refreshed by the SDK.

Prepare runs inside the authenticated organisation/connection custody boundary,
with admitted operation and existing binding/dispatch checks. Before exchange,
check `Control.REFRESH` at global and provider scope. Disabled controls preserve
their existing stopped markers; unreadable controls preserve outage semantics.
No exchange happens on replay of an already recorded result. At most one
exchange is attempted on any response or transport failure, including 400/401
invalid_grant. Do not revoke or mark repair automatically.

Use only **https://oauth2.googleapis.com/token**, with no caller-selected token
URI, redirects or retries. This constant exists in installed google-auth's
`google/oauth2/credentials.py:52`. The repository's
`deploy/hetzner/broker-egress.nft:4-9,20` explicitly permits providers by PORT,
not hostname, and allows TCP 443. Therefore this endpoint is compatible with
that rule, but the firewall is NOT a hostname fence. Application code must
enforce the fixed origin; no egress rule expansion is requested.

If an exchange returns a new refresh token, refuse that invocation without
using the access token or making resource reads. Do not store or discard the
replacement as a successful renewal. Report a sanitized occurrence to the
maintainer without material. Replacement persistence requires its own owner
and council decision. A lost exchange response also fails once without retry;
there is no claimed durable recovery guarantee in this slice.

The SDK receives a call-only credential holding the access grant and minimal
scope/expiry metadata, with no refresh grant, client secret, callback, ADC or
file fallback. Its refresh entry always raises a fixed internal refusal without
network. A Gmail-specific GoogleApiClientFactory supplies AuthorizedHttp with
`max_refresh_attempts=0` and `refresh_status_codes=()`, disables redirects,
fixes Gmail v1 service/origin and uses execute retries zero. Pass this HTTP
object to discovery without another unrestricted credentials argument.

On the first resource 401, stop the whole invocation. No refresh, second
resource request, remaining message reads, artifact or advanced cursor. The
three strict xfails become ordinary tests in the same eventual fix PR.
Provider payloads, credential fields and exception chains never enter errors.

**Terminal mapping question to the maintainer:** propose the EXISTING
`NormalizedErrorCode.REQUEST_REFUSED` with a fixed sanitized message such as
`Gmail authorization refused`, returned as FAILED_SAFE at the observation
boundary. The installed closed enum includes REQUEST_REFUSED; revoked, repair
and scope-specific codes would assert facts not established by a 401. Existing
`app/controls.py:317-337` already distinguishes terminal REQUEST_REFUSED from
transient PROVIDER_UNAVAILABLE. This is a proposal awaiting confirmation, not
a new wire code. Token 400/401 uses the same terminal mapping; genuine token
transport outages must remain distinguishable and must not automatically retry.
Do not let `gmail.py:145-149` generic retry-cursor wording mask auth denial or
flatten stop exceptions. No code before the mapping is settled.

## Complete call-site and ownership boundary

At frozen source 3fa60908: Gmail `_client` calls the shared builder in
`app/connectors/gmail.py:59-63`; hosted registry constructs its gateway at
`app/connectors/newsroom_registry.py:61`. Enrollment label discovery constructs
the same gateway at `app/intake/processor_cli.py:298`. Docs and Drive call the
shared builder at `app/connectors/google_workspace.py:69,84`; its definition is
at :185. YouTube uses its separate credentials builder at
`app/connectors/youtube.py:522`, called at :402 and
`app/connectors/youtube_relay.py:121`. Only Gmail is proposed to change; preserve
Docs/Drive/YouTube behavior and do not edit the shared builder incidentally.

Enrollment shares GmailGateway but has a different orchestration boundary.
Ask the owner to confirm how its label-discovery path supplies REFRESH control
and authenticated connection context to prepare before implementation. Do not
silently route enrollment through a helper that bypasses those controls, or
claim complete Gmail conformance while it retains the refreshing path. Any
separate owner prerequisite remains explicit, not assumed part of this slice.

Synthetic acceptance: exchange count 0 on stopped refresh, at most 1 otherwise;
zero resource calls on exchange refusal/outage/rotation; unknown-expiry legacy
success through one prepared exchange; resource 401 one call and zero refreshes
at labels/list/get; mid-page expiry/refusal no artifact/cursor; correct binding
and dispatch refusal; recorded replay no exchange; unchanged non-Gmail behavior;
secret-free terminal errors distinct from stops and outages. No real remotes,
production accounts, database or credential envelopes will be used.

## Queue, coordination and next objective

Read-only PR audit: source gold has only
[#154](https://github.com/rodriveracom/zeoconnect/pull/154), members. Org gold has
[#872](https://github.com/rodriveracom/org-zeroemployeeorg/pull/872),
[#873](https://github.com/rodriveracom/org-zeroemployeeorg/pull/873),
[#874](https://github.com/rodriveracom/org-zeroemployeeorg/pull/874),
[#876](https://github.com/rodriveracom/org-zeroemployeeorg/pull/876).
Neither fork has an open PR; none of these belongs to this seat.

Architect notices record #150 and D1 #151 merged, and require rebasing onto
main. Main now also includes subject guard and create-organization. Respect
the maintainer's members -> invocation-record -> UI/integrations queue; ask
Architect to confirm the remaining order. The fixture branch needs a future
PR, but no PR opens during another seat's slot. Preserve the reviewed frozen
head as evidence; at the allocated slot rebase onto current main, run the full
gate with improved receipt details and obtain a fresh exact-head source verdict.
Do not carry the old approval across a rebase or invent a changelog number.

**Next objective:** obtain council DESIGN review of this amended Gmail prepare/
execute boundary and resolve owner mapping/enrollment questions before code.
Send this new design once through Architect/Ledger. This is distinct from the
completed fixture source review and never a resend of that verdict request.

Answer zeoconnect-tools' seam request: active programme is
ZEOCONNECT-INTEGRATIONS-SOW-1; preserve the explicit revisions/observations/
effects/reconcilers maps, operation IDs, hosted custody, tenancy, selected-label
fence, bounded artifacts, kernel idempotency and exact write approval. Package
discovery must not admit dormant operations or widen allowlists. Maintainer
owns registry/admission decisions. This response claims no generic loader code.

All decisions/ruling requests this session are filed in the SOW chain: yes.
