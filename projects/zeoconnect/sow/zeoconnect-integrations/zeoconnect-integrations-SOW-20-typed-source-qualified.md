---
sow: zeoconnect-integrations
project: zeoconnect
rev: t
n: 20
schema_rev: 17
created: 2026-10-18
updated: 2026-10-18
supersedes: s
requested_by: operator directive 2026-10-18
status: HELD
lifecycle: HANDOVER
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-integrations/org-records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-integrations/zeoconnect
branch: zeoconnect-integrations/gmail-typed-failures-20261018
last_host: Mac-mini.local
last_head_sow_repo: fceb8866ea10a18ddb7d4e38c6a32beafbeaf294
last_head_work_repo: 0fb371b8034d2f6924621515d422a0cf3335eb7a
issue_first: true
restaufwand: 6
abweichung: DISCOVERED-WORK
standdown_cause: GATE-CLOSED
standdown_ground: Typed source checkpoint built and gated; PR slot, actual numbered fragment, owner contract and consumer visible-status rollout conditions outstanding; merge after first download.
next_three_acts:
  - Obtain owner and Architect source PR slot after owner contract sequencing; no duplicate PR or merge action.
  - At the assigned slot open the fork draft and add actual-numbered fragment, update from current main if needed and requalify exact review head before council source review.
  - Have owner and zeofetch demonstrate every calling grant adopts four markers, bounded retries and same-run zeoapp status via Architect; owner repair-state side effect remains separate.
ledger:
  - claim: typed-gmail-source-checkpoint
    state: HELD
    commit: 0fb371b8034d2f6924621515d422a0cf3335eb7a
    check: make verify exit0 at exact head2470passed546existingvenue-skips91.36percent;243focused including enrollment/processor;13 assertion-killed mutants; no source PR or rollout claim.
---

# ZEOCONNECT-INTEGRATIONS-SOW-1: typed Gmail source checkpoint qualified

**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** HELD on source PR slot and rollout gates; parent programme ACTIVE.

## Authority, inbox and executed outcome

Repeated recovery was not restarted. Read nine new messages, then one inbox
check at source milestone returned zero unread. Architect ans_d606d3a37c5af645
and council msg-zeocouncil-zc-zci-gmailtyped-fceb-v2 explicitly allow branch
implementation now, merge after first download. Owner v2 AGREE
msg-zeoconnect-20261018T154240Z-290ba6 owns A1/A4/A8 contract-only PR before
or with adapter code, then separate persisted repair/reconnect slice. Deadline
frozen source by 2026-10-23 retained. Acknowledgment-only mail not answered.

Council B1-B8 are filed in
projects/zeoconnect/operator/gmail-typed-failures-v3-addendum-20261018.md
before source review. Architect B3 message accepted: every stop or long wait
must reach operator-visible zeoapp status through Architect in the same run.
This is a rollout condition, not accomplished by local adapter tests. No direct
operator mail or fake live readiness. Anthropic remains parked.

Executed implementation from fetched upstream/main
8437b11d5aff9a652795ffabf12d4fc1e2d086ca, new fork branch
zeoconnect-integrations/gmail-typed-failures-20261018. Source commits e56b63d,
7153c38 and final **0fb371b8034d2f6924621515d422a0cf3335eb7a** each carry
exact standalone sow: ZEOCONNECT-INTEGRATIONS-SOW-1. No gold push/merge/deploy.
Source checkpoint is BUILT/GATED on fork, not a submitted/final PR or release.

## Source behavior and boundaries

Only four files changed: app/connectors/gmail.py, gmail_errors.py,
gmail_transport.py and tests/test_gmail_failures.py. No new dependency, operation,
credential shape, grant, scope, migration, contract or owner-state edit.

Closed error reasons map to existing FAILED_SAFE normalized error codes.
Continuation invalid/oversize/stale/response invalid have FOUR exact markers;
window mismatch invalid, anchor/get404/missing selected label stale. Unknown
errors STOP as REQUEST_REFUSED. Labels/unselected resource uses
BUSINESS_RESOURCE_UNAVAILABLE; scope and rate403 use closed reason whitelist
including new ErrorInfo RATE_LIMIT_EXCEEDED/SERVICE_DISABLED behavior.

