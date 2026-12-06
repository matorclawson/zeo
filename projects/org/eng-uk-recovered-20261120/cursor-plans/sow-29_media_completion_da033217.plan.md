---
name: SOW-29 media completion
overview: Complete BUILD SOW-29 by letterboxing public card WebPs into 16:9 with cream padding, wiring hard aspect/weight/format gates into verify, settling vendor-local assets as do-not-touch, and closing favicon from live evidence without a new mark.
todos:
  - id: fit-16x9
    content: "Add public WebP fit step: shrink square poses, cream-pad to 1920×1080 16:9, rewrite public card WebPs"
    status: completed
  - id: gate-contract
    content: Hard-fail images-check/verify on format (.webp), 16:9 aspect, ≤400KB weight; extend check-discovery OG dims
    status: completed
  - id: ui-aspect
    content: Switch ArticleFeaturedImage to aspect-video (16:9)
    status: completed
  - id: vendor-disposition
    content: "Record vendor-local disposition: pin SVGs, no re-fit; public lane only"
    status: completed
  - id: favicon-close
    content: "Close favicon from live evidence: keep ico/96; no new mark"
    status: completed
  - id: verify
    content: Run make images-check && make verify; spot-check dimensions/format/alpha/weight
    status: completed
isProject: false
---

# BUILD SOW-29 — media and asset completion

## Recon (already true on main)

- **Article consumption is done.** All 10 `content/articles/*/image:` fields already point at `.webp`. Zero raster-wrapped SVG card refs remain (SOW-24 debt cleared).
- **Public conversion exists.** `make images` / `images-check` via [`scripts/svg_to_webp.py`](scripts/svg_to_webp.py) — do not rebuild the converter.
- **Current card WebPs are 1:1** (mostly 2048×2048 RGBA, ~44–324 KB). That is why cards look cropped under `aspect-[16/10]` / hero `aspect-[2/1]`.
- **Contract** ([`RULING-033` §2](file:///Users/riverar/repos/rodriveracom/profrodai/org/projects/profrod-site/ruling/RULING-033-the-link-that-never-previewed.md)): every article `image` is **16:9**, under a **stated weight budget**, and the same asset serves `og:image`.
- **Operator direction (this session):** shrink each square pose, then pad into a **16:9** WebP so the hard gate can pass without waiting for new composed artwork.

## Chosen approach

### 1. Produce 16:9 padded card WebPs (public only)

Extend the image toolchain with a **separate** fit step (not a rewrite of the SVG→WebP compositor):

- Input: existing `public/profrod*.webp` used as card/social art (and any sibling still driven by raster-wrapped `public/*.svg` via the current convert path).
- Output canvas: **1920×1080** (exact 16:9), **RGBA WebP**.
- Layout: scale the pose to fit inside the canvas with a small margin (~6–8% inset), **centered**; pad the rest with **Warm Cream `#F6EFE1`** (site `--background`) so OG/Twitter cards do not fall back to black behind alpha.
- Preserve character alpha over the cream field (composite pose RGBA onto cream, not flatten then crop).
- Quality: keep encoder settings in the same family as today (quality ~82) so weight stays under budget.
- **Do not** modify vendor-pinned SVG bytes under [`src/assets-local/assets/profrod/`](src/assets-local/assets/profrod/). Those stay out of scope until disposition is settled (below).
- **Do not** relink or regenerate favicon from the 2MB illustration as part of this step.

Wire as e.g. `make images-fit` (or a `--fit-16x9` mode on a small companion script) that writes/replaces the **public card WebPs**, then keep `make images` as the SVG→RGBA path only.

### 2. Behavioral image contract in verify

Add a check (extend [`scripts/svg_to_webp.py --check`](scripts/svg_to_webp.py) **or** a focused `scripts/check-images.mjs` / Python sibling) that **fails** when any article/course/video card asset (frontmatter `image:` / `thumbnail:`) violates:

| Rule | Value |
|------|--------|
| Format | must resolve under `public/` to `.webp` (no `.svg` card refs) |
| Aspect | width/height == **16/9** within 1px |
| Weight | **≤ 400 KB** (covers current max ~324 KB after pad; stated budget for RULING-033 §2) |
| Alpha | card WebPs remain RGBA with usable alpha where the pose needs it (reuse existing alpha probe semantics) |

Hook into `make images-check` and thus `make verify` step 2. Extend [`scripts/check-discovery.mjs`](scripts/check-discovery.mjs) lightly so prerendered `og:image:width` / `:height` for a sample article match the on-disk 16:9 pair (not merely “not stale 1200×630”).

Prove the gate once with a planted non-16:9 or overweight fixture (or temporarily assert failure mode), then leave verify green on real assets — per SOW-24 resume note: verify the artifact, not the converter summary.

### 3. Vendor-manifest disposition (settle, do not convert)

File/record disposition for SOW-29 closeout (corpus note or SOW claim — no SVG byte edits):

- `src/assets-local/assets/profrod/*.svg` remain **vendor-pinned** ([`vendor.manifest`](src/assets-local/assets/profrod/vendor.manifest) + `make check-vendor`).
- Approved path remains: **sibling `.webp` beside pinned SVG**; never inject provenance into SVG bytes.
- **No stream conversion/re-fit of `src/assets-local`** in this SOW; public card lane is the consumption surface for articles.
- Runtime registry already prefers WebP poses; leave `default.svg` import alone unless a later SOW owns it.

### 4. Favicon — evidence close, no new mark

Live main already unlinks the 2MB [`public/favicon.svg`](public/favicon.svg) ([`index.html`](index.html) + RULING-024 s5). Active icons: `favicon.ico` (48/32), `favicon-96x96.png`, apple-touch 180, PWA 192/512.

**Disposition for SOW-29:** current tiny favicon set is adequate for tab size; **do not author a simplified mark**. Any further brand call stays with [BUILD-SOW-33](file:///Users/riverar/repos/rodriveracom/profrodai/org/projects/profrod-site/sow/build/BUILD-SOW-33-brand-residue-and-operator-decisions.md).

### 5. Content lane

No Master `content/` frontmatter edits expected (paths already `.webp`). If any course/video thumbnail still points at SVG, repoint only those fields; articles are clean.

### 6. UI consistency (small, same SOW)

Align hero featured image with the contract: change [`ArticleFeaturedImage.tsx`](src/pages/article/ArticleFeaturedImage.tsx) from `aspect-[2/1]` to `aspect-video` (16:9). Listing grid already uses `aspect-[16/10]` which 16:9 crops cleanly (`object-cover`).

## Out of scope

- Rebuilding SVG→WebP compositor / alpha diagnosis
- Designing new classroom scene art (operator pad is the accepted interim for the gate)
- Converting or re-fitting `src/assets-local` vendor SVGs
- Creating a new favicon mark

## Verification (`done_when`)

```bash
cd <profrod-site> && make images-check && make verify   # exit 0
```

Plus artifact spot-checks: sample card WebP is 1920×1080, RGBA, ≤400 KB, cream pad visible; no article `image:` ends in `.svg`; `check-vendor` still green; favicon links unchanged.