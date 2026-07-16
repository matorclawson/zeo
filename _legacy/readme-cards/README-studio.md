# @sa/studio — Package Summary

## CARD
- Package: `@sa/studio` · Path: `packages/studio` (under `sovereignagents-platform/`)
- Kind: library
- Size: ~2,800 lines (estimate) / 31 source `.ts` files · Tests: yes (5 `.test.ts`) · Golden/snapshot fixtures: no
- Maturity (one word): mixed
- Purity: mixed — pure resolver/router/prosody/cache-key core vs. fs + ffmpeg + cache + CLI effectful modules
- Defines brand/content facts here? yes — character roles, registers, audio-mix constants
- Most load-bearing thing it provides: `CharacterDefinition` canon (schemas + loaders) that voice routing and the audio pipeline read through
- Top risks / smells:
  - `@sa/voice` is imported in code but absent from `package.json` dependencies (undeclared workspace dep).
  - `package.json` `exports` declares subpaths whose target files are not present among the provided files: `./schema`, `./translator`, `./components`, `./lint`, `./agents`.
  - `CharacterDefinitionSchema` declares optional `signatureSfx`/`leitmotif`, but `character/loader.ts` never populates them; `audio-pipeline/leitmotif-injector.ts` depends on them.

## 1. One line
A pure-ish TypeScript library for the "Sovereign Agents" episode pipeline that loads/validates character canon and voice config (Zod), routes text to a voice, applies prosody markup, runs a post-IR ffmpeg audio mix, and provides a content-hashed on-disk audio cache plus author CLIs.

## 2. What it is
`@sa/studio` is a workspace library that owns the data side of an animated-comic production pipeline. It reads per-character definition files (`bible.md`, `voice.yaml`, `relationships.yaml`) and a narrator "voice palette" from disk, validates them with Zod, and exposes typed objects (`CharacterDefinition`, `VoicePalette`, `ActionDefinition`) plus functions that route a speaker+register to a concrete voice config. It also contains an ffmpeg-driven post-synthesis audio mixer (holds, ducking, ambient bed, leitmotifs) and a disk cache keyed by a SHA-256 of the text+voice. Per its own `package.json` description it is a "Pure library … No Vite/React/Remotion" — meaning it carries no UI framework, not that it is effect-free. Package-specific terms: a *moment* is one unit of an episode; a *register* is a labeled speaking style (e.g. `urgent`); a *palette* maps registers to voice configs; an *action* is a pose/animation vocabulary entry.

## 3. Public surface — what it exposes / what it can do

Top-level barrel `src/index.ts` re-exports `character`, `voice`, `actions`, `audio-pipeline`, `preview` (NOT `cli`). `package.json` `exports` also offers subpaths (`./character`, `./voice`, `./actions`, `./actions/loader`, `./audio-pipeline`, `./preview`, `./cli`) plus several dangling ones (see §6).

Character canon (`@sa/studio/character`, `src/character/`):
- `loadCharacterDefinition(characterId: string, charactersDir?): Promise<CharacterDefinition>` — reads the four per-character files, validates, returns the composite (loader.ts).
- `loadAllCharacters(charactersDir?): Promise<Map<string, CharacterDefinition>>` — alphabetical map.
- `listCharacterIds(charactersDir?): string[]` — sync directory listing, skips `_`/`.` entries.
- `loadCharacterShared(charactersDir?): Promise<CharacterShared>` — reads `_shared/ensemble-rules.md` + `_shared/relationships.md`.
- `defaultCharactersDir(cwd?): string` — resolves `content/definitions/characters`.
- `writeBibleFrontmatter`, `writeVoiceConfig`, `readVoiceConfig` (serialize.ts) — atomic write-back (temp + rename).
- Schemas/types (schemas.ts): `CharacterDefinitionSchema`/`CharacterDefinition`, `CharacterBibleFrontmatterSchema`, `VoiceConfigSchema`/`VoiceConfig`, `RelationshipsSchema`, `CharacterStatusSchema`, `CharacterRoleSchema`, `VoiceVendorSchema`, `RelationshipClassSchema`, `SignatureSfxSchema`, `LeitmotifSchema`, `MomentSchema`/`Moment`, `AudioBlockSchema`/`AudioBlock`, `CharacterSharedSchema`.

