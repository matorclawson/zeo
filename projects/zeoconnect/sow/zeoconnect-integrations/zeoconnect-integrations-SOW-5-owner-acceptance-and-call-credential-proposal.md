---
sow: zeoconnect-integrations
project: zeoconnect
rev: e
n: 5
schema_rev: 17
created: 2026-10-17
updated: 2026-10-17
supersedes: d
requested_by: operator directive 2026-10-17
status: HELD
lifecycle: DESIGN-MEMO
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-integrations/org-records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-integrations/zeoconnect
branch: zeoconnect-integrations/gmail-label-fixtures-20261017
last_host: Mac-mini.local
last_head_sow_repo: bc983e84144080084733876ca28f6d3fa4cf65ee
last_head_work_repo: 3fa60908a3bb40bfa5a2e014524e58832b063fb6
issue_first: true
restaufwand: 8
next_three_acts:
  - Read the maintainer's decision on this proposed credential and renewal shape.
  - Obtain the Architect/council scope and PR sequencing decision before auth code.
  - Implement only an accepted design, turning the three strict xfails into plain tests in the same fix PR.
ledger:
  - claim: fixture-slice-owner-acceptance
    state: HELD
    commit: null
    check: Owner ACCEPT at source 3fa60908 is recorded; council verdict and repository slot remain outstanding.
  - claim: no-refresh-call-credential-design
    state: HELD
    commit: null
    check: Maintainer shape review, renewal persistence decision and council review required before code.
---

# ZEOCONNECT-INTEGRATIONS-SOW-1: owner acceptance and call-credential proposal

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD for auth design review and repository sequencing; parent SOW ACTIVE.

Execution: AGENT. This follows the finished fixture slice in SOW-4. It records the
operator's new worktree/PR/status audit and completes the proposal requested by
the maintainer before any credential-construction code. No source implementation
is made or authorized by this document.

## Current work, commit audit and review state

Both worktrees were clean at entry. There was no uncommitted or unpushed product
work. Code head remains `zeoconnect@3fa60908a3bb40bfa5a2e014524e58832b063fb6`,
records head at entry `bc983e84144080084733876ca28f6d3fa4cf65ee`. Existing packet
and SOW SHA256SUMS all match. Fresh upstream fetches leave source main at
`31499d357047ae07a46fafdbe8c3ffd224ef4b2c`; no integration or rebase is needed.
Code head's commit has a separate exact `sow: ZEOCONNECT-INTEGRATIONS-SOW-1`
line. New records commits use that grammar too. No history is rewritten.

Owner review **`ans_00304d54d71aeec8`: ACCEPT** at source head `3fa6090` after
reading the three-file diff. Owner did not rerun the gate. Binding carry-forward:
the three xfails become plain tests in the same PR that fixes 401; credential
shape is reviewed before code; API refusal-row assertion waits on the owner's
invocation-record PR; changelog gets the actual PR number at PR time.

Ledger **`ans_ce197f34499944ab`: D2 v29 PASS** at exactly `bc983e84`, 28 added
paths against org main `e4efbfe1`. It routed a records review as
`msg-zeo-ledger-20261017T045537Z-b27855`. This is not a council design/code verdict,
and it does not approve this new record head. No new verdict is in this inbox.

The prior direct council records verdict `zc-zcint-sow1-8a2f-rec-v1` at
`8a2facec` exists, but ledger says it has not received a direct verdict and
carries neither head yet. Forward its reference as a routing clarification;
never treat an old verdict as approval of the new packet.

## Open PRs and next objective

Current read-only PR enumeration:

