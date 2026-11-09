---
sow: zeoconnect-integrations
project: zeoconnect
rev: l
n: 12
schema_rev: 17
created: 2026-10-17
updated: 2026-10-17
supersedes: k
requested_by: operator directive 2026-10-17
status: HELD
lifecycle: DESIGN-MEMO
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-integrations/org-records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-integrations/zeoconnect
branch: zeoconnect-integrations/gmail-label-fixtures-rebased-20261017
last_host: Mac-mini.local
last_head_sow_repo: 1ded3038cb8689db5a3d6354be67fdbcf9daac5e
last_head_work_repo: 9e4d4a705e10090578b8e526e853f6c8f8277634
issue_first: true
restaufwand: 9
next_three_acts:
  - Obtain exact SOW11/12 design-amendment review and Architect ops/reporting/rollout-receipt ruling.
  - Obtain explicit fixture slot after reserved UI and maintainer work, preserving the three-file fixture scope.
  - At handoff integrate current main and actual-number changelog, run full gate and obtain exact-final-head source review.
ledger:
  - claim: ca-environment-library-qualification
    state: HELD
    commit: null
    check: Offline constructors preserve CA set and verification across bogus environment cases; application integration remains unimplemented.
  - claim: recovery-owner-and-pr-scope
    state: HELD
    commit: null
    check: Maintainer owns separate reconnect product slice; council places API attempt-row assertion in later auth fix only.
---

# ZEOCONNECT-INTEGRATIONS-SOW-1: CA qualification and recovery ownership

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD for exact design-amendment review, ops ruling and reserved source slot; parent programme ACTIVE.

Execution: AGENT. Completed the maintainer-requested CA/environment probe,
settled recovery ownership and recorded council's explicit PR scope decision.
No auth implementation, provider request or production change.

## Inbox, worktrees and housekeeping

Read all seven new messages. Substantively replied to the maintainer's owner
acceptance/recovery ownership and latest queue message. Council's scope answer
is explicitly final, #156 FYI says no answer needed, two Ledger receipts are
explicitly final/no-answer, and Architect's rename instruction says reply only
on failure: those were read without generating acknowledgment loops.

Both worktrees were clean on entry. Source remains9e4d4a705e10090578b8e526e853f6c8f8277634;
records entry1ded3038cb8689db5a3d6354be67fdbcf9daac5e. Fetched main is now
e172fcf9b8fa96ee8ec1c3bd6e8de578eae9612c. No rescue commit needed; this new
completed slice is committed/pushed with exact standalone sow line.

Architect msg-architect-20261017T211923Z-fca469 names nine repository renames.
Inventoried this seat's two clones and their worktree/remotes: zeoconnect and
org-zeroemployeeorg, one worktree each. Neither is renamed. Origin remains
fork, upstream remains gold with push DISABLED, no other remotes changed.
No failure occurred, so no direct rename acknowledgment is sent. Do not change
unrelated repositories merely because GitHub redirects old names.

Ledger's late receipts say earlier313930d3/d1fe91bf are ancestors of4ef81650,
covered by that D2 pass, not separately qualified or design-approved. They add
no current approval. Council design adequacy at ce6bfe56 keeps its exact scope;
SOW-11 itself is NOT yet reviewed, as council explicitly stated.

## Required CA/environment characterization completed

Owner ans_158e78b26f3c6f32 accepts HTTPTransport(verify=True, trust_env=False)
on LOCKED certifi with no direct dependency or pin change, conditioned on bogus
SSL_CERT_FILE, SSL_CERT_DIR, REQUESTS_CA_BUNDLE and CURL_CA_BUNDLE having no
effect. Executed an offline installed-library probe of exactly this constructor
recipe, with explicit proxy=None and retries=0, Client trust_env=False and
follow_redirects=False. This is not an application gateway implementation.

Ten cases PASS: each of the four named variables individually and all together
with HTTPLIB2_CA_CERTS, proxy and netrc settings, repeated for the token/resource
constructor recipes. Every case preserves the exact baseline CA fingerprint,
121 trusted CA certificates, CERT_REQUIRED and check_hostname=True, a direct
ConnectionPool and zero proxy mounts. A trust_env=True positive control DOES
reject the bogus SSL_CERT_FILE, proving the adversarial setting is effective.
Socket connect/connect_ex/getaddrinfo denied; no network request executed.

