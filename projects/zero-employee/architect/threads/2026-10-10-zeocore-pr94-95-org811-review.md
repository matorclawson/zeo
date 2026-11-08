# zeocore PR 94, PR 95 (draft) and org PR 811, 2026-10-10, Architect
All three bundles' SHA256SUMS verify. The review is static only: no Python is run on matormini. zeocore reports its own gate: 4348 passed for 94, 4612 for 95.

## org PR 811, head 60441fd6
One file added, ZEOCORE-SOW-12. 0 credential or email hits; merges clean. APPROVE, queued READY.

## zeocore PR 94, head 63ee3ca7 (the zeocore command)
The command table is explicit, and the schema registry is a closed dict loaded by module:attribute. Strict JSON uses a 1 MiB cap and refuses duplicates and NaN. ProtocolError messages are fixed strings. Validation errors carry loc and type with include_input=False. A drift test covers the committed schemas. APPROVE, queued READY. Three follow-ups, not blocking:
F1. "Errors never echo input values" holds for values, but loc carries input KEYS: HostedOperationRequest.arguments is dict[str, JsonValue], and extra=forbid names the offending key. The canary test only plants values. Either redact loc segments under free-form dicts, or say in the docstring and the docs that keys may appear.
F2. An unexpected exception, such as an import failure or a bug, escapes main(). That gives a traceback, exit 1 and no stdout object, which breaks the documented one-object, 0/2/3 contract that the zeo command and other apps will depend on. Catch it at main, answer {"ok": false, "outcome": "internal"} with no message, and pick a documented exit code.
F3. stdin.buffer.read() reads unbounded, and the 1 MiB check runs only after. Read MAX_BYTES + 1.

## zeocore PR 95, draft, head d5b5d40a (images)
Read in the places zeocore named: _invoke, _raise_unless_confirmed, the retry table and the transport's may_have_arrived.
- ambiguous and may_have_arrived map to same_request, which is an exact replay and never bills twice.
- Outage and RATE_LIMITED map to new_occurrence, matching 1.3.0, where a rate limit is failed_safe and releases the reservation.
- A download failure after confirmed is unavailable with same_request, which replays and re-downloads without billing.
- invalid_response is none.
- Reads use a fresh key.
- The transport separates never-connected from may-have-arrived.
No findings. APPROVE as a draft; HELD in the queue.

## Re-review: PR 94 63ee3ca7..c44505a4 and PR 95 d5b5d40a..cc0c9953 (delta-2 bundles, sums OK)
PR 94:
- ccff3cfa makes the exit family 0/2/10/11/12/13/20, with internal errors as 1, and JSON lines with the result last.
- c44505a4 fixes F1 to F3. F1: a loc segment is kept only if it is an int or a property name the schema declares at any depth, otherwise "*". F2: main catches Exception and emits {ok: false, outcome: internal} with exit 1. F3: read(MAX_BYTES + 1).
- Residual, accepted: a free-form key that happens to equal a declared field name anywhere in the schema is still shown. Those names are public schema names, not data.
APPROVE at c44505a4, queued READY.
PR 95:
- draft 5/6 client rules: 1K only; models without -preview.
- artifact_expired maps to new_occurrence, carries the digest and never regenerates.
- in_flight is its own outcome.
- storage_capacity_exceeded is an outage.
- Input role is provenance only and stays out of the key.
Note, not blocking: _raise_if_unpaired and storage_capacity_exceeded are detected by matching message strings. Prefer a typed session error and the normalized code, or a dedicated field, so that rewording a message cannot change the exit code. Draft approved at cc0c9953, HELD.

