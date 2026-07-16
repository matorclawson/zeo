## CARD
- Package: `@sa/image` · Path: `sovereignagents-platform/packages/image`
- Kind: library (with an internal CLI surface)
- Size: ~3,800 lines (estimated) / 57 source `.ts`/`.tsx` files · Tests: no · Golden/snapshot fixtures: no
- Maturity (one word): mixed
- Purity: mixed — pure SVG/geometry core, but filesystem/network/process/browser at the CLI, screenshot, and Playwright-render edges
- Defines brand/content facts here? yes — hex colors, font names, format dims, kind/strategy enums
- Most load-bearing thing it provides: deterministic Node-side static image generation (backgrounds, covers, overlays, screenshots)
- Top risks / smells:
  - No tests; `test` script is a stub `echo` (`package.json`); visual-regression suite is "Pending" (`README.md`).
  - `DEFAULT_NOISE_OPACITY = 0.08` (`backgrounds/choose.ts`) contradicts the "0.035" default stated in its own JSDoc and in `backgrounds/render.ts` comments.
  - `README.md` CLI/Makefile examples invoke `generate-cover`, which is not a key in `COMMANDS` (`cli/index.ts` only has `generate-animated-comic-cover` / `generate-hud-sm-shorts-cover`).

## 1. One line
`@sa/image` is a Node-only TypeScript library that generates static PNG/WebP/JPEG images — Kandinsky-style backgrounds, React-composed cover posters and video thumbnails, image overlays, webpage screenshots, and arXiv/X "source cards" — driven deterministically by a seed and exposed both as importable modules and a CLI.

## 2. What it is
This package turns structured inputs (a seed, a palette, a content record) into rendered raster image files. It has two rasterisation paths: a fast SVG path (Resvg → Sharp) for backgrounds and source cards, and a Playwright path that runs React "design" components in headless Chromium and screenshots them for covers. A "cover" here is a poster/thumbnail; a "background" is an abstract shape composition; a "source card" is a self-authored SVG recreation of an arXiv paper header or an X/tweet. The README states it replaces an external Python tool called `quackimage` for in-monorepo static-image use cases.

## 3. Public surface — what it exposes / what it can do
Root barrel (`src/index.ts`) re-exports the common entry points; some surfaces are reachable only via subpath imports (see `package.json` `exports`).

Backgrounds (`./backgrounds`)
- `renderBackground(opts: RenderBackgroundOptions): Promise<RenderedBackground>` — full pipeline: pick treatment → compose Kandinsky scene → assemble SVG → rasterise → noise overlay.
- `assembleBackgroundSVG(opts: AssembleSVGOptions): string` — build a full SVG document from placements + a background spec.
- `rasteriseSVG(svg: string, opts?): Promise<RenderedImage>` — Resvg→Sharp SVG-to-raster with optional font pinning.
- `shapeToPathElement(shape): string`; subpath-only also exposes `chooseBackground`, `renderBackgroundSpec`, `BACKGROUND_KINDS`, `DEFAULT_BACKGROUND_KIND_WEIGHTS`, `DEFAULT_NOISE_OPACITY`, and the `BackgroundSpec` union types.

Overlays (`./overlays`)
- `composeOverlays(opts: ComposeOverlaysOptions): Promise<RenderedImage>` — composite overlays onto a base using a fit strategy (Sharp).
- `planFit(opts: PlanFitOptions): FitPlan` — pure geometry for the five strategies; `placeOverlay` (nine-anchor math); `makeBlurredBackdrop`.

Formats (`./formats`)
- `resolveFormat(name): FormatDefinition` — name → `{width,height,description}`, throws on unknown.
- `listFormats()`, `getDefaultFormat()`, `getDefaultFormatName()`.

Covers (`./covers`)
- `renderComicCover(opts: RenderComicCoverOptions): Promise<RenderedImage>` — protocol record → poster via Playwright + React design.
- `renderVideoCover(opts: RenderVideoCoverOptions): Promise<RenderedImage>` — daily-post record → video thumbnail.
- Re-exports the Zod schemas (`protocolForCoverSchema`, `videoPropsForCoverSchema`, design-name enums).

