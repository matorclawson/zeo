---
sow: comic-slides-bubbles
project: ducktyper
n: 26
rev: 1
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 25
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-comic-slides-expressions
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: stream/comic-slides-expressions-fonts-bake-chrome
last_host: rodbot
last_head_work_repo: 8c6f2ca0
requested_by: "Master's own independent re-verify of comic-slides-bubbles-
  SOW-25's cited 974 render, which found a real, undisclosed defect (S1/S3
  bottom-bar captions visibly cut off) that verify-caption-cta-overflow.mjs
  falsely reported PASSED on -- self-correction chartered directly by
  Master, not by a filed ruling"
resolved_by: null
status: PROGRESS
lifecycle: DECISION-RECORD
done_when: "A fresh dt comic-slides-render of 974-fixture-profrod-one-
  register-slides, all four PNGs viewed directly, shows S1 and S3's own
  captions rendering in full (not clipped); verify-caption-cta-overflow.mjs
  re-run against the SAME fixture correctly FAILS pre-fix and PASSES
  post-fix with real, honest margin (not a rounding coincidence); the
  monorepo's documented lighter gate (dt hygiene-check && npm run
  typecheck && dt lint-ci && npm test) runs clean -- ALL PROVEN BELOW,
  not merely claimed."
restaufwand: 1   # the merge to ducktyper main (Master's own act, this
  # stream pushes its own branch per RULING-007) plus TWO disclosed,
  # real, non-blocking gaps this filing names but does NOT fix: (1) 973-
  # fixture-backpressure-slides's own S3 caption ("A fixed concurrency
  # limit is your pushback valve.") still overflows even the widened
  # 70% box by 27.7px -- pre-existing, out of this SOW's scope, newly
  # VISIBLE only because the gate is now honest, not newly caused; (2)
  # S1's "doЯ" mirrored sweater logo, root-caused precisely below,
  # confirmed pre-existing and explicitly named out of scope per Master's
  # own instruction not to fix it in this filing.
next_three_acts:
  - "Master: independently re-verify (view the fresh 974 render directly,
     re-run verify-caption-cta-overflow.mjs, re-run the gate) before
     merging -- same discipline this chain has used at every prior
     self-correction."
  - "If accepted: someone (not chartered by this filing) should author-fix
     973-fixture-backpressure-slides's own S3 caption (shorten the
     string) OR decide the 70% box should widen further -- named here so
     it isn't silently lost, NOT fixed in this filing since 973 is
     outside comic-slides-bubbles-SOW-25's own cited scope (974 only)."
  - "Separately, NOT chartered by this filing: closing the 'doЯ' mirrored-
     logo gap requires either (a) authoring dedicated patch-corrected
     '-right' art for every profrod expression pose (act-puzzled,
     act-teaching, etc. -- a real asset-production task, not a code fix),
     or (b) a code-side fix that detects a garment-print pose lacking
     dedicated '-right' art and refuses the CSS-mirror fallback for it
     (degrading to un-mirrored + wrong-facing rather than mirrored +
     backwards-logo) -- a real design decision requiring Master/product
     judgment, out of this stream's own unilateral authority."
