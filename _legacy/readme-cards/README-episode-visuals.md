# `@sa/episode-visuals` — Package Summary

## CARD
- Package: `@sa/episode-visuals` · Path: `sovereignagents-platform/packages/episode-visuals`
- Kind: library
- Size: ~120 source files (.ts/.tsx), several thousand lines (approx.; not tallied exactly) · Tests: yes · Golden/snapshot fixtures: yes
- Maturity (one word): mixed
- Purity: mixed — pure layout/reveal/placement cores (`codeblocks/`, `composition/`, `notation/resolve*`, helpers) vs. Remotion React components that mutate the DOM in effects and read media files.
- Defines brand/content facts here? yes — local hex palettes for furniture & code themes; sample character/episode copy in fixtures/docs (core brand tokens are imported, not defined here)
- Most load-bearing thing it provides: a library of Remotion-native, SVG-asset-free episode visual primitives (furniture, anchors, video overlays, diagrams, code blocks, notation, infographics) plus pure layout/reveal/placement cores
- Top risks / smells: root `README.md` + `package.json` description claim "Phase A chassis — zero primitives" while ~8 populated subpaths ship; `anchors/*.discovery.md` document a `size` prop that doesn't exist in the code; `tsconfig` path-mappings list workspace deps that aren't imported and omit `@sa/comic-primitives` which IS imported.

## 1. One line
A TypeScript/React library of Remotion-rendered, procedurally-drawn (no `.svg` imports) visual primitives for "Sovereign Agents" video episodes — ambient furniture, sticker image/video overlays, typed diagrams, syntax-highlighted code blocks, KaTeX notation, and infographic text overlays — each with a discovery doc, harness case, and a discovery-manifest audit convention.

## 2. What it is
This package is a collection of independent visual "primitives" — React components that render inside Remotion (a code-driven video framework) — grouped into category subpaths (`furniture/`, `anchors/`, `overlays/`, `diagrams/`, `codeblocks/`, `notation/`, `infographics/`, `kinetics/`). Most primitives are paired with a `<Name>.discovery.md` doc (four required H2 sections), at least one `__harness__/` case (a standalone Remotion composition for visual review), and an entry in a `discovery.manifest.json` that an external CLI audits. Several subtrees also ship pure, renderer-free "cores" (deterministic functions taking data + a time value `tMs` and returning what to draw) so logic is unit-testable without a browser. The package follows a stated "bundle-isolation" discipline: the root barrel (`src/index.ts`) is empty so heavy opt-in deps (KaTeX, and a referenced Shiki for code) stay behind their own import paths.

## 3. Public surface — what it exposes / what it can do
Surface is the `package.json` `exports` map. Each subpath has its own barrel.

Root (`.` → `src/index.ts`): empty barrel — `export {};` only (an intentional bundle-isolation guard, ships no primitives).

`./furniture` (`src/furniture/index.ts`) — six ambient, procedural, deterministic-by-`seed` SVG primitives + their prop types:
- `Whiteboard` (`WhiteboardProps`, `WhiteboardVariant` = `"office"|"classroom"`)
- `Terminal` (`TerminalProps`, `TerminalVariant` = `"dark"|"light"`)
- `Dashboard` (`DashboardProps`, `DashboardVariant` = `"analytics"|"metrics"`)
- `StickyNotes` (`StickyNotesProps`)
- `FramedPosters` (`FramedPostersProps`)
- `Plant` (`PlantProps`, `PlantVariant` = `"monstera"|"fern"|"generic"`)

`./anchors` (`src/anchors/index.ts`) — sticker-cutout still-image overlays:
- `PaperAnchor` (`PaperAnchorProps`) — arXiv-paper PNG cutout (file comment marks it a "retired authoring path … kept for type/render compatibility")
- `StickerImage` (`StickerImageProps`) — generic-image cutout
- `SourceCard` (`SourceCardProps`) — self-rendered source card; no discovery doc, not in any manifest

