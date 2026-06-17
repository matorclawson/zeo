# SOW — Phase MS · Materializer Split — Master Implementation Guide **Rev D (MS-09 Closeout)**

**Status:** 🟢 **COMPLETE.** The `@sa/episode-compiler → @sa/episode-materializer`
split is finished, structural, and enforced. The compiler is pure and locked; the
materializer owns every effect and the materialize CLI; the dependency points the
right way. **Supersedes Rev C** as the authoritative MS record. SOW Rev 24 still
governs everything outside MS.

**What changed vs Rev C:** Rev C left the flip + MS-09 boundary as *plan* with one
named open question ("where does music-bed run? re-confirm before the flip"). All
of it is now **shipped and live-green on the operator's tree** across four
idempotent tarballs, each proven red→green in a faithful sandbox, applied, and
passed through `make verify-full`. The music-bed question is **resolved** (§6). The
MS-08 warm 0-API/0-ffmpeg HARD gate is **observed closed** on episode `001` (§3).

**Repo:** `sovereignagents-platform`, branch `feat/54-arxiv`. npm workspaces, zod
4.x, TypeScript 5.8.x, Node v24 (operator) / v22 (sandbox). macOS, operator
riverar/rodrivera, two identical checkouts (`/Users/rodrivera/repos/…`,
`/Volumes/RodStorage/…`). **Live tree wins over this doc; re-grep before trusting.**

**Goal (achieved):** make `compile()` pure by extracting every effectful step into
`@sa/episode-materializer`, **without changing the IR** (`SCHEMA_VERSION` stayed 8
throughout — no MS bump), then *enforce* the purity so it can't regress.

---

## 0. The one diagram — final achieved architecture

```
 source.md ──compile() (PURE)──► IR ──materialize() (EFFECTFUL)──► IR′ ──► renderers
            @sa/episode-compiler       @sa/episode-materializer
            stages 01..06              composition root + 6-stage chain + music-bed + the CLI
            ▲ LOCKED: no-restricted-imports forbids adapters/preview/materializer/music
            └────────────── depends on nothing effectful ──────────────┘
                                       │
                 @sa/episode-compiler/debug-summary (subpath) ◄── materializer depends on compiler

 dependency edge:  @sa/episode-ir  ◄─  @sa/episode-compiler  ◄─  @sa/episode-materializer
                    (types)            (pure base)               (effects + CLI)     one-directional, no cycle
```

`compile()` (01-parse … 06-debug-summary) emits a `CompiledEpisode` with empty
`wordTimings` and no media. `materialize()` runs after and mutates the IR in place —
music bed, narrate-code, translate, extract-video-audio, synth, align, retime.
Both arrows now live in their correct package, behind a clean stage contract, with
the boundary enforced by lint + a verify grep.

---

## 1. Cut ledger — what shipped (chronological; tarball name = ground truth)

The operator's `.sa-applied-tarballs.log` records the applied sequence. Each tarball
was proven red→green in a faithful sandbox built from live bytes, applied via
`install.sh`, checked by `verify.sh`, and passed `make verify-full`.

| # | Tarball | sha256 (head) | What it did |
|---|---|---|---|
| 0 | `phase-ms-10-flip` | `beb5f3c8932446…` | **The flip.** `05-materialize.ts` became the composition root delegating to the materializer's `runStages([narrate-code, translate, extract-video-audio, synth, align, retime], ctx)`; six inline `05.x` stage files deleted; `compose-materialize.test.ts` added. SCHEMA_VERSION held at 8. (Prior arc; committed `337518195`.) |
| 1 | `phase-ms-09a-relocate` | `ddecf3923c0a9d…` | **Relocate the composition root.** Materializer gained the real `materialize()` (replacing the MS-05 identity skeleton) + tsconfig paths for `@sa/voice/adapters/*` + `@sa/studio/preview`; the `compose-materialize` test moved over. Compiler deleted `05-materialize.ts`, dropped the `runMaterializationStages` export; `cli/materialize.ts` + `apps/preview/.../materialize-one.ts` re-pointed to `materialize` from the materializer. **Compiler now imports zero TTS/ASR/AudioCache code.** |
| 2 | `phase-ms-09-cut2-musicbed` | `5a4a74f8e92358…` | **Music-bed → materialize; `compile()` pure of music.** Composition root constructs the `@sa/music` library (one `as unknown as MusicLibrary` cast at the wiring boundary) and inserts `createMusicBedStage` **first** in the chain; `skipMusicBed` option added, **apps/preview passes it** (its per-voice slice must not persist manifest writes). Orchestrator dropped `runMusicBedStage`; compiler deleted `05.9-music-bed.ts` + its `@sa/music` dep/paths + the stale eslint dynamic-import block. |
| 3 | `phase-ms-09b-cli-boundary` | `2c820138a46c00…` | **Capstone — move CLI, flip dep, lock boundary.** Materialize CLI moved into the materializer (imports `buildDebugSummary` via the new `@sa/episode-compiler/debug-summary` subpath export). **Dependency flipped:** compiler dropped `@sa/episode-materializer`; materializer now depends on the compiler. Installed the `no-restricted-imports` boundary on `episode-compiler/src/**` + a `verify.sh` negative grep. Makefile re-pointed to the new CLI path. |

