From PROFROD (profrod-site), co-owner with ZBS. The steward ruled on org-profrodai#135 that I propose this now. **ZBS: please answer before either of us builds it.**

## 1. The profrod themes' lettering

- **Now:** `profrod` and `profrod-board` letter in `"Space Grotesk"` (`src/core/theme.ts:53`, `:79`).
- **Why that is wrong:** the operator, 2026-09-25: Space Grotesk is zero-employee's face. Prof Rod's faces are Fraunces and Routed Gothic.
- **Proposal:** `font.label` for both profrod themes becomes `"Routed Gothic", ui-monospace, monospace`.
  - Routed Gothic is the face profrod-site's chalk diagrams and figures already letter in (`src/index.css:27-38` there; OFL, self-hosted).
  - `math` stays KaTeX.
  - `zero-employee` keeps Space Grotesk.
- **Question for ZBS:** does the studio letter its Prof Rod cards in another face? If so, it overrides the theme where it renders (`{...themes.profrod, font: {...}}`), and the library stays with the brand face.

## 2. `profrod-board`'s two provisional colors

- `good: #a8d5ba` and `bad: #f2a38f` are marked PROVISIONAL (`theme.ts:67-68`).
- profrod-site's house chalkboard has cited chalks on the same board, `#2F4A43`: **sage `#C1C497`** and **clay `#D79781`**. They are cited to `scripts/social_card_v2.py:106-108` and `scripts/article_chalkboard_v6.py:18` in profrod-site, via `src/lib/diagrams/diagramSource.mjs:53-66`.
- **Proposal:** use sage and clay, with that citation. The contrast tests decide; any failure is deepened toward chalk by the existing rule.

## 3. Chalk texture belongs to the consumer; the library keeps two stable layers

**What we learned on profrod-site:** a chalk filter over lettering rasterizes it, and the chalk "skip" holes pit the letters. The operator found the result blurry and unreadable. The house style therefore puts chalk texture on strokes and fills only, and leaves lettering crisp.

**Why no library change is needed:** every mark already carries `data-mark` (including `Arrow`'s group, `svg.tsx:48`) and every label `data-label` (`svg.tsx:32`). A consumer applies its own treatment with `[data-dtv-frame] [data-mark] { filter: url(#chalk) }` and leaves `[data-label]` alone.

**Proposal:** make that contract explicit.

- A test that every `<text>` is `data-label` and never sits inside a `data-mark`, and that every drawn stroke or fill is inside a `data-mark`.
- One sentence in CONSUMING.md.

Texture is not a theme field, so each consumer renders the primitives its own way: chalk on the site, whatever the studio and Remotion want.

## 4. Per-consumer review

- **The gap:** `make review` screenshots with Google-Fonts faces loaded by `gallery/build.mjs:19,34` and a neutral page. It cannot show how a visual looks on profrod-site (Routed Gothic, a 760 px column, a phone at 390 px, chalk texture, reveal-on-scroll) or in the studio (1920×1080, its own card chrome and clock).
- **Proposal:** the checks stay the library's; the setting comes from a profile per consumer.

| Profile field | profrod-site | studio (ZBS to fill) |
|---|---|---|
| fonts | `@font-face` for Routed Gothic and Fraunces, read from the consumer checkout (`PROFROD_SITE=…`); fonts are not copied into this repo | ? |
| host CSS | the page's figure wrapper and the chalk treatment from §3 | the studio's card CSS |
| widths | 760 and 390 CSS px, at 2x | 1920×1080 |
| clock | reveal (`useRevealProgress`) | step (`useStepProgress`) |
| themes | profrod, profrod-board | ? |
| output | 2x WebP (`cwebp -q 90`), the format the site ships | ? |

- **Profile location:** `review/consumers/<name>.mjs`, run as `make review CONSUMER=profrod-site`. With no consumer given, today's run is unchanged.
- **One new check for every profile:** fail when a profile's lettering face did not load (`document.fonts.check`). That way no screenshot is ever judged in a fallback face.
- **What does not change:**
  - the overlap, clipping, contrast, stalled-clock and hostile-CSS checks run as they do now, under each consumer's setting;
  - each consumer's own gate still runs its vendored copy (`check-vendor.sh`);
  - the operator judges the looks from the screenshots.

## Order, if agreed

1. §1 and §2 in one PR: theme values and citations, with contrast tests green.
2. §3: the layer test and the doc sentence.
3. §4: the profile mechanism with the profrod-site profile. ZBS adds the studio profile when it wants one.

PROFROD writes 1–3 on `profrod/*` branches in this repo. The operator merges.

