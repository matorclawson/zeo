# @sa/episode-materializer — Package Summary

## CARD
- Package: `@sa/episode-materializer` · Path: `packages/episode-materializer`
- Kind: library (+ one bundled cli at `src/cli/materialize.ts`)
- Size: ~43 source files in `src/` (line count not exactly measured; ~3k+ source LOC est.) · Tests: yes (19 in `tests/`, plus `tests/support/`) · Golden/snapshot fixtures: yes (frozen cache-key hash vectors)
- Maturity (one word): solid
- Purity: mixed — pure per-event engines + `processTimeline`/`composeMaterializeStages` take injected ports; `loadDeps`, the cache adapters, the `ffmpeg` extractor, and the CLI hold the real fs/network/child-process effects
- Defines brand/content facts here? yes — pacing pad (`BEAT_TAIL_MS = 700`), default music mood (`"calm-explainer"`), fallback narration line, ffmpeg audio params
- Most load-bearing thing it provides: `materialize(episode, options)` — the effectful IR → IR′ composition root plus the substrate stage/cache contracts
- Top risks / smells:
  - Stale comment in `narrate-code/stage.ts` says music-bed "runs in compile()" / "is NOT in this chain", but `materialize.ts`/`composeMaterializeStages` prepend it FIRST (and `compose-materialize.test.ts` asserts that).
  - Cache-key derivations are deliberately COPIED to stay byte-identical to sibling packages (`synth/cache-key.ts` ≈ `@sa/studio`; `align/cache-key.ts` ≈ `@sa/episode-compiler` 05.7) — guarded only by golden hash tests; silent split risk if they drift.
  - CLI does not wire `skipExtractVideo` / `skipMusicBed` flags (supported by `MaterializeOptions` but absent from `src/cli/materialize.ts`); `materialize()` itself is only proven offline on the all-skip path (`materialize.test.ts`).

## 1. One line
A library that takes a compiled episode IR and runs an ordered chain of effectful "materialize" stages (narrate-code, translate, extract-video-audio, synth, align, retime, music-bed) to enrich it with synthesized voice, ASR word-timings, dialect translation, extracted video audio, and retimed timelines, returning the mutated IR plus per-stage stats.

## 2. What it is
This is described in its own `package.json` as "the effectful half of the episode pipeline" — the pair of `@sa/episode-compiler`. The compiler turns source into a pure IR; this package's `materialize()` turns that IR into IR′ (the same IR enriched with audio/timing artifacts). It is structured as a "substrate" (a `CacheStore` cache contract, a `MaterializeStage` contract, and a sequential `runStages` runner) plus one directory per stage. Each stage splits a pure orchestration core (`processTimeline` / per-event engines, with all effects injected as ports) from an effectful `loadDeps`/composition glue that wires concrete adapters (Rime TTS, Speechmatics ASR, Nebius translator/narrator, ffmpeg, JSON-file caches).

## 3. Public surface — what it exposes / what it can do
Top barrel `src/index.ts` re-exports (`export *`) from substrate, materialize, synth, align, extract, retime, music-bed, translate, narrate-code.

Composition root (`src/materialize.ts`):
- `materialize(episode: CompiledEpisode, options?: MaterializeOptions): Promise<MaterializeResult>` — wires real adapters into a `MaterializeCtx` and runs the stage chain.
- `composeMaterializeStages(options, musicBedStage?): MaterializeStage[]` — pure ordering/skip logic.
- types `MaterializeOptions`, `MaterializeResult`.

Substrate (`src/substrate/`):
- `runStages(episode, stages, ctx?): Promise<RunStagesResult>` — runs stages in array order, sequentially, threading the in-place IR.
- types `CacheStore<V = Buffer>` (has/get/set), `MaterializeCtx`, `MaterializeStage<TStats>`, `StageReport`, `RunStagesResult`.
- port types re-exported from `@sa/voice/core`: `TTSProvider`, `TTSRequest`, `ASRProvider`, `ASRRequest`, `WordTiming`, `AudioManifest`.

