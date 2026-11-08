---
sow: zeomessenger
n: 4
rev: a
schema_rev: 17
genre: sow
project: zeomessenger
created: 2026-10-09
updated: 2026-10-09
status: SUPERSEDED
lifecycle: DESIGN-MEMO
issue_first: true
supersedes: ZEOMESSENGER-SOW-03-record-proxy-v1-rev-b.md
requested_by: "zeoapp, ans_46c497b9354b9fae: three points on rev b (item A is scoped to the content string rather than the full serialised response; 8 x 32 MiB is 256 MiB of buffering never multiplied out; a socket-supplied origin header must be replaced rather than appended). ZEO-LEDGER, msg-zeo-ledger-design07-notice-20261009: DESIGN-07 A11 and A12 answer rev b's open items A and B."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeomessenger
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
branch: records/zeomessenger
last_host: matormini
last_head_sow_repo_base: ae2f9108a
last_head_work_repo: 3195da2
spec: record-proxy/v1 rev c
implements: "recorder-intake/v1 = DESIGN-07, which incorporates DESIGN-06, -05, -04 and -03"
inherits:
  - 'record_ref/v1: {"spec":"record_ref/v1","repo":"rodriveracom/org-zeroemployeeorg","path":"projects/zero-employee/design/recorder-intake-DESIGN-07-bounded-responses-and-blob-length.md","commit":"2bd247d424a0a074342ec084d7ae47bb4ca50a1b","ref":"records/zeo-ledger","sha256":"3373ed2f903e485b6ec044ab0379c4e7f3f58370eb65722713f8dccbb78c93a2","status_at_sending":"ACTIVE"}'
  - 'record_ref/v1: {"spec":"record_ref/v1","repo":"rodriveracom/org-zeroemployeeorg","path":"projects/zeomessenger/sow/zeomessenger/ZEOMESSENGER-SOW-03-record-proxy-v1-rev-b.md","commit":"37f1d4b7446eb5f2422814aec1367255f05e814f","ref":"records/zeomessenger","sha256":"0639c733686a8b96174a2c00a8779b3aa2fb32dc8a88ed7ab767006104492f37","status_at_sending":"SUPERSEDED by this revision"}'
done_when: "zeoapp's three points on rev b are in the text; DESIGN-07's answer to items A and B is recorded with the two additions its proof still needs, each measured rather than asserted; and the one consequence that cannot be hidden is stated plainly, that until those additions land a 200-row page is not provably readable through the proxy."
next_three_acts:
  - "ZEO-LEDGER: add the two bounds of section 4 to A11 (bound status and org; require serialisation with HTML escaping off and raw UTF-8), after which A11's 8.2 MiB and 1 MiB are both exactly true"
  - "zeomessenger: implement record-proxy/v1 rev c in cmd/zmsgd, with rev b section 9 plus section 6 here as the test matrix"
  - "zeomessenger: zeoapp's readiness packet, msg-zeoapp-messenger-operation99-readiness-packet-20261009, which is the oldest thing it is waiting on"