`./overlays` (`src/overlays/index.ts`):
- `VideoOverlay` (`VideoOverlayProps`, `VideoOverlayKinematics`, `VideoShape`) — sticker-cutout MP4 character overlay
- `SafeVideo` (`SafeVideoProps`) — null-safe wrapper over Remotion `OffthreadVideo`

`./diagrams` (`src/diagrams/index.ts`):
- Types: `DiagramPhase`, `DiagramPrimitiveProps`, `DiagramFrameClock` (T7 framework)
- Term-binding: `findTermNodes(root): {termId,el}[]`, `useDiagramTermBinding(ref, driver)`
- `MatrixDiagram` (+ `MatrixDiagramProps`, `MatrixPanel`, `MatrixColorRamp`, `MatrixCellScale`, `MatrixConnection`, `MatrixRevealMode`, `CellCoord`) — generic labeled 2D matrix, inline SVG
- `attention(input: AttentionInput): MatrixDiagramProps` — pure author helper (+ `AttentionInput`, `AttentionPreset`, `AttentionTermIds`)
- `NoOpDiagram` exists but is deliberately NOT exported (internal framework validator)

`./codeblocks` (`src/codeblocks/index.ts`) — pedagogical code-walkthrough primitive + pure cores:
- `CodeBlock` (`CodeBlockProps`) — Remotion shell
- `codeBlockLayout(input): CodeBlockLayoutResult` + `REVEAL_RAMP_MS` (= 280) — pure layout fold
- `resolveCodeBlockReveal(input): RevealSpec` — pure beats→ms resolver (+ `NarrationBeatInput`, `WordCueInput`, `ResolveRevealInput`)
- Panel geometry: `codeGridLayout`, `panelRectForMode`, `panelBubbleCell`, `codeBubbleCell` (deprecated alias), `codeContentCols`, `fitCodeFontPx`, `anchorPanelRect`, `DEFAULT_PANEL_FRACTIONS` + many geometry types
- Lint/report: `gridCollisions(input): GridLintFinding[]`, `pacingReport(ir): PacingReport` + their types
- Renderer-agnostic types: `CodeToken`, `DiffKind`, `TokenLine`, `RevealStep`, `RevealSpec`, `CodeMode`, `CodeTheme`, `CodePanel`, etc.

`./notation` (`src/notation/index.ts`) — KaTeX-bearing math primitives + drivers:
- Components: `Equation`, `TheoremBox`, `DefinitionBox`, `Algorithm`, `ProofStep`, `NotationGlossary`, `CitationPop` (+ their `*Props`)
- `KATEX_OPTIONS` (defines the `\term{id}{glyphs}` macro)
- Two-driver term-state infra: `resolveTermStates`, `useTermStates`, `findTermSpans` (+ `TermState`, `TermStateDriver`, `TermTimelineEntry`)
- Pure binding resolvers: `resolveTermBindings`, `resolveLineBindings`
- Layout adapter: `notationGridLayout(...)` (+ `NotationGridLayout`, `NotationLike`)

`./infographics` (`src/infographics/index.ts`) — format-neutral text/overlay primitives (KaTeX-free):
- Originals: `AccentBar`, `CategoryLabel`, `Hairline`, `BulletList`, `PullQuote`, `SectionHeading`, `AnimatedCounter`, `TerminalCard`
- Aliases: `ValueCounter`(=AnimatedCounter), `BulletReveal`(=BulletList), `QuotePull`(=PullQuote), `CodeSnippet`(=TerminalCard)
- T2 primitives: `LocationCard`, `NumberedList`, `KeyValueGrid`, `Tagline`, `BadgeRow`, `Sidebar` (+ `BadgeEntry`)

`./kinetics` (`src/kinetics/index.ts`) — Remotion-bound motion hooks: `useSceneFrame`, `useStagger`, `useStaggerBlur`, `useBlurIn`, `useImpact`, `useWipe`, `useDrift`, `useRise`; `buildTypeTimings(text, baseDelay?): number[]`.

