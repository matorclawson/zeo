# @sa/episode-ir — Package Summary

## CARD
- Package: `@sa/episode-ir` · Path: `packages/episode-ir`
- Kind: library
- Size: ~1,400 lines / 5 source files (`src/*.ts`) · Tests: yes (`tests/unit/schema.test.ts`) · Golden/snapshot fixtures: yes (`tests/fixtures/minimal-ir.json`)
- Maturity (one word): mixed
- Purity: pure — schema definitions + pure functions; only the test reads the filesystem
- Defines brand/content facts here? yes — character/scene/palette/track/pillar names
- Most load-bearing thing it provides: `CompiledEpisodeSchema` (the top-level IR validator) and its inferred type `CompiledEpisode`
- Top risks / smells:
  - `LIVING_BACKGROUND_VARIANTS` holds 10 entries but `schema.test.ts` asserts `.toHaveLength(9)` — that test as written cannot pass.
  - Stale header/inline comments contradict code: `SCHEMA_VERSION` block says "Bumped to 6" (value is `8`); `POSITIONS` header says "11 — 5 legacy + 6 zoned" (array has 14); `CHARACTER_IDS` header says "(3)" (array has 4).
  - Duplicated JSDoc: `VoiceEventSchema` repeats the same "Per-stage pipeline metadata…" comment five times (`src/schema.ts`).

## 1. One line
A Zod-schema + TypeScript-types + vocabulary-constants package defining the "CompiledEpisode" intermediate representation (IR) that, per its own description, is the contract between `@sa/episode-compiler` and downstream renderers.

## 2. What it is
This package is the data-format definition for a compiled "episode" — a timeline of `moments`, each carrying audio, visuals, characters, captions, effects, and optional overlays. It exposes Zod schemas for runtime validation, plain TypeScript types inferred from those schemas, and `as const` constant registries that enumerate the allowed vocabulary (the named pillars, scenes, palettes, camera moves, positions, music tracks, characters, etc.). It also provides a small seconds→milliseconds conversion helper. It imports no other workspace package; it is a leaf contract definition that other packages (not visible here) are meant to produce and consume.

## 3. Public surface — what it exposes / what it can do
Barrel `src/index.ts` re-exports everything from `./schema` and `./constants`, plus timing helpers; `src/types.ts` re-exports the same names as type-only.

Top-level schema/type (load-bearing):
- `CompiledEpisodeSchema` / `CompiledEpisode` — `.strict()` object: `{ schemaVersion: literal(8), meta, moments[], audioTimeline[], stageTimeline[], debug, warnings[] }`.

Major sub-schemas (each `.strict()`, types inferred via `z.infer`):
- `CompiledMomentSchema` / `CompiledMoment` — one timeline moment (id, act, ms timings, audio, visual, characters, furniture, optional textLayout/notation/diagram/sidebar/container/gridMode/music, sfx, captions, effects, bubbleStyle).
- `AudioEventSchema` — discriminated union on `kind`: `voice | music | sfx | ambient | sfxTextAudio | hold`.
- `StageEventSchema` — discriminated union on `kind`: `codeBlockVisual | notationVisual | overlayVisual | environment | camera | state | characterEntrance | characterExit | characterVariant | characterAction | characterPosition | frameCaption | locationCaption | overlayText | sfxTextVisual | splitScreen | bubble`.
- `ResolvedAudioSchema` — union `speech | voiceOnly | hold`.
- Per-moment content unions: `MomentNotationSchema` (`equation|glossary|citation|algorithm`), `MomentTextLayoutSchema` (9 kinds: `bullet-reveal, value-counter, quote-pull, code-snippet, location-card, numbered-list, key-value-grid, tagline, badge-row`), `MomentDiagramSchema` (only `matrix`), `MomentSidebarSchema`, `MomentContainerSchema` (`theorem|definition|proof-step`).
- Debug/meta: `DebugSummarySchema`, `EpisodeMetaSchema`, `CompilerWarningSchema`, plus many leaf schemas (`WordTimingSchema`, `ResolvedBackgroundSchema`, `ResolvedCharacterSchema`, `FurnitureItemSchema`, `CharacterLifelineSchema`, `MusicPlanEntrySchema`, `AssetManifestSchema`, etc.).
- Primitive enums: `PillarSchema`, `SceneVariantSchema`, `LivingBackgroundVariantSchema`, `PaletteSchema`, `CameraMoveSchema`, `PositionSchema`, `SizeSchema`, `ActionNameSchema`, `BubbleStyleSchema`, `MusicActionSchema`, `MusicTrackSchema`, `MusicMoodSchema`, `SfxNameSchema`, `AudioKindSchema`, `FurnitureKindSchema`, `FurniturePositionSchema`, `VideoShapeSchema`, `AudioSourceSchema`, `GridModeSchema`.

