---
sow: quackster-variant-ingress
project: ducktyper
n: 23
schema_rev: 17
created: '2026-08-31'
updated: '2026-08-31'
supersedes: 22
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
  - claim: quackster-variant-ingress-explicitly-waits-on-episode-004-release-branch
    state: FINDING
    commit: "org@aaf8db26397ef7d31989971ce54f2d72a6dcedca"
    check: "SOW-22 (n:22) held_on and standdown_ground read verbatim: held on Master integration of DuckTyper 4af627d2 into the Episode 004 release branch, then operator eyes on the integrated episode render; requested_by names the same target verbatim, 'Quackster must talk in Episode 004'; RULING-397 and RULING-400 both postdate SOW-22 (2026-08-24) and both currently hold that exact Episode 004 release branch's production render"
    gate: "none -- board-currency finding, not a runnable test"
---

# SOW-23 — quackster-variant-ingress held behind the full current gate chain

**Created:** 2026-08-31 · **Last-updated:** 2026-08-31 · **Status:** HELD

## Why this successor

SOW-22 restored Quackster's closed-mouth and genuine-mouth SVG cels and is
`HELD` on a single, explicitly named condition: "Master cherry-picks or
reconciles DuckTyper `4af627d2` into the corrected Episode 004 release
branch after its music-fade fix," after which "the episode stream renders
its real MP4" and the operator reviews "the integrated Episode 004 output."
This is a direct Episode 004 production-render dependency, named by the
stream itself. `RULING-397` (2026-08-29) and `RULING-400` (2026-08-30) both
postdate SOW-22 and both currently hold that same Episode 004 release
branch's production render.

**Verified separately:** the commit this row waits to be integrated,
`4af627d2`, exists as a live branch head on `origin`
(`stream/quackster-mouth-svg-restoration-20260824`, confirmed present by
`git ls-remote`) — the restoration work itself is not lost, only its
integration is gated.

## The gate, stated once for this row

Held behind, jointly: **RULING-383**, **RULING-397** (Fixture 994 rejected;
Episode 004 held), **RULING-400** (A4 stopped; D5 replacement required).

## What this does not do

Does not cherry-pick or integrate `4af627d2`, does not claim the mouth
restoration renders correctly in context, does not authorize any Episode 004
release-branch advancement. Does not edit SOW-22 — its recovery and proof
stand as filed.

## Disposition

**HELD**, unchanged in substance from SOW-22, now legible against the full
current gate. Resume boundary: Master integrates `4af627d2` into the
corrected Episode 004 release branch AND the Episode 004 production-render
gate (RULING-397/400) clears AND operator eyes accept the integrated render.

All decisions and findings this session are filed in the SOW chain: yes.