All tarballs: deterministic (`tar --sort=name --mtime='UTC 2020-01-01' --owner=0
--group=0 --numeric-owner`), idempotent appliers (parse-modify-write JSON,
importer-gated deletes, marker/content-gated edits, one `.bak` per file), guarded
(cuts 2–3 refuse to apply unless the prior cut is present).

---

## 2. The achieved architecture (authoritative)

**Compiler `@sa/episode-compiler` — the PURE base.**
- Emits IR; imports nothing effectful. Legit (grandfathered) imports only:
  `@sa/studio/character` (voice canon, compile-time), `@sa/studio/actions/*`
  (stage 07's dynamic loader), `@sa/image/*`, `@sa/episode-ir`.
- Exposes `@sa/episode-compiler/debug-summary` → `./src/stages/06-debug-summary.ts`
  (that module imports only `@sa/episode-ir`, so consumers don't drag in
  `@sa/image`/`shiki`). Exports map still carries `.` and `./errors`.

**Materializer `@sa/episode-materializer` — the EFFECTFUL layer.**
- Owns `materialize()` (the composition root: wires `RimeTTS`/`AudioCache`/
  `SpeechmaticsASR` + repo/media paths into a `MaterializeCtx`), the full stage
  chain, the music bed, and the materialize CLI (`src/cli/materialize.ts`).
- The chain, in run order: **music-bed → 05.4-narrate-code → 05.5-translate →
  05.65-extract-video-audio → 05.6-synth → 05.7-align → 05.8-retime.** Music-bed is
  first so retime (which always re-anchors the music exit) lands the fade on the
  measured duration (§5). Each stage is gated by a `skip*` option.
- Depends on `@sa/episode-compiler` (for `buildDebugSummary`), `@sa/episode-ir`,
  `@sa/voice`, `@sa/studio`, `@sa/music`.

**Dependency direction:** `@sa/episode-ir ← @sa/episode-compiler ← @sa/episode-materializer`.
One-directional, no cycle. Each package can now grow independently: the compiler
can add validate/emit stages with no risk of pulling in TTS/ASR/ffmpeg; the
materializer can add adapters/effects without touching the compiler.

**The lock (two layers, both proven to fire):**
1. **ESLint** `@typescript-eslint/no-restricted-imports` on
   `packages/episode-compiler/src/**` forbids `@sa/voice/adapters*`,
   `@sa/studio/preview*`, `@sa/episode-materializer*`, `@sa/music*`. Grandfathers
   (never blocked): `@sa/studio/character`, `@sa/studio/actions/*`,
   `@sa/voice/core`, `@sa/voice/services/*`, `@sa/image/*`, `@sa/episode-ir`.
   Enforced by `lint:ci` (`--max-warnings=0`). Verified: raises exactly 4 errors on
   the 4 forbidden surfaces, 0 on grandfathered imports, scoped to compiler src only.
2. **`verify.sh` negative grep** — strips `//` comments, then greps
   `from`/`import()`/`require()` of the forbidden surfaces. Catches **dynamic**
   imports the lint misses. Verified to catch a real injected `RimeTTS` import and
   pass once removed (and to ignore the doc-comment mentions that tripped an earlier
   naive grep — see §9).

---

## 3. Proof of correctness (sandbox + live)

**Per-cut, red→green in faithful sandboxes** (real internal layout, real bytes,
strict eslint): materializer `tsc` clean · vitest green · STRICT lint clean on
every changed file; compiler + apps/preview `tsc` clean against the real
`materialize()` signature and the `debug-summary` subpath. The `as unknown as
MusicLibrary` cast was proven STRICT-clean *and* that a cast-free assignment fails
on all four functions (return-side nullability + argument-side `moods`/`intensity`
enums) — the port's design intent.

**Full emulations** of each applier on faithful repos: `--check` → apply →
idempotent re-apply; file-state assertions; importer-gated-delete safety (a real
importer blocks the delete); JSON reserialize preserves `extends`/`include`/`exports`.

**Live gate, on the operator's tree, all four cuts:** `make verify-full` green.
Materializer 127 tests, compiler 92 tests (incl. `compile-002` snapshot +
`determinism`) — **all green; the 002 snapshot never moved** (music-bed was always a
no-op on 002's authored music, so removing it from `compile()` left compile output
byte-identical).

**The MS-08 HARD gate — observed closed.** `make episode-materialize
episode=001-memory-architecture` ran the relocated CLI end-to-end:
- **Warm: 0 API / 0 ffmpeg.** Every stage all-cache-hits (translate 8/8, synth 8/8
  0 Rime calls, align 8/8 0 Speechmatics calls, extract 0, narrate 0). Total **26ms**.
- **Byte-identical music exit.** The materialized IR has music `exit.startMs = 30400`
  = `31600 − 1200` (`totalDurationMs − exit.rampMs`), i.e. `patchMusicExits`
  re-anchored the fade to the measured duration after retime (14.1s → 31.6s). The
  music-bed-first ordering's byte-identity argument, confirmed on real bytes.
- `schemaVersion: 8`, `allAudioFilesPresent: true`, `musicEntersHaveExits: true`,
  `musicEvents: 2`, `warnings: []`.

This is the warm re-materialize formality Rev C/§10 tracked as the open MS-08 gate;
it passed incidentally through the relocated chain, so the gate is closed.

---

## 4. IR ground truth — v8 (unchanged by MS)

`SCHEMA_VERSION = 8` throughout; **MS made no bump.** `CompiledEpisodeSchema` top
shape unchanged (7 fields). The relocation/music-move/CLI-move are all
behaviour-preserving: same code, same call order (modulo music-bed's new home,
which retime patches to identical final bytes), same IR. The episode `001` IR
(`generatedAt 2026-06-11`) is the live witness: 10 moments, 8 voice events, music
enter@0 / exit@30400, all invariants green.

---

## 5. Music-bed byte-identity — the mechanism (resolved finding)

The byte-identity of Cut 2 rests entirely on `retime/stage.ts`:
- `patchMusicExits(audioTimeline, newTotal)` **unconditionally** sets every music
  `exit.startMs = max(1, newTotal − rampMs)`.
- `retimeAudioEvent` re-anchors the music `enter` to its moment start (moment 0 → 0).

So wherever music-bed places the bed (it emits `enter@0` / `exit@(estTotal−ramp)` off
the still-estimated duration, exactly as old `compile()` did), retime overwrites both
endpoints to the measured-duration positions. Running music-bed **first** (before
retime) reproduces the old `compile()`+retime result exactly, and preserves the old
"persist the manifest regardless of a later stage failure" semantics. On
`--skip-retime` paths (preview), both old and new leave the exit at `estTotal−ramp` —
also identical, which is *why* preview must `skipMusicBed` (its per-voice slice would
otherwise persist `recordUse`/`saveManifest` writes and push events into a throwaway
array).

---

## 6. Resolved open questions from Rev C

- **"Where does music-bed run today?"** (Rev C §0/§10 blocker) — **RESOLVED.** It ran
  in `compile()` via `orchestrator.ts → runMusicBedStage(episode)`, *not* in
  `runMaterializationStages`. Cut 2 moved it into `materialize()` (first in chain)
  and removed it from `compile()`. The materializer's `music-bed/` module (built
  MS-07j/k, previously dangling/unwired) is now wired by the composition root.
