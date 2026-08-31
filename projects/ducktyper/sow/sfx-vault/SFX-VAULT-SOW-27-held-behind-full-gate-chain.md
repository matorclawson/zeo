---
sow: sfx-vault
project: ducktyper
n: 27
schema_rev: 17
created: '2026-08-31'
updated: '2026-08-31'
supersedes: 26
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
branch: master/ducktyper-p1-window-and-incidents-20260831
last_host: matormini-01.local
last_head_sow_repo: aaf8db26397ef7d31989971ce54f2d72a6dcedca
last_head_work_repo: 5bf36ac204880237426de6ecf52be8637cb9df60
requested_by: "packet-e-board-currency, operator directive 2026-08-31: board-currency repair -- Episode-004-shaped HELD successor citing the full current gate chain"
depends_on:
  - "ruling: RULING-383"
  - "ruling: RULING-387"
  - "ruling: RULING-397"
  - "ruling: RULING-400"
status: HELD
lifecycle: HANDOVER
issue_first: true
restaufwand: 1
ledger:
  - claim: sfx-vault-caller-wiring-explicitly-gated-on-fixture994-e04-closure
    state: FINDING
    commit: "org@aaf8db26397ef7d31989971ce54f2d72a6dcedca"
    check: "SOW-26 (n:26) held_on and resume-boundary text read verbatim: RULING-383 fixture-994 and Episode 004 evidence remain upstream release gates, RULING-387 forbids caller integration until that gate closes and Production Engine v1 exists; RULING-397 and RULING-400 postdate SOW-26 (2026-08-27) and are the two rulings that actually define the current fixture-994/E04 closure state SOW-26 was anticipating, neither cited by number in SOW-26"
    gate: "none -- board-currency finding, not a runnable test"
---

# SOW-27 — sfx-vault Phase-0 held behind the full current gate chain

**Created:** 2026-08-31 · **Last-updated:** 2026-08-31 · **Status:** HELD

## Why this successor

SOW-26 committed the Phase-0 SFX catalog repair (regenerated sidecar,
vault-independent structural gate, non-selectable quarantine) with no caller
wired and no production claim made, and is `HELD` on its own explicitly
named condition: "RULING-383 fixture-994 and Episode 004 evidence remain
upstream release gates; RULING-387 forbids caller integration until that
gate closes and Production Engine v1 exists." `RULING-397` (2026-08-29,
Fixture 994 rejected) and `RULING-400` (2026-08-30, A4 stopped, D5
replacement required) are the two rulings that concretely define the
"fixture-994/E04 closure" SOW-26 was waiting on in the abstract — SOW-26
predates both and cites neither by number.

## The gate, stated once for this row

Held behind, jointly: **RULING-383**, **RULING-387** (Phase-0-only; no
caller integration before Production Engine v1), **RULING-397** (Fixture 994
rejected; Episode 004 held), **RULING-400** (A4 stopped; D5 replacement
required).

## What this does not do

Does not wire any caller (episode, HUD, Studio, CLI), does not claim a
production catalog, does not narrow RULING-387's own ordering (RULING-383
closure, then Production Engine v1, then semantic intent, then deterministic
cue compilation, then the shared render bus). Does not edit SOW-26 — its
Phase-0 commit and gate scope stand as filed.

## Disposition

**HELD**, unchanged in substance from SOW-26, now legible against the full
current gate. Resume boundary: RULING-397's generic repair lands AND
RULING-400's D5 replacement condition is satisfied AND Production Engine v1
exists, per RULING-387's own fixed ordering.

All decisions and findings this session are filed in the SOW chain: yes.
