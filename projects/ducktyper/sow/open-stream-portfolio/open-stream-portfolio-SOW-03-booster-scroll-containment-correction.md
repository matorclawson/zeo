---
sow: open-stream-portfolio
n: 3
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-09-04'
updated: '2026-09-04'
genre: sow
done_when: 'DuckTyper PR #124 is independently reviewed and merged at the reviewed
  exact head; Operator approves or rejects the full-cycle Booster Jet TV MP4 for horizontal
  containment, vertical readability, motion pacing, and in-universe fit.'
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator:2026-09-04-booster-scroll-and-horizontal-containment
---

# SOW-03: Booster scroll containment correction

## Problem

The Operator accepted the Booster Jet TV's propeller-jet art and in-universe
language, then rejected two display behaviours in the SOW-02 review artifact:
long prose did not move vertically when its full content exceeded the CRT, and
the second-row code sat beyond a comfortable right margin. Static paging hid
the travel path and used padding too narrow to be pleasant on a phone.

## Desired invariant

All authored display bytes remain inside a measured horizontal safe region.
Overlong content traverses every line vertically, with readable holds at both
ends and no discontinuous loop jump; content that fits does not move. The same
runtime path handles prose and code, and the animated review artifact exposes a
complete cycle rather than asking the Operator to infer motion from stills.

## Approach

- DuckTyper commit `9e675f07fef30aef343f54e2da414c4dd58b93fa`
  replaces runtime page switching with a deterministic four-phase scroll:
  start hold, forward travel, end hold, and return.
- The actual 285 by 211 CRT receives 11 percent horizontal padding on each
  side (31.35 pixels) and 8 percent vertical padding. Both content types wrap
  at 18 characters; code prefers whitespace boundaries before it must split an
  unbroken token.
- Font size derives from usable dimensions rather than the outer box. The
  conservative width estimate leaves 26.46 pixels of right slack for the code
  fixture and 6.3 pixels for the longest prose line.
- Content overflow is derived from line count, font size, line height, and the
  padded viewport. Travel is 0.5 pixels per frame with 45-frame endpoint holds;
  fitting content takes the stationary branch.
- Unit and dispatcher tests cover boundary-aware code wrapping, horizontal
  slack, fitting content, all motion phases, and rendered transform metadata.
  The review instrument emits a static containment sheet plus a 368-frame,
  30-fps H.264 MP4 containing one full prose cycle while the four genuine SVG
  art cels continue animating.

## Evidence

- DuckTyper PR #124 is open at exact head
  `9e675f07fef30aef343f54e2da414c4dd58b93fa` and cross-references coordination
  issue #412.
- `make verify` exited 0 on the working tree. The mandatory pre-push gate then
  repeated strict lint, every workspace typecheck, and the complete test matrix
  against the exact committed bytes and exited 0 before origin accepted them.
- Focused coverage is 10 passing tests across `PropDisplay` and the Booster
  dispatcher. The four input cels retain their previously reviewed SHA-256
  identities.
- Review artifacts:
  `/Users/rodbot/Documents/SA_Media/renders/zeroemployeeorg/props/booster-jet-tv-data-surface/20260904023932/booster-jet-tv-data-surface-review.png`,
  `/Users/rodbot/Documents/SA_Media/renders/zeroemployeeorg/props/booster-jet-tv-data-surface/20260904023932/booster-jet-tv-scroll-preview.mp4`,
  and the adjacent `manifest.json`.
- The MP4 probes as 620 by 620, 30 fps, 368 frames, 12.266667 seconds, SHA-256
  `d2c161cbe0f2884ebf802f1d03cb1296e504047c6cc0de3c856099ef2f47cec5`.
- Master and Sparring were assigned independent work on issue #412 before the
  implementation began. Master owns canonical brand-font byte and release-route
  recon. Sparring owns adversarial mobile containment and full-cycle grading,
  followed by exact-head review.

## Done when

- Sparring or another independent GitHub subject reviews DuckTyper PR #124 at
  its current exact head, and Master merges only reviewed bytes.
- Operator approves or rejects the complete MP4 for horizontal containment,
  vertical readability, motion pacing, and the already-positive in-universe
  fit.
- No generic Nano Banana or Recraft provider call begins until this perceptual
  boundary closes. No provider credits were spent in this correction.
