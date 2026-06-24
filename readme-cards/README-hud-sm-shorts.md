# DUCKTYPER PACKAGE SUMMARY — @sa/hud-sm-shorts

## CARD
- Package: `@sa/hud-sm-shorts` · Path: `packages/hud-sm-shorts`
- Kind: app/website (Remotion render project) + small library surface (schemas, registry helpers)
- Size: ~2,600 lines / ~25 source files · Tests: no · Golden/snapshot fixtures: no
- Maturity (one word): mixed
- Purity: mixed — Remotion templates/registry/schemas are pure frame-driven render; `src/render/*.mjs` orchestration is effectful (fs, child-process, clock, env)
- Defines brand/content facts here? yes — per-format accents + labels + HUD status copy, one hardcoded hex, durations/dimensions/fps, sample default content
- Most load-bearing thing it provides: a 6-format short-video system: a Zod `format`-discriminated-union schema, a composition registry, and a `VideoShell` chrome wrapper
- Top risks / smells:
  - Imports `@sa/render-remotion`, `@sa/assets`, and `katex` but none are declared in `package.json` dependencies
  - Dead/orphaned code: `src/data/posts.ts` (self-labeled DEAD CODE), `src/templates/DailyPost.tsx` + `src/schemas/DailyPost.schema.ts` (unreferenced in-package), `src/render/paths.mjs` mislabeled "animated-comic"/"comics"
  - `still.mjs --thumbnail` builds thumbnail composition IDs that `root.tsx` no longer registers (filtered out)

## 1. One line
A Remotion (React) video package that renders six fixed "short" video formats (e.g. tool-of-the-day, concept-of-the-day) in three aspect ratios from JSON props validated by a Zod discriminated union, plus Node CLI scripts that pull a day's props out of a `content-collections` build and drive Remotion to produce MP4s/PNGs.

## 2. What it is
This package is a Remotion project: a set of React components ("templates") that each draw an animated short video, registered as Remotion "compositions" so the Remotion CLI can render them to video. There are six content formats, each with its own Zod schema and its own template, plus a shared `VideoShell` that paints the common branded background/chrome. A second layer of plain Node `.mjs` scripts (`render`, `still`, `extract-post`) reads a single day's content out of a generated `content-collections` index, writes a props cache file, and invokes a shared render runner (`@sa/render-cli`) to produce the final files. "content-collections" here means an external build step that turns per-day markdown into a generated `index.js` of post objects.

## 3. Public surface — what it exposes / what it can do

Primary entry point (Remotion app):
- `src/index.ts` — imports `katex/dist/katex.min.css`, calls `registerRoot(RemotionRoot)`. This is the Remotion entry (`remotion.config.ts` sets `Config.setEntryPoint("./src/index.ts")`).
- `RemotionRoot` (`src/root.tsx`) — registers one `<Composition>` per non-thumbnail registry entry (18 = 6 formats × 3 ratios); component is always `TemplateRouter`; `calculateMetadata` recomputes `durationInFrames` via `computeVideoDuration`.

Registry helpers (`src/registry.ts`):
- `getCompositions(): CompositionDef[]` — returns 18 video + 18 thumbnail composition defs.
- `computeVideoDuration(props: VideoProps, fps = 30): number` — content-driven length (word counts, bullet/item counts, code length).
- `compositionId(format: string, ar: AspectRatio): string` — e.g. `"ToolOfTheDay-916"`.
- `thumbnailCompositionId(format: string, ar: ThumbnailAspectRatio): string` — e.g. `"ToolOfTheDayThumb-169"`.
- types `CompositionDef`, `AspectRatio`, `ThumbnailAspectRatio`; constants `DIMENSIONS`, `FORMATS`, `DEFAULTS`.

