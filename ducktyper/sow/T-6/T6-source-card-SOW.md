# SOW — T6 · phase-e2 Overlay Visuals → **Source-Card Pivot** — STATUS & HANDOFF

> **Rev: post-T6-9, source-card pivot locked.** Continuation brief for a fresh
> session. Read top to bottom before touching the repo. **This document
> supersedes all earlier T6 handoffs and specs** — where it disagrees with the
> original tarball spec, the Decision-B SOW, or the post-T6-7 handoff, **this
> wins.** It reflects what is committed and `verify-full`-green on the repo, plus
> the doctrine change the operator approved this session.
>
> Repo: `sovereignagents-platform`, branch `feat/54-arxiv`, Node 22, macOS,
> operator = riverar. Media vault at `$SA_MEDIA_ROOT` (default `~/Documents/SA_Media`).
> HEAD at handoff: `232e278c` (+ the image-pkg-exports edit applied on top).

---

## 0. What this work is — and what just changed

T6 added **overlay visuals** to the episode pipeline: an episode moment can
introduce an external source (an arXiv paper, a tweet, a logo) as a sticker
cutout, time-windowed, drawn in a stable layer above the stage.

**The original mechanism was a screenshot.** `paper-anchor` captured
`arxiv.org/abs/<id>` live via Playwright and pasted the PNG into the frame.
That spine is fully built and green (T6-1…T6-9). **But the rendered result is a
dud:** the full arXiv abstract page, shrunk to sticker size on a 9×16 mobile
frame, is an unreadable decorative prop (see Episode 903 render). The goal was a
legible recognition anchor — the title/author block, readable at a glance.

**The pivot (operator-approved this session):** stop screenshotting. **Render our
own source cards from authored YAML.** A new general primitive, `source-card`,
draws an *authentic recreation* of a source medium — arXiv looks like arXiv, X
looks like a real tweet — from hand-authored fields, to PNG, deterministically.
`paper-anchor` becomes a thin **`arxiv` preset** of `source-card`. `sticker-image`
stays for real images (logos, photos). This generalizes cleanly: the same
primitive will later cover FT, WSJ, the Anthropic blog, Simon Willison's blog,
Reddit, etc. — one primitive, consistent treatment, no fetch, no keys.

**Net effect:** the screenshot-era capture path, the arXiv DOM-selector fragility,
and the entire deferred PDF-raster decision (Decision A / E251 / T6-10) are
**retired.** Rendering replaces capturing.

---

## 1. Status at a glance

| # | Tarball | Status |
|---|---|---|
| T6-1 | `phase-e2-overlay-ir-schema` | ✅ shipped, committed, green |
| T6-2 | `phase-e2-overlay-authoring-schema` | ✅ shipped, committed, green |
| T6-3 | `phase-e2-overlay-resolve-stage` | ✅ shipped, committed, green |
| T6-4 | `phase-e2-overlay-emit` (+ `-wiring`) | ✅ shipped, committed, green |
| T6-5 | `phase-e2-overlay-dispatcher` | ✅ shipped, committed, green |
| T6-6 | `phase-e2-paper-anchor-primitive` | ✅ shipped, committed, green |
| T6-7 | `phase-e2-sticker-image` | ✅ shipped, committed, green |
| T6-8 | `phase-e2-overlay-link-media` | ✅ shipped, committed, green |
| — | `phase-e2-harness-episode-visuals` | ✅ shipped, committed, green |
| **T6-fix** | `phase-e2-image-pkg-exports` | ✅ shipped + **applied** (`2026-06-03T15:05:51Z`); see §2.2 |
| T6-9 | `phase-e2-paper-anchor-fixture` (Episode 903) | ✅ shipped; renders end-to-end. **To be migrated** to source-card (SC-5). |
| ~~T6-10~~ | ~~`phase-e2-pdf-raster`~~ | ❌ **CANCELLED** — retired by the pivot (§5.7) |
| **SC-1** | `phase-e2-source-card-schema` | ⬜ **next**, after recon (§7) |
| **SC-2** | `phase-e2-source-card-arxiv` | ⬜ todo |
| **SC-3** | `phase-e2-source-card-x` | ⬜ todo |
| **SC-4** | `phase-e2-source-card-resolve` | ⬜ todo |
| **SC-5** | `phase-e2-source-card-fixture` | ⬜ todo |

