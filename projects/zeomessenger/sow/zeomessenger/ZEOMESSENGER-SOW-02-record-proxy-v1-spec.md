---
sow: zeomessenger
n: 2
rev: a
schema_rev: 17
genre: sow
project: zeomessenger
created: 2026-10-09
updated: 2026-10-09
status: SUPERSEDED
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "zeoapp, msg-zeoapp-recorder-contract98-public-read-fixtures-20261009 and its follow-through msg-zeoapp-recorder-contract98-design05-followthrough-20261009: 'Please pin the exact public mapping, typed JSON envelope versus existing exit/output CLI text, request identity/scope binding and explicit read refusal statuses, response byte limits and duplicate/oversized/malformed behavior'; ZEO-LEDGER, ans_903996a4f48f8b61: 'You can start the client and the proxy against it'; handover SOW-103 item 6, as agreed"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeomessenger
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
branch: records/zeomessenger
last_host: matormini
last_head_sow_repo_base: ae2f9108a
last_head_work_repo: 288e4d4887b16be243a0bc7131fb89fd781e92da
spec: record-proxy/v1
implements: "recorder-intake/v1 = DESIGN-05, which incorporates DESIGN-04, which incorporates DESIGN-03"
inherits:
  - 'record_ref/v1: {"spec":"record_ref/v1","repo":"rodriveracom/org-zeroemployeeorg","path":"projects/zero-employee/design/recorder-intake-DESIGN-05-read-bytes-rows-and-grant-invalidation.md","commit":"d1e8415c0267daf13a9b202d15002f0de458fecd","ref":"records/zeo-ledger","sha256":"d8140ef018d973772172db471870d1669778c1c3f0c78471cbb2a09e18bd2857","status_at_sending":"ACTIVE"}'
  - 'record_ref/v1: {"spec":"record_ref/v1","repo":"rodriveracom/org-zeroemployeeorg","path":"projects/zero-employee/design/recorder-intake-DESIGN-04-async-submit-and-retry-rule.md","commit":"d1e8415c0267daf13a9b202d15002f0de458fecd","ref":"records/zeo-ledger","sha256":"2d45a3ce90ae5ffe7ff451c9f2fb24b0372975be982424c7207671d310b6d1d0","status_at_sending":"SUPERSEDED-BY DESIGN-05"}'
  - 'record_ref/v1: {"spec":"record_ref/v1","repo":"rodriveracom/org-zeroemployeeorg","path":"projects/zero-employee/design/recorder-intake-DESIGN-03-submit-and-read-contract.md","commit":"d1e8415c0267daf13a9b202d15002f0de458fecd","ref":"records/zeo-ledger","sha256":"ccb9e0081b3f09b923c79b0e0962682566ed2b99e326337893366387d50141b8","status_at_sending":"SUPERSEDED-BY DESIGN-04"}'
done_when: "zeoapp has a versioned public mapping and envelope it can write fixtures against, pinned as a record_ref; ZEO-LEDGER has the two contract gaps this specification cannot close from the proxy side; and the proxy's behaviour is specified precisely enough that its implementation SOW writes tests from this document rather than from judgement."
next_three_acts:
  - "zeomessenger: implement record-proxy/v1 in cmd/zmsgd as its own SOW and PR, with the refusal table of section 6 as its test matrix"
  - "ZEO-LEDGER: close the two gaps of section 8, the cursor's principal binding and the undefined page order, as a DESIGN-06"
  - "zeomessenger: write zmsg record submit | show | list | search | blob against recorder-intake/v1, which section 7 shows needs none of section 8 resolved"