Schemas (`src/schemas/index.ts`, aliased as `@sa/hud-sm-shorts/schemas`):
- `VideoPropsSchema` — `z.discriminatedUnion("format", [...])` over the six format schemas.
- `ToolOfTheDaySchema`, `FeatureUpdateSchema`, `CommunityDigestSchema`, `ArticleSpotlightSchema`, `QuickTipSchema`, `ConceptOfTheDaySchema` (last carries a `notation` sub-tree: glossary/equation/termTimeline/algorithm/citation).
- inferred types `VideoProps`, `ToolOfTheDayProps`, … `ConceptOfTheDayProps`.

Templates / components:
- `TemplateRouter` (`src/templates/TemplateRouter.tsx`) — switches on `props.format` to the six format components; `default` returns `null` (exhaustiveness guard).
- `ToolOfTheDay`, `FeatureUpdate`, `CommunityDigest`, `ArticleSpotlight`, `QuickTip`, `ConceptOfTheDay`.
- `VideoShell` (`src/brand/VideoShell.tsx`) — layered branded chrome (grid, radars, starburst, noise, scanning light, top bar, status ticker, watermark).
- `MatorWatermark`, `MatorHero`, `CtaScene` — mascot ("Mator") + CTA framing.

CLI scripts (run via `package.json` scripts):
- `render` → `src/render/render.mjs` — renders one post across ratios to MP4.
- `still` → `src/render/still.mjs` — renders one poster/thumbnail PNG.
- `dev` → `remotion studio`; `comps` → `remotion compositions`.

Separate/legacy surface (not wired into the router/registry — see §6):
- `dailyPostSchema` / `DailyPostProps` (`src/schemas/DailyPost.schema.ts`) and component `DailyPost` (`src/templates/DailyPost.tsx`).
- `getPostByDate`, `getVideoProps`, `dailyPosts` (`src/data/posts.ts`, self-marked dead).

## 4. Dependencies

Internal (workspace) packages imported in source:
- `@sa/episode-visuals` — sub-paths `/kinetics` (`useSceneFrame`, `useImpact`, `useWipe`, `useDrift`, `useRise`, `useBlurIn`, `useStagger`, `buildTypeTimings`), `/notation` (`Equation`, `TheoremBox`, `Algorithm`, `NotationGlossary`, `CitationPop`, term/glossary types), `/infographics` (`AccentBar`, `CategoryLabel`, `Hairline`, `BulletList`, `PullQuote`, `SectionHeading`, `AnimatedCounter`, `TerminalCard`). **Declared** in `package.json`.
- `@sa/render-cli` — `arg`, `flag`, `levenshtein`, `runJobs` used by the `.mjs` scripts. **Declared**.
- `@sa/render-remotion` — `colors`, `fonts`, `gradients`, `RemotionMator`, `RemotionGrid`, `RemotionRadar`, `StaticNoiseOverlay`, `StaticClawChevron`, `StaticStarburst`, `StaticBlueprintNodes`. **Not declared in `package.json`** (aliased in `remotion.config.ts` and `tsconfig.json` only).
- `@sa/assets` — type `MatorVariant` from `@sa/assets/characters/MatorTypes`. **Not declared in `package.json`**.
- `content-collections` (virtual) — `allDailyPosts`; resolved via tsconfig path to `../../.content-collections/generated`. Used by `posts.ts` (dead) and dynamically imported by `extract-post.mjs`.

Notable external packages:
- `remotion` / `@remotion/cli` — composition framework and CLI.
- `zod` pinned exactly at `4.3.6` — all schema validation.
- `katex` — CSS imported in `src/index.ts`; **not declared in `package.json`**.
- `@svgr/webpack` + `file-loader` — referenced by loader-name string in `remotion.config.ts` webpack rules.

Declared-but-unused (no observable import in provided files):
- `@remotion/google-fonts` (`^4.0.431`) — declared dependency, no import observed (fonts come from `@sa/render-remotion`).

(Which packages CONSUME this one is not visible from here — see §9.)

