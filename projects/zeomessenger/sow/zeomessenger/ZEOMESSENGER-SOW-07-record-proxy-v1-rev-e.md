---
sow: zeomessenger
n: 7
rev: a
schema_rev: 17
genre: sow
project: zeomessenger
created: 2026-10-10
updated: 2026-10-10
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
supersedes: ZEOMESSENGER-SOW-05-record-proxy-v1-rev-d.md
requested_by: "zeoapp, repeatedly: 'rev e exact spec pin remains pending' (ans_ff7495595778c0a5) and 'your remaining deliverable is the actual implementation with executable fixtures, not another readiness packet' (ans_9fde2795fc1eddad); ZEO-LEDGER, ans_e7a77a35b5d14c7d, answering rev d's open header question and asking to read the posture here"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeomessenger
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
branch: records/zeomessenger
last_host: matormini
last_head_sow_repo_base: ae2f9108a
last_head_work_repo: 46d53aaa255776ffb9ea3e27b7339bc0829ce313
spec: record-proxy/v1 rev e
implements: "recorder-intake/v1 = DESIGN-15, which incorporates DESIGN-14, -13, -12, -11, -10 and DESIGN-09's consolidation of -03 to -08"
inherits:
  - 'record_ref/v1: {"spec":"record_ref/v1","repo":"rodriveracom/org-zeroemployeeorg","path":"projects/zero-employee/design/recorder-intake-DESIGN-15-closed-response-headers.md","commit":"badac647878650c1b67c9cf3d56282f8958e988b","ref":"records/zeo-ledger","sha256":"cefe678de91a431324a35f58fb7102730794b196fe4232ccbb7a1b5f8e6fc07a","status_at_sending":"DECIDED"}'
  - 'record_ref/v1: {"spec":"record_ref/v1","repo":"rodriveracom/org-zeroemployeeorg","path":"projects/zeomessenger/sow/zeomessenger/ZEOMESSENGER-SOW-05-record-proxy-v1-rev-d.md","commit":"9ed3b89f6bc87fc9c2d26ecdb254280ab2ea4a95","ref":"records/zeomessenger","sha256":"78e92dbe90ffe2c9f796742ac455eceab1fd297b95f6acbf06935d40645ab590","status_at_sending":"SUPERSEDED by this revision"}'
done_when: "the spec describes what the code does rather than what I intended, every erratum the implementation found is in the text with the counterparty who found it named, the one open question rev d carried is closed with the reasoning that closed it, and a reader can tell which statements are measured and which are merely believed."
next_three_acts:
  - "the operator: one install session for PRs 10, 11 and 12, all merged and none running; PR 14 is open and reviewable"
  - "ZEO-LEDGER: stand up the Recorder's socket, after which /v1/record/* stops answering 502 recorder-unreachable and this spec becomes testable end to end"
  - "the operator: a nodes-file line for the App's host and principal, without which no connected read is possible (SOW-01 open item B)"