Vocabulary constants (`src/constants.ts`, `as const` arrays + their union types): `PILLARS`, `SCENE_VARIANTS`, `LIVING_BACKGROUND_VARIANTS`, `SCENE_FIELD_VALUES`, `PALETTES`, `CAMERA_MOVES`, `POSITIONS`, `SIZES`, `ACTIONS`, `BUBBLE_STYLES`, `MUSIC_ACTIONS`, `MUSIC_TRACKS`, `MUSIC_MOODS`, `SFX_NAMES`, `AUDIO_KINDS`, `CHARACTER_IDS`, `CODE_BLOCK_LANGS`, `FURNITURE_KINDS`, `FURNITURE_POSITIONS`.

Tables / scalars: `MUSIC_RAMPS: Record<MusicAction, MusicRamp>`, `PILLAR_DEFAULTS: Record<Pillar, PillarDefault>`, `SCHEMA_VERSION = 8`, `HOLD_DEFAULT_DURATION_MS = 1000`, `DEFAULT_FPS = 30`, `MOMENT_ID_PATTERN`.

Functions:
- `actOf(momentId: string): string` — strips the trailing `-NN` suffix (`"aside-quackster-01" → "aside-quackster"`).
- `secToMs(sec: number): number` — `Math.round(sec * 1000)` (`src/timing.ts`).
- `toWordTimingsMs(words: readonly AsrWordTiming[]): WordTiming[]` — maps ASR seconds floats to integer-ms `WordTiming` (`src/timing.ts`).

## 4. Dependencies
- Internal (workspace) packages: None imported. Comments reference `@sa/episode-compiler`, `@sa/episode-visuals`, and `@sa/voice`, but no `import` from any `@sa/*` exists in the source.
- Notable external packages: `zod ^3.23.0` (the only runtime dependency; backs every schema). Dev: `vitest`/`@vitest/coverage-v8` (tests), `typescript`, `@types/node` (the test imports `node:fs`/`node:url`/`node:path`).
- Declared-but-unused: None observed — `zod` is used throughout; all devDependencies are used by scripts/tests.

## 5. Internal structure
- `src/schema.ts` — the bulk; all Zod schemas, organized §A–§H per its header (primitives → shared subs → moment → audio union → stage union → debug → meta → top-level). Re-exports `SCHEMA_VERSION` and the timing helpers.
- `src/constants.ts` — vocabulary registries, `MUSIC_RAMPS`, `PILLAR_DEFAULTS`, `SCHEMA_VERSION`, id pattern, `actOf`, `HOLD_DEFAULT_DURATION_MS`, `DEFAULT_FPS`, furniture enums.
- `src/timing.ts` — the single seconds→ms conversion seam (`secToMs`, `toWordTimingsMs`, `AsrWordTiming`).
- `src/index.ts` — barrel: `export * from "./schema"` and `"./constants"`.
- `src/types.ts` — type-only re-exports of the same names.
- `tests/unit/schema.test.ts` — parses the fixture, exercises each union, checks registry lengths, `MOMENT_ID_PATTERN`, and `actOf`.
- `tests/fixtures/minimal-ir.json` — a single-moment `schemaVersion: 8` IR used for accept/round-trip tests.

