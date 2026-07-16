## CARD

- Package: `@sa/episode-compiler` · Path: `packages/episode-compiler`
- Kind: library (also ships an `episode-compiler` CLI)
- Size: ~7k lines / 37 `.ts` source files (src/, excluding tests) · Tests: yes · Golden/snapshot fixtures: yes
- Maturity (one word): mixed
- Purity: mixed — pure 6-stage transform core; I/O concentrated in orchestrator, resolve-overlays, emit-actions-json, and the CLI
- Defines brand/content facts here? yes — character voice registers, per-character lint rules, visual magic numbers
- Most load-bearing thing it provides: `compile(input): Promise<CompileResult>` — protocol `.md` → validated `CompiledEpisode` IR + diagnostics
- Top risks / smells:
  - 05-emit attaches timing via untyped mutation cast (`m as ResolvedMoment & { _startMs … }`), a hidden side-channel read back by `momentTiming`.
  - Large parts of the declared catalog are never emitted here (E4NN, E5NN, E306, W011, W018, L008, L010–L012); some deferred to other packages, `E107` is fully orphaned (no metadata entry).
  - Dead/no-op code: `kind === "hold" ? m.audio.durationMs : m.audio.durationMs` (identical branches); `void startedAt // Legacy check placeholder`.

## 1. One line
A library + CLI that compiles a "moment-format" protocol markdown file through six stages (parse → validate → cross-validate → resolve → emit → debug) into a runtime-ready `CompiledEpisode` IR, returning that IR plus a list of error/warning/lint diagnostics.

## 2. What it is
`@sa/episode-compiler` reads a *protocol* — a markdown file with `---` YAML frontmatter, a ```` ```yaml moments ```` fenced block, and optional `##` body sections — and turns it into an *IR* (intermediate representation, the `CompiledEpisode` object: meta, moments, an audio timeline, a stage timeline, a debug summary, and warnings). A *moment* is one beat of the episode (id like `hook-01`) carrying audio/visual/character/effect data; an *act* is the moment-id prefix before the trailing `-NN`. Along the way it emits *diagnostics* — coded errors (`E###`, abort emission), warnings (`W###`), and lints (`L###`) — modelled on a catalog the code attributes to `COMPILER_ERRORS.md`. It exposes both a programmatic `compile()` function and an `episode-compiler` command-line tool.

## 3. Public surface — what it exposes / what it can do
Main barrel (`src/index.ts`):
- `compile(input: CompileInput): Promise<CompileResult>` — the core entry; runs all stages. `CompileInput = { filePath; options?; charactersDir?; now? }`, `CompileResult = { episode?: CompiledEpisode; diagnostics: Diagnostic[]; exitCode: 0|1|2|3 }`.
- `COMPILER_VERSION` (`"0.1.0"`) — stamped into IR meta and printed by `--version`.
- `allCodes(): string[]` · `isErrorCode(code: string): boolean` · `metaFor(code: string): CodeMeta` — catalog introspection.
- `defaultOptions(): CompilerOptions` · `mergeFrontmatterOptions(base, fm): { merged; metaErrors }` · `shouldEmit(code, opts): boolean` — option handling.
- Types re-exported: `CompileResult`, `CompileInput`, `Diagnostic`, `DiagnosticLevel`, `SourceLocation`, `CompilerOptions`.
- `./errors` subpath export → the full `src/errors.ts` (all `E/W/L` code constants, `Diagnostic` union, `diag`, `sortDiagnostics`, `hasErrors`, `metaFor`, `CodeMeta`).
- `./debug-summary` subpath export → `buildDebugSummary(episode: CompiledEpisode): DebugSummary` (already called inside `compile`; the export lets a consumer rebuild it).
- CLI (`episode-compiler`): `episode-compiler compile <protocol.md> [flags]`. Flags: `--out=<path>`, `--format=text|json`, `--disable=CODE,…`, `--enable=CODE,…`, `--strict-voice`, `--max-warnings=0`, `--silent`, `--quiet`, `--no-assets`, `--no-runtime`, `--accept-voice-migration`, `--characters-dir=<path>`, `--no-color`, `--help/-h`, `--version/-v`. Exit codes: `0` success, `1` errors, `2` internal error, `3` configuration error. Writes IR JSON to `--out` and a sibling `.actions.json`.

