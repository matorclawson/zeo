---
sow: comic-slides-bubbles
project: ducktyper
n: 25
rev: 1
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 24
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-comic-slides-expressions
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: stream/comic-slides-expressions-fonts-bake-chrome
last_host: rodbot
last_head_work_repo: 7fc8a6c8
requested_by: "RULING-332 items 3 (bakeBubble union, pass2-on-baked-
  polygons, stale-layout hash gate) and 4 (one-hand chrome ink),
  binding order item 1 -> 2 -> 3 -> 4, resumed per comic-slides-bubbles-
  SOW-24's own next_three_acts after Master's independent re-verify and
  merge of items 1-2 to ducktyper main"
resolved_by: null
status: PROGRESS
lifecycle: DECISION-RECORD
done_when: "N/A for this filing's own item-3/item-4 claims (SHIPPED,
  proven below, both committed on this branch, not yet merged to
  ducktyper main) -- restaufwand is the merge itself plus one honestly-
  disclosed cosmetic gap"
restaufwand: 1   # the merge to ducktyper main (Master's own act per
  # RULING-007 -- this stream pushes its own branch, does not merge) plus
  # one disclosed, real, non-blocking gap: S3's own body/bubble overlap
  # sits at H11's own 35% ceiling (legal, not a defect) but reads
  # visually tight -- see the S3 finding below.
next_three_acts:
  - "Master: independently re-verify (fresh test run + gate-script
     execution against real repo state, per this chain's own SHIPPED-
     must-prove-behavior discipline) before merging -- this filing's own
     ledger below documents exactly what was run and how, but per
     comic-slides-bubbles-SOW-24's own precedent Master re-runs it
     directly rather than trusting the citation alone."
  - "Once merged: RULING-332's own four-item dispatch is COMPLETE (items
     1-4 all shipped) -- the next real work on this program, if any, is
     Master's own call, not pre-chartered by this filing."
  - "Optional follow-up, NOT blocking: S3's own body-overlap tightness
     (see finding below) is a real, disclosed cosmetic gap a future
     archetype-tuning pass could improve (e.g. widening enumerate()'s own
     candidate search for the establishing archetype at long dialogue
     lengths) -- explicitly NOT chartered by this filing, named so it
     isn't silently lost."
