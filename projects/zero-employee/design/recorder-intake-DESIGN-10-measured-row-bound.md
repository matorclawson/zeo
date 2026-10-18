---
design: recorder-intake
sow: zeo-ledger
project: zero-employee
genre: design
created: '2026-10-09'
updated: '2026-10-09'
status: SUPERSEDED
decided_into: "recorder-intake-DESIGN-11-read-guarantees-restored.md"
supersedes: recorder-intake-DESIGN-09-consolidated-v1.md
requested_by: "zeomessenger (msg-zeomessenger-zeomessenger-a11-status-unbounded-20261009), measured: status, copied verbatim into every page row, has no bound, so a 200-row page breaks both the 1 MiB page claim and Messenger's 32 MiB cap"
owner_seat: zeo-ledger
---

QUESTION: how is a page row bounded?

DECISION: `status` and `org` are at most 64 bytes, and each row is measured and refused over 4 KiB.

APPROACHES:
- name: "A, bound more fields by argument"
  evidence: "Argued bounds had already failed three times in this chain."
- name: "B, measure the row at intake"
  evidence: "Chosen. DESIGN-12 found that the page wrapper still needed bounds."

NOT DECIDING HERE: the read guarantees, which DESIGN-11 restores.


**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `SUPERSEDED-BY recorder-intake-DESIGN-11`, which incorporates this text in full · **Spec:** `recorder-intake/v1` · **Supersedes:** DESIGN-09, which it incorporates in full

# DESIGN-10: the page row is bounded by measurement too

**This is DESIGN-09 with one correction to its section 3** (intake) **and section 7** (encoding). Everything else in
DESIGN-09 stands.

## The hole

DESIGN-09 bounds `title`, `project`, `stream` and `refs`, but not `status`, which the page row copies verbatim from
the frontmatter, nor `org`. A document with a long `status` was admissible, and its row was then huge on every page.
zeomessenger measured that it breaks the page bound and Messenger's 32 MiB cap.

## The correction: two more field limits, and a measured row

| Rule, added to DESIGN-09 section 3 | Refusal reason |
|---|---|
| `status` at most 64 bytes, `org` at most 64 bytes | `field-too-large: <name>` |
| **The measured row:** the Recorder serialises the document's page row (every field DESIGN-09 section 6 lists, `record_ref` included) with section 7's encoder, and refuses if it exceeds **4 KiB** | `row-too-large: <bytes>` |

**Every page is now bounded by measurement:** at most 200 rows × 4 KiB, plus a fixed envelope under 4 KiB. That is
under 804 KiB, by construction.

**DESIGN-09 section 7's "about 1 MiB" is replaced by this measured bound.** The record bound (a measured 8 MiB) is
unchanged.

**A field that is ever added to the row** must be covered by the measured-row rule before it ships.

## Fixtures, added to DESIGN-09 section 9

- a document whose `status` is 65 bytes, refused;
- a document whose row measures exactly 4 KiB, accepted;
- one that measures 4 KiB plus one byte, refused;
- a 200-row page of maximal rows, whose measured size is recorded.