## 4. Dependencies
Internal (workspace):
- `@sa/episode-ir` — the load-bearing one: imports the IR schema (`CompiledEpisodeSchema`), all enums/constants (`PILLARS`, `PILLAR_DEFAULTS`, `SCENE_VARIANTS`, `LIVING_BACKGROUND_VARIANTS`, `CHARACTER_IDS`, `PALETTES`, `MUSIC_TRACKS/ACTIONS/MOODS/RAMPS`, `SFX_NAMES`, `FURNITURE_KINDS/POSITIONS`, `ACTIONS`, `POSITIONS`, `SIZES`, `CAMERA_MOVES`, `BUBBLE_STYLES`, `AUDIO_KINDS`, `CODE_BLOCK_LANGS`, `SCHEMA_VERSION`, `DEFAULT_FPS`, `MOMENT_ID_PATTERN`, `actOf`, …) and the `Moment*Schema` zod schemas (text-layout, notation, diagram, sidebar, container).
- `@sa/intent` — `parseIntent`, `validateRegister`, `validateBeatIdAgreement`, types `Intent`/`Emphasis`/`IntentIssueKind`; used by the intent + audio validators and the emphasis seam.
- `@sa/image` — `captureScreenshot` (`/screenshots`) and `renderArxivCard`/`renderXCard` (`/sourceCards`); injected into resolve-overlays as ports.
- `@sa/studio` — `loadAllCharacters`/`defaultCharactersDir` (`/character`) for species enrichment; dynamic `import("@sa/studio/actions/loader")` in stage 7.

Notable external:
- `shiki` (`^4.2.0`) — `createHighlighter` built lazily in the orchestrator, passed as a port to tokenize code blocks (kept out of the renderer bundle).
- `yaml` (`^2.6.0`) — `parse` in 01-parse; `parseDocument`/`isMap`/`isPair`/`isScalar` for the source-line map.
- `zod` (`^3.23.0`) — declared; no direct `import … from "zod"` observed in this package's source (the schema objects come from `@sa/episode-ir`).

Declared-but-unused (no observable import in the provided files):
- `@sa/voice` — in `dependencies` and `tsconfig` paths, never imported anywhere visible.
- `zod` — no direct import here (see above).

(Which packages consume this one is not visible from here — see §9.)

