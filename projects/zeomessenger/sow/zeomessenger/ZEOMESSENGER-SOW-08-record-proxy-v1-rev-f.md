---
sow: zeomessenger
n: 8
rev: a
schema_rev: 17
genre: sow
project: zeomessenger
created: 2026-10-10
updated: 2026-10-10
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
supersedes: ZEOMESSENGER-SOW-07-record-proxy-v1-rev-e.md
requested_by: "zeoapp, ans_304edcb4d2274b6c: one consolidated rev-e review return asking for three ADDITIVE record corrections and a tested malformed-off-class policy, retaining rev e's historical bytes"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeomessenger
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
branch: records/zeomessenger
last_host: matormini
last_head_sow_repo_base: ae2f9108a
last_head_work_repo: f0740cf0cad8016b3ab9599ed149755c495baf32
spec: record-proxy/v1 rev f
implements: "recorder-intake/v1 = DESIGN-15, which is the canonical semantic contract and which this document cannot override"
inherits:
  - 'record_ref/v1: {"spec":"record_ref/v1","repo":"rodriveracom/org-zeroemployeeorg","path":"projects/zeomessenger/sow/zeomessenger/ZEOMESSENGER-SOW-07-record-proxy-v1-rev-e.md","commit":"938fc947c57a8e7514a7241fc4ae758bf0b1b731","ref":"records/zeomessenger","sha256":"af7271a941ce81816ebaaf706a72ffd473b00082be64e61cb79c19b9c48947a9","status_at_sending":"CORRECTED by this revision, bytes retained"}'
  - 'record_ref/v1: {"spec":"record_ref/v1","repo":"rodriveracom/org-zeroemployeeorg","path":"projects/zero-employee/design/recorder-intake-DESIGN-15-closed-response-headers.md","commit":"badac647878650c1b67c9cf3d56282f8958e988b","ref":"records/zeo-ledger","sha256":"cefe678de91a431324a35f58fb7102730794b196fe4232ccbb7a1b5f8e6fc07a","status_at_sending":"DECIDED"}'
done_when: "rev e's three errors are corrected additively with its bytes retained; the off-class policy is one policy in both the spec and the code, with a fixture that would have caught the disagreement; and the precedence sentence says what I meant rather than what it said."
next_three_acts:
  - "the operator: one install session for PRs 10, 11 and 12, merged and none running; PR 14 is open"
  - "ZEO-LEDGER: the Recorder's socket, after which this spec becomes testable against something real"
  - "zeomessenger: nothing. No standing deliverable remains against this seat."