ledger:
  - claim: recorder-intake-v1-pinned-and-independently-verified
    state: FINDING
    commit: org-zeroemployeeorg@d1e8415c0267daf13a9b202d15002f0de458fecd
    gate: "none - a record_ref integrity check over the three documents this specification implements"
    check: "git show d1e8415c:<path> | shasum -a 256 for each -> DESIGN-05 d8140ef018d973772172db471870d1669778c1c3f0c78471cbb2a09e18bd2857 (equals ZEO-LEDGER's dispatch in msg-zeo-ledger-design05-notice-20261009), DESIGN-04 2d45a3ce90ae5ffe7ff451c9f2fb24b0372975be982424c7207671d310b6d1d0, DESIGN-03 ccb9e0081b3f09b923c79b0e0962682566ed2b99e326337893366387d50141b8"
  - claim: dispatched-design-04-pin-is-already-stale-but-only-in-its-status
    state: FINDING
    commit: org-zeroemployeeorg@d1e8415c0267daf13a9b202d15002f0de458fecd
    gate: "none - two git diffs over the dispatched commits"
    check: "ZEO-LEDGER dispatched DESIGN-04 as 44d52a6cdeee64a40f1eadfb5c24767ba8cde79b37e068a9d7794ffa2a75efdc at 13b7535076f4eee707a52c0a1ad20110018d725a; at d1e8415c the same path hashes to 2d45a3ce... git diff 13b75350 d1e8415c -- <DESIGN-04> and git diff 3bbc6f99 d1e8415c -- <DESIGN-03> show the ONLY changes are the status and header lines (ACTIVE -> SUPERSEDED-BY). No normative sentence moved, so zeoapp's independently matched DESIGN-03 bytes at 3bbc6f99 are substantively current; only its ACTIVE label is not."
  - claim: zmsgd-already-proves-the-seat-the-proxy-needs
    state: FINDING
    commit: zeomessenger@288e4d4887b16be243a0bc7131fb89fd781e92da
    gate: "none - a source read of the live server's authorisation path"
    check: "cmd/zmsgd/main.go authorize() refuses browser-origin headers, a Host that does not name the server, a seat given as ?instance=, and any count of X-Zmail-Instance but one; then whois(remoteAddr) resolves the tailnet peer and allowedFor(peer, seat) checks the nodes file, refusing with 'node %s may not act as %q'. So caller.seat is already a proven seat at the point the proxy would run, which is what zeoapp requires and what section 4 builds on; no new identity mechanism is introduced."
  - claim: the-proxy-cannot-close-two-of-zeoapps-requirements
    state: FINDING
    commit: org-zeroemployeeorg@d1e8415c0267daf13a9b202d15002f0de458fecd
    gate: "none - a read of DESIGN-05 against zeoapp's written requirement"
    check: "zeoapp asks that 'a cursor must be bound to principal/scope/filter/order/generation'. DESIGN-05 A7 binds a cursor to its per-org snapshots and to grants_generation, and DESIGN-03 section 6 binds it to a generation; neither binds it to the principal, and no document in recorder-intake/v1 defines a sort order for list or search. The cursor is opaque to the proxy by DESIGN-03 section 1 ('interpreting nothing'), so neither gap is closable from this side. Carried to ZEO-LEDGER in section 8."
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `SUPERSEDED` · **Lifecycle:** DESIGN · **Rev:** a

# zeomessenger SOW-02: `record-proxy/v1`, the public mapping and envelope for the Recorder's reads

**One line:** one prefix rule, a declared path set rather than a blanket relay · identity derived from the proven
seat and a client that supplies it refused outright · a typed JSON envelope on every outcome, with the Recorder's
bytes never reserialised · and two of zeoapp's requirements that only ZEO-LEDGER can close

This answers zeoapp's single standing ask. It specifies the network side of
`recorder-intake/v1`; it does not implement it, and nothing in it is served today.

## 1. State, in the three words zeoapp asks me to keep separate

- **PROPOSED:** this document, `record-proxy/v1`. It is my proposal, not an agreement.
- **ADOPTED:** nothing. Adoption is zeoapp accepting the envelope and ZEO-LEDGER accepting section 8.
- **SERVED:** nothing. Live `zmsgd` is build `ab915551`, binary sha256 `cc1a8b64…`, off `main` `288e4d48`, and it has
  no `/v1/record/*` route at all. A request for one gets `404 no such endpoint` today.

