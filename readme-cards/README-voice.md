## CARD

- Package: `@sa/voice` · Path: `packages/voice` (within repo `sovereignagents-platform/`)
- Kind: library (also bundles run-directly CLIs and one-time generation scripts)
- Size: ~4,000 lines / 22 source files (`.ts`/`.tsx`/`.mjs`) · Tests: no (`test` script echoes `"@sa/voice: no tests"`) · Golden/snapshot fixtures: no
- Maturity (one word): mixed
- Purity: mixed — pure type/schema core (`core/interfaces.ts`, `core/manifest.ts`) vs. effectful adapters/services/CLI (network, filesystem, child-process, randomness, clock)
- Defines brand/content facts here? yes — voice casting + BGM/SFX/ambient asset registries; character/format IDs
- Most load-bearing thing it provides: TTS/ASR ports + provider adapters, plus the Zod `EpisodeManifest` schema
- Top risks / smells:
  1. `registries/voice-loader.ts` (the runtime voice registry) is not reachable through any `exports` path or barrel re-export.
  2. Imported-but-undeclared deps: `@sa/studio`, `@sa/core`, and `yaml` are imported but absent from `package.json`.
  3. `scripts/generate.mjs` dynamically imports `./generate.ts` which is not present in the package; `scripts/generate-ambient.mjs` `OUT_DIR` resolves to a path inside `src/`.

## 1. One line

`@sa/voice` is the audio/voice pipeline package: it defines TTS/ASR port interfaces and concrete provider adapters, the Zod `EpisodeManifest` schema, static BGM/SFX/ambient + voice-casting registries, Remotion audio-layer React components, audition/regression tooling, two Nebius-LLM text-transformation services, and CLIs/scripts that synthesize and align speech clips.

## 2. What it is

