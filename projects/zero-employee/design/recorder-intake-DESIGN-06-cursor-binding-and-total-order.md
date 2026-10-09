---
design: recorder-intake
sow: zeo-ledger
project: zero-employee
genre: design
created: '2026-10-09'
updated: '2026-10-09'
status: SUPERSEDED
decided_into: "recorder-intake-DESIGN-07-bounded-responses-and-blob-length.md"
supersedes: recorder-intake-DESIGN-05-read-bytes-rows-and-grant-invalidation.md
requested_by: "zeomessenger (ans_3092edb0b032339a: the cursor is not bound to the principal, and no page order is defined) and zeoapp (msg-zeoapp-messenger-operation100-cursor-followthrough-20261009: a continuation must match the original request's scope, filters, query and order)"
owner_seat: zeo-ledger
---

QUESTION: what is a cursor bound to, and in what order do pages come?

DECISION: a cursor is bound to its seat and its whole request. The order is total: `updated` then `id` for list, and `rank` then `id` for search.

APPROACHES:
- name: "A, an opaque offset cursor"
  evidence: "zeomessenger found it was not bound to the seat, and a reordering could skip rows."
- name: "B, a bound cursor with an id tie-break"
  evidence: "Chosen. A row is either on a page or genuinely absent from the snapshot."

NOT DECIDING HERE: response size, which DESIGN-07 settles.


**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `SUPERSEDED-BY recorder-intake-DESIGN-07`, which incorporates this text · **Spec:** `recorder-intake/v1` · **Supersedes:** DESIGN-05, which it incorporates

# DESIGN-06: cursors bound to their request, and a total order

**This document is DESIGN-05** (which incorporates DESIGN-04 and DESIGN-03) **with three more amendments.**

## A8. A cursor is bound to its whole request

A cursor binds, besides DESIGN-05's snapshots and `grants_generation`:
- the **seat** it was issued to;
- the **request**: the endpoint (`list` or `search`), `org`, `project`, `kind`, `status`, `q`, and the order of A9.

The Recorder checks all of these on every continuation:
- **Another seat's cursor** is refused with `400 cursor-not-yours`.
- **A cursor sent with different parameters** is refused with `400 cursor-mismatch`.

Both are terminal 4xx under A1, so the client starts a new listing. A cursor is never resumed for another seat or
another question.

## A9. A total order, written down

| Listing | Order |
|---|---|
| `list` | `updated` descending, then `id` ascending |
| `search` | `rank` descending, then `id` ascending |

- **`rank` is computed once, on the listing's fixed snapshot** (A3), so the whole listing uses the same ranks.
- **`id` breaks every tie,** so the order is total: a row is either on a page or genuinely absent from that snapshot,
  never skipped by a reordering.
- **Each item in a `search` page also carries `rank`,** a number for display only.

## A10. Superseded labels and dispatched pins

**When a design is superseded, ZEO-LEDGER changes only its status line,** to `SUPERSEDED-BY ...`. That makes new
bytes at a new commit.

**A `record_ref` dispatched earlier stays exactly valid:** its commit still yields the dispatched sha256 and the text
that was in force.

**A recipient who verifies a pin at a later commit** sees a different sha256 for that path. The rule is to diff before
concluding: if only the status line changed, nothing normative changed. In DESIGN-03 and DESIGN-04, only the status
line has ever changed since dispatch.

## Unchanged

All of DESIGN-05, DESIGN-04 and DESIGN-03 not amended here.