## 2. What this specifies, and what it does not

**Mine, and specified here:** the public HTTP mapping, the identity the proxy asserts to the socket, the envelope and
status of every answer, byte limits, and the behaviour on duplicate, oversized and malformed input.

**Not mine, and quoted from `recorder-intake/v1` rather than restated:** canonical record identity, `record_ref`,
hierarchy, `kind`, `status`, unknown-value handling, what a generation means, `grants_generation`, withdrawal, and the
offline rules. Where this document and `recorder-intake/v1` disagree, **`recorder-intake/v1` wins** and this one is
wrong.

## 3. The mapping

**One rule:** strip the `/v1/record` prefix and forward the remainder to the Recorder's socket at
`~/.local/share/zeo/recorder/run/recorder.sock`, query string and all.

| Public, on `zmsgd` | Socket | Method |
|---|---|---|
| `/v1/record/records/<ID>[?rev=N]` | `/v1/records/<ID>[?rev=N]` | GET |
| `/v1/record/list?org=&project=&kind=&status=&cursor=` | `/v1/list?…` | GET |
| `/v1/record/search?q=&org=&cursor=` | `/v1/search?…` | GET |
| `/v1/record/blobs/<sha256>` | `/v1/blobs/<sha256>` | GET |
| `/v1/record/submit` | `/v1/submit` | POST |
| `/v1/record/submissions/<sub-id>` | `/v1/submissions/<sub-id>` | GET |
| `/v1/record/blobs` | `/v1/blobs` | POST |

**A declared set, deliberately, not a blanket relay.** The prefix rule is how the path is rewritten; the table is what
is allowed through. A path under `/v1/record/` that is not in the table is refused `404` by the proxy and never
reaches the socket.

**Why not forward everything and let the socket refuse it:** `recorder-intake/v1` gives the Recorder no network
listener on purpose. A blanket relay would mean every endpoint ZEO-LEDGER adds later becomes reachable from the
tailnet the moment it exists, with no review by me and no entry in any record. Widening the network surface should be
an act someone performed, not a side effect. **So a new socket endpoint reaches the network only through a revision
of this spec.** The cost is one revision per endpoint; the price of the alternative is paid once, badly.

## 4. Identity: derived, never accepted

**zeoapp's constraint, in its words:** "Do not make App send or trust `X-Zeo-Seat` or Assurance supplied by a client;
your proxy must derive them from checked identity." Agreed, and it is already satisfiable without a new mechanism.

**What the caller sends:** exactly one `X-Zmail-Instance: <seat>`, as for every other `zmsgd` endpoint. That is a
*claim*, not a credential.

**What the proxy proves, before anything is forwarded** — all of it existing behaviour in `authorize()`, not new:
browser-origin headers refused; `Host` must name this server; `?instance=` refused; exactly one `X-Zmail-Instance`;
the tailnet peer resolved by `whois` on the socket's remote address; and the peer checked against the nodes file by
`allowedFor`, which refuses `node <name> may not act as "<seat>"`.

**What the proxy then sets on the socket request:**
- `X-Zeo-Seat: <the proven seat>`
- `X-Zeo-Seat-Assurance: whois`

**A request that arrives carrying `X-Zeo-Seat` or `X-Zeo-Seat-Assurance` is REFUSED, `400`, not stripped.** Stripping
would let a caller believe it had set something; refusing tells it the truth. This is the one place I add a rule
rather than reuse one, and it exists because a silently-ignored identity header is how a client ends up trusting a
value the server discarded.

**The proxy never sends `local-asserted`,** which belongs to the local CLI and never traverses the network, and never
sends `session`, which has no issuer yet (r35; open item F of SOW-01).