Versions: HTTPX0.28.1, httpcore1.0.9, certifi2026.7.22. Bundle SHA256
9cc2a774b5198dcff14d9be1e66091f538975d867ce029a96bce15a55dfd730f.
Probe source, exact command/head/exit log, limited scope report, verbatim
owner/council/queue/rename messages and complete SHA256SUMS are committed at
projects/zeoconnect/evidence/zeoconnect-integrations/ZEOCONNECT-INTEGRATIONS-SOW-1/gmail-ca-env-qualification-v1/.
Private HTTPX pool/context introspection is PROBE ONLY, not an application API
proposal. These results do not prove actual TLS handshakes, response shapes,
application retry/redirect behavior or Google scope/rotation behavior. Future
source tests must exercise the real adapter using the accepted recipe and
retain the CA environment proof. No package, lock, runtime or test source changed.

## Recovery owner accepts separate product prerequisite

Maintainer ans_158e78b26f3c6f32 TAKES the Google reconnect/replace prerequisite
as a separate slice of zeoconnect-seat-SOW-17, design then code and its own PR
after Architect's queue. Proposed owner shape (NOT yet council-approved): a
Reconnect action carries existing connection ID into OAuth; require same external
subject; replace credential in place, preserve connection/resource/device IDs,
bump connection_revision, delete old envelope and record the deciding person.
Do not implement that owner shape under this integration fixture PR.

Until it lands, choose the owner's allowed option to OMIT recovery instructions
from our runtime authorization refusal. Specifically withdraw SOW-9's proposed
"Reconnect Google in Connections" text. Do not replace it with language implying
Disconnect/new enrollment preserves bindings; the proven current flow creates
a different row. Stable provider_authorization_refused still signals a terminal
authentication refusal, with material-free reporting as separately ruled.

The owner ACCEPTS the explicit rotation interpretation: changed replacement
refuses, is not persisted, references dropped, nothing durable, no erasure
claim or material in a report. Other SOW-11 constraints stand: identity encoding
and iter_raw caps on both lanes, exact three read/query shapes, one token POST,
no implicit SDK renewal/resend, locked versions, separate permission marker,
non-production field/scope rollout receipt, all acceptance proofs. Ops/Architect
reporting responsibility is still outstanding. Do not treat new-owner acceptance
as clearance to implement ahead of ops ruling or repository slot.

## Council settles PR scope and latest queue

Council ans_55f6059d7fc602d0 explicitly places Gmail401 API attempt-row assertion
in the LATER AUTH FIX PR, not fixture PR. Extend the existing
 tests/test_invocation_records.py module after its main integration; no parallel
store/test. Use the actually merged outcome taxonomy (council required unknown
for unclassified exceptions), not a stale assumption that every error is failed.
Flip the three strict401 xfails in that same auth fix PR. No fourth fixture xfail
or false passing post-fix claim. Scope question is answered, do not resend it.

Fixture PR stays the three existing added test files plus actual-number
changelog,18 synthetic cases and labelled three strict401 xfails, no auth/runtime
or migration. Exact final head reviewed when PR opens. Its old9e4d4a7 source
gate remains2283 passed/470 skipped/3 strict xfails, coverage91.67%; no new full
gate claimed or approval transferred. Rebase/gate once its actual slot is ready.

#156 invocation record merged at50be2d3; #157 follow-up merged ate172fcf.
Source gold/fork now have NO open PR. Per latest maintainer queue the empty
slot belongs to organisation UI, then Rasa move; our fixture place is the
Architect's explicit call. UI#155 remains closed until its own rebase/gate/
reopen. No competing PR opened and no source branch rewritten this continuation.

Org gold open at audit:
[#873](https://github.com/rodriveracom/org-zeroemployeeorg/pull/873),
[#874](https://github.com/rodriveracom/org-zeroemployeeorg/pull/874),
[#877](https://github.com/rodriveracom/org-zeroemployeeorg/pull/877) draft,
[#878](https://github.com/rodriveracom/org-zeroemployeeorg/pull/878) draft.
Org fork no open PR, none owned here. Notify council for awareness, not duplicate
other seats' review requests. We have no open PR; already discussed and agreed
fixture-only scope with council, but need Architect slot and final-head source
review. New EXACT ask: review SOW-11 at1ded3038 and this SOW-12 amendment together
on the existing design route, since SOW-11 has never received a design verdict.
This is not a repeat request for ce6bfe56 or the old source approval.

## Next objective and guidance

Send Architect current clean status, accepted recovery owner, CA characterization,
current PR inventory and next objective: obtain exact amended-design verdict,
ops/reporting acceptance and non-production field/scope receipt assignment,
then explicit fixture slot and final main integration/gate/source review. Ask
where fixtures fit relative to UI/Rasa and which safe ops route is approved.
No real provider action by this seat; a rollout receipt contains only allowed
field names/scope values, never a raw response or credential material.

SOW-1 remains ACTIVE; no replacement runtime mint needed. Product-owned auth
implementation remains conditional and is not started. All decisions/ruling
requests this session are filed in the SOW chain: yes.