## 5. Internal structure
- `bin/episode-compiler.mjs` — shebang dispatcher; `spawn`s `node --import tsx src/cli.ts` and forwards args/exit/signal.
- `src/cli.ts` — CLI: hand-rolled arg parser, text/JSON diagnostic formatting, ANSI color (`NO_COLOR`), writes IR + triggers actions-JSON emit.
- `src/orchestrator.ts` — `compile()`; reads source, runs the 6 stages, loads species, builds the Shiki highlighter, runs overlay/code-block resolution, validates the emitted IR.
- `src/index.ts` — barrel of public exports.
- `src/errors.ts` — diagnostic catalog: `Diagnostic` union, every `E/W/L` code constant, `code → CodeMeta` table, `diag`/`sortDiagnostics`/`hasErrors`.
- `src/stages/01-parse.ts` — frontmatter/moments-block/H2-section extraction + source-line map (E001–E004).
- `src/stages/02-validate.ts` — thin orchestrator over `./validate/*`; slug-vs-filename (E005), per-moment dispatch.
- `src/stages/03-cross-validate.ts` — cross-moment + cross-package checks, warnings, lints, bible-derived heuristics.
- `src/stages/04-resolve.ts` — inheritance + defaults → `ResolvedMoment[]`; emphasis seam; overlay/code-block cacheKey computation (pure).
- `src/stages/05-emit.ts` — builds `CompiledEpisode`: per-moment timing, `audioTimeline`, `stageTimeline`, `CompiledMoment[]`.
- `src/stages/06-debug-summary.ts` — walks timelines → `DebugSummary` (acts, lifelines, music/caption/camera plans, asset manifest, counts, invariants).
- `src/stages/07-emit-actions-json.ts` — CLI-only: emits sibling `.actions.json`; dynamic-imports `@sa/studio` loader; includes an empty-stub sync variant.
- `src/stages/resolve-overlays.ts` — overlay materialization (fs + injected capture/render) → `anchors/<cacheKey>.png`.
- `src/stages/resolve-code-blocks.ts` — tokenizes code blocks via injected highlighter; LCS line-diff.
- `src/stages/validate/*.ts` — section validators: `audio`, `character`, `codeblock`, `effects`, `frontmatter`, `furniture`, `intent`, `moment`, `music`, `overlays`, `sfx`, `shared`, `types`, `visual`.
- `src/stages/validate/fx/*.ts` — schema-backed validators: `text-layout`, `notation`, `diagram`, `sidebar`, `container`.
- `src/util/options.ts` — `CompilerOptions`, default/merge/`shouldEmit`, errors-cannot-be-disabled rule.
- `src/util/levenshtein.ts` — distance + "did you mean?" `suggest` (threshold 3, top 3).
- `src/util/source-lines.ts` — moment-id/subfield → 1-based line numbers via YAML node ranges.
- `src/util/hash.ts` — `sha256(input)` → `"sha256:<hex>"`.
- `src/util/bgSeed.ts` — deterministic per-moment background seed (`hash32` / xmur3); no `Math.random`.
- `tests/` — unit (`errors`, `options`, `parse`, `levenshtein`, `source-lines`, `intent`, `emphasis-seam`), integration (`compile-002`, `compile-920` golden snapshots, `determinism`, `error-catalog-coverage`), fixtures (`_gen.mjs` generator, `002`/`920` protocols, error-case protocols).

## 6. State & maturity
- Purity: **mixed**. Effects:
  - Filesystem read: `orchestrator.readSourceFile` (`node:fs/promises readFile`); `loadAllCharacters` (@sa/studio) reads character bibles; `03-cross-validate.narratorMissing` (`existsSync` on `narrator-palette.yaml`); `resolve-overlays` reads avatar/sticker PNGs (`access`/`readFile`); `07-emit-actions-json` loads action YAMLs via the studio loader. Bible load is imported + called directly in the orchestrator; the rest in their own stages.
  - Filesystem write: `resolve-overlays` writes captured/rendered PNGs (`mkdir`/`writeFile`); `07` writes `.actions.json`; `cli.ts` writes IR JSON (`writeFileSync`/`mkdirSync`).
  - Network: `resolve-overlays` paper-anchor capture hits `arxiv.org` — but only via the **injected** `capture` port (`@sa/image.captureScreenshot`, Playwright); the stage never imports @sa/image.
  - Clock: `orchestrator` `new Date().toISOString()` for `generatedAt` (overridable via `input.now`); `resolve-overlays` `Date.now()` for wall-time stats only.
  - Process/child-process: `bin` spawns a child; `cli.ts` uses `process.argv/exit/stdout/stderr/env`.
  - Effect boundary: stages 01–06 receive plain data; `capture`, `renderSourceCard`, and `highlight` are dependency-injected ports built by the orchestrator.