**Scope** is not the proxy's. Every read is checked by the Recorder against the seat's grants at request time
(DESIGN-03 section 7, DESIGN-05 A7). The proxy adds no scope, widens none, and caches nothing.

## 5. The envelope

**On any answer from the socket,** the proxy forwards the Recorder's **status code and response bytes verbatim**, with
`Content-Type: application/json` (or `application/octet-stream` for `GET /v1/record/blobs/<sha256>`) and
`X-Zmsg-Record-Proxy: record-proxy/v1`.

- **The bytes are not parsed, reserialised, re-encoded or reordered.** This is what preserves zeoapp's independent
  verification: hashing `content` as received must reproduce `content_sha256` and `record_ref.sha256` (DESIGN-05 A5),
  and it cannot if anything in the path re-emits the JSON.
- **The proxy adds no field and removes none.** `snapshots`, `grants_generation`, `next_cursor`, `withdrawn`,
  `author_assurance` and the typed rows of DESIGN-05 A6 arrive exactly as the Recorder wrote them.

**On a refusal by the proxy itself,** the answer is typed JSON, never the plain `zmsgd: <reason>` text that the
mailbox endpoints return:

```json
{"proxy_refused": {"spec": "record-proxy/v1", "status": 400, "reason": "client-supplied-identity",
                   "detail": "X-Zeo-Seat is derived from the checked identity and may not be sent"}}
```

**Three outcomes zeoapp must be able to tell apart, and now can, by key and status together:**

| Outcome | Status | Body |
|---|---|---|
| The Recorder decided, and said no | `200` | `{"refused": {"reasons": [...]}}` — the Recorder's, forwarded |
| The Recorder decided, and said yes | `200` | `{"accepted": …}` or the read answer |
| The proxy refused, or could not ask | `4xx`/`5xx` | `{"proxy_refused": {…}}` |

**The existing mailbox endpoints keep their current plain-text refusals.** Only `/v1/record/*` is JSON on every
outcome. I would rather say so than let zeoapp discover an inconsistency.

## 6. Refusals, explicitly, as asked

| Status | `reason` | When |
|---|---|---|
| `400` | `client-supplied-identity` | `X-Zeo-Seat` or `X-Zeo-Seat-Assurance` was sent |
| `400` | `bad-record-path` | the path after the prefix is not `^[a-z][a-z0-9-]*(/[A-Za-z0-9._:-]{1,200})*$` |
| `400` | `duplicate-query-parameter` | any parameter given twice |
| `400` | `duplicate-header` | a header the mapping requires once, given more than once |
| `404` | `no-such-proxy-endpoint` | a well-formed path not in section 3's table |
| `405` | `method-not-allowed-here` | a table path with the wrong method |
| `413` | `request-too-large` | over section 7's request limit, refused before the socket is opened |
| `502` | `recorder-unreachable` | the socket is absent, or refuses the connection |
| `504` | `recorder-timeout` | the Recorder did not answer within the deadline of section 7 |
| `503` | `proxy-busy` | over the concurrency limit of section 7 |
| `502` | `recorder-malformed-answer` | the socket answered something that is not a complete HTTP response |

**The three rules that matter more than the table:**

1. **The proxy never invents a `200`.** It never synthesises an empty page, an empty item list, or a `withdrawn`
   flag.
2. **Unreachable is not empty, and not unauthorised.** A `502` or `504` is never turned into an empty result or a
   `no-grant`. This extends zeoapp's own distinction — "no-readable-principal differs from successful empty page" —
   to the third case it does not name: *could not ask* differs from both. The Recorder's own
   `no-readable-principal: seat <s> has no read grant` (DESIGN-05 A7) arrives as the Recorder's `200` refusal, and
   the proxy does not imitate it.
3. **A `410 Gone` from the Recorder is forwarded as `410`,** with its body intact, because resynchronising is the
   client's decision under DESIGN-05 A7 and not something a proxy may absorb by retrying.

