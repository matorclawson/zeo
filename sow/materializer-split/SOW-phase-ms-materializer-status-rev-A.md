# SOW — Phase MS (Materializer Split) · Implementation Status & Handoff (Rev A)

**Status:** 🟢 IN FLIGHT — the stage-move phase (MS-07) is most of the way done; the
audio-timing chain is fully ported and live-green. This document is a **status +
handoff** so any Claude with zero prior context can resume safely.

**What this supersedes / pairs with:** This is the **as-built** record. It pairs
with three older *planning* drafts you may also have in hand — "Phase R Rev 1",
"Phase R Rev 2", and the "Rev 3 reconciliation" + the RT dual-renderer SOW. **Those
are plans; this is what actually got built, and the two diverge in load-bearing
ways (see §2).** Where this document and an older draft disagree, **this document
(and, above it, the live tree) wins.** Re-grep before trusting any claim.

**Governing doctrine (unchanged, still in force):**
- Grep-first / file-set-first / ask-when-in-doubt.
- Never guess at source — request an exact dump (give the operator the precise
  `bash … > /tmp/x.txt` to paste back) before cutting.
- The sandbox lint/types/IR must **faithfully mirror reality** or fakes flatter
  the code. Prove red→green in the sandbox. The operator creates nothing by hand.
- Deliverables are **idempotent `.tar.gz` installers** (§6). The operator applies,
  runs `verify.sh`, then `make verify-full`.
- **Stay laser-focused on Phase MS.** Do not fix unrelated failing tests in other
  packages (§9). Do not claim the cross-repo gate is green when the log shows
  `make: *** Error 2`.

---

## 0. TL;DR — where we are right now

`@sa/episode-compiler` is being split into a pure compiler + an effectful
`@sa/episode-materializer`. The materializer is being built **stage by stage** as
small tarballs; each stage move lands independently green before the next.

**Done & live-green (verified on the operator's machine):**

| Stage (old filename) | Materializer module | Cuts | Status |
|---|---|---|---|
| synth (`05.6`) | `src/synth/` | MS-07a/b/c | ✅ green (prior session) |
| align (`05.7`) | `src/align/` | MS-07d/e/f | ✅ green |
| extract-video-audio (`05.65`) | `src/extract/` | MS-07g/h | ✅ green |
| retime (`05.8`) | `src/retime/` | MS-07i (+ 07i-fix) | ✅ green |
| music-bed (`05.9`) | `src/music-bed/` | MS-07j, MS-07k (+ 07k-fix) | ✅ green |

That is the **entire audio-timing chain** (synth → align → extract → retime →
music-bed), all real-green.

**Not yet done (the rest of MS):** `translate` (05.5), `resolve-overlays`
(gated on T6), then the **MS-08 flip** (point the compiler at the materializer,
retire the inline stages), **MS-09** (physically move stages + migrate
`apps/preview` + enforce the boundary), and optionally **MS-10** (immutable
hand-off). `narrate` (05.4) and `resolve-code-blocks` are a *parallel program's*
hot zone — save for last (§10). `emit-actions-json` (07) is **disputed scope**
(§10, §11) — resolve before touching.

**The single most important things a resumer must internalize:** the as-built
architecture is **not** the Rev 2/3 registry plan (§2, §3); the live
`SCHEMA_VERSION` must be re-grepped and is **probably 5** (§4 — an earlier note
claimed 7 with no real basis; corrected here); and the recurring failure mode is
**test fixtures that satisfy the loose sandbox IR but not the real strict IR** (§8).

---

## 1. The unifying model (why this is safe)

An episode flows through one pipeline:

```
 source.md ──compile()──► IR ──materialize()──► IR′ ──► renderers (Remotion today)
            (pure, compiler)   (effectful, THIS work)
```

`compile()` (pure: source → `CompiledEpisode` IR + diagnostics) and the
materializer (effectful: IR → enriched IR′ with synthesized voice, ASR
word-timings, extracted/transcribed video audio, retimed timelines, a music bed)
are two programs wearing one package today. Phase MS extracts the second into
`@sa/episode-materializer`.

**The IR is the contract and it does not change.** No `SCHEMA_VERSION` bump, no
field changes in `@sa/episode-ir`. That immutability is the whole safety case:
the compiler half stays behaviour-preserving against a byte-identical fixture,
and the materializer half preserves every content-addressed **cache key** so warm
re-materializes stay free. (Cache-key preservation becomes load-bearing at the
MS-08 flip, not during the per-stage moves — see §10.)

---

## 2. ⚠️ How the AS-BUILT implementation diverges from the Rev 1/2/3 plans

This is the section a new Claude most needs, because the older drafts describe an
architecture that **was deliberately not built**. The substrate source says so in
a header comment: *"Reality being mirrored (NOT the Rev 2 registry/topo-sort
sketch)."* The implementation mirrors the **actual** current `05-materialize.ts`
(sequential, in-place mutation, fixed order) rather than the aspirational
data-driven registry. Concretely:

| The Rev 1/2/3 plan proposed | What was ACTUALLY built |
|---|---|
| `MaterializeStage { name, dependsOn, run(ep, ctx): Promise<{episode, report}> }` | `MaterializeStage<TStats> { name; run(ep, ctx): Promise<TStats> }` — **mutates IR in place, returns stats directly**; no `dependsOn`, no `{episode, report}` wrapper |
| `runMaterialization(eps, stages, ctx, {skip})` with **`topoSort`** | `runStages(stages, …)` — **fixed array order**, sequential `await`; ordering is the composer's job, no topo-sort. `skip` = compose a shorter list / stage no-ops internally |
| `MaterializeContext { mediaRoot, cache, ports: MaterializerPorts, allowPlaceholders, log }` | `MaterializeCtx { now?, allowPlaceholders?, cache?, charactersDir?, mediaRoot?, tts?, asr? }` — **flat optional fields**, no `ports` bundle, no `log` |
| One `MaterializerPorts` bundle (`translator, tts, asr, videoAudio, music, voiceRouter, characters, screenshot`) injected via ctx | Ports injected **per-stage, à la carte**: synth/align read `ctx.tts`/`ctx.asr`; extract ships its own `createFfmpegExtractor()`; music-bed takes an injected `MusicLibrary` via a **`createMusicBedStage(library)` factory** (not a ctx field) |
| `src/runtime/` (stage, runner, cache-store, ports, util) + `src/adapters/` + flat `src/stages/` + `src/registry.ts` | `src/substrate/` (stage, cache-store, ports, index) + **per-stage module directories** `src/{synth,align,extract,retime,music-bed}/` each holding its own `cache-key` / `process-event` / `stage` / `index` files. **No `src/adapters/`, no `src/registry.ts`, no `src/runtime/`.** |
| `CacheStore { getJson, setJson, getBytes, setBytes, pathFor }` (namespaced) | `CacheStore<V=Buffer> { has; get→V\|null; set }` — the get/set/has triple generalized from `@sa/studio`'s `AudioCache`. Per-stage JSON file caches are built in each stage's `loadDeps` (e.g. `createAlignmentFileCache`) |
| `StageReport { stage, skipped, wallMs, stats, warnings }` | `StageReport { name, stats, wallMs }` + `RunStagesResult { episode, stages, totalWallMs }` (exists in substrate, lighter than planned) |
| Tarball codes `MS-01…MS-10` / `R-0a…R-6` | Tarball codes **`phase-ms-NN…`**; the stage-move phase is **`phase-ms-07a … 07k`** (finer-grained than the plan's one-cut-per-stage) |
| `SCHEMA_VERSION` = 2 (Rev 2) / 5 (Rev 3) | **Unverified here — re-grep.** Rev 3's *direct file read* says **5** (and ships a `minimal-ir.json` at 5); an earlier MS working note claimed 7 but that was unfounded (§4). The materializer never asserts it, so it does not gate stage moves. |

**Why the divergence is correct, not a mistake:** the substrate was built to mirror
the *real* `05-materialize.ts` (sequential, in-place mutate, stats-return), so the
eventual flip (MS-08) is a faithful behaviour-preserving swap, not a re-architecture.
The "reality wins over the plan" doctrine was applied to the architecture itself.
A resumer should **build new stages to the as-built `MaterializeStage<TStats>`
contract**, not the Rev 2 registry contract.

---

## 3. The as-built architecture (ground truth)

### 3.1 Package & module layout (live)

```
packages/episode-materializer/
  src/
    index.ts            materialize() skeleton (identity pass-through) + re-exports
                        every stage module's barrel (export * from "./synth", etc.)
    substrate/
      stage.ts          MaterializeCtx, MaterializeStage<TStats>, StageReport,
                        RunStagesResult, runStages (sequential)
      cache-store.ts    CacheStore<V=Buffer> { has, get, set }
      ports.ts          re-exports TTS/ASR types from @sa/voice/core
      index.ts          barrel: CacheStore, MaterializeCtx/Stage, runStages, ports
    synth/    { cache-key, synth-or-cache, process-event, stage, index }
    align/    { cache-key, align-or-cache, process-event, json-cache, stage, index }
    extract/  { extractor(port), process-event, ffmpeg-extractor(real adapter), stage, index }
    retime/   { stage (pure transform + RetimeEpisode/RetimeMoment narrow types), index }
    music-bed/{ ports(MusicLibrary), core(runMusicBed), stage(createMusicBedStage), index }
  tests/      one *.test.ts per stage slice
  package.json  deps: @sa/episode-ir, @sa/voice, @sa/studio   (NB: NOT @sa/music)
  tsconfig.json paths: @sa/episode-ir, @sa/voice/core, @sa/studio/character, @sa/studio/voice
```

### 3.2 The contracts (verbatim shapes)

```ts
// substrate/stage.ts
export interface MaterializeCtx {
  now?: string;                // deterministic wall-clock stamp
  allowPlaceholders?: boolean; // false = hard error on missing media; true = warn+continue
  cache?: CacheStore;          // AudioCache satisfies this structurally
  charactersDir?: string;
  mediaRoot?: string;          // SA_MEDIA_ROOT; manifest/media paths derive from this
  tts?: TTSProvider;           // synth reads this
  asr?: ASRProvider;           // align reads this
}
export interface MaterializeStage<TStats = unknown> {
  readonly name: string;                                   // e.g. "05.7-align"
  run(episode: CompiledEpisode, ctx: MaterializeCtx): Promise<TStats>;  // mutates in place
}

// substrate/cache-store.ts
export interface CacheStore<V = Buffer> {
  has(key: string): Promise<boolean>;
  get(key: string): Promise<V | null>;
  set(key: string, value: V): Promise<void>;
}
```

Ports re-exported from `@sa/voice/core` (zero-dependency interfaces): `TTSProvider`
`{ name; generate(TTSRequest): Promise<Buffer> }`, `ASRProvider` `{ name;
align(ASRRequest{audioBuffer, expectedText}): Promise<AudioManifest{durationSec,
wordTimings:{word,startSec,endSec}[]}> }`. Concrete adapters live in
`@sa/voice/adapters/*` (tts-rime, tts-elevenlabs, asr-speechmatics,
asr-local-whisper, asr-deepgram) — the **caller** wires them into `ctx.tts`/`ctx.asr`;
the materializer stages never import them.

### 3.3 Per-stage dependency-injection pattern (the rhythm)

Each effectful stage follows: a **port** (interface) + a **process-event** core
(pure-ish, takes injected deps) + a **stage** wrapper (`MaterializeStage`) whose
`loadDeps(ctx)` builds the real deps from `ctx`. Tests exercise the core with a
**fake** port; the stage test asserts `.name` and light wiring. Examples:

- **synth** reads `ctx.tts` + `ctx.cache`; `computeAudioCacheKey`-shared with
  `@sa/studio` `AudioCache` so studio + batch stay one warm cache.
- **align** reads `ctx.asr`; builds a JSON file-cache under
  `<mediaRoot>/.narrative-cache/align/<sha256(audioBytes)>.json`; resolves
  video-WAVs at `<mediaRoot>/.narrative-cache/video-audio/<sha256(clip)>.wav`.
- **extract** ships `createFfmpegExtractor()` (real `execFile ffmpeg -y -i <mp4>
  -vn -ac 1 -ar 16000 <wav>`) behind an `AudioExtractor` port; cache under
  `.narrative-cache/video-audio/`.
- **retime** is **pure** (no ports). It rechains moment timings from measured
  voice durations and patches both timelines + `meta.totalDurationMs`. Its public
  fn `retimeEpisode` takes a **narrow `RetimeEpisode` slice** (see §8) so tests
  need no heavy fixtures.
- **music-bed** is effectful (fs + env + a music library) but takes the library
  as an **injected port** via `createMusicBedStage(library, options?)` — the
  materializer carries **no `@sa/music` dependency**. `@sa/music`'s exports already
  match the `MusicLibrary` shape, so the orchestrator hands the module in at flip
  time. Manifest path resolves from `ctx.mediaRoot`.

---

## 4. IR ground truth (re-confirmed this session against the live dump)

`@sa/episode-ir/src/schema.ts` is strict (`.strict()` everywhere). Key facts:

- **`SCHEMA_VERSION` — re-grep before trusting; probably `5`.** The honest state:
  Rev 3's *direct read* of `episode-ir/src/constants.ts` reports `export const
  SCHEMA_VERSION = 5;` and ships a `minimal-ir.json` at `5` that it says
  `CompiledEpisodeSchema.parse` accepts. An earlier MS working note asserted `7`,
  but that claim does **not** hold up: the sandbox fake IR types `schemaVersion`
  as `number` (not a `z.literal`), so it never tested any specific value, and the
  MS fixtures that set it use `6` via casts/narrow slices that bypass the field
  entirely. So MS has produced **no real evidence** for any particular value — the
  direct read (5) is the best evidence on hand. **VERIFY** with `grep
  SCHEMA_VERSION packages/episode-ir/src/constants.ts`. This does **not** block
  stage moves: the materializer never asserts `schemaVersion` (narrow slices and
  `as unknown as CompiledEpisode` casts avoid it), so whatever the value is, the
  ported stages are robust to it.
- `CHARACTER_IDS = ["mator","profrod","quackster","rod"]`.
- **`AudioEvent`** = discriminated union on `kind`: `voice | music | sfx | ambient
  | sfxTextAudio | hold`. Required fields per member (the ones fixtures must carry):
  - `voice`: kind, momentId, startMs, endMs, durationMs, type("speech"|"voiceOnly"),
    speaker, register, text, audioFile, wordTimings[], voiceVersion (+ optional
    audioSource, debug:VoiceEventDebug)
  - `music`: kind, momentId, startMs, action(MusicAction enum incl "enter"/"exit"),
    rampMs, fromVolume(0–1), toVolume(0–1) (+ optional track, file, credit, fromTrack)
  - `sfx`: kind, momentId, startMs, name, audioFile, durationMs, loop (+ loopUntilMs?)
  - `ambient`: kind, momentId, startMs, scene(ResolvedScene **enum-string** e.g.
    "lab"/"void"), audioFile(nullable), endMs, volume(0–1), loop(literal true)
  - `sfxTextAudio`: kind, momentId, startMs, text, audioFile, durationMs
  - `hold`: kind, momentId, startMs, endMs, durationMs
- **`StageEvent`** = discriminated union (16 members): codeBlockVisual, overlayVisual,
  environment, camera, state, characterEntrance, characterExit, characterVariant,
  characterAction, characterPosition, frameCaption, locationCaption, overlayText,
  sfxTextVisual, splitScreen, bubble. Fields fixtures commonly need:
  - `camera`: move(CameraMove enum: static/push-in/pull-back/pan-left/pan-right/hold),
    durationMs, spannedMomentIds[]
  - `bubble`: style(BubbleStyle: speech/thought/shout/whisper/caption/narrator),
    speaker, text, endMs (+ tailTarget?)
  - `frameCaption`/`locationCaption`: text(nullable), endMs
  - `characterAction`: characterId, action(ActionName: idle/speaking/rope-jumping),
    endMs?
  - `overlayText`: text, endMs
- **`CompiledMoment`** (HEAVY): id, act, index, startMs, endMs, durationMs,
  **sourceLine**, audio(ResolvedAudio), visual(ResolvedVisual), characters
  (ResolvedCharacter[]), furniture[], gridMode?, music?, sfx[], captions, effects,
  bubbleStyle, notes?. `audio` = `speech|voiceOnly|hold`, all with `durationMs`.
- **`EpisodeMeta`** (HEAVY): id, slug, title, description, pillar(PillarSchema:
  architecture/operator-diary/stack-tools/business-case/community/metrics),
  characters[], fps, totalDurationMs, sourcePath, sourceHash, generatedAt,
  compilerVersion, voicePaletteVersion, mood?(MusicMood enum), **cover**(CoverConfig),
  **cta**(CtaConfig).
- **`CompiledEpisode`**: schemaVersion (a `z.literal(SCHEMA_VERSION)` — value
  per the §4 bullet, re-grep), meta, moments[], audioTimeline[],
  stageTimeline[], **debug**(DebugSummary — HEAVY: acts, characterLifelines,
  musicPlan, captionPlan, cameraPlan, assets, counts, invariants), warnings(CompilerWarning[]).
- **`CompilerWarning`** = `{ level:"lint"|"warn", rule, message, momentId?, sourceLine?,
  hint? }` (strict).
- **Music constants**: `MUSIC_MOODS` (enum incl "calm-explainer"), `MUSIC_RAMPS`
  ({enter,exit} each `{rampMs,fromVolume,toVolume}`), `MusicAction` enum
  (hold/enter/exit/switch/duck/swell). Helpers: `secToMs`, `toWordTimingsMs`,
  `AsrWordTiming`.
- **The genuinely heavy, NOT-yet-dumped nested schemas** (avoid building fixtures
  for these; narrow around them — see §8): `ResolvedVisual`, `ResolvedCharacter`,
  `CoverConfig`, `CtaConfig`, `DebugSummary`, furniture/captions/effects sub-shapes.

---

## 5. The cut ledger (what shipped, what each does)

All tarballs live in `/mnt/user-data/outputs/` when produced; the operator applies
each, runs its `verify.sh`, then `make verify-full`.

**Pre-this-session (already applied & green):** MS-01…MS-04 (Phase-0 hygiene +
fixture reconciliation), **MS-05** (materializer package skeleton — the identity
`materialize()` + boundary), **MS-06** (runtime substrate: `MaterializeCtx`,
`MaterializeStage<TStats>`, `CacheStore`, `runStages`, ports), **MS-07a/b/c**
(synth move: cache-key, synth-or-cache, process-event, stage) + lint-OOM fixes.

**This session — align move:**
- `phase-ms-07d-align-core` — `computeAlignmentCacheKey(audioBytes)=sha256 hex`
  (golden: `Buffer.from("audio-bytes-1")` → `cc65bc40…d72d8069`) +
  `alignOrCache({audioBytes, expectedText, asr, cache, now?})`. Append barrel.
- `phase-ms-07e-align-engine` — `processAlignEvent(event, deps)`: audio-path
  resolution, video-WAV lookup, `applyAlignment` IR mutation (`provider=asr.name`),
  `applyVideoTranscript`, ASR-error→fail. Hash-gated barrel 07d→07e.
- `phase-ms-07f-align-stage` — `alignStage` (`"05.7-align"`) + `loadDeps` (JSON file
  cache + real-fs reader, `ctx.asr` injected) + `processTimeline` (AlignStats) +
  `createAlignmentFileCache`. Hash-gated barrel 07e→07f. (Faithful lint caught a
  complexity-17 → extracted a `tally` helper.)

**This session — extract move:**
- `phase-ms-07g-extract-engine` — `AudioExtractor` port + `processVideoEvent(event,
  deps)` (sha→WAV-cache→extract→stat→stamp `debug.extractVideoAudio`) + `isVideoTarget`
  type predicate. Append barrel.
- `phase-ms-07h-extract-stage` — `createFfmpegExtractor()` (real `execFile ffmpeg`)
  + `extractStage` (`"05.65-extract-video-audio"`) + loadDeps + processTimeline
  (ExtractStats). Hash-gated barrel 07g→07h.

**This session — retime move:**
- `phase-ms-07i-retime` — `retimeEpisode` (verbatim port of `runRetimeStage` logic)
  + `retimeStage` (`"05.8-retime"`, pure, no ports). Append barrel.
- `phase-ms-07i-retime-fix` — **corrected the test**: it built a full strict-IR
  `CompiledEpisode` the real schema rejected (11 TS2322). Fix = narrow
  `retimeEpisode` to a `RetimeEpisode` slice (real CompiledEpisode is structurally
  assignable) + real-valid event fixtures. 2-file hash-gated replace, **FROM-set**
  keyed to both the shipped sha and the formatter-reformatted sha (§6).

**This session — music-bed move:**
- `phase-ms-07j-musicbed-core` — `src/music-bed/ports.ts` (`MusicLibrary` +
  manifest/track types) + `core.ts` (`runMusicBed`, all decision/orchestration
  logic, injected deps, **no `@sa/music`**) + barrel. Operates on a narrow
  `MusicBedEpisode` slice. Append barrel. (Added `MUSIC_MOODS`/`MUSIC_RAMPS`/
  `MusicMood`/`CompilerWarning`/`meta.mood` to the sandbox fake IR, faithfully.)
- `phase-ms-07k-musicbed-stage` — `createMusicBedStage(library, options?)` factory
  (`"05.9-music-bed"`, resolves manifest path from `ctx.mediaRoot`, real
  `existsSync`) + **marker-append** of the stage export to the music-bed barrel
  (formatter-proof — §6).
- `phase-ms-07k-musicbed-stage-fix` — **corrected the stage test** (same failure
  mode as 07i): it built a full `CompiledEpisode` the strict schema rejected
  (cover/cta, full ResolvedAudio, DebugSummary). `stage.run` can't be narrowed (it's
  the `MaterializeStage` contract), so the fix uses a **minimal structural-cast
  fixture** (`as unknown as CompiledEpisode`) covering only the stage's read surface
  (fully tested in the 07j core). 1-file hash-gated test replace.

Current sandbox test count: **83/83** green.

---

## 6. The installer contract (as actually practiced)

Each tarball is one top dir containing `README.md`, `install.sh`, `verify.sh`,
`payload/lib/apply_*.py`, `payload/files/<repo-relative>`.

- **Repo-root detection** walks up for `content-collections.ts`.
- **Verbatim files**: write-if-absent / skip-if-byte-identical / **FAIL-LOUD if
  present-but-different** (never clobber).
- **Barrel / shared-file edits** use one of two safe strategies:
  - **Hash gate** (byte-exact): replace only when the on-disk sha is a known FROM
    sha; skip if already the TO sha; else FAIL-LOUD. Used for barrel replaces
    (07e/f/h) and the test-fix replaces (07i-fix, 07k-fix).
  - **Marker append** (formatter-tolerant): append an export line only if a marker
    symbol is absent; never a byte gate. Used where a file may have been reformatted
    (07k's `createMusicBedStage` export append).
- One-time `.bak` per touched file. Breadcrumb `<ISO8601-UTC>\t<name>\t<sha>`
  appended to `.sa-applied-tarballs.log` only if the name is absent. `--check`
  dry-runs. Re-running any tarball is a no-op.
- **`verify.sh`** runs `npm run {typecheck,lint:ci,test} -w @sa/episode-materializer`.

### 6.1 ⚠️ The formatter-drift lesson (important for every future replace gate)

The operator's repo **reformats applied files** (Prettier, via a commit/save hook).
This bit us once: the 07i-retime fix's byte-exact gate `FAIL-LOUD`-ed because the
on-disk `stage.ts` was 07i's exact logic *reformatted* (line wraps + a trailing
comma) → a different sha. **Rule going forward:** any **replace** gate on a file
that may already be committed-and-formatted must accept a **FROM set** (shipped sha
+ the on-disk reformatted sha — ask the operator for `sha256sum <file>` if unsure),
or use a **marker append** instead of a byte gate. A failing `verify` means the
file *cannot* have been committed/reformatted yet (the gate is red), so a fresh fix
can safely key to the shipped sha alone; a file that already passed and was
committed is the risky one.

---

## 7. Sandbox & proof methodology

A faithful fake monorepo lives at `/home/claude/fakerepo_ms06/`:

- **Fake `@sa/episode-ir`** (`packages/episode-ir/src/index.ts`) — hand-written to
  **mirror the real strict shapes for exactly the fields the moved stages touch**:
  full `AudioEvent` (6 members, real required fields), full `StageEvent` (16
  members), narrow-but-faithful `CompiledMoment` (incl. `sourceLine`),
  `CompiledEpisode`, `MUSIC_MOODS`/`MUSIC_RAMPS`/`MusicMood` (const-array union so a
  `string as MusicMood` cast stays *necessary*, matching real), `CompilerWarning`,
  timing helpers. **It is deliberately loose on the heavy nested schemas** (visual,
  characters, debug, cover/cta) — which is the source of the §8 failure mode.
- Fake `@sa/voice/core` (TTS+ASR), fake `@sa/studio`. **No fake `@sa/music`** (the
  materializer never imports it).
- **`/home/claude/eslintproof/synth-check.mjs`** — the FAITHFUL eslint config (see
  §7.1). Run from the materializer dir: `cd …/episode-materializer; eslint --config
  /home/claude/eslintproof/synth-check.mjs --no-config-lookup --max-warnings=0 <files>`.
- **`/home/claude/tsproof/node_modules/.bin/tsc`** (ts 5.6.2): `cd …/episode-materializer;
  …/tsc -p tsconfig.json --noEmit`.
- Prior tarball dirs `phase-ms-07a..07k(+fixes)` exist for skeleton reuse.

### 7.1 The faithful eslint config (decisive — do not drift it)

The real `eslint.config.mjs` registers the sonarjs plugin and enables **exactly
three** sonarjs rules: `cognitive-complexity ["warn",15]`, `no-duplicate-string
"warn"` (default threshold 3), `no-identical-functions "warn"`. **`slow-regex` is
NOT enabled** (an over-strict sandbox config once produced a false positive here —
do not re-introduce it). Rules are "warn" but the gate runs `--max-warnings=0`, so
warns FAIL. STRICT (`ESLINT_STRICT=1`) adds `recommendedTypeChecked`,
`no-floating-promises`/`no-misused-promises` (error), `consistent-type-imports`,
`no-unsafe-*` (error), `no-explicit-any` (error), `ban-ts-comment`,
`eslint-comments/require-description`. `@typescript-eslint/no-unused-vars` is OFF,
replaced by `unused-imports/no-unused-vars` (warn, `^_` ignore). The materializer is
**NOT** in any unsafe-rule disable boundary, so full `no-unsafe-*` applies.
`no-unnecessary-type-assertion` is on (this is why `as unknown as X` casts must be
*necessary* — see §8).

**The sandbox config must keep mirroring this exactly.** Over-strictness flatters
(false reds the operator won't see); under-strictness lets bugs through (green here,
red on the machine).

---

## 8. ⚠️ Hard-won lessons (read before cutting anything)

1. **The recurring failure: fixtures that satisfy the loose fake IR but not the
   real strict IR.** This bit us *three times* (synth-07c, retime-07i, music-bed-07k)
   — always a TEST building a full `CompiledEpisode`/`CompiledMoment`/`meta`/`debug`
   that the sandbox's loose fake accepts but the real `.strict()` schema rejects
   (missing cover/cta, full ResolvedAudio, DebugSummary, the pillar enum, etc.).
   **Mitigations, in priority order:**
   - **Narrow the function's input** to a structural slice carrying only the fields
     the stage reads (e.g. retime's `RetimeEpisode`, music-bed's `MusicBedEpisode`).
     A real `CompiledEpisode` is structurally assignable, so the public stage
     contract is unchanged, and tests build light fixtures. This is the clean fix.
   - **When the contract type can't be narrowed** (e.g. `stage.run(ep:
     CompiledEpisode)` — the `MaterializeStage` contract), build a **minimal
     structural-cast fixture**: `{ …only-what-the-stage-reads… } as unknown as
     CompiledEpisode`. It compiles against the strict IR regardless of its heft and
     carries the read surface at runtime. (Confirmed lint-clean: trips neither
     `no-unsafe-*` nor `no-unnecessary-type-assertion`.)
   - **Make the fake IR carry the real *required* fields** for any member a fixture
     constructs, so a fixture that passes locally also satisfies real (the correct
     direction of the lesson). After tightening the fake, the sandbox should
     reproduce the *exact* real TS errors before the fix — that's the signal the
     fake is finally faithful.
   - **The durable fix (recommended before MS-08):** tighten the sandbox fake
     `CompiledEpisode`/`CompiledMoment`/`meta`/`debug` to the real strict shapes —
     which needs the heavy nested schemas dumped (`ResolvedVisual`, `ResolvedCharacter`,
     `CoverConfig`, `CtaConfig`, `DebugSummary`). At the flip, full-episode fixtures
     become unavoidable, so this debt should be paid then.
2. **`as unknown as X` is acceptable only as the minimal cast for a wrapper test**
   whose contract type is heavier than its read surface — never to paper over a
   genuinely wrong fixture. Comment why.
3. **Faithful lint catches real issues**: complexity-17 (→ extract a helper),
   top-level `export *` name collisions (→ don't re-export generic names like
   `loadDeps`/`processTimeline` from a stage barrel; tests import them from the
   `./stage` subpath), unnecessary type assertions, async-without-await
   (`require-await` — write non-async fns returning Promises, e.g. fake ports as
   `() => Promise.resolve(x)` not `async () => x`).
4. **Type-guard your discriminated-union filters/finds** in tests
   (`(e): e is Extract<AudioEvent,{kind:"music"}> => e.kind==="music"`) — a plain
   predicate doesn't narrow, so `.action`/`.file` access won't compile.
5. **`/bin/sh` quirk:** inline `${PIPESTATUS[0]}` / `${VAR:0:12}` are bash-isms that
   break under `/bin/sh` ("Bad substitution") and can abort a heredoc mid-script.
   Capture exit codes on separate lines; use `cut -c1-12` not `${VAR:0:12}`.
6. **Never claim the cross-repo gate is green when the log shows `Error 2`** (§9).
   Correct the operator honestly, then proceed (those failures are out of scope).

---

## 9. Cross-repo gate state (persistent, NON-MS, OUT OF SCOPE — do not fix)

`make verify-full` sometimes ends RED on the **same** unrelated failures, none of
which are the materializer's:
- `@sa/studio`: 2 `AudioCache.evict` test failures (Node-v24 atime/mtime timing).
- `@sa/voice`: `voice-loader.ts` can't resolve `@sa/studio/character` (the parallel
  "phase-e6" program's in-flight code).
- `@sa/preview` + `@sa/sa-agents`: "No test files found, exit 1".

Node is **v24.14.1 / npm 10.2.3** while `engines` want node>=22 / npm>=10.9 — the
version mismatch is the likely cause of the studio timing flakiness. **The
materializer's own `verify.sh` is always green.** The operator sometimes says "gate
passed" while pasting a log showing `Error 2`; correct that honestly and proceed.
**Do not fix these — they are explicitly out of MS scope** (the operator directive
is firm: "stay laser focused… fully implement phase-r").

---

## 10. What's pending + sequencing

**Remaining materializer stage moves (the original plan's list):**

| Stage | Status | Notes |
|---|---|---|
| `translate` (05.5) | **PENDING / status-VERIFY** | Listed in the `src/index.ts` barrel plan, but **no `src/translate/` module exists** in the sandbox tree → not done. Reads `event.text`, writes `event.debug.rimeDialect`/`cleanDialect`; cache `sha256(sourceText)` → `.narrative-cache/translate/<sha>.json`. Port = `TranslatorPort{ translate(text): {rimeDialect,cleanDialect} }` wrapping `@sa/voice/services/translator`. **Confirm it isn't already done by grepping the live `src/` before cutting.** |
| `resolve-overlays` | **PENDING, gated on T6** | The file already exists in the compiler tree but is *unwired*. T6 (`phase-e2-paper-anchor`) owns it. Land after T6 so it's a clean move. Port = `ScreenshotPort` (already injected as `CaptureScreenshotFn`); `@sa/image captureScreenshot` export is **UNVERIFIED** — grep before cutting. |

**Parallel-program hot zone (save for LAST, re-dump immediately before cutting):**
`narrate` (05.4) and `resolve-code-blocks` are **phase-e6's** active edit zone
(code-block narration; newest phase-e6 SHA seen `3e5be391`; commit `1f3f1400`
touched 05.6/05.7/voice-loader). Cutting these while phase-e6 edits them invites
conflicts. **These are NOT in the original MS plan's stage list** — they are
phase-e6 additions; treat as MS scope only if the operator confirms.

**Disputed scope — `emit-actions-json` (07):** the as-built `src/index.ts` barrel
comment lists it as a materializer move, but the **Rev 2 / reviewed planning SOWs
explicitly keep it in the compiler as an effectful CLI sidecar, ring-fenced and
out of scope** (it does disk I/O + a dynamic `@sa/studio/actions/loader` import, and
is reached from `cli.ts`, never from `compile()`). **Resolve this contradiction with
the operator before touching it.** Recommendation: follow Rev 2 — leave it in the
compiler; do not port.

**Then the endgame:**
- **MS-08 — the flip.** Point `runMaterializationStages` at the new
  `runStages(REGISTRY-equivalent, ctx)`; build `ctx` from real adapters; retire the
  inline `05.x` stages. **This is the collision point with phase-e6 — DEFER until
  phase-e6 settles + a fresh `git` check + a fresh full IR re-dump.** Cache-key
  preservation becomes a HARD gate here: the operator must run a **warm-cache
  re-materialize = 0 API calls / 0 ffmpeg** of the reference episode(s). Note `002`
  (cartoon-only) does **not** exercise the `video-audio` path — a `video-human`
  fixture is needed to prove extract/align's video branch (per the Rev 2 §7.1
  finding).
- **MS-09 — move + migrate + enforce.** Physically relocate stages into the
  package (mostly already there), **migrate `apps/preview`** (it imports
  `runMaterializationStages` from the compiler — grep `apps/preview/src` for the
  call sites; **no re-export shim**, it would violate the boundary), add the
  `no-restricted-imports` boundary block to the **root** `eslint.config.mjs`, and
  register the materializer's tsconfig in the root STRICT `parserOptions.project`
  array.
- **MS-10 — immutable hand-off** (optional, gated on the operator's Decision B):
  tighten stages from in-place mutation to returning new IR / typed patches.

**Critical path:** finish `translate` → (T6 lands) → `resolve-overlays` →
phase-e6 settles → **MS-08 flip** → MS-09 → MS-10.

---

## 11. Open items / VERIFY-before-trust

1. **`SCHEMA_VERSION`** — re-grep `episode-ir/src/constants.ts`. Rev 3's direct
   read says **5**; the planning drafts also say 2/4; an earlier MS note's `7` was
   unfounded (§4). Best current evidence = 5. (Does not block stage moves — the
   materializer never asserts it.)
2. **`translate` (05.5) status** — grep the live `packages/episode-materializer/src`
   for a `translate` module / export before assuming it's pending.
3. **`emit-actions-json` scope** — barrel comment vs Rev 2 disagree (§10). Ask.
4. **`@sa/image` `captureScreenshot`** export name/signature — unverified; grep
   before `resolve-overlays`.
5. **phase-e6 state** — re-`git log`/`git status` the hot files (05.4-narrate,
   05.6, 05.7, voice-loader, resolve-code-blocks) before cutting anything near them
   or flipping.
6. **The heavy nested schemas** (`ResolvedVisual`, `ResolvedCharacter`,
   `CoverConfig`, `CtaConfig`, `DebugSummary`) — dump these before MS-08 so the
   sandbox fake `CompiledEpisode` can be made strict and full-episode fixtures stop
   biting (§8).
7. **`@sa/scene` / RT dual-renderer** — a *separate parallel program* (real-time
   Pixi + export renderer) consumes the materialized IR′; it does **not** run the
   materializer. The Rev 3 reconciliation renames the programs to `ms`/`rt` to stop
   the `phase-r*` namespace collision. MS tarballs use the **`phase-ms-`** prefix
   already, so we're clear of that trap. RT is out of MS scope.

---

## 12. How to resume (concrete recipe for a new Claude)

1. **Read §2 and §3 first** — build to the as-built `MaterializeStage<TStats>` +
   per-stage-module + injected-deps pattern, NOT the Rev 2 registry/topoSort plan.
2. **Pick the next stage** (recommended: `translate` (05.5) once confirmed pending;
   `resolve-overlays` only after T6). For phase-e6-hot stages, wait.
3. **Request the source dump** — never cut from memory. Give the operator the exact
   `bash … > /tmp/sa_ms_<x>.txt` and wait for the paste. Confirm the external
   symbols (`@sa/voice/services/translator`, etc.) against the dump.
4. **Build in the sandbox** (`/home/claude/fakerepo_ms06/packages/episode-materializer`):
   add the stage module mirroring the synth/align/extract pattern (port +
   process-event core + stage wrapper + loadDeps reading `ctx`). If the stage
   touches new IR fields, **tighten the fake IR to carry their real required
   fields** first.
5. **Prove red→green**: `tsc -p tsconfig.json --noEmit` (via tsproof), faithful
   eslint `--max-warnings=0` (from the materializer dir), `vitest run`. **Narrow the
   stage's input or cast minimally so tests never build a full strict
   `CompiledEpisode`** (§8) — this is the #1 thing that fails on the operator's
   machine but passes locally.
6. **Package** as `phase-ms-<NN>-<name>.tar.gz` reusing a prior tarball's
   install/verify/apply templates. New dir → append-style apply; barrel change →
   marker-append (preferred) or hash-gate with a FROM **set** (§6.1). Prove
   `--check`/apply/re-apply/guard on an emulated tree, post-install verify green.
7. **`present_files`**, give a succinct apply recipe, and wait for the operator's
   `verify.sh` + `make verify-full` before the next cut.
8. **If the operator reports a real-machine failure**, expect §8's fixture issue
   first; ship a minimal hash-gated fix (test-only if the source is correct).

---

*End of Phase MS Status & Handoff (Rev A). Pairs with — but as the as-built record,
governs over — the Phase R Rev 1/2/3 and RT drafts. Reality (the live tree) wins
over every claim here; re-grep before trusting. The single most important
reorientations for a newcomer: the architecture is the as-built `MaterializeStage`
shape, not the Rev 2 registry (§2); `SCHEMA_VERSION` must be re-grepped (best
evidence 5, not the earlier-claimed 7) (§4); and tests must not build full
strict-IR episodes (§8).*