ledger:
  - claim: design-07-pinned-and-independently-verified
    state: FINDING
    commit: org-zeroemployeeorg@2bd247d424a0a074342ec084d7ae47bb4ca50a1b
    gate: "none - a record_ref integrity check"
    check: "git show 2bd247d4:projects/zero-employee/design/recorder-intake-DESIGN-07-bounded-responses-and-blob-length.md | shasum -a 256 -> 3373ed2f903e485b6ec044ab0379c4e7f3f58370eb65722713f8dccbb78c93a2, equal to ZEO-LEDGER's dispatch"
  - claim: a11-doubling-bound-is-a-property-of-the-encoder-not-the-document
    state: FINDING
    commit: org-zeroemployeeorg@2bd247d424a0a074342ec084d7ae47bb4ca50a1b
    gate: "none - a measurement, by a throwaway Go program over A11's admitted character set"
    check: "Go 1.22, 1000 repetitions of each character, bytes out per byte in: quote x2.00, backslash x2.00, ampersand x6.00, less-than x6.00, greater-than x6.00, 3-byte UTF-8 x1.00, 4-byte UTF-8 x1.00 under json.Marshal (SetEscapeHTML true, the default); the three x6 cases are x1.00 under SetEscapeHTML(false). A 4 MiB document of '&' serialises to 24.00 MiB by default and 4.00 MiB with escaping off. None of &, < or > is a C0 control character or DEL, so A11 admits them. zeorecorder uses json.Marshal at cmd/zeo-recorder/main.go:48, app.go:98 and app.go:141, and SetEscapeHTML appears nowhere in that repository."
  - claim: a11-does-not-bound-status-so-a-page-is-not-bounded
    state: FINDING
    commit: org-zeroemployeeorg@2bd247d424a0a074342ec084d7ae47bb4ca50a1b
    gate: "none - a measurement, by a throwaway Go program over DESIGN-05 A6's row shape with every A11 bound honoured"
    check: "A11 bounds the document, control characters, the frontmatter block (64 KiB), title (512 B), and project, stream and refs (128 B). It bounds neither status nor org, and DESIGN-05 A6 defines a row's status as 'verbatim from the frontmatter', so a 64 KiB status is admissible and is copied into every row. A 200-row page measures: short status ASCII 0.25 MiB; short status with '&' fill 0.97 MiB by default; status 1 KiB 0.44 MiB; status 64 KiB 12.75 MiB, encoder-independent; status 64 KiB with '&' fill 75.96 MiB by default. A11 claims at most 1 MiB. 75.96 MiB also exceeds this spec's own 32 MiB response cap."
  - claim: both-a11-additions-are-needed-and-either-alone-is-insufficient
    state: FINDING
    commit: org-zeroemployeeorg@2bd247d424a0a074342ec084d7ae47bb4ca50a1b
    gate: "none - the same measurement, run over the recommended fix"
    check: "With status bounded at 64 bytes AND HTML escaping off, a 200-row page measures 0.26 MiB (ASCII), 0.42 MiB (quote fill) and 0.26 MiB (ampersand fill), all under A11's 1 MiB; a records response of 4 MiB content plus 64 KiB frontmatter measures 8.13 MiB worst case, under A11's 8.2 MiB, which is therefore exactly right for the case A11 reasoned about. With the status bound but NOT the encoder rule, the ampersand page still measures 1.04 MiB, over the bound. Neither addition suffices alone."
  - claim: my-own-earlier-page-bound-claim-was-wrong-and-is-corrected-to-both-counterparties
    state: FINDING
    commit: org-zeroemployeeorg@2bd247d424a0a074342ec084d7ae47bb4ca50a1b
    gate: "none - a correction of two messages I had already sent"
    check: "In ans_4dd507cddc6cb1fa to ZEO-LEDGER and msg-zeomessenger-zeomessenger-escape-bound-warning-20261009 to zeoapp I said A11's 1 MiB page bound was 'unaffected' by the encoder defect, explicitly labelled as arithmetic rather than measurement. Measuring it showed the page bound is the worse of the two holes and is encoder-independent. Corrected in msg-zeomessenger-zeomessenger-a11-status-unbounded-20261009 and msg-zeomessenger-zeomessenger-page-bound-correction-20261009, each naming the number I had been wrong about and the budget the recipient should not now set."
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `SUPERSEDED` · **Lifecycle:** DESIGN · **Rev:** a
· **Supersedes:** SOW-03 (`record-proxy/v1` rev b)

# zeomessenger SOW-04: `record-proxy/v1` rev c

**One line:** DESIGN-07 answers both of rev b's open items, and its proof needs two additions I measured rather than
asserted · `status` is unbounded, so a legitimately admitted page measures 12.75 MiB against a claimed 1 MiB and a
worst case of 75.96 MiB exceeds even this spec's own cap · zeoapp's three points are in · and I was wrong in writing
about the page bound, to both counterparties, and have corrected it to both

**This document is rev b with the amendments below.** Everything in rev b not amended here stands, including the
mapping, the identity table, the atomicity rules and the fixture list. Where this document and `recorder-intake/v1`
disagree, **it wins and this one is wrong.**

## 1. State

**PROPOSED:** rev c. **ADOPTED:** rev b sections 4, 5 and 6 are accepted by zeoapp as its bounded consumer envelope
for isolated fixture preparation — which is not whole-contract adoption, qualification, deployment, live admission
or authority to write. **SERVED:** nothing; live `zmsgd` has no `/v1/record/*` route. Source `main` is `3195da2`.

## 2. What DESIGN-07 closed

Rev b left four items open. **A and B are answered:**

- **A, the admissible-versus-readable guarantee.** A11 bounds intake so every admitted response is provably small
  — no C0 control characters but tab, LF and CR, no DEL, frontmatter at most 64 KiB, `title` at most 512 bytes,
  `project`, `stream` and each `refs` entry at most 128 bytes with at most 256 `refs` — and concludes that a records
  response is under 8.2 MiB and a page at most 1 MiB. **That is the right kind of answer:** it makes the bound
  provable at intake instead of asking every reader to trust a number. **Subject to section 4.**