## 5. Internal structure
- `remotion.config.ts` — webpack aliases for `@sa/*`, SVG/woff2/KaTeX-font loader rules, `setEntryPoint("./src/index.ts")`, `setPublicDir(../assets/public)`; logs alias mappings to console.
- `src/index.ts` — Remotion root registration + KaTeX CSS import.
- `src/root.tsx` — registers compositions; filters out `isThumbnail` entries.
- `src/registry.ts` — dimensions, fps, default props, `computeVideoDuration`, ID helpers, `getCompositions`.
- `src/schemas/index.ts` — the six format schemas + discriminated union (canonical schema).
- `src/schemas/DailyPost.schema.ts` — separate `dailyPostSchema` (series/title/subtitle/bullets/cta).
- `src/brand/VideoShell.tsx` — branded chrome shell (layers L2–L11).
- `src/brand/MatorWatermark.tsx` — mascot watermark (relocated here per a comment marked "HUD-4").
- `src/brand/formatTokens.ts` — `formatAccents`, `formatLabels`, `VideoFormat` type.
- `src/brand/motionSignatures.ts` — `FORMAT_MOTION`, `FORMAT_STATUS`, `MotionSignature` type.
- `src/templates/*.tsx` — one component per format + `TemplateRouter` + orphaned `DailyPost`.
- `src/templates/shared/scenes.tsx` — re-exports shared primitives; defines `MatorHero`, `CtaScene`.
- `src/templates/shared/utils.ts` — re-exports `buildTypeTimings`.
- `src/render/extract-post.mjs` — pulls a date's `video` props from the generated collection, writes a props cache file, prints the path.
- `src/render/render.mjs` / `still.mjs` — thin wrappers over `@sa/render-cli`'s `runJobs`.
- `src/render/paths.mjs` — path resolution + `outDir`; comments/identifiers reference "animated-comic"/"comics".
- `src/data/posts.ts` — self-labeled DEAD CODE (`DailyVideoSchema`, `getPostByDate`, …).
- `.render-cache/2026-02-28.props.json` — a committed props cache for one `tool-of-the-day` post.
- `tsconfig.json`, `tsconfig.node.json` — build/type config and `@sa/*` path map.

## 6. State & maturity
- Purity: mixed.
  - Effectful, imported-and-called directly (not injected): filesystem (`fs.existsSync`/`readFileSync`/`writeFileSync`/`mkdirSync` in `extract-post.mjs`, `render.mjs`, `still.mjs`); child-process (`execFileSync` in `render.mjs`, `still.mjs`); process I/O & exit (`process.stdout.write`, `process.exit`, `console.error` in `extract-post.mjs`); environment (`process.env["SA_MEDIA_ROOT"]` in `paths.mjs`); console logging (`remotion.config.ts`). `posts.ts` runs `console.error` validation on import.
  - Pure (frame-driven render): all `src/templates/*`, `VideoShell`, `registry.ts`, `schemas/*` — outputs are a function of Remotion frame/props.
- Determinism: clock dependency via `new Date().toISOString().slice(0,10)` as the default `post` date in `render.mjs`, `still.mjs`, `extract-post.mjs` — overridable with `--post=`/`post=`. `Math.sin`/`Math.abs(Math.sin(...))` in `scenes.tsx` (`MatorHero` bob, `CtaScene` pulse) are frame-driven and deterministic. No `Math.random` observed. No golden/snapshot/determinism tests exist.
- Solid / production-looking: the six format templates, `VideoShell`, `registry.ts` (incl. content-driven `computeVideoDuration`), `schemas/index.ts` union, and the `.mjs` render orchestration are complete and internally consistent.
- Stubbed / placeholder / WIP: `test` script is a stub (`echo "@sa/hud-sm-shorts: no tests"`); no test files present.
- Dead / suspicious / duplicated:
  - `src/data/posts.ts` — header states "DEAD CODE", "diverged from the canonical six-format `z.discriminatedUnion`", "Nothing imports this file (confirmed unreferenced repo-wide, HUD-2 recon)". Deletion deferred to "HUD-8".
  - `src/templates/DailyPost.tsx` + `src/schemas/DailyPost.schema.ts` — `DailyPost` is not imported by `TemplateRouter` or `registry.ts`; uses a dark space-gradient style unlike the rest. Appears orphaned in-package.
  - `src/render/paths.mjs` — `comicRoot`, `outDir` route to `renders/comics/{slug}`, and the doc comment says "packages/animated-comic/..."; looks copy-pasted from another package.
  - Thumbnail path inconsistency: `registry.ts` emits 18 thumbnail comps and `still.mjs` can request `thumbnailCompositionId(...)` via `--thumbnail`, but `root.tsx` filters out every `isThumbnail` entry (comment: thumbnails "are now produced by `@sa/image`"), so those IDs are not registered.
  - `.render-cache/2026-02-28.props.json` contains `bgm` and `audioMood` keys that are not fields of `ToolOfTheDaySchema`.