`./*` (`src/*.ts`) — glob over top-level `src` files. Note: `src/composition/` is a directory not reachable via this glob; it is consumed only via internal relative imports (`../composition/...`).

## 4. Dependencies
Internal (workspace) — resolved via `tsconfig.json` `paths` and/or node resolution (NOT listed in `package.json` `dependencies`):
- `@sa/render-remotion/tokens` — imported widely for `colors`, `fonts`, `NOTATION_COLORS`, `LAYER_OPACITY`, `BOX_STYLE`, `diagramPhaseFromFrame`, `DIAGRAM_TIMINGS` (the brand/design-token source).
- `@sa/comic-primitives/StickerWrapper` — imported by `PaperAnchor`, `StickerImage`, `SourceCard`, `VideoOverlay`. NOT present in `tsconfig.json` `paths`.
- `@sa/episode-visuals/notation` — self-referential subpath import used inside `diagrams/` (e.g. `MatrixDiagram`, `termBindingHooks`, `NoOpDiagram` harness) for `TermStateDriver` / `TermTimelineEntry`.

Notable external:
- `katex` (^0.17.0) — only declared runtime `dependencies` entry; used by `Equation`, `NotationGlossary`, `katexOptions`.
- `remotion` (^4.0.0, peer) — `useCurrentFrame`, `useVideoConfig`, `interpolate`, `spring`, `Easing`, `Img`, `staticFile`, `OffthreadVideo`, `Freeze`, `AbsoluteFill`, `Composition`, `registerRoot`.
- `react` / `react-dom` (^19, peer); `vitest` (^2.1.0, devDep) for tests.

Declared-but-unused (in observable code): `tsconfig.json` `paths` declare `@sa/motion`, `@sa/comic-ids`, `@sa/voice`, `@sa/image` — none observably imported anywhere in this package (the dependency-contract README/docs mention them, but no import statements appear). `@sa/motion` is referenced only in a comment in `kinetics/index.ts`.

## 5. Internal structure
- `src/index.ts` — empty root barrel + bundle-isolation guard comment.
- `src/discovery.manifest.json` — root primitive registry (10 names; excludes `SourceCard`, `MatrixDiagram`, and notation/infographics names which have their own manifests).
- `src/furniture/` — six ambient SVG primitives, `*.discovery.md` docs, barrel, README.
- `src/anchors/` — `PaperAnchor`, `StickerImage`, `SourceCard`, barrel, two discovery docs, README.
- `src/overlays/` — `VideoOverlay`, `SafeVideo`, barrel, discovery doc, README.
- `src/diagrams/` — `DiagramPrimitive.ts` (types), `NoOpDiagram.tsx` (internal stub), `MatrixDiagram.tsx`, `termBindingHooks.ts`, `helpers/attention.ts` (+ docs/README), `discovery.manifest.json` (`dual-list-schema-v1`: `primitives`+`helpers`), README.
- `src/codeblocks/` — `codeBlockTypes.ts`, `codeBlockLayout.ts`, `codeBlockReveal.ts`, `CodeBlock.tsx`, `codePanelLayout.ts`, `gridLint.ts`, `pacingReport.ts`, barrel, discovery doc.
- `src/notation/` — 7 primitive components, `katexOptions.ts`, `termStates.ts`, `resolveNotationBindings.ts`, `notationPanelLayout.ts`, barrel, manifest, README, `__harness__/` (root imports `katex/dist/katex.min.css`).
- `src/infographics/` — `primitives.tsx` (all components), barrel, manifest, README, 7 discovery docs, `__harness__/`.
- `src/kinetics/` — `motionHooks.ts`, `utils.ts`, barrel.
- `src/composition/` — `choosePlacement.ts` (lexicographic placement chooser; cites Christensen/Marks/Shieber, ACM TOG 1995), `safeArea.ts`, `types.ts`.
- `src/__harness__/` — top-level harness (`index.ts` `HARNESS_CASES`, `root.tsx`, `cases/`) covering furniture, diagrams, overlays, anchors, code blocks.
- `tests/unit/` — 9 vitest files (layout, reveal, panel layout, equation fit, grid lint, notation geometry/reflow, pacing report, notation bindings).
- `tsconfig.json` — extends `../../tsconfig.base.json`, `noEmit`, `jsx: react-jsx`, workspace `paths`.