Voice config (`@sa/studio/voice`, `src/voice/`):
- `routeVoice(input: RouteVoiceInput): RoutedVoice` — pure; narrator→palette, known character→character voice (with register tempo nudge) or its palette, unknown→throws (router.ts).
- `loadVoicePalette(filePath): Promise<VoicePalette>` — loads/validates narrator palette; warns on `TODO`-prefixed voiceIds (palette.ts).
- `resolveVoiceForRegister(palette, register): RimeVoiceConfig` — register lookup, falls back to `explainer` with a console warning (palette.ts).
- `applyProsodyMarkup(text: string, register: string): string` — rewrites `*emphasis*` per register (prosody.ts).
- `loadVoiceDirections(dir): Promise<Map<string, VoiceDirection>>` — globs `*.yaml`, returns a `VoiceDirection` map (character-definition.ts).
- Schemas/types: `VoiceDirectionSchema`/`VoiceDirection`, `VoicePaletteSchema`/`VoicePalette`, `RimeVoiceConfig`, `PROSODY_REGISTERS`/`ProsodyRegister`.

Action vocabulary (`@sa/studio/actions`, `src/actions/`):
- `ActionDefinitionSchema`/`ActionDefinition` — browser-safe Zod schema with XOR + length + monotonic refinements (definition.ts).
- `resolveActionFrame(args: ResolveActionArgs): ResolvedAction` — pure; picks frame variant for a loop or one-shot (resolver.ts).
- `resolveCursorAtTime(args: ResolveCursorArgs): ResolvedCursor` + `Cursor` type — pure timing-curve walker (cursor.ts).
- `resolveSceneState(args): ResolvedSceneState` — scene transition phase (scene-state.ts).
- `loadActionDefinitions(dir): Promise<Map<string, ActionDefinition>>` — Node-only YAML loader, exposed ONLY at `@sa/studio/actions/loader`, deliberately NOT in the actions barrel (loader.ts).

Post-IR audio mix (`@sa/studio/audio-pipeline`, `src/audio-pipeline/`):
- `buildEpisodeAudio(args: BuildEpisodeAudioArgs): Promise<BuildEpisodeAudioResult>` — 6-step orchestrator (concat+splice→duck→ambient→leitmotif→move) (mix-pipeline.ts).
- `spliceHolds(segments, holds, outDir): Promise<SplicedAudio>` — ffmpeg concat with inserted silence; shifts word timings (hold-splicer.ts).
- `applyDucking(config: DuckConfig): Promise<string>` — ffmpeg `asendcmd`+`volume` BGM ducking under speaking windows (ducking-mix.ts).
- `mixAmbientBed(config: MixAmbientBedConfig): Promise<string>` — low-volume looped room tone (ambient-bed.ts).
- `planLeitmotifCues(args): LeitmotifMixCue[]` — pure planning of per-character SFX/theme cues (leitmotif-injector.ts).
- Boundary types: `AudioTrack`, `TranslatedEpisode`, `ResolvedMixCue` (the latter two re-declared locally; see §6).

Preview/cache (`@sa/studio/preview`, `src/preview/`):
- `class AudioCache(cacheDir)` with `get/set/has/evict` — atomic temp+rename writes, `.mp3`-only eviction by min(atime,mtime) (audio-cache.ts).
- `computeAudioCacheKey(input: AudioCacheKeyInput): string` — `sha256(text|voiceId|register|speedAlpha)` hex (cache-key.ts).
- `synthOrCache(req): Promise<SynthOrCacheResult>` — cache-first façade over an injected `TTSProvider` (synth-or-cache.ts).
- `class MomentWatcher(filePath) extends EventEmitter` — emits `change`/`error`; format-tolerant for moment vs legacy slide/panel YAML (watcher.ts).

CLI (`@sa/studio/cli`, `src/cli/`):
- `cli/index.ts` barrel re-exports only `./list-characters`.
- `list-characters.ts` — `studio list characters`, prints id/role/status/voiceVersion table (executable `main()`).
- `generate-from-ir.ts` — `npx tsx … --ir=<path>`; reads compiled IR, synthesizes/caches every voice clip to `$SA_MEDIA_ROOT`, writes a JSON report (executable `main()`).
- `load-repo-env.ts` — `loadRepoEnv(): string`, walks up to the workspace root and loads `.env`.

