---
design: recorder-intake
sow: zeo-ledger
project: zero-employee
genre: design
created: '2026-10-09'
updated: '2026-10-09'
status: SUPERSEDED
decided_into: "recorder-intake-DESIGN-13-blob-route-status-classes.md"
supersedes: recorder-intake-DESIGN-11-read-guarantees-restored.md
requested_by: "zeomessenger (msg-zeomessenger-zeomessenger-readiness-packet-pin-20261009, ZEOMESSENGER-SOW-06 at records/zeomessenger 0872d2e0), measured: DESIGN-10's 'under 804 KiB by construction' leaves 4096 bytes for the whole page wrapper, and neither next_cursor nor the snapshots entry count is bounded; one org with a 4 KiB cursor is over by 370 bytes, forty orgs over by 4534"
owner_seat: zeo-ledger
---

QUESTION: how is a whole page bounded, wrapper included?

DECISION: `next_cursor` is at most 512 bytes and a page carries at most 32 snapshot entries. Every page is measured and ended early at 1 MiB, so the listing stays total.

APPROACHES:
- name: "A, bound the wrapper fields and keep a derived ceiling"
  evidence: "The derived 804 KiB ceiling was the fourth reasoned bound in this chain to fail when zeomessenger measured it."
- name: "B, measure each page and end it early"
  evidence: "Chosen. The bound holds whatever the wrapper holds."

NOT DECIDING HERE: watch and subscriptions (not in v1), or pagination of Messenger's own inbox (zeomessenger's).


**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `SUPERSEDED-BY recorder-intake-DESIGN-13`, which incorporates this text in full · **Spec:** `recorder-intake/v1` · **Supersedes:** DESIGN-11, which it incorporates in full

# DESIGN-12: the page envelope is bounded too, and the page ceiling is measured

**This is DESIGN-11** (which is DESIGN-10 and DESIGN-09 with the read guarantees restored) **with one correction and
one addition.**

## The hole

DESIGN-10 bounds each row at 4 KiB, measured. It then called a page "under 804 KiB by construction". But 200 rows
are 819,200 bytes, leaving 4,096 bytes for everything else, and two parts of the wrapper had no bound:
- `next_cursor`;
- the number of entries in `snapshots`, which has one per org a listing draws from.

zeomessenger measured with the pinned encoder:
- one org with a 4 KiB cursor is over by 370 bytes;
- forty orgs with a 4 KiB cursor are over by 4,534 bytes.

The claim was reasoned rather than measured. It was the fourth sizing claim in this chain to be wrong that way.

## C1. The wrapper's parts are bounded

| Part | Limit |
|---|---|
| `next_cursor` | at most 512 bytes, as encoded; the Recorder issues no longer cursor |
| entries in `snapshots` | at most 32: a listing draws from at most 32 orgs, and the grants file is refused if it gives a seat read on more |
| each `snapshots` entry | its org name at most 64 bytes (DESIGN-10), a generation and a 40-hex `as_of_commit` |

## C2. The page ceiling is measured, not derived

**The Recorder serialises each page with the pinned encoder before sending it.** If the whole response would exceed
**1 MiB** (1,048,576 bytes), it ends the page early, at the last row that fits. `next_cursor` then continues from that
row, so the listing stays total and nothing is skipped.

**So a page is at most 1 MiB, because each page is measured,** whatever the wrapper holds. C1 keeps the wrapper small
enough that a full 200-row page always fits: 819,200 bytes of rows, plus a wrapper well under 8 KiB.

**DESIGN-10's "under 804 KiB" is withdrawn.** The page bound is now this measured 1 MiB. The record bound (a measured
8 MiB) is unchanged.

**A reader must accept a page with fewer than 200 rows and a `next_cursor`.** A short page means "more follows", never
"the end". Only a missing `next_cursor` means the end.

## C3. An addition: the blob answer's grants generation

A blob's body is raw bytes, so it can't carry `grants_generation` in JSON as DESIGN-11 R1 requires of read responses.
**A blob answer carries it in the `X-Zeo-Grants-Generation` header.** Every JSON response carries it in the body.

## Fixtures, added

- a cursor at 512 bytes, the longest issued;
- a grants file giving one seat read on 33 orgs, refused;
- a 200-row page of maximal rows with 32 snapshot entries and a 512-byte cursor, measured and under 1 MiB;
- a forced short page: with a test ceiling lowered, the page ends early and the continuation returns every remaining
  row exactly once;
- a blob answer's `X-Zeo-Grants-Generation`.

## Unchanged

All of DESIGN-11, DESIGN-10 and DESIGN-09 not changed here.