## 6. State & maturity
- Purity: mixed.
  - Pure (no observed effects): `codeblocks/codeBlockLayout.ts`, `codeBlockReveal.ts`, `codePanelLayout.ts`, `gridLint.ts`, `pacingReport.ts`; `notation/termStates.ts` (`resolveTermStates`), `resolveNotationBindings.ts`, `notationPanelLayout.ts`; `composition/choosePlacement.ts`, `safeArea.ts`; `diagrams/helpers/attention.ts`; `kinetics/utils.ts`.
  - Effectful: React components read the Remotion frame clock via `useCurrentFrame`/`useVideoConfig` (clock-like but deterministic per frame) and mutate the DOM in `useLayoutEffect` (`notation/Equation.tsx`, `diagrams/termBindingHooks.ts`, `MatrixDiagram` via the hook). Media/filesystem reads enter via Remotion `staticFile`/`Img` (`anchors/*`) and `OffthreadVideo` (`overlays/SafeVideo.tsx`, `VideoOverlay.tsx`). Effects enter by importing Remotion directly, not via injected ports.
- Determinism: no `Math.random` observed anywhere — randomness comes from a seeded `mulberry32` PRNG in every furniture primitive (seeded by the `seed` prop) and from a `Math.sin`-based deterministic hash in `attention`'s `jitterForHead`. No `Date.now`/`new Date` observed. `buildTypeTimings` uses a golden-ratio Weyl sequence (deterministic). Outputs are golden/determinism-tested in `tests/unit/` (e.g. `codeBlockLayout.test.ts` asserts determinism; `notationReflow.test.ts` has a "golden selection table").
- Solid / production-looking: the pure cores and their golden tests; furniture/notation/infographics primitives with discovery docs + harness cases.
- Stubbed / placeholder / WIP: root `src/index.ts` is intentionally empty; `diagrams/NoOpDiagram.tsx` is an explicit internal framework "stub" / validator (not exported, not in manifest).
- Dead / suspicious / duplicated:
  - `anchors/PaperAnchor.tsx` header marks it a "retired authoring path — source-card supersedes it — kept for type/render compatibility."
  - `anchors/PaperAnchor.discovery.md` and `StickerImage.discovery.md` document a required `size` prop (`"sm"|"md"|"lg"`); the actual `PaperAnchorProps`/`StickerImageProps` only have `resolvedPath` + `seed` (doc/code drift).
  - `overlays/__harness__/.../video-overlay/neutral-hold.tsx` states `VideoOverlay`'s `staticHold` "crashes Remotion by setting playbackRate to 0" and works around it with `<Freeze>`; `VideoOverlay.tsx` indeed sets `playbackRate={staticHold ? 0 : 1}`.
  - Many file-header path comments are stale after relocation: `infographics/primitives.tsx`, `infographics/__harness__/**`, `kinetics/motionHooks.ts`, `kinetics/utils.ts`, and all `notation/**` headers reference old `packages/render-remotion/src/viz/...` paths.
  - Root `README.md` + `package.json` `description` say "Phase A chassis … ships zero primitives," contradicting the ~8 populated subpaths.
  - `SourceCard` is exported from the `anchors` barrel but has no discovery doc and is absent from every manifest.