**Where we stand:** the full compile→IR→render spine works end to end. Episode 903
renders ProfRod + an arXiv sticker correctly. The *only* thing wrong is that the
sticker is a shrunk screenshot instead of a legible rendered card — which is
exactly what the SC-* chain fixes. Nothing in the spine needs to be torn out; the
pivot swaps the **content of the PNG** (capture → render) and adds an authoring
surface, leaving the IR event, the dispatcher, the sticker treatment, and the
asset-serving symlink intact.

---

## 2. What shipped this session (context for the fresh Claude)

### 2.1 T6-9 fixture — Episode 903
`content/episodes/fixture-e2-paper-anchor.md` (id `903`, `format: moments`,
`series: "Sovereign Agents"`). Three hold beats exercising the paper-anchor path:
`anchor-intro-01` (top-right, md), `anchor-recall-02` (center, lg, **same source**
— proves cacheKey dedup), `anchor-clear-03` (empty closer). Authored to match the
authoritative fixture format of `fixture-attention-video-overlay.md` (id 902), not
the stale captions fixture (id 900). Validated against every `02-validate`
predicate and the clean-room install/verify/idempotent gates. Renders correctly.

### 2.2 `@sa/image` package-exports fix (root cause + fix)
**Symptom:** after T6-9, `make fixture-capture` failed at the `resolve-overlays`
stage — `orchestrator.ts:21` imports `captureScreenshot` from
`@sa/image/screenshots`, but `packages/image/package.json` declared only
`"type": "module"` (no `main`, no `exports`), so node/tsx could not resolve the
subpath **at runtime** (the compile recipe is
`node packages/comic-episodes/src/render/extract-ir.mjs` — it does **not** apply
tsconfig `paths`). Sibling `@sa/episode-ir` resolved only because it *has*
`main`+`exports`. `verify-full` stayed green because tsc/lint/build use tsconfig
`paths` and never do a real tsx runtime compile of this path.

**Fix (applied):** surgical JSON edit adding `main: "./src/index.ts"`, `types`, and
an `exports` map (`.`, the dir-index subpaths
`backgrounds/covers/formats/overlays/screenshots/ssr/cli`, plus a `"./*"` file
catch-all). Empirically reproduced the 404 without exports and proved resolution
with them via a real node+tsx test. Operator applied; install+verify green
(breadcrumb recorded). **Note:** this wrote `packages/image/package.json.bak`;
gitignored (`*.bak`), do not commit.

### 2.3 Playwright browser install (host setup, not a code bug)
After the exports fix, the compile advanced into `resolve-overlays` and failed at
`browserType.launch: Executable doesn't exist`. This is a one-time host step, not
a wiring bug: `make image-playwright-install` (= `npx playwright install
chromium`). Operator ran it. **After the pivot, arXiv live-capture goes away — but
Playwright likely remains required** because the SSR→PNG cover path may render
through Chromium (see recon §7a). Keep the browser installed.

---

## 3. Locked decisions (this session)

Captured verbatim from the operator's choices so the fresh Claude does not
relitigate them:

1. **Build `source-card` as the general primitive; make `paper-anchor` a thin
   `arxiv` preset of it.** Keep `paper-anchor` authoring valid (aliases to
   `outlet: arxiv`); migrate the fixture. `sticker-image` stays untouched for real
   images.
2. **First presets: `arxiv` + `x` (tweet).**
3. **Content is fully authored in YAML.** No fetch, no network, no API keys.
   Deterministic, byte-identical across machines.
4. **Authenticity over branding.** Cards must look like they were screenshotted
   from the real medium — *not* like Sovereign Agents. `@sa/brand` contributes
   **only** the outer sticker treatment (`StickerWrapper` border/shadow/tilt) and
   any fallback card — **never the card interior.** Card interiors are
   foreign-brand by design (arXiv's serif + red; X's sans + light card).
5. **Authentic recreations, NO provenance/URL required.** The operator owns
   authenticity per-episode; no enforced source link, no "illustration" tag.