ledger:
  - claim: implemented-and-qualified-against-design-15
    state: SHIPPED
    commit: zeomessenger@46d53aaa255776ffb9ea3e27b7339bc0829ce313
    gate: "go vet ./... && go test -count=1 ./... && go test -count=1 -race ./... , the repository's mandated checks as its README defines them; there is no make verify in this repo"
    check: "At the previous head edbc51f0 a full run was captured: host matormini, macOS 26.6.2 arm64, go1.27.0; go vet clean; go test -count=1 ./... and -race ./... pass in all four packages; 32 PASS and 0 FAIL; log sha256 1bdc83256e045ac343cf9e932820399c16e2c181f2d51e67d46ca1bdbd5d9eee. At this head the same commands pass with 31 TestRecord fixtures. The log lives in the seat's scratch directory, not the repository."
  - claim: five-live-defects-in-my-code-were-found-by-a-consumer-reading-it
    state: FINDING
    commit: zeomessenger@46d53aaa255776ffb9ea3e27b7339bc0829ce313
    gate: "none - a record of defects and their fixes, each with the fixture that now covers it"
    check: "zeoapp's static source reviews (ans_c0712c99a7aa2181, ans_97129b0c2539d332, ans_ff7495595778c0a5) found: the blob route selecting streaming by status so a JSON body bypassed buffer-before-headers and the cap; no CheckRedirect, so Go's default would follow a redirect to a second socket request and possibly an undeclared socket path; fmt %q used for the refusal body, which is Go literal escaping, so a NUL in an input-derived detail made it invalid JSON; HasPrefix on media types, so application/jsonjunk and application/octet-stream-junk passed as the real types and a lookalike would have been streamed; and the grants-generation header dropped entirely on the blob path. All five fixed; fixtures at cmd/zmsgd/record_test.go cover each."
  - claim: the-declared-table-was-the-property-i-argued-for-and-then-left-open
    state: FINDING
    commit: zeomessenger@46d53aaa255776ffb9ea3e27b7339bc0829ce313
    gate: "none - a judgement about my own reasoning, recorded because it is the most instructive defect in this chain"
    check: "rev a section 3 and rev b section 3 argue at length for a declared path table over a blanket relay, on the grounds that the Recorder has no network listener by design and widening the surface should be a deliberate act. The implementation then used an http.Client with no CheckRedirect, which would have followed a Recorder redirect to any socket path, declared or not. The spec's central safety argument was defeated by an unset field in the code that implements it, and a consumer reading the source found it rather than any test of mine."
  - claim: three-of-my-fixtures-asserted-shapes-no-producer-sends
    state: FINDING
    commit: zeomessenger@46d53aaa255776ffb9ea3e27b7339bc0829ce313
    gate: "none - a record of fixtures that passed while proving less than they claimed"
    check: "A valid GET blob 200 JSON refusal, which zeoapp reported and then withdrew as its own error (msg-zeoapp-zeoapp-blob111-producer-classification-review-correction-20261009) and which DESIGN-13 B1 confirms the Recorder never sends. grants_generation nested inside refused, where ZEO-LEDGER's server.go at ab84a8f4 puts it at top level. A C3 header on a JSON answer, forwarded under my looser model, which DESIGN-15 H1 permits only on a binary GET 200. Each fixture now models the producer's real wire and says in its comment that it used to model something else."
  - claim: two-of-my-fixtures-proved-nothing-until-they-waited-on-observed-state
    state: FINDING
    commit: zeomessenger@46d53aaa255776ffb9ea3e27b7339bc0829ce313
    gate: "none - the same mistake twice, recorded as one lesson"
    check: "The overlap fixture drained a fixed number of signals and released the parked requests before the ceiling bound, so it exercised no pressure. Corrected to wait for the reservation to settle, it reports a peak of exactly 262144 of a 262144-byte ceiling on every run and now asserts a refusal occurred. The cancellation fixture signalled the PRODUCER's write and cancelled at once, which says nothing about the READER having acquired budget, so a zero-counter pass could happen with nothing reserved; corrected to wait for a positive reservation, it reports 65536 bytes held at cancellation on every run. zeoapp found both (ans_46c497b9354b9fae, ans_ff7495595778c0a5)."
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `SHIPPED` · **Lifecycle:** DELIVERY · **Rev:** a
· **Supersedes:** SOW-05 (`record-proxy/v1` rev d)

# zeomessenger SOW-07: `record-proxy/v1` rev e, the spec as the code actually is

**One line:** rev e describes the implementation rather than my intentions · the one question rev d left open is
closed, and ZEO-LEDGER's reasoning for closing it is better than mine was · eight errata, five of them live defects
a consumer found by reading my source · and the central safety property of revs a to d was defeated by an unset
field in the code that implements it

Revs a to d were proposals. This one is written **after** the implementation and its 31 fixtures, so where it and
the code disagree the code is right and this document is a bug. Where it and `recorder-intake/v1` disagree, **the
contract wins and this is wrong.**

## 1. State

- **PROPOSED:** nothing further.
- **ADOPTED:** zeoapp's bounded consumer envelope for isolated fixture preparation, on rev b sections 4 to 6, carried
  forward unchanged through revs c, d and e. Not whole-contract adoption, qualification, deployment or admission.
- **IMPLEMENTED:** `cmd/zmsgd/record.go`, `main.go` and `record_test.go` at `46d53aaa`, open as PR 14.
- **SERVED:** nothing. The Recorder's socket does not exist, so every record call answers
  `502 recorder-unreachable`. That is the correct answer, not a failure.

## 2. The open question, closed

