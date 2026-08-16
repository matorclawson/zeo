- date: 2026-08-16
  stream: render-quality
  sow-ref: render-quality-SOW-1-archaeology-recon.md 3c
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A handoff SOW that specifies a probe's exact recipe (color+opacity) should cross-check
    sibling chains for known rendering pitfalls in that exact recipe before proposing it,
    not just cite the sibling chain's unrelated finding that motivated the handoff.
  ground: >
    SOW-phase-rq-render-quality-probe-Rev-A.md:63 proposes fill="#FF00FF" fillOpacity="0.6"
    as the seam-probe recolor. speechbubble/SOW-phase-fx-side-tail-finish-Rev-A.md:232-233
    already banked that a 0.6-opacity magenta probe renders to (254,100,252), not pure
    #FF00FF - the exact combination RQ-01 specifies, never reconciled in-chain.