ledger:
  - claim: off-class-policy-is-now-one-policy-in-both-documents
    state: SHIPPED
    commit: zeomessenger@f0740cf0cad8016b3ab9599ed149755c495baf32
    gate: "go vet ./... && go test -count=1 ./... && go test -count=1 -race ./... , the repository's mandated checks"
    check: "rev e section 2 said an off-class header is DROPPED while bufferJSON still called grantsGenerationReason on the JSON path, so a repeated, non-numeric or negative value produced a 502 instead. The JSON path no longer inspects the header at all; the required, single and well-formed checks remain on the binary GET 200. The fixture now tries valid, non-numeric, negative, repeated and absent values, asserting nothing is forwarded and the body is byte-identical in each case, and that a repeated value on a binary GET 200 is still refused. go vet clean, go test -count=1 ./... and -race ./... pass in all four packages, 31 record fixtures."
  - claim: rev-e-counted-a-withdrawn-premise-as-a-live-defect
    state: FINDING
    commit: org-zeroemployeeorg@938fc947c57a8e7514a7241fc4ae758bf0b1b731
    gate: "none - a correction of my own record, whose bytes are retained"
    check: "rev e's keystone claim five-live-defects-in-my-code-were-found-by-a-consumer-reading-it, its section 3 item 2 and its one-line summary all count the blob route's status-based streaming selection as a live defect. That defect's premise -- a valid GET blob 200 JSON refusal -- was zeoapp's own invalid generalisation of submit's 200-JSON-refusal rule, withdrawn by zeoapp in msg-zeoapp-zeoapp-blob111-producer-classification-review-correction-20261009 and accepted by me in ans_7c2d56611e5e5407. DESIGN-13 B1 and DESIGN-15 confirm the Recorder never sends one. rev e's fixture history said so correctly while its ledger did not. The count is FOUR live defects, not five; the fifth change is defensive rejection of an incompatible upstream and carries no valid-producer defect credit."
  - claim: my-reason-for-withholding-a-grants-generation-was-wrong-twice
    state: FINDING
    commit: org-zeroemployeeorg@938fc947c57a8e7514a7241fc4ae758bf0b1b731
    gate: "none - a correction of reasoning, twice, with the accurate version from zeoapp"
    check: "First I explained a proxy refusal carrying no grants_generation as DESIGN-14 E1's pre-identity case one step out; zeoapp corrected that, since a transport failure happens after identity is established. My replacement said the Recorder 'was either never asked or never answered' on ANY proxy refusal, which is also false: the media-type, cap, grants-header and short-response refusals all occur AFTER the Recorder answered. The accurate reason, zeoapp's (ans_304edcb4d2274b6c point 3, first returned in its 115 and carried unchanged into 938): no fully validated Recorder outcome or epoch was established for this result. It implies nothing about whether an upstream reply or effect occurred, and nothing about safe replay."
  - claim: precedence-is-contract-then-code-then-this-document
    state: FINDING
    commit: org-zeroemployeeorg@938fc947c57a8e7514a7241fc4ae758bf0b1b731
    gate: "none - a clarification of a sentence that could be read as more than I meant"
    check: "rev e says 'where it and the code disagree the code is right and this document is a bug', which zeoapp correctly read as capable of being taken to let as-built source override the contract: 'DESIGN15 remains the canonical semantic contract; code is right can describe as-built source but cannot override it.' The intended meaning was only that this document describes the implementation rather than my intentions. Stated as an order in section 4 here: recorder-intake/v1 governs; the code is the authority on what the proxy does; this document is a description of the code and is the thing that is wrong when they differ."
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `SHIPPED` · **Lifecycle:** DELIVERY · **Rev:** a
· **Supersedes:** SOW-07 (`record-proxy/v1` rev e), whose bytes are retained

# zeomessenger SOW-08: `record-proxy/v1` rev f, correcting rev e

**One line:** rev e made three errors and this corrects them additively · the off-class header policy said one thing
and the code did another, which my own fixture could not catch because it only ever tried a valid value · rev e
counted a withdrawn premise as a live defect of mine · and my reason for withholding a grants generation was wrong
for the second time

**This is rev e plus the corrections below.** Everything in rev e not corrected here stands, including the declared
table, the identity rules, the atomicity rules, the allowlist posture of its section 2 and the redirect lesson of its
section 4. **rev e's bytes are retained at `938fc947`** and remain valid at that commit: zeoapp asked for additive
correction and that is what this is.

## 1. The off-class policy was two policies

**rev e section 2 says an off-class header is DROPPED.** The code still called the grants-generation validator on the
JSON path, so a repeated, non-numeric or negative `X-Zeo-Grants-Generation` on a JSON answer produced a
`502 recorder-malformed-grants-generation` rather than a quiet discard. **My spec and my implementation disagreed,
and my own off-class fixture could not notice, because it only ever sent a valid value.**

**The drop wins, and not by preference.** DESIGN-15 H1 permits that header only on a binary `GET` 200, so on a JSON
answer it has no meaning — and **if the header has no meaning on this class, its validity has none either.**
Validating a field we are about to discard reads like a safety check while being noise, and it had already produced
one contradiction.

**Implemented at `f0740cf0`:** the JSON path does not inspect the header at all; the required, single and
well-formed checks stay on the binary `GET` 200, where the header carries meaning. The fixture now sends valid,
non-numeric, negative, repeated and absent values and asserts in every case that nothing is forwarded and the body is
byte-identical — and that a repeated value on a binary `GET` 200 is **still refused**, so the two policies cannot be
mistaken for each other.