## 6. State & maturity
- Purity: pure — no observed effects in `src/`. Schemas and constants are declarative; `actOf`, `secToMs`, `toWordTimingsMs` are pure functions. The only filesystem access is `readFileSync` of the fixture inside `tests/unit/schema.test.ts`.
- Determinism: `secToMs` uses `Math.round` (deterministic). No `Math.random`, `Date.now`/`new Date`, or network in `src/`. The IR carries `seed: z.number().int().nonnegative()` fields (`ResolvedBackgroundSchema`, `FurnitureItemSchema`) but only stores them — it does not generate randomness. A round-trip determinism test exists ("parse → serialize → reparse is byte-identical").
- Solid / production-looking: extensive, internally consistent `.strict()` schema set with discriminated unions and inferred types; fixture parses against the schema; `MOMENT_ID_PATTERN`/`actOf` are unit-covered.
- Stubbed / placeholder / WIP: `MomentDiagramSchema` ships a single union member (`matrix`); its comment states later phases "each APPEND one member here." Several schema regions are bracketed as generated install blocks (`>>> phase-fx-* … <<<`), e.g. `phase-fx-text-layout-mount`, `phase-fx-matrix-diagram`, `phase-fx-sidebar-panel`, `phase-fx-container-boxes`, `phase-fx-notation-mount`, `phase-fx-wide-visual-reflow`.
- Dead / suspicious / duplicated: `VoiceEventSchema` contains five identical `/** Per-stage pipeline metadata… */` comment lines in a row (`src/schema.ts`). The `LIVING_BACKGROUND_VARIANTS` registry length (10) disagrees with both its file-header comment ("(9)") and the assertion `expect(LIVING_BACKGROUND_VARIANTS).toHaveLength(9)` in `schema.test.ts`.
- Notable TODO/FIXME/HACK comments: None observed (no `TODO`/`FIXME`/`HACK` tokens). Many explanatory comments tag work phases (e.g. `T5`, `T10`, `Rev 13 T3`, `phase-fx-*`).

## 7. Hardcoded facts, versions & contracts
- Brand/content facts (DEFINED HERE, `src/constants.ts`):
  - Character ids: `mator`, `profrod`, `quackster`, `rod` (`CHARACTER_IDS`; comment also names "Narrator" as a virtual non-character speaker).
  - Pillars: `architecture`, `operator-diary`, `stack-tools`, `business-case`, `community`, `metrics`.
  - World-prop scenes: `void`, `lab`, `office`, `outdoor`, `server-room`, `marketplace`, `factory`, `garden`.
  - Living-background variants: `starfield`, `orbital-cluster`, `diamond-wave-lattice`, `boomerang-field`, `gradient-atmosphere`, `orbiting-satellites`, `infinity-dance`, `drift-field`, `marble-atmosphere`, `weather-field`.
  - Palettes: `atomic`, `solar_radiance`, `blueprint`, `midcentury`, `lounge` (names only — no hex/color values defined here).
  - Music tracks: `ambient_data`, `retro_curious`, `tense_investigation`. Music moods: `calm-explainer`, `curious-exploring`, `playful`, `contemplative`, `triumphant`, `urgent`. SFX names: `data_blip`, `explosion`, `typewriter`, `pop`. Furniture kinds: `whiteboard`, `terminal`, `dashboard`, `sticky-notes`, `framed-posters`, `plant`.
  - Per-pillar defaults: `PILLAR_DEFAULTS` maps each pillar to a `{ primitive, palette }` (e.g. `architecture → { diamond-wave-lattice, blueprint }`).
  - Visual "magic numbers": `MUSIC_RAMPS` tuples — `enter {800ms,0→0.28}`, `exit {1200ms,0.28→0}`, `switch {1500ms,0.28→0.28}`, `duck {250ms,0.28→0.05}`, `swell {400ms,0.28→0.5}`, `hold {0ms,0.28→0.28}`; `HOLD_DEFAULT_DURATION_MS = 1000`; `DEFAULT_FPS = 30`. No font names or color/hex values appear in this package.
- User-facing copy/strings: None defined in source. Fixture only: `cta.text = "Read more →"` and `cover` poses `"default"` (`tests/fixtures/minimal-ir.json`).
- Versions:
  - `SCHEMA_VERSION = 8` (DEFINED HERE; versions the IR; `CompiledEpisodeSchema` requires `schemaVersion: z.literal(SCHEMA_VERSION)`). Inline note: "T10-auto-variety: +ResolvedBackground.seed (was 7)". An adjacent block comment still reads "Bumped to 6" — stale.
  - Spec identifier `IR_SPEC.md v3` / "spec v3" (REFERENCED in `index.ts`, `schema.ts`); `MOMENT_FORMAT_SPEC §…`, `COMPILER_ERRORS.md §3`, and `SOW Rev 20 Amendment A §A.4` are REFERENCED, not present.
  - Package version `0.1.0` (`package.json`).