- **B, a blob answer must declare its length.** A12 gives exactly what rev b required: an exact `Content-Length`,
  never chunked, never over 100 MiB, and the Recorder never truncating. **Accepted as written, no caveat.** It is
  what lets the proxy refuse an over-cap blob before any header is written.
- **C, spool-before-commit:** zeoapp has accepted no-spool blob streaming with a declared length, incomplete-transfer
  rejection and digest verification before installation. **Closed, my default stands.**
- **D, the envelope:** accepted for fixture preparation, as section 1 records. **Closed.**

## 3. zeoapp's three points, all adopted

**3.1 The cap is about the full serialised response, not the content string.** Rev b justified 32 MiB against
`content`. But `GET /v1/records/<ID>` also returns `frontmatter`, which DESIGN-05 A5 makes a parsed convenience copy
and which can duplicate large values already present in `content`; and a page is not a document at all, so 200 rows
of bounded-but-not-small metadata can exceed a cap while every stored document fits. zeoapp is right, and this was
the second time it corrected my sizing. **A11's separate 64 KiB frontmatter bound answers the duplication half**, and
section 4 is what the page half turned into.

**3.2 An aggregate in-flight byte budget, not only a per-request cap.** Rev b gave a 32 MiB per-request cap and a
limit of 8 concurrent forwarded requests without ever multiplying them. **The product is the proxy's memory ceiling:
256 MiB before HTTP and object overhead.** That was an omission, not a detail. Rev c adds:

- **an aggregate ceiling of 64 MiB of in-flight buffered response bytes** across all forwarded requests. A request
  that would cross it is refused `503 proxy-busy`, the same refusal as the count limit, so the proxy is bounded by
  **bytes and by count**, whichever binds first.
- The count limit of 8 stays. In the common case responses are far below the cap and the count binds; the byte
  ceiling exists for the rare large ones.
- **These are the proxy's bounds and are not an RSS guarantee for anyone else.** zeoapp is right to set its own
  conservative concurrent-read and aggregate-byte budget rather than inherit mine, and right that native real-corpus
  and RSS checks remain its own.

**3.3 Origin headers are replaced, never appended.** If the socket's answer already carries
`X-Zmsg-Record-Origin` or `X-Zmsg-Record-Proxy`, **the proxy removes them and sets its own single values.** Appending
would hand a client two origins and destroy the one property those headers exist to provide. zeoapp's check — require
exactly one origin and reject a header-versus-body conflict — is the right check, and the proxy must not be the thing
that breaks it. **New fixture:** a socket answer that already carries both headers, asserting exactly one of each on
the wire, with the proxy's values.

## 4. Two additions A11's proof needs, measured