SSR (`./ssr`)
- `renderBrandPrimitive(element: ReactElement, opts?): Promise<string>` — `react-dom/server` render of a React SVG primitive to a string.
- `renderBrandComponent(Component, props, opts?)`.

Screenshots (`./screenshots`)
- `captureScreenshot(opts: CaptureScreenshotOptions): Promise<Buffer>` — Playwright URL capture with cookie-banner dismissal/retry.
- `DEFAULT_DISMISS_RECIPES`, `DEFAULT_USER_AGENT`, `DEFAULT_VIEWPORT`.

Source cards (`./sourceCards`, NOT re-exported from root barrel)
- `buildArxivCardSvg(fields): string`, `buildXCardSvg(fields, opts?): string` — pure SVG builders.
- `renderArxivCard(fields, opts?): Promise<RenderedImage>`, `renderXCard(...)`; `SOURCE_SERIF_FILES`, `INTER_FILES`.

CLI (`./cli`, side-effecting: `cli/index.ts` calls `await main()` at module top level)
- Commands in `COMMANDS`: `generate-background`, `generate-animated-comic-cover`, `generate-hud-sm-shorts-cover`, `branded-screenshot`.
- Exports `parseCommandArgs<T>(argv, options)` — typed wrapper over `node:util` `parseArgs`.

Core types (`src/types.ts`): `OutputFormat` (`"png"|"webp"|"jpeg"`), `RenderedImage`, `Size`, `AnchorPoint` (nine names).

## 4. Dependencies
Internal (workspace) — directly imported in visible source:
- `@sa/dynamics` — composition math + color: `composeKandinskyScene`, `materializeShapes`, `shapeToSVGPath`, `buildLinearGradient`, `createRng`/`splitSeed`/`getRandomGradient`/`sampleGradient`, and types `Color`/`Gradient`/`PaletteName`/`Shape`/`ShapePlacement`/`Rng` (`backgrounds/*`).
- `@sa/brand` and `@sa/brand/pillarMaps` — `colors`, `typography`, `resolvePillarVisuals`, `PILLARS`, and `Pillar`/`LivingBackgroundVariant`/`AtmosphericPalette` types (cover designs, `covers/schemas.ts`).
- `@sa/atmospherics` — `LivingBackgroundStatic` (all six cover designs).
- `@sa/render-remotion` — `RemotionMator`/`RemotionRod`/`RemotionQuackster`, `toMatorVariant` (cover designs).
- `content-collections` — dynamically imported for `allProtocols`/`allDailyPosts` (`cli/commands/generateComicCover.ts`, `generateVideoCover.ts`); resolved via `tsconfig` path `../../.content-collections/generated`. Not in `package.json` (generated artifact).

Notable external:
- `@resvg/resvg-js` — SVG→PNG (`backgrounds/raster.ts`).
- `sharp` — encode/composite/blur/resize/noise (`backgrounds/*`, `overlays/*`, `renderer/playwrightRenderer.ts`).
- `playwright` — browser automation (`screenshots/capture.ts`, `renderer/playwrightRenderer.ts`); dynamically imported in both.
- `esbuild` — bundles `entry.tsx` (`renderer/build-bundle.ts`).
- `zod` — schema validation (`covers/schemas.ts`).
- `react` / `react-dom` (peer) — design components, `react-dom/client` (`entry.tsx`), `react-dom/server` (`ssr/*`).

Declared-but-unused:
- No `package.json` npm dependency is unused (all of `@resvg/resvg-js`, `esbuild`, `playwright`, `sharp`, `zod`, `react`, `react-dom` are imported).
- `@sa/assets` and `@sa/core` appear in `tsconfig.json` paths and `renderer/build-bundle.ts` esbuild `alias`, but no `import … from "@sa/assets"`/`"@sa/core"` is visible in source. `@sa/assets` is referenced only as a filesystem path (`PUBLIC_DIR = "../../../assets/public"` in `playwrightRenderer.ts`).
- `package.json` declares no `bin`, so the `sa-image` name used throughout the README is conceptual; the CLI is invoked via the `cli` npm script.

(Which packages consume `@sa/image` is not visible — see §9.)