- Notable TODO/FIXME/HACK comments: none labeled TODO/FIXME/HACK. Several phase/decision markers in comments instead: "HUD-1/HUD-2/HUD-4/HUD-8", "SOW: shared-package extraction (Phase 2/4)", "SOW Rev 13", "SOW §10.9 and Decision 0001 §5.2", "T4 (phase-d-notation-termbinding)".

## 7. Hardcoded facts, versions & contracts

Brand/content facts (DEFINED HERE unless noted):
- Per-format accents (`src/brand/formatTokens.ts`): `tool-of-the-day`→`colors.secondary`; `feature-update`→`colors.primary`; `community-digest`→`colors.accent`; `article-spotlight`→`colors.terracotta`; `quick-tip`→`colors.navy`; `concept-of-the-day`→`"#1E5A6F"` (the only literal hex, "deep teal"). Color tokens IMPORTED FROM `@sa/render-remotion`.
- Format labels (DEFINED HERE): `"TOOL OF THE DAY"`, `"FEATURE UPDATE"`, `"COMMUNITY DIGEST"`, `"ARTICLE SPOTLIGHT"`, `"QUICK TIP"`, `"CONCEPT OF THE DAY"`.
- Motion signatures (DEFINED HERE, `motionSignatures.ts`): `impact`/`wipe`/`drift`/`rise`/`blur` mapped per format (`concept-of-the-day`→`blur`).
- Dimensions/fps (DEFINED HERE, `registry.ts`): `fps: 30`; `9x16` 1080×1920, `1x1` 1080×1080, `16x9` 1920×1080.
- Duration magic numbers (DEFINED HERE, `registry.ts`/`ConceptOfTheDay.tsx`): per-format `HOOK`/`CTA` (e.g. 420/420 frames for tool, 300/420 for digest/tip, 450/450 for article); concept sub-beats `BEAT_GLOSSARY=120`, `BEAT_EQUATION=180`, `BEAT_ALGORITHM=150`, `BEAT_WHY=150`; voice-over pace `2.5` wps with `1.4×` reading multiplier; typewriter `~2.2` frames/char.
- `VideoShell` tuning (DEFINED HERE): `FORMAT_RADAR_RPS`, `FORMAT_GRID_OPACITY` per format; `APPROX_CHAR_WIDTH_PX = 7.6`; numerals `["①","②","③","④"]`.
- `DailyPost.tsx` (orphaned) gradient hexes (DEFINED HERE): `rgba(113,239,243,…)`, `rgba(255,213,148,…)`, `#05040f`, `#0a0630`, `#12063a` — a dark palette unlike the rest of the package.
- Default/sample content (DEFINED HERE, `registry.ts` `DEFAULTS`): includes literal names "Perplexity Deep Research", "OpenClaw", "v0.4.0", "Simon Willison", "simonwillison.net", "Vaswani et al."/2017/"Attention Is All You Need", "Scaled Dot-Product Attention", LaTeX equation source.

User-facing copy/strings (DEFINED HERE):
- HUD status-ticker lines per format (`FORMAT_STATUS`), e.g. `"… SOVEREIGN_AGENTS: ONLINE //"`.
- Default series `"Sovereign Agents"`; default url `"sovereignagents.co"` (`DEFAULT_SERIES`, `DEFAULT_URL`).
- CLI error/help text in `extract-post.mjs` (e.g. "Available posts:", "make hud-sm-shorts-render post=…").

