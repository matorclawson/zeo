# SOW — Phase MS · Materializer Split — Master Implementation Guide

**Status:** 🟢 ACTIVE & AUTHORITATIVE **for Phase MS specifically.** This is the detailed, standalone guide for the `@sa/episode-compiler → @sa/episode-materializer` split. It folds in and supersedes the Rev 25 decision memo (resolve-overlays / Decision B / overlay-IR scope). The global cross-program master (SOW Rev 24) remains authoritative for everything *outside* MS (T6/T10/E7/RT/FX); this doc is the source of truth *inside* MS.
**Supersedes (on MS architecture):** the four "Phase R" drafts (Rev 1, reviewed Rev 1, Rev 2, and the Rev 3 reconciliation). **Those drafts describe a registry + topo-sort + `MaterializeContext`/`MaterializerPorts`/`StageReport`/`dependsOn`/`runMaterialization` design that was NOT built.** Build to §2 here. The drafts are retained only for their recon detail (the gap analysis, the cache-namespace list, the symbol-reconciliation table, the `apps/preview` migration, the `002`/`video-human` fixture facts), which §7/§10/§14 carry forward corrected.
**Repo:** `sovereignagents-platform`, branch `feat/54-arxiv` (MS work may sit uncommitted in the working tree alongside E6 — confirm by `git status`). npm workspaces, zod 4.x (`4.3.6`), TypeScript 5.8.x. Operator's box: **Node v24.14.1 / npm 10.2.3** (engines want ≥22 / ≥10.9 — a known, accepted mismatch). macOS, two checkouts (`/Users/rodrivera/repos/…` and `/Volumes/RodStorage/…`, identical files). Operator = riverar/rodrivera.
**Goal of Phase MS:** make `compile()` pure by extracting every effectful materialization step into a new effectful package `@sa/episode-materializer`, **without changing the IR** (one deliberate exception: the overlay-portability bump, §9). The IR is the frozen seam; the split is behaviour-preserving.

---

## 0. What Phase MS is (the one diagram)

```
 source.md ──compile() (pure)──► IR ──materialize() (effectful)──► IR′ ──► renderers
            stages 01..05/06          runMaterializationStages           (Remotion today; Pixi via RT later)
            └── stays in @sa/episode-compiler ──┘   └── moves to @sa/episode-materializer ──┘
```

`compile()` (stages 01-parse … 06-debug-summary) emits a `CompiledEpisode` with **empty** `wordTimings` and no media. `runMaterializationStages` runs after and **mutates the IR in place** — synthesizing audio, aligning word timings, extracting video audio, retiming, laying the music bed, translating dialect. MS moves that second arrow into its own package behind a clean stage contract (§2), routing every heavy dependency (Rime/Speechmatics/Nebius TTS·ASR·translate, ffmpeg, `@sa/music`, `@sa/image`) through injected ports instead of `await import(...) as unknown as X` casts.

**The safety case, in three parts:** (1) the IR does not change (no `SCHEMA_VERSION` bump — §9 is the single, deliberate exception); (2) the compiler half is proven behaviour-preserving against the `002` golden; (3) the materializer half is proven not to invalidate warm caches by a **warm-cache re-materialize that makes 0 API / 0 ffmpeg calls** (§7). Break any of the three and the refactor is unsafe.

---

## 1. Operating doctrine for Phase MS (hard-won; binding)

1. **Grep first; live bytes beat docs AND the plan.** Pin every anchor against the real current file. This doc names files, not their exact bytes — request the source before cutting. The materializer was built to mirror the **real** inline stages, not the Rev 2/3 plan; build to the as-built (§2).
2. **Everything ships as one idempotent `.tar.gz`.** Build the file set + edit scripts → prove red→green in the sandbox against a faithful fixture from real bytes → package → `present_files` → operator applies + runs `verify.sh` then `make verify-full`. The sandbox proves mechanics; the live repo proves reality (no Remotion, no real API keys, no `$SA_MEDIA_ROOT`, no MP4 parsing in the sandbox).
3. **One tarball at a time, each independently green** (typecheck + typed-lint `--max-warnings=0` + test + the relevant `make` gate) before the next. **Never claim the cross-repo gate is green when the log shows `make: *** Error 2`** (§8 lists the persistent unrelated reds).
4. **The #1 failure mode** is a fixture that satisfies the loose sandbox fake IR but is rejected by the real `.strict()` schema (green in sandbox, red on the machine). Mitigations, in order: (a) narrow the function input to a structural slice (e.g. `AudioEvent[]`, a single voice event); (b) minimal structural cast `{…read surface…} as unknown as CompiledEpisode`; (c) tighten the fake to the real strict shape. **Never build a full strict `CompiledEpisode` literal unless the strict fake exists** (§3/§6).
5. **When in doubt, ASK; resolve gated decisions before building the gated thing** (§13). A clarifying round-trip is cheaper than a multi-tarball regression tail.
6. **Tarball-name prefixes must be mutually non-prefixing.** Use `phase-ms-…`. (`phase-r-` ⊂ `phase-r1-` broke a sentinel grep once; `phase-ms-` is clear of `phase-rt-`/`phase-e2-`/`phase-e6-`/`phase-e7-`.)

