# @sa/music — Package Summary

## CARD
- Package: `@sa/music` · Path: `sovereignagents-platform/packages/music`
- Kind: library
- Size: ~255 lines / 5 source files (`index.ts`, `types.ts`, `manifest.ts`, `picker.ts`, `recordUse.ts`) · Tests: yes (`src/index.test.ts`) · Golden/snapshot fixtures: no (in-code fixtures only)
- Maturity (one word): solid
- Purity: mixed — `src/manifest.ts` does filesystem IO; selection/record logic is pure with injectable RNG/clock
- Defines brand/content facts here? yes — music mood vocabulary (6 values) and intensity levels (3 values)
- Most load-bearing thing it provides: `pickTrack` — mood + minimum-duration filtered track selection
- Top risks / smells: `tsup` in devDependencies but `build` is a no-op `echo`; `intensity` stored/recorded but never read in selection; `saveManifest` temp filename uses non-injectable `process.pid`/`Date.now()`

## 1. One line
A library that loads/saves a JSON manifest of review-approved music tracks, picks one by mood and minimum duration (with anti-repeat and least-used spreading), and records that a track was used.

## 2. What it is
`@sa/music` manages a "manifest" — a single JSON file (`{ version, tracks[] }`) that is the source of truth for an approved music library, where each track carries mood tags, intensity, duration, license, and usage history. It exposes filesystem read/write for that manifest, a pure track-picker that filters by mood and required duration then spreads usage across the library, and a pure function to record a track's use. "Mood" here is a categorical tag drawn from a fixed vocabulary; "anti-repeat" means avoiding the track used in the immediately previous episode.

## 3. Public surface — what it exposes / what it can do
Everything is re-exported through the barrel `src/index.ts` (`export * from` the four modules).

Manifest IO (`src/manifest.ts`):
- `loadManifest(manifestPath: string): Promise<MusicManifest>` — reads file, `JSON.parse`, validates via zod (throws on schema mismatch).
- `saveManifest(manifestPath: string, manifest: MusicManifest): Promise<void>` — validates, then atomic write (temp file + `rename`), creating parent dirs.
- `emptyManifest(): MusicManifest` — returns `{ version: 1, tracks: [] }`.

Selection (`src/picker.ts`):
- `pickTrack(manifest: MusicManifest, options: PickTrackOptions): PickTrackResult` — the core selection function.
- `NoMatchingTrackError` — `Error` subclass carrying `mood` and `durationSec`; thrown when the mood+duration filter is empty.
- `interface PickTrackOptions` — `mood`, `durationSec` (required min), optional `previousEpisodeSlug`, optional `random` (RNG override).
- `interface PickTrackResult` — `track`, `candidatesCount` (passed mood+duration filter), `filteredByAntiRepeat`.

Usage recording (`src/recordUse.ts`):
- `recordUse(manifest: MusicManifest, options: RecordUseOptions): MusicManifest` — returns a new manifest with the target track's `uses` incremented and `lastUsedAt`/`lastUsedEpisode` set; pure, does not mutate; unchanged if `trackId` absent.
- `interface RecordUseOptions` — `trackId`, `episodeSlug`, optional `timestamp`.

Types & vocabulary (`src/types.ts`):
- `MUSIC_MOODS` — const tuple of 6 moods.
- `MusicMoodSchema` / type `MusicMood` (zod enum over `MUSIC_MOODS`).
- `MusicIntensitySchema` / type `MusicIntensity` (`"low" | "medium" | "high"`).
- `MusicManifestEntrySchema` / type `MusicManifestEntry` — per-track shape.
- `MusicManifestSchema` / type `MusicManifest` — `{ version: 1, tracks: MusicManifestEntry[] }`.

## 4. Dependencies
- Internal (workspace) packages: none observed — no `@sa/*` imports anywhere in `src/`.
- Notable external: `zod` ^3.23.0 — the only runtime dependency; used for all schema definitions and validation in `src/types.ts` / `src/manifest.ts`.
- Declared-but-unused: `tsup` ^8.0.0 (devDependencies) — no import observed and the `build` script is `echo` (no build step). (`@types/node`, `typescript`, `vitest` are all used: node builtins, `tsc --noEmit`, and the test suite respectively.)
- Which packages consume this one is not visible from here — see §9.

## 5. Internal structure
- `src/index.ts` — barrel; re-exports `types`, `manifest`, `picker`, `recordUse`.
- `src/types.ts` — zod schemas plus the mood/intensity vocabularies.
- `src/manifest.ts` — filesystem load/save and `emptyManifest`; the only effectful module.
- `src/picker.ts` — `pickTrack`, `NoMatchingTrackError`, and unexported helpers `filterByMoodAndDuration`, `applyAntiRepeat`, `pickLeastUsed`.
- `src/recordUse.ts` — pure usage recorder.
- `src/index.test.ts` — vitest suite covering picker, recordUse, and IO round-trips.
- `package.json` / `tsconfig.json` / `README.md` — config and docs. `package.json` ships TS source directly (`main`/`types`/`exports` all point at `./src/index.ts`; "source-first pattern" per the `build` echo); `tsconfig.json` sets `outDir: ./dist` but typecheck is `tsc --noEmit`, so `dist` is never emitted.

