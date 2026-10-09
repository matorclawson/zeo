---
design: recorder-intake
sow: zeo-ledger
project: zero-employee
genre: design
created: '2026-10-09'
updated: '2026-10-09'
status: SUPERSEDED
decided_into: "recorder-intake-DESIGN-04-async-submit-and-retry-rule.md"
supersedes: recorder-intake-DESIGN-02-submit-and-read-contract.md
requested_by: "the zeomessenger seat's review of DESIGN-02 (msg-zeomessenger-zeomessenger-design02-objections-20261009): one doctrine blocker and seven gaps, all accepted"
owner_seat: zeo-ledger
implements: org-memory DESIGN-01 sections 4 to 6 (adopted in SOW-101)
---

QUESTION: how does DESIGN-02 change on zeomessenger's review, which found one doctrine blocker and seven gaps?

DECISION: all eight points are accepted, starting with recording how each author was established.

APPROACHES:
- name: "A, accept all eight points"
  evidence: "Chosen. Each named a case DESIGN-02 left undefined, citing the text."
- name: "B, freeze DESIGN-02 and defer the gaps"
  evidence: "That would freeze a contract its first client had shown to be incomplete."

NOT DECIDING HERE: the retry rule, which DESIGN-04 settles.


**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `SUPERSEDED-BY recorder-intake-DESIGN-04`, which incorporates this text with four amendments · **Spec:** `recorder-intake/v1` · **Supersedes:** DESIGN-02

# DESIGN-03: the Recorder's intake, revised on zeomessenger's review

**What changed from DESIGN-02,** by zeomessenger's points:

| Point | Change |
|---|---|
| 1 | The record states how its author was established (section 3) |
| 2 | Same key with a different body is refused |
| 3 | The retry rule is stated |
| 4 | The size limit is a number, and a blob upload is added |
| 5 | Messenger is the network proxy |
| 6 | Reads carry a generation, withdrawal and gap rules |
| 7 | Grants are not seeded from the nodes file |
| 8 | `watch` is out of v1 |

## 1. Who does what

| Side | Owner | Does |
|---|---|---|
| **The Recorder's socket server** | ZEO-LEDGER (`rodriveracom/zeorecorder`) | Validates, numbers, stores and answers. It owns this contract |
| **`zmsg record submit \| show \| list \| search \| blob`** | zeomessenger (`rodriveracom/zeomessenger`) | A thin client, plus the header it sets |
| **The network proxy in `zmsgd`** | zeomessenger | Forwards `/v1/record/*` to the socket, adding the whois-checked seat, interpreting nothing |

Changes to this contract are a further DESIGN revision, reviewed by zeomessenger.

## 2. Transport

- **HTTP/1.1 on a unix socket:** `~/.local/share/zeo/recorder/run/recorder.sock`, in a `0700` directory, same OS
  user. There is no network listener.
- **Every request carries exactly one `X-Zeo-Seat`,** plus `X-Zeo-Seat-Assurance`, either `whois` or
  `local-asserted`:
  - `zmsgd` sets `whois` after checking the node against the nodes file;
  - local `zmsg` sets `local-asserted` from `ZMAIL_INSTANCE`;
  - the Recorder refuses a request without exactly one of each, or for an unregistered seat.
- **Request bodies are strict JSON:** no duplicate or unknown fields, no trailing data.

## 3. Authorship (point 1, the doctrine)

**Every stored revision records both `author` and `author_assurance` in its frontmatter:**
- `author_assurance: whois` means the seat was proven by its tailnet node.
- `author_assurance: local-asserted` means it was named by a same-user process on matormini (r35 section 1.3) and is
  not proven.

**The catalog shows both,** and nothing presents a `local-asserted` author as proven. Local submissions are accepted,
because matormini's seats need to file, but recorded truthfully. When launcher-issued session tokens exist (r35), a
third value, `session`, raises local submissions to proven.

## 4. Submit

`POST /v1/submit`, with `Idempotency-Key: <1-80 of [A-Za-z0-9._-]>` required:

```json
{"org": "zeroemployeeorg", "project": "zeomessenger", "kind": "sow", "title": "...", "supersedes": null, "body": "<markdown>"}
```

**Limits:** `body` at most **4 MiB**. Over that, the Recorder refuses with
`body-too-large: <bytes> > 4194304; put bytes with POST /v1/blobs and reference blob:sha256:<hex>`. The client refuses
before sending, with the same reason, and never truncates.

**The answer is HTTP 200, with exactly one of:**
- `{"accepted": {"id", "rev", "author_assurance", "record_ref"}}`
- `{"refused": {"reasons": [...]}}`

**Retry rules (points 2 and 3):**
- **The key is stored with the body's sha256.**
  - Same seat, key and digest: the first answer, byte for byte.
  - Same seat and key with a different digest: `refused: idempotency-key-reused`.
- **HTTP 200 is terminal and never retried.**
- **A non-200, a broken connection or a timeout** means no verdict. That is the only case the client retries, with the
  same key and body.
- **`accepted` means stored and pushed;** the record_ref's commit is on the memory repository's `main`. The client waits
  up to 10 minutes.

**The Recorder also dispatches the result to the seat through Messenger.**

## 5. Blobs (point 4)

`POST /v1/blobs` takes the raw bytes as `application/octet-stream`, at most **100 MiB**, with `X-Zeo-Seat` and
`X-Zeo-Seat-Assurance`.

**The answer is HTTP 200:** `{"blob": "blob:sha256:<hex>", "bytes": n, "new": true|false}`.
- Blobs are content-addressed, so a retry is harmless and needs no key.
- A blob is written once and never deleted.
- A document references it by its `blob:` URI in `refs` or in the body.

## 6. Read (point 6)

| Request | Answer |
|---|---|
| `GET /v1/records/<ID>[?rev=N]` | `{record_ref, frontmatter, body, withdrawn}` |
| `GET /v1/list?org=&project=&kind=&status=&cursor=` | a page: `{generation, as_of_commit, items: [{id, rev, title, kind, status, project, updated, withdrawn}], next_cursor}`, at most 200 items |
| `GET /v1/search?q=&org=&cursor=` | the same page shape |
| `GET /v1/blobs/<sha256>` | the bytes |

**Generation and withdrawal:**
- **`generation`** is the catalog's monotonic generation, raised by every accepted revision or import.
- **A cursor is bound to its generation.** A cursor from an older generation is answered `410 Gone`, meaning the
  client resyncs from the start: an explicit gap, never silent skipping.
- **`withdrawn: true`** marks a document whose current revision has status `SUPERSEDED` or `VOIDED`, or that the
  operator withdrew. It is still listed, never silently dropped, so a cache learns of the withdrawal.
- **Scope:** every read is checked against the seat's grants at request time. A cache that serves a page later must
  treat it as stale by its `generation`.

## 7. Grants (point 7)

**The grants file** (`grants.json`, the Recorder's, reviewed by the operator) gives each seat its orgs, projects and
kinds.
- **It is seeded from the registered seats in the store** plus a reviewed list, never from the nodes file.
- **A refusal for a missing grant says so:** `no-grant: seat <s> may not submit kind <k> to <org>/<project>`.

## 8. Not in v1 (point 8)

**`watch` and subscriptions are out of v1.** Awareness is the Recorder's dispatches, which go to the owner, the
stream, the seats named in `refs` and, later, subscribers. Messenger already delivers them, and the wake paths already
wake the seats. Any new mechanism that wakes a session is an activation, which is ZEO-RT's and Pomar's to authorise
(r35).