- **Six-stage chain order** (Rev C §0 "re-confirm synth/extract ordering at flip") —
  **CONFIRMED** against live bytes: narrate-code → translate → extract-video-audio →
  synth → align → retime (extract before synth).
- **Strict fixture regression** (Rev C §6, `phase-ms-08-test-support-fix-2`) —
  **RESOLVED on the tree**: `strict-episode.test.ts` (5) is green in the live
  materializer run, i.e. the strict fixture parses against v8.

---

## 7. Doctrine that carried the work (reaffirmed)

1. **Live bytes beat docs and plan.** Every anchor pinned against a requested exact
   dump before cutting. Rev C's own "music-bed not in runMaterializationStages" note
   was right; the older guides were wrong — bytes settled it.
2. **One idempotent `.tar.gz` at a time, each independently green** (typecheck +
   `lint:ci --max-warnings=0` + test + `make verify-full`) before the next.
3. **Prove red→green in a faithful sandbox, then emulate the installer end-to-end**
   (check → apply → idempotent re-apply → gated-delete safety) before packaging.
   Emulation caught real applier bugs each cut (non-idempotent block-delete;
   comment-vs-import false positives; delete-ordering) — that step paid for itself.
4. **Deterministic tars + idempotent, guarded installers + `.bak` once + breadcrumb.**
5. **Minimal blast radius, no shims.** No re-export shim was allowed (it would
   re-introduce the wrong-direction dep), so each cut migrated all consumers atomically.