ledger:
  - claim: ruling-332-item-3-bakebubble-pass2-stale-layout-shipped
    state: SHIPPED
    commit: "ducktyper@b24d00c6 (branch stream/comic-slides-expressions-
      fonts-bake-chrome), manifest-refresh follow-up ducktyper@bef10f56"
    check: "BEHAVIORAL. New modules: packages/comic-primitives/src/
      layout/polygon.ts (real segment-intersection, point-in-polygon,
      polygon-vs-polygon overlap, polygon containment, cubic-Bezier
      flattening -- 17 unit tests), bakeBubble.ts (bakes each candidate's
      bubble into ONE closed, tail-spliced, periodic-RFF-perturbed
      polygon by calling the SAME renderer path -- organicBubbleGeometry.
      ts's boxOrganicPath -- with the SAME seed-key derivation
      OrganicBubbleBody.tsx uses at render time; proven byte-identical
      via a direct cross-check test comparing bakeBubble's own `d`
      against an independently-reproduced seed/params chain calling
      boxOrganicPath directly -- 10 unit tests), pass2.ts (real polygon
      re-checks for H1/H2/H3/H11-equivalent on baked geometry),
      staleLayout.ts (the committed manifest gate -- 9 unit tests).
      solver.ts's own solveSlide rewired: pass1 (cheap, real prefilter
      for H5-H10/H12-H14) -> pass2 (bake pass1 survivors, real polygon
      checks for H1/H2/H3/H4/H11) -> argmin on pass2 survivors, with a
      scale fallback (retry at the next-smaller ScaleKey only when the
      preferred scale's own candidate set is fully illegal under pass2).

      MEASURED, not assumed, during development: a live 720-candidate
      single-speaker enumeration against real 974 anchors found pass1's
      own AABB-based H1/H11 disagree with real polygon geometry in BOTH
      directions -- 24 far-lane candidates where the AABB check PASSED
      but the real baked polygon genuinely overlaps head_hard (root
      cause: a SIDE tail's own real reach extends the baked outline
      further than a uniform rect inset ever models), and 5 candidates
      where the AABB check REJECTED a candidate whose real baked outline
      was actually legal. Fixed by making H1/H2/H3/H4/H11
      pass2-authoritative (still computed in pass1 for diagnose()'s own
      reporting, never gating) rather than trusting AABB as a safe
      superset.

      The scale fallback closes a SEPARATE real gap the SAME live run
      exposed: archetypePreferredScale is a hard PIN (unlike lane, which
      is a true preference searched at every value), so a real spec
      (974-S1's own act-puzzled variant, fontSize 45, frame 1080x992)
      that has zero legal candidates at its one pinned scale had no
      fallback at all -- confirmed via the REAL render pipeline
      (dt comic-slides-render), which threw LayoutError('no-legal-
      layout') on S1 before this fix, 0/288 candidates, top killer H1
      (218/288). Fixed additively (retry at the next-smaller ScaleKey
      ONLY when the preferred scale's own set is empty) -- verified this
      does NOT change enumerate()'s own single-scale search space for
      any existing caller (two solver.test.ts tests that regressed
      during an earlier, REJECTED wider-search design -- which searched
      every scale <= preferred always, not just as a fallback -- both
      pass clean under the final, narrower fallback-only design).

      Two named blocking regression fixtures (solver.test.ts, RULING-332
      §2/item-3's own literal text): S2's real two-speaker script
      (quackster/profrod, real anchors, real dialogue) solved as two
      sequential solveSlide() calls threading the first speaker's real
      Layout into the second's otherSpeakers -- zero real polygon
      intersection between the two speakers' own baked bubbles, proven
      via direct bake + edge-crossing check, not an AABB proxy. S3's real
      tail geometry -- tip lands ON head_hard's own boundary (within 2px
      tolerance), on the mouth side (closer to the real, frame-scaled
      mouth anchor than to the torso), as ONE closed baked polygon,
      length >=0.035*frame.w.

      stale-layout: content/comic-slides/layout-manifest.json is the
      first committed manifest (974-S1/S3/S4 -- S2 excluded, real reason
      stated in regenerate-layout-manifest.mjs's own header: S2 still
      resolves via the legacy two-speaker placeBubble path per RULING-
      318's own disposition, so there is no single canonical SlideSpec
      for it yet to record). Both failure modes proven live: hand-
      corrupting a manifest entry's inputHash (spec/solver changed,
      manifest didn't) and its layoutHash (inputHash matches, real solve
      disagrees) both made verify-stale-layout.mjs fail closed with the
      real, correct diagnosis; restored clean and re-verified after each.

      Full four-part gate clean: packages/comic-primitives typecheck/
      lint:ci/vitest (376 tests, up from 320 pre-item-3), full monorepo
      npm run typecheck / dt lint-ci / npm test all clean. Real render
      proof: dt comic-slides-render against the real 974 fixture, all
      four PNGs viewed directly (not merely generated) -- S1/S2/S4 clean,
      zero head/frame overlap; S3 legally passes H11's own 35% ceiling
      but reads visually tight (see the honest S3 finding below -- pass2
      correctly REJECTED the prior AABB-only winner, which had 0%
      overlap but a real head_hard+frame_safe violation pass2 catches,
      so this is the solver's own honest, geometrically-legal fallback,
      not a new regression). Two independent renders confirmed byte-
      identical (cmp -s on all four PNGs)."
    gate: "npx tsc --noEmit -p packages/comic-primitives; npm run lint:ci
      -w @sa/comic-primitives (0 warnings, --max-warnings=0); npx vitest
      run in packages/comic-primitives (376/376); npm run typecheck / npx
      dt lint-ci / npm test at monorepo root (all clean); npx dt comic-
      slides-render --protocol=974-fixture-profrod-one-register-slides,
      output viewed directly at $SA_MEDIA_ROOT/renders/comic-slides/974-
      fixture-profrod-one-register-slides/; npx tsx packages/comic-
      primitives/scripts/verify-stale-layout.mjs (PASSED, both failure
      modes proven live before final PASS)"
  - claim: ruling-332-item-4-one-hand-chrome-ink-shipped
    state: SHIPPED
    commit: "ducktyper@7fc8a6c8 (branch stream/comic-slides-expressions-
      fonts-bake-chrome)"
    check: "BEHAVIORAL. inkPath.ts (packages/comic-primitives/src/brand/,
      RULING-334's own filing location) is the chrome renderer's ONLY
      stroke entry point: inkClosedRect() (reuses panelInk.ts's own
      perturbClosedContour -- the SAME periodic-RFF primitive the bubble/
      panel border already use) for badge boxes/progress ticks;
      inkOpenRule() (a NEW open-path variant -- panelInk.ts only had
      closed contours) for header/footer rules and the CTA underrule,
      with amplitude tapered to zero over the last 5% at both ends --
      proven the real endpoints are EXACTLY unperturbed (offset {0,0}
      identically, not merely small) in inkPath.test.ts. Amplitude is
      scale-aware: clamp(0.006*pathLength, 0.8, 2.0)px, RULING-332's own
      literal formula, unit-tested directly.

      content/brand/chrome.yaml is the documented source of truth for
      amplitude/taper/corner-radius-floor/lengthscale constants;
      descriptor.ts's own CHROME_INK_* exports are the SAME values
      restated as real TS data (browser-bundled render path -- confirmed
      esbuild's own .yaml->text loader in build-bundle.ts is generic, not
      .brand.yaml-specific, but a raw runtime YAML import into a Vitest-
      run, non-bundled test context was judged too large a new,
      unverified dependency to introduce for this dispatch's own scope --
      documented as a real, deliberate design choice, not an oversight).
      verify-chrome-yaml-sync.mjs is a new gate proven live (hand-
      corrupted one YAML value, watched it fail closed with the exact
      mismatch, restored, re-verified clean) that fails the moment the
      two copies drift.

      ComicFrame.tsx rewired: TopChrome/BottomChrome's flat CSS
      borderBottom/borderTop replaced by InkedRule (inkOpenRule); the
      FILE badge and slide-type badge's own CSS border replaced by
      InkedBadge (inkClosedRect) with a REAL measured box width via
      estimateContentWidth (the same Chromium-calibrated glyph model
      bubble text already uses) -- TWO real, visible bugs found and fixed
      by actually rendering the fixture, not assumed correct from code
      alone: (1) the glyph table is calibrated for font-weight 600, every
      badge renders at 700/800, and the uncorrected estimate visibly
      clipped badge text in the first real render -- fixed with a stated,
      measured 1.18x correction factor for weight>=700; (2) the slide-
      type badge's own box height left only ~3px headroom inside the 48px
      header band, and the perturbed stroke's own real amplitude
      collided with the header rule directly above it in the SAME first
      real render -- fixed by tightening the line-height multiplier from
      1.3x to 1.15x. Re-rendered and re-viewed after BOTH fixes; both
      confirmed visually clean on the second iteration. FileTabTick's CSS
      border replaced the same way (real, explicit, always-known
      dimensions -- no measurement needed).

      entry.tsx (packages/image) gains a new CTA underrule
      (CtaUnderrule.tsx, extracted to its own file to satisfy react-
      refresh/only-export-components) via inkOpenRule -- CTA band stays a
      flat fill per the standing chrome-spec rule, no gradient, only its
      own stroke is inked. Visible in the real S4 render under 'Join the
      classroom.'

      Structural enforcement, proven not merely asserted: verify-chrome-
      no-raw-stroke.mjs greps ComicFrame.tsx and packages/comic-
      primitives/src/brand/ for any raw CSS border/SVG stroke outside
      inkPath.ts's own two entry points, with exactly ONE documented,
      load-bearing exception (ComicFrame's own outer frame border -- a
      real, RULING-322-measured box-sizing/pixel-shift regression, kept
      flat CSS on purpose). Proven live: injected a synthetic raw
      `border:` declaration, watched the gate fail closed with the exact
      file:line, reverted, re-verified clean.

      MEASURED, not assumed: panelInk.ts's own 22px lengthscale, reused
      naively for chrome ink, held a real 56px worst-case straight run
      across a 200-trial sweep at chrome's own real 1080px header/footer-
      rule scale -- over RULING-332's own 'no straight segment >=40px
      surviving' acceptance bar (a probabilistic near-miss across real
      seeds, not a structural guarantee -- confirmed the SPECIFIC 8 real
      production seeds this fixture's own 4 slides use all stayed under
      40px by luck, 24-32px). Chrome ink's own lengthscale independently
      tuned to 12px (unrelated to panelInk.ts's own unchanged 22px, which
      keeps its own RULING-322 acceptance bar unaffected), which held a
      32px worst case across the same 200-trial sweep -- real headroom,
      pinned as a permanent 200-seed regression test in inkPath.test.ts
      (16 unit tests total) and re-verified via a dedicated real,
      mechanical build-time gate (verify-chrome-stroke-unperturbed.mjs,
      4 real chrome shapes at real production scale, all green).

      Full four-part gate clean: packages/comic-primitives AND
      packages/image both typecheck/lint:ci clean (0 warnings each),
      packages/comic-primitives vitest 376/376 (real, re-counted directly
      before filing -- an earlier draft of this ledger mis-stated 391;
      corrected here rather than left uncorrected), packages/comic-slides
      19/19, packages/covers 606/606, full monorepo
      npm run typecheck / dt lint-ci / npm test all clean. Real render
      proof: dt comic-slides-render against the real 974 fixture, all
      four PNGs re-viewed directly after BOTH mid-development fixes (not
      just the final state) -- badges correctly sized, no clipping, no
      header-rule collision, CTA underrule visible. Two independent
      renders confirmed byte-identical (cmp -s on all four PNGs)."
    gate: "npx tsc --noEmit -p packages/comic-primitives AND packages/
      image; npm run lint:ci -w @sa/comic-primitives -w @sa/image (0
      warnings each); npx vitest run in packages/comic-primitives (376/
      376), packages/comic-slides (19/19), packages/covers (606/606);
      npm run typecheck / npx dt lint-ci / npm test at monorepo root (all
      clean); npx dt comic-slides-render, output viewed directly, twice
      (once per real bug found and fixed); node packages/comic-
      primitives/scripts/verify-chrome-no-raw-stroke.mjs (PASSED, real
      injected violation proven caught first); npx tsx packages/comic-
      primitives/scripts/verify-chrome-stroke-unperturbed.mjs (PASSED,
      4/4 real chrome shapes); npx tsx packages/comic-primitives/scripts/
      verify-chrome-yaml-sync.mjs (PASSED, real injected drift proven
      caught first)"
---

# SOW — comic-slides-bubbles, Rev 25 (RULING-332 items 3-4 shipped)

## What this filing does

Ships items 3 and 4 of `RULING-332`'s own four-item binding-order
dispatch — the two items `comic-slides-bubbles-SOW-24` named as remaining
after Master's own independent re-verify and merge of items 1-2. Resumed
on the same branch (`stream/comic-slides-expressions-fonts-bake-chrome`),
rebased cleanly onto current `origin/main` (which now also carries the
concurrent `covers-palette` F1' work — confirmed zero file-path overlap
before starting).

## Item 3, concretely: what pass2 actually found

The headline result is not "pass2 was built," it's what pass2 **found**
once built and run against real geometry, twice:

1. A live 720-candidate enumeration (974-S1's own real anchors) showed
   pass1's own AABB-based H1/H11 checks disagree with real baked-polygon
   geometry in **both directions** — some AABB-legal candidates are
   actually illegal (a side tail's own real reach into `head_hard`, never
   modeled by a uniform rect inset), some AABB-illegal candidates are
   actually legal. This is exactly the class of defect the ruling exists
   to close, found by actually running the new machinery against real
   data, not inferred from reading the old code.
2. Wiring pass2 into the **real render pipeline** (not just unit tests)
   immediately surfaced a second, separate real gap: S1's own real spec
   (the `act-puzzled` variant item 1 selected, fontSize 45, frame
   1080×992) had **zero** legal candidates at its one archetype-pinned
   scale once pass2's real geometry applied — the render threw
   `no-legal-layout` where the old AABB-only gate would have silently
   shipped an illegal layout instead. Fixed with a narrow, additive scale
   fallback (retry the next-smaller `ScaleKey` only when the pinned
   scale's own set is empty) — a wider "always search every scale"
   design was tried first, found to regress two existing tests (it
   changed WHICH scale a caller with a legal preferred-scale candidate
   ends up shipping, which `RULING-313` already named unacceptable for a
   preference field), and was replaced with the narrower, tested-clean
   fallback described here.

## Item 4, concretely: two real bugs found by rendering, not assumed away

Both found and fixed by actually looking at the rendered PNG, not by
reading the code and declaring it correct:

1. `estimateContentWidth`'s own glyph table is calibrated for font-weight
   600; every chrome badge renders at 700/800. The first real render
   showed visibly clipped badge text. Fixed with a stated, measured
   correction factor.
2. The slide-type badge's own box height left too little headroom inside
   the 48px header band; its perturbed stroke's real amplitude collided
   with the header rule sitting directly above it. Same first real
   render, same fix cycle, re-rendered and re-viewed to confirm.

A third, non-visual finding: `panelInk.ts`'s own 22px lengthscale, reused
naively, held a real 56px worst-case straight run across a 200-trial
sweep — over the ruling's own 40px bar, on a probabilistic basis (the
specific 8 real production seeds this fixture uses happened to all stay
under 40px, by luck, not by design). Retuned to 12px (chrome ink's own,
independent value — `panelInk.ts` itself is unchanged) and pinned as a
permanent 200-seed regression test.

## Honest disclosure: S3's own real visual tradeoff

S3 (`explainer`, `establishing` archetype, long dialogue line) legally
passes `H11`'s own 35% body-overlap ceiling but reads visually tight —
the bubble covers a large fraction of the character. This is **not** a
new regression: the OLD (pre-item-3) winning candidate for this exact
spec had 0% overlap but a real, confirmed `head_hard` **and**
`frame_safe` violation that only pass2's real geometry catches — the
solver was silently shipping an illegal layout before. The current
winner is the solver's own honest, geometrically-legal fallback once the
illegal option is correctly removed, not a defect item 3 introduced.
Named here as a real, open, non-blocking cosmetic gap (a future
archetype-tuning pass could widen the candidate search further), not
silently accepted as ideal.

## Where to look

Fresh render, viewed directly by this session before filing:
`/Users/rodbot/Documents/SA_Media/renders/comic-slides/974-fixture-profrod-one-register-slides/974-fixture-profrod-one-register-slides_S1_linkedin-carousel.png`
(and `_S2_`, `_S3_`, `_S4_` siblings in the same directory),
`carousel.manifest.json` in the same directory.

## What remains

Per `RULING-332`'s own binding order, items 1–4 are now all shipped on
this branch. What remains is the merge itself (Master's own act, per
`RULING-007` — this stream pushes its own branch, never merges to
`ducktyper main`) and the one disclosed, non-blocking S3 cosmetic gap
named above.

## Channel audit

All decisions this session are filed in the SOW/ruling chain: yes.
`RULING-332` is the origin charter; `RULING-334` is the filing-location
correction (already confirmed correct, no rework owed);
`comic-slides-bubbles-SOW-24` is Master's own independent re-verify and
merge of items 1-2, whose `next_three_acts` this filing directly resumes.

— DUCKTYPER stream (comic-slides-bubbles), 2026-08-20