ledger:
  - claim: caption-overflow-gate-fontsize-bug-fixed
    state: SHIPPED
    commit: "ducktyper@8c6f2ca0 (branch stream/comic-slides-expressions-
      fonts-bake-chrome)"
    check: "BEHAVIORAL. Root cause confirmed by direct measurement, not
      guessed: verify-caption-cta-overflow.mjs measured every
      slideCaption at a HARDCODED 'representative 24px base' font size
      (Math.round(24*0.62) = 15px actual caption font) instead of the
      REAL font size the render path computes (ComicSlideCore.tsx's own
      `const fontSize = baseFontPx(width, layout)`, which for a real
      1080px single-layout frame is 43px -> 27px caption font, nearly 2x
      the gate's wrong assumption). Measured directly (packages/comic-
      primitives/scripts/verify-caption-cta-overflow.mjs, pre-fix state):
      974-S1's real caption ('One register, part one: stop adding
      typefaces.') at the gate's wrong 15px font measured 350.4px
      (PASS, under the 504px budget); at the REAL 27px render font the
      SAME string measures 630.7px (a genuine 126.7px OVERFLOW of that
      same budget) -- confirmed via a direct side-by-side measurement
      script before writing any fix.

      Mechanism from string-overflow to VISUAL vertical clip, traced
      through the real code, not assumed: BottomChrome's caption
      `<span>` (ComicFrame.tsx) has `maxWidth` but no `whiteSpace:
      nowrap`, so an overflowing string WRAPS to a second line inside a
      row that is `position:absolute; bottom:0; height:
      CHROME_HEIGHT_BOTTOM` (40px) at the very bottom of the frame's own
      clip boundary -- the wrapped second line pushes past that boundary
      and gets clipped by the frame's own edge. A width bug that LOOKS
      like a vertical-placement bug, exactly the wrinkle Master's own
      spawn message flagged as needing real resolution, not a guess:
      confirmed (a), a real gate-fidelity bug, NOT (b) a missing
      vertical-fit check (the gate script's own job -- 'does the string
      fit AT ALL' -- was always the right check; its INPUT, the assumed
      font size, was wrong).

      Fix, real and traced: (1) new packages/comic-slides/src/
      compositions/helpers/fontSize.ts splits `baseFontPx`+`LayoutName`
      out of layout.ts into a dependency-free module (no
      @sa/comic-primitives import) specifically so a plain node/tsx
      script CAN import the real render-path function directly without
      transitively evaluating @sa/comic-primitives's barrel (which pulls
      in brand/active.ts's bundler-only `virtual-active-brand.brand.yaml`
      specifier and throws ERR_MODULE_NOT_FOUND outside a real Remotion/
      Vite bundle -- the same constraint packages/covers/scripts/verify-
      no-panel-containers.mjs's own header already documents for a
      sibling case). layout.ts re-exports both names for back-compat;
      ComicSlideCore.tsx's own existing import is untouched, confirmed
      via `npx tsc --noEmit -p packages/comic-slides` clean. (2)
      verify-caption-cta-overflow.mjs now imports baseFontPx from
      fontSize.ts and computes each slide's REAL caption font size from
      its own authored `layout` field (defaulting to \"single\", matching
      ComicSlideCore's own default), instead of a hardcoded guess -- the
      two can never drift into two different numbers again, by
      construction, not by convention.

      Second real finding, made while fixing the first (not assumed):
      once the gate measured real font sizes, EVERY existing caption in
      the corpus overflowed the OLD 60% box, not just 974's -- 973-
      fixture-backpressure-slides's own two captions overflow it too
      (measured 561.7px and 639.7px against a 504px budget), confirming
      this was a systemic box-sizing gap, not a one-fixture fluke. Fixed
      by widening BottomChrome's own `maxWidth` from 60% to 70% (the
      real minimum, with margin, that fits the corpus's own worst
      caption against a conservative 8-tick budget) -- ComicFrame.tsx and
      the gate script's own new CAPTION_MAXWIDTH_PCT constant are the
      single shared source of truth for this value, cross-referenced in
      both files' own comments so they can't drift apart again.

      Real render proof, viewed directly, not claimed: dt comic-slides-
      render against the real 974 fixture, post-fix, all four PNGs
      viewed directly -- S1's caption ('One register, part one: stop
      adding typefaces.') and S3's caption ('Hierarchy comes from
      layout, not a font salad.') both render in full, single line, not
      clipped by the frame's own bottom border. Re-ran the SAME render
      command a second time after removing all temporary debug code:
      byte-identical PNG sizes both times (1124053/1053334/541530/572487
      bytes for S1-S4), confirming determinism and that the committed-
      diff state (not some intermediate debug state) produces the proven
      output.

      Gate re-run, both directions proven live (not merely asserted):
      pre-fix, verify-caption-cta-overflow.mjs run against the real
      974/973 fixtures correctly reproduces the bug (S1/S3 both
      OVERFLOW); post-fix, the SAME command against 974 PASSES with real
      margin (608.0px/612.0px and 608.2px/612.0px -- close but genuinely
      under, not a coincidence of rounding).

      Full gate clean: packages/comic-primitives AND packages/comic-
      slides both typecheck clean (`npx tsc --noEmit`), both lint:ci
      clean (0 warnings), packages/comic-primitives vitest 376/376
      (UNCHANGED from SOW-25's own baseline -- this fix touched no
      tested behavioral surface, only a script and two small layout
      constants), full monorepo `npm run typecheck` / `npx dt lint-ci` /
      `npm test` all clean (grepped the full test-suite log directly for
      failure/error markers after the run, not merely eyeballing a
      truncated tail -- zero real failures, only expected-red test NAMES
      from tests that intentionally exercise failure paths). `dt verify`
      itself was NOT used as the final gate: it fails on `capabilities-
      check`, confirmed via a disposable comparison worktree
      (git worktree add, not git stash -- this chain's own stash-
      collision-risk lesson) to be a PRE-EXISTING drift present at
      SOW-25's own cited commit 7fc8a6c8, before any of this filing's
      changes -- used the documented lighter gate instead (WORK-REPO.md:
      `dt hygiene-check && npm run typecheck && dt lint-ci && npm test`),
      all four stages run back to back, all clean."
    gate: "npx tsc --noEmit -p packages/comic-primitives AND packages/
      comic-slides; npm run lint:ci -w @sa/comic-primitives -w @sa/comic-
      slides (0 warnings each); npx vitest run in packages/comic-
      primitives (376/376, unchanged); npx dt hygiene-check && npm run
      typecheck && npx dt lint-ci && npm test at monorepo root (all
      clean, test log grepped for failure markers); npx tsx packages/
      comic-primitives/scripts/verify-caption-cta-overflow.mjs 974-
      fixture-profrod-one-register-slides (FAILED pre-fix reproducing
      the real bug, PASSED post-fix with real margin, both runs shown);
      npx dt comic-slides-render --protocol=974-fixture-profrod-one-
      register-slides, all four PNGs viewed directly post-fix, byte-
      identical across two independent runs"
  - claim: mirrored-logo-defect-root-caused-and-confirmed-out-of-scope
    state: SHIPPED
    commit: "N/A -- investigation only, no fix landed, per Master's own
      explicit instruction not to fix without reporting first"
    check: "BEHAVIORAL investigation, not a code-read guess. Confirmed
      the visible defect directly (S1's rendered PNG shows 'doЯ' on the
      sweater). Independently re-verified Master's own diff claim
      (`git diff 8a847df5..7fc8a6c8`) AND widened it to the entire real
      mechanism chain, not just the two files Master named: zero diff
      across facing.ts, assetRegistry.ts, CharacterAdapter.tsx,
      PanelCore.tsx, CharacterRenderer.tsx, AND characterKinematics.ts --
      confirms this is genuinely pre-existing and untouched by items
      3/4's own commits, more thoroughly than the spawn message's own
      citation alone.

      Root cause traced to ground truth via two temporary debug traces
      (console.error, added and removed clean -- confirmed via `git
      status --short` showing zero diff on both instrumented files after
      removal, no residue left in the committed tree): (1) PanelCore.tsx's
      own `resolveCharRefForRender` overrides the authored `x: centre`
      with the bubble solver's own resolved placement for S1's single-
      speaker panel -- traced live: solver resolves S1's profrod to
      `x: right`. (2) CharacterAdapter.tsx's own `shouldFlip = isRightSide
      !== (ref_.flip ?? false)` therefore computes `true` (authored
      flip:false, solved x:right). (3) S1's dialogue resolves
      `activeVariant` to `\"act-puzzled\"` (an expression-pose swap, not
      the raw authored `variant: default`) -- confirmed live via the same
      debug trace, matching comic-slides-bubbles-SOW-25's own ledger text
      ('974-S1's own act-puzzled variant'). (4) `resolveFacing(\"profrod\",
      \"act-puzzled\", \"right\")` (packages/assets/src/characters/
      facing.ts) looks up `PROFROD_DIRECTIONAL[\"act-puzzled\"]` -- absent
      (the map covers only 4 poses: default, mouth-closed, mouth-mid,
      mouth-wide) -- so it falls through to its OWN documented fallback:
      `{ assetKey: pose, cssMirror: true }`, i.e. plain CSS `scaleX(-1)`
      on the un-mirrored base asset.

      Confirmed the asset layer is innocent, not guessed: decoded and
      viewed the raw embedded PNG inside profrod-act-puzzled.svg directly
      (base64-extracted, not inferred) -- it reads 'Rod' correctly,
      un-mirrored, matching every other profrod pose asset checked
      (default.svg, all three mouth-cycle variants, default-right.svg
      rendered three independent ways: inline DOM, at-scale with
      deviceScaleFactor 2, and via <img src> over a local HTTP server
      matching the real pipeline's own consumption pattern -- all
      correct). The CSS `scaleX(-1)` CharacterRenderer.tsx applies for
      the fallback case mirrors the WHOLE image, including the sweater
      logo, because act-puzzled.svg (unlike default-right.svg) has no
      patch-compositing layer to counter-mirror just the logo region --
      it was never given one, because PROFROD_DIRECTIONAL's own coverage
      only reaches 4 of profrod's 60+ poses.

      This is a real, PRE-EXISTING, already-DOCUMENTED interim gap:
      facing.ts's own header comment names the CSS-mirror path as
      'today's behavior, the documented fallback until that pose's art
      lands' -- i.e. the asset-coverage rollout that would close this gap
      was already known incomplete before this stream ever touched
      anything. NOT fixed in this filing, per Master's own explicit
      instruction to report plainly rather than fix without asking --
      closing it is either a real asset-production task (dedicated
      patch-corrected '-right' art per pose) or a real design-tradeoff
      code change (refuse the mirror fallback for garment-print poses
      lacking dedicated art, degrading to wrong-facing-but-correct-text
      instead of right-facing-but-backwards-text) -- both judgment calls
      outside this stream's own unilateral authority, named in
      next_three_acts above rather than silently dropped."
    gate: "N/A -- investigation-only claim, no code changed for this
      finding. Verification method: git diff across the full real
      mechanism chain (6 files, zero touches by items 3/4's own commits);
      two temporary debug traces added/removed clean (git status --short
      confirmed zero residue); direct decode-and-view of 3 separate SVG
      source assets' embedded raster PNGs (act-puzzled, default,
      default-right) plus 3 independent Playwright re-renders of
      default-right.svg alone (inline DOM, at-scale, http-served <img>)."