- Notable TODO/FIXME/HACK comments: none of those literal tags observed. Many "should source from `@sa/render-remotion/tokens`" comments appear in furniture files (e.g. `Whiteboard.tsx`, `Dashboard.tsx`, `Terminal.tsx`) noting their palettes are currently inlined rather than tokenized.

## 7. Hardcoded facts, versions & contracts
Brand/content facts:
- DEFINED HERE — harness background `#e8e3d8` (most `__harness__` cases). Code themes in `codeblocks/CodeBlock.tsx`: `VITESSE["vitesse-dark"]` (bg `#121212`, fg `#dbd7ca`, accent `#bd976a`, …) and `["vitesse-light"]` (bg `#ffffff`, fg `#393a34`, …); `CHROME_DOTS = ["#ed6a5e","#f5bf4f","#62c554"]`; `MONO_FONT_STACK` = `"JetBrains Mono NL", "JetBrains Mono", ui-monospace, …`. Furniture palettes: `Dashboard.PALETTE` (analytics/metrics), `Terminal.PALETTE` (dark/light), `Plant` greens `#2a7a3a`/`#1c5028`/`#4ea05e` + `POT_PALETTE`, `FramedPosters.ARTWORK_PALETTES` + `FRAME_DARK`/`FRAME_LIGHT`/`MAT`, `StickyNotes.NOTE_PALETTE` (yellow/pink/blue/mint), `Whiteboard` `INK #1f1f1f`/`MARKER_BLUE #1e6fb4`/`MARKER_RED #c4451e`. Easing `Easing.bezier(0.22, 1, 0.36, 1)` (≈ easeOutQuint). `DEFAULT_PANEL_FRACTIONS` (`width 0.64`, `wideWidth 0.92`, `topInset 0.14`, `bottomInset 0.05`, `sideInset 0.04`). Harness viewport `1080×1080 @ 30fps`. Diagram defaults `width=720, height=720`.
- IMPORTED — `colors`, `fonts`, `NOTATION_COLORS`, `LAYER_OPACITY`, `BOX_STYLE` from `@sa/render-remotion/tokens`; `StickerWrapper` from `@sa/comic-primitives`.
- Sample character/episode/world names (DEFINED HERE, in fixtures/docs only): "Rod", "Mator", "Quackster" (`Terminal.discovery.md`); "Rod Rivera" (`quote-pull/with-attribution` harness); "Saigon, Vietnam" (`location-card` harness); "Sovereignty is a stack." (`tagline` harness); "Sovereign Agents" (package README). These are illustrative content, not a brand registry.

User-facing copy/strings:
- DEFINED HERE — `successText` default `"Agent memory hydrated successfully."` (`infographics/primitives.tsx`, `TerminalCard`/`CodeSnippet`). Default chrome label `"terminal"`, prompt `"$"`. Numerous illustrative harness strings.

Versions / schema identifiers:
- DEFINED HERE — `package.json` `version: "0.0.0"`; `dual-list-schema-v1` (`diagrams/discovery.manifest.json` comment); sentinel `MATRIX_DIAGRAM_EXPORTS_v1` (`diagrams/index.ts`); `REVEAL_RAMP_MS = 280`. Declared dep versions: `katex ^0.17.0`, `vitest ^2.1.0`, `react ^19`, `react-dom ^19`, `remotion ^4.0.0`.
- REFERENCED (external, not defined here) — "SOW Rev 11/12/13/14/15/20", tarball labels `T1`–`T15`, "Decision 0001 (r3)", "spec"/sentinel tags like `T10-cb-allpresent`.

