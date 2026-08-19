---
sow: covers
project: ducktyper
n: 29
rev: 1
schema_rev: 17
created: 2026-08-19
updated: 2026-08-19
supersedes: 28
status: PROGRESS
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-covers-defect-pass-3
branch: feat/covers-v3-defect-pass-3
last_host: rodbot
last_head_work_repo: ffc1043c
requested_by: "ruling: 311"
resolved_by: null
done_when: |
  RULING-311 s3's three items, each with a real, behavioral ledger entry
  against a real re-render of the same 7-episode batch. PARTIALLY MET:
  item 1 landed and independently re-verified real (a genuine, tested
  improvement over the flat-fallback bug), but its own real re-render
  shows the 901/907/925 characterVariant collapse SURVIVES the fix --
  disclosed honestly below with before/after JSON+PNG evidence, not
  claimed as closed. Item 2 (scene-hero disable) found ALREADY FIXED on
  this worktree's own HEAD (ancestor commit 9fa4b8bf, RULING-303) --
  freshly re-verified with a real 7-episode re-render plus both binding
  assertion scripts (verify-no-panel-containers.mjs 15/15,
  verify-chrome-presence.mjs 15/15), no code change needed. Item 3
  (crop rules) NOT landed -- a real, reproduced crop violation is
  documented (930's book prop text cut mid-word at the frame edge,
  confirmed via a real characterOnly alpha-channel render showing fully
  opaque content flush to the last pixel column), but a safe, non-false-
  -positive post-render detector could not be built in the time
  available: the same opaque-at-edge alpha signature that flags 930
  also fires on a directly-viewed-CLEAN case (act-teaching/face-hero),
  because huge-cropped archetypes deliberately overflow the frame by
  design (archetypes.ts's own "cropped by frame edge" comment) --
  distinguishing a deliberate clean crop from a torn one needs either
  per-pose crop-safe-zone data (none exists anywhere in this codebase)
  or a more sophisticated shape-aware detector than was safe to ship
  uncalibrated, especially given RULING-311 s2's own adjacent lesson
  (an eyeballed-plausible detector read a false positive on 910's
  panel claim). Escalated below rather than forced.
restaufwand: 2   # item 3 (crop rules) fully open, needing either new
  # asset-authoring work (crop-safe-zone data) or a real design/
  # calibration pass a stream alone should not force. Item 1's own
  # residual 901/907/925 collapse: real, disclosed, honestly NOT closed
  # -- the fix is correct and shipped, but the underlying fallback-pose
  # vocabulary (4 poses total) is coarse enough that 3 of 7 real
  # episodes' content legitimately converges on the same best-match
  # pose (act-teaching's own tags include "coverage" AND "notation" --
  # both 901's and 907's and 925's real title text match on real
  # keywords, not a pillar-adjacent default). Whether to expand the
  # fallback pose vocabulary, or accept this as the honest ceiling of a
  # 4-pose fallback set, is a real design call, not chartered here.
next_three_acts:
  - "operator/Master ruling on item 3: authorize a per-pose crop-safe-
     zone data authoring pass (real new asset metadata, meaningful
     scope), OR authorize more calibration time for a shape-aware post-
     render detector (the naive alpha-opaque-at-edge signal alone false-
     -positives on confirmed-clean huge-cropped renders), OR accept
     RULING-311's crop claims as a lower-priority item given 15/15 clean
     on the two ALREADY-EXISTING, already-proven-calibrated assertions
     (panel, chrome) and re-scope this defect pass to close at 2/3 real"
  - "if item 3 is chartered again: start from this SOW's own real,
     reproduced 930 evidence (act-reading/face-hero/9x16, book prop text
     cut mid-word) and the characterOnly alpha-render technique
     documented below -- do not re-derive from scratch"
  - "separately, a real design call on item 1's OWN residual: is a
     4-pose fallback vocabulary (act-teaching/act-presenting/act-reading
     /default) enough long-term, or does RULING-311's own spirit (real
     content-to-pose matching) need more fallback poses authored so
     unrelated episodes stop legitimately converging on the same one"