---

# SOW — comic-slides-bubbles, Rev 26 (self-correction: caption overflow gate, RULING-332 items 3-4)

## What this filing does

Self-correction on `comic-slides-bubbles-SOW-25`. Master independently
viewed the fresh 974 render that filing cited and found a real,
undisclosed defect SOW-25 did not name: S1 and S3's bottom-bar captions
visibly cut off by the frame's own bottom border, despite
`verify-caption-cta-overflow.mjs` reporting PASSED when run directly
against the same fixture. This filing root-causes that contradiction
precisely, fixes it for real, proves the fix with a fresh render viewed
directly, and separately investigates (without fixing, per instruction)
a second defect Master found: S1's mirrored "doЯ" sweater logo.

## The caption bug: root cause, precisely

Master's own spawn message posed two possibilities: (a) the gate's width
measurement doesn't match Chromium's real render, or (b) the cutoff is a
vertical-positioning problem the gate never checks. **It is (a), exactly**
— confirmed by direct measurement, not a guess. The gate hardcoded
`captionFontSize = round(24 * 0.62) = 15px` with the comment "a
representative 24px base." The REAL render path
(`ComicSlideCore.tsx`'s own `baseFontPx(width, layout)`) computes `43px`
for a real 1080px single-layout frame → `27px` caption font — nearly 2x
the gate's wrong assumption. At the gate's wrong font size, S1's caption
measured 350.4px (a comfortable PASS under the 504px budget); at the
REAL font size the same exact string measures 630.7px — a genuine 126.7px
overflow of the same budget.

The reason this LOOKS like a vertical clip rather than a width overflow:
`BottomChrome`'s caption `<span>` has `maxWidth` but no `whiteSpace:
nowrap`, so the overflowing string wraps to a second line inside a
`position:absolute; height:40px` row sitting at the very bottom of the
frame's own clip boundary — the wrapped line pushes past that boundary
and gets clipped by the panel's own edge. A width bug wearing a vertical
bug's clothes.

## The fix

Two coordinated changes, both landed on `stream/comic-slides-expressions-
fonts-bake-chrome` at `ducktyper@8c6f2ca0`:

1. **The gate now measures the REAL font size.** `baseFontPx` +
   `LayoutName` moved to a new dependency-free file
   (`packages/comic-slides/src/compositions/helpers/fontSize.ts`) so the
   gate script can import the actual render-path function directly
   instead of re-deriving a guess — the two literally cannot drift into
   different numbers again, by construction. (The split was necessary,
   not cosmetic: the old home, `layout.ts`, imports `PANEL_GAP` from
   `@sa/comic-primitives`'s barrel, which transitively evaluates
   `brand/active.ts`'s bundler-only `virtual-active-brand.brand.yaml`
   specifier and throws `ERR_MODULE_NOT_FOUND` under plain node/tsx — the
   same constraint `packages/covers/scripts/verify-no-panel-containers.mjs`
   already documents for a sibling case.)

2. **The caption box itself was genuinely undersized.** Once the gate
   measured real font sizes, EVERY existing caption in the corpus
   overflowed the old 60% box — not just 974's. 973-fixture-backpressure-
   slides's own two captions overflow it too (561.7px and 639.7px against
   504px). Widened `BottomChrome`'s `maxWidth` from 60% to 70% — the real
   minimum, with margin, that fits the corpus's worst existing caption.
   `ComicFrame.tsx` and the gate script now share one named constant
   (`CAPTION_MAXWIDTH_PCT`) so this can't silently drift apart again.

Proof, not claim: re-ran the gate against 974 pre-fix (reproduces the bug
live) and post-fix (PASSES with real margin — 608.0px/612.0px, not a
rounding coincidence). Re-rendered 974 fresh via `dt comic-slides-render`
and viewed all four PNGs directly: S1 and S3's captions now render in
full. Re-ran the render a second time after removing all temporary debug
code — byte-identical PNG sizes both times, confirming the proven output
matches the actually-committed diff.

## Honest disclosure: 973's own S3 caption still overflows

The 70% box is the real minimum that fits the CORPUS'S WORST caption —
except one. 973-fixture-backpressure-slides's own S3 caption ("A fixed
concurrency limit is your pushback valve.") still overflows even 70% by
27.7px. This is pre-existing (973 predates this stream's own work,
untouched by it), out of `comic-slides-bubbles-SOW-25`'s own cited scope
(974 only), and only newly VISIBLE because the gate is now honest — not
newly caused. Named in `next_three_acts`, not fixed here.

## The "doЯ" mirrored logo: root-caused, confirmed pre-existing, NOT fixed

Per Master's own explicit instruction, investigated this fully and
report plainly rather than fixing without asking first.

**Confirmed independently, beyond Master's own citation:** `git diff
8a847df5..7fc8a6c8` across the ENTIRE real mechanism chain — not just the
two files Master checked, but every file actually in the call path
(`facing.ts`, `assetRegistry.ts`, `CharacterAdapter.tsx`,
`PanelCore.tsx`, `CharacterRenderer.tsx`, `characterKinematics.ts`) —
shows zero touches by items 3/4's own commits.

**Root cause, traced to ground truth via two temporary debug traces**
(added and removed clean; `git status --short` confirmed zero residue in
the committed tree both times):

1. `PanelCore.tsx`'s own `resolveCharRefForRender` overrides S1's
   authored `x: centre` with the bubble solver's own resolved
   placement — traced live: the solver resolves S1's profrod panel to
   `x: right`.
2. `CharacterAdapter.tsx`'s `shouldFlip = isRightSide !== (ref_.flip ??
   false)` therefore computes `true`.
3. S1's dialogue resolves `activeVariant` to `"act-puzzled"` (an
   expression-pose swap, not the raw authored `variant: default`) —
   matches SOW-25's own ledger text about this exact variant.
4. `resolveFacing("profrod", "act-puzzled", "right")` looks up
   `PROFROD_DIRECTIONAL["act-puzzled"]` — absent (the map covers only 4
   of profrod's 60+ poses: `default`, `mouth-closed`, `mouth-mid`,
   `mouth-wide`) — so it falls through to `facing.ts`'s own documented
   fallback: plain CSS `scaleX(-1)` on the un-mirrored base asset.

**Confirmed the asset itself is innocent**, not guessed: decoded and
viewed the raw embedded PNG inside `profrod-act-puzzled.svg` directly —
reads "Rod" correctly, un-mirrored, same as every other pose checked
(`default.svg`, all three mouth-cycle variants). Also confirmed
`default-right.svg` (the 4 poses that DO have dedicated art) composites
correctly three independent ways (inline DOM, at-scale, HTTP-served
`<img>` matching the real pipeline). The CSS mirror flips the WHOLE
image because `act-puzzled.svg`, unlike `default-right.svg`, has no
patch-compositing layer to counter-mirror just the logo region — it was
never given one.

**This is a real, pre-existing, already-documented interim gap** —
`facing.ts`'s own header names the CSS-mirror path as "today's behavior,
the documented fallback until that pose's art lands." The asset-coverage
rollout that would close this was already known incomplete before this
stream touched anything. Confirmed genuinely out of scope for items
3/4; **not fixed here**, per instruction — closing it is either real
asset production (dedicated art per pose) or a real product/design
tradeoff (refuse-mirror-and-degrade vs. mirror-and-show-backwards-text),
named in `next_three_acts`, not silently dropped.

## Where to look

Fresh render, viewed directly by this session before filing:
`/Users/rodbot/Documents/SA_Media/renders/comic-slides/974-fixture-profrod-one-register-slides/974-fixture-profrod-one-register-slides_S1_linkedin-carousel.png`
(and `_S2_`, `_S3_`, `_S4_` siblings) — S1/S3 captions now render in
full; S1's mirrored logo is still present, as expected (not fixed, named
above).

## Channel audit

All decisions this session are filed in the SOW/ruling chain: yes.
`RULING-332` remains the origin charter for items 3-4 (unaffected by
this self-correction — the caption-overflow and mirrored-logo defects
are both pre-existing gaps in that dispatch's own design/coverage, not
regressions this filing introduces). `comic-slides-bubbles-SOW-25` is
the filing this self-corrects. No new ruling requested — this is a
same-stream self-correction on an already-open chain, not an escalation.

— DUCKTYPER stream (comic-slides-bubbles), 2026-08-20