Path/filename contracts:
- `$SA_MEDIA_ROOT/anchors/<cacheKey>.png` — `resolvedPath` consumed by `PaperAnchor`/`StickerImage`/`SourceCard` (via `staticFile`).
- `$SA_MEDIA_ROOT/anchors/harness-paper-anchor.png`, `…/harness-sticker-image.png` — harness fixtures.
- `media/test-fixtures/test-video-1s.mp4` (under `$SA_MEDIA_ROOT/test-fixtures/`) — `VideoOverlay` harness fixture.
- `$SA_MEDIA_ROOT/recordings/{episode-slug}/{recording-id}.mp4` and `{recording-id}.asr.json` — overlays README convention.
- `.episode-cache/913-fixture-notation-reflow-matrix.ir.json` — read by `tests/unit/notationPanelGeometry.913.test.ts`.
- Discovery convention: `src/discovery.manifest.json` + sibling `<Name>.discovery.md`; audit via `make viz-discovery-audit` / `node packages/render-cli/src/bin/viz-discovery.mjs --audit --package=…` (CLI lives outside this package).
- Test fixture generation: `make episode-materialize episode=913-fixture-notation-reflow-matrix`.

## 8. Local glossary
- primitive — a single visual React component (e.g. `Whiteboard`, `MatrixDiagram`) rendered in Remotion.
- furniture — ambient, decorative, illegible-by-design background visuals (no pedagogy).
- anchor — a sticker-cutout still of an external image/paper.
- overlay — a sticker-cutout MP4 character overlay.
- diagram — a typed, pedagogical SVG primitive on the T7 framework.
- notation — KaTeX-rendered math primitives behind a KaTeX-isolated subpath.
- infographics — format-neutral text/overlay primitives (counters, bullets, badges, etc.).
- kinetics — Remotion-bound motion hooks + the typewriter timing helper.
- discovery.md / discovery.manifest.json — per-primitive doc and registry the `viz-discovery` audit checks.
- harness / `__harness__` — standalone Remotion compositions for visual review and audit coverage.
- term-binding / `\term{id}{glyphs}` / Thing 1/2/3 — a system where a term id colors matching DOM nodes (`data-term=`/`sa-term-` classes) per frame via a `TermStateDriver`.
- staticHold / neutral-hold — a mode that freezes a primitive in its settled state for deterministic pixel-diff fixtures.
- reveal spec (`all-at-once` / `audio-bound`) — how a `CodeBlock` lights lines over time.
- TALL / WIDE — the two code/notation panel layout modes (2/3-width column vs. near-full-bleed).
- lexicographic chooser — `composition/choosePlacement.ts`'s ordered, veto-then-minimize placement algorithm.
- SOW / tarball (T#) — referenced external statement-of-work revisions and delivery units; not present in this package.
- mulberry32 — the small deterministic PRNG seeded per furniture primitive.
- dispatcher — referenced external producer components (e.g. `OverlayDispatcher`, `FurnitureDispatcher`) said to live in `@sa/comic-episodes`; not in this package.

## 9. Unknowns / not visible from here
- The shape/values of `@sa/render-remotion/tokens` (`colors`, `fonts`, `NOTATION_COLORS`, `LAYER_OPACITY`, `BOX_STYLE`, `diagramPhaseFromFrame`, `DIAGRAM_TIMINGS`) — imported, not visible.
- The `@sa/comic-primitives/StickerWrapper` API/behavior — imported, not visible (and absent from this package's `tsconfig` paths).
- Whether `@sa/motion`, `@sa/comic-ids`, `@sa/voice`, `@sa/image` are used elsewhere — declared in `tsconfig` paths but not imported in observable code here.
- Consumers — docs reference `@sa/comic-episodes` dispatchers, `render-cli`'s `viz-discovery` CLI, `@sa/comic-slides`, `hud-sm-shorts`, `animated-comic`; none are visible from this package.
- External documents referenced but absent: SOW Rev 11–20, "Decision 0001 (r3)", payload patches.
- Runtime data/assets: `$SA_MEDIA_ROOT` value and its PNG/MP4 fixtures; `.episode-cache/913-…ir.json` (generated by `make episode-materialize`).
- How workspace deps resolve at build/runtime given that `package.json` lists no workspace `dependencies` (only `katex`) — monorepo tooling, not visible here.
- Exact line/file totals were estimated, not counted.