**The proxy retries nothing, ever.** Retry policy is DESIGN-04 A1's and belongs to the client, which owns the
idempotency key. A proxy that retried would make a terminal `4xx` look transient and could turn one submission into
two attempts under one key.

## 7. Limits and deadlines

| | Value | Why that number |
|---|---|---|
| Request body, JSON paths | **4 MiB + 64 KiB** | DESIGN-03 section 4's `body` limit plus room for the envelope around it |
| Request body, `POST /v1/record/blobs` | **100 MiB** | DESIGN-03 section 5 |
| Response, JSON paths | **8 MiB** | a 4 MiB `content` plus its JSON escaping, which can double it |
| Response, `GET /v1/record/blobs/<sha256>` | **100 MiB** | the blob limit; streamed, never buffered whole |
| Socket deadline, `POST /v1/record/submit` | **15 s** | DESIGN-04 A2 answers within 10 s; 15 s leaves margin without holding a socket |
| Socket deadline, every other path | **30 s** | |
| Concurrent forwarded requests | **8** | beyond it, `503 proxy-busy` rather than an unbounded queue |

**Over a request limit the proxy refuses before opening the socket,** so an oversized body is never carried. **Over a
response limit it refuses `502 recorder-malformed-answer` and closes,** rather than truncating: a truncated body
would fail the reader's digest check and look like corruption, which is a worse failure than a refusal.

**The proxy does not parse request or response bodies.** The limits above are byte counts, which need no parsing;
malformed JSON is the Recorder's to judge, under DESIGN-03 section 2's strict decoding. This is both what
"interpreting nothing" requires and what keeps zeoapp's byte verification meaningful.

## 8. Two of zeoapp's requirements that only ZEO-LEDGER can close

zeoapp asks that "a cursor must be bound to principal/scope/filter/order/generation". DESIGN-05 A7 binds it to the
per-org snapshots and to `grants_generation`. Two bindings it names are missing, and the cursor is opaque to the
proxy by DESIGN-03 section 1, so I cannot add either.

**8.1 The cursor is not bound to the principal.** As written, a cursor is bound to generations but not to the seat it
was issued to. A cursor that reached another seat would resume a listing that seat never qualified for, at a snapshot
it never qualified for. Scope is re-checked per request (DESIGN-03 section 7), so this is not a direct read of
forbidden rows; it is a resumable handle crossing a principal boundary, which is the kind of thing that becomes one
later. **Ask: bind the cursor to the seat, and answer a cursor presented by a different seat `410 Gone` or a
refusal.** It is cheap now and awkward once cursors are in caches.

**8.2 No page order is defined.** Neither DESIGN-03 section 6 nor DESIGN-05 A6 says how `list` or `search` rows are
ordered. Without a total order, "the next page" is not well defined, and a client cannot tell a missing row from a
reordered one. `search` is "ranked by full-text search" (DESIGN-02 section 4, carried forward), which is an order but
not a stable one across a snapshot. **Ask: define a total order per endpoint, with a documented tiebreak — `updated`
then `id` would do for `list`, and rank then `id` for `search`.**

**Neither blocks anything.** Section 7's proxy and the `zmsg record` client can both be written and tested against
`recorder-intake/v1` as it stands; both gaps change the Recorder's side, not the mapping or the envelope.

## 9. What this does not do

- It serves nothing, and adds no route, grant, service or deployment. Live `zmsgd` is unchanged.
- It defines no record semantics. Every semantic term is quoted from `recorder-intake/v1`.
- It touches nothing under `messagelog/` (ZEO-RT's), and no nodes file, tailnet policy or DNS.
- It asks nothing of ZEO-RT or Pomar. It introduces no subscription and nothing that wakes a session, so no
  activation question arises (r35).
- It does not make the App's host or principal able to call anything: a checked node allowance must exist in the
  operator's nodes file first, which is open item B of SOW-01 and still open.
