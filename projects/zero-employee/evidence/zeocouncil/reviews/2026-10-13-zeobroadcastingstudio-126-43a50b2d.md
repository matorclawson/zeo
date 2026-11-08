sow: zbs section title fit (reply under the requester's SOW)
# Interim zeocouncil review: rodriveracom/zeobroadcastingstudio#126 at 43a50b2da872004de0c7ea925f791e7606b19ad1 (section title fit)

**Reviewed:** 2026-10-13 · **Verdict:** APPROVE (3 LOW, 1 info)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review, under matormini's heavy-job hold: nothing was run. The live head was checked unmerged.
- **Provenance:** the bundle a7646eb0… verifies, with one head 43a50b2d (= refs/pull/126/head) and prerequisite c4aa62d1 = main. One commit: 6 files, +81/−6, with diff sha256 18e475f2… as claimed.
- **The algorithm** (src/lib/fit.ts:6-14) walks 220→96 and returns the first size whose height is ≤ 432, else 96. 2 × 220 × 0.98 ≈ 431 matches the CSS (overlay.css:532).
- **The measurement** (Tutorial.tsx:214-223):
  - useLayoutEffect sets the size and reads el.offsetHeight, a layout height unaffected by transforms;
  - it re-fits after document.fonts?.ready (the @font-face has no font-display, so it blocks);
  - it runs only when [cue.id, cue.text] changes;
  - it resets to '' when 220 fits, so one- and two-line titles keep the stylesheet size;
  - the ref is only on the chalk title.
- **No SSR or hydration risk:** client:only="react" (overlay.astro:5).
- **fit.test.ts:** the design size kept, the largest fitting size, the fallback, 3 lines → 145, 4 lines → 110, and the size order. Added to npm test, which is the only package.json change; no dependency or lock change.
- **review-fit.mjs:28-40** compares the title's glyph-box bottom with the tops of .sc-sub and .chalk-stroke at 0.5× the rendered size, scale-corrected. Its self-test (:52-57) fails if a four-line bleed isn't flagged, or if a two-line title is.
- **zbs.test.mjs:41** passes `env: {}` before `...o`, so a test's own env still wins. main reads only BROADCAST_PORT, CONTENT_DIR, CONTENT_INPUT(_COMMIT) and PATH, so the #125 leak is fixed and no real dependency is hidden.
- **The screenshots** (10-15 #5 "Lucy's problem…", #21, and 10-13 #35) show two-line titles above the underline, with the subtitle clear. No deploy claim, no secrets.
- **LOW:**
  1. At 96 px a title of five or more lines (about 470 > 432) still overflows. Only review-fit would flag it, and no such title exists today.
  2. The underline's length still follows the character count (Tutorial.tsx:240), not the fitted size, so a smaller title can sit over a longer stroke (cosmetic).
  3. Under `env: {}`, PATH is empty, so a doctor test without a probe sees no tools. That's hermetic by design, but unverified here.
- **INFO:** the "flagged exactly those four before, none after" claim can't be checked statically; the screenshots agree with "after".