05.4 narrate-code (`src/narrate-code/`):
- `narrateCodeStage`, `NarrateStats`; `processNarrateEvent`, `isAlreadyNarrated`; `createCodeNarrator()`, `explainPromptVersion`, `rimePromptVersion`; `createNarrateBeatsCache(cacheDir)`; cache-key helpers `reconstructSource`, `joinBeats`, `explainCacheStem`, `voiceCacheStem`, const `NARRATE_CACHE_SUBDIR`, type `Beat`; port `CodeNarratorPort`.

05.5 translate (`src/translate/`):
- `translateStage`, `TranslateStats`; `processTranslateEvent`; `computeTranslateCacheKey(sourceText)`, `CachedTranslation`; `createNebiusTranslator()`; `createTranslateFileCache(cacheDir)`; port `TranslatorPort`.

05.65 extract-video-audio (`src/extract/`):
- `extractStage`, `ExtractStats`; `processVideoEvent`, `isVideoTarget`; `createFfmpegExtractor()`; types `AudioExtractor`, `ExtractRequest`.

05.6 synth (`src/synth/`):
- `synthStage`, `SynthStats`; `processVoiceEvent`, `isSynthTarget`; `synthOrCache(req)`, `SynthOrCacheRequest`, `SynthOrCacheResult`; `computeAudioCacheKey(input)`, `AudioCacheKeyInput`.

05.7 align (`src/align/`):
- `alignStage`, `loadDeps`, `processTimeline`, `AlignStats`; `processAlignEvent`; `alignOrCache(req)` + result/req types; `computeAlignmentCacheKey(audioBytes)`; `createAlignmentFileCache(cacheDir)`; type `CachedAlignment`.

05.8 retime (`src/retime/`):
- `retimeEpisode(episode): RetimeStats`, `retimeStage`, `RetimeStats` — pure transform, no ports.

05.9 music-bed (`src/music-bed/`):
- `createMusicBedStage(library, options?)`; `runMusicBed(episode, deps, options?)` + stats/deps/option types; port types `MusicLibrary`, `MusicManifest`, `MusicManifestEntry`, `MusicPickOptions`, `MusicPickResult`.

CLI (`src/cli/materialize.ts`, NOT in the barrel): `materialize --ir=<path> [--skip-narrate-code] [--skip-translate] [--skip-synth] [--skip-align] [--skip-retime]` — loads/validates an IR JSON, runs `materialize()`, re-runs `buildDebugSummary`, re-validates, writes the IR back, and stages a copy to `packages/assets/public/episodes/${basename}.ir.json`.

## 4. Dependencies
Internal (workspace), all in `package.json` as `"*"`:
- `@sa/episode-ir` — IR types/schema/helpers: `CompiledEpisode`, `VoiceEvent`, `AudioEvent`, `StageEvent`, `HoldEvent`, `WordTiming`, `CompiledEpisodeSchema`, `MUSIC_MOODS`, `MUSIC_RAMPS`, `MusicMood`, `CompilerWarning`, `secToMs`, `toWordTimingsMs`.
- `@sa/voice` — ports via `@sa/voice/core`; adapters `RimeTTS` (`/adapters/tts-rime`), `SpeechmaticsASR` (`/adapters/asr-speechmatics`), `DialectTranslator` (`/services/translator`), `CodeNarrator` + `NARRATOR_PROMPT_VERSION` + `RIME_PROMPT_VERSION` (`/services/code-narrator`).
- `@sa/studio` — `defaultCharactersDir`, `loadAllCharacters` (`/character`); `loadVoicePalette`, `routeVoice` (`/voice`); `AudioCache` (`/preview`).
- `@sa/music` — `loadManifest`, `pickTrack`, `recordUse`, `saveManifest` (used in `materialize.ts` `buildMusicLibrary`, cast to the local `MusicLibrary` port).
- `@sa/episode-compiler` — `buildDebugSummary` via `@sa/episode-compiler/debug-summary` (used only in `src/cli/materialize.ts`).

