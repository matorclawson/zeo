---
sow: comic-slides-bubbles
project: ducktyper
n: 19
rev: 1
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 18
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-comic-slides-chrome
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: comic-slides/chrome-unification-ruling-322
last_host: rodbot
last_head_sow_repo: fd5428c
last_head_work_repo: 470107a2
requested_by: "RULING-322 §3/§4 item 4 (chrome unification, adopted as
  real, sequenced-after work), comic-slides-bubbles stream dispatch
  (comic-slides/chrome-unification-ruling-322 branch, worktree
  ~/code/zeroemployeeorg/ducktyper-comic-slides-chrome). File-scope
  confirmed disjoint from the concurrent tail-bake stream (SOW-17/18,
  RULING-322 items 1/5) at dispatch time; rebased cleanly onto its
  merged tip (a99b0a8a) with zero conflicts, confirming the disjointness
  held in practice, not just at dispatch."
resolved_by: "ruling: 322"
status: SHIPPED
lifecycle: DECISION-RECORD
done_when: "Master independently re-renders 974-fixture-profrod-one-register-slides
  under SA_ACTIVE_BRAND=profrod and confirms, by direct pixel view: S1-S4
  top chrome shows a 'FILE №974 · n/4' badge; the four progress ticks are
  brand-accented file-tabs, not grey dots; S4's CTA band is a flat charcoal
  fill with no visible gradient (compare against the pre-fix render's own
  soft-fading black bar); the outer frame border shows a visible hand-inked
  wobble, not a ruler-straight line; S1-S4's own bubble/tail/character
  content is pixel-identical to a render of the same commit with only this
  SOW's own diff reverted (this filing's own cross-correlation check, not
  merely a visual glance, is the bar — see the box-model regression this
  filing found and fixed on itself before shipping). dt hygiene-check &&
  npm run typecheck && dt lint-ci && npm test (this filing's own gate) is
  green on the pushed branch."
restaufwand: 0   # this filing's own scope (RULING-322 §3, chrome
  # unification) is complete and pushed. The two-universes test and the
  # no-gradient-chrome assertion are both real, passing, self-proofed
  # scripts, not asserted claims. World-dressing (RULING-322 §3's other
  # item) and the RULING-307 §2 two-speaker live-wiring migration (S2's
  # own real fix, per RULING-318) remain real, separately-chartered
  # future work -- not silently folded into this filing.
next_three_acts:
  - "Master independently re-renders the 974 fixture under profrod and
     confirms this filing's own done_when checklist against fresh pixels
     -- do not trust this filing's own screenshots alone, per this
     session's own standing discipline (RULING-315/317/322 §0)."
  - "If Master's own review confirms, merge comic-slides/chrome-
     unification-ruling-322 to main (this stream does not merge its own
     branch, per dispatch)."
  - "World-dressing (RULING-322 §3's other adopted-but-unbuilt item: S3/
     S4 cream voids) is the next real comic-slides-bubbles design/build
     item if Master charters it next -- not started by this filing,
     named here so it is not silently dropped."