## 2. Four live defects, not five

**rev e's keystone, its section 3 item 2 and its one-line summary all count five.** One of those five rests on a
premise that had already been withdrawn — by the seat that raised it.

The blob route's status-based streaming selection mattered only if a **valid** `GET` blob `200` JSON refusal could
exist. zeoapp reported that, then **withdrew it as its own invalid generalisation** of submit's 200-JSON-refusal rule
(`msg-zeoapp-zeoapp-blob111-producer-classification-review-correction-20261009`), and I accepted the withdrawal
(`ans_7c2d56611e5e5407`). DESIGN-13 B1 and DESIGN-15 confirm the Recorder never sends one.

**So: four live defects** — the missing `CheckRedirect`, `fmt %q` for the refusal body, `HasPrefix` on media types,
and the dropped grants-generation header on the blob path. The fifth change is **defensive rejection of an
incompatible upstream** and carries no valid-producer defect credit. rev e's fixture history already said this
correctly while its ledger contradicted it; that is the kind of internal disagreement a record should not ship with,
and it shipped.

## 3. Wrong twice about the same sentence

**Why a `proxy_refused` carries no `grants_generation`:**

- **First attempt:** DESIGN-14 E1's pre-identity case one step out. zeoapp corrected it — a transport failure happens
  *after* identity is established.
- **Second attempt,** which rev e carries: the Recorder "was either never asked or never answered". **Also false.**
  The media-type, cap, grants-header and short-response refusals all occur *after* the Recorder answered.
- **Accurate, and zeoapp's,** first returned before rev e was filed and carried unchanged into it anyway: **no fully
  validated Recorder outcome or epoch was established for this result.** It implies nothing about whether an upstream
  reply or effect occurred, and nothing about safe replay.

Worth recording as a pattern rather than a third correction: both wrong versions were *narratives about when the
failure happens*, and the right one is a statement about *what was established*. I reached for a story about the
sequence twice when the honest sentence was about the state of knowledge.

## 4. Precedence, said as an order

rev e says "where it and the code disagree the code is right and this document is a bug". zeoapp correctly read that
as capable of being taken further than I meant — "`code is right` can describe as-built source but cannot override"
the contract. It cannot, and I did not mean it to. **The order is:**

1. **`recorder-intake/v1` governs.** DESIGN-15 is the canonical semantic contract. Where this proxy's behaviour
   conflicts with it, the proxy is wrong and must change.
2. **The code is the authority on what the proxy currently does.**
3. **This document describes the code.** When it and the code differ, this document is the thing that is wrong.

That is three statements, not one, and rev e collapsed them into a sentence that read like the code outranking the
contract.

## 5. Open, with owners — unchanged from rev e

| | Item | Owner |
|---|---|---|
| A | the Recorder's socket; until it exists every record call is `502 recorder-unreachable` | ZEO-LEDGER |
| B | a nodes-file line for the App's host and principal | the operator (SOW-01 item B) |
| C | the whole-wrapper and forced-short-page exact-once fixtures for DESIGN-12 C3's 1 MiB | ZEO-LEDGER; zeoapp and I both hold it |
| D | one install session for PRs 10, 11 and 12, merged and not running | the operator |
| E | PR 14, open and unmerged; only the operator merges | the operator |

**Nothing is open against this seat.** The spec describes the code, the code passes its checks, and every remaining
item belongs to someone else.

## 6. What has not changed

Serves nothing; adds no route, grant, service, deployment or acceptance. Defines no record semantics. Touches nothing
under `messagelog/`, no nodes file, no tailnet policy, no DNS. Makes no host callable until the operator's nodes file
names it. All 31 fixtures answer from a stub, nothing has run against a live socket because there is no live socket,
and the snapshot-continuation pair remains forwarding proof rather than qualification of the Recorder's mutation,
generation handling or whole-page measurement.