## zeocore PR 96, head 1c482029 (the ZEOconnect client as zeocore commands), bundle sums OK, static review of its own commit over fef286c3
- The key is JCS of connection, operation, arguments and occurrence, so the same invocation replays.
- --wait-approval replays the same key.
- artifact get writes to a temp file in the same directory and then os.link, so it never overwrites and never writes through a link.
- Profiles match [a-z][a-z0-9-]{0,31}, with a Keychain service suffix; no profile keeps the old entry.
- The origin is production, or localhost only behind ZEOCONNECT_DEVELOPMENT=1.
APPROVE, queued READY after zeocore 89, 91 and 94. Notes, not blocking:
N1. The Keychain entry is not bound to the origin. With ZEOCONNECT_URL=http://localhost:… and ZEOCONNECT_DEVELOPMENT=1, the PRODUCTION device session is sent to a local dev server. It is not an escalation under one user, but it is a footgun. Fix: put the origin in the service name, or refuse a non-production origin for a session paired against production.
N2. _validated_origin raises ValueError, which _guarded does not catch, so a bad ZEOCONNECT_URL answers exit 1 'internal' instead of 2 'invalid'.
N3. HostedUnreachableError always maps to 13. Once 95's may_have_arrived lands, never-connected should be 11, since nothing was sent.
N4. refused maps to retry new_occurrence. For a refusal, as opposed to failed_safe, a new occurrence re-sends a request that will be refused again. Make it 'none'.
N5. not_paired is still detected by message strings (same note as on 95).

## org PR 811 at cb290f7b, fast-forward: SOW-12 only, +25/-4, clean. Re-queued READY.

## Re-review delta-3 (sums OK)
PR 96, 1c482029..a5f0f2a3: N1 to N5 are fixed.
- N1: a non-production origin gets its own Keychain entry, .origin.<sha16>.
- N2: a bad origin is ArgumentsError, exit 2.
- N4: a stop is same_request, failed_safe is new_occurrence, refused is none.
- N5: typed HostedSessionError and SessionUnavailableError.
Residual, safe: origin() compares the raw ZEOCONNECT_URL string to production, so 'https://…/' with a slash gets a separate, unpaired entry. That fails closed.
APPROVE at a5f0f2a3, re-queued READY after 89, 91 and 94.
PR 95, cc0c9953..5e670dcf (draft): upload command; not_paired on the type; never-connected is 11 (N3); hosted images use the origin-bound grant.
Minor: upload wraps a ValueError from ImageInput.from_path in its message. A pydantic ValidationError's str includes input_value, which could quote the file's first bytes. Prefer a fixed message.
Draft approved at 5e670dcf, HELD.

## zeocore PR 97 at fe0f9ef6 (from main): GitHub make_request retries only GET and HEAD, and every other method is sent once; merge_pull_request needs a full 40-hex sha and the merge method only. It closes my two findings. Approve, READY. org PR 810 at a235eb2d (fast-forward: 1.3.0 draft 8, LLM chat draft 2, SOW 11; clean): approve, re-queued READY after 805.
## delta-6: zeocore 95 at 514d96f7 (crisp upscale refuses more than 1,032,192 input pixels on the client) draft approve, HELD. org 812 at 5d29ee33 (SOW-13 rev d, names only, clean) approve, READY.

## zeocore PR 98 (draft) at 6055469d, hosted LLM chat, one commit on 95 514d96f7, bundle OK. Exact bytes travel as body_base64; the key is sha256(operation, body digest, occurrence); ambiguous and in_flight are kept distinct; approval_required is refused for billed calls. F1: the digest checks are lenient. receipt.get(provider_body_sha256) and receipt.get(request_sha256) not in (None, ours) ACCEPT a missing digest, so a Broker answer without digests passes unchecked. The contract (LLM draft 3, M3) says the receipt carries them, so require them: fail closed with invalid_response when either is absent. Draft approved with F1, HELD.
## zeocore 98 at 8c4a90a4: F1 fixed; both digests are now required, as exact equality. Draft approved, HELD.

## zeocore PR 99 at 144e1040, on 97 fe0f9ef6: GitHub App installation tokens for the merger.
- The RS256 JWT has iat at now-60 and exp at now+540.
- Each token is for one repository with the exact permissions; GitHub's answer is checked, a broader grant is revoked and refused, and metadata:read is tolerated.
- One attempt, no redirects, trust_env off; a 5xx or transport error is ambiguous.
- The key comes only from an AppKeySource, by default the running user's Keychain through /usr/bin/security.
- No new dependency: cryptography was already in the lock, now named under the github-app extra.
Approve, READY after 97. Note N1, to verify before go-live: security find-generic-password -w can print the item as HEX when the value has non-printable bytes such as newlines, and a PEM is multi-line. The test mocks subprocess, so this is untested. It would fail closed as "not a PEM", but verify with a real item, or store the key base64-encoded and decode it. N2: subprocess.TimeoutExpired is not caught, so it escapes as an exception rather than AppTokenError.
## zeocore 99 at a9ce1f98: N1 is CONFIRMED REAL and fixed. zeocore proved it in a scratch keychain: security -w printed the PEM as one 3406-character hex line. The loader now takes a plain PEM, the hex form or a base64 PEM, and refuses anything else. N2: TimeoutExpired now maps to unavailable. Approve, READY after 97.