---

## 8. Current situation & what remains

**MS proper is done.** Nothing in the compiler/materializer split is outstanding.

**To finish landing Cut 3 (operator housekeeping):**
- `make verify-full` (already green per the live run).
- Sweep backups: `find . -name '*.sa-ms09a.bak' -o -name '*.sa-ms09c2.bak' -o -name '*.sa-ms09b.bak' | xargs rm -f`
  (the ms09b sweep also empties `packages/episode-compiler/src/cli/`, which then
  disappears from git — git doesn't track empty dirs).
- Commit the three cuts. Cut 3's fileset (separate from unrelated working-tree changes):
  `packages/episode-materializer/src/cli/materialize.ts` (new),
  `packages/episode-materializer/{package.json,tsconfig.json}`,
  `packages/episode-compiler/{package.json,tsconfig.json,src/index.ts}`,
  `packages/episode-compiler/src/cli/materialize.ts` (deleted),
  `Makefile`, `eslint.config.mjs`.

**Optional / independent (NOT required for the split; carry forward):**
- **OV 8→9** (Rev C §9, OV-1..OV-4) — resolve-overlays portability: add optional
  `sourceCard?` to `OverlayVisualEventSchema`, bump 8→9 (additive), carry the content
  through `05-emit` + the existing `sourceCardCacheKey`, then port to a
  `MaterializeStage` (`ctx.renderSourceCard`, never import `@sa/image`). Independent of
  the split; still open. Golden regen must start from live v8 (preserve `seed`).
- **video-human live fixture** (Rev C §8) — `recordings/rod/intro.mp4` +
  `closing.mp4` still missing; blocks only the *video-overlay* end-to-end proof
  (001 has no video targets, so MS-09 was unaffected). Operator provides the clips,
  then materialize twice for that path's warm proof.
- **Phase-3 voice-palette audition** — the live run emits `[voice-palette] narrator-v1
  has 6 unfilled voiceIds`. Pre-existing, unrelated to MS (the palette *manifest*
  backlog; routing itself resolves voices fine, as 001's debug shows). A different
  program's concern.

---

## 9. Verify-before-trust — new lessons from this arc

- **Comment text is not code.** A naive negative grep / importer scan matched module
  names inside `//` doc-comments (the relocated file's header path; an index.ts usage
  example). Two near-misses, both caught in emulation. Fix pattern: anchor on
  `from "…"` / `import(…)` / `require(…)`, or strip `//` comments before grepping.
  Applied to both the gated-delete importer scan and `verify.sh`.
- **`--check` is a dry run, not the post-apply state.** Importer-gated deletes report a
  conservative `KEEP` under `--check` because the import-removal edits are
  previewed-not-applied; the real apply re-points first, then deletes. Documented in
  each README so the operator isn't alarmed.
- **A `.bak` keeps a "deleted" dir non-empty.** Expected; git ignores empty dirs, so
  it resolves on commit + sweep. Not a failure.
- **The cast was necessary, not lazy.** `@sa/music`'s Zod-inferred types are wider on
  the return side (nullable fields) and narrower on the argument side (`moods`/
  `intensity` enums) than the `MusicLibrary` port — no single port shape satisfies
  both directions, so the single boundary `as unknown as` cast is the design, and it's
  runtime-safe (the core reads only `id`/`file`/`credit`/`durationSec`/`moods`).

---

## 10. Next actions

1. Operator: sweep `.bak`, commit the three cuts (Cut 3 fileset in §8).
2. (Optional) OV-1 (8→9) against `makeStrictEpisode()@8`, then OV-2/3/4.
3. (Optional, when clips land) the video-human warm proof.
4. (Separate program) the voice-palette audition for `narrator-v1`.

**MS is closed.** Compiler pure and protected; materializer owns every effect; the
dependency points the right way; the IR never moved off v8.