---

## 2. The AS-BUILT architecture (authoritative — supersedes the drafts)

The Rev 1/2/3 drafts proposed a `MaterializeStage{name, dependsOn, run→{episode,report}}` + `topoSort` + `MaterializeContext{ports, cache, log}` + `MaterializerPorts` bundle + `StageReport{stage,skipped,wallMs,stats,warnings}` + `src/runtime/` + `src/adapters/` + `src/registry.ts`. **None of that was built.** The real, shipped contract is simpler:

### 2.1 The substrate (`src/substrate/`)

```ts
// substrate/stage.ts
export interface MaterializeStage<TStats = unknown> {
  readonly name: string;                                   // e.g. "05.6-synth"
  run(episode: CompiledEpisode, ctx: MaterializeCtx): Promise<TStats>;  // MUTATES ep in place; returns stats
}

export interface MaterializeCtx {        // flat, all-optional; an OPEN interface (add fields, never remove)
  now?: string;
  allowPlaceholders?: boolean;           // false (CI-safe) = a failure throws; true = warn + continue
  cache?: CacheStore;                    // the @sa/studio AudioCache satisfies this
  charactersDir?: string;
  mediaRoot?: string;                    // $SA_MEDIA_ROOT
  tts?: TTSProvider;                     // @sa/voice port; read by synth
  asr?: ASRProvider;                     // @sa/voice port; read by align
  // (synth/align read tts/asr from here; extract & translate build their own adapter in loadDeps;
  //  music-bed takes its library via a factory; future ports add a field here à la carte)
}

export interface StageReport { name: string; stats: unknown; wallMs: number; }
export interface RunStagesResult { episode: CompiledEpisode; stages: StageReport[]; totalWallMs: number; }

// substrate/cache-store.ts
export interface CacheStore<V = Buffer> {           // ALL async
  has(key: string): Promise<boolean>;
  get(key: string): Promise<V | null>;
  set(key: string, value: V): Promise<void>;
}

// substrate/stage.ts — the ONE sequencer (NO topo-sort; fixed array order, sequential)
export async function runStages(
  episode: CompiledEpisode,
  stages: readonly MaterializeStage[],
  ctx: MaterializeCtx = {},
): Promise<RunStagesResult> { /* for-of, await each stage.run, collect StageReport[], return */ }
```

Key as-built facts that differ from the drafts: **mutate-in-place + return stats** (not `{episode, report}`); **fixed array order** (skip = compose a shorter list; no `dependsOn`, no `topoSort`); **flat optional ctx** (no `ports` bundle, no `log`, no `MaterializeContext`); `CacheStore<V=Buffer>` (3 async methods, not `getJson/setJson/getBytes/setBytes/pathFor`).

### 2.2 Module layout (`src/`)

```
src/substrate/{stage,cache-store,ports,index}.ts      # the contract above + port type re-exports
src/synth/        cache-key · synth-or-cache · process-event · stage · index
src/align/        cache-key · align-or-cache · json-cache · process-event · stage · index
src/extract/      extractor(port) · process-event · ffmpeg-extractor(adapter) · stage · index
src/retime/       (pure) … · stage · index
src/music-bed/    … core · stage(createMusicBedStage(library) factory) · index
src/translate/    cache-key · translator(port) · nebius-translator(adapter) · file-cache · process-event · stage · index
src/index.ts      # identity materialize() skeleton + `export * from "./substrate"|"./synth"|…|"./translate"`
```

