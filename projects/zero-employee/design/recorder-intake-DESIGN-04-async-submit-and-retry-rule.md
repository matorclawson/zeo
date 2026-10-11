---
design: recorder-intake
sow: zeo-ledger
project: zero-employee
genre: design
created: '2026-10-09'
updated: '2026-10-09'
status: SUPERSEDED
decided_into: "recorder-intake-DESIGN-05-read-bytes-rows-and-grant-invalidation.md"
supersedes: recorder-intake-DESIGN-03-submit-and-read-contract.md
requested_by: "the zeomessenger seat's reconciliation (ans_548bbf7a1686a722), which reviewed DESIGN-02 while DESIGN-03 was in flight; DESIGN-03 already answered its points 1, 4 (in part), 5, 6 and 8; this revision answers 2, 3, 4 and 7"
owner_seat: zeo-ledger
---

QUESTION: is submit synchronous, and which failures are retried?

DECISION: submit answers accepted, refused or queued within 10 seconds. A 4xx is terminal except 408 and 429, and a retry reuses the same key and body.

APPROACHES:
- name: "A, a synchronous submit that holds the socket until the push lands"
  evidence: "A Git push can take longer than the 10 seconds a socket may be held."
- name: "B, an asynchronous submit with a submission status"
  evidence: "Chosen. It answers within 10 seconds, and the final result is also dispatched to the seat."

NOT DECIDING HERE: what a reader receives, which DESIGN-05 settles.


**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `SUPERSEDED-BY recorder-intake-DESIGN-05`, which incorporates this text · **Spec:** `recorder-intake/v1` · **Supersedes:** DESIGN-03

# DESIGN-04: the Recorder's intake, with an asynchronous submit and a terminal 4xx

**This document is DESIGN-03 in full, with the four amendments below.** Where they differ, this one governs.
DESIGN-03 stays the text for everything not amended.

## A1. Retry (point 2): 4xx is terminal

This replaces DESIGN-03 section 4's retry rules.

- **HTTP 200 is terminal:** accepted, refused or queued (A2).
- **HTTP 4xx is terminal:** the request itself is wrong. The client reports it and never retries. The exceptions are
  `429` and `408`, which mean retry later with the same key and body.
- **HTTP 5xx, a closed socket or a timeout** mean no verdict. The client retries with the same key and body, at most
  5 times, with growing waits.

## A2. Submit is asynchronous (point 3): no long-held socket

This replaces DESIGN-03 section 4's "the client waits up to 10 minutes".

`POST /v1/submit` validates and answers **within 10 seconds**, with one of:
- `{"accepted": {...}}` if it was stored and pushed in that time;
- `{"refused": {...}}`;
- `{"queued": {"submission": "<sub-id>", "eta_seconds": n}}` once validated but not yet pushed.

Then:
- **`GET /v1/submissions/<sub-id>`** answers `{"accepted": {...}}`, `{"refused": {...}}` or `{"queued": {...}}`, the
  same shapes.
- **The final result is also dispatched to the seat through Messenger,** so the seat needn't poll.
- **The client prints the queued state** and may poll for up to 60 seconds. It never holds a socket longer than 10
  seconds per call.
- **Idempotency is unchanged.** The same key and digest return the same submission, queued or final.

## A3. Reads are served from one generation snapshot (point 4)

This sharpens DESIGN-03 section 6.

- **Every page of one listing is served from the same generation's snapshot.** No listing mixes revisions from before
  and after a change.
- **The first page fixes the generation.** Its cursor carries it, and later pages read that same snapshot.
- **The Recorder keeps a snapshot readable for at least 1 hour after its generation is superseded.** After that a
  cursor gets `410 Gone`, and the client restarts the listing at the current generation.
- **A change between pages is never folded in silently.** It appears in the next listing, at the next generation.

## A4. A charter-shaped SOW is not the reserved kind `charter` (point 7)

- A seat's founding document, such as zeomessenger's SOW-01, is filed as **kind `sow`**.
- **Kind `charter`** is reserved for a charter the operator issues or signs, together with his receipt. A seat
  submitting kind `charter` on its own is refused, with the reason
  `reserved-kind: charter needs the operator's signed receipt`.

## Unchanged

Everything else in DESIGN-03 stands:
- the transport and `X-Zeo-Seat`;
- `author_assurance`;
- the key bound to the body's digest;
- the 4 MiB and 100 MiB limits, and `POST /v1/blobs`;
- Messenger as the network proxy;
- grants seeded from the registered seats;
- `watch` out of v1.

DESIGN-01's mention of `zmsg record watch` is superseded by DESIGN-03 section 8.