- Determinism: `new Date()` is injectable (tests pin `MOCK_NOW`); `bgSeed` is a pure function of `(episodeId, momentId)`; no `Math.random` observed; `createHash` is deterministic; the arxiv network call lives only in the I/O overlay stage (its result is `void`-discarded in the compile path — the IR carries only the hashed `resolvedPath`). Outputs are golden/snapshot-tested (`compile-002`, `compile-920` `toMatchSnapshot`) and determinism-tested (`determinism.test.ts` asserts byte-identical IR across two compiles).
- Solid / production-looking: the full parse→validate→cross-validate→resolve→emit→debug pipeline is wired and tested; complete diagnostic catalog with enable/disable precedence and frontmatter merge; decomposed per-section validators; hand-rolled CLI with text/JSON output, color, and exit codes; auto-generated error-case fixtures.
- Stubbed / placeholder / WIP:
  - `emitEmptyActionsJsonSync` (`07`) — always writes `{}`; labelled a stub.
  - `narratorMissing` (`03`) — treats `narrator-palette.yaml` as missing-by-default; absent file ⇒ E305 fires.
  - `ambientFileFor` (`05`) — always returns `null` ("Auto scene-ambient is intentionally disabled").
  - Code-narrator path: `audio.ts` collapses `code-narrated` to speech/voiceOnly with `text:""` + `audioSource:"code-narrator"`; `05-emit` maps narration `anchor`→`text` as a temporary bridge ("E6-3.5's CodeNarrator removes this map").
  - `resolveProtocol`'s `_options` param is unused; code-block `focus` is "captured; consumed by a later … amendment"; `04-resolve` `void`s `overlayResult`/`codeBlockResult` (side-effect only).
  - Bible diagnostics W007–W010 are "intentionally naive in v1" and default-off.
- Dead / suspicious / duplicated:
  - `computeTimings` (`05`): `m.audio.kind === "hold" ? m.audio.durationMs : m.audio.durationMs` — identical branches (no-op ternary).
  - `emitAmbientEvent` (`05`): `const startedAt = …; void startedAt; // Legacy check placeholder` — computed, discarded.
  - `E107` (`invalid-cover-pose`): declared as a constant but **absent from the `META` table** and never used; `metaFor("E107")`/`diag("E107", …)` would throw.
  - Never emitted in this package's visible code (declared with metadata, no `diag()` call): the asset family `E401–E405`, runtime family `E501–E504`, `E306`, `E251`, `W011`, `W018`, `L001`, `L007`, `L008`, `L009`, `L010–L012`. `E306`/`W011`/`W018` are explicitly `void`-referenced "to suppress unused-import lint"; `E4NN`/`E5NN` carry the CLI flags `--no-assets`/`--no-runtime` but are checked elsewhere (per comments, the materializer). `L008` is a default-on lint that never fires.
  - `error-catalog-coverage.test.ts` asserts `codes.toContain(expectedCode)` (not exact equality), so a fixture firing extra codes would pass silently.
- Notable TODO/FIXME/HACK comments: **None observed** as literal `TODO`/`FIXME`/`HACK` tokens. The code instead uses phase markers (`// >>> phase-fx-*` … `// <<< …`, `T5`, `T6`, `T10`, `LS-0x`, `MS-0x`) and prose notes such as `Legacy check placeholder`, `working v1 placeholder`, `R1 mitigation`, and `speculative generality on the most locked-down package`.