- Path/filename contracts:
  - `MOMENT_ID_PATTERN = /^[a-z]+(-[a-z]+)*-\d{2}$/` (DEFINED HERE) — moment ids are lowercase, hyphen-segmented, ending in a two-digit suffix.
  - File-path fields are typed only as `z.string()` (no format enforced): `audioFile`, `EpisodeMeta.sourcePath`, `EpisodeMeta.sourceHash`. The fixture illustrates conventions the schema does NOT validate: `voice/hook-01.mp3`, `content/protocols/999-minimal-test.md`, `sha256:…`.
  - The package exposes module subpaths via `exports`: `.`, `./schema`, `./types`, `./constants` (all pointing at `./src/*.ts`).

## 8. Local glossary
- IR: intermediate representation — the compiled-episode data format this package defines.
- Episode: top-level unit (`CompiledEpisode`): meta + ordered moments + two timelines + debug + warnings.
- Moment: a single timed segment of an episode (`CompiledMoment`), the atomic unit of the timeline.
- Act: a named grouping of moments; `actOf` derives it by stripping the moment id's `-NN` suffix.
- Pillar: one of six named content categories (`PILLARS`); each has a default primitive+palette.
- Living-background variant: a procedural full-canvas background primitive (`LIVING_BACKGROUND_VARIANTS`).
- World-prop scene: a set-dressing scene with props (`SCENE_VARIANTS`); the `scene` field accepts either kind.
- Palette: a named color scheme (names only here; values not defined in this package).
- Audio event / Stage event: the two flat per-episode timelines (`audioTimeline`, `stageTimeline`), each a discriminated union keyed on `kind`.
- Bubble: a speech/thought/caption overlay (`BUBBLE_STYLES`, `BubbleEventSchema`).
- Word timing: `{ word, startMs, endMs }` integer-ms alignment of synthesized/transcribed speech.
- Resolved*: schemas whose inheritance markers/defaults have already been applied by the (external) compiler, so the IR holds concrete values.
- Furniture: non-kinematic background set-dressing items (`FURNITURE_KINDS`), positioned on a 3×3 grid distinct from character `POSITIONS`.
- Notation / text-layout / diagram / sidebar / container: optional per-moment structured content nodes (math, formatted text, matrices, side panels, boxed theorem/definition/proof content).
- gridMode: moment layout signal, `default` or `3x2`.
- Ramp: a music volume transition tuple (`MusicRamp` = `{ rampMs, fromVolume, toVolume }`).
- Lifeline: a per-character event log in the debug summary (`CharacterLifeline`).
- Seed: a uint32 stored in the IR for deterministic procedural variation at render time (the package stores, never generates it).
- ASR: automatic speech recognition; its second-based word timings enter via `toWordTimingsMs`.

## 9. Unknowns / not visible from here
- Which packages consume this IR, and the producer (`@sa/episode-compiler`) and renderers ("Remotion + future PixiJS", per comments) — not present.
- Actual palette color/hex values, font names, and the `VideoShape` union in `@sa/episode-visuals VideoOverlay.tsx` — referenced by comment, defined elsewhere.
- Referenced spec/doc sources: `IR_SPEC.md`, `MOMENT_FORMAT_SPEC`, `COMPILER_ERRORS.md`, `SOW Rev 20 Amendment A` — not in this package.
- How `seed` values, `audioFile` paths, and word timings are produced upstream — only their shapes are visible here.
- The `./install.sh --uninstall` generator referenced by the `phase-fx-*` block markers — script not present.
- Whether the test suite currently passes end-to-end is not run here; statically, the `LIVING_BACKGROUND_VARIANTS` length assertion (`9`) disagrees with the array (`10`).
- Line/size figures (`~1,400 lines`) are an estimate from the in-context source dump, not measured on disk.