**Per-stage module pattern** (every stage follows it): a `cache-key.ts` (content-addressed key, byte-identical to the original — §7); a **port** interface; an **adapter** that binds the real heavy dep (shipped in-package like extract's `createFfmpegExtractor()` / translate's `createNebiusTranslator()`, OR read from ctx like synth's `ctx.tts` / align's `ctx.asr`, OR injected via factory like music-bed's `createMusicBedStage(library)`); a `process-event.ts` (the per-event engine taking `(event, deps)`, narrowed to `Extract<…,{kind:"voice"}>` or the relevant slice, mutating in place); a `stage.ts` exposing `loadDeps(ctx)` (effectful: builds the adapter + cache from ctx, throws on missing required ctx) split from `processTimeline(timeline, deps)` (pure orchestration) + the `MaterializeStage` const; an `index.ts` barrel.

**Barrel-collision rule (load-bearing):** the top `src/index.ts` does `export *` from every stage dir. The generic names `loadDeps`/`processTimeline` collide across stages — TS silently drops ambiguous `export *` names, no error, but you must not surface them from more than one stage barrel. **`align/index.ts` is the one barrel that surfaces `loadDeps`/`processTimeline`; every other stage barrel OMITS them** (with a comment) and its tests import them from the `./stage` subpath. Replicate this for any new stage.

### 2.3 Ports injected à la carte (not a bundle)

`synth` reads `ctx.tts` (`TTSProvider`) + `ctx.cache` + `ctx.charactersDir` (→ `loadAllCharacters` + `loadVoicePalette`) + `ctx.mediaRoot`. `align` reads `ctx.asr` (`ASRProvider`) + builds its JSON cache from `ctx.mediaRoot`. `extract` ships `createFfmpegExtractor()` (node:child_process — no cross-package import). `music-bed` is a `createMusicBedStage(library: MusicLibrary)` **factory** (library injected). `translate` ships `createNebiusTranslator()` — a **static** `import { DialectTranslator } from "@sa/voice/services/translator"`, lazily constructed on first call (no `NEBIUS_API_KEY` needed on a warm run); this killed the dynamic-import-cast anti-pattern for translate. `retime` is **pure** (no ports).

### 2.4 Package facts

`package.json` deps: `@sa/episode-ir`, `@sa/voice`, `@sa/studio` — **NOT `@sa/music`** (the music library is injected via the factory). `tsconfig.json`: extends root base (`module ESNext`, `moduleResolution "bundler"`), `noEmit`, `types: ["node","vitest/globals"]`, and explicit `paths` for `@sa/episode-ir`(+`/*`), `@sa/voice/core`, `@sa/voice/services/translator`, `@sa/studio/character`, `@sa/studio/voice`. `exports`: `"."` → `./src/index.ts`. Scripts: `typecheck` (`tsc -p tsconfig.json --noEmit`), `lint`/`lint:ci` (`ESLINT_STRICT=1 eslint . --max-warnings=0`), `test` (`vitest run`).

---

## 3. IR ground truth (with the heavy schemas)

**`SCHEMA_VERSION = 7`** — pinned from the live constant `packages/episode-ir/src/constants.ts:213` (`export const SCHEMA_VERSION = 7;`). The long 5-vs-7 dispute is closed: **7**. (The 5→6 bump was code-block; 6→7 was audioSource/code-narrator.) Freeze at 7 across MS until the deliberate OV bump (§9). The schema lives in **`packages/episode-ir/src/schema.ts`** (implements `IR_SPEC.md v3`), all members `.strict()`.

**`CompiledEpisodeSchema`** (schema.ts:967): `{ schemaVersion: z.literal(SCHEMA_VERSION), meta: EpisodeMetaSchema, moments: CompiledMoment[], audioTimeline: AudioEvent[], stageTimeline: StageEvent[], debug: DebugSummarySchema, warnings: CompilerWarning[] }`.

**`AudioEventSchema`** — discriminated union, 6 members: `voice, music, sfx, ambient, sfxTextAudio, hold`. The `voice` member (the one the audio stages mutate) carries: `kind:"voice", momentId, startMs, endMs, durationMs, type("speech"|"voiceOnly"), speaker, register, text, audioFile, wordTimings: {word,startMs,endMs}[], voiceVersion`, plus optional `audioSource?` (incl. `"video"`, `"code-narrator"`) and `debug?: VoiceEventDebug`. `VoiceEventDebug` carries optional `sourceText, rimeDialect, cleanDialect, routing{voiceId,speedAlpha,speaker,register}, translate{provider,ms,cacheHit,validatorsRun?,validatorsFailed?}, synth{provider,ms,bytes,cacheHit}, align{provider,ms,cacheHit,wordCount,estimatedDurationMs,actualDurationMs,driftPct}, extractVideoAudio{provider,ms,cacheHit,sourceClip,bytes}`.

**`StageEventSchema`** — flat discriminated union, 16 members: `codeBlockVisual, overlayVisual, environment, camera, state, characterEntrance, characterExit, characterVariant, characterAction, characterPosition, frameCaption, locationCaption, overlayText, sfxTextVisual, splitScreen, bubble`. **Flat arrays keyed by `kind`, not objects with sub-arrays.**

**`OverlayVisualEventSchema` (current v7 — the make-or-break for §9):**
```ts
z.object({
  kind: z.literal("overlayVisual"),
  overlayKind: z.enum(["paper-anchor", "sticker-image", "source-card"]),
  resolvedPath: z.string(),
  position: PositionSchema,
  size: SizeSchema,
  durationMs: z.number().int().nonnegative(),
}).strict();
```
**It carries only `resolvedPath` — no source-card content.** This is the proof behind §9: the materializer (which consumes the compiled IR) has nothing to render a source-card *from*.

**Heavy nested schemas** (locations in schema.ts; full bodies NOT yet dumped — see §15 follow-up before building a full strict fixture): `ResolvedVisualSchema` (160, used as `CompiledMoment.visual`), `ResolvedCharacterSchema` (170), `CoverConfigSchema` (915), `CtaConfigSchema` (923), `DebugSummarySchema` (893), `EpisodeMetaSchema` (931, has `pillar: PillarSchema, cover: CoverConfigSchema, cta: CtaConfigSchema`). `CompiledMoment` also carries `gridMode (default|3x2)`, `act` (id minus `-NN`; `MOMENT_ID_PATTERN = /^[a-z]+(-[a-z]+)*-\d{2}$/`), `furniture[]`, `characters[]`, `sourceLine`.

**Strict-fixture seed:** the `episode-ir` test fixture `minimal-ir.json` is a known-valid full `CompiledEpisode` instance (a one-moment, hold-only, no-voice episode: `meta{id,slug,title,description,pillar,characters[],fps,totalDurationMs,sourcePath,sourceHash,generatedAt,compilerVersion,voicePaletteVersion,cover{poses,background{variant,palette,opacity}},cta{text}}`, one `moment`, one `hold` audio event, one `environment` stage event, a full `debug{acts,characterLifelines,musicPlan,captionPlan,cameraPlan,assets,counts,invariants}`, `warnings:[]`). **It currently reads `schemaVersion: 5` (stale); the live literal is 7** — bump it and reconcile any v6/v7 additions when seeding the strict fake. Build the MS-08 strict fake `CompiledEpisode` from this instance, not from a hand-written literal.

**Constants (`@sa/episode-ir`):** `CHARACTER_IDS = [mator, profrod, quackster, rod]`; `overlayCacheKey`/`sourceCardCacheKey` live in the compiler's `04-resolve.ts` (§14), not in episode-ir.

---

## 4. Cut ledger — what is shipped (all applied live-green unless noted)

| Cut | Tarball | What it shipped |
|---|---|---|
| MS-01..04 | hygiene/fixture | pre-MS corrective cuts (dedup, determinism test, fixture reconcile, `002` golden) — per the drafts' R-0a..d |
| MS-05 | `phase-ms-05-…` | `@sa/episode-materializer` package skeleton (package.json, tsconfig, identity `materialize()` + `src/index.ts`) |
| MS-06 | `phase-ms-06-…` | `src/substrate/` — `MaterializeStage`, `MaterializeCtx`, `CacheStore`, `runStages`, ports re-export, `StageReport`/`RunStagesResult` |
| MS-07a/b/c | synth | 05.6-synth: cache-key + synth-or-cache + process-event + stage (`ctx.tts`/`ctx.cache`/`ctx.charactersDir`); + lint-OOM fixes |
| MS-07d/e/f | align | 05.7-align: cache-key + align-or-cache + json-cache + process-event + stage (`ctx.asr`, JSON file cache from mediaRoot); align's barrel owns `loadDeps`/`processTimeline` |
| MS-07g/h | extract | 05.65-extract-video-audio: extractor port + process-event + `createFfmpegExtractor()` + stage |
| MS-07i (+fix) | retime | 05.8-retime: pure stage |
| MS-07j / 07k (+fix) | music-bed | 05.9-music-bed: core + `createMusicBedStage(library)` factory; the 07k STAGE-test fix used a minimal `{…} as unknown as CompiledEpisode` cast (the #1-failure mitigation b) |
| **MS-07l** | `phase-ms-07l-translate` | **05.5-translate** (this program's most recent cut): cache-key (`sha256(sourceText)`) + `TranslatorPort` + `createNebiusTranslator()` (static import, lazy) + JSON file-cache + process-event + stage; barrel marker-append + `@sa/voice/services/translator` tsconfig path. Applied green (verify.sh + make verify-full). |
| G-2 | (sandbox only) | warm-cache 0-API re-materialize gate (the MS-08 hard-gate proof), proven on `alignStage` through `runStages`; not yet a tarball — ships inside the flip |

**The entire audio/dialect chain is ported and live-green: synth · align · extract-video-audio · retime · music-bed · translate.** `retime` is pure; the rest are effectful behind injected ports.

---

## 5. Installer / tarball contract (the proven convention)

**Layout:** `<tarball-name>/` holds `README.md`, `install.sh`, `verify.sh` at **root** + `payload/files/<repo-mirrored-paths>` (verbatim new files) + `payload/lib/apply_<thing>.py` (one stdlib edit-script per *modified* file). No `.tar.gz` self-delete — the breadcrumb log is the idempotency record.

**`install.sh`:** `set -euo pipefail`; flags `--check`/`--repo DIR`/`--help`; repo-root walks up for the sentinel **`content-collections.ts`**; preflight greps PRE-anchors (FAIL LOUD if a target isn't in expected shape); `.bak` once on first touch of any edited file; breadcrumb `<ISO8601-UTC>\t<name>\t<git-short-sha|nogit>` appended to `.sa-applied-tarballs.log`, deduped by `\t<name>\t`. Two file ops: **`copy_new`** (write-if-absent / skip-if-identical / **FAIL LOUD if present-but-different** — never clobber) and **`edit_with`** (POST-sentinel SKIP if already applied / else `.bak` → run helper → POST-verify the sentinel landed).

**`apply_*.py`:** pure stdlib, **NO regex in edit logic**; exact-string/exact-line anchors each matched with **`count == 1`** (fail loud otherwise — this caught a double-match once); POST-sentinel skip (idempotent); `fail()` → exit 3; POST-verify the change took; JSON edits stay valid JSON (parse-modify-write, idempotent by key presence — string-replace silently no-ops on a pretty-printed file). Two safe edit strategies: **hash gate** (byte-exact; **needs a FROM-*set*** because the repo's Prettier commit/save hook reformats applied files, so a once-applied file has a different sha — ask `sha256sum <file>` if unsure), or **marker-append** (formatter-tolerant; preferred for the heavily-edited top barrel).

**`verify.sh`:** `set -uo pipefail`; `--repo`; independent `grep -qF` assertions incl. **negative checks**; a `FAILS` counter, exit 0 iff 0; a LIVE GATE where node is present (`npm run typecheck`/`lint:ci`/`test -w @sa/episode-materializer`). **`/bin/sh`-safe:** no `${PIPESTATUS[0]}` / `${VAR:0:12}` bash-isms (use `cut -c1-12`; capture exit codes on separate lines).

**Deterministic packaging:** `tar --sort=name --mtime='UTC 2020-01-01' --owner=0 --group=0 --numeric-owner -czf`.

**Operator-environment quirks (bite if ignored):** `find` is aliased to `fd` → use `/usr/bin/find`; compound shell blocks with stray leaked text → zsh `parse error` and the WHOLE block silently no-ops (run `git log`/`git status`/`grep -c . .sa-applied-tarballs.log` as separate pastes; redirect recon to `/tmp/*.txt` and have it both pasted inline and uploaded); `set -u` + one-line `local a=… b=…` trips "unbound variable" (split lines); `make … | grep` under `pipefail` masks a passing grep when make exits non-zero (capture to a var first); sweep stray `.bak` (`/usr/bin/find packages content -name '*.bak' -delete`), never commit them.

---

## 6. Sandbox methodology (prove red→green without the live machine)

The sandbox holds `fakerepo_ms06/` — a fake monorepo with `content-collections.ts` sentinel, a fake `@sa/episode-ir` mirroring the real strict shapes for *touched* fields (loose on un-dumped heavy nested), fake `@sa/voice` (core + a stand-in `services/translator`), fake `@sa/studio`, and the materializer under `packages/episode-materializer/`. Proof tools:

* **`tsproof`** (tsc 5.6.2): `cd …/episode-materializer; /home/claude/tsproof/node_modules/.bin/tsc -p tsconfig.json --noEmit`.
* **Faithful eslint** (`/home/claude/eslintproof/synth-check.mjs`) — mirrors the real `lint:ci` exactly: `js.recommended` + tseslint `recommended` + `recommendedTypeChecked` + **sonarjs EXACTLY three** (`cognitive-complexity ["warn",15]`, `no-duplicate-string` threshold **3**, `no-identical-functions`) + `no-explicit-any`, `no-floating-promises`, `no-misused-promises`, `consistent-type-imports`, `no-unsafe-*`, `no-unnecessary-type-assertion` (all error). **`slow-regex` is NOT enabled** (false-positive trap). Run: `eslint --config …/synth-check.mjs --no-config-lookup --max-warnings=0 <files>`.
* **vitest:** `npx vitest run` from the materializer dir.

**Emulated-tree red→green proof** (each tarball): clone the fake repo, strip what the tarball adds (pre-apply state), confirm baseline green; `./install.sh --check` (plan), `./install.sh` (apply), then `tsc`+faithful-lint+vitest green; re-apply → all SKIP; tamper a shipped file → FAIL-LOUD; conflicting edit-anchor → FAIL-LOUD. The shipped `verify.sh` targets the operator's npm/make; the sandbox proves with the raw faithful tools.

**The sandbox is NOT a reliable persistent store across turns.** The translate module vanished from the sandbox between turns once (the shipped tarball was authoritative and already applied-green). Treat shipped tarballs + uploaded dumps as the source of truth; rebuild sandbox state from the payloads when a later cut needs it.

---

## 7. Cache-key preservation (HARD invariant) + the warm-cache gate

The materializer's whole economy is the content-addressed cache; a re-run is free because hits skip completed API/ffmpeg work. **Any changed key or path re-does all translation/synthesis/alignment/extraction/capture — burning API quota.** Namespaces, all **byte-identical to today**:

| Namespace | Key | Path |
|---|---|---|
| `translate` | `sha256(sourceText)` | `$SA_MEDIA_ROOT/.narrative-cache/translate/<sha>.json` |
| `audio` | `computeAudioCacheKey({text,voiceId,register,speedAlpha})` | shares `@sa/studio` `AudioCache` dir — studio iteration + batch must stay **one** warm cache |
| `align` | `sha256(audioBytes)` | `…/align/<sha>.json` |
| `video-audio` | `sha256(mp4Bytes)` | `…/video-audio/<sha>.wav` (align recomputes this exact key to find the WAV) |
| `anchors` | `sourceCardCacheKey` (source-card) / `overlayCacheKey(kind,source,mode)` (other) | `$SA_MEDIA_ROOT/anchors/<cacheKey>.png` |

**The warm-cache gate (G-2, built):** the MS-08 behaviour-preservation proof — re-materializing makes **0 provider / 0 ffmpeg calls**. Proven in the sandbox on `alignStage` through `runStages` with a counting `ctx.asr` and a real on-disk cache, across both zero-provider paths: (1) **warm cache** — a *fresh* IR (as a recompile emits) re-materialized against the warm disk cache → cache hits, 0 calls; (2) **idempotent re-run** — the same already-materialized IR re-run → the stage's already-done guard skips, 0 calls. Generalize to the full stage list at flip time; ship it inside the flip tarball's `verify.sh` as the live 0-API check.

**Fixture coverage gap:** the `002-loops-forever` reference is cartoon-only — it exercises `translate`/`audio`/`align` but NOT `video-audio` (no `audioSource:"video"` events) or `anchors`. A small **`video-human` fixture** (one speaker resolving to `species: video-human` with a recorded `.mp4`) is required to prove the `video-audio` branch for MS-08 (and RT lipsync). Author once, share. `002` cannot be retrofitted (no recordings).

---

## 8. Hard-won lessons (the recurring traps)

* **The full-CompiledEpisode fixture trap (#1, hit 3×: synth-07c, retime-07i, music-bed-07k).** A test builds a full strict `CompiledEpisode`/`CompiledMoment`/`meta`/`debug` the loose fake accepts but the real `.strict()` rejects. Fixes: narrow the fn input to a slice (retime); minimal `as unknown as CompiledEpisode` over the read surface (07k); or build `AudioEvent[]` fixtures when the core takes `audioTimeline` (synth/align/extract/translate — `AudioEvent` is well-mirrored).
* **Faithful-lint catches:** `cognitive-complexity > 15` (extract a helper); top-level `export *` collisions (only one stage barrel surfaces `loadDeps`/`processTimeline` — §2.2); `require-await` (a non-async fn returning a Promise; fakes use `()=>Promise.resolve(x)`); `no-duplicate-string` threshold 3 (hoist any literal appearing ≥3× to a const; template literals aren't flagged); `no-unnecessary-type-assertion` (`{} as MaterializeCtx` is flagged since ctx is all-optional → drop the cast, pass `{}`); the `no-unsafe-*` cascade when a module won't resolve (fix the resolution, not the symptoms).
* **Resolution gotchas:** a tsconfig `paths` edit via string-replace silently no-ops on a pretty-printed file → use JSON parse-modify-write; vitest resolves `@sa/*` workspace subpaths via the fake `package.json` `exports` map (a new subpath must be added there), NOT tsconfig paths.
* **Type guards** in tests: `(e): e is Extract<…,{kind:"x"}>` for discriminated-union filters.
* **Formatter drift:** the repo reformats applied files (Prettier) → byte-exact replace gates need a FROM-set or marker-append (§5).

---

## 9. resolve-overlays — the finding, Decision B, and the OV-portability scope

**The finding (live-bytes-confirmed).** `resolve-overlays` cannot become a `MaterializeStage` against the frozen IR. Evidence: the orchestrator's stage-4.5 comment states the emitted `overlayVisual` events carry *just* `resolvedPath`; `04-resolve` (`resolveOverlays`→`assignSourceCardContent`) attaches the source-card content (`outlet/title/authors/arxivId/handle/displayName/text/timestamp/avatar/theme/verified`) to `ResolvedOverlay`, and `05-emit` drops all of it but the path; the dumped v7 `OverlayVisualEventSchema` (§3) confirms only `overlayKind/resolvedPath/position/size/durationMs` survive. A post-compile stage thus has nothing to render a source-card *from*. `resolve-overlays` was also never a member of `runMaterializationStages` (§10) — it's a compile-path stage-4.5 step, structurally outside the flip. The screenshot/`ScreenshotPort`/`paper-anchor` capture route is **vestigial post-T6-pivot** (T6 made `paper-anchor` a thin `arxiv` source-card preset rendered via `@sa/image` SSR→PNG; capture is dead code).

**Decision B (operator, RECORDED):** make it portable by **enriching the IR** to carry the source-card content into `overlayVisual`, accepting one deliberate `SCHEMA_VERSION` bump **7 → 8**. (Rejected alternative A: leave it in the compiler as the effectful source-card sidecar — the overlay twin of the `07-emit-actions-json` dispute.)

**The OV-portability scope (`phase-ms-ov-*`):**
* **OV-1** — enrich `OverlayVisualEventSchema` in `@sa/episode-ir` with an optional `sourceCard?` sub-object (mirror the content fields above) + carry `source`/`overlayKind`; bump `SCHEMA_VERSION` 7→8.
* **OV-2** — `05-emit` copies the source-card content through (instead of dropping it). **Carry the `cacheKey` `04-resolve` already computed (`sourceCardCacheKey`); never recompute** — a drifted key burns quota and orphans the `anchors` cache.
* **OV-3** — port the stage into `src/resolve-overlays/` as a real `MaterializeStage<ResolveOverlaysStats>`: `run(ep,ctx)` walks `ep.stageTimeline.filter(kind==="overlayVisual")`, de-dupes by `cacheKey`, ensures `<mediaRoot>/<resolvedPath>` exists (source-card miss → `ctx.renderSourceCard` → write; sticker-image miss → fail-loud / warn under `allowPlaceholders`; capture vestigial); avatar data-URI resolution stays (fs from `ctx.mediaRoot`). Add `renderSourceCard?: RenderSourceCardFn` to `MaterializeCtx`; **never import `@sa/image`** (the orchestrator injects `renderArxivCard`/`renderXCard`). No IR mutation — returns stats, writes bytes. Tests narrow to a `stageTimeline` overlayVisual slice.
* **OV-4** — relocate the orchestrator's stage-4.5 call into the materializer's `runStages` (this finally makes `compile()` pure w.r.t. overlay bytes).
* **Cost & sequencing:** the 7→8 bump is a coordination event — it invalidates IR fixtures/goldens that embed the literal (`002`, `minimal-ir.json`, future `@sa/scene` goldens); content-addressed caches survive (keyed by content hashes, not version). Regenerate goldens in the same cut. **Gated on E6 settling** (schema-touching). **Acceptance:** episode-ir green at v8; `002`/`minimal-ir.json` regenerated to v8 + deep-equality-asserted; sandbox `resolveOverlaysStage` green over an overlayVisual fixture (source-card hit/miss, sticker hit/miss, avatar present/absent, empty=zero work); warm re-materialize = 0 render calls; `make verify-full` + a render of fixture 903.

---

## 10. The MS-08 flip (the load-bearing swap)

**What it does:** point the compiler's `runMaterializationStages` at the materializer's `runStages(ctx)` and retire the inline `05.x` stages. The current inline sequence (the order to preserve) is: **`05.4-narrate-code → 05.5-translate → 05.65-extract-video-audio → 05.6-synth → 05.7-align → 05.8-retime → 05.9-music-bed`.** (Note `05.4-narrate-code` is an E6 stage in this chain and is **not** in MS's original stage list — see the collision below.)

**HARD gate:** a warm-cache re-materialize of the reference episodes makes **0 API / 0 ffmpeg calls** (§7, G-2 generalized to the full list), and the IR is byte-identical pre/post flip. Needs the **`video-human` fixture** (002 is cartoon-only) and the **strict fake `CompiledEpisode`** (build from `minimal-ir.json`@7 + the dumped heavy schemas — §15).

**E6 collision (defer until E6 settles):** `05.4-narrate-code` and `resolve-code-blocks` are E6's hot edit zone (E6 is currently mid-flight on `phase-e6-paged-caption`: `BubbleDispatcher.tsx`, `core/captionPaging.ts`). Defer the flip until E6 lands + commits + a fresh `git` check + a fresh full-IR re-dump. Do not flip into a moving narrate-code.

---

## 11. MS-09 / MS-10

**MS-09** (after the flip): physically move the stages into `@sa/episode-materializer`; **migrate `apps/preview`** — it imports `runMaterializationStages` from `@sa/episode-compiler`; switch it to `@sa/episode-materializer` (package.json dep + tsconfig path + call-site grep `apps/preview/src`), **no re-export shim** (a compiler→materializer shim would violate the boundary MS-09 enforces); add a root `eslint.config.mjs` `no-restricted-imports` block scoped to `packages/episode-compiler/src/**` (forbid TTS/ASR/ffmpeg/Playwright/materializer-stage imports), + a `verify.sh` negative grep; **register the materializer tsconfig in the root STRICT `parserOptions.project` array** (or its `lint:ci` fails before any rule runs).

**MS-10** (optional, gated on Decision B-of-the-drafts): tighten stages from in-place mutation to an immutable/structural-sharing or typed-patch hand-off. The as-built returns stats + mutates in place (the drafts' "B1"); MS-10 is the "B2/B3" upgrade. Only if the operator wants it.

---

## 12. Disputed / out of scope

* **`07-emit-actions-json`** — an effectful CLI sidecar (disk I/O + `await import("@sa/studio/actions/loader") as {...}`), reached only from `cli.ts`, never from `compile()`. The drafts reclassified it from "pure" to effectful and recommend **leaving it in the compiler** (ring-fenced, its dynamic import grandfathered out of the boundary lint). Confirm with the operator; do not port it as part of MS. (Open follow-up: a future `StudioActionsPort` to make it in-memory-pure — deferred.)
* **Untouched:** the IR shape (except the OV 7→8 bump, §9); `content-collections.ts`; all renderers; `@sa/music`'s public API; `@sa/voice`'s `TTSProvider`/`ASRProvider` ports + adapters; cache *contents* and keys (preserved exactly); `compile()`'s `loadAllCharacters` character-bible read (left as a deterministic static-disk read — "pure enough" for v1; don't "fix" it into injection without cause); Temporal/durable-execution/job-queues; incremental/salsa-style compilation.

---

## 13. Open decisions

| Decision | Status / recommendation |
|---|---|
| Music-bed location (in `compile()` vs materializer stage) | **DONE** — it's a materializer stage (07j/k shipped); `compile()` shed the music-bed I/O |
| OV portability (A leave-in-compiler vs **B enrich-IR**) | **B, RECORDED** (§9) |
| Immutable vs in-place hand-off | OPEN — gates MS-10 only; ship in-place now |
| Boundary enforcement | recommend root `no-restricted-imports` + `verify.sh` grep (MS-09) |
| `07-emit-actions-json` scope | recommend leave in compiler; confirm with operator |
| `video-human` fixture | needed before the MS-08 0-API gate can prove `video-audio` |

---

## 14. Symbol reconciliation (external bindings — confirmed against source)

| Symbol | Source | Note |
|---|---|---|
| `TTSProvider`, `ASRProvider` (+ `TTSRequest`/`ASRRequest`/`AudioManifest`/`WordTiming`) | `@sa/voice/src/core/interfaces.ts` | reused verbatim as `ctx.tts`/`ctx.asr` |
| `RimeTTS` / `SpeechmaticsASR` | `@sa/voice/src/adapters/{tts-rime,asr-speechmatics}.ts` | implement the ports; ASR returns `durationSec`+`wordTimings` (seconds) |
| `DialectTranslator.translate → {rimeDialect,cleanDialect}` | `@sa/voice/src/services/translator.ts` | exactly `TranslatorPort`; `createNebiusTranslator()` wraps it (static import, lazy) |
| `routeVoice`, `loadAllCharacters`, `loadVoicePalette` | `@sa/studio/src/{voice/router,character/loader,voice/palette}.ts` | synth routing inputs |
| `AudioCache`, `synthOrCache`, `computeAudioCacheKey` | `@sa/studio/src/preview/{audio-cache,synth-or-cache,cache-key}.ts` | the `audio` namespace MUST share these (§7) |
| `loadManifest/saveManifest/pickTrack/recordUse`, `MusicManifest`, `MusicManifestEntry` | `@sa/music/src/*` | injected into `createMusicBedStage(library)`; the old `SaMusicApi` shadow is gone |
| `CompiledEpisode`, `CompiledEpisodeSchema`, `CompilerWarning`, `SCHEMA_VERSION`(=7), `secToMs`, `toWordTimingsMs` | `@sa/episode-ir/src/{schema,constants,timing}.ts` | the seam |
| `ResolvedMoment`, `ResolvedOverlay`, `overlayCacheKey(kind,source,mode)`, `sourceCardCacheKey`, `CARD_STYLE_VERSION`(="2") | `@sa/episode-compiler/src/stages/04-resolve.ts` | OV reads/imports these — never reimplement the keys |
| `captureScreenshot` | `@sa/image/src/index.ts:96` | **CONFIRMED exported** — but vestigial on the source-card route (§9) |
| `renderArxivCard`/`renderXCard` | `@sa/image` | injected as `ctx.renderSourceCard` (OV-3); never imported into the materializer |

---

## 15. Sequencing & next actions

**Done:** the audio/dialect chain (synth·align·extract·retime·music-bed·translate) ported and live-green; the G-2 warm-cache gate built in the sandbox.

**Non-E6 groundwork available NOW (touches no E6 file, no schema bump):**
1. **Build the strict fake `CompiledEpisode`** from `minimal-ir.json`@7 + the heavy schemas. The heavy zod bodies were located but not dumped field-by-field — before building it, dump them:
   ```sh
   {
   for s in DebugSummary CoverConfig CtaConfig EpisodeMeta ResolvedVisual ResolvedCharacter; do
     echo "----- $s -----"
     F=$(grep -rl "${s}Schema" packages/episode-ir/src | head -1)
     L=$(grep -n "export const ${s}Schema" "$F" | head -1 | cut -d: -f1)
     sed -n "${L},$((L+40))p" "$F"
   done
   echo "----- minimal-ir.json (current) -----"; cat packages/episode-ir/tests/fixtures/minimal-ir.json
   } > /tmp/sa_ir_bodies.txt 2>&1
   ```
2. **Generalize G-2** to the full stage list once the strict fake exists (counting `tts`/`asr`/`extractor`/`renderSourceCard` ports; double `runStages`; assert pass-2 = 0 calls).
3. **Spec the `video-human` fixture** (recon how fixture 902 authors `audioSource:"video"`).

**Gated on E6 landing + commit + fresh git:** the `phase-ms-ov-*` cuts (OV-1..OV-4, the 7→8 bump + golden regen — §9), then the IR-preserving MS-08 flip (§10), then MS-09, then optional MS-10.

**First moves for a fresh Claude:** (1) read §1 + §2 (build to the as-built, not the drafts); (2) `git log --oneline -15`, `git status`, `grep -c . .sa-applied-tarballs.log` (separate pastes); (3) `grep SCHEMA_VERSION packages/episode-ir/src/constants.ts` and treat it authoritative (expect 7); (4) confirm whether E6 has settled before any flip/OV cut; (5) for any cut, request the exact source bytes first, prove red→green in the sandbox, ship one tarball, await `verify-full`.

---

## 16. Verify-before-trust (re-grep on the live branch; reality wins)

* `SCHEMA_VERSION` (constants.ts) — expect **7**; freeze it.
* The heavy zod bodies (DebugSummary/Cover/Cta/EpisodeMeta/ResolvedVisual/ResolvedCharacter) — dump before the strict fake (§15).
* `apps/preview` call sites — `grep runMaterializationStages apps/preview/src` before MS-09.
* `@sa/image` `captureScreenshot` — confirmed exported, but vestigial; the live render*Card exports are what OV injects.
* E6 git state — must be settled + committed before the OV bump or the MS-08 flip.
* The sandbox is not persistent across turns — rebuild from shipped payloads when a later cut needs prior modules.

*End — Phase MS Master Implementation Guide. Build to §2 (as-built), not the Rev 1/2/3 drafts. The three load-bearing facts: `SCHEMA_VERSION = 7` (one deliberate 7→8 bump for OV); cache-key preservation proven by a warm 0-API re-materialize; the flip waits for E6.*
