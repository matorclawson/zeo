- date: 2026-08-16
  stream: spokenform
  sow-ref: spokenform-SOW-1-archaeology-recon.md
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    When a transform can only be applied to one of several producers that
    converge on a shared consumer, split the deliverable along two axes: a
    fail-closed GUARANTEE at the convergence point (complete across every
    producer, even unhandled ones) and the TRANSFORM itself (partial,
    shipped for the demonstrated producer first). A hard-fail on the
    uncovered producer is a complete cut, not a leaky partial one.
  ground: >
    SOW-phase-sp-spoken-form-rev-b1.md:26-29 — the verbalizer could only run
    at the speech producer (05.5-translate), but a second producer
    (05.4-narrate-code) also wrote the same field; the fix was a
    denominator-independent guard at the shared consumer (synth) that
    hard-fails ANY leak from either producer, while verbalization coverage
    stayed partial.

- date: 2026-08-16
  stream: spokenform
  sow-ref: spokenform-SOW-1-archaeology-recon.md
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A ruling that folds deferred work into a later build ("Q3: CONFIRMED,
    separately tested") needs its own delivered-or-not receipt in the
    closing document, or it silently reverts to "deferred" with no record
    of why the ruling wasn't executed. Absence from a "what shipped" list
    is not the same as an explicit descope.
  ground: >
    SOW-phase-sp-spoken-form-rev-e-stage2-buildplan.md:12 ruled the
    code-narrated fold into stage 2's scope; rev-g-stage2-verdict.md:139
    and phase-sp-HANDOVER.md:136-138 both still list it "deferred" after
    the stage-2 tarball landed, with no document in between stating the
    ruling was reversed.

- date: 2026-08-16
  stream: spokenform
  sow-ref: spokenform-SOW-1-archaeology-recon.md
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A code-trace-derived "this must now be correct" claim is not a
    substitute for a fresh render, even when the trace is right about the
    mechanism — a stale artifact (an old screenshot, an old assumption
    about what a sibling field carries) can make the trace's conclusion
    false in practice. The render is the verdict; a claim closed by
    reading code but never re-rendered is asserted-unverified.
  ground: >
    SOW-phase-sp-spoken-form-rev-c-stage1-close.md:30-32 declared "the
    caption is correct by ruling" from a trace of BubbleDispatcher's
    source; rev-g-stage2-verdict.md:113-119 found the live bubble still
    printed raw $Q$ — the verbalizer touched the voice field, not the
    caption's display field, and no one re-rendered to check.
