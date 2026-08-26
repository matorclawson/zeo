---
sow: bubble-reveal-precision
n: 1
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-08-26'
updated: '2026-08-26'
genre: sow
done_when: the shared transcript gate and acceptance-still generator sample the first renderable frame at or after logical bubble completion, with E04 and synthetic boundary regressions passing
restaufwand: 0
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: 'master: bubble_reveal_precision'
depends_on:
  - "ruling: RULING-381"
  - "ruling: RULING-382"
---

# SOW-01: renderable bubble-reveal hold frames

## Finding

`revealCompleteMs` correctly returns continuous IR milliseconds, while Remotion
only draws integer frames. Both the transcript gate and the acceptance-still
generator treated that continuous value as if it were itself drawable. A rounded
frame can therefore precede logical completion: E04 hook-04 resolves to 14180ms,
but frame 425 at 30fps is 14166.667ms and remains partially revealed.

## Generic repair

Add shared `frameAtOrAfterMs` and `frameToMs` helpers beside the shared
bubble-reveal timing. The transcript gate validates the first actual frame at
or after logical completion and fails if that frame is outside the bubble's
visible window. The still generator uses the same upward quantization. No
episode IDs, content strings, coordinates, placement rules, or exceptions are
introduced in production code.

## Falsification criteria

The repair is wrong if either condition occurs:

1. A logical completion between frames selects its preceding frame.
2. A selected frame is at or after `hideMs` yet the transcript gate reports a
   pass.

## Evidence

- `packages/core/tests/unit/bubbleReveal.test.ts` includes the real E04
  hook-04 timing and a synthetic just-after-frame-boundary case.
- Focused `@sa/core` unit tests and strict lint pass.
- Repository-wide comic-episodes typecheck is independently blocked on the
  pre-existing missing `shiki` install/type resolution in
  `packages/episode-compiler`; this stream made no dependency or compiler
  changes.

## Handover

DuckTyper branch `stream/bubble-reveal-precision-20260826` contains the scoped
repair and must be integrated only through the active Master session branch.
This change is a generic RULING-381-compatible timing contract; it makes no
perceptual or release claim.