## 7. Hardcoded facts, versions & contracts
- Brand/content facts:
  - DEFINED HERE — `CANONICAL_REGISTERS` (`03`): `mator: ["default","confused","realising","excited"]`, `profrod: ["default","explainer","reveal","warm-cta","challenge"]`, `quackster: ["default","deadpan","whisper"]`.
  - DEFINED HERE — per-character rules: `rope-jumping` is profrod-only (E221); narrator overuse `>3` (W005); quackster `>=3`/act (W006); bible heuristics keyed to Mator/ProfRod/Quackster (W007–W010); `AUTHORED_DIRECTIONAL_SUFFIXES = ["-right","-left"]` (E208 quarantine).
  - DEFINED HERE — magic numbers: `MAX_MOMENT_DURATION_MS=10_000`, `NARRATOR_OVERUSE_THRESHOLD=3`, `QUACKSTER_PER_ACT_THRESHOLD=3`, `LONG_INHERITANCE_THRESHOLD=8`, `OVERLAY_DENSITY_PER_ACT_THRESHOLD=3`, `HIGH_OPACITY_THRESHOLD=0.55` (`03`); default background opacity `0.35`, `~220ms/word` estimate (`Math.max(800, wordCount*220)`), `OVERLAY_SIZE_DEFAULT="md"`, code-block themes `"vitesse-dark"`/`"vitesse-light"`, cover default `variant:"starfield"`/`palette:"blueprint"`/`opacity:0.35`, ambient volume `0.08`, sfxText/entrance/exit `durationMs` `600`/`600`/`600`, sfxTextAudio `durationMs:600` (`04`/`05`); `VIDEO_SHAPES = ["rect","rounded-rect","circle","hexagon","sticker-card-tilted"]`; `hash32` xmur3 constants `1779033703/3432918353/2246822507/3266489909` (`bgSeed`).
  - IMPORTED — character ids, pillars, palettes, scene/background variants, music tracks/actions/moods/ramps, sfx names, furniture kinds/positions, sizes, positions, actions, camera moves, bubble styles, audio kinds, code-block langs, `PILLAR_DEFAULTS` (all from `@sa/episode-ir`); register vocabulary via `@sa/intent.validateRegister`.
- User-facing copy/strings:
  - DEFINED HERE — CLI `HELP_TEXT` (full usage block) and CLI summary lines (`"Compilation failed: … error(s)."`, `"Compiled successfully — no diagnostics."`, etc.); all diagnostic `message`/`fix`/`explanation` text. These are developer-facing, not episode copy.
  - Actual end-user episode copy (titles, CTA text, character dialogue) is authored in the protocol `.md` files (e.g. fixtures `002`/`920`) and only carried through — not defined by the compiler.
- Versions:
  - DEFINED HERE — `COMPILER_VERSION = "0.1.0"`; package `version 0.1.0`; `VOICE_PALETTE_VERSION = 1` (→ `meta.voicePaletteVersion`); `VOICE_VERSION_DEFAULT = 1` (→ `VoiceEvent.voiceVersion`); `CARD_STYLE_VERSION = "2"` (source-card cache invalidation); Levenshtein threshold `3`; diff kinds `"add"/"del"/"context"`.
  - CHECKED HERE — input `schemaVersion` must equal `2` (E006: `if (v !== 2)`); the field is otherwise "compiler-emitted, remove it".
  - IMPORTED — `SCHEMA_VERSION` written into the emitted episode comes from `@sa/episode-ir` (its numeric value is not visible here).
  - REFERENCED (not defined) — spec identifiers in prose/comments: `IR_SPEC v3`, `COMPILER_ERRORS(.md) v3`, `MOMENT_FORMAT_SPEC(.md) v3`. Note the observable mismatch: prose cites "v3" specs while the only numeric schemaVersion accepted/checked is `2`.
- Path/filename contracts (cross-package, another package must honor):
  - Voice: `compiled/${slug}/voice/${moment.id}.mp3`; video clip: `recordings/${speaker}/${variant}.mp4`; sfx: `audio/sfx/${name}.mp3`; sfxText audio: `compiled/${slug}/sfx/${moment.id}-sfxText.mp3`; music: `audio/bgm/${track}.mp3`.
  - Overlay PNG: `anchors/${cacheKey}.png` (SA_MEDIA_ROOT-relative); avatar: `${SA_MEDIA_ROOT}/avatars/${avatar}.png`; arxiv URL: `https://arxiv.org/abs/<id>`.
  - Narrator palette: `${charactersDir}/_shared/narrator-palette.yaml`; actions dir derived as `content/definitions/actions/`; actions sibling: `<ir>.ir.json` → `<ir>.actions.json`.
  - Protocol shape: `---` frontmatter fences; ```` ```yaml moments ```` block; `##` H2 sections lowercased into `bodySections` keys (`voiceover`, `linkedin`, `story`, …); moment id `^[a-z]+(-[a-z]+)*-\d{2}$`; slug must equal filename with leading `\d+-` stripped (E005); `.md` extension; act = `id.replace(/-\d{2}$/, "")`.
  - Env/config: `SA_MEDIA_ROOT` (overlays media root), `NO_COLOR`/`--no-color`, `ESLINT_STRICT` (lint:ci).