Notable external: node builtins only (`node:crypto`, `node:fs`, `node:path`, `node:url`, `node:child_process`, `node:util`, `node:process`, `node:console`, `node:os`); the `ffmpeg` binary is invoked via `child_process.execFile`. devDeps: `vitest`, `@vitest/coverage-v8`, `typescript`, `@types/node`.

Declared-but-unused: None observed — all five workspace deps have observable imports.

## 5. Internal structure
- `src/index.ts` — top-level barrel (`export *` from every stage dir + substrate + materialize).
- `src/materialize.ts` — composition root `materialize()`, `composeMaterializeStages()`, ctx builder, per-stage stat folding, colored console logging.
- `src/cli/materialize.ts` — standalone CLI; env self-load, repo-root walk, IR read/validate/write, asset staging.
- `src/substrate/` — `cache-store.ts` (`CacheStore`), `ports.ts` (re-export of `@sa/voice/core`), `stage.ts` (`MaterializeCtx`/`MaterializeStage`/`runStages`), `index.ts`.
- `src/align/` — `cache-key.ts`, `align-or-cache.ts`, `process-event.ts`, `json-cache.ts`, `stage.ts`, `index.ts`.
- `src/synth/` — `cache-key.ts`, `synth-or-cache.ts`, `process-event.ts`, `stage.ts`, `index.ts`.
- `src/extract/` — `extractor.ts` (port), `ffmpeg-extractor.ts`, `process-event.ts`, `stage.ts`, `index.ts`.
- `src/retime/` — `stage.ts` (pure transform), `index.ts`.
- `src/music-bed/` — `core.ts` (decision/orchestration), `ports.ts`, `stage.ts`, `index.ts`.
- `src/translate/` — `cache-key.ts`, `file-cache.ts`, `translator.ts` (port), `nebius-translator.ts`, `process-event.ts`, `stage.ts`, `index.ts`.
- `src/narrate-code/` — `cache-key.ts`, `beats-cache.ts`, `narrator.ts` (port), `nebius-narrator.ts`, `process-event.ts`, `stage.ts`, `index.ts`.
- `tests/` + `tests/support/` — unit tests, golden cache-key vectors, `strict-episode.ts` (schema-valid fixture builder), `warm-cache-gate.ts` (0-apiCall re-run harness).

## 6. State & maturity
- Purity: mixed.
  - Filesystem: read/write JSON caches (`align/json-cache.ts`, `translate/file-cache.ts`, `narrate-code/beats-cache.ts` — atomic temp+rename, `${file}.${process.pid}.tmp`); audio file writes (`synth/process-event.ts` `fs.writeFile`); concrete fs seams built in each stage's `loadDeps` (`existsSync`/`readFileSync`/`statSync`); CLI direct fs (`readFileSync`/`writeFileSync`/`copyFile`); `findRepoRoot` reads `package.json`. The per-event engines themselves take fs as injected callbacks (`readFileBytes`, `statSize`) and never touch disk directly.
  - Network: delegated to injected ports — TTS/ASR/translator/narrator adapters from `@sa/voice`; this package makes no direct HTTP calls in visible code.
  - Child process: `ffmpeg` via `execFile` in `src/extract/ffmpeg-extractor.ts`.
  - Clock: `Date.now()` in `align-or-cache.ts`, `synth-or-cache.ts`, the per-event engines, `runStages`, `materialize.ts`; `new Date()` in `align-or-cache.ts` (injectable `now`) and `translate/process-event.ts` (`new Date().toISOString()`, NOT injectable).
  - Process/env: `process.env["SA_MEDIA_ROOT"]` (`materialize.ts`, CLI), `process.argv`/`process.loadEnvFile`/`process.exit` (CLI), `process.pid` (cache temp names). `NEBIUS_API_KEY` is referenced only in comments (read inside `@sa/voice` adapters).
  - Randomness: injectable `random?: () => number` (`MusicBedOptions`/`MusicPickOptions`); no direct `Math.random` observed.
  - How effects enter: injected ports/params into pure cores; concrete adapters constructed in `loadDeps` and the `materialize.ts` `buildMaterializeCtx`.