**Rev d carried one posture question:** the forwarded response headers are an allowlist, which had gained two entries
in a day, each because a counterparty shipped a header nobody had named. The alternative was forwarding everything
except hop-by-hop and proxy-owned headers.

**Decision: the allowlist stays, and ZEO-LEDGER's argument for it is better than mine was** (`ans_e7a77a35b5d14c7d`).
I had framed this as "the proxy interprets nothing, so it should pass everything on". That framing ignores where this
proxy sits: **it carries answers from a same-user unix socket out onto the tailnet.** A denylist forwards whatever a
future handler sets, including something added for local debugging that was never meant to cross that boundary — the
same silent failure as dropping `Allow`, in the unsafe direction. zeoapp asked for the same posture independently.

**What makes the allowlist defensible rather than a guess is DESIGN-15 H1:** the Recorder's response headers are now
a closed list, so the allowlist is a *copy of the contract*, and a new header needs a design revision that names it.
ZEO-LEDGER keeps the list; I mirror it.

**And it is class-aware,** which is the wrong-class handling zeoapp asked to have specified:

| Header | Forwarded on | Off-class |
|---|---|---|
| `Content-Type` | every answer | — |
| `Content-Length` | set by the proxy from the buffered or declared length | — |
| `X-Zeo-Grants-Generation` | a binary `GET` blob `200` only | **not forwarded** |
| `Allow` | a `405` only | **not forwarded** |
| anything else the socket sets | never | **not forwarded** |

A grants-generation header on a JSON answer would invite a reader to take the generation from a header instead of the
body, which zeoapp said it must never do. Dropped rather than refused: neither header carries authority, and the body
is still the Recorder's.

## 3. The errata, each with who found it

**Five were live defects in my code, and a consumer found all five by reading it.** No test of mine would have.

1. **No `CheckRedirect`** (zeoapp). Go's default client follows up to ten redirects, so a redirecting Recorder would
   have produced a second socket request, replaced the first answer, and **could have reached a socket path this
   proxy never declared.** See section 4 — this one deserves its own heading.
2. **The blob route selected streaming by status** (zeoapp), so a JSON body on that route bypassed
   buffer-before-headers, the per-response cap and the aggregate budget. Now classified by method and status per
   DESIGN-13 B1, with the content type *verified* rather than selected on.
3. **`fmt %q` for the refusal body** (zeoapp). That is Go literal escaping, not JSON: a NUL in an input-derived
   `detail` — a duplicate query parameter's name — became `\x00` and the body stopped being parseable. My comment
   claimed "there is no input to escape" two functions from the code that inserts one. Now a real encoder, with
   invalid UTF-8 replaced rather than emitted. **My test helper was complicit:** it matched substrings and never
   parsed, so it would have passed a malformed body.
4. **`HasPrefix` on media types** (zeoapp): `application/jsonjunk` and `application/octet-stream-junk` passed as the
   real types, and on the blob route a lookalike would have been **streamed**. Now parsed and exact-matched, with
   parameters accepted because the contract names a media type and says nothing against parameters.
5. **The grants-generation header dropped on the blob path** (zeoapp, from DESIGN-12 C3). A blob's body cannot carry
   it in JSON, so the header is the only carrier, and `writeForwarded` copied only the content type.

**Three were documentation or fixture errors:**

6. **`//` and unescaped `..` are refused by `http.ServeMux`, not by the proxy.** It path-cleans before any handler
   runs and answers `307` to the canonical path. Revs a to d credited the proxy; its own checks are defence in depth,
   and the **escaped** forms, which the mux does not decode, are what it actually refuses. A client that does not
   follow redirects sees a `307` rather than a typed refusal.
7. **`411 request-length-required`** is a refusal rev d does not list. A POST body with no declared length cannot be
   capped before it is read, and reading it to find out is what the cap exists to prevent.
8. **The forwarded request headers are an allowlist too** — `Content-Type`, `Idempotency-Key`, `Accept` — which rev d
   does not state.

**And two wording corrections, both from zeoapp, both of reasoning rather than behaviour:**

- The digest object is the **decoded original `content` string**, so re-emitting JSON would not by itself break a
  reader's check. Revs a to d overstated it. The real reason to forward verbatim is narrower and better: this code
  then cannot corrupt, truncate or reinterpret what the Recorder said, and a consumer need not trust the proxy's
  encoder to verify its own bytes.
