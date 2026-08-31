---
sow: episode-zeppelin-infoprop
project: ducktyper
n: 11
schema_rev: 17
created: '2026-08-31'
updated: '2026-08-31'
supersedes: 10
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
branch: master/ducktyper-p1-window-and-incidents-20260831
last_host: matormini-01.local
last_head_sow_repo: 39738ab9f48b498fa399c54918d8e5135c761937
last_head_work_repo: 5bf36ac204880237426de6ecf52be8637cb9df60
requested_by: "board-held-restore, operator directive 2026-08-31: FINDING-tail board-currency repair per Sparring DECISION msg_5f34fcf0-4c6e-4d20-8c78-66cdebb8efa8 -- the tail carries the most restrictive live state and a later RECON must restate a hold it does not discharge"
depends_on:
  - "ruling: RULING-383"
  - "ruling: RULING-397"
  - "ruling: RULING-400"
  - "decision: msg_5f34fcf0-4c6e-4d20-8c78-66cdebb8efa8"
status: HELD
lifecycle: HANDOVER
issue_first: true
restaufwand: 1
ledger:
  - claim: episode-zeppelin-infoprop-tail-restated-held-neither-fact-discharged
    state: FINDING
    commit: "org@39738ab9f48b498fa399c54918d8e5135c761937"
    check: "SOW-10 (n:10) filed a branch-absence RECON after SOW-09 (n:9, HELD on RULING-383/397/400) and left the chain's tail as FINDING, moving this stream's board bucket from PAUSED to RESTING per the board's tail-determines-bucket rule; Sparring ruled (DECISION msg_5f34fcf0-4c6e-4d20-8c78-66cdebb8efa8) that a RECON recording a branch absence does not discharge a RULING-383/397/400 hold, both facts are live, and the tail must carry the more restrictive one; this SOW restates HELD as the tail so the board reads PAUSED again"
    gate: "none -- board-currency finding restating a hold, not a runnable test"
---

# SOW-11 — episode-zeppelin-infoprop: tail restored to HELD, neither fact discharged

**Created:** 2026-08-31 · **Last-updated:** 2026-08-31 · **Status:** HELD

## The defect this repairs

SOW-10 (n:10) is a `status: FINDING` / `lifecycle: RECON` successor filed
after SOW-09 (n:9, `status: HELD`, gated on RULING-383/RULING-397/RULING-400).
Because a chain's tail determines its board bucket, filing the RECON after
the HELD successor moved this stream from `PAUSED` (held/handover, waiting
to be picked up) to `RESTING` (done, not your attention). This stream's own
`next_three_acts` names the full Episode 004 production render as its final
stage — it is emphatically not done — and the board now reads worse than
before SOW-10 was filed.

## The ruled semantics (quoted)

Sparring ruled, DECISION `msg_5f34fcf0-4c6e-4d20-8c78-66cdebb8efa8`:

> **The tail carries the most restrictive live state, and a later RECON must
> restate a hold it does not discharge.**

A RECON recording "the declared branch is absent" does not discharge a
RULING-383/397/400 hold. Both facts are live, so the tail must carry both,
and the more restrictive one (`HELD`) governs the bucket.

## Both live facts, restated together

1. **The gate hold (from SOW-09, unchanged):** this stream is held, jointly,
   behind **RULING-383**, **RULING-397** (Fixture 994 rejected; Episode 004
   held pending generic repair), and **RULING-400** (A4 stopped permanently;
   D5 replacement required first). SOW-08's own `next_three_acts` named the
   full Episode 004 production render as the stage this row waits to reach —
   that stage remains held by RULING-397/400 regardless of operator eyes or
   music/mouth readiness. None of these three rulings have been superseded or
   discharged by anything filed in this chain since SOW-09.
2. **The branch-absence fact (from SOW-10, unchanged):** SOW-09's frontmatter
   declares `branch: stream/episode-zeppelin-phase2-codex-20260824`. SOW-10
   verified this branch does not resolve on origin: `git ls-remote --heads
   git@github.com:rodriveracom/ducktyper.git stream/episode-zeppelin-phase2-codex-20260824`
   returned empty, re-verified unfiltered (no `--heads`) also empty, against
   a remote confirmed reachable and answering in the same session (`main`
   resolved to `5bf36ac204880237426de6ecf52be8637cb9df60` from the same query
   form). SOW-10 does not dispute SOW-09's other claims, evidence, or ledger
   entries — only the `branch:` pointer is confirmed stale.

## What this successor does

It discharges **neither** fact. It does not re-render the bezel proof, does
not claim operator acceptance, does not cherry-pick anything into a release
branch, and does not resolve where the row's actual work now lives. It exists
only to restate both live facts at the tail, with the more restrictive one
(`HELD`) as this SOW's own `status`, so the board's tail-bucket rule reads
this stream as `PAUSED` again instead of `RESTING`.

## Disposition

**HELD**, unchanged in substance from SOW-09, with SOW-10's branch-absence
finding carried forward and restated, not discharged. Resume boundary:
unchanged from SOW-09 — operator eyes on R375 AND music/mouth readiness AND
the E04 production-render gate (RULING-397/400) all clear. Separately, the
row's actual work location must be re-derived before anyone trusts the
`branch:` frontmatter field again.

All decisions and findings this session are filed in the SOW chain: yes.