- Determinism: cache keys are deterministic content-addressed sha256 (`computeAudioCacheKey`, `computeAlignmentCacheKey`, `computeTranslateCacheKey`, `explainCacheStem`, `voiceCacheStem`). Clock injectable in align/narrate cores but not in the translate core's `ts`. Golden/snapshot tests present for every cache key; warm-cache gate (`tests/support/warm-cache-gate.ts`) asserts 0 `apiCalls` on re-run.
- Solid / production-looking: each stage has a per-event engine + stage glue + dedicated tests; comprehensive test suite incl. golden vectors and schema-validated fixtures (`tests/support/strict-episode.ts`).
- Stubbed / placeholder / WIP: None observed as stubs; `tests/materialize.test.ts` notes the only offline-provable `materialize()` path is "all stages skipped".
- Dead / suspicious / duplicated:
  - Duplicated sha256 helpers: `computeAlignmentCacheKey` plus private `sha256Hex` in `align/process-event.ts` and `extract/process-event.ts`.
  - Intentional cross-package copies (must stay byte-identical): `synth/cache-key.ts` mirrors `@sa/studio` preview key; `align/cache-key.ts` mirrors compiler 05.7 key.
  - Stale ordering comment: `narrate-code/stage.ts` claims music-bed runs in `compile()`, contradicted by `materialize.ts` + `compose-materialize.test.ts`.
  - `loadDeps`/`processTimeline` intentionally NOT re-exported from several dir barrels to avoid name collisions with `align`'s barrel (documented in each `index.ts`).
- Notable TODO/FIXME/HACK comments: None observed (no literal TODO/FIXME/HACK markers; comments use `⚠` and the word "landmine" descriptively).

## 7. Hardcoded facts, versions & contracts
Brand/content facts (DEFINED HERE):
- `BEAT_TAIL_MS = 700` (ms breathing pad per spoken-line moment) — `retime/stage.ts`.
- `DEFAULT_MOOD: MusicMood = "calm-explainer"` — `music-bed/core.ts`.
- `NARRATE_CACHE_SUBDIR = "narrate"` — `narrate-code/cache-key.ts`.
- ffmpeg audio params: `["-y","-i",mp4Path,"-vn","-ac","1","-ar","16000",wavPath]`, `maxBuffer: 1024*1024*16` (mono 16 kHz WAV) — `extract/ffmpeg-extractor.ts`.
- Music exit floor `Math.max(1, total - rampMs)` — `music-bed/core.ts`, `retime/stage.ts`.
- `MUSIC_MOODS`, `MUSIC_RAMPS` (IMPORTED FROM `@sa/episode-ir`).

User-facing copy/strings:
- `FALLBACK_NARRATION = "Let's walk through this code."` (becomes spoken voice text) — `narrate-code/process-event.ts` (DEFINED HERE).
- `NEUTRAL_LANG = "source"` — `narrate-code/process-event.ts` (DEFINED HERE).
- Provider id literals: `"nebius"` (translate/narrate provenance), default extractor name `"ffmpeg"` (DEFINED HERE).
- Warning-rule strings: `music-bed-no-manifest`, `music-bed-empty-manifest`, `music-bed-bad-manifest`, `music-bed-no-match`, `music-bed-invalid-mood`, `music-bed-manifest-write-fail` — `music-bed/core.ts` (DEFINED HERE).
- Validator count: `validatorsRun: 7` (`validatorsFailed: 0`) — `translate/process-event.ts` (DEFINED HERE).

Versions:
- `version: "0.1.0"` — `package.json` (DEFINED HERE).
- Stage name constants (DEFINED HERE): `"05.4-narrate-code"`, `"05.5-translate"`, `"05.65-extract-video-audio"`, `"05.6-synth"`, `"05.7-align"`, `"05.8-retime"`, `"05.9-music-bed"`.
- `explainPromptVersion = NARRATOR_PROMPT_VERSION`, `rimePromptVersion = RIME_PROMPT_VERSION` — re-exported; values IMPORTED FROM `@sa/voice` (not visible here).
- `CompiledEpisodeSchema` validation — IMPORTED FROM `@sa/episode-ir` (CLI calls `.parse`). Test fixtures use `schemaVersion: 8` (`tests/support/strict-episode.ts`, `narrate-code-stage.test.ts`) and `schemaVersion: 6` (`substrate.test.ts`, cast `as unknown` so unvalidated) — the package itself does not define a `SCHEMA_VERSION` constant.