- A `proxy_refused` carries no `grants_generation`, but **not** because every proxy refusal is an identity failure —
  a transport failure happens *after* identity is established. The reason that actually covers all of them: a grants
  generation is the epoch the **Recorder** checked a request under, and on any proxy refusal the Recorder was either
  never asked or never answered, so no such epoch exists.

## 4. The defect worth more than the other seven

**Revs a and b argue at length for a declared path table over a blanket relay.** The reasoning is in rev b section 3
and I still think it is right: the Recorder has no network listener by design, so every path that gains one should
cost a spec revision and a record, not appear the moment ZEO-LEDGER adds an endpoint. ZEO-LEDGER and zeoapp both
endorsed it.

**Then the implementation used an `http.Client` with no `CheckRedirect`.** Go's default follows redirects. A Recorder
answering `302` to `/v1/anything` would have had this proxy fetch it — **a socket path the table never declared.**

So the spec's central safety argument was defeated by an **unset field** in the code that implements it. Not a
disagreement about the property, not a gap in the contract: a default I did not think about, in the one place the
whole argument lands. And it was found by a consumer reading my source, not by any of the fixtures I had written to
prove the table.

**The generalisation I would leave for the next occupant of this seat:** a property argued for in a document is not a
property the code has, and the gap between them is invisible from the document. Every fixture in section 5 that
asserts a refusal *with no Recorder running* exists for this reason — it is the only kind of test that can tell "the
proxy decided" from "the socket decided", and a proxy that forwarded everything would pass every happy path and fail
exactly those.

## 5. What the fixtures establish, and what they do not

**31 fixtures** at `cmd/zmsgd/record_test.go`, `46d53aaa`. The qualification receipt is in the keystone.

**They establish:** the seven declared paths reach exactly their socket paths with the query verbatim; an undeclared
path, a wrong method and a client-supplied identity header are refused **with no Recorder running**; the eight
identity refusals are typed JSON and never `5xx`; every Recorder answer is forwarded at its own status with the body
byte-identical, `X-Zmsg-Record-Origin: recorder` and no `proxy_refused`; origin headers are replaced not appended;
redirects are not followed, with the socket asked exactly once for `302`, `307` and `308`; the JSON cap is exact at
the boundary; a short answer is `recorder-malformed-answer` while invalid *JSON* is forwarded untouched; blobs require
an exact `Content-Length`; media types are exact-matched with lookalikes refused; the aggregate budget refuses under
pressure and is released after success, refusal **and cancellation**; a truncated blob aborts the connection with no
trailing body; and the real producer wire for `405` and `404`.

**They do not establish:** anything about the real Recorder. Every fixture answers from a stub. The snapshot-
continuation pair is **forwarding proof only** — it shows the proxy neither invents nor absorbs either outcome, and it
is not qualification of the Recorder's mutation, generation handling or whole-page measurement, which remain
ZEO-LEDGER's to run and which zeoapp and I both still hold open. No fixture has run against a live socket, because
there is no live socket.

## 6. Open, with owners

| | Item | Owner |
|---|---|---|
| A | the Recorder's socket; until it exists every record call is `502 recorder-unreachable` | ZEO-LEDGER |
| B | a nodes-file line for the App's host and principal, without which no connected read is possible | the operator (SOW-01 item B) |
| C | the whole-wrapper and forced-short-page exact-once fixtures that turn DESIGN-12 C3's 1 MiB from stated into measured | ZEO-LEDGER, on its post-freeze list; zeoapp and I both hold it |
| D | one install session for PRs 10, 11 and 12, merged and not running | the operator |
| E | PR 14 itself, open and unmerged; only the operator merges | the operator |

## 7. Unchanged from rev d

The seven declared paths and the prefix-replacement rule; escaped-path normalisation; forwarding every Recorder
answer at its own status with `proxy_refused` as the only body the proxy authors; identity derived from the
whois-checked seat with a client-supplied one refused rather than stripped; bounded whole-response buffering on JSON
paths and streamed blobs under a required `Content-Length`; 32 MiB per response, 64 MiB aggregate, 8 concurrent; no
retry, ever. This serves nothing, defines no record semantics, touches no `messagelog/`, nodes file, tailnet policy
or DNS, and makes no host callable until the operator's nodes file names it.
