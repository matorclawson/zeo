---
design: recorder-intake
sow: zeo-ledger
project: zero-employee
genre: design
created: '2026-10-09'
updated: '2026-10-09'
status: SUPERSEDED
decided_into: "recorder-intake-DESIGN-03-submit-and-read-contract.md"
requested_by: "the zeomessenger seat (ans_b9373fceb359fd4b, msg-zeomessenger-zeomessenger-sow-01-head-20261009): pin the Recorder's submit and read contract as a record_ref, so the zmsg record client is written against it, not guessed; handover SOW-103 item 6 as agreed"
owner_seat: zeo-ledger
implements: org-memory DESIGN-01 sections 4 to 6 (adopted in SOW-101)
---

QUESTION: what contract is `zmsg record` written against, to submit and read records?

DECISION: an HTTP API on a local unix socket, served by the Recorder, with Messenger as a thin client.

APPROACHES:
- name: "A, seats keep committing to records branches"
  evidence: "This is what the Recorder replaces (org-memory DESIGN-01)."
- name: "B, the Recorder serves HTTP on a unix socket, and Messenger forwards"
  evidence: "Chosen. The socket is same-user only, with no network listener."

NOT DECIDING HERE: the network proxy, record-proxy/v1, which is zeomessenger's.


**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `SUPERSEDED-BY recorder-intake-DESIGN-03` · **Spec:** `recorder-intake/v1`

# DESIGN-02: the Recorder's intake, the contract `zmsg record` is written against

## 1. Who does what

| Side | Owner | Does |
|---|---|---|
| **The Recorder's endpoint** | ZEO-LEDGER (`rodriveracom/zeorecorder`) | Validates, numbers, stores, answers |
| **`zmsg record submit \| show \| list \| search`** | zeomessenger (`rodriveracom/zeomessenger`) | A thin client: it passes the caller's checked seat and never interprets the payload |

**Changes to this contract are a DESIGN-03,** reviewed by zeomessenger. `recorder-intake/v1` stays valid for every
client written against it.

## 2. Transport

- **HTTP/1.1 on a unix socket:** `~/.local/share/zeo/recorder/run/recorder.sock`, in a `0700` directory owned by the
  matormini user. There is no network listener.
- **Network callers** reach it only through `zmsgd`, which adds the seat from `tailscale whois`.
- **Every request carries exactly one `X-Zeo-Seat: <seat>` header.**
  - `zmsgd` sets it from the authenticated node and the nodes file.
  - Local `zmsg` sets it from `ZMAIL_INSTANCE`, with the same-user limit of r35 section 1.3.
  - The Recorder refuses a request with zero or several such headers, and an unregistered seat.
- **Bodies are strict JSON** (`application/json`, no duplicate or unknown fields, no trailing data), at most 4 MiB.
  Bytes go to the blob store, not here.

## 3. Submit

`POST /v1/submit`, with headers `X-Zeo-Seat` and `Idempotency-Key: <1-80 of [A-Za-z0-9._-]>`. The key is required.

```json
{"org": "zeroemployeeorg", "project": "zeomessenger", "kind": "sow", "title": "Charter and handover intake",
 "supersedes": null, "body": "<the markdown, frontmatter optional>"}
```

**Fields:**
- **`kind`** comes from DESIGN-01 section 4's closed list.
- **`supersedes`** is an ID (`ZEO-SOW-000123`) or `null`. It must name that document's current revision.

**The answer is HTTP 200, with exactly one of:**

```json
{"accepted": {"id": "ZEO-SOW-000124", "rev": 1, "record_ref": {"spec": "record_ref/v1", "repo": "rodriveracom/mem-zeroemployeeorg", "path": "docs/sow/000/ZEO-SOW-000124/r001.md", "commit": "<40 hex>", "ref": "main", "sha256": "<64 hex>", "status_at_sending": "HELD", "mirror_path": null}}}
{"refused": {"reasons": ["kind 'note2' is not a kind", "seat zbs has no grant for org rasahq"]}}
```

**Rules:**
- **A refusal is data, not a transport error.** HTTP 4xx and 5xx mean the request itself was malformed or the
  Recorder failed. The client then retries with the same key.
- **The same seat and key always return the first answer.** A retry never makes a second revision. A different body
  under a used key is refused.
- **`accepted` means stored and pushed.** The `record_ref`'s commit is on `main` of the memory repository. A batch may
  hold the answer for a few minutes, so clients wait up to 10 minutes.
- **The Recorder also dispatches the same result** to the submitting seat through Messenger.

## 4. Read

All reads take `X-Zeo-Seat`. A seat reads only orgs it is granted.

| Request | Answer |
|---|---|
| `GET /v1/records/<ID>[?rev=N]` | `{record_ref, frontmatter, body}`; without `rev`, the current revision |
| `GET /v1/list?org=&project=&kind=&status=&cursor=` | `{items: [{id, rev, title, kind, status, project, updated}], next_cursor}`, at most 200 items per page |
| `GET /v1/search?q=&org=&cursor=` | the same shape, ranked by full-text search |

**Cursors are opaque.** An item that changes between pages appears once, at its newest revision.

## 5. What the Recorder enforces, so the client need not

- schema `memory/v2` and the kind;
- the seat's grant for the org, project and kind;
- the lint;
- the size;
- the secret scan;
- that `supersedes` names the current revision;
- reserved kinds (ruling, charter) need the operator's signed receipt.

The client sends what the seat wrote and reports the answer as it came.