## 5. Internal structure
- `src/index.ts` — root barrel; re-exports a subset of each submodule.
- `src/types.ts` — shared types (`OutputFormat`, `RenderedImage`, `Size`, `AnchorPoint`).
- `backgrounds/` — `spec.ts` (four treatment types + `BACKGROUND_KINDS`), `choose.ts` (seeded weighted treatment picker), `treatments/{flat,split,color-block,gradient,index}.ts` (SVG fragment renderers), `svg.ts` (assemble full SVG), `raster.ts` (Resvg→Sharp), `noise.ts` (post-raster Sharp grain), `render.ts` (orchestrator).
- `overlays/` — `strategies.ts` (five fit strategies, pure geometry), `positions.ts` (nine-anchor math), `blur.ts` (blurred backdrop), `compose.ts` (Sharp compositor).
- `formats/` — `data.ts` (12-format registry + default `instagram-post`), `types.ts`, `resolve.ts`.
- `covers/` — `comicCover/` (designs `HeroSpotlight`/`EnsembleStage`/`TypographicDrama`, `metadata.ts`, `pickDesign.ts`, `render.ts`), `videoCover/` (designs `HUDHeadline`/`DataCallout`/`PullQuote`, same shape), `schemas.ts` (Zod), `layouts.ts` + `typography.ts` (see §6 — apparently dead).
- `renderer/` — `build-bundle.ts` (esbuild IIFE), `entry.tsx` (browser `window.__renderCover`), `playwrightRenderer.ts` (Node driver, supersample + Lanczos3 downscale), `remotion-stub.tsx` + `remotion-stub-state.ts` (drop-in `remotion` shim).
- `screenshots/` — `capture.ts` (Playwright capture + retry), `dismissOverlays.ts` (cookie/banner recipes).
- `sourceCards/` — `arxivCard.ts`, `xCard.ts` (pure SVG builders), `renderSourceCard.ts` (font-pinned rasterise).
- `ssr/` — `renderBrandPrimitive.ts` (React→SVG string).
- `scripts/demo.ts` — referenced by the `demo` script and README as the validation harness, but NOT present in the provided files.

## 6. State & maturity
- Purity: mixed.
  - Pure: `backgrounds/spec.ts`, `treatments/*`, `backgrounds/svg.ts`, `overlays/strategies.ts`, `overlays/positions.ts`, `sourceCards/arxivCard.ts`, `sourceCards/xCard.ts`, `covers/layouts.ts`, `covers/typography.ts` — SVG strings / geometry only.
  - Filesystem: `writeFile`/`mkdir` in all four CLI commands; `readFile` of `dist/cover-bundle.js` and `/public/**` assets (`renderer/playwrightRenderer.ts`); font-file reads via Resvg `fontFiles` (`sourceCards/renderSourceCard.ts` → `backgrounds/raster.ts`); `esbuild.build` writing `dist/cover-bundle.js` (`renderer/build-bundle.ts`).
  - Network: `page.goto(url)` (`screenshots/capture.ts`).
  - Process/browser (child process): `chromium.launch` (`screenshots/capture.ts`, `renderer/playwrightRenderer.ts`); `process.argv`/`process.exit` (`cli/index.ts`).
  - How effects enter: imported and called directly (`sharp`, `Resvg`, `node:fs`), or via dynamic `import("playwright")`/`import("content-collections")`/`import("react-dom/server")`. Not injected via ports. The deterministic levers are parameters: `seed`, `palette`/`gradient` overrides, and explicit font-file path arrays.