## 4. Dependencies
Internal (workspace) packages it imports:
- `@sa/voice/core` — `type TTSProvider` (synth-or-cache.ts, cli/generate-from-ir.ts) and `type WordTiming` (hold-splicer.ts).
- `@sa/voice/adapters/tts-rime` — `RimeTTS`, dynamically imported in cli/generate-from-ir.ts.
- (Test only) `../../../voice/src/registries/voice-loader` — `loadVoiceRegistry` etc. (voice-loader.test.ts actually tests the `@sa/voice` package, not studio).
- `tsconfig.json` declares path aliases for `@sa/voice`, `@sa/core`, `@sa/assets`, `@sa/episode-ir`, `@sa/music`, but only `@sa/voice` is imported in observed code.
- NOTE: `@sa/voice` is NOT listed in `package.json` `dependencies` — undeclared.

Notable external packages:
- `zod` — all schemas/validation.
- `yaml` — `parse`/`stringify` across loaders and serialize.
- `chokidar` — file watching in preview/watcher.ts.
- Node built-ins: `node:fs`, `node:path`, `node:crypto`, `node:child_process`, `node:events`, `node:url`.
- `ffmpeg` — invoked as an external binary via `spawn` in every audio-pipeline module (not an npm dependency).

Declared-but-unused: `mime-types` (and `@types/mime-types`) — no import observed in any provided file.

## 5. Internal structure
- `src/index.ts` — top-level barrel (re-exports character/voice/actions/audio-pipeline/preview; omits cli).
- `src/character/` — `loader.ts` (disk read + validate), `schemas.ts` (Zod canon: bible frontmatter, voice, relationships, composite, moment projection, sfx/leitmotif), `serialize.ts` (atomic write-back), `index.ts`.
- `src/voice/` — `router.ts` (pure routing), `palette.ts` (palette loader + register resolution), `prosody.ts` (`*emphasis*` rewriting), `character-definition.ts` (`VoiceDirection` schema + loader), `index.ts`.
- `src/actions/` — `definition.ts` (browser-safe schema), `resolver.ts`, `cursor.ts`, `scene-state.ts` (pure timing math), `loader.ts` (Node-only, off-barrel), `index.ts`. Comment notes folder was renamed from `components/`.
- `src/audio-pipeline/` — `hold-splicer.ts`, `ducking-mix.ts`, `ambient-bed.ts`, `leitmotif-injector.ts`, `mix-pipeline.ts` (orchestrator), `index.ts`. All ffmpeg-driven except the pure leitmotif planner.
- `src/preview/` — `audio-cache.ts`, `cache-key.ts`, `synth-or-cache.ts`, `watcher.ts`, `index.ts` (library-only remnant; UI moved to `apps/preview`).
- `src/cli/` — `generate-from-ir.ts`, `list-characters.ts`, `load-repo-env.ts`, `index.ts`.
- `tests/unit/` — `cache-key-and-cache.test.ts`, `character-loader.test.ts`, `prosody-markup.test.ts`, `watcher.test.ts`, `voice-loader.test.ts` (cross-package). Config: `tests/tsconfig.json`, `vitest.config.ts`, `tsconfig.json`.

