---
sow: open-stream-portfolio
n: 4
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-09-04'
updated: '2026-09-04'
genre: sow
done_when: 'DuckTyper PR #125 is independently reviewed and merged at the reviewed
  exact head; Operator approves or rejects the exact code-motion MP4 for indentation,
  wrapping, containment, scrolling, and phone readability.'
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator:2026-09-04-booster-code-formatting-render
---

# SOW-04: Booster code motion review

## Problem

The Operator approved the Booster Jet TV's prose-motion treatment and requested
a real code render before accepting code formatting. The production wrapper
bounded code horizontally, but its whitespace behaviour had not been graded in
motion. The first successor render exposed two distinct defects: continuation
lines lost their source indentation in the layout algorithm, and the SVG review
instrument collapsed leading spaces even where production React would preserve
them. That first MP4 was evidence of the defects, not an acceptance candidate.

## Desired invariant

Code formatting and its evidence agree. Wrapped continuation lines retain the
original line's indentation, every output row remains within the 18-column
budget, SVG review text preserves whitespace exactly, and the review artifact
shows a complete deterministic vertical cycle through the same data surface the
approved prose path uses.

## Approach

- DuckTyper commit `1b9fe4b1affbb16341ff1c51c9e33926322ad1fd`
  preserves each source line's indentation on its wrapped continuation rows.
  A focused fixture pins `  const proof = await verify();` to
  `  const proof =` followed by `  await verify();`, with both rows at or below
  18 columns.
- The SVG review overlay now declares preserved XML whitespace. The earlier
  video and the corrected video have different hashes, demonstrating that the
  evidence path changed rather than merely its manifest.
- The review instrument accepts either the prose or code display and emits a
  separate full-cycle code MP4. It continues to animate all four previously
  approved propeller-jet SVG cels.
- The corrected sample renders 10 code rows at 18px in the actual 285 by 211
  CRT region, with 31.35px side padding and 14.22px estimated right slack. Its
  deterministic scroll cycle is 188 frames at 30fps, or 6.266667 seconds.

## Evidence

- DuckTyper PR #125 is open at exact head
  `1b9fe4b1affbb16341ff1c51c9e33926322ad1fd`.
- Focused strict lint, 11 tests, and both affected package typechecks exited 0.
  `make verify` then exited 0, followed by the exact-commit pre-push gate at
  exit 0 before origin accepted the branch.
- Corrected code video:
  `/Users/rodbot/Documents/SA_Media/renders/zeroemployeeorg/props/booster-jet-tv-data-surface/20260904043745/booster-jet-tv-code-scroll-preview.mp4`.
- The video probes as H.264, 620 by 620, 30fps, 188 frames, 6.266667 seconds,
  SHA-256 `5b43451d56b1cbdc8891ad20d2e0b9beeb2e12a57d2b924e5c9e58170fb9a799`.
  Its adjacent `manifest.json` records the exact lines, metrics, scroll state,
  input SVG hashes, and both prose and code preview identities.
- No paid provider call was made.

## Done when

- Sparring independently reviews DuckTyper PR #125 at its exact current head;
  Master merges only the reviewed bytes.
- Operator approves or rejects the corrected code MP4 for indentation, line
  breaking, horizontal containment, scroll pacing, and phone readability.
- Any further formatting choice—such as syntax highlighting—starts as a named
  successor rather than being inferred from this review.