- Determinism: `Math.random` is not used anywhere; randomness flows through seeded `createRng`/`splitSeed` (`@sa/dynamics`) and seed-derived hashes (`seedFromUrl` FNV-1a in `cli/commands/brandedScreenshot.ts`; LCG in `backgrounds/noise.ts`; `Math.sin`-based `random` in `renderer/remotion-stub-state.ts`). No `Date.now`/`new Date` observed; `sourceCards/xCard.ts` renders the timestamp verbatim specifically to stay deterministic. Determinism is a stated README invariant ("Same seed + same inputs → byte-identical output") but is NOT verified by any test (none exist). Screenshot capture is acknowledged non-deterministic because the captured page is (`screenshots/capture.ts` comments).
- Solid / production-looking: the backgrounds, overlays, formats, screenshots, source-card, and renderer modules are fully implemented with error handling and typed contracts; the renderer drives real Playwright + esbuild + Sharp.
- Stubbed / placeholder / WIP: `renderer/remotion-stub.tsx` + `remotion-stub-state.ts` are intentional frame-0-only shims (`interpolate` returns `output[0]`, `spring` returns `1`, `Audio`/`Video`/`Composition`/`Still` render `null`). `package.json` `test` is `echo '@sa/image: no tests yet …'`. README "Pending" items: `@sa/animated-comic`/`@sa/hud-sm-shorts` cover integration, Living-Backgrounds primitives, visual-regression suite.
- Dead / suspicious / duplicated:
  - `covers/layouts.ts` (`resolveLayout`, `pickLayoutKind`, `CoverLayout`) and `covers/typography.ts` (`renderTitleBlock`, `renderPillarBadge`, `renderIssueMarker`, `DEFAULT_TYPOGRAPHY_THEME`) are present but appear DEAD: `covers/index.ts` and `src/index.ts` both state these "old primitive renderers … were removed" and do not re-export them, and no in-package file imports them.
  - Two noise mechanisms: `backgrounds/treatments/index.ts` `buildNoiseFilter` (SVG `feTurbulence`) vs `backgrounds/noise.ts` `applyNoiseOverlay` (Sharp). `backgrounds/render.ts` forces `noiseOpacity: 0` into the SVG and applies only the Sharp one ("Resvg drops feTurbulence … silently"), so the SVG-noise path is unreachable through `renderBackground` (reachable only via the public `assembleBackgroundSVG`/`renderBackgroundSpec` exports).
  - `DEFAULT_NOISE_OPACITY = 0.08` (`backgrounds/choose.ts`) is the effective default, but the same file's JSDoc, its file header, and `backgrounds/render.ts` all say "Default 0.035".
- Notable TODO/FIXME/HACK comments: None observed (no literal `TODO`/`FIXME`/`HACK` tokens in the code; the README has a "Pending" section but no code markers).

