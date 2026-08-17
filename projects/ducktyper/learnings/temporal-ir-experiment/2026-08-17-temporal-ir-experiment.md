- date: 2026-08-17
  stream: temporal-ir-experiment
  sow-ref: motion-residual-SOW-1-temporal-ir-experiment-probe.md ledger entry temporal-ir-experiment-1 (org repo)
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A reservation-based builder that mechanically refuses a colliding call (never narrating
    why, only returning structured data) let a strong model self-discover timing-based
    subdivision from three raw primitives and recover cleanly; the identical refusal, fed to
    a weak local model, produced the byte-identical rejected call six times running with zero
    adaptation. The refusal alone does not teach recovery — model capability still gates it.
  ground: >
    RULING-285(b)'s validating experiment (charter §10), run for real against claude-cli and
    ollama:qwen3:latest. Full transcripts: ducktyper@32907aba
    experimental/temporal-ir-probe/results/run-2026-08-17T17-08-30-632Z.json. Strong model:
    3 real refusals then a self-built sub-interval restage, commit accepted. Weak model:
    identical colliding JSON on all 6 attempts, diffed byte-for-byte identical, never
    restaged. Both models silently accepted the same collision under a static-position
    control with no conflict machinery, confirming the refusal (not something else in the
    pipeline) is what did the work.

- date: 2026-08-17
  stream: temporal-ir-experiment
  sow-ref: motion-residual-SOW-1-temporal-ir-experiment-probe.md §3 (org repo)
  kind: gotcha
  genre: learnings
  lesson: >
    A worked example's own numbers can be wrong even when the surrounding design is right —
    "moving the endpoint to a different lane" is not the same claim as "the swept path no
    longer intersects," and only running the actual sweep function catches the gap between
    them. Trust the function's output over a hand-checked example, always.
  ground: >
    Charter §4.7's restage-by-route worked example (B: 3,4→5,0) does not actually clear A's
    sweep on an 8x5 grid with straight-line Bresenham reservation — B's own swept cells
    include (4,2), which A's sweep also holds for the same interval. Caught by this probe's
    own test suite (calendar.test.ts) failing on a worked-example assertion, then confirmed
    by a standalone `node -e` sweep dump before the example was corrected to a genuinely
    disjoint lane (column 7).