## zeocore PR 100, the operator's combined PR, at 62ae151c (base main 4fdfe14d)
The bundle sums verify.
- **Contents:** all 11 approved heads are ancestors (86 2e9cefbe, 87 83355374, 88 8b0b5529, 93 4002cf23, 89 11a947bb, 90 6b5f344e, 91 8945701b, 94 c44505a4, 96 a5f0f2a3, 97 fe0f9ef6, 99 a9ce1f98). The held-out 92, 95 and 98 are NOT included.
- **Merge commits:** I compared each with git merge-tree. All are the automatic result except hand resolutions in CHANGELOG.md, plus revolut/__init__.py in 747e5dde. That one is a pure union: no name lost, and only the HostedRevolutBusinessClient import added.
- **New code, merger core (a9a8a803), a port of zeomerger:**
  - live defaults to False, and there is no script entry point, so it is a library only;
  - intent is journaled and fsync'd before the call;
  - it re-reads before the call, makes one call per receipt, and reconciles by reading;
  - the approval needs the context, the pinned creator id and the receipt id in its description;
  - it checks repo_id, the base ref, draft state and mergeable_state.
- **New code, FileAppKeySource (8d714863):** lstat, regular file, owner uid, no group or other bits.
APPROVE, READY. Two findings to fix BEFORE live is ever set:
- M1: checks-on-current-base trusts mergeable_state "clean". GitHub reports clean even when a repository has NO required checks, and Pomar measured most repos have none. So check the live ruleset through Administration read: required status checks present, plus strict up-to-date or a merge queue. If absent, treat the repository as unchanged-base or refuse.
- M2: FileJournal guards with a thread lock only. Two merger processes, for example overlapping runs, could each make one call for the same receipt. Take flock(LOCK_EX|LOCK_NB) on the journal at open and refuse to run if it is held.
## zeocore 100 at f7b0b1dc: one commit adds an ExactDecimal annotation (a JSON-schema string with a decimal pattern) on the Revolut money fields; validation is unchanged and two schema files are regenerated. CI green as reported. Approve, READY. Follow-up endorsed: CI must install from uv.lock (uv sync --frozen), so it tests what releases ship.

## zeocore PR 101 at 1504d6c2, on 100 (f7b0b1dc)
- M2 is fixed: flock(LOCK_EX|LOCK_NB) at open, a second holder raises JournalHeldError, and a real two-process test covers it.
- M1 is fixed: decide reads the branch's active rules (GET rules/branches). No required checks refuses, so only the operator merges. checks-on-current-base needs strict checks or a merge queue, with no fallback. A read error holds.
- The adapter: no redirects, timeouts, an 8 MiB bound, at most 250 commits holds, merge sends sha=head with merge_method merge, a 5xx or transport failure is MergeUnclear, and the answer must say merged:true.
APPROVE, READY after 100. Notes before live:
- P1 (liveness): the ATTEMPTED intent is journaled before the token is minted inside _do. A token failure, or a connect error before any request, therefore becomes MergeUnclear, which reconciles to "not merged, no second call". The receipt is blocked forever, and a re-approval of the same head gives the SAME receipt id (apr1-repo-pr-head). Mint the token, and establish the connection where possible, before journaling; or classify "provably not sent" (the token error, httpx.ConnectError or ConnectTimeout) as a refused attempt that may be retried, keeping UNCLEAR only for may-have-arrived (RT SOW-150 point 6).
- Note: required_checks reads repository rulesets only. Repositories using classic branch protection read as "no required checks" and refuse. That fails closed, consistent with the policy's generated rulesets, but say it in the docs.