## 7. Hardcoded facts, versions & contracts
Brand/content facts:
- Background kind weights — `flat 0.35`, `split 0.2`, `color-block 0.25`, `gradient 0.2` (`DEFAULT_BACKGROUND_KIND_WEIGHTS`, `backgrounds/choose.ts`). DEFINED HERE.
- `DEFAULT_NOISE_OPACITY = 0.08` (`backgrounds/choose.ts`). DEFINED HERE.
- HUD thumbnail colors — `BG_DARK "#231f1c"`, `BG_DARKER "#16130f"`, `TEXT_WARM_WHITE "#f5f1e8"`, `ACCENT_ORANGE "#e8621a"` (`covers/videoCover/designs/HUDHeadline.tsx`). DEFINED HERE.
- arXiv card colors — `RED "#b31b1b"`, `INK "#111111"`, `BORDER "#e3e3e3"`, `WHITE "#ffffff"`; font `SERIF "Source Serif 4"` (`sourceCards/arxivCard.ts`). DEFINED HERE.
- X card colors — LIGHT (`ink #0f1419`, `grey #536471`, `border #e3e3e3`, `bg #ffffff`, `avatarBg #ccd6dd`, `avatarFg #8899a6`), DARK (`ink #e7e9ea`, `grey #71767b`, `border #2f3336`, `bg #000000`, `avatarBg #333639`, `avatarFg #5c6e7e`), `VERIFIED_BLUE "#1d9bf0"`; font `SANS "Inter"`; embedded X-logo / verified-seal / Feather-icon SVG path strings (`sourceCards/xCard.ts`). DEFINED HERE.
- `DEFAULT_TYPOGRAPHY_THEME` — `titleColor "#0a0f1a"`, `pillarBgColor "#0a0f1a"`, `pillarFgColor "#ffffff"`, `issueColor "#0a0f1a"`, `fontFamily "'Helvetica Neue', Helvetica, Arial, sans-serif"` (`covers/typography.ts`, apparently dead). DEFINED HERE.
- Resvg fallback font default `"Source Serif 4"` (`backgrounds/raster.ts`). DEFINED HERE.
- Palette name list — `"atomic"`, `"solar_radiance"`, `"blueprint"`, `"midcentury"`, `"lounge"` (`KNOWN_PALETTES` in CLI commands; `AtmosphericPaletteEnum` in `covers/schemas.ts`). Names DEFINED HERE for validation; actual palettes IMPORTED (`@sa/dynamics`/`@sa/brand`).
- Background-kind names — `"flat"`, `"split"`, `"color-block"`, `"gradient"` (`BACKGROUND_KINDS`, `backgrounds/spec.ts`). DEFINED HERE.
- Fit-strategy names — `"overlay"`, `"stretch"`, `"center-crop"`, `"letterbox"`, `"letterbox-blur"` (`overlays/strategies.ts`). DEFINED HERE.
- Character ids — `"mator"`, `"profrod"`, `"quackster"` (`covers/comicCover/designs/EnsembleStage.tsx`); `"mator"` is the sole character in `HeroSpotlight`/`TypographicDrama`. DEFINED HERE (registry); components IMPORTED (`@sa/render-remotion`).
- Living-background variant names — 10 values incl. `"starfield"`, `"orbital-cluster"`, `"gradient-atmosphere"`, `"drift-field"`, `"weather-field"` (`LivingBackgroundVariantEnum`, `covers/schemas.ts`). DEFINED HERE (as validation enum).
- Design names — comic `"hero-spotlight"`/`"ensemble-stage"`/`"typographic-drama"`, video `"hud-headline"`/`"data-callout"`/`"pull-quote"` (design metadata + schema enums). DEFINED HERE.
- Visual magic numbers (samples): split positions `[0.35,0.4,0.5,0.6,0.65]`, block rotation `±15°`, gradient angles `[0,45,90,135,180,225]` (`backgrounds/choose.ts`); noise filter `baseFrequency "0.9" numOctaves "3"` (`backgrounds/treatments/index.ts`); default blur `sigma 20` (`overlays/blur.ts`); card geometry `CARD_W 820`, supersample `DEFAULT_TARGET_WIDTH 1640` (`sourceCards/*`). DEFINED HERE.

User-facing copy/strings:
- Default series `"Sovereign Agents"` (all three comic designs).
- Default CTA fallback `"Join Now!"` (`HUDHeadline.tsx`); fallback body `"A protocol."` (`TypographicDrama.tsx`).
- Kicker label maps — e.g. `"Tool of the Day"`, `"Feature Update"`, `"Community Digest"`, `"Article"`, `"Quick Tip"` (`HUDHeadline.tsx`).
- Card literals — `"arXiv:"` prefix and `"et al."` (`arxivCard.ts`); `".com"` wordmark (`xCard.ts`).
- CLI help/usage and error strings, and console progress strings (`"✓ generated …"`, `"→ capturing …"`).

Versions:
- `pkg version 0.0.0` (`package.json`); `private: true`, `type: "module"`.
- `esbuild ^0.23.0` — the only pinned dep; all other deps/peerDeps are `"*"`.
- esbuild bundle `target: "chrome110"` (`renderer/build-bundle.ts`).
- Default supersample `scale 2`; downscale kernel `lanczos3`; default Playwright render timeout `30_000` ms (`renderer/playwrightRenderer.ts`).
- No `SCHEMA_VERSION`/`spec v…` constant is defined or checked here. Comments reference external "SOW" sections (`§10`, `§11`, `T6`, `3.7`, `3.8`) and "Phase 2/3" labels — documentation pointers, not version identifiers.