- ZEOconnect upstream: [#150](https://github.com/rodriveracom/zeoconnect/pull/150),
  the maintainer's connect-by-button slice. Neither fork has a seat-owned PR.
- Org upstream: [#872](https://github.com/rodriveracom/org-zeroemployeeorg/pull/872)
  consolidated records, [#873](https://github.com/rodriveracom/org-zeroemployeeorg/pull/873)
  Pomar hook, [#874](https://github.com/rodriveracom/org-zeroemployeeorg/pull/874)
  shared CLI design, and [#875](https://github.com/rodriveracom/org-zeroemployeeorg/pull/875)
  runtime records. None belongs to this seat; the org fork has no open PR.

Updated owner queue: **#150 -> D1 fix -> subject guard -> create-organization ->
members -> invocation-record -> this Google slice**, unless Architect resequences.
The D1 fix is an addition to the queue recorded in SOW-4, not work reserved by us.
Newsletter remains first. A future code PR is required for the fixture branch,
but Architect's no-PR-before-slot instruction remains binding. Records follow
the ledger's consolidated route; do not open a competing records PR.

**Next objective:** get the owner/council decision on a Google call credential
that cannot renew or repeat after 401, then implement the accepted Gmail-only
shape. The fixture slice is already gated and accepted by the owner. Its full
gate remains the prior 2222 passed / 388 venue skips / 3 strict xfails, 91.80%
coverage receipt; no new test run is claimed for this design-only continuation.

## Proposed shape, before code

This proposal answers maintainer `ans_9333676707cc8608`. Recommendation:
separate a custody-owned **prepare** step from the SDK's **execute** step. The
SDK receives only a prepared non-renewing call credential. Do not solve this by
patching installed library globals or relying on execute(num_retries=0).

### 1. Prepare inside the Broker custody boundary

Take the authenticated organisation/connection and admitted operation, not a
caller-supplied token or arbitrary refresh URL. Inspect the sealed credential
only inside custody; no material leaves that boundary for the device or WEB.
Check current grants/binding and dispatch authority before the provider action.

Determine freshness using recorded expiry and an injected clock. A usable
access grant supplies an immutable in-memory call snapshot for this invocation.
An expired, missing, near-expiry or unknown-expiry grant cannot be assumed usable:
if renewal is needed, consult existing `Control.REFRESH` global/provider rules
and binding under custody, and make at most one deliberate renewal attempt
before any Gmail resource read. Recheck dispatch/binding before each subsequent
provider action; preserve stop markers instead of flattening them into outages.

After that pre-call renewal opportunity, no implicit renewal occurs inside SDK
before_request, on 401, between message gets or on replay. If a prepared grant
becomes unusable mid-page, fail the whole page without an artifact/cursor advance.
No post-401 renewal or repeated resource request in the same invocation.

This is a proposed bounded policy, not permission to enable a control or a new
budget. A renewal failure stops before any resource read. No automatic revoke,
scope increase or account repair is inferred from a provider refusal.

### 2. Construct an SDK credential that cannot renew

Proposed owner-owned helper, for example
`app/connectors/google_call_credentials.py`, constructs a call-only credential
containing the already-prepared access grant and minimal scope/expiry metadata.
It carries no refresh grant, client secret, token-endpoint callback or ADC/file
fallback. Its refresh entry always raises a fixed internal refusal without
network access. A helper misuse or stale snapshot fails closed, not by presenting
an unknown-expiry token as immortal. No background renewal thread.

Use a Gmail-specific implementation of Core's existing GoogleApiClientFactory
port. Build google_auth_httplib2.AuthorizedHttp with its public constructor
parameters `max_refresh_attempts=0` and `refresh_status_codes=()`, then pass that
HTTP client to the Google discovery builder. Disable transport redirects and
keep the fixed Gmail v1 service/origin boundary. Explicit request retry count
remains zero. The SDK gets this HTTP object, not a second unrestricted credential
argument that silently constructs the default refreshing transport.

Both parts matter: a raising credential prevents accidental renewal paths, and
the explicit transport policy avoids invoking refresh after 401 at all. Merely
removing the refresh secret still lets the SDK try to renew; merely setting
execute retries to zero leaves the auth retry loop intact. The three conformance
tests must become ordinary one-attempt/zero-renewal tests in the same fix PR.

### 3. Preserve a terminal, sanitized refusal

A first 401 returns one sanitized authorization refusal and stops that
invocation, including remaining message reads. No provider body, material,
exception chain or URL carrying protected state escapes to logs/receipts.
The existing gateway's generic retry-cursor wording must not invite retry after
authorization denial. Ask the owner to choose the existing terminal normalized
refusal mapping and confirm contract compatibility; do not invent a new wire
code, return an unqualified outage, or mark a grant revoked from 401 alone.

## Compatibility and owner decisions required

**New source observation:** `app/enrollment/oauth.py:658-666` serializes a
Google grant without expiry. `app/connectors/google_workspace.py:185-198`
reconstructs with from_authorized_user_info. The installed google-auth 2.57.1
implementation at `google/oauth2/credentials.py:494-503` treats missing expiry
as already due for refresh; its base before_request calls refresh when invalid
(`google/auth/credentials.py:200-240`). No real envelope was inspected. Therefore
simply prohibiting refresh in the current constructor could break legacy grants
before the first Gmail read. The implementation must explicitly handle legacy
unknown expiry through the reviewed prepare path, not change it to never-expire.

Before implementing prepare, owner/council must settle the **persistence and
concurrency boundary**: where renewed expiry and any returned refresh-grant
replacement are sealed durably; how competing renewals are serialized; what is
recorded after a lost renewal response; and how cleanup survives failure. Shared
custody currently redeems an envelope for a provider callback
(`app/custody/envelope.py:543-600`); it is not itself a Google renewal state machine.
Do not invent a per-connector audit table, overwrite a connection to store a
refreshed token, discard a possibly rotated grant or assume Google never returns
a replacement. Any required schema is an owner-reviewed new migration with a
local PostgreSQL receipt. No migration is proposed for approval by omission.

The concrete decision requested from the maintainer is: accept/amend the
call-only credential plus explicitly non-refreshing transport shape, and name
the owner-supported renewal persistence mechanism (existing or separately
designed) that prepare may use. A guard-only change that strands every legacy
grant is not offered as a finished connector fix. Wait for that decision before
writing auth/custody code.

## Scope and acceptance for the reviewed follow-up

The public member operation IDs and frozen request/result shapes stay the same.
No new provider, model operation, secret intake, consent scope, allowlist, provider
pin, budget, service activation or write-approval rule is introduced. This is a
design proposal; all owner-only paths remain owner-reviewed.

Call sites to account for: Gmail `_client` (`app/connectors/gmail.py:59`), its
registry at `app/connectors/newsroom_registry.py:61`, and enrollment label
discovery at `app/intake/processor_cli.py:298`; Docs and Drive share the existing
credential builder (`app/connectors/google_workspace.py:69,84`). YouTube uses
its separate builder (`app/connectors/youtube.py:522`) in service construction
and relay (`:402`, `app/connectors/youtube_relay.py:121`). Change none of those
other adapters by an incidental shared-helper edit. Owner must choose whether
Gmail enrollment adopts the accepted helper now or is a separately reviewed
dependency; it cannot be silently omitted from a complete Gmail no-retry claim.

Required synthetic proofs: no resource retry or renewal on 401 at all three
tested boundaries; no automatic SDK renewal when a grant expires; unknown-expiry
legacy behavior; one pre-call renewal at most; refresh stopped -> zero renewal
and resource HTTP calls; renewal timeout/refusal -> zero resource calls; binding
or dispatch stop after renewal -> no read; mid-page expiry/401 -> no partial
artifact; other adapters unchanged; secret-free fixed error mapping. Include
concurrent/lost-response/durable-state proofs once the owner names the renewal
store, not a pretend in-memory substitute for a database guarantee.

Primary references consulted on 2026-10-17:
[credential API](https://google-auth.readthedocs.io/en/latest/reference/google.oauth2.credentials.html),
[AuthorizedHttp API](https://googleapis.dev/python/google-auth-httplib2/latest/google_auth_httplib2.html),
[web-server OAuth guide](https://developers.google.com/identity/protocols/oauth2/web-server).
They document credential refresh, optional renewal inputs and the transport retry
parameters; they do not establish our custody policy. The hosted credential docs
render version 2.38.0, so exact runtime behavior was checked in the installed
2.57.1 source, not assumed from the floating latest page. No additional package
or version change is requested.

## Guidance and delivery

Send the Architect the clean-tree audit, owner acceptance, open PR links, current
SOW and next objective. Ask for guidance on retaining the updated queue and
getting this owner-reviewed renewal design to council. Send this concrete proposal
to the maintainer before any code. Ledger gets the new exact records head for D2;
its previous PASS does not automatically carry forward.

No source code, test fixture, credential or runtime configuration was changed
in this continuation. The design is the completed deliverable; the auth fix
remains unimplemented. No PR was opened. All decisions/ruling requests this
session are filed in this SOW chain: yes.