open_questions:
  - id: q1-panel-ink-reuse-honesty
    text: "RULING-322 §3 asked for panel ink perturbed with 'the SAME
      periodic RFF noise the bubble outline already uses.' Investigation
      found the bubble's own contour noise (organicBubbleGeometry.ts's
      private buildAnchors) is NOT that -- it's a separate, unexported,
      hand-rolled sum of seeded sine harmonics over polar angle, not
      built on @sa/motion's MaternResidual, and this dispatch's own
      scope forbids importing from it anyway. The function that IS a
      real, general-purpose periodic GP-residual perturbation living in
      this codebase is packages/covers/src/coverFrame/texture.ts's
      perturbEdgeArcLength (what covers' own Wedge uses) -- but
      importing it directly would create a circular package dependency
      (covers already depends on comic-primitives). This filing calls
      the SHARED PRIMITIVE one layer down (@sa/motion's MaternResidual +
      createRng, the same class perturbEdgeArcLength itself wraps)
      directly from a new comic-primitives/src/brand/panelInk.ts. Is
      this the correct reading of 'the same noise,' or does RULING-322's
      own author intend something stricter (e.g. literally sharing
      perturbEdgeArcLength itself, which would require relocating it
      out of covers first)?"
    status: open
ledger:
  - claim: file-badge-and-progress-ticks-brand-driven
    state: SHIPPED
    commit: "ducktyper@470107a2"
    check: "packages/comic-primitives/src/brand/chromeSpec.test.ts (10
      tests, vitest) -- real unit tests against the ACTUAL profrod/zero-
      employee brand YAMLs on disk via @sa/brand-descriptor's real node
      loader, including a fail-closed test and a cross-brand-distinctness
      test. Plus packages/comic-slides/scripts/verify-two-universes-chrome.mjs
      (real render-based script, not a unit test): renders the real 974
      fixture under SA_ACTIVE_BRAND=profrod and =zero-employee through
      the SAME unmodified code, measures the badge's own rendered ink
      colour in both, asserts a real >=20-unit RGB distance. Result:
      profrod rgb(190,37,20) vs zero-employee rgb(236,100,11), distance
      78.5 -- exit 0."
    gate: "npx vitest run (comic-primitives) + node packages/comic-slides/scripts/verify-two-universes-chrome.mjs"
  - claim: cta-band-gradient-replaced-with-flat-token
    state: SHIPPED
    commit: "ducktyper@470107a2"
    check: "packages/comic-slides/scripts/verify-no-gradient-cta.mjs --
      real render-based script: samples the CTA band's own luma profile
      on a real S4 render and measures whether it descends in a smooth
      multi-step ramp (gradient signature) or a hard single-step
      transition (flat-fill signature). Self-proofed BEFORE trusting it:
      run against the known-gradient pre-fix render -> FAIL/exit 1
      (longestDownRun=11, correctly caught); run against the post-fix
      render -> OK/exit 0 (longestDownRun=1). Independently re-confirmed
      against a fresh profrod-brand render of the final pushed commit."
    gate: "node packages/comic-slides/scripts/verify-no-gradient-cta.mjs <S4.png>"
  - claim: panel-ink-perturbation-real-and-content-unaffected
    state: SHIPPED
    commit: "ducktyper@470107a2"
    check: "packages/comic-primitives/src/brand/panelInk.test.ts (8
      tests) -- determinism, per-seed variety, amplitude bound, seam-
      closure, amplitude-zero-collapse, all against the real
      perturbClosedContour/sampleRectPerimeter functions. SEPARATELY: a
      real regression this filing found and fixed on itself before
      shipping -- an early version replaced the frame's flat CSS border
      with the SVG ink polygon (border: undefined), which changed the
      outer div's own content-box footprint and shifted the WHOLE
      composited frame (border, characters, bubbles) by a real,
      measured 4-5px diagonal offset, caught via cross-correlation
      against a clean git-worktree baseline (best-alignment search found
      the true minimum SSD at dx=-4,dy=-4, not at 0,0). Fixed by making
      the CSS border unconditional again (ink polygon draws additively
      on top, never replaces it) -- re-verified: best-alignment shift is
      now exactly (dx=0, dy=0), SSD 0.32 (near pixel-identical, not
      merely visually close)."
    gate: "npx vitest run (comic-primitives) + this filing's own cross-correlation probe against a git-worktree baseline at the tail-bake stream's merged tip (a99b0a8a)"
  - claim: full-gate-green-on-pushed-branch
    state: SHIPPED
    commit: "ducktyper@470107a2"
    check: "dt hygiene-check (OK) && npm run typecheck (0 errors, every
      workspace) && dt lint-ci (0 errors, every workspace, after fixing
      2 real unnecessary-type-assertion errors + 1 unused-import error
      this filing introduced and caught itself) && npm test (0
      failures, 292/292 comic-primitives tests including 18 new ones,
      every other workspace's own suite green) -- ALL re-run after
      rebasing onto origin/main's real tip (which had moved to
      a99b0a8a, the tail-bake stream's own merge, during this session)
      and after the box-model fix above. dt verify itself blocked on a
      pre-existing, unrelated sfx-enum-check drift (confirmed identical
      on the primary ducktyper checkout, independent of this branch) --
      used the documented lighter subset per .claude/WORK-REPO.md
      instead. Also: covers' own packages/covers/scripts/verify-chrome-
      presence.mjs re-run twice (before and after the rebase/fix) --
      15/15 archetype x aspect combinations still pass, confirming this
      filing's shared comic-primitives changes did not regress covers'
      own chrome. Branch pushed: origin/comic-slides/chrome-unification-
      ruling-322 @ 470107a2 (git ls-remote confirmed)."
    gate: "dt hygiene-check && npm run typecheck && dt lint-ci && npm test; git push -u origin comic-slides/chrome-unification-ruling-322"
---

# SOW — comic-slides-bubbles, Rev 19 (chrome unification, RULING-322 §3, real fix pushed)

## 0 — binding rulings cited

`RULING-322` (this dispatch's own charter, §3: chrome unification, cited
in full above). `RULING-292` (bypass-citation discipline) — not invoked;
no gate was bypassed this filing, every gate ran to a real green or a
documented, independently-confirmed pre-existing failure (sfx-enum-check,
verified identical on the primary checkout before treating it as
unrelated).

## 1 — what this filing actually built, and why the file targets in the
dispatch needed one real correction

The dispatch named `ComicFrame.tsx`/`ComicSlideCore.tsx` (comic-slides)
and `ComicFull.tsx` (~line 123, CTA/outro) as the real scope. Two of
those were correct; the third needed correcting against the real render
path, not assumed: **`ComicFull.tsx` never renders for the PNG
carousel at all** — it is Remotion-only (the video composition's own
outro `Sequence`), and `dt comic-slides-render` (the pipeline this
dispatch's own verification fixture actually exercises) calls
`ComicSlideCore` directly through `packages/image/src/renderer/entry.tsx`,
which is where the real "black gradient bar" CTA lockup actually lives
(`entry.tsx`'s own `showCtaLockup` block, a hardcoded
`linear-gradient(transparent, rgba(8,10,18,0.92) 40%)`). Fixed there,
not in `ComicFull.tsx`, because that is where the fixture's own S4 CTA
band is actually painted. `ComicFull.tsx` itself was read and confirmed
unaffected by this scope (its own outro path, `OutroSlide.tsx`, has a
full-frame gradient background too, but it's a different, video-only
surface RULING-322 §3 does not name and this filing does not touch).

## 2 — design decisions

**Chrome descriptor's real home:** `packages/comic-primitives/src/brand/`
— NOT a new `@sa/brand` export. AGENTS.md's own brand boundary
(`docs/BRAND-ENGINE-BOUNDARY.md`) forbids new `@sa/brand` imports in
engine packages, and `comic-primitives`/`comic-slides`/`covers`/`image`
are all named in that doc's own acceptance grep as engine packages under
SEAM-2 conversion. `comic-primitives` is the correct non-circular shared
home: both `covers` and `comic-slides` already depend on it (the reverse
— `comic-primitives` depending on `covers` — would be circular), and it
already hosts the real per-brand-YAML-resolved `SLIDE_TYPE_ACCENTS`
surface both consume today. New exports: `buildChromePanelInk`,
`buildCtaBandColor`, `formatFileBadge` (pure, in `descriptor.ts`,
resolved once at module load in `active.ts` as `CHROME_PANEL_INK` /
`CHROME_CTA_BAND_COLOR`), plus a new `panelInk.ts` for the perturbation
geometry.

**Role-tag naming (the dispatch's own explicit ask):** the review's
`problem/solution/details/move` vocabulary does not exist as an
identifier anywhere in this codebase — checked directly.
`rendering-types.ts`'s real `SlideType` union is `hook | intro |
explainer | cta`, already brand-accented via `slideTypeAccents`
(`comic.panelBorder`-adjacent, per-brand: profrod maps `hook:
sweaterRed, intro: chalkboardGreen, explainer: chalkboardGreen, cta:
goldenBrass`). No renaming was needed or done — the existing labels
(`SLIDE_TYPE_LABELS`: "THE PROBLEM"/"THE SOLUTION"/"THE DETAILS"/"YOUR
MOVE") already carry the review's own intended meaning; the underlying
enum key names are simply not the review's own prose vocabulary, and
forcing them to match would rename a real, already-shared, already-
tested piece of content vocabulary for no behavioral gain.

**Panel-ink perturbation reuse — the honest finding, not glossed over**
(see `open_questions.q1` above for the fork this raises): the dispatch's
premise was that the bubble outline "already uses" a periodic RFF noise
function this filing should import/reuse read-only. Investigation found
that premise imprecise. The bubble's own contour perturbation
(`organicBubbleGeometry.ts`'s private `buildAnchors`) is a hand-rolled
sum of three seeded low-frequency sine harmonics over polar angle — not
literally the same code as, and not built on, `@sa/motion`'s
`MaternResidual`. It is also unexported and bubble-ring-shaped (polar,
box-relative), so it could not be called on a rectangular panel edge
even if this dispatch's own scope allowed importing from that file (it
does not — `organicBubbleGeometry.ts` sits outside `layout/` and outside
the three named-forbidden files, but the function itself is private and
geometrically the wrong shape regardless). What IS a real, general-
purpose, periodic GP-residual perturbation living in this codebase is
`packages/covers/src/coverFrame/texture.ts`'s `perturbEdgeArcLength` —
the exact function covers' own `Wedge` already uses for its diagonal
edge (`RULING-297` §6). Importing it directly was not possible: `covers`
already depends on `comic-primitives`, so the reverse would be a
circular package dependency. The fix: a new
`packages/comic-primitives/src/brand/panelInk.ts` calls `@sa/motion`'s
own `MaternResidual`/`createRng` directly — the SAME shared primitive
`perturbEdgeArcLength` itself wraps, one layer down, with the same
periodicity-by-wrapping discipline and the same px-at-1080 amplitude
convention. This is a second honest call site of the shared math, not a
second implementation of it — but it is not byte-identical to either the
bubble's own noise or to `perturbEdgeArcLength` itself, and an
implementing/reviewing seat should read it as such, not assume literal
code-sharing occurred.

**Panel ink weight:** `bubbleStroke * 1.4` per the dispatch's own spec —
`DEFAULT_BUBBLE_STROKE_WIDTH_PX` (2.5, exported from
`organicBubbleGeometry.ts`, imported read-only) `* 1.4 = 3.5px`.
Amplitude: 1.75px (midpoint of the dispatch's own 1.5-2px range).

**CTA band:** resolves `comic.panelBorder` (the same charcoal token the
panel ink and the frame's own outer border already use) — a flat,
already-brand-declared token, not a new literal.

## 3 — the real regression this filing found and fixed on itself

An early version of the panel-ink change replaced `ComicFrame`'s flat
CSS `border` with `border: undefined` (relying on the new SVG polygon
overlay alone) whenever real `width`/`height` were passed. This browser-
default-`content-box` div is sized `width: 100%, height: 100%` of its
parent — removing its own CSS border changes its rendered footprint,
and that changed footprint shifted the ENTIRE composited frame (border,
characters, bubbles — everything) by a real, uniformly-measured 4-5px
diagonal offset once downstream through Playwright's supersampled
screenshot + `sharp`'s `fit: "cover"` resize.

This was NOT caught by a visual glance — the diff, visualized as a pure
edge-outline mask, looked exactly like anti-aliasing noise at first read
(see the SOW's own investigation trail: per-pixel diff buckets showed
~83% of pixels within a 2-value tolerance, which reads as "basically
identical" on a casual pass). It was caught by (1) confirming render-to-
render determinism is perfect on this pipeline (two consecutive renders
of the SAME code: 100% pixel match, zero noise floor), which made ANY
nonzero diff suspicious by construction, then (2) a best-alignment
cross-correlation search, which found the true minimum SSD sat at
`dx=-4, dy=-4`, not `(0,0)` — a real, structural shift, not sampling
noise. Fixed by keeping the CSS border unconditional (the SVG ink
polygon now draws purely additively on top of it, never replacing it) —
re-verified: best-alignment shift is now exactly `(0,0)`, SSD 0.32.

This is recorded in this filing's own commit history as a separate
commit (`470107a2`, "fix(comic-primitives): keep ComicFrame's flat CSS
border always present") rather than squashed away, per this session's
own standing discipline of naming self-corrections plainly.

## 4 — verification, concretely (not a boolean claim)

Rendered `974-fixture-profrod-one-register-slides` under
`SA_ACTIVE_BRAND=profrod` (the fixture's own stated brand — its default
render, with no `--brand` flag on `dt comic-slides-render`, actually
resolves to `zero-employee`, a real gap this filing had to route around
by setting the env var explicitly every render; not this filing's own
scope to fix, but recorded here since it cost real time and would trip
any future reviewer the same way).

**S1 (hook):** top-left now shows `FILE №974 · 1/4` (mono, bordered,
next to the series name) and a red `THE PROBLEM` badge (was: badge only,
no file marker). Bottom-left progress tick is a red rounded file-tab,
wider than the three inactive teal/grey ticks beside it (was: a plain
grey circle, same size as the inactive dots, only recolored). Outer
frame border shows a visible small wobble along its straight runs (was:
a mechanically straight line). Character/bubble content: a real tail now
connects the bubble to Rod's mouth — this is the CONCURRENT tail-bake
stream's own fix (RULING-322 item 1), picked up cleanly by this filing's
own rebase onto their merged tip, not something this filing built.

**S2 (intro):** same badge/tick/border pattern, teal accent (profrod's
`chalkboardGreen`). The two-speaker bubble overlap is still present —
correctly: this is the H3 legacy-`placeBubble`-path defect RULING-318
already named as real, separate, chartered-forward work, untouched by
either this filing or the tail-bake stream's own item 1.

**S3 (explainer):** teal badge/tick. The tail-bake stream's own S3 fix
is visible: the tail now visibly connects near Rod's mouth rather than
his torso/sweater.

**S4 (cta):** gold badge/tick (profrod's `goldenBrass`). The CTA band at
the bottom ("Join the classroom." / https://profrod.ai) is now a flat
solid charcoal block — no visible top-edge fade. Measured, not just
viewed: `verify-no-gradient-cta.mjs`'s own luma-ramp detector (self-
proofed against both the known-gradient pre-fix render and this flat
post-fix render before being trusted) reports `longestDownRun=1` (a hard
single-step transition) against the pre-fix render's own
`longestDownRun=11` (a real smooth 11-step descent) — an 11x margin, not
a close call.

**Two-universes test:** `verify-two-universes-chrome.mjs` renders the
SAME fixture through the SAME unmodified code under
`SA_ACTIVE_BRAND=profrod` and `=zero-employee`, samples S1's badge ink
colour in both, and asserts a real measured distance. Result: profrod
`rgb(190,37,20)` (a warm red, matching `sweaterRed`) vs zero-employee
`rgb(236,100,11)` (atomic orange, matching `primary`) — distance 78.5
against a 20-unit floor. The script's own FIRST draft had a real bug
(both brand renders share one output filename; reading both "paths"
after both renders finished silently read the same overwritten file
twice, producing a false-passing 0.0 distance) — caught by the same
self-proof discipline, fixed, and re-run for real before being trusted.

## 5 — gate and push

`dt hygiene-check` OK. `npm run typecheck`: 0 errors across every
workspace. `dt lint-ci`: 0 errors across every workspace — this filing's
own first pass introduced 2 real `no-unnecessary-type-assertion` errors
(`ComicFrame.tsx`, from an over-cautious `as number` cast TS's own
control-flow narrowing already made redundant) and 1 real unused-import
error (`verify-no-gradient-cta.mjs`'s own leftover `path` import), both
caught by the gate itself and fixed, not silently patched around. `npm
test`: 0 failures, every workspace, including 292/292 in
`comic-primitives` (18 of them new, from this filing). `dt verify`
itself blocked on `sfx-enum-check` (committed sfx block vs. generated
manifest byte-count drift) — confirmed identical on the primary
`ducktyper` checkout, independent of this branch or session, before
treating it as pre-existing and using the documented lighter gate
(`.claude/WORK-REPO.md`'s own sanctioned subset) instead. Covers' own
`verify-chrome-presence.mjs` re-run twice (pre- and post- the box-model
fix): 15/15 archetype x aspect combinations pass both times, confirming
this filing's shared `comic-primitives` edits did not regress covers'
own chrome.

Rebased onto `origin/main` mid-session after discovering it had moved
(the concurrent tail-bake stream's own `RULING-322` items 1/5 merged as
`a99b0a8a` while this filing was in progress) — rebase was conflict-
free, confirming the file-scope discipline the dispatch asserted held in
practice, not just at dispatch time. Pushed:
`origin/comic-slides/chrome-unification-ruling-322` @ `470107a2`
(`git ls-remote` confirmed). Not merged — per dispatch, Master merges.

## Channel audit

All decisions/ruling-requests this session are filed in the SOW chain:
yes, this filing (one open question, `q1-panel-ink-reuse-honesty`, filed
above rather than resolved unilaterally, since it is a real fork in how
literally to read RULING-322 §3's own "same noise" instruction).
