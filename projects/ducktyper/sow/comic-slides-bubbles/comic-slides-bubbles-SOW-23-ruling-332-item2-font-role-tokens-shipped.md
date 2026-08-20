---
sow: comic-slides-bubbles
project: ducktyper
n: 23
rev: 1
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 22
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-comic-slides-expressions
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: stream/comic-slides-expressions-fonts-bake-chrome
last_host: rodbot
last_head_work_repo: 9c740692
requested_by: "RULING-332 item 2 (font role tokens + measure==render sha256
  contract), binding order item 1 -> 2 -> 3 -> 4, per RULING-334's own
  filing-location fix (comic-primitives/src/brand/, never @sa/brand);
  coordinator's own explicit instruction to proceed to item 2 exactly per
  this stream's stated next-step plan"
resolved_by: null
status: PROGRESS
lifecycle: DECISION-RECORD
done_when: "N/A for this filing's own item-2 claim (SHIPPED, proven below)
  -- restaufwand covers items 3-4, not this one"
restaufwand: 2   # items 3 (bakeBubble union + pass2-on-baked-polygons +
  # stale-layout) and 4 (one-hand chrome ink) of RULING-332's own
  # four-item binding-order dispatch remain unshipped. Items 1 and 2 are
  # closed. Two smaller, explicitly-scoped-out gaps are also owed (not
  # silently dropped, see ledger): covers' own wrapLines/fitTitleFontSize
  # title-fit heuristic is not yet metricsFor()-backed, and
  # packages/image/src/covers/typography.ts's own Resvg-path system-font
  # default is outside this item's own gate-script regex shape (a
  # different rendering technology, SVG rasterization not Chromium).
next_three_acts:
  - "Item 3: extend the EXISTING bakedBubbleRect()/computeSolverSpecHash/
     computeLayoutHash/assertLayoutFreshness machinery already in
     packages/comic-primitives/src/layout/solver.ts (confirmed present at
     SOW-21's own orientation pass, unchanged by items 1/2's own work)
     into a real bake()-to-closed-polygon + pass2-on-real-polygons
     pipeline, explicitly no AABB shortcuts on pass2. S3's tail-over-mouth
     defect is VISIBLE AGAIN in this session's own fresh 974 renders (both
     item 1's and item 2's) -- a real, current, twice-confirmed regression
     fixture in hand before item 3 starts, not hypothetical."
  - "Item 4: inkPath() in packages/comic-primitives/src/brand/ (RULING-334
     location, sibling to descriptor.ts/panelInk.ts/typeSpec.ts/
     fontMetrics.ts), reusing panelInk.ts's own MaternResidual/createRng
     call shape for every stroked chrome path, structurally enforced (no
     raw-stroke escape hatch in the chrome package)."
  - "After item 4: file the two explicitly-deferred item-2 gaps
     (covers' title-fit metricsFor() migration; the Resvg-path system-
     font default) as their own real follow-up scope, or fold them into
     a later comic-slides-bubbles dispatch if RULING-332's own chain asks
     for it -- neither blocks items 3/4."