Path/filename contracts:
- `staticFile(path) → /public/${path}` (`renderer/remotion-stub-state.ts`); served by the Playwright route `"/public/**"` from `PUBLIC_DIR = ../../../assets/public` (`renderer/playwrightRenderer.ts`).
- `BUNDLE_PATH = ../../dist/cover-bundle.js` — required by the renderer, produced by `renderer/build-bundle.ts` (`outfile dist/cover-bundle.js`).
- Font files expected at `packages/image/assets/fonts/`: `SourceSerif4-Regular.ttf`, `SourceSerif4-Bold.ttf`, `SourceSerif4-Italic.ttf`, `Inter-Regular.ttf`, `Inter-Bold.ttf` (`sourceCards/renderSourceCard.ts`).
- CLI content lookups: `content/protocols/<slug>.md` and `content/daily-posts/<date>.md` (matched by frontmatter `id`/`slug`/`date` or filename stem; README Makefile + `cli/commands/*`).
- README Makefile emits to `packages/assets/public/covers/$protocol-$format.png`.
- Format name → `{width,height}` table (`formats/data.ts`) is the output-canvas contract, e.g. `linkedin-post 1200×627`, `youtube-thumbnail 1280×720`, `instagram-post 1080×1350`.

## 8. Local glossary
- Kandinsky scene/composition: abstract geometric/organic shape arrangement produced by `composeKandinskyScene` (`@sa/dynamics`) and drawn behind/within an image.
- treatment / `BackgroundSpec`: one of four background painting styles — `flat`, `split`, `color-block`, `gradient`.
- serigraph grain / noise overlay: subtle monochrome noise emulating offset-print texture, applied either as an SVG filter or a Sharp post-pass.
- pillar: a content category (imported `Pillar` from `@sa/brand`) that drives accent color, palette, and a default cover design.
- protocol: a content record (from `content-collections`) rendered as a comic cover; carries `id`, `slug`, `title`, `pillar`, `characters`.
- daily post / video: a content record rendered as a video thumbnail; discriminated by `video.format` (`tool-of-the-day`, `feature-update`, `community-digest`, `article-spotlight`, `quick-tip`).
- cover: a rendered poster (comicCover) or thumbnail (videoCover) image.
- fit strategy: how an overlay is resized/placed onto a base — one of five.
- anchor point: one of nine named placement positions for an overlay.
- source card: a deterministic, self-authored SVG recreation of an arXiv paper title block or an X/tweet.
- supersample / scale: render at N× the target then downsample with Sharp's Lanczos3 kernel.
- SSR (here): `react-dom/server` rendering of a brand React primitive to an SVG string.
- remotion-stub: a drop-in replacement for the `remotion` module, aliased in at bundle time so cover components (which import `remotion`) run under Playwright without a real Remotion runtime.
- Mator / Rod / Quackster: character React components (from `@sa/render-remotion`); `mator` is the primary one.
- SOW: "Statement of Work" referenced throughout comments; the document itself is not in this package.

## 9. Unknowns / not visible from here
- Which packages consume `@sa/image` — not visible from this package.
- The shapes/contents of imported workspace packages: `@sa/dynamics` (the `Color`/`Gradient`/`PaletteName`/`Shape`/`ShapePlacement` types, `composeKandinskyScene`, palette data), `@sa/brand` (`colors`/`typography`/`Pillar`/`PILLARS`/`resolvePillarVisuals`, the actual palette hex values), `@sa/atmospherics` (`LivingBackgroundStatic`), `@sa/render-remotion` (`RemotionMator`/`toMatorVariant`/`MatorVariant`) — only the imported symbol names are observable.
- The `content-collections` generated module (`allProtocols`/`allDailyPosts` and the full protocol/daily-post record shapes) — generated at build time, not declared in `package.json`, not present.
- `scripts/demo.ts` — referenced by the `demo` script and README as the validation harness, but not included in the provided files.
- README-referenced files not present: `phase-3-patches/integration-guide.md`, `phase-3-patches/Makefile-additions.md`, and the "SOW" document.
- `packages/assets/public` (character/asset files served at `/public/**`) and `packages/image/assets/fonts/*.ttf` — referenced by path; their presence cannot be confirmed from source.
- `dist/cover-bundle.js` — a build artifact required at render time; not present (must be built via `build-bundle`).
- Whether `covers/layouts.ts` / `covers/typography.ts` are truly unused or consumed by some out-of-package caller — cannot be determined from inside this package (no in-package importers, and consumers are not visible).
- Exact total line count — estimated, not measured.