A TypeScript "source-first" package (no build step; `main`/`exports` point straight at `.ts`/`.tsx` files) that wraps everything needed to turn writer scripts into pre-baked audio for two runtimes named in comments — Remotion (video rendering) and PixiJS (interactive NPCs). It follows a "ports and adapters" shape: `core/interfaces.ts` declares `TTSProvider`/`ASRProvider` contracts and adapters in `adapters/` implement them against external services (Rime, ElevenLabs, Speechmatics, a local Whisper microservice, and a Deepgram stub). `core/manifest.ts` is the `EpisodeManifest` schema — the data contract describing audio nodes, an audio event timeline, and a stage/animation timeline. The `services/` directory holds two LLM clients that rewrite human voiceover scripts (`translator.ts`) and code (`code-narrator.ts`) into TTS-ready text. ("Rime Arcana" = a text-to-speech model that, per the code's comments, speaks every character literally and has no emotion/SSML markup.)

## 3. Public surface — what it exposes / what it can do

Exposed via `package.json` `exports`:

- `.` (`src/index.ts`) — re-exports registries `BGM_LIBRARY`, `SFX_LIBRARY`, `AMBIENT_LIBRARY`; types `BgmBundle`, `BgmTrackKey`, `SfxTrackKey`; and manifest types `AnimationTrack`, `StageTimeline`, `WordTiming`.
- `./core` (`src/core/interfaces.ts`) — port contracts: `TTSRequest`, `TTSProvider`, `ASRRequest`, `WordTiming`, `AudioManifest`, `ASRProvider`.
- `./core/manifest` (`src/core/manifest.ts`) — Zod schemas (`EpisodeManifestSchema`, `AudioTimelineSchema`, `StageTimelineSchema`, `AnimationTrackSchema`, `AudioNodeSchema`, `SfxNodeSchema`, `AudioEventSchema`, `AmbientMotionSchema`, …), their inferred types, and `parseEpisodeManifest(raw: unknown): EpisodeManifest`.
- `./registries` (`src/registries/index.ts`) — `BGM_LIBRARY`, `SFX_LIBRARY`, `AMBIENT_LIBRARY`, `RIME_CASTING`; types `BgmBundle`, `SfxTrackKey`, `RimeVoiceConfig`.
- `./hooks/*` (`src/hooks/useAudioSync.ts`) — `useAudioSync(manifest: AudioManifest): AudioSyncState` — the "master clock" hook deriving `totalFrames`/`currentWord`/`isSpeaking`/`audioProgress` from word timings.
- `./components/*` (`src/components/Soundscape.tsx`) — Remotion `<Audio>` layer components: `DynamicBGM`, `AmbientLayer`, `TypewriterSFX`, `PanelSFX`, `SfxTextLayer`, `VoiceOver`, and `DuckedBGM` (marked `@deprecated`). Volume/ducking via `computeDuckedVolume(...)` (multi-window `Math.min` ramp).
- `./adapters/*` — `RimeTTS`, `ElevenLabsTTS` (implement `TTSProvider`); `SpeechmaticsASR`, `LocalWhisperASR`, `DeepgramASR` (implement `ASRProvider`). `RimeTTS.generate()` enforces a `BRACKETED_PREFIX_REGEX` guard refusing text that starts with a `[...]` prefix.
- `./services/*` — `DialectTranslator` (`translate(humanScript): Promise<TranslatedScript>` → `{rimeDialect, cleanDialect}`); `CodeNarrator` (`narrate(req): Promise<NarratedCode>`, `optimizeForVoice(beats, source): Promise<NarratedCode>`); plus exported validators `validateBeats`, `validateVoiceBeats` and constants `NARRATOR_PROMPT_VERSION`, `RIME_PROMPT_VERSION`.

CLI entry points (run directly, not in `exports`):

- `src/cli/voice-audition.ts` — subcommands `voice-audition --character=<id>` and `voice-migrate prepare --character=<id> --to-version=<n> --voice-id=<v>`; synthesizes reference lines, computes a perceptual diff vs. the prior version, emits an HTML comparison page.
- `src/cli/generate-from-ir.ts` — `--ir=<path>`; generates every voice clip in an IR's `audioTimeline` via `RimeTTS`, idempotent/resumable, writes a `${slug}.audio-report.json`.
- `src/scripts/generate.mjs` — `--protocol=`/`--post=`/`--all`; arg validation + help, then dispatches to `./generate.ts` (absent here).
- `src/scripts/generate-ambient.mjs` — one-time ElevenLabs SFX-v2 generation of ambient loops.

Internal-only (no `exports` path): `audition/*`, `registries/rime-voices.ts` (re-exported through the `./registries` barrel), and `registries/voice-loader.ts` (NOT re-exported anywhere).

## 4. Dependencies

Internal (workspace) — none declared in `package.json`, all imported directly:
- `@sa/studio` (+ subpaths `/character`, `/voice`, `/preview`) — `VoiceConfig`, `VoiceConfigSchema`, `loadCharacterDefinition`/`loadAllCharacters`/`defaultCharactersDir`/`CharacterDefinition`, `loadVoicePalette`/`routeVoice`/`RoutedVoice`, `AudioCache`/`computeAudioCacheKey`/`synthOrCache`. Used by `audition/*`, `registries/voice-loader.ts`, `cli/*`.
- `@sa/core` — `SpeakingWindow`, `BackgroundVariant`. Used by `components/Soundscape.tsx`.
- `@sa/voice/core` — self-import by package name in `cli/generate-from-ir.ts` (`TTSProvider`).

Notable external:
- `zod` ^3 (declared) — schemas in `core/manifest.ts`.
- `@speechmatics/batch-client` ^5.1.0 (declared) — `BatchClient` in `adapters/asr-speechmatics.ts`.
- `remotion` ^4 (peer) — `Audio`/`interpolate`/`staticFile`/`useCurrentFrame`/`useVideoConfig` in `Soundscape.tsx`, `useAudioSync.ts`.
- `react` ^19 (peer) — `Soundscape.tsx`.
- `yaml` — imported (`parse`/`stringify`) by `voice-loader.ts` and `cli/voice-audition.ts` but NOT declared in `package.json`.
- External processes (not npm deps): `ffmpeg`/`ffprobe` spawned by `audition/perceptual-diff.ts`.

Declared-but-unused: none among `dependencies` (`zod`, `@speechmatics/batch-client` both used). `tsconfig.json` maps a path alias `@sa/music`/`@sa/music/*`, but no source file imports `@sa/music`.

(Which packages consume `@sa/voice` is not visible from here — see §9.)

## 5. Internal structure

- `src/core/` — `interfaces.ts` (TTS/ASR ports), `manifest.ts` (Zod `EpisodeManifest` schema + types).
- `src/adapters/` — five provider adapters (`tts-rime.ts`, `tts-elevenlabs.ts`, `asr-speechmatics.ts`, `asr-local-whisper.ts`, `asr-deepgram.ts`).
- `src/components/Soundscape.tsx` — Remotion audio-layer React components + ducking math.
- `src/hooks/useAudioSync.ts` — frame-sync hook over an `AudioManifest`.
- `src/registries/` — `index.ts` (asset libraries), `rime-voices.ts` (`RIME_CASTING`), `voice-loader.ts` (loads per-character `voice.yaml`).
- `src/services/` — `translator.ts` (`DialectTranslator`), `code-narrator.ts` (`CodeNarrator`, two-pass).
- `src/audition/` — `synth-references.ts`, `perceptual-diff.ts`, `comparison-page.ts` (voice regression/audition harness).
- `src/cli/` — `voice-audition.ts`, `generate-from-ir.ts`.
- `src/scripts/` — `generate.mjs`, `generate-ambient.mjs`.

## 6. State & maturity

- Purity: mixed.
  - Pure: `core/interfaces.ts` (types only), `core/manifest.ts` (Zod schemas/types), `registries/rime-voices.ts` and `registries/index.ts` (static maps), `Soundscape.tsx`'s `computeDuckedVolume` (math).
  - Network (effect, entered by direct `fetch`/SDK calls): `adapters/tts-rime.ts`, `adapters/tts-elevenlabs.ts`, `adapters/asr-local-whisper.ts`, `adapters/asr-speechmatics.ts`, `services/translator.ts`, `services/code-narrator.ts`, `scripts/generate-ambient.mjs`.
  - Filesystem: `audition/*`, `cli/*`, `registries/voice-loader.ts` (`fs` read/write).
  - Child-process: `audition/perceptual-diff.ts` (`spawn` of `ffmpeg`/`ffprobe`).
  - Process/env: every adapter/service reads keys from `process.env`; CLIs read `process.argv`/`process.exit`.
  - Effects enter BOTH ways: high-level functions inject ports (`synthesizeReferenceLines({tts})`, `processSingleVoiceEvent({tts, cache})` take a `TTSProvider`/`AudioCache`), while adapters/services/CLIs import and call `fetch`/`fs`/`spawn` directly.
- Determinism: `Math.random` not used. Nondeterminism from `crypto.randomBytes` (nonces in `translator.ts`/`code-narrator.ts`; temp filenames in `synth-references.ts`), `Date.now`/`new Date` (timestamps/wall-time in `cli/generate-from-ir.ts`), and pervasive network. None of the env-keyed adapter constructors are injectable (they read env and build clients internally). No golden/snapshot/determinism tests observed.
- Solid / production-looking: `RimeTTS`, `ElevenLabsTTS`, `SpeechmaticsASR`, `LocalWhisperASR`, `core/manifest.ts`, both `services/*` (full strict-JSON schemas + throwing post-hoc validators), `cli/generate-from-ir.ts`, `Soundscape.tsx`.
- Stubbed / placeholder / WIP: `adapters/asr-deepgram.ts` — `align()` always `Promise.reject(new Error("DeepgramASR: not yet implemented…"))`. `BGM_LIBRARY.ambient_data.stems` is commented-out placeholder (`registries/index.ts`).
- Dead / suspicious / duplicated:
  - `registries/voice-loader.ts` exists but is not exposed by any `exports` path or barrel — unreachable through the public surface.
  - `DuckedBGM` in `Soundscape.tsx` is `@deprecated` ("Remove once all callers are updated").
  - `cli/generate-from-ir.ts` header comment says `packages/audio/src/cli/generate-from-ir.ts` (stale "audio" path, package is `voice`).
  - `scripts/generate.mjs` imports `./generate.ts` (absent here) and `processSfxText()` is referenced in `registries/index.ts` comments but not present.
  - `scripts/generate-ambient.mjs` `OUT_DIR = path.resolve(__dirname, "../packages/assets/public/voice/ambient")` resolves to `…/packages/voice/src/packages/assets/public/voice/ambient` (inside `src/`), inconsistent with the documented asset root `packages/assets/public/`; its request body also omits a `loop` field though the comment says `loop=true`.
- Notable TODO/FIXME/HACK comments: none literally tagged `TODO`/`FIXME`/`HACK`. Long historical/"PREVIOUS BUG"/"SPEC DIVERGENCES" notes appear in `adapters/tts-rime.ts`, `components/Soundscape.tsx`, and `registries/voice-loader.ts` ("v3.1.1 — fix for the diagnostics bug").

## 7. Hardcoded facts, versions & contracts

- Brand/content facts (DEFINED HERE unless noted):
  - Character IDs / casting (`registries/rime-voices.ts`): `mator`→speaker `orion`/`arcana`/α1.0, `profrod`→`walnut`/`arcana`/0.95, `quackster`→`astra`/`arcana`/1.15, `narrator`→`sirius`/`arcana`/1.0.
  - Video HUD format IDs: `tool-of-the-day`→`cove`/`mistv2`/1.1, `feature-update`→`cove`/`mistv3`/1.05, `community-digest`→`cove`/`mistv3`/1.0, `article-spotlight`→`cove`/`mistv3`/1.0, `quick-tip`→`marina`/`mistv2`/1.15.
  - BGM keys (`registries/index.ts`): `ambient_data`, `retro_curious`, `tense_investigation`.
  - SFX keys: `data_blip`, `explosion`, `typewriter`, `pop`.
  - Ambient/biome keys: `lab`, `office`, `server-room`, `outdoor`, `marketplace`, `factory`, `garden`, `void` (= `null`, "deliberate silence").
  - Asset filenames (relative to `packages/assets/public/`): e.g. `audio/bgm/ambient-data-flow.mp3`, `audio/sfx/blip.mp3`, `audio/sfx/typewriter-loop.mp3`, `audio/ambient/lab-hum-loop.mp3`, `audio/ambient/city-park-loop.mp3`, `audio/ambient/marketplace-bustle-loop.mp3`, etc.
  - Audio "magic numbers" (`Soundscape.tsx`): `DUCK_RAMP_F = 8`, `RECOVER_RAMP_F = 16`; default volumes `AmbientLayer` 0.08, `DynamicBGM` full 0.28 / ducked 0.04 (rhythm ×0.7, texture ×0.5×melody), `TypewriterSFX` 0.35, `PanelSFX` 0.8, `SfxTextLayer` 0.9, `VoiceOver` 1.0, `DuckedBGM` 0.3/0.05.
  - `AmbientMotion.frequency` examples: `0.3` (slow sway) … `1.8` (flicker) (`core/manifest.ts`).
  - HTML page styling hex (`audition/comparison-page.ts`): `#1a1a1a`, `#ddd`, `#666`, `#888`, `#b84a3f`; font stack `-apple-system, system-ui`.
  - `speedAlphaOverride` acceptable range "roughly 0.85 – 1.15" (`core/interfaces.ts`).
  - Brand domain `sovereignagents.co` appears in `services/translator.ts` prompt examples (illustrative, not config). "Kurzgesagt" cited as the target style in service prompts.
- User-facing copy/strings: mostly CLI/diagnostic output (`generate.mjs` help banner `🎙️  Sovereign Agents — Audio Generation Pipeline`, "Did you mean…" suggestions via a `levenshtein` impl) and large literal LLM system prompts in `services/translator.ts` and `services/code-narrator.ts`. No end-user UI copy beyond the audition HTML page labels.
- Versions (DEFINED HERE unless noted):
  - `package.json` version `0.0.0`.
  - `NARRATOR_PROMPT_VERSION = "v1"`, `RIME_PROMPT_VERSION = "v1"` (`code-narrator.ts`).
  - `AudioNodeSchema.voiceVersion` default `1`; `voiceVersion` integer positive (`core/manifest.ts`).
  - `voice-loader.ts` header "v3.1.1"; `registries/index.ts` comment "v3 — format voices".
  - LLM models: `NARRATOR_MODEL`/`NARRATOR_RIME_MODEL`/`TRANSLATOR_MODEL` = `"Qwen/Qwen3-30B-A3B-Instruct-2507"` (temperature `0.1`).
  - TTS/ASR model identifiers: ElevenLabs `model_id` `"eleven_turbo_v2_5"` (TTS) and `"eleven_text_to_sound_v2"` (SFX); Rime models `"arcana" | "mistv3" | "mistv2"`; Speechmatics `operating_point: "enhanced"`, format `"json-v2"`, `appId: "sovereign-agents"`.
  - Char caps: `BEAT_MAX_CHARS = 240`, `RIME_BEAT_MAX_CHARS = 280` (`code-narrator.ts`).
- Path/filename contracts (cross-package):
  - Per-character voice config: `content/definitions/characters/<id>/voice.yaml` (`voice-loader.ts`, `voice-audition.ts`).
  - References cache: `content/definitions/characters/<id>/voice-references/v<voiceVersion>/<line.id>.mp3` and a snapshotted `…/v<n>/voice.yaml` (`synth-references.ts`, `voice-audition.ts`).
  - Comparison pages: `compare-v<from>-v<to>.html`, `migrate-v<from>-to-v<to>.html`.
  - IR-driven output: `$SA_MEDIA_ROOT/<audioFile>`; audio cache `$SA_MEDIA_ROOT/.narrative-cache/audio`; report `${slug}.audio-report.json` (`generate-from-ir.ts`).
  - Narrator palette: `<dirname(charactersDir)>/voices/narrator-palette.yaml` (`generate-from-ir.ts`).
  - Content-collections: `<repoRoot>/.content-collections/generated/index.js` (`generate.mjs`).
  - Manifest node keys: `slide{n}-p{i}-d{j}` (dialogue), `slide{n}-p{i}-sfxText` (`core/manifest.ts`).
  - Service endpoints: Rime `https://users-east.rime.ai/v1/rime-tts`; ElevenLabs `https://api.elevenlabs.io/v1/...`; Nebius `https://api.tokenfactory.nebius.com/v1/chat/completions`; local Whisper `http://localhost:8000/align` (`/health`).
  - Env vars consumed: `RIME_API_KEY`, `ELEVENLABS_API_KEY`, `SPEECHMATICS_API_KEY`, `NEBIUS_API_KEY`, `SA_MEDIA_ROOT`; `USE_SPEECHMATICS` referenced in comments.

## 8. Local glossary

- Port / adapter: a `TTSProvider`/`ASRProvider` interface (`core/interfaces.ts`) vs. a concrete impl in `adapters/`.
- `EpisodeManifest`: the Zod-validated data object describing a scene's audio nodes, audio-event timeline, and stage/animation timeline (`core/manifest.ts`).
- `rimeDialect` / `cleanDialect`: the two outputs of `DialectTranslator` — TTS-ready text (prosody punctuation, `spell(...)`) vs. clean subtitle/alignment text.
- Beat (`CodeBeat`): `{ text, lines:[from,to] }` — one spoken didactic sentence bound to a 1-based source-line range (`code-narrator.ts`).
- Register: a named speaking style key with an optional `speedAlpha` override, looked up per voice (`voice-loader.ts`; default `"explainer"` in `generate-from-ir.ts`).
- `speedAlpha`: Rime tempo multiplier (>1 faster, <1 slower); explicitly "tempo only, not emotion".
- Ducking / SpeakingWindow: lowering BGM volume during voice; `computeDuckedVolume` takes `SpeakingWindow[]` and returns the per-frame `Math.min` ramp (`Soundscape.tsx`).
- Audition / perceptual diff: synthesize reference lines, compare two versions via a 3-tier heuristic (bytes → duration ratio → spectral centroid) to flag voice drift.
- "Source-first pattern": no build output; `exports` resolve to raw `.ts`/`.tsx` (`package.json` `build` is an echo).

## 9. Unknowns / not visible from here

- Which packages consume `@sa/voice`, and how the `./hooks`/`./components`/`./adapters`/`./services` entry points are wired into the Remotion/PixiJS runtimes (both named only in comments).
- Shapes of imported workspace packages `@sa/studio` (+ `/character`, `/voice`, `/preview`) and `@sa/core` — e.g. `VoiceConfig`, `CharacterDefinition`, `AudioCache`, `routeVoice`, `loadVoicePalette`, `SpeakingWindow`, `BackgroundVariant`.
- `scripts/generate.ts` (dynamically imported by `generate.mjs`, providing `generateForProtocol`/`generateForPost`/`generateAll`) and `processSfxText()` are referenced but not present in the provided files.
- The `services/audio-ml/` FastAPI microservice backing `LocalWhisperASR`, and the `Makefile` targets referenced (`make audio-worker`, `make audio-generate`, `make ambient-generate`, `make sfx-generate`, `make link-media`, `make content-gen`) — outside this package.
- The actual asset files under `packages/assets/public/` and the per-character `voice.yaml` / `narrator-palette.yaml` files — referenced but not in this package.
- Whether `@sa/music` (mapped in `tsconfig.json`) is intended for future use; no import exists today.
- Runtime behavior/correctness of the suspected path issues (`generate-ambient.mjs` `OUT_DIR`, the missing `loop` field) was inferred from the literals, not executed.
