---
sow: information-display-props
project: ducktyper
n: 6
schema_rev: 17
created: '2026-08-31'
updated: '2026-08-31'
supersedes: 5
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
branch: master/ducktyper-p1-window-and-incidents-20260831
last_host: matormini-01.local
last_head_sow_repo: 39738ab9f48b498fa399c54918d8e5135c761937
last_head_work_repo: 5bf36ac204880237426de6ecf52be8637cb9df60
requested_by: "board-held-restore, operator directive 2026-08-31: FINDING-tail board-currency repair per Sparring DECISION msg_5f34fcf0-4c6e-4d20-8c78-66cdebb8efa8 -- the tail carries the most restrictive live state and a later RECON must restate a hold it does not discharge"
depends_on:
  - "ruling: RULING-375"
  - "ruling: RULING-383"
  - "ruling: RULING-397"
  - "ruling: RULING-400"
  - "decision: msg_5f34fcf0-4c6e-4d20-8c78-66cdebb8efa8"
status: HELD
lifecycle: HANDOVER
issue_first: true
restaufwand: 1
ledger:
  - claim: information-display-props-tail-restated-held-neither-fact-discharged
    state: FINDING
    commit: "org@39738ab9f48b498fa399c54918d8e5135c761937"
    check: "SOW-05 (n:5) filed a branch-absence RECON after SOW-04 (n:4, HELD on RULING-375/383/397/400) and left the chain's tail as FINDING, moving this stream's board bucket from PAUSED to RESTING per the board's tail-determines-bucket rule; Sparring ruled (DECISION msg_5f34fcf0-4c6e-4d20-8c78-66cdebb8efa8) that a RECON recording a branch absence does not discharge a RULING-hold, both facts are live, and the tail must carry the more restrictive one; this SOW restates HELD as the tail so the board reads PAUSED again"
    gate: "none -- board-currency finding restating a hold, not a runnable test"
---

# SOW-06 — information-display-props: tail restored to HELD, neither fact discharged

**Created:** 2026-08-31 · **Last-updated:** 2026-08-31 · **Status:** HELD

## The defect this repairs

SOW-05 (n:5) is a `status: FINDING` / `lifecycle: RECON` successor filed
after SOW-04 (n:4, `status: HELD`, gated on RULING-375/RULING-383/RULING-397/
RULING-400). Because a chain's tail determines its board bucket, filing the
RECON after the HELD successor moved this stream from `PAUSED` (held/
handover, waiting to be picked up) to `RESTING` (done, not your attention).
This stream's own terminal remaining fact — a production Episode 004 render —
is emphatically not done, and the board now reads worse than before SOW-05
was filed.

## The ruled semantics (quoted)

Sparring ruled, DECISION `msg_5f34fcf0-4c6e-4d20-8c78-66cdebb8efa8`:

> **The tail carries the most restrictive live state, and a later RECON must
> restate a hold it does not discharge.**

A RECON recording "the declared branch is absent" does not discharge a
RULING-hold. Both facts are live, so the tail must carry both, and the more
restrictive one (`HELD`) governs the bucket.

## Both live facts, restated together

1. **The gate hold (from SOW-04, unchanged):** this stream is held, jointly,
   behind **RULING-375** (this row's own named boundary — no Episode 004
   integration without operator acceptance first, and a terminal remaining
   fact of a production Episode 004 render), **RULING-383**, **RULING-397**
   (Fixture 994 rejected; Episode 004 held), and **RULING-400** (A4 stopped;
   D5 replacement required). RULING-375 named the destination; RULING-397/400
   are why that destination cannot be reached yet even after RULING-375's own
   conditions clear. None of these four rulings have been superseded or
   discharged by anything filed in this chain since SOW-04.
2. **The branch-absence fact (from SOW-05, unchanged):** SOW-04's frontmatter
   declares `branch: stream/information-display-props-20260824`. SOW-05
   verified this branch does not resolve on origin: `git ls-remote --heads
   git@github.com:rodriveracom/ducktyper.git stream/information-display-props-20260824`
   returned empty, re-verified unfiltered (no `--heads`) also empty, against
   a remote confirmed reachable and answering in the same session (`main`
   resolved to `5bf36ac204880237426de6ecf52be8637cb9df60` from the same query
   form). SOW-05 does not dispute SOW-04's other claims, evidence, or ledger
   entries — only the `branch:` pointer is confirmed stale.

## What this successor does

It discharges **neither** fact. It does not re-render the six-view proof,
does not claim operator acceptance, does not authorize any registry
promotion or dataRegion integration, and does not resolve where the row's
actual work now lives. It exists only to restate both live facts at the
tail, with the more restrictive one (`HELD`) as this SOW's own `status`, so
the board's tail-bucket rule reads this stream as `PAUSED` again instead of
`RESTING`.

## Disposition

**HELD**, unchanged in substance from SOW-04, with SOW-05's branch-absence
finding carried forward and restated, not discharged. Resume boundary:
unchanged from SOW-04 — operator eyes on the SOW-03 candidate AND RULING-375's
own remaining facts AND the Episode 004 production-render gate
(RULING-397/400) all clear. Separately, the row's actual work location must
be re-derived before anyone trusts the `branch:` frontmatter field again.

All decisions and findings this session are filed in the SOW chain: yes.