ledger:
  - claim: item1-fallback-tier-band-real-fix-landed
    state: SHIPPED
    commit: "1396433a (fix), ffc1043c (lint-only follow-up on the same
      test file, ESLINT_STRICT caught 2 sonarjs warnings a plain
      lint:ci pass missed locally)"
    check: "Found this fix ALREADY WRITTEN, uncommitted, correct, in the
      worktree on arrival (a prior session's real work, per this
      dispatch's own framing) -- read the full diff myself before
      touching anything, independently confirmed the FALLBACK_TIER_BAND
      = 0.03 IEEE-754 reasoning against real Jaccard arithmetic
      (0.111 - 0.091 === 0.020000000000000004 in node), ran
      `npx vitest run packages/covers/src/coverFrame/gate/relevance.test.ts`
      independently (33/33 green, including 5 tests pinned to REAL
      901/907/917/925 tag data) before committing. Confirmed
      architecturally correct by direct read: enumerateCandidates
      (candidates.ts:192) consumes filterToRelevant's own output
      directly, so narrowing the fallback pool upstream is the right
      pipeline stage (not the DPP's own cost term, which is what
      RULING-311's phash hypothesis wrongly suspected -- see next ledger
      entry)."
    gate: "packages/covers full suite: 353/353 green
      (`npx vitest run packages/covers/src/`). Full monorepo `npm test`:
      every workspace passed, 0 npm errors. `npm run lint:ci` and
      `npm run typecheck`: clean across all workspaces. Real pre-push
      hook (ESLINT_STRICT=1, ran on `git push`): passed on the second
      commit after the lint-only fix."
  - claim: phash-dpp-hypothesis-independently-refuted
    state: CONFIRMED
    commit: N/A (investigation, no code change -- the hypothesis was
      already dead before this dispatch, per the dispatching agent's own
      prior Explore-agent finding; this ledger entry is MY OWN
      independent re-verification of that claim, read directly, not
      relayed)
    check: "Read gate/index.ts:1-40 directly: the module's own header
      states the two-stage design explicitly (DPP owns relevance-
      weighted diversity over DECLARED attributes; phash is a SEPARATE,
      later, rendered-pixel-only sanity filter, deliberately kept out of
      the DPP). Read gate/features.ts:31-77 directly: FEATURE_WEIGHTS.variant
      = 0.9 is the HIGHEST-weighted axis in the whole feature vector
      (archetype 1.0, hue 0.8, world 0.7, variant 0.9, expression 0.4,
      scaleClass 0.3 -- variant is second only to archetype), with a
      documented RULING-300-era fixture history (9/10 distinct variants
      at weight 0.6, 10/10 at 0.9). Read gate/dpp.ts:69-88 directly:
      kernelMatrix's own L_ij = q_i*q_j*exp(-d^2/2sigma^2) uses this
      feature vector, quality-weighted by the SAME relevance score the
      pool filter uses. Read gate/candidates.ts:255-266,298-317 directly:
      phashDistanceToRecent is render-score-only (post-DPP, post-render,
      one of 4 weighted terms picking among the DPP's own already-
      -diverse top-4 shortlist), never touches DPP ranking. Conclusion:
      the phash/DPP hypothesis a prior handover carried is dead, exactly
      as this dispatch's own relayed Explore-agent finding said -- I
      confirmed it myself against the real files rather than trusting
      the relay, per this whole session's own RULING-313 lesson."
    gate: "Direct file reads, file:line cited above. No test gate
      applicable (this is a code-reading confirmation, not a change)."
  - claim: item1-residual-901-907-925-collapse-honestly-disclosed-not-forced-closed
    state: PARTIAL
    commit: N/A (behavioral finding against the real, shipped fix)
    check: "Ran the real batch (`make episode-cover-batch
      only=901,907,925`, blocking, twice: once with relevance.ts
      reverted to the pre-fix HEAD content via `git show HEAD:...`
      restore -- no stash used, this repo's own stash-collision
      guardrail blocked `git stash` and named the correct alternative
      -- and once with the real fix restored) plus one real 7-episode
      run (901/902/907/910/917/925/930). BEFORE (pre-fix): pool size 4
      (full flat fallback) for 901/907/925, all three ship
      profrod:act-teaching. AFTER (post-fix, real v3-report.json):
      901 pool=1 (act-teaching, no other candidate existed to choose),
      907 pool=2 (act-teaching+act-reading), 925 pool=2 (same pair) --
      the DPP picked act-teaching in BOTH size-2 cases too. Viewed all
      three real PNGs directly (not just JSON): 901 and 907 are
      VISIBLY the same chalkboard/raised-arm pose despite different
      archetypes (face-hero vs text-hero) and worlds/hues; 925 also
      ships the same pose (chalk in raised hand). Root cause of the
      RESIDUAL collapse, confirmed by direct read of
      character-variant-tags.yaml:65: act-teaching's own tag set is
      [teach, explain, lesson, coverage, notation] -- 901's title
      ('Furniture, Fully Covered') matches on 'coverage', 907's title
      ('The Matrix Diagram Seam' + 'coverage' pillar-adjacent summary
      text) matches on 'coverage', 925's title ('Math That Speaks
      Itself') matches on 'notation'. This is NOT a rotated
      pillar-adjacent default (RULING-311's own done_when bar) -- it is
      three DIFFERENT episodes' real content each independently and
      correctly matching the SAME one of only 4 available fallback
      poses. Not forced closed: whether a 4-pose fallback vocabulary is
      an acceptable long-term ceiling, or needs expansion, is named as a
      real open design question in restaufwand/next_three_acts, not
      silently declared fixed."
    gate: "Real `make episode-cover-batch only=901,907,925` blocking
      runs (pre-fix and post-fix), real v3-report.json read both times,
      real PNGs viewed directly (901.png, 907.png, 925.png at
      $SA_MEDIA_ROOT/renders/covers-v3-phase23-batch/)."
  - claim: item2-scene-hero-disable-already-fixed-freshly-reverified
    state: SHIPPED (pre-existing, not this dispatch's own new work --
      re-verified fresh, not assumed)
    commit: "9fa4b8bf (ancestor of this worktree's base, RULING-303 --
      no new commit needed this round)"
    check: "RULING-311 s1 named a 'scene-hero void' on episode 910
      (Rod ~25-30% of frame against an empty gradient field). Checked
      whether this reproduces on the CURRENT worktree HEAD: (1) read
      archetypes.ts:35-115 directly -- ENABLED_ARCHETYPES already
      excludes literal scene-hero, enforced by
      assertSceneHeroGatedOnProps (throws if scene-hero is ever
      re-added without a worldHasEnoughProps predicate), tested at
      archetypes.test.ts:134-161, ran independently: 29/29 green.
      (2) Traced an initial object-hero tangent theory (same missing-
      -world-set-with-props dependency class) -- checked via a
      dedicated Explore sub-agent AND independently re-verified myself:
      object-hero's own `subject` slot has REAL content (CoverArchetype.tsx
      staged KandinskyObject, WorldScene.tsx), already fixed for a
      SEPARATE sparse-field defect at RULING-303 s3 -- not the
      mechanism. (3) Ran the real 7-episode re-render (901/902/907/910/
      917/925/930) fresh and viewed 910.png directly: real render shows
      Rod reading in a chair (split archetype this round, real content
      match, RULING-309-fixed KandinskyObject content behind him), no
      void, no empty-gradient-with-tiny-character pattern anywhere in
      any of the 7 real covers viewed. (4) Ran BOTH of this codebase's
      own binding, already-self-proven assertion scripts fresh via
      `npx tsx`: verify-no-panel-containers.mjs (RULING-309 item 3) --
      15/15 archetype x aspect combinations clean, self-proof passed
      both directions. verify-chrome-presence.mjs -- 15/15 clean,
      self-proof passed. Conclusion: item 2 is real, already fixed, and
      does not reproduce on this worktree's current HEAD -- most likely
      RULING-311's own review batch predates 9fa4b8bf on whatever
      branch/commit it was rendered from. No new code change was
      needed or made."
    gate: "`npx vitest run packages/covers/src/coverFrame/archetypes.test.ts`
      29/29 green. `npx tsx packages/covers/scripts/verify-no-panel-containers.mjs`
      exit 0, 15/15. `npx tsx packages/covers/scripts/verify-chrome-presence.mjs`
      exit 0, 15/15. Real 910.png viewed directly at
      $SA_MEDIA_ROOT/renders/covers-v3-phase23-batch/910.png."
  - claim: item3-crop-rules-escalated-not-forced
    state: ESCALATED
    commit: N/A (no safe fix found within reasonable effort; documented
      rather than guessed)
    check: "Found a REAL, reproduced crop violation, not assumed from
      RULING-311's own text: episode 930 (real re-render,
      face-hero/act-reading/9x16) shows the book prop's own title text
      ('The Joy of Teaching') cut mid-word at the frame's right edge,
      viewed directly at full resolution
      ($SA_MEDIA_ROOT/renders/covers-v3-phase23-batch/930.png, zoomed
      crop saved to scratchpad). Confirmed the underlying mechanism via
      a real characterOnly Remotion still (CoverArchetype.tsx:141-158's
      own documented alpha-channel render mode, the same one
      busyness.ts's characterAreaFraction already uses for
      faceAreaAt200px) -- for act-reading/face-hero/huge-cropped/9x16,
      alpha is FULLY OPAQUE (255) all the way to the last pixel column
      at the right frame edge, confirming real content is sliced with
      no soft cut-line taper. BUT: ran the identical characterOnly test
      against act-teaching/face-hero/huge-cropped/9x16 (a pose I had
      ALREADY directly viewed as visually clean in 901.png/907.png) and
      got the SAME fully-opaque-at-edge signature on BOTH left and
      right edges -- meaning a naive 'opaque alpha touches the frame
      boundary' detector produces a FALSE POSITIVE on a confirmed-clean
      case, because huge-cropped archetypes are DELIBERATELY designed to
      overflow the frame (archetypes.ts:203-204's own comment:
      'deliberately overflows past x=1/y=1... states the VISIBLE
      emphasis region, not a hard bounding box'). Distinguishing 930's
      real defect (an asymmetric prop's own readable text severed) from
      901/907's acceptable case (the character's own solid-fill body
      silhouette continuing past the frame by design) needs either
      real per-pose crop-safe-zone/content-bounds data (confirmed: NONE
      exists anywhere in this codebase -- checked characterRotation.ts,
      CharacterSticker.tsx, the raw profrod SVG assets themselves) or a
      genuinely shape-aware detector (distinguish readable-text/prop
      edges from body-silhouette edges), which is real, non-trivial
      calibration work I judged unsafe to ship rushed -- RULING-311 s2's
      own adjacent lesson (an eyeballed-plausible 910-panel claim did
      NOT survive Master's own two independent pixel checks) is a
      direct, on-point caution against shipping an uncalibrated
      detector that LOOKS right. Escalated in next_three_acts rather
      than forcing either a blind geometry tweak (touching
      OVERSCALE_HUGE / CharacterSticker.tsx's centering math blind,
      with no per-pose data to verify against, risks the exact class of
      regression covers-SOW-24 through 27's own careful, checkpointed
      fixes were designed to avoid) or an uncalibrated assertion script."
    gate: "No committed code for this item -- the check above IS the
      real, direct evidence (real render, real pixel values, real
      false-positive test against a real confirmed-clean case), kept
      here rather than a fabricated 'fixed' claim."
---

# SOW — covers, Rev 29 (third defect pass: item 1 real fix + honest disclosure, item 2 re-confirmed already-fixed, item 3 escalated)

## What this dispatch found on arrival

The worktree already carried real, good, uncommitted work: `relevance.ts`'s
fallback-tier-band fix (`FALLBACK_TIER_BAND = 0.03`), including a genuine
IEEE-754 float-precision catch. Read the full diff before touching
anything, independently re-derived the float arithmetic
(`0.111 - 0.091 === 0.020000000000000004` in node), ran the test file
myself (33/33 green) before committing it as `1396433a`. A second commit
(`ffc1043c`) fixed two `sonarjs/no-duplicate-string` warnings the real
pre-push gate (`ESLINT_STRICT=1`) caught in the new test file's own
literals — a plain `lint:ci` pass without that env var had missed them
locally; the real `git push` gate is what actually caught it.

## The phash/DPP hypothesis: independently re-confirmed dead

A prior handover carried an unverified hypothesis that `phashDistanceToRecent`
(rendered-pixel similarity) rather than the DPP's own `characterVariant`
onehot term was the real reason 901/907/925 collapse. This dispatch's own
spawning agent relayed an Explore-agent finding that the hypothesis was
already dead. I did not trust that relay — I read `gate/index.ts`,
`gate/features.ts`, `gate/dpp.ts`, and `gate/candidates.ts` directly myself
(file:line citations in the ledger above) and independently confirm: the
DPP's feature vector already carries `characterVariant` at the HIGHEST
tuned weight (0.9, second only to archetype's 1.0), phash is deliberately
kept out of the DPP as a separate post-render sanity filter, and this
architecture is unchanged and correct. The hypothesis is dead, confirmed
twice now, by two independent reads.

## Item 1: real fix, real residual, disclosed honestly

The fallback-tier-band fix is real, correct, and shipped. It changes real
behavior for the better: before the fix, EVERY fallback-tier episode
(6 of 7 in the real batch) drew from the exact same undifferentiated
4-pose set; after the fix, the pool narrows to a real, content-ranked
1-2 candidate band per episode.

**But the specific 901/907/925 collapse this dispatch was asked to
chase does not disappear.** Real before/after data:

| Episode | Pre-fix pool | Pre-fix ship | Post-fix pool | Post-fix ship |
|---|---|---|---|---|
| 901 | 4 (flat) | act-teaching | 1 | act-teaching |
| 907 | 4 (flat) | act-teaching | 2 (act-teaching, act-reading) | act-teaching |
| 925 | 4 (flat) | act-teaching | 2 (act-teaching, act-reading) | act-teaching |

All three PNGs were viewed directly (not just JSON) — 901 and 907 are
visibly the same chalkboard/raised-arm pose. The root cause of this
RESIDUAL collapse is real and traced: `act-teaching`'s own tag set
(`character-variant-tags.yaml:65`) is `[teach, explain, lesson, coverage,
notation]` — 901's "Furniture, Fully Covered" and 907's "Matrix Diagram
Seam" both genuinely match on "coverage"; 925's "Math That Speaks Itself"
matches on "notation". This is real content matching, not a generic
pillar-adjacent default (the bar RULING-311's own done_when actually
names) — but it is still three different episodes converging on the same
one of only 4 available fallback poses. Whether that is an acceptable
ceiling for a 4-pose vocabulary or needs more fallback poses authored is
a real design question, named in `next_three_acts`, not silently declared
fixed and not forced into a further code change without that call.

## Item 2: already fixed, freshly re-verified, no new work needed

RULING-311's own "910 scene-hero void" observation does not reproduce on
this worktree's current HEAD. `scene-hero` has been excluded from
`ENABLED_ARCHETYPES` since ancestor commit `9fa4b8bf` (RULING-303),
enforced by a throwing assertion, tested 29/29 green. A same-shaped
`object-hero` tangent theory was checked and ruled out (that archetype's
own subject slot has real, already-fixed content per RULING-303 §3). A
fresh real 7-episode re-render's own 910.png shows no void. Both of this
codebase's binding pixel-level assertions
(`verify-no-panel-containers.mjs`, `verify-chrome-presence.mjs`) re-ran
clean, 15/15 each. No new commit was needed for this item — it is
recorded as re-confirmed, not silently assumed from the charter's own
framing.

## Item 3: a real defect found, escalated rather than forced

A genuine, reproduced crop violation exists: episode 930's book-prop text
("The Joy of Teaching") is cut mid-word at the frame's right edge, with a
`characterOnly` alpha-channel render confirming fully-opaque content
reaching the very last pixel column (a real "torn" edge, no soft
cut-line taper). But the same alpha-opaque-at-edge signal ALSO fires on
`act-teaching`/`face-hero`, a case already directly confirmed visually
clean — because huge-cropped archetypes deliberately overflow the frame
by design. A safe, non-false-positive detector needs either real
per-pose crop-safe-zone data (none exists anywhere in this codebase) or
real shape-aware calibration work. Given RULING-311 §2's own adjacent
lesson — an eyeballed-plausible detector produced a false read on the
910-panel claim, caught only by careful independent verification — I am
not shipping an uncalibrated detector or a blind geometry tweak. Escalated
in `next_three_acts` for a real ruling on scope (new asset-authoring pass
vs. more calibration time vs. re-prioritizing this defect pass to close
at 2/3 real items).

## Gate

`npx vitest run packages/covers/src/` — 353/353 green. Full monorepo
`npm test` — every workspace passed, 0 npm errors. `npm run lint:ci`,
`npm run typecheck` — clean. Real pre-push hook (`ESLINT_STRICT=1`) ran
on `git push` and passed on the second commit. `dt verify`'s own
`sfx-enum-check` and `capabilities-check` steps fail — confirmed via a
disposable `git worktree add` at this branch's own base commit
(`f137d75f`) that both failures are PRE-EXISTING and unrelated to any
covers work in this dispatch (sfx/capabilities census drift, untouched
by any of my changes).

## What's next

Branch pushed (`feat/covers-v3-defect-pass-3`, RULING-007 clearance).
Not merged — Master's own act. Real open items: item 3 needs a ruling on
scope before more work is safe to force; item 1's own residual collapse
needs a design call on fallback-pose vocabulary size, named but not
chartered here.

— ducktyper covers stream (AGENT, RULING-206), 2026-08-19