6. **X preset: light mode only**, **no avatars** (too small to read). Layout:
   display name **bold** + grey `@handle` + grey `·` + relative time + tweet body
   + a faint engagement row (reply/retweet/like glyphs) + the `𝕏` mark.
7. **arXiv preset: stylized PDF title block** (the operator's Image 2 reference) —
   centered serif title, an author grid (name / affiliation / email-style line),
   thin **black rules** above and below the title, and a small arXiv-id badge in
   **arXiv red (`#b31b1b`)**.
8. **Truncation defaults (overridable):** arXiv title ≤ ~90 chars / 3 lines,
   authors ≤ 4 then "et al."; X tweet ≤ ~240 chars / ~6 lines, display name ≤ 25,
   handle ≤ 15. Card width tracks the existing `sm/md/lg` fractions
   (18% / 28% / 40%), but type is sized so the headline / first tweet line is
   legible at `sm` on a 9×16 frame — that legibility floor is the whole point.

---

## 4. As-built pipeline today (the spine the pivot rides on — UNCHANGED bytes)

```
content/episodes/*.md   moment.overlays[]  (authoring)
        │  content-collections.ts: OverlayAuthoringSchema  (paper-anchor | sticker-image)
        ▼
02-validate.ts          + arXiv policy (E250 / E251 / E252)
        ▼
04-resolve.ts           ResolvedMoment.overlays + cacheKey + resolvedPath  (pure/sync)
        ▼
resolve-overlays.ts     runResolveOverlaysStage(): materialize the PNG
   ▲ called from orchestrator.compile(), BETWEEN 04-resolve and 05-emit
   │ capture = @sa/image captureScreenshot (dependency-injected)
        ▼
05-emit.ts              push overlayVisual StageEvents
        ▼
episode-ir schema.ts    OverlayVisualEvent in StageEventSchema; SCHEMA_VERSION = 4
        ▼
OverlayDispatcher.tsx   filters overlayVisual @ tMs → routes on overlayKind → primitive
   mounted in EpisodeComposition stable layer, zIndex 70 (below captions' 80)
        ▼
PaperAnchor / StickerImage  (episode-visuals/src/anchors/)
   <StickerWrapper strength="full" rotation={tilt}> → <Img staticFile(resolvedPath)>
```

The pivot changes **only the middle** — what `resolve-overlays` puts into the PNG —
plus the authoring surface. The IR event, dispatcher, sticker treatment, and the
`public/anchors → $SA_MEDIA_ROOT/anchors` symlink (T6-8) all stay.

---

## 5. The source-card architecture (what the SC-* chain builds)

### 5.1 Authoring schema — `content-collections.ts`
Extend `OverlayAuthoringSchema` (currently `discriminatedUnion("kind",
[PaperAnchor, StickerImage])`) to add a `source-card` member, sub-shaped by
`outlet`:

```yaml
overlays:
  - kind: source-card
    outlet: arxiv            # arxiv | x
    # ── arxiv fields ──
    title: "Attention Is All You Need"
    authors: ["Ashish Vaswani", "Noam Shazeer", "Niki Parmar"]   # ≤4 → "et al."
    arxivId: "1706.03762"    # optional → renders the red badge
    # ── x fields ──
    # handle: "karpathy"
    # displayName: "Andrej Karpathy"
    # text: "the most important ..."
    # timestamp: "2:14 PM · Jun 3, 2026"   # authored, optional
    position: top-right      # existing 7-value OverlayPositionEnum
    size: md                 # sm | md | lg
```

- `paper-anchor` authoring **stays valid** and normalizes to
  `source-card / outlet: arxiv` (title from the authored source/title) — back-compat
  for any existing episode, including the fixture before SC-5 migrates it.
- `sticker-image` is **untouched.**
- Per-outlet required-field validation lives in `02-validate` (§5.3), since a Zod
  discriminated union keys on one discriminator (`kind`); the `outlet` sub-shape is
  validated structurally where practical and in `02-validate` for the
  cross-field rules.

### 5.2 IR — `packages/episode-ir/src/schema.ts`
The IR event already carries only `{ overlayKind, resolvedPath, position, size,
durationMs, … }` — **not** `source`/`outlet`/content (that is why capture/render
must precede emit; the IR points at a finished PNG). The card content never needs
to reach the IR. **Proposed:** add `"source-card"` to the `overlayKind` enum and
**bump `SCHEMA_VERSION` 4 → 5** (strict schemas make any stale cached IR a hard
load crash — intended). `paper-anchor` may be dropped from the IR enum (authoring
alias only) since a rendered arxiv card and a rendered paper-anchor are
byte-identical at render time — **confirm during SC-1** whether to keep
`paper-anchor` in the IR enum for a softer migration or collapse it. Dispatcher
routing (§5.5) treats `source-card` and `paper-anchor` identically.

### 5.3 Validate — `02-validate.ts` + `errors.ts`
- New error codes (next free numbers; `E253–E259` are reserved): **`E253`
  source-card-missing-field**, **`E254` source-card-unknown-outlet`.**
- `outlet: arxiv` requires `title`; `outlet: x` requires `handle` + `text`. Missing
  → `E253`. Unknown `outlet` → `E254`.
- The old arXiv-policy codes shift meaning: **`E250`** (paper-not-arxiv) and
  **`E251`** (first-page-gate) are no longer meaningful for rendered cards. `E251`
  / the PDF-raster gate is **removed** (§5.7). `E252` (sticker-image-is-arxiv)
  stays — it still guards the `sticker-image` policy boundary.

### 5.4 Resolve — `resolve-overlays.ts` (THE BIG CHANGE: render, don't capture)
Today the stage live-captures arXiv via the injected `captureScreenshot`. After
the pivot, for `source-card` it **renders our own React card to a PNG** through the
`@sa/image` SSR→PNG path (the same mechanism covers use), with **no network**:

1. Compute the content cacheKey (§5.4.1).
2. If `anchors/<cacheKey>.png` exists → done (cache hit; deterministic).
3. Else render the `SourceCard` component (outlet sub-renderer) to a PNG buffer
   via the SSR→PNG helper and write it to `anchors/<cacheKey>.png`.

`sticker-image` is unchanged (verify-only; never fetched). `paper-anchor`
(normalized to `source-card / arxiv`) goes through the render path. **The injected
`captureScreenshot` dependency is no longer used by the card path** — it can be
dropped from the overlay resolve once nothing captures (confirm no other caller).

**5.4.1 cacheKey for cards.** The as-built key is
`overlayCacheKey(kind, source, mode) = sha256("${kind}|${source}|${mode ?? ""}")`,
with placement (`position`/`size`) deliberately excluded so one PNG is shared
across placements. For source-cards the *authored content* is the render input, so
the key must hash the content, not a `source` string. **Proposed extension:**

```
overlayCacheKey(source-card) =
  sha256("source-card|" + outlet + "|" + stableStringify(contentFields)
         + "|" + CARD_STYLE_VERSION)
```

`CARD_STYLE_VERSION` is a module constant we bump whenever the card design
changes, so a restyle busts the cache and forces re-render. **Any future tool that
recomputes this key must import the real `overlayCacheKey`, never reimplement it**
(a drifted key = silent cache miss on every card). Re-pin the exact current
signature in recon §7b before editing.

### 5.5 Render — dispatcher + primitive
A rendered card is just a PNG → it sticker-wraps exactly like today. Two viable
shapes, decide in SC-2:
- **Reuse** the existing `PaperAnchor` leaf (`StickerWrapper` + `<Img>`) for
  `source-card` too — minimal change, dispatcher routes `source-card` and
  `paper-anchor` to the same leaf; or
- Introduce a `SourceCardSticker` primitive name for discovery/policy clarity,
  sharing the internal `StickerImageLeaf` helper.

Either way the **card design itself is NOT a Remotion primitive** — it is the React
component rendered to PNG at compile time in `@sa/image` (§5.6). The Remotion side
only ever paints a finished PNG. Dispatcher stays at `zIndex 70`, stable layer,
below captions.

### 5.6 Card visual specs (the foreign-brand interiors)
The `SourceCard` SSR component lives in `@sa/image` (alongside covers, since it
shares the SSR→PNG renderer), with one sub-renderer per outlet:

- **arxiv** — white card; serif stack (`"Source Serif 4", Georgia, serif` — this
  is already `fontTokens.serif`, conveniently the right face); large centered bold
  title; thin **black rules** above/below the title (Image 2); author grid (name
  **bold**, affiliation, email-style line); small arXiv-id badge in **`#b31b1b`**.
  Truncation per §3.8.
- **x** — white card; system sans (`-apple-system, "Helvetica Neue", Arial,
  sans-serif`); display name **bold** + grey `@handle` + grey `·` + relative time;
  tweet body at a readable size; faint engagement row (reply/retweet/like glyphs);
  `𝕏` mark top-right; **no avatar.** Light mode only. Truncation per §3.8.

**Critical implementation note (from the cover path):** covers render through
Playwright, where **CSS variables do not resolve** — `designTokens.ts` exists
precisely to wrap HSL triples into literal `hsl()` strings for that path. The
`SourceCard` components must therefore use **literal color strings** (hex / `hsl()`
/ named), never `var(--x)`. For foreign-brand interiors this is natural (arXiv red
`#b31b1b`, tweet greys, link blue are literals anyway). Confirm the renderer in
recon §7a — if covers actually use resvg rather than Playwright, the same
literal-color rule still holds.

### 5.7 What the pivot RETIRES
- **arXiv live screenshot** (Playwright navigation to `arxiv.org/abs/<id>`),
  including the `<TITLE_BLOCK_SELECTOR>` watch-item and arXiv DOM/rate-limit risk.
- **`PAPER_ANCHOR_FULL_PAGE`** capture behavior (the cause of the shrunk-page dud).
- **Decision A / `first-page` / PDF-raster / `E251` gate / T6-10** — entirely
  cancelled. No poppler, no pdfium, no PDF rasterization. We draw the title block;
  we never rasterize a PDF.
- The injected `captureScreenshot` dependency in the overlay resolve path (pending
  confirmation nothing else uses it there).

---

## 6. The SC-* tarball chain (each sandbox-proven before the next, T6 discipline)

| # | Tarball | Contents |
|---|---|---|
| **SC-1** | `phase-e2-source-card-schema` | content-collections `source-card` authoring member + `outlet` shape; `paper-anchor`→`arxiv` normalization; IR `overlayKind` += `source-card` + `SCHEMA_VERSION` 4→5; `02-validate` per-outlet checks; `errors.ts` `E253`/`E254`; retire `E251` gate. |
| **SC-2** | `phase-e2-source-card-arxiv` | `SourceCard` SSR component + **arxiv** sub-renderer (Image-2 title block) in `@sa/image`; the SSR→PNG render helper used by resolve; harness case; discovery/manifest if a new primitive name is introduced. |
| **SC-3** | `phase-e2-source-card-x` | **x** (tweet) sub-renderer + harness case. |
| **SC-4** | `phase-e2-source-card-resolve` | rewire `resolve-overlays` to render-from-authored (cacheKey extension §5.4.1) instead of capture; drop the capture dep from the card path; dispatcher leaf decision (§5.5). |
| **SC-5** | `phase-e2-source-card-fixture` | migrate Episode 903 `fixture-e2-paper-anchor.md` to `source-card / arxiv`; add an `x` beat; operator re-captures the baseline. |

Sequencing rationale: schema first (everything keys off it), then the two
renderers (provable in isolation against the SSR→PNG harness with zero pipeline
wiring), then the resolve rewrite (the one stage that changes behavior), then the
fixture last (so the baseline captures the final look).

---

## 7. Pending recon — RUN BEFORE CUTTING SC-1

Two unknowns must be pinned against current bytes (the SSR→PNG path was not in the
last recon — the bundle showed `@sa/image/ssr` only by export-count). Build nothing
until these return:

**(a) The `@sa/image` SSR→PNG contract.** Exactly how a React component becomes a
PNG buffer: the `ssr/renderBrandPrimitive` signature + the
`renderer/playwrightRenderer.ts` (or resvg) path, what props/wrapper it expects,
the output buffer type, and **whether covers render through Playwright or resvg**
(determines the literal-color constraint emphasis, though §5.6 holds either way).
This is the load-bearing dependency for SC-2/SC-3.

**(b) The current `overlayCacheKey` / `04-resolve` signature.** Confirm the exact
present-day `overlayCacheKey(...)` signature and where `resolvedPath` is computed,
so the source-card content-hash branch (§5.4.1) extends it correctly rather than
forking a parallel key.

Suggested single capture block (operator pastes the inline sections **and** uploads
the file; remember `/usr/bin/find`, clean blocks, separate git pastes):

```bash
OUT="/tmp/sourcecard-recon2-$(date +%Y%m%d-%H%M%S).txt"
{
  echo "===== META ====="; date; echo "HEAD: $(git rev-parse --short HEAD)"

  echo; echo "===== (a) SSR->PNG CONTRACT ====="
  echo "--- @sa/image/src/ssr dir ---"; /usr/bin/find packages/image/src/ssr -type f | sort
  echo "--- ssr/index.ts ---"; sed -n '1,140p' packages/image/src/ssr/index.ts
  echo "--- renderBrandPrimitive ---"; sed -n '1,160p' packages/image/src/ssr/renderBrandPrimitive.ts 2>/dev/null
  echo "--- renderer dir ---"; /usr/bin/find packages/image/src -name 'playwrightRenderer*' -o -name '*resvg*' | sort
  echo "--- playwrightRenderer head ---"; sed -n '1,160p' packages/image/src/renderer/playwrightRenderer.ts 2>/dev/null
  echo "--- a cover that calls the SSR->PNG path (pattern to mirror) ---"; sed -n '1,160p' packages/image/src/covers/index.ts

  echo; echo "===== (b) overlayCacheKey + 04-resolve ====="
  grep -rn -A14 'function overlayCacheKey' packages/episode-compiler/src
  echo "--- 04-resolve overlay block ---"; grep -n -E 'overlayCacheKey|resolvedPath|cacheKey|overlays' packages/episode-compiler/src/stages/04-resolve.ts
  echo "--- resolve-overlays current capture call (what gets replaced) ---"; grep -n -E 'capture|PAPER_ANCHOR_FULL_PAGE|arxivAbsUrl|fullPage' packages/episode-compiler/src/stages/resolve-overlays.ts

  echo; echo "===== END ====="
} | tee "$OUT"; echo "WROTE: $OUT"
```

Already in hand (no re-recon needed): full `@sa/brand` source, `tokens.ts` /
`fonts.ts` / `designTokens.ts`, the orchestrator import line, `OverlayDispatcher`,
the two primitives, `content-collections.ts` + `02-validate.ts` overlay shapes, the
Makefile.

---

## 8. Binding as-built contracts (reuse byte-for-byte; do NOT re-derive)

- **IR:** `SCHEMA_VERSION` currently **4** (`episode-ir/src/constants.ts`);
  `OverlayVisualEventSchema` is `.strict()`, first member of `StageEventSchema`;
  carries `overlayKind` (enum) + `resolvedPath` + `position` (full 14-value
  POSITIONS) + `size` (`sm|md|lg`) + `durationMs` + base (`startMs`, `momentId`,
  `sourceLine?`). No `source`/`mode`/content on the IR.
- **Authoring:** `OverlayPositionEnum` = 7 values
  (`top-left|top-right|center|left|right|bottom-left|bottom-right`);
  `OverlaySizeEnum` = `sm|md|lg`; `OverlayAuthoringSchema =
  discriminatedUnion("kind", […])`, all members `.strict()`;
  `MomentSchema.overlays: array(...).optional()`.
- **cacheKey (current):** `overlayCacheKey(kind, source, mode) =
  sha256("${kind}|${source}|${mode ?? ""}")`; placement excluded;
  `resolvedPath = "anchors/" + cacheKey + ".png"`, **`$SA_MEDIA_ROOT`-relative**;
  computed pure/sync in `04-resolve.ts`.
- **resolve-overlays:** runs in `orchestrator.compile()` between stage 4 and 5;
  `runResolveOverlaysStage(resolved, options)`; capture dependency-injected; default
  `allowPlaceholders: false` (CI-safe hard fail); `log` defaults to
  `console.error`/stderr (preserves the extract-ir.mjs stdout-for-IR invariant);
  empty-overlay episodes do zero work; de-dups by cacheKey.
- **Dispatcher:** `OverlayDispatcher.tsx` in `comic-episodes/src/dispatchers/`;
  props `{ stageTimeline, tMs }`; active test half-open `[startMs, startMs+durationMs)`;
  size→width `sm 18% / md 28% / lg 40%`; container `position:absolute; inset:0;
  pointerEvents:none; zIndex:70`; mounted in `EpisodeComposition` stable layer
  inside `SplitScreenDispatcher`, before `CaptionsDispatcher`.
- **Primitives:** `episode-visuals/src/anchors/{PaperAnchor,StickerImage}.tsx`;
  `StickerWrapper` imported from **`@sa/comic-primitives/StickerWrapper`** (subpath;
  resolves via workspace symlink with no tsconfig `paths` entry); `rotation` is a
  plain number; barrel `anchors/index.ts` → `@sa/episode-visuals/anchors`.
- **Asset serving (T6-8):** `make link-media` symlinks `public/anchors →
  $SA_MEDIA_ROOT/anchors`; Remotion resolves `staticFile("anchors/<cacheKey>.png")`.
  Remotion "Cannot read a file outside the project" = missing PNG or broken symlink.
- **Brand:** `@sa/brand` builds to `dist/` (proper `exports`); tokens at
  `packages/brand/src/tokens.ts` (`colorTokens.primary = "24 85% 55%"` atomic
  orange, `accent = "45 70% 50%"` brass); `fontTokens.serif = '"Source Serif 4",
  Georgia, serif'` (the arxiv face). **Card interiors use foreign-brand literals,
  not these tokens** — `@sa/brand` is only the sticker wrapper + fallback.

---

## 9. Working method & installer contract (BINDING — reuse exactly)

Every change ships as a `.tar.gz` patch tarball, never loose edits:

```
<name>/
  README.md  install.sh  verify.sh        # at ROOT
  payload/
    files/<repo-mirrored-paths>            # verbatim NEW files
    lib/apply_*.py                         # one stdlib edit-script per edited file
```

- **install.sh:** `set -euo pipefail`; `--check` / `--repo DIR` / `--help`; repo-root
  sentinel = `content-collections.ts` (walk up); idempotent (sentinel-skip); `.bak`
  on first touch (removed on no-op, kept on real edit, restored on failure);
  breadcrumb appended once to `.sa-applied-tarballs.log` as
  `<iso8601-utc>\t<name>\t<short-sha|nogit>`.
- **apply_*.py:** pure stdlib, **no regex in edit logic** — exact-string anchors,
  `count == 1` (fail loud otherwise); POST-sentinel skip (idempotent); `fail()` →
  `exit 3`; POST-verify the change took; JSON edits stay valid JSON;
  indentation-robust insert for whitespace-fragile targets (JSON arrives mangled in
  chat).
- **verify.sh:** `set -uo pipefail`; `--repo` flag; independent `grep -qF`
  assertions **including negative checks**; `FAILS` counter; exit 0 iff 0.
- **Substring trap:** `OverlayDispatcher` ⊂ `VideoOverlayDispatcher` — never anchor
  on a bare component name; always a full unique line/block.
- **Proof obligation (per tarball, before `present_files`):** faithful fixtures from
  REAL bytes → `tsc --noEmit --strict` → typed eslint (the 3 biters:
  cognitive-complexity ≤15, no-duplicate-string threshold 3, type-aware
  unnecessary-assertion) → runtime test of the new behavior (`react-dom/server` for
  components; **for SC-2/SC-3, render the card to PNG and eyeball it**) → clean-room
  install/verify/idempotent/`.bak`==pristine. Build in `/home/claude`, copy to
  `/mnt/user-data/outputs`, `present_files`. Operator runs `verify-full` on the real
  machine.

---

## 10. Operator environment quirks (learned the hard way)

- **`find` is aliased to `fd`** — use `/usr/bin/find` by absolute path in all
  diagnostic blocks.
- **Compound shell blocks** that leak stray text → zsh `parse error near '\n'` and
  the WHOLE block silently no-ops. Keep pasted blocks clean; run `git log` /
  `git status` as **separate** pastes (a blank result usually means the block
  didn't run, not that the repo is empty).
- **`set -u` + one-line `local a="$1" b="$DIR/$a"`** trips "unbound variable" —
  split `local` declarations onto separate lines.
- **`make … | grep` under `pipefail`** when make is expected to exit non-zero masks
  a passing grep — capture to a var first, then grep.
- Diagnostic capture: have the operator paste inline sections **and** upload the
  file; sanity-check the upload is fresh (stale all-`NOT FOUND` captures have been
  uploaded before).

---

## 11. Gates

- Per-package green HIDES cross-package breakage (the `@sa/image` exports bug is the
  cautionary tale: tsc/lint/build were green; only a real tsx runtime resolve caught
  it). The real bar is the **workspace** gate: `npm run typecheck` (all workspaces) +
  `make verify-full`, **plus** an actual `make fixture-capture
  episode=fixture-e2-paper-anchor` (or the SC-5 migrated fixture) that exercises the
  runtime resolve path end to end.
- `make verify-full` = clean + install + brand + tokens + content-gen +
  prisma-generate + verify (hygiene + lint:ci + typecheck + test +
  viz-discovery-audit + verify-variant-coverage) + build.
- **Known pre-existing failure, UNRELATED to T6/SC:** `@sa/studio` audio disk-cache
  LRU eviction tests (~line 170). Not a blocker.

---

## 12. Open questions / risks

- **SSR→PNG is unproven for our use** until recon §7a returns. If the cover path is
  Playwright-based, card rendering inherits the Chromium dependency (acceptable —
  already installed) and the no-CSS-vars constraint (already handled by literal
  colors). If resvg, confirm it accepts the component tree the cover path uses.
- **Authenticity edge — impersonation.** A card a viewer believes was screenshotted,
  carrying hand-authored text in a real outlet's format, is by construction a
  convincing-fake-quote generator (a fake FT headline, a tweet someone never sent).
  The operator accepted this (decision 5: authored authenticity, no provenance). No
  guardrail is built; flagged here so it's a conscious standing choice, not an
  oversight. Worth revisiting if these cards ever leave first-party episodes.
- **arXiv template fidelity.** The authentic look (Image 2) is a *PDF title block*,
  which varies by paper template — we sidestep the variance by *drawing our own*
  stylized version, so it's a recognizable recreation, not a pixel-copy of any
  specific paper. Set expectations accordingly: "looks authentically arXiv," not
  "identical to this paper's actual PDF."
- **`SCHEMA_VERSION` bump (4→5)** invalidates cached IR — intended, but coordinate if
  other in-flight work serializes IR.

---

## 13. Immediate next actions for the fresh Claude

1. Confirm git + breadcrumb state (separate pastes): `git log --oneline -15`,
   `git status`, `grep -c . .sa-applied-tarballs.log`. Expect through
   `phase-e2-image-pkg-exports` (the last applied) and the T6-9 fixture.
2. Sweep stray `.bak` (do NOT commit): `/usr/bin/find packages content -name '*.bak' -delete`
   — note this also clears `packages/image/package.json.bak` from the exports fix.
3. **Run recon §7** (SSR→PNG contract + `overlayCacheKey` signature). Build nothing
   before it returns.
4. **Cut SC-1** (`phase-e2-source-card-schema`): authoring union + `outlet` shape +
   `paper-anchor`→`arxiv` normalization + IR enum/`SCHEMA_VERSION` + `02-validate`
   `E253`/`E254` + retire the `E251` gate. Sandbox-prove per §9, ship, await
   `verify-full`.
5. Proceed SC-2 → SC-3 → SC-4 → SC-5, one tarball at a time, each proven before the
   next. SC-2/SC-3 must include a real card→PNG render in the sandbox proof, eyeballed
   against the arXiv (Image 2) and tweet references.
6. After SC-5, the operator re-runs `make fixture-capture
   episode=fixture-e2-paper-anchor` (or the renamed fixture) — the rendered arXiv card
   should now be a legible title block, and the new `x` beat a recognizable tweet.

---

*End — T6 source-card pivot SOW. Single source of truth as of this session;
supersedes all prior T6 docs.*