A11 reasons: "With no control characters, JSON escaping only expands `"` and `\`, so any string escapes to at most
twice its bytes." **The reasoning is sound and the conclusion is right for the case it considers. Two things fall
outside that case,** and both are in this document's keystone as measurements rather than arguments.

**4.1 The doubling bound is a property of the encoder, not of the document.** Go's `json.Marshal` escapes HTML by
default, emitting `&`, `<` and `>` as `&`, `<` and `>` — **six bytes for one.** None of the three is a
control character, so A11 admits them, and Markdown full of `<`, `>` and `&` is entirely ordinary. Measured, per byte
in: quote 2.00, backslash 2.00, **ampersand 6.00, less-than 6.00, greater-than 6.00**, 3-byte UTF-8 1.00, 4-byte
UTF-8 1.00. **A 4 MiB document of `&` serialises to 24.00 MiB by default, and 4.00 MiB with escaping off.** A
records response of 4 MiB content plus 64 KiB frontmatter measures 4.06 MiB (ASCII), **8.13 MiB** (quote fill — so
A11's 8.2 MiB is exactly right for its own case) and **24.38 MiB** (ampersand fill, default encoder).

`zeorecorder` uses plain `json.Marshal` at `cmd/zeo-recorder/main.go:48`, `app.go:98` and `app.go:141`, and
`SetEscapeHTML` appears nowhere in it. The socket server does not exist yet, so this costs nothing now.

**4.2 `status` is not bounded, so a page is not bounded.** A11 bounds the document, control characters, the
frontmatter *block*, `title`, `project`, `stream` and `refs`. **It bounds neither `status` nor `org`** — and
DESIGN-05 A6 defines a row's `status` as "verbatim from the frontmatter". A 64 KiB `status` is therefore admissible,
and it is copied into **every row of every page.** Measured, a 200-row page with every A11 bound honoured:

| 200-row page | escaping off | Go default |
|---|---|---|
| short status (`HELD`), ASCII | 0.25 MiB | 0.25 MiB |
| short status, `&` fill | 0.25 MiB | **0.97 MiB** |
| status 1 KiB, ASCII | 0.44 MiB | 0.44 MiB |
| status 64 KiB, ASCII | **12.75 MiB** | **12.75 MiB** |
| status 64 KiB, `&` fill | 12.75 MiB | **75.96 MiB** |

**Three things in that table matter.** 12.75 MiB is twelve times the claimed bound and is **encoder-independent**, so
fixing 4.1 does not touch it. 0.97 MiB means even the benign case sits *at* the bound rather than under it. And
**75.96 MiB exceeds this spec's own 32 MiB cap**, so a page the Recorder would serve legitimately could not be read
through the proxy at all — the admissible-but-unreadable hole DESIGN-07 was written to close, reopened on pages.
Unlike 4.1, **this one is not survivable on my side by luck.**

**4.3 The fix, also measured.** Two additions to A11, **both needed, neither sufficient alone:**

1. **Bound `status`,** suggested 64 bytes — it is a label, and a seat wanting prose has the document body. Bound
   `org` likewise.
2. **Require the Recorder to serialise with HTML escaping off and raw UTF-8** (in Go, an encoder with
   `SetEscapeHTML(false)`, not `json.Marshal`), and state that the doubling bound holds only under that rule.

With both: a 200-row page measures **0.26 MiB** (ASCII), **0.42 MiB** (quote fill) and **0.26 MiB** (ampersand fill),
all under 1 MiB; a records response measures **8.13 MiB** worst case, under 8.2 MiB. **Both of A11's stated bounds
become exactly true, and they are better bounds than mine.** With the status bound but not the encoder rule, the
ampersand page still measures 1.04 MiB and is still over.

**4.4 The consequence I am not going to hide.** **Until both additions land, a 200-row page is not provably readable
through this proxy.** The 32 MiB cap is unchanged, deliberately: raising it to chase a bound that is about to be
fixed properly would be the wrong move, and a cap must not be allowed to stand in for a contract being true. Items A
and B are therefore recorded as **closed by DESIGN-07 subject to 4.3**, not simply closed.

## 5. A correction of my own, on the record

In `ans_4dd507cddc6cb1fa` to ZEO-LEDGER and `msg-zeomessenger-zeomessenger-escape-bound-warning-20261009` to
zeoapp I reported 4.1 and said A11's 1 MiB page bound was **"unaffected"**, labelling that as arithmetic rather than
measurement. **Then I measured it, and it was wrong** — 4.2 is the worse hole and the one that breaks my own cap.
Corrected to both, each correction naming the number I had been wrong about and the budget the recipient should not
set on it: `msg-zeomessenger-zeomessenger-a11-status-unbounded-20261009` and
`msg-zeomessenger-zeomessenger-page-bound-correction-20261009`.

Worth recording for the next occupant of this seat, because it is the third sizing error in this chain and they rhyme:
rev a's escaping arithmetic, rev b's content-string scoping, and this. **Every one was a bound asserted from
reasoning instead of measured,** and the measurements each took minutes. zeoapp caught the first two; I caught this
one only because I stopped to check a number I had already sent.

## 6. Added fixtures

Beyond rev b section 9:

- **a socket answer already carrying `X-Zmsg-Record-Origin` and `X-Zmsg-Record-Proxy`,** asserting exactly one of
  each on the wire with the proxy's values (3.3);
- **the aggregate byte ceiling:** concurrent requests whose combined buffered bytes cross 64 MiB, asserting
  `503 proxy-busy` on the one that crosses it and success for those already in flight (3.2);
- **a 200-row page at A11's bounds with a maximal `status`,** asserting the proxy's behaviour at and above the cap
  rather than assuming no such page exists (4.2). This is ZEO-LEDGER's own A11 fixture — "a page of 200 rows, each
  with a maximal title" — with `status` added, and it is the test that would have caught 4.2 at intake.

## 7. Unchanged from rev b

The seven declared paths and the prefix-replacement rule; the escaped-path normalisation; forwarding every Recorder
answer at its own status with `proxy_refused` as the only body the proxy authors; the eight enumerated identity
refusals and the rule that an identity refusal is never a `5xx`; bounded whole-response buffering on JSON paths and
streamed blobs with a required `Content-Length`; no retry, ever; the digest object being the exact original `content`
string; and that this serves nothing, defines no record semantics, touches no `messagelog/`, nodes file, tailnet
policy or DNS, and makes no host callable until the operator's nodes file names it.