Versions:
- Package `version` = `"0.0.0"` (private).
- `zod` pinned `"4.3.6"` (exact).
- `remotion` / `@remotion/cli` `^4.0.0`; `react`/`react-dom` peer `^19`; `@remotion/google-fonts` `^4.0.431`.
- No `SCHEMA_VERSION` constant; the schema discriminant is the string field `format`.

Path/filename contracts (cross-package — another package/tool must honor):
- Reads generated collection at `${repoRoot}/.content-collections/generated/index.js` (`paths.mjs` `generatedCollectionsPath`).
- Writes props cache to `${repoRoot}/.render-cache/hud-sm-shorts/${date}.props.json` (`extract-post.mjs`). (Note: the committed `.render-cache/2026-02-28.props.json` sits at the *package* root, a different location.)
- Output dir `outDir(slug)` = `${SA_MEDIA_ROOT}/renders/comics/${slug}` or fallback `${repoRoot}/renders/comics/${slug}` (`paths.mjs`).
- Output filenames: `${post}_${ratio}_${"high"|"social"}.mp4` (`render.mjs`); `${post}_${ratio}_poster.png` / `${post}_${ratio}_thumb.png` (`still.mjs`).
- Content source referenced in messages: `content/daily-posts/` markdown with a `video:` block.
- Composition IDs: `${PascalFormat}-${ratioNoX}` and `${PascalFormat}Thumb-${ratioNoX}`.
- Remotion public dir: `../assets/public`.

## 8. Local glossary
- format — one of the six content kinds; the Zod discriminant and the key into accents/labels/motion/status/defaults.
- composition — a registered Remotion render target (format × aspect ratio), identified by `compositionId`.
- VideoShell — the shared branded background/chrome wrapper every template renders inside.
- Mator — the mascot character rendered by `RemotionMator`; pose chosen via `matorVariant`/`MatorVariant`.
- HUD — the "command center" visual register (grid, radar, scanning light, status ticker) painted by `VideoShell`.
- sub-beat — a timed `<Sequence>` segment inside `ConceptOfTheDay`'s main scene (glossary → equation → algorithm → why).
- post / daily post — a single day's content object (date, series, `video`, social, etc.) sourced from `content-collections`.
- notation block — the `ConceptOfTheDay` sub-tree (glossary/equation/termTimeline/algorithm/citation) feeding the KaTeX notation primitives.

## 9. Unknowns / not visible from here
- The shapes/behavior of imported workspace packages: `@sa/render-remotion` (exact `colors`/`fonts`/`gradients` values and the `Remotion*`/`Static*` components), `@sa/episode-visuals` (`kinetics`/`notation`/`infographics`), `@sa/render-cli` (`runJobs`, `arg`, `flag`, `levenshtein`), and `@sa/assets` (`MatorVariant` members) are not in this package.
- `@sa/render-cli`'s `runJobs` is called with `entryPoint: null`; how it resolves the Remotion entry/bundle is not visible.
- The `content-collections` build (`content-collections.ts` config and the generated `index.js` schema) lives outside this package; the comments say the canonical schema is the six-format union there, but it is not present here.
- Which packages consume `@sa/hud-sm-shorts` (or its `schemas` alias) is not determinable from inside.
- Referenced-but-absent project artifacts: the "SOW"/"Decision 0001"/"HUD-1…HUD-8"/"T4" documents and the `@sa/image` thumbnail pipeline are mentioned in comments but not included.
- Whether the undeclared imports (`@sa/render-remotion`, `@sa/assets`, `katex`) resolve at runtime via the monorepo root/hoisting vs. being a real packaging gap cannot be confirmed from this package alone.
- Whether `DailyPost.tsx` / `DailyPost.schema.ts` are consumed by any external package (making them live rather than orphaned) is not visible here.