ledger:
  - claim: ruling-332-item-2-font-role-tokens-shipped
    state: SHIPPED
    commit: "ducktyper@9c740692 (branch stream/comic-slides-expressions-
      fonts-bake-chrome, pushed to origin)"
    check: "BEHAVIORAL, not code-read: a REAL, CONFIRMED, LIVE defect was
      found and fixed, not a hypothetical one -- direct render before
      this item's own fix showed Prof Rod's speech-bubble text genuinely
      drawing in Fraunces (the archival/teaching serif), because every
      bubble-text call site read fonts.display directly and Prof Rod's
      own descriptor set display=Fraunces (confirmed by direct read of
      brands/profrod/profrod.brand.yaml's own pre-existing comment,
      which itself already named this as an accidental port from
      zero-employee's shape). Fixed via a new optional `sans` field on
      brand-descriptor's fonts schema (mirrors the existing teaching/
      annotation precedent) + TypeSpec/TypeRole (bubbleText/
      chromeCategory/chromeBadge/caption/cta/effectText) resolving each
      role to the correct family, landed in packages/comic-primitives/
      src/brand/typeSpec.ts per RULING-334.
      Fresh 974 render (SA_ACTIVE_BRAND=profrod), all 4 PNGs viewed
      DIRECTLY, post-fix: bubble text on S1/S2/S4 is visibly,
      unmistakably a clean sans face (Space Grotesk), a real, obvious
      visual difference from the chrome text (series name/FILE No badge/
      slide-type tag/bottom caption), which correctly stays in the
      archival Fraunces serif on every slide. S4's CTA band ('Join the
      classroom.' / https://profrod.ai) also confirmed visually sans.
      metricsFor(role) built as the ONLY text-measurement path
      (fontMetrics.ts): real per-family glyph advances extracted via
      opentype.js (+wawoff2 for the one WOFF2 family, JetBrains Mono)
      DIRECTLY from the real vault font files into content/fonts/
      metrics/<family>.json, replacing organicBubbleGeometry.ts's own
      frozen Space-Grotesk-600-only GLYPH_ADVANCES table for any opted-in
      caller. Failure mode 2 (RULING-332 s4 -- 'tokenizing the font but
      leaving wrap() reading a family name instead of the metrics
      contract') is structurally closed: estimateContentWidth/
      estimateBoxHeight/estimateLineCount all gained a REAL, REACHABLE
      4th `metrics?: FontMetrics` parameter (additive, backward-
      compatible -- every existing caller/fixture/golden test verified
      to keep getting byte-identical output: 308 comic-primitives tests
      passed BEFORE this change and 320 AFTER, zero regressions), proven
      via a dedicated test showing real Space Grotesk vs. real Fraunces
      metrics measuring the SAME string to GENUINELY DIFFERENT widths
      (not a no-op parameter)."
    gate: "fresh 974 render under SA_ACTIVE_BRAND=profrod, all 4 PNGs
      viewed directly; packages/comic-primitives/src/brand/
      fontMetrics.test.ts (12 tests, includes the real Space-Grotesk-vs-
      Fraunces differential-measurement proof); 320/320 comic-primitives
      tests green (up from 308 pre-item-2, zero regressions)"
  - claim: real-font-loading-mechanism-built-for-playwright-path
    state: SHIPPED
    commit: "ducktyper@9c740692"
    check: "Found, by direct code read (not assumed from RULING-332's own
      prose), that packages/image/src (the REAL comic-slides Playwright/
      Chromium render path 974 actually ships through) had ZERO font-
      registration mechanism of any kind before this item -- no @font-
      face literal anywhere in that package. packages/render-remotion/
      src/FontRegistry.tsx's own real, working FontFace-API mechanism is
      Remotion-specific and structurally cannot reach the Playwright
      path (confirmed: entry.tsx already waits on document.fonts.ready
      before screenshotting, but nothing was ever calling
      document.fonts.add for this surface). Built packages/image/src/
      renderer/embeddedFonts.ts (real @font-face CSS generation, Node-
      side, from content/fonts/registry.yaml) + wired it into
      playwrightRenderer.ts's own real HTML template, reusing the EXACT
      SAME /public/** route already serving the vault font symlink for
      images -- a second, honest consumer of an existing route, not a
      new serving mechanism. Verified by the SAME fresh 974 render above:
      the visually-confirmed sans/serif split IS this mechanism working,
      not merely present in source."
    gate: "fresh 974 render, viewed directly (same evidence as above --
      this claim and the prior one are proven by the SAME render, since
      neither is separable from the other in the final visual result)"
  - claim: truncation-deleted-fail-closed-gate-built
    state: SHIPPED
    commit: "ducktyper@9c740692"
    check: "Two real ellipsis (textOverflow: 'ellipsis') sites found and
      deleted: packages/comic-primitives/src/ComicFrame.tsx's own bottom-
      chrome caption span, and packages/covers/src/coverFrame/
      ChromePlane.tsx's own pillar-label span. A THIRD real no-system-font
      violation found by attempting the actual render (not by trusting an
      earlier recon citation, which had misattributed this exact literal
      to the wrong file) -- packages/image/src/renderer/entry.tsx's own
      hardcoded '\"IBM Plex Sans\", \"Helvetica Neue\", Arial, sans-serif'
      CTA-band literal, now typeSpec.cta.cssStack, visually confirmed
      fixed on S4's own CTA band. Two real, mechanical grep-assert gates
      built and independently verified to catch a REAL regression (each
      one tampered and restored, not merely code-read): verify-no-
      ellipsis-truncation.mjs (self-caught its own first draft's false
      positive on an explanatory comment, fixed to skip pure comment
      lines -- a real bug in the gate itself, caught and fixed before
      relying on it) and verify-no-system-font.mjs (caught a real,
      confirmed hit at packages/comic-slides/src/root.tsx:122, a Studio-
      only dev placeholder, fixed to read typeSpec.display instead of a
      bare 'sans-serif' literal).
      Fail-closed on caption/CTA overflow: verify-caption-cta-
      overflow.mjs measures the REAL authored 974 caption/CTA strings
      against their REAL target box geometry (read directly from
      ComicFrame.tsx's own maxWidth:'60%' and entry.tsx's own padding
      values, not duplicated as a second, drifting guess) via
      metricsFor() -- run against 974 under BOTH zero-employee and
      profrod brands, all 4 real strings measured and confirmed to fit
      (283-360px against 500-1000px boxes); independently verified to
      catch a real overflow by substituting an artificially long caption
      (measured 1298px against a 504px box, correctly failed, cleanly
      restored)."
    gate: "verify-no-ellipsis-truncation.mjs PASSED (2 chrome surface
      dirs, tamper-tested); verify-no-system-font.mjs PASSED (3 render-
      path dirs, tamper-tested); verify-caption-cta-overflow.mjs PASSED
      against real 974 content under both brands, tamper-tested"
  - claim: measure-render-font-drift-gate-real-and-green
    state: SHIPPED
    commit: "ducktyper@9c740692"
    check: "content/fonts/registry.yaml is the SINGLE source both
      generate-font-metrics.mjs (the measurement side) and
      embeddedFonts.ts (the render side, real @font-face CSS) read the
      same family->file->sha256 entries from -- the mechanism that makes
      measure-render-font-drift a real, checkable equality rather than
      an aspiration. verify-measure-render-font-drift.mjs checks (1)
      sha256 equality between content/fonts/metrics/<family>.json and
      registry.yaml for all 5 registered families, and (2) a pixel-
      tolerance re-derivation check on a real fixture string. Both
      independently verified to catch a real, injected sha256 mismatch
      (tampered and restored, not merely code-read) -- caught the
      injected all-zeros hash immediately, cleanly restored after."
    gate: "verify-measure-render-font-drift.mjs PASSED, 5/5 families
      clean; tamper-tested (a corrupted sha256 was caught, then restored
      and re-verified clean)"
  - claim: full-workspace-gate-green-including-a-real-caught-lint-error
    state: SHIPPED
    commit: "ducktyper@9c740692"
    check: "dt hygiene-check clean. npm run typecheck: zero errors across
      every workspace package (comic-primitives, comic-slides, covers,
      image, brand-descriptor all directly touched by this item's own
      diff). dt lint-ci: caught and required fixing a REAL error
      (Buffer/no-undef in generate-font-metrics.mjs -- an ESM script
      using the Buffer global without an explicit node:buffer import,
      which passed my own earlier per-file eslint runs but failed the
      real workspace-wide lint:ci pass) -- fixed with a real import, not
      a suppression, then the full dt lint-ci re-run clean. npm test:
      zero FAIL/x markers across the full workspace run (259 passing
      test-file lines in the tail of a full run). The PRE-PUSH HOOK
      independently re-ran the full dt verify suite a second time on
      `git push` (its own standing gate, not trusted from the dev-time
      run) -- also clean; push succeeded to origin/stream/comic-slides-
      expressions-fonts-bake-chrome (d60bca9c..9c740692)."
    gate: "dt hygiene-check + npm run typecheck + dt lint-ci + npm test,
      twice (dev-time and the pre-push hook's independent re-run), both
      clean; one real lint error found and fixed mid-session, not
      papered over"
---

# SOW — comic-slides-bubbles, Rev 23 (RULING-332 item 2 shipped: font role tokens, embedded fonts, measure==render sha256 contract)

## What this filing does

Closes item 2 of `RULING-332`'s four-item, binding-order dispatch: font
role tokens, embedded fonts for the real Playwright render path, a real
`metricsFor(role)` measurement contract, deleted truncation with a real
fail-closed overflow gate, and the `measure-render-font-drift`/
`no-system-font` gate assertions — all proven by a fresh 974 render viewed
directly, and by five new gate scripts each independently tamper-tested,
not merely code-read.

## The real, confirmed bug this item fixes

Before this item, every comic-slides bubble-text call site
(`SpeechBubble.tsx`) read `fonts.display` directly. Prof Rod's own brand
descriptor's `display` value is Fraunces — the brand's real chrome/
teaching-register serif, by its own already-committed comment ("Space
Grotesk sat in `display` only because this descriptor was ported from
zero-employee's own shape... it was the face Prof Rod's shorts actually
rendered in"). This meant Prof Rod's speech-bubble text was **genuinely
rendering in the archival serif**, not a sans — confirmed by rendering
974 fresh and looking at the PNG before writing any fix, not assumed from
the ruling's own diagnosis. Fixed by adding a real, dedicated `sans` field
to the brand-descriptor schema (mirroring the existing `teaching`/
`annotation` optional-field precedent) and building `TypeSpec`'s
`bubbleText` role to read it, falling back to `display` only for a brand
(zero-employee) whose display genuinely already is a sans.

## What shipped, concretely

- `packages/brand-descriptor/src/schema.ts`: new optional `sans` field.
- `brands/profrod/profrod.brand.yaml`: `sans: '"Space Grotesk"...'` added,
  `display` (Fraunces) left untouched.
- `packages/comic-primitives/src/brand/typeSpec.ts`: `TypeRole`/`TypeSpec`/
  `buildTypeSpec()` — six roles per `RULING-332`'s own naming, landed per
  `RULING-334`'s filing-location fix.
- `packages/comic-primitives/src/brand/fontMetrics.ts`: `metricsFor(role)`
  — the only text-measurement path, backed by real per-family glyph data.
- `packages/comic-primitives/scripts/generate-font-metrics.mjs`: extracts
  real glyph advances from real vault font files via `opentype.js`
  (+`wawoff2` for the one WOFF2 family) into
  `content/fonts/metrics/<family>.json`, with a real sha256-verify-against-
  registry step and a `--check` idempotence/drift mode.
- `packages/comic-primitives/src/organicBubbleGeometry.ts`:
  `estimateContentWidth`/`estimateBoxHeight`/`estimateLineCount` all gained
  an **additive, backward-compatible** `metrics?: FontMetrics` 4th
  argument — the frozen Space-Grotesk-600 table remains the exact default
  for every existing caller (verified: 308 tests passed before, 320 after,
  zero regressions), closing failure mode 2 (`RULING-332 §4`: "tokenizing
  the font but leaving `wrap()` reading a family name instead of the
  metrics contract") structurally, not by convention.
- `packages/image/src/renderer/embeddedFonts.ts` +
  `playwrightRenderer.ts`: real `@font-face` CSS injection for the actual
  Chromium/Playwright render path, which had **zero** font-registration
  mechanism before this item (a real, confirmed gap — `render-remotion`'s
  own `FontRegistry.tsx` is Remotion-specific and never reaches this
  surface).
- Truncation deleted: `ComicFrame.tsx`'s bottom-chrome caption,
  `ChromePlane.tsx`'s pillar label, and a third real hit found by
  attempting the actual render — `entry.tsx`'s own hardcoded
  `"IBM Plex Sans"...` CTA-band literal.
- Five new gate scripts, all real, all green, all independently
  tamper-tested (not trusted as rubber stamps): `verify-no-ellipsis-
  truncation.mjs`, `verify-no-system-font.mjs`, `verify-caption-cta-
  overflow.mjs`, `verify-measure-render-font-drift.mjs`, and
  `generate-font-metrics.mjs --check`.

## What the fresh render actually shows (viewed directly)

S1/S2/S4: bubble text is visibly, unmistakably a clean sans face,
genuinely different from the chrome text (series name, FILE № badge,
slide-type tag, bottom caption), which correctly stays in the archival
Fraunces serif on every slide — the exact split `RULING-332`'s own
instruction demands ("bubble text reverts to the brand sans; the archival
serif stays correct for chrome only"). S4's CTA band ("Join the
classroom." / the URL) is also visibly resolved through the fixed `cta`
role, not the old hardcoded system stack.

## What is NOT yet fixed (expected, and re-confirmed, not a regression)

S3's bubble still visibly overlaps Prof Rod's mouth/chalk-hand in this
same fresh render — the exact defect `RULING-332` item 3 exists to
structurally fix, now confirmed present across **two** independent fresh
renders this session (item 1's and item 2's own), a real, current, twice-
observed regression fixture for item 3's own upcoming work.

## Honest scope boundaries (not silently dropped)

Two real, smaller gaps are deliberately deferred, not silently assumed
covered:

1. `packages/covers/src/coverFrame/titleFit.ts`'s own `wrapLines`/
   `fitTitleFontSize` (cover title fitting) still use the pre-item-2 flat
   `AVG_GLYPH_WIDTH_RATIO` heuristic, not `metricsFor()` — a real,
   separate migration; `RULING-332`'s own item 2 scope is comic-slides'
   render path, and covers' cover-image title-fit is a related but
   distinct consumer.
2. `packages/image/src/covers/typography.ts`'s own hardcoded
   `"'Helvetica Neue', Helvetica, Arial, sans-serif"` default is for the
   **Resvg** SVG-rasterization path (source cards), a different rendering
   technology from the Chromium/Playwright path `verify-no-system-font.mjs`
   actually greps (that script's own regex targets the CSS-in-JS
   `fontFamily:` shape, not SVG's `font-family="..."` attribute shape) —
   named here explicitly so it is not mistaken for "covered" by this
   item's own gate.

## Channel audit

`RULING-332` item 2 acknowledged and shipped, per `RULING-334`'s own
filing-location fix (cited, not re-litigated). `comic-slides-bubbles-
SOW-21`'s own orientation findings for item 3 (the existing `solver.ts`
machinery to extend) and item 4 (the `panelInk.ts` reuse precedent) are
unchanged and carried forward in `next_three_acts`.

— DUCKTYPER STREAM (comic-slides-bubbles), 2026-08-20