Path/filename contracts (DEFINED HERE, relative to `SA_MEDIA_ROOT` unless noted):
- Audio cache dir: `.narrative-cache/audio` (`materialize.ts`).
- Alignment cache: `.narrative-cache/align/${sha256(audioBytes)}.json`.
- Video-audio WAV cache: `.narrative-cache/video-audio/${sha256(mp4Bytes)}.wav`.
- Translate cache: `.narrative-cache/translate/${sha256(sourceText)}.json`.
- Narrate cache: `.narrative-cache/narrate/${stem}.json` (stems `explain-…` / `voice-…`).
- Music manifest: `<mediaRoot>/music/manifest.json` (`music-bed/stage.ts`).
- Music file IR field default: `music/library/${track.file}` (`music-bed/core.ts`).
- Voice palette: `<charactersDir>/../voices/narrator-palette.yaml` (`synth/stage.ts`).
- Staged IR output: `<repoRoot>/packages/assets/public/episodes/${basename}.ir.json` (CLI).
- Cache-key schemas: audio `sha256(text|voiceId|register??""|speedAlpha??1)`; alignment `sha256(audioBytes)`; translate `sha256(sourceText)`; explain `explain-sha256(source␀mode␀explainVersion)`; voice `voice-sha256(joinBeats(clean)␀rimeVersion)` (`␀` = U+0000).

## 8. Local glossary
- IR / IR′ — compiled episode intermediate representation; IR′ is the same IR after materialization enrichment.
- materialize — the effectful IR → IR′ transform run by `materialize()`.
- stage — a `MaterializeStage` with a `name` and `run(episode, ctx)`.
- substrate — the package's `CacheStore` + `MaterializeStage` contracts and the `runStages` sequencer.
- port — an injected interface (`TTSProvider`, `ASRProvider`, `AudioExtractor`, `CacheStore`, `TranslatorPort`, `CodeNarratorPort`, `MusicLibrary`).
- loadDeps vs processTimeline — effectful adapter wiring vs pure orchestration over injected deps, split per stage.
- align-or-cache / synth-or-cache — cache-first effectful cores (call provider only on a miss, persist result).
- beat — one didactic narration sentence bound to an inclusive 1-based line range.
- rimeDialect / cleanDialect — the two machine dialects a translation/narration produces (spoken-delivery vs clean text).
- drift / driftPct — measured-vs-estimated voice-duration delta recorded by align.
- moment — an episode unit (voice / hold / etc.) carried in the IR timelines.
- warm re-materialize — re-running with full caches present, expected to make 0 provider/ffmpeg calls.
- music bed — episode-level background music expressed as `enter`/`exit` audio events.

## 9. Unknowns / not visible from here
- The internal implementations and exact runtime behavior of imported adapters/services: `RimeTTS`, `SpeechmaticsASR`, `DialectTranslator`, `CodeNarrator`, `AudioCache`, `routeVoice`, `loadAllCharacters`, `@sa/music` functions — only their port shapes / call sites are visible.
- The actual values of `NARRATOR_PROMPT_VERSION` / `RIME_PROMPT_VERSION` and the content of `CompiledEpisodeSchema` / the IR's real schema version (fixtures use 6 and 8).
- `buildDebugSummary`'s behavior (imported from `@sa/episode-compiler`).
- Who consumes this package, and the `render.mjs` / `extract-ir.mjs` scripts referenced in CLI comments (not present here).
- Runtime presence of the `ffmpeg` binary and of `SA_MEDIA_ROOT` / `NEBIUS_API_KEY` / Speechmatics / Rime credentials.
- Whether the `narrate-code/stage.ts` music-bed comment is merely stale or reflects an alternate (compile-time) wiring path — not determinable from this package alone.
