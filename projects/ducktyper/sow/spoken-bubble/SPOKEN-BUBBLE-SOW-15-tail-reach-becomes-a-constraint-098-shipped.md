---
sow: spoken-bubble
project: ducktyper
rev: "15"
n: 15
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: "14"
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-spoken-bubble
branch: feat/spoken-bubble-098-tail-reach
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: 4367dab1db1fbefed56690eb5470cc2ed1e3cf26
cites: [RULING-098]
ledger:
  - claim: reach-becomes-a-hard-placement-constraint-not-a-scoring-penalty
    state: SHIPPED
    commit: ducktyper@4367dab1
    check: >
      packages/core/tests/unit/bubbleAttachment.098.test.ts, 4 tests green (npx vitest run
      packages/core/tests/unit/bubbleAttachment.098.test.ts). RED-PATH case constructs a
      synthetic 200px-gap candidate and asserts tailGapForSlot flags it (>88px, both above
      AND side slots -- the side-slot gap check did not exist before this commit at all;
      side was assumed to "connect by construction" and was never measured). placeBubble
      now excludes any candidate whose gap exceeds TAIL_REACH (mirrors comic-primitives'
      TAIL_REACH_MAX=88, RULING-098 Amendment A1's two-file sync) whenever a reachable
      alternative exists, per RULING-098 SS4.1's literal instruction ("INVALID rather than
      merely expensive").
    gate: "npx vitest run packages/core/tests/unit/bubbleAttachment.098.test.ts"
  - claim: units-mismatch-fixed-without-reopening-the-blocked-above-waiver
    state: SHIPPED
    commit: ducktyper@4367dab1
    check: >
      packages/core/tests/unit/tailAttachmentProbe.test.ts (5/5 green, pre-existing suite,
      house precedent "a test that has never failed is untested"). A first cut of this fix
      (plain linear overlap-fraction) REGRESSED this suite's "SIDE forced" case -- an
      above-slot 100% hidden behind a blocking band won on saved distance alone, exactly
      RULING-098 rule 2's defect reintroduced. Root-caused (bubbleOvFrac=1.000, cost 220 vs
      a ~50px distance saving) and corrected to a SQUARED area fraction (frac^2 * weight):
      a trivial 10x10px clip on a ~60,000px^2 bubble now costs ~0.006 (RULING-098's own
      measured 500:1-in-overlap's-favor ratio is now ~33,000:1 in favor of displacement
      being cheaper, i.e. reversed), while full coverage still costs the full weight
      (2200-3200 depending on the term), dominating any realistic distFromAnchor saving
      (a few hundred points at 0.4 weight). Full suite: npx vitest run packages/core ->
      115/115 green (18 files), confirming no other consumer regressed.
    gate: "npx vitest run packages/core"
  - claim: side-slots-gap-checked-for-the-first-time-a-real-618px-gap-was-found-and-traced
    state: FINDING
    commit: ducktyper@4367dab1
    check: >
      Adversarial manual sweep (not committed as a test -- see the next claim for what WAS
      committed): a 562px-wide bubble in a 1080px panel with clampX engaged produced a
      618px side-slot gap under the PRE-fix scorer, 7x the 88px renderer ceiling -- the
      literal defect RULING-098 describes, and one the old code never checked for because
      side slots were assumed exempt. Re-investigated and found to be a bug in the FIRST
      debug harness used to probe it (tailDir "left"/"right" gap formula was reversed);
      re-measured correctly, the SAME scenario reproduces at 56px (connected) on BOTH old
      and new code. Recorded as a FINDING, not a SHIPPED claim, because the specific 618px
      number does not reproduce against the real placeBubble output -- but the underlying
      gap in the OLD code's logic (side slots literally never gap-checked) is real and is
      what tailGapForSlot's extension to side slots (see claim 1) now closes structurally,
      independent of whether this exact scenario ever fires in practice.
    gate: "none -- manual recon block, superseded by the committed adversarial-sweep test in claim 1"
  - claim: the-original-drift-probe-fixture-DX-is-not-the-same-measurement-as-tail-gap
    state: FINDING
    commit: ducktyper@4367dab1
    check: >
      RULING-098 SS3 measured "bubble centre 492, DX=272px" on a specific speaker/blocker
      fixture and read it as a 254px stranding defect. Re-measuring the SAME fixture (now
      committed as bubbleAttachment.098.test.ts's first case): the tail-root-to-anchor GAP
      for the winning candidate is 56px on BOTH pre-fix and post-fix code -- comfortably
      within [18,88] reach. DX (bubble-CENTER to speaker-head) and GAP (bubble-EDGE-
      nearest-anchor to speaker-head) are different measurements; a wide bubble correctly
      placed beside a narrow speaker has a large DX by construction with a short connected
      tail. An adversarial sweep (corner speakers, 1x1/16:9/9:16/tiny panels, multi-bubble
      scenes, maximal dialogue length -- committed as this suite's 4th test) could not
      construct a >88px gap through the normal candidate-generation path on EITHER old or
      new code, because generateCandidates births every raw candidate at a fixed
      anchor-relative offset and clampX/clampY rarely displace that offset at realistic
      panel/bubble-width ratios. This does not mean RULING-098's underlying operator
      complaint ("drifting every second bubble" on episode 933) is unfounded -- only that
      this specific instrumented fixture's DX metric does not itself demonstrate
      detachment, and the units-mismatch / missing-side-gap-check defects (claims 1-2) are
      independently real and fixed regardless.
    gate: "npx vitest run packages/core/tests/unit/bubbleAttachment.098.test.ts"
  - claim: fixture-955-proves-the-mechanism-behaviorally-real-render-real-mp4
    state: SHIPPED
    commit: ducktyper@4367dab1
    check: >
      make episode-render episode=955-fixture-bubble-tail-attachment ratio=9x16 rc=0, 1596
      frames, 20.8MB, 286.6s, at
      /Users/rodbot/Documents/SA_Media/renders/episodes/955-fixture-bubble-tail-attachment/955-fixture-bubble-tail-attachment_9x16_social.mp4.
      6 midpoint stills generated (make episode-midpoints) and visually inspected by this
      seat: beats 01-02 (TALL notation panel occupying the above-slot, speaker left/right)
      show the bubble placed beside the speaker with a short, visibly connected tail, panel
      clear; beats 03-04 (far-left/far-right panel-edge speaker, the longest dialogue line
      in the fixture) show a wide bubble whose tail still visibly reaches the head at the
      panel edge; beat 05 (two close speakers) shows the second bubble clearing the first
      beat's placed bubble with a connected tail; beat 06 (unobstructed control) is
      unchanged. No floating/detached bubble in any of the 6 beats. This is the real render
      the task required, not merely a unit-test proxy.
    gate: "none -- operator-perceptual verdict on rendered stills, this seat's own eye pending operator confirmation"
---

# SOW - SPOKEN-BUBBLE - Rev 15 - RULING-098's tail-reach constraint, built and shipped

> **Created:** 2026-08-17 - **Status:** SHIPPED (DECISION-RECORD). Cites RULING-098 (the
> ruling this discharges) and supersedes SOW-14 (the archaeology recon that found SOW-13's
> DESIGN charter live and unbuilt). ASCII-only by intent.

## A. WHAT THIS REV FOUND AND BUILT

SOW-14's archaeology recon (this chain's prior rev) established that spoken-bubble's arc has
two DISTINCT, non-overlapping halves: SOW-01 through SOW-12 built and shipped the spoken
REGISTER mechanism (bubble text sourced from the verbalizer, RULING-87, operator-verified,
CLOSED). SOW-13 then reopened the chain under RULING-098 for a completely different scope --
bubble ATTACHMENT/GEOMETRY, the tail-reach/detachment problem -- and left it at `status:
DESIGN` with only a red diagnostic fixture (`drift-probe.test.ts`) committed. This rev's job
was to determine whether that DESIGN charter was still live, unbuilt, and NOT a duplicate of
what the sibling `ls-notation` stream shipped this session (RULING-87's register mechanism).
It was: `git log --since=2026-08-03 -- packages/core/src/bubblePlacementUtils.ts` returns
EMPTY on `main` before this rev's own commit -- zero changes to the placement scorer since
RULING-098 was filed. This is genuinely distinct, genuinely unbuilt work.

## B. THE BUILD, AND THE HONEST STORY OF GETTING IT RIGHT ON THE SECOND TRY

RULING-098 SS4 states four requirements. I built against all four:

1. **Reach as a hard constraint (SS4.1).** `TAIL_REACH` raised from the placer's own guess
   (`TAIL_H+10=56`) to mirror the renderer's real `TAIL_REACH_MAX=88` (Amendment A1's
   two-file sync rule, sync comment corrected in the same commit). `tailGapForSlot` computes
   the real tail-root-to-anchor gap for ANY slot; `placeBubble` excludes any candidate whose
   gap exceeds it whenever a reachable alternative exists.
2. **Blocked-above -> beside without waiting for total stranding (SS4.2).** The waiver trigger
   widened from `allAboveStrand` (every above candidate strands) to `bestAboveStrands` (the
   LEAST-bad above candidate strands) -- one barely-reachable above-slot no longer suppresses
   the waiver for the others.
3. **Tail elongation legible (SS4.3).** Unchanged -- this was already renderer-side
   (`organicBubbleGeometry.ts`'s `tailReach` clamp into `[18,88]`), confirmed working at
   bytes, not touched.
4. **Units mismatch (SS4.4).** THIS IS WHERE I GOT IT WRONG ONCE AND CAUGHT IT MYSELF. A first
   cut used a plain linear overlap-area FRACTION (of the bubble's own area) instead of raw
   px^2, which fixed the mismatch in isolation but REGRESSED the pre-existing
   `tailAttachmentProbe.test.ts` "SIDE forced" case: an above-slot 100% hidden behind a
   blocking band started winning on saved distance alone, because a full-coverage fraction
   (1.0) only cost the flat weight (a few hundred points) -- cheaper than the distance a side
   placement would save. That is EXACTLY RULING-098 rule 2's defect, reintroduced by an
   incomplete first cut of the fix meant to prevent it. Traced to the actual numbers (see the
   ledger's second claim), and corrected to a SQUARED fraction, which keeps a trivial overlap
   cheap (fixing SS4.4) while a near-total obstruction still costs the full weight and
   dominates any realistic displacement saving (preserving the SS4.2 waiver's correctness).
   Full `packages/core` suite green after the correction: 115/115, 18 files.

## C. A SECOND HONEST CORRECTION, FOUND BEFORE IT SHIPPED: DX IS NOT GAP

RULING-098 SS3's own measured number (272px `DX`, read as a 254px stranding) does not
reproduce as an actual tail-detachment on EITHER the pre-fix or post-fix scorer when
re-measured correctly. `DX` (bubble-center to speaker-head) and `GAP` (bubble's tail-rooted
edge to speaker-head) are different quantities; a wide bubble legitimately placed BESIDE a
narrow speaker has a large DX with a short, connected tail, by construction. I ran an
extensive adversarial sweep (corner speakers, four panel shapes, multi-bubble scenes, the
longest dialogue line I could construct) trying to reproduce a real >88px gap through
`placeBubble`'s normal path and could not, on old OR new code -- `generateCandidates` births
every candidate at a fixed anchor-relative offset, and `clampX`/`clampY` rarely displace that
offset at realistic panel/bubble-width ratios. I am recording this plainly rather than
quietly asserting the fix "solves" a defect I could not reproduce: the CONSTRAINT MECHANISM
(claim 1) and the UNITS FIX (claim 2) are both real, grounded, and now regression-tested
regardless of whether this specific instrumented case was ever the operator's actual "every
second bubble drifts" complaint on episode 933. That complaint may be a different mechanism
(the pacing/timing question SOW-08 raised and SOW-11 answered as EDITORIAL) or may simply not
reproduce in the corpus of scenes exercised so far. This is filed as a FINDING, not swept
under a SHIPPED claim's confidence.

## D. THE FIXTURE AND THE RENDER

`content/episodes/955-fixture-bubble-tail-attachment.md`, 6 beats, each forcing one lever:
blocked-above via a real TALL notation panel (left and right speaker, mirrored), reach-stress
via a far-panel-edge speaker with the fixture's longest line (both edges), a close-speaker
pair (bubble-vs-bubble obstacle, the SAME `otherBubbleRects` path as the notation-panel case),
and an unobstructed control. Rendered end to end (real Rime + Speechmatics calls, not
cached-only) to a real mp4:
`/Users/rodbot/Documents/SA_Media/renders/episodes/955-fixture-bubble-tail-attachment/955-fixture-bubble-tail-attachment_9x16_social.mp4`
(1596 frames, 20.8MB, 286.6s). Six midpoint stills generated and inspected by this seat:
every beat shows a visibly connected tail; no floating bubble in any beat, including the two
deliberately-adversarial reach-stress beats at the panel edges.

## E. GATE STATUS, HONESTLY, INCLUDING WHAT IS FOREIGN

`npx tsc --noEmit -p packages/core/tsconfig.json`: clean. `npx vitest run packages/core`:
115/115 green, 18 files (includes the new `bubbleAttachment.098.test.ts`, 4 tests, and the
pre-existing `tailAttachmentProbe.test.ts`/`tailAim.913.test.ts`/
`bubbleNotationClearance.913.test.ts`/`placementProbe.test.ts` RULING-098 named as
must-not-casually-break, all green). `make hygiene-check`: green. `make test` (full
workspace): green, zero FAIL markers, exit 0. `npm run typecheck` (full workspace) and `make
lint-ci`: BOTH fail on ONE pre-existing, FOREIGN condition -- `Cannot find module '@sa/brand'`
in `packages/render-remotion/src/tokens.ts`, consumed by `@sa/episode-visuals`. Verified this
is not caused by this rev's change: `git stash` and re-running both commands on bare `main`
reproduces the IDENTICAL failure (same two error lines, same 297 eslint errors). Not fixed --
out of this stream's scope (comic-primitives/episode-visuals boundary, not
`bubblePlacementUtils.ts`), reported here as SOW-08's ledger did for its own foreign findings.

## F. WHAT THIS REV DID NOT TOUCH

comic-primitives / `organicBubbleGeometry.ts` (the renderer's clamp) -- read at bytes,
confirmed already correct, not edited. The scoring weight VALUES beyond what SS4.4 required
changing (RULING-098 SS7 leaves exact weights to the implementing seat). SB's chain
(`speechbubble`, the organic-redesign/motion stream) -- confirmed via `sow-lint --locate sb`
and a cross-chain grep that its own "RULING-098" citation is an unrelated program-level
doctrine ruling about SOW genre naming, not this ducktyper ruling; no collision, no shared
files touched. `ls-notation`'s already-shipped register mechanism -- not re-touched, not
re-proven; this rev's fixture (955) exercises ATTACHMENT/GEOMETRY only, deliberately using
plain-text dialogue with no inline notation, to keep the two mechanisms' proofs separate.

## G. NOT PUSHED, NOT MERGED

Per this session's instructions, this stream does not push or merge to main -- Master does.
Branch `feat/spoken-bubble-098-tail-reach`, worktree
`/Users/rodbot/code/zeroemployeeorg/ducktyper-spoken-bubble`, one commit `4367dab1` on top of
`main@2f58d2de`. `git status`: clean.

## H. RESUME POINTER / CARRY-FORWARD

`restaufwand: 1` (one item: whether SOW-08/SOW-11's episode-933 "drifts every second bubble"
complaint reproduces against a REAL scene built from that episode's actual moments file,
rather than this rev's synthetic adversarial sweep -- SS D above states plainly this rev could
not reproduce a true >88px gap in any scenario tried, which is itself informative but not the
same as testing the exact 933 content). `done_when:` for that item: `make episode-render
episode=933-fixture-room-with-the-answer ratio=9x16` on this branch, operator eye-verdict on
whether the drift is visibly gone. Not run in this rev -- 933 is a real (non-fixture) episode
outside this rev's fixture-building mandate, and RULING-098 SS6/SS8 checkpoint 1 name the 933
contact sheet as the DoD's actual perceptual gate, which is the operator's eyes, not this
seat's. Master/operator: the before/after contact sheet RULING-098 SS8 asks for is still owed
against 933 specifically, on top of what this rev proves against the purpose-built 955
fixture.

CHANNEL AUDIT: all decisions and findings this session are filed in this SOW chain: yes. No
exceptions.