## 6. State & maturity
- Purity: mixed.
  - Filesystem (`src/manifest.ts`): `fs.readFile`, `fs.writeFile`, `fs.mkdir`, `fs.rename` — imported from `node:fs` and called directly; the target path enters as the `manifestPath` parameter.
  - Clock/process (`src/manifest.ts`): `Date.now()` + `process.pid` build the temp filename in `saveManifest` — called directly, not injectable.
  - Clock (`src/recordUse.ts`): `new Date().toISOString()` is the default timestamp — injectable via `options.timestamp`.
  - Randomness (`src/picker.ts`): `Math.random` is the default RNG — injectable via `options.random`.
  - `picker.ts` and `recordUse.ts` are otherwise pure (no mutation; `recordUse` builds a new manifest).
- Determinism: nondeterministic inputs are `Math.random` (picker.ts, overridable via `random`), `new Date()` (recordUse.ts, overridable via `timestamp`), and `Date.now()`/`process.pid` (manifest.ts temp filename, NOT overridable). Tests inject deterministic `random` (e.g. `() => 0`, `() => 0.99`, `() => 1.0`) and a fixed `TEST_TIMESTAMP`. No golden/snapshot fixtures; assertions are direct unit checks plus a save/load round-trip.
- Solid / production-looking: full zod validation on load and save; atomic write via temp-file + `rename` with `mkdir -p`; non-mutating `recordUse` (a test asserts the input is unchanged); defensive index clamping in `pickLeastUsed` plus an explicit invariant-violation throw; anti-repeat with documented fallback to the full pool; tests cover edge cases including `random()===1.0` and anti-repeat emptying the pool.
- Stubbed / placeholder / WIP: `build` script is `echo '@sa/music: no build step (source-first pattern)'` (package.json).
- Dead / suspicious / duplicated: `intensity` is defined in the schema, set in fixtures, and recorded, but the picker never reads it — selection uses only `moods` and `durationSec`. The README "Future" section confirms intensity "is recorded but not used in selection."
- Notable TODO/FIXME/HACK comments: None observed.

## 7. Hardcoded facts, versions & contracts
- Brand/content facts:
  - DEFINED HERE — `MUSIC_MOODS = ["calm-explainer", "curious-exploring", "playful", "contemplative", "triumphant", "urgent"]` (src/types.ts).
  - DEFINED HERE — intensity vocabulary `["low", "medium", "high"]` (src/types.ts).
- User-facing copy/strings:
  - DEFINED HERE — error message `No music tracks match mood "${mood}" with duration >= ${durationSec.toFixed(1)}s` (src/picker.ts).
  - DEFINED HERE — build echo string `@sa/music: no build step (source-first pattern)` (package.json). (Neither is clearly end-user-facing.)
- Versions:
  - DEFINED HERE — package `version` `0.1.0` (package.json).
  - DEFINED HERE — manifest schema version `version: z.literal(1)` (src/types.ts); `emptyManifest()` emits `version: 1`.
- Path/filename contracts:
  - DEFINED HERE — atomic-write temp pattern `${manifestPath}.tmp-${process.pid}-${Date.now()}` (src/manifest.ts).
  - Documented convention (README, not enforced in code) — manifest lives at `$SA_MEDIA_ROOT/music/manifest.json`; the code instead takes `manifestPath` as a parameter.
  - Test-only — fixtures set the `file` field to `music/library/${id}.mp3` (src/index.test.ts); this pattern does not appear in production code.
  - Referenced but absent — `manifest-pending.json`, `scripts/music-tag.mjs`, `music-review.mjs` (comments in src/types.ts and README); none exist in this package.

## 8. Local glossary
- manifest — the JSON library file, shape `{ version: 1, tracks: MusicManifestEntry[] }`.
- mood — a categorical tag from `MUSIC_MOODS`; a track must have at least one (`moods` array, `.min(1)`).
- intensity — `low`/`medium`/`high`; recorded per track but unused in selection.
- anti-repeat — excludes candidates whose `lastUsedEpisode === previousEpisodeSlug`; falls back to the unfiltered candidates if that empties the pool.
- least-used spreading — within the surviving pool, prefer tracks with the minimum `uses`, breaking ties by uniform random.
- episode / slug — an identifier for a usage occasion; stored as `lastUsedEpisode` and passed as `episodeSlug`/`previousEpisodeSlug`.
- source-first pattern — shipping `./src/index.ts` directly as `main`/`exports` with no compiled build (per the no-op `build` script).

## 9. Unknowns / not visible from here
- Which packages consume `@sa/music` — not visible.
- `$SA_MEDIA_ROOT`, `manifest-pending.json`, `scripts/music-tag.mjs`, `music-review.mjs`, and "the compiler's frontmatter `mood` field" — referenced in comments/README but defined outside this package.
- "Nebius" (named in a src/types.ts comment about `music-tag.mjs`) — external, unexplained here.
- How a track's `file` path is resolved to an actual audio file on disk, and where audio lives — not visible.
- The shape/behavior of `zod` beyond standard usage — external dependency.
- Whether the README "Future" items (SFX manifest, intensity-aware picking, multi-cut selection for episodes >90s) exist anywhere — not present in this package.
