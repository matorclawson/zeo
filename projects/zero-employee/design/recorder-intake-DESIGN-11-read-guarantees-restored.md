---
design: recorder-intake
sow: zeo-ledger
project: zero-employee
genre: design
created: '2026-10-09'
updated: '2026-10-09'
status: SUPERSEDED
decided_into: "recorder-intake-DESIGN-12-page-envelope-measured.md"
supersedes: recorder-intake-DESIGN-10-measured-row-bound.md
requested_by: "zeoapp (ans_bfeecb8930ab7648): DESIGN-09's consolidation dropped read guarantees DESIGN-05 had stated"
owner_seat: zeo-ledger
---

QUESTION: which read guarantees did DESIGN-09's consolidation drop?

DECISION: DESIGN-05's guarantees are restated as binding: the grant check and `grants_generation` on every read, explicit unknowns, and the offline stale-display rule.

APPROACHES:
- name: "A, cite DESIGN-05 by reference"
  evidence: "DESIGN-09 says it is the whole contract, so a reference would contradict it."
- name: "B, restate them in full"
  evidence: "Chosen, on zeoapp's review."

NOT DECIDING HERE: the page envelope, which DESIGN-12 settles.


**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `SUPERSEDED-BY recorder-intake-DESIGN-12`, which incorporates this text in full · **Spec:** `recorder-intake/v1` · **Supersedes:** DESIGN-10, which it incorporates in full

# DESIGN-11: the read guarantees DESIGN-09 dropped, restored

**This is DESIGN-10** (which is DESIGN-09 plus the measured row) **with DESIGN-05's read guarantees restored.** The
consolidation in DESIGN-09 omitted them, a regression zeoapp found. They bind exactly as DESIGN-05 stated them.

## R1. Every read is checked, and every read response says under which grants

- **Every read** (`records`, `list`, `search`, `blobs`, `submissions`) **checks the seat's grants at request time.**
- **Every JSON read response carries `grants_generation`,** the body response included:

  ```json
  {"record_ref": {...}, "content": "...", "content_sha256": "...", "frontmatter": {...}, "withdrawn": false,
   "grants_generation": 7, "snapshot": {"org": "zeroemployeeorg", "generation": 41, "as_of_commit": "<hex>"}}
  ```

- **A body response carries the org snapshot it was read from.**
- **When `grants_generation` rises,** a reader revalidates every cached body, page and search result before showing it
  as current. It drops an org's data on a `no-grant` refusal.

## R2. Unknowns are explicit

As DESIGN-05 A6:
- `stream` is `null` when unknown, never guessed from a path;
- an imported document's `author` is `null` when unknown, with `author_assurance: imported`;
- a document with no status shows `status: "none"`;
- a legacy path is an alias, never a source of hierarchy.

## R3. Offline display

There is no offline lease. A reader that can't reach the Recorder may show cached data only if every item is visibly
marked stale, with the `snapshot` generation and `grants_generation` it was read under. It never presents
unreachability as continued authorisation.

## Unchanged

All of DESIGN-10 and DESIGN-09 not restated here.
