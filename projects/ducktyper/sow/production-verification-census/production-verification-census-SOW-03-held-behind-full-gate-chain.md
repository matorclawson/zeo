---
sow: production-verification-census
project: ducktyper
n: 3
schema_rev: 17
created: '2026-08-31'
updated: '2026-08-31'
supersedes: 2
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
branch: master/ducktyper-p1-window-and-incidents-20260831
last_host: matormini-01.local
last_head_sow_repo: aaf8db26397ef7d31989971ce54f2d72a6dcedca
last_head_work_repo: 5bf36ac204880237426de6ecf52be8637cb9df60
requested_by: "packet-e-board-currency, operator directive 2026-08-31: board-currency repair -- Episode-004-shaped HELD successor citing the full current gate chain"
depends_on:
  - "ruling: RULING-383"
  - "ruling: RULING-397"
  - "ruling: RULING-400"
status: HELD
lifecycle: HANDOVER
issue_first: true
restaufwand: 1
ledger:
  - claim: production-verification-census-is-the-fixture994-e04-source-row
    state: FINDING
    commit: "org@aaf8db26397ef7d31989971ce54f2d72a6dcedca"
    check: "SOW-02 (n:2) is titled and dated for RULING-397 itself: Fixture 994 rendered from published DuckTyper 2f2de9e4 is REJECTED, the prior acceptance-ready claim retracted, two missed generic contracts named; RULING-400 (2026-08-30) postdates SOW-02 and adds the A4-stop/D5-replacement condition on top of the same production-render gate; SOW-02's own resolved_by cites RULING-397 only, not RULING-400 or RULING-383 by number"
    gate: "none -- board-currency finding, not a runnable test"
---

# SOW-03 — production-verification-census held behind the full current gate chain

**Created:** 2026-08-31 · **Last-updated:** 2026-08-31 · **Status:** HELD

## Why this successor

SOW-02 **is** the RULING-397 record: Fixture 994 rejected, the prior
acceptance-ready claim retracted, two distinct missed generic contracts named
(exterior `HorizonStrip` vocabulary leaking into interior `lab` semantics, and
scene-engine world props/fixed elements having no shared containment
contract). This row is upstream of every other Episode-004-shaped row in this
packet — it is the finding the whole current freeze traces back to.
`RULING-400` (2026-08-30) postdates it and adds a second, architectural
condition (A4 stopped, D5 replacement required) on the same production-render
gate that RULING-397 already closed. SOW-02's own `resolved_by` names only
RULING-397; the full current gate is three rulings, not one.

## The gate, stated once for this row

Held behind, jointly: **RULING-383** (the shared contract this rejection is
itself an instance of failing), **RULING-397** (this row's own content —
Fixture 994 rejected), **RULING-400** (A4 stopped permanently; D5 replacement
required before any renderer-grounded containment work, including the generic
repair this row calls for, proceeds).

## What this does not do

Does not re-render Fixture 994, does not claim the generic repair landed,
does not narrow or reinterpret RULING-397's own two named defects. Does not
edit SOW-01 or SOW-02 — both stand exactly as filed.

## Disposition

**HELD**, unchanged in substance from SOW-02, now legible against the full
current gate. Resume boundary: the generic lab-scene and viewport-containment
repair lands AND RULING-400's D5 replacement condition is satisfied, or
Master/Sparring rules otherwise on sequencing between the two.

All decisions and findings this session are filed in the SOW chain: yes.