## 6. State & maturity
- Purity: mixed.
  - Filesystem: character/loader.ts (`fs.readFile`, `readdirSync`, `statSync`), character/serialize.ts (atomic writes), actions/loader.ts, voice/character-definition.ts, voice/palette.ts, preview/audio-cache.ts, preview/watcher.ts (+ chokidar), cli/* . Effects enter by imported-and-called `node:fs` directly (paths are parameters; the fs handle is not injected).
  - Child process: audio-pipeline/{ambient-bed,ducking-mix,hold-splicer,mix-pipeline}.ts `spawn("ffmpeg", …)`; mix-pipeline.ts also `await import("node:child_process")`. ffmpeg path is hardcoded, not injected.
  - Clock: `Date.now()` in synth-or-cache.ts, audio-cache.ts (`evict` cutoff), hold-splicer.ts (`episode-${Date.now()}.mp3`), cli; `new Date()` in cli. Not injectable.
  - Randomness: `randomBytes` (node:crypto) for temp filenames in serialize.ts, audio-cache.ts, ducking-mix.ts, hold-splicer.ts, mix-pipeline.ts. Not injectable.
  - Network: none directly; TTS is an injected `TTSProvider` port (synth-or-cache.ts) and a dynamically imported `RimeTTS` in cli.
  - Process/env/console: cli reads `process.argv`/`process.env`/`process.cwd()`/`process.exit`; load-repo-env.ts reads `.env`; `console.warn` in palette.ts.
  - Pure (no observed effects): actions/cursor.ts, actions/resolver.ts, actions/scene-state.ts, voice/router.ts, voice/prosody.ts, preview/cache-key.ts, audio-pipeline/leitmotif-injector.ts (clock/state are passed in as args).
- Determinism: no `Math.random` observed. Nondeterminism comes from `randomBytes` temp filenames and `Date.now()` output filenames in the audio pipeline (not overridable). Time-based resolvers take `nowSec`/`nowSec`-style args, so they are deterministic/injectable. cache-key tests assert determinism; prosody tests assert exact strings; no snapshot/golden files exist. Audio-pipeline outputs are not determinism-tested.
- Solid / production-looking: preview/cache-key.ts, preview/audio-cache.ts (atomicity + eviction, well tested), character/loader.ts (pointed errors, well tested), voice/prosody.ts (tested), preview/watcher.ts (tested).
- Stubbed / placeholder / WIP: audio-pipeline/index.ts states the whole pipeline is "deferred to week 2.5 in the project plan." voice/palette.ts has explicit `TODO`-voiceId acceptance-gate handling and Phase-3 "not complete" warnings. preview/synth-or-cache.ts notes a Phase-3 `register`→`promptMood` mapping placeholder.
- Dead / suspicious / duplicated:
  - `package.json` `exports` declares `./schema`, `./schema/*`, `./translator`, `./translator/*`, `./components`, `./components/*`, `./lint`, `./lint/*`, `./agents`, `./agents/*`, but no `src/schema`, `src/translator`, `src/components`, `src/lint`, or `src/agents` files are present here. (Cannot confirm whether they exist elsewhere in the package — not visible.)
  - Duplicated voice config: a second, different `VoiceConfigSchema` (local, modelId `enum ["arcana","mistv3","mistv2"]`) lives in voice/character-definition.ts, alongside the exported one in character/schemas.ts (modelId `z.string()`, vendor enum). Two `SignatureSfxSchema`/`LeitmotifSchema` shapes exist too (volume `0..2` in character/schemas.ts vs `0..1` + `name`/`description` in voice/character-definition.ts).
  - `CharacterDefinitionSchema` optional `signatureSfx`/`leitmotif` are never set by `loadCharacterDefinition`, yet `leitmotif-injector.ts` reads `char.signatureSfx`/`char.leitmotif` — so loader-produced characters would never trigger leitmotif cues.
  - `mix-pipeline.ts` re-declares `TranslatedEpisode`/`ResolvedMixCue` locally with a comment that they "used to live in deleted translator modules."
  - Doc inconsistency: audio-pipeline/index.ts calls ducking "sidechain-ducks," but ducking-mix.ts explicitly rejects `sidechaincompress` and uses a `volume` envelope instead.
  - cli/index.ts comment references a `bin/studio.mjs` dispatcher; no `bin` field or that file is present here.
  - voice-loader.test.ts imports from `../../../voice/src/...` and tests the `@sa/voice` package, not studio.
  - Untested modules: all of actions/*, all of audio-pipeline/*, voice/router.ts, voice/palette.ts, voice/character-definition.ts, character/serialize.ts, preview/synth-or-cache.ts, cli/* (cli excluded from coverage config).
- Notable TODO/FIXME/HACK comments:
  - voice/palette.ts: detects `voiceId.startsWith("TODO")` and warns `"Phase 3 is not complete until the audition runs."`
  - preview/watcher.ts: `// ── Parsing helpers — deliberately minimal, to be replaced in Phase 2 ───────` and an inline `// FIX: Explicitly narrow the type before stringifying to avoid no-base-to-string`.
  - cli/index.ts: lists subcommands "removed in v3 (do not restore without spec change)".

## 7. Hardcoded facts, versions & contracts

Brand/content facts:
- Character roles `CharacterRoleSchema` (character/schemas.ts): `agent-protagonist`, `teacher`, `foil`, `narrator`, `guest` — DEFINED HERE (comments map to Mator / Rod / Quackster).
- Character statuses `CharacterStatusSchema`: `canonical`, `draft`, `deprecated` — DEFINED HERE.
- Relationship classes `RelationshipClassSchema`: `teacher-student`, `peer`, `peer-foil` — DEFINED HERE.
- Registers `PROSODY_REGISTERS` (voice/prosody.ts): `explainer`, `urgent`, `reveal`, `warm-cta`, `deadpan`, `whisper` — DEFINED HERE.
- Register tempo multipliers `REGISTER_TEMPO_OVERRIDES` (voice/router.ts): `urgent 1.1`, `whisper 0.88`, `deadpan 0.95`, `reveal 0.95`, `explainer 1.0`, `warm-cta 1.0` (bounded `<= ±15%`) — DEFINED HERE.
- Voice vendors `VoiceVendorSchema`: `rime`, `elevenlabs`, `openai` — DEFINED HERE.
- modelId values (voice/character-definition.ts, voice/palette.ts): `arcana`, `mistv3`, `mistv2` — DEFINED HERE.
- Audio mix magic numbers — DEFINED HERE: ambient default `volume = 0.04` (ambient-bed.ts, "the Kurzgesagt trick"); ducking defaults `duckDb = -6`, `rampDownMs = 8`, `rampUpMs = 16`, ramp `steps = 4` (ducking-mix.ts); leitmotif `ABSENCE_RETRIGGER_MS = 5000`, `MAX_LEITMOTIF_MS = 3000` (leitmotif-injector.ts); silence source `anullsrc=r=44100:cl=stereo`, mp3 `-q:a 4` (silence `-q:a 9`) across audio-pipeline.
- `timingCurve` illustrative value `[0.10, 0.25, 0.75, 0.90, 1.00]` (cursor.ts comment).
- Character ids `mator`, `profrod`, `quackster` — appear in tests/comments; the actual canon data lives outside this package in `content/definitions/` — IMPORTED (external data).

User-facing copy/strings:
- No end-user UI copy in this package (library + CLI). Notable developer/CLI strings: build script echo `'@sa/studio: no build step (source-first pattern)'`; CLI usage `usage: generate-from-ir.ts --ir=<path-to-ir.json>`; palette warnings prefixed `[voice-palette]`. Otherwise None of note.

Versions:
- `pkg version 0.4.0` (package.json) — DEFINED HERE.
- `voiceVersion` (`z.number().int().positive()`) — per-character version FIELD on `VoiceConfigSchema` — DEFINED HERE (field; value lives in data).
- `voicePaletteVersion?` read from IR `meta` in cli/generate-from-ir.ts — IMPORTED (IR shape from `@sa/episode-*`).
- Validation error codes referenced in comments: `E220` (unknown-action), `E221` (incompatible-action) (actions/index.ts), `E305` (palette) (voice/index.ts) — DEFINED ELSEWHERE (compiler-owned).
- Comment-level project markers (`v3`, `v3.1.1`, `Phase 1/2/3`, `Module 1–6`, `week 2.5`, `MOMENT_FORMAT_SPEC v3`, `Q1.1`) — prose only, not code constants.
- No exported numeric `SCHEMA_VERSION` constant — None.

Path/filename contracts:
- Character layout (character/loader.ts): `content/definitions/characters/<id>/bible.md`, `…/voice.yaml`, `…/relationships.yaml`, `…/memory/*.jsonl` (referenced; schema said to live in absent `./memory.ts`), and `_shared/ensemble-rules.md`, `_shared/relationships.md`.
- Frontmatter contract: file must start `---\n` and close with `\n---\n` (loader.ts, serialize.ts, watcher.ts).
- Narrator palette (cli): `content/definitions/voices/narrator-palette.yaml`.
- Audio cache (audio-cache.ts / cli): dir `$SA_MEDIA_ROOT/.narrative-cache/audio`, file `${key}.mp3`.
- Audio output target (cli): `$SA_MEDIA_ROOT/<event.audioFile>`.
- Report file (cli): `<slug>.audio-report.json` (beside the IR).
- Temp file patterns (audio-pipeline): `silence-<hex>.mp3`, `concat-<hex>.txt`, `episode-<Date.now()>.mp3`, `duck-<hex>.cmd`, `ducked-<hex>.mp3`, `ambient-<hex>.mp3`, `leitmotif-<hex>.mp3`.
- Env: `.env` at repo (workspace) root; env var `SA_MEDIA_ROOT` required by the generate CLI.
- `endBehaviour` string contract (actions/definition.ts): `hold-last`, `return-to-default`, or `go-to:<actionId>`.

## 8. Local glossary
- Moment — one unit of an episode; carries an `audio` block and optional `character[]` (character/schemas.ts `MomentSchema`).
- Register — a labeled speaking style (e.g. `urgent`, `whisper`) that selects voice and prosody.
- Palette — a map from register to a Rime voice config; the only place registers resolve to voices (voice/palette.ts).
- Voice direction (`VoiceDirection`) — Phase-3 per-character voice config; renamed from "CharacterDefinition" to disambiguate (voice/character-definition.ts).
- Character definition (`CharacterDefinition`) — composite of bible frontmatter + body + voice + relationships + rootPath returned by the loader (character/schemas.ts).
- Action — a pose/animation vocabulary entry with frames + a timing curve; either a loop (`cyclePeriodSec`) or one-shot (`durationSec`), XOR-enforced (actions/definition.ts).
- Cursor — a `named`/`numeric`/`fractional` position into an action's timing curve (actions/cursor.ts).
- Timing curve — monotonically non-decreasing "ends-at" fractions per frame (`timingCurve`).
- Ducking — lowering BGM volume during speaking windows via an ffmpeg `volume` envelope (ducking-mix.ts).
- Ambient bed — a near-inaudible looped room-tone track mixed under everything (ambient-bed.ts).
- Hold — an author-specified silent gap inserted between segments; shifts later word timings (hold-splicer.ts).
- Leitmotif — a short per-character theme/SFX scheduled at first appearance/return (leitmotif-injector.ts).
- Routed voice (`RoutedVoice`) — the structural `{voiceId, modelId, speedAlpha, …}` produced by `routeVoice` (router.ts).
- IR / audioTimeline — the compiled intermediate representation the CLI consumes; its `audioTimeline` holds `kind:"voice"` events (cli/generate-from-ir.ts; shape owned externally).
- Slug — an episode identifier from `ir.meta.slug` used in output paths (cli).
- speedAlpha — per-voice tempo multiplier (`1.0` = spec'd speed).

## 9. Unknowns / not visible from here
- Which packages consume `@sa/studio` — not visible from inside this package.
- Concrete shapes of `@sa/voice/core` (`TTSProvider`, `WordTiming`) and `@sa/voice/adapters/tts-rime` (`RimeTTS`) — imported as types/values, defined elsewhere.
- Whether the `exports` targets `src/schema`, `src/translator`, `src/components`, `src/lint`, `src/agents` exist anywhere (e.g. elsewhere in the package not included here) — cannot confirm; absent from provided files.
- `src/character/memory.ts` (referenced by schemas.ts for `memory/*.jsonl`) — referenced but not present.
- `bin/studio.mjs` dispatcher (referenced by cli/index.ts) and any `bin` wiring — not present here; no `bin` field in package.json.
- The full `MOMENT_FORMAT_SPEC v3`, IR shape, and `@sa/episode-compiler`/`@sa/episode-ir`/`@sa/render-remotion`/`@sa/sa-agents` interfaces — referenced in comments, defined elsewhere.
- Actual canon content: `content/definitions/characters/*` and `content/definitions/voices/narrator-palette.yaml` live in the repo's `content/` tree, outside this package; their concrete values (voiceIds, palette registers, sfx/leitmotif files) are not visible here.
- Whether `tsconfig.json` path aliases `@sa/core`, `@sa/assets`, `@sa/episode-ir`, `@sa/music` are used anywhere — no imports observed in the provided source.
- `RIME_CASTING` (referenced in cache-key.ts comment) — external mapping, not visible.
- Exact line count — estimated, not measured.