## 8. Local glossary
- protocol — a moment-format markdown input file (frontmatter + `yaml moments` block + optional `##` sections).
- moment — one episode beat (id `hook-01`); carries audio/visual/characters/effects.
- act — the moment-id prefix before the trailing `-NN` (e.g. `hook`).
- IR / `CompiledEpisode` — the runtime-ready compiled output (meta, moments, audioTimeline, stageTimeline, debug, warnings).
- diagnostic — a coded error/warning/lint with level, message, optional location/fix/suggestions.
- pillar — one of six content categories (imported); drives `PILLAR_DEFAULTS` scene/palette.
- register — a per-speaker voice register (e.g. `explainer`, `deadpan`); validated against `CANONICAL_REGISTERS` / `@sa/intent`.
- bible-derived diagnostics — character-personality heuristics (W007–W010, default-off), named for a character "bible".
- intent block — optional authored `intent: { beat, emphasis }` on a moment (Phase LS); `beat` must agree with the id segment.
- emphasis seam — the single place an authored `intent.emphasis` lowers to the speaker's size (`high→lg`, `low→sm`, else `md`).
- overlay — a paper-anchor / sticker-image / source-card image over a moment; materialized to `anchors/<cacheKey>.png`.
- code block — a syntax-highlighted code panel on a moment (`annotated` or `diff`), tokenized via Shiki.
- furniture — room props on a moment; not inherited (unlike characters).
- living background — animated background variant carrying a per-moment `seed`.
- hold — a non-speaking timed beat (`audio.kind: hold`).
- code-narrated / code-narrator — a moment whose spoken script is generated from its codeBlock (`audioSource: "code-narrator"`).
- strict-voice — CLI mode enabling the default-off bible diagnostics.

## 9. Unknowns / not visible from here
- Which packages consume `@sa/episode-compiler` — not determinable from inside.
- Shapes/contents of imported packages: `@sa/episode-ir` (IR schema internals, the numeric `SCHEMA_VERSION`, `PILLAR_DEFAULTS`/enum contents, the `Moment*Schema`s), `@sa/intent` (full `Intent`/`Emphasis`/register vocabulary), `@sa/image` (real `captureScreenshot`/`render*Card` signatures), `@sa/studio` (`loadAllCharacters`/`loadActionDefinitions`, bible shape, `species` values incl. `"video-human"`).
- `@sa/voice` — a declared dependency with no import here; its purpose is unknown.
- Referenced spec docs not present: `IR_SPEC.md`, `COMPILER_ERRORS.md`, `MOMENT_FORMAT_SPEC.md` (all §-cited but absent); the v3-vs-2 version relationship is unresolved from here.
- `@sa/episode-materializer` — cited as where `materialize` and runtime checks (E5NN/E306-style) now live; not present.
- Whether `E107`, `E251`, `E4NN`, `E5NN`, `E306`, `W011`, `W018`, `L008`, `L010–L012` are emitted anywhere else — only their absence here is observable.
- Snapshot `.snap` files referenced by `toMatchSnapshot` are not in the provided set.
- Runtime data read but not present: `narrator-palette.yaml`, character bibles, action YAMLs, normalized sticker/avatar PNGs, `$SA_MEDIA_ROOT` contents.
- Downstream IR consumers named in comments (Remotion renderer, `CodeBlockDispatcher`, `SfxDispatcher`, `resolveFacing`, `resolveVideoAsset`) — outside this package.
