# learnings — asset-additions — 2026-08-16 (chain-archaeology recon)

- date: 2026-08-16
  stream: asset-additions
  sow-ref: ASSET-ADDITIONS-SOW-8-archaeology-recon
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A ledger claim's `check` field must quote the diff, not restate the seat's
    intent for what it meant to do. A check can be present and worded plausibly
    and still be false, if it describes the change from memory of the goal
    rather than from re-reading the actual diff hunk.
  ground: >
    ASSET-ADDITIONS-SOW-5 ledger claim 5 stated the VIDEO_ASSETS key was
    "deliberately left wrong pending the 902 ruling." SOW-6 ledger claim 3
    shows the diff was one perl substitution that rewrote symbol AND key
    together — no deliberate preservation occurred. False when written.

- date: 2026-08-16
  stream: asset-additions
  sow-ref: ASSET-ADDITIONS-SOW-8-archaeology-recon
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    An escalation asking "is this a design fork needing a ruling" should
    itself grep the landed artifacts before filing — the fork may already be
    resolved in committed bytes, with only uncommitted working-tree noise
    making it look open.
  ground: >
    ASSET-ADDITIONS-SOW-2 sD escalated the 902 disambiguation as needing a
    Master ruling. SOW-6 sA found every landed artifact already read
    `humanrod` — the escalation was answerable by reading, not ruling. The
    ruling (RULING-103) landed 10 days later, after Master re-derived the
    same diagnosis from scratch, unaware the answer was already filed.