Gmail-local HTTP uses existing httpx with no retries/redirects/environment proxy,
static discovery, pinned Gmail/token hosts. No SDK AuthorizedHttp response401
refresh/retry or httplib2 socket retries. One logical pre-request refresh,
at most three token HTTP attempts for closed transient status/error evidence,
1s/2s with bounded injected jitter. Token invalid_grant/401 terminal; client
faults are operator refusals. SDK's retry loop cannot multiply attempts because
token Request raises classified sanitized failure rather than returning a
failure response. Missing saved expiry is constructor-born expired; an injected
None-expiry fixture also refreshes before request. Before EVERY resource request
check local expiry; later expiry fails locally without another refresh or false
reconnect. Each failing resource call401/429/5xx/transport is attempted once.

Transient exception list is explicitly ConnectError/ConnectTimeout/ReadError/
ReadTimeout/WriteError/WriteTimeout/RemoteProtocolError/PoolTimeout from httpx.
Unsupported/local protocol/decoding and arbitrary exceptions STOP. Retry-After
numeric waits beyond the caller5s/3600s floors, dates and malformed values STOP
rather than shorten provider wait. A permissible nonzero token Retry-After
ends that refresh attempt without local retries, leaving the recorded caller
schedule to apply. No delay field or prose parsing introduced.

Custody normally wraps provider exceptions. The callback instead returns a
sanitized typed outcome; it reconstructs a FRESH closed-reason failure, so no
traceback/context/cause retaining credential frames crosses custody. Control
and custody exceptions retain their owner behavior. Dispatcher sets receipt only;
connection row remains active until owner's separate reviewed transition.
Successful schema2 whole RAW, skips/counts and exact replay are preserved.

## Verification and evidence

Final exact-head **make verify PASS exit0: 2470 passed, 546 existing venue skips,
91.36% coverage**; format/lint, mypy290source files, Go vet/race and deploy
release instrument self-test pass. No venue/live provider/production proof.
Focused **243 passed**, including real discovery HTTP recorder, real Broker/
custody/error wire and failed replay, enrollment/processor regression suites.
Final13 mutants all killed by assertions: client->repair, removed mid-page and
pre-request guards, marker byte, unknown->transient, lost typed custody reason,
repeat401, scope->rate, fourth token attempt, provider text leak, provider call
on replay, ignored Retry-After, retained exception traceback. Isolated archive
copies only; replay mutant edits member.py only in its scratch archive.

Preliminary e56b63d and7153c38 gates passed but are not final receipts.
Additional changes were justified by actual Retry-After and retained-traceback
conformance findings, then final gate repeated. Initial pre-code red was module
collection failure, honestly not called a behavioral reproduction; assertion-
killed mutations provide behavioral falsification. Canary named-logger handlers
have a positive DEBUG control, captured output/traceback suppression checked,
httplib2.debuglevel unchanged. All material synthetic.

Evidence source tree/base/status, verified three-commit bundle, final and
preliminary gate logs, focused log, guard, qualification and13 mutant diffs/
logs/results hash-bound under
projects/zeoconnect/evidence/zeoconnect-integrations/ZEOCONNECT-INTEGRATIONS-SOW-1/gmail-typed-0fb371b-v1/.
Python remote TCP/DNS denied, loopback/Unix sockets allowed, UV_OFFLINE1,
no .env/.env.deploy. This is not OS-wide isolation. Source clean before/after.

## Owner handoff correction and next gates

Correction to prior handoff NAME: the actual method is MemberBroker._observe,
not _invoke_read; current member.py:1194-1210 remains the typed result point.
Installed zeocore ObservationExecutionResult at observations.py:112-121 has
NO replayed flag; its internal replay/race return at180-185 may return existing
observation/receipt. Only Broker._replay adds wire receipt.replayed. Owner must
not treat an absent kernel flag as fresh. A candidate is to allocate the new
observation ID before the call and compare returned ID to that attempted ID,
with explicit replay/claim-race tests, or use an owner-agreed authoritative
freshness instrument. This is an owner-only follow-up finding, no shared-kernel
or Broker edit in this source.

No integrations open PR. Owner161/162 ready and158draft are other work. No slot
assumed; request next source slot after owner contract. At assigned slot add
actual numbered changelog, update base if required and requalify exact head;
only then request council source verdict. Do not claim that this checkpoint
already satisfies final PR readiness. Four-marker owner contract and section10
compatibility, all calling grants' adoption, same-run zeoapp/Architect status,
owner/council source review and release sequencing remain rollout conditions.

Send owner exact code/evidence/addendum and freshness correction; route the
concrete next PR scope/slot decision to council via ledger; ask zeofetch and
owner for B3/all-grant acceptance; send Architect structured milestone. No
routine progress waits on a redundant acknowledgment. All authorized independent
implementation/qualification at this checkpoint is complete; await the specific
slot/consumer decisions without polling or expanding providers.
All decisions/ruling-requests this session are filed in the SOW chain: yes.
