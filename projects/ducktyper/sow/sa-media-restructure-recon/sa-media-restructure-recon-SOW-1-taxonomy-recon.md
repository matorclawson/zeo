---
project: ducktyper
sow: sa-media-restructure-recon
rev: a
n: 1
schema_rev: 17
incarnation: e8c965a2
created: 2026-08-21
updated: 2026-08-21
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot-desktop
last_head_sow_repo: 247602e
last_head_work_repo: 507b8bc
issue_first: true
requested_by: "operator directive 2026-08-21 (SA_Media navigability complaint, via Master dispatch)"
ledger:
  - claim: sa-media-top-level-classified-by-real-contents
    state: FINDING
    commit: (this file's own commit)
    check: "none — direct filesystem read of $SA_MEDIA_ROOT (read-only, no writes), see Part 1 table below"
  - claim: cost-x-cardinality-matrix-built-per-asset-type
    state: FINDING
    commit: (this file's own commit)
    check: "none — classification judgment against operator's two named axes, see Part 2 table below"
  - claim: path-construction-call-sites-enumerated
    state: FINDING
    commit: (this file's own commit)
    check: "grep -rn SA_MEDIA_ROOT packages/*/src apps/*/src → cross-checked against direct file reads at the file:line citations in Part 3 below"
  - claim: four-independent-cache-key-schemes-found-inconsistent-by-construction
    state: FINDING
    commit: (this file's own commit)
    check: "none — read packages/cast-art-pipeline/src/core/cache.ts, packages/episode-materializer/src/synth/cache-key.ts, packages/episode-materializer/src/narrate-code/cache-key.ts, packages/episode-compiler/src/stages/04-resolve.ts:687-742 directly (plus chiptune-adapter.ts's bedCacheKeyFor call site); all sha256-hex, zero shared module, four different field-join delimiters (space / pipe / NUL / unicode-info-separator), documented fragility on one (synth/cache-key.ts:5-12)"
  - claim: git-tracked-hardcoded-absolute-sa-media-path-found
    state: FINDING
    commit: (this file's own commit)
    check: "git grep -n 'Documents/SA_Media' -- '.episode-cache/*' → 28 tracked files, sample at .episode-cache/fixture-advanced-bubble-stress.audio-report.json:4-5"
  - claim: taxonomy-proposal-drafted
    state: FINDING
    commit: (this file's own commit)
    check: "none — design proposal for Master/Sparring review, not yet implemented; see Part 5 below"
---

## Why this exists

Operator looked at `$SA_MEDIA_ROOT` (`/Users/rodbot/Documents/SA_Media`, this machine) and found it
"grown organic and chaotic." Concrete trigger: a single comic-slides episode
(`975-rasa-local-global-tools`) has **six** `-old`/`-oldN` render directory variants sitting side by
side with no canonical un-suffixed name among them — confirmed on disk (Part 1). Master dispatched
this stream for **read-only recon and a taxonomy proposal only** — no code changes, no file moves, no
migrations, nothing under `$SA_MEDIA_ROOT` touched. This SOW records that recon. Master files the
actual ruling/charter after Sparring's design review.

Two explicit operator-named axes govern the proposal:
1. **Cost class**: free-to-regenerate-from-source (renders) vs. real-money (paid external API: TTS
   voice) — with an explicit chiptune carve-out: the WAV is free to regenerate from its own IR, but
   the IR (`grid.json`/`bed.mid`) should be kept if it cost real effort.
2. **Cardinality class**: single-source-of-truth (canonical, never duplicated) vs.
   iterate-and-compare (many variants expected, growing without bound).

Also explicitly named: a real home for **external/inserted images** (e.g. the Karpathy avatar used
in a tweet-card component) distinct from the studio's own character art; a **timestamp-prefix**
(`YYYYMMDDHHMMSS-`) convention on every rendered artifact directory so freshness is legible without
checking mtimes; and an explicit **non-goal**: this work must not touch, block on, or require
RULING-348 (comics pulp-cover), RULING-349 (HUD cover-contract+content-engine), or RULING-350
(episode staging/cinematography) — all three are filed and unbuilt; this restructure is
infrastructure-only.

## Part 1 — Top-level directory census (real contents, sampled directly, sizes via `du -sh`)

Confirmed top-level list by direct `ls`/`find` of `$SA_MEDIA_ROOT` (differs slightly from the
prompt's own working list: `render-diagnostics` exists on disk and is NOT in the prompt's
enumeration; `covers`, `comic-slides`, `hud`, `episodes`, `comics`, `videos`,
`covers-v3-phase23-batch`, `covers-palette-f1-prime-delta-sample*` are all **subdirectories of
`renders/`**, not top-level siblings, as the prompt's phrasing could be read to imply):

| Dir | Size | Real contents (sampled) | Reads/writes (code) |
|---|---|---|---|
| `anchors/` | 1.4M | Hash-named PNGs (`<cacheKey>.png`, sha256 hex) + 2 literal `harness-*.png` fixtures | Written/read by `episode-visuals` PaperAnchor/StickerImage/SourceCard (`anchors/<cacheKey>.png`, network-free re-render cache) |
| `archives/` | 22G | Two vendor zip bundles: `sonniss/` (9 GDC2024 GameAudio zips), `kenney/` (8 sfx/voiceover zips) | No code reference found — pure manual asset drops, source zips for the `sfx/`/`music/` libraries below |
| `avatars/` | 372K | `karpathy.png` — exactly the operator's named example | `packages/image/src/sourceCards/resolveAvatar.ts:14,42` (`avatars/<name>.png` → data URI for X source cards); `packages/cli/src/ops/media/normalize-avatars.mjs` |
| `cast-art-staging-old/` | 5.1M | `.vectorize/` (hash-named SVGs + manifest), `.cache/manifest.json`, `quackster/`, `profrod/` per-pose hash-named PNG/SVG pairs | **Name is already stale** — real code (`packages/cast-art-pipeline/src/core/stagingPath.ts`) targets `$SA_MEDIA_ROOT/cast-art-staging/` (no `-old` suffix); this on-disk dir predates or was manually renamed away from that convention |
| `compiled/` | 83M | ~30+ per-episode/fixture dirs (`fixture-*`, real slugs like `memory-architecture`, `skill-tool-boundaries`) | Per-episode compiled output incl. `compiled/<slug>/voice/*.mp3` (TTS output, cost-money) and `compiled/<slug>/bed.{wav,mid}`, `grid.json` (chiptune, see Part 2) |
| `fonts/` | 40M | `.ttf`/`.woff2` font family files (Inter, SourceSerif4, JetBrainsMono, SpaceGrotesk, routed-gothic) | `packages/cli/src/ops/media/vault-links.ts` `linkFonts` — symlinked into 3 packages' `public/fonts` |
| `generated/` | 6.4M | `hud-sm-shorts-thumbs/` (dated PNGs), `covers/` (1 file — `001-memory-architecture-linkedin-carousel.png`), `backgrounds/` (empty), `blog-headers/` (empty) | `vault-links.ts` mkdir's all four subdirs; `backgrounds/` and `blog-headers/` are dead — zero files, likely unused code path or abandoned feature |
| `music/` | 418M | `library/` (curated tracks), `raw/` (source rips), `credits/` (per-track YAML), `manifest.json`/`prep.json`/`extracted.json` | Music-bed selection/manifest system; `library/`+`raw/` are large binary vendor audio — same source as `archives/` presumably |
| `recordings/` | 17M | `hudclip/`, `rod/`, `humanrod/` (mp4 + `.normalized.json` + `.placeholder`), `profrod/` | `episode-visuals/src/overlays/README.md:31-32` — `recordings/{episode-slug}/{recording-id}.mp4` + `.asr.json`. Human-recorded video, canonical single-source |
| `render-diagnostics/` | 2.5M | `REPORT.json`, `_diag-state.json`, `_probe.json`, `baseline-report.json`, per-case dirs (`br-organic-shout/`, `br-organic-baseline/`) with variant PNGs | `packages/render-diagnostics/src/cli.ts:200-209` — `path.join(saMediaRoot, "render-diagnostics")`, falls back to `<repo>/.render-diagnostics` only if unset. **Not in the prompt's given top-level list at all** |
| `renders/` | 647M | See Part 1b below — the operator's primary complaint surface | Every render surface (comics/comic-slides/hud/episodes/covers*) |
| `sfx/` | 7.2M | `manifest.json` (+ a stray `.bak-20260802-165358` backup file), `library/<pack-name>/`, `credits/*-License.txt` | SFX selection/manifest, sourced from `archives/kenney/` zips |
| `stills/` | 280K | `seam2-verdict/still-01..09.jpg` — a single named batch | Sparse, no code hit found in this pass; looks like a one-off human-curated verdict artifact set |
| `test-fixtures/` | 20K | `test-video-1s.mp4` | `episode-visuals/src/__harness__/cases/video-overlay/default.tsx:12` |
| `viz-harness/` | 6.3M | `episode-visuals/`, `notation/` (many `.mp4`/`.png` iteration variants: `equation-overwide.FIXED.mp4`, `.FIXED2.`, `.FIXED3.`, `.V3DIAG.mp4`, `.instrumented.mp4`, frame-extract PNGs) | Matches `packages/episode-visuals/src/__harness__/` and `packages/episode-visuals/src/notation/__harness__/` harness output convention (READMEs reference `__harness__` dirs; on-disk dirname `viz-harness` is the vault-side landing spot) |
| `voice-cast-holding/` | 340K | `profrod-voice-references-v1/ref-01..03.mp3` | No direct code hit found this pass — looks like a manually-curated voice-reference holding pen, likely feeding voice-casting decisions upstream of the TTS pipeline, not itself read by a render stage |
| `.narrative-cache/` | (not separately sized — nested) | `video-audio/`, `translate/`, `narrate/`, `align/`, `audio/`, `chiptune/` — all hash-named (sha256 hex) files/dirs | `episode-materializer`'s synth/align/narrate-code/translate/music-bed stages — see Part 2/3 |

**Part 1b — `renders/` subdirectory census** (647M total):

| Subdir | Size | Contents | Notes |
|---|---|---|---|
| `comic-slides/` | 58M | 11 dirs. `001-memory-architecture`, `974-fixture-profrod-one-register-slides` **+ 2 more `-old`/`-old2` copies of the same slug**, `975-rasa-local-global-tools` **x6 `-old`..`-old5`/`-profrod-old6`, zero un-suffixed canonical copy**, `memory-architecture` (duplicate of `001-memory-architecture`?) | The prompt's own cited example, confirmed exactly |
| `comics/` | 159M | Legacy dated dirs (`2026-05-27/`, `2026-04-21/`, etc.) each with `{date}_{ratio}_{kind}.mp4/png` | Older/parallel surface to `comic-slides/` — dated-slug not content-slug naming |
| `covers/` | 0B | Empty | Dead — `vault-links.ts` mkdir's it but nothing currently writes here |
| `covers-palette-f1-prime-delta-sample/` | 1.2M | Per-character pose dirs + `GRID.png` + `manifest.json` | One-off batch experiment (named for a specific ruling/round) |
| `covers-palette-f1-prime-delta-sample-v2/` | 22M | Same shape as above, `-v2` suffix | Same manual-versioning-by-suffix problem as `-old`/`-oldN` |
| `covers-v3-phase23-batch/` | 91M | Numbered files (`901.png`..`930.png` + `.200px.png` thumbs), `GRID.png`, `rejections.log`, `v3-report.json` | Numeric-id batch output with an explicit rejections log — this one already has some self-documentation the others lack |
| `episodes/` | 250M | 6 dirs: `004-skill-tool-boundaries` **x2 `-old`/`-old2`**, `900-fixture-captions-coverage`, `959-fixture-profrod-classroom-e2e`, `965-fixture-screenwriter-arc-showcase`, `981-fixture-matern-residual-channels` (**this one is an empty dir — stale/incomplete render, real gotcha for any "assume every dir has content" migration logic**) | |
| `hud/` | 67M | 6 dirs: `2026-08-18`, `2026-08-19`, `2026-08-20` **+ `-old`**, `2026-08-21` **+ `-old`/`-old2`** | Date-slug naming (not content-slug like comic-slides/episodes) |
| `videos/` | 0B | Empty | Dead, same as `covers/` |

Total render dirs currently on disk across all surfaces: **67** (`find renders -maxdepth 2 -type d | wc -l`). Given the operator's own math (6 renders/day baseline + iteration), this is squarely the "~180+/month" trajectory named in the dispatch.

## Part 2 — Cost x Cardinality classification (per real asset type, not per directory)

| Asset type | Cost class | Cardinality class | Where it lives today | Notes |
|---|---|---|---|---|
| Comic-slides PNG carousel render | Free (Playwright render) | Iterate-and-compare | `renders/comic-slides/<slug>/` | The 6x `-old` case |
| HUD MP4/still render | Free (Remotion render) | Iterate-and-compare | `renders/hud/<date>/` | Date-keyed, not content-slug keyed — see Risk 5 |
| Episode MP4 render | Free (Remotion render) | Iterate-and-compare | `renders/episodes/<slug>/` | |
| Legacy "comics" surface render | Free | Iterate-and-compare | `renders/comics/<date>/` | Superseded-looking parallel path to comic-slides; worth Master confirming still-live vs. archivable |
| Cover/palette batch experiments | Free (image render) | Iterate-and-compare | `renders/covers-*` (ad hoc named) | Every batch invents its own top-level dirname — the taxonomy's biggest naming-discipline gap |
| TTS voice audio (Rime/ElevenLabs/Speechmatics) | **Real money** | Content-cache (dedup by key, not "iterate many") | `compiled/<slug>/voice/*.mp3` (final) + `.narrative-cache/audio/<hash>.wav` or similar (cache layer) | The one clearly cost-money asset class found. `computeAudioCacheKey` (episode-materializer/src/synth/cache-key.ts:45-51) exists specifically to avoid re-paying for this |
| Chiptune bed **WAV** (`bed.wav`) | Free (regenerable from IR) | N/A (derived artifact) | `compiled/<slug>/bed.wav` + `.narrative-cache/chiptune/<hash>/bed.wav` | Operator's explicit instruction: this does NOT need to be kept |
| Chiptune bed **IR** (`grid.json`, `bed.mid`) | Cost-bearing-if-effortful (operator's own framing: "keep the IR... it took real cost/effort") | Should behave like single-source-of-truth per (episode, mood, targetSeconds) key | `compiled/<slug>/grid.json`, `bed.mid` + `.narrative-cache/chiptune/<hash>/{grid.json,bed.mid,meta.json}` | **Currently bundled in the same directory as the free WAV** — no existing separation between the "keep" and "don't need to keep" halves of this asset type (Risk 4) |
| Cast-art staging candidates (generated character pose art) | Cost-bearing (paid image-gen API, per `cast-art-pipeline`'s own ruling: "API called ONLY on cache miss... the persistence layer IS the cost and rate-limit control") | Iterate-and-compare **within** a (character,pose) bucket, but each accepted candidate should promote to single-source-of-truth in the repo (`packages/assets/src/assets/<character>/`) | `cast-art-staging/<character>/<pose-id>/<contentHash>.{png,svg,json}` | Already has a real ruling and a real content-addressed cache (SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20) — direct prior art for this restructure |
| Anchor/sticker images (paper-anchor, source-card overlays) | Cost-bearing-ish (fetched/generated once, then cached) | Single-source-of-truth once cached (network-free re-render) | `anchors/<cacheKey>.png` | Cache key ≠ file content hash — see Risk 3 |
| External/inserted avatars (e.g. Karpathy) | Free to store, but **irreplaceable** if lost (sourced from a real external person, not regenerable by any pipeline) | Single-source-of-truth, canonical, name-keyed not hash-keyed | `avatars/<name>.png` | Exactly the operator's named "needs a real home" case. Already has real code treating it as first-class (`resolveAvatar.ts`), just sitting at a generic top-level dirname alongside everything else |
| Human voice recordings (rod/profrod/humanrod clips) | Cost-bearing (human recording time), irreplaceable | Single-source-of-truth | `recordings/<episode-slug>/<recording-id>.mp4` + `.asr.json` | |
| Voice-cast reference clips | Cost-bearing (curation time), semi-irreplaceable | Single-source-of-truth (a "casting decision" artifact) | `voice-cast-holding/<voice-set>/ref-NN.mp3` | No direct pipeline code hit — looks like it feeds a human/agent casting decision upstream, not consumed by render |
| Fonts | Free (vendor-downloaded) | Single-source-of-truth | `fonts/*.ttf,*.woff2` | Already treated as canonical, symlinked by `vault-links.ts` |
| Vendor SFX/music archives (Sonniss/Kenney zips) | Free (one-time vendor download) | Single-source-of-truth (source-of-truth for `sfx/library`, `music/library`) | `archives/{sonniss,kenney}/*.zip` | 22G, by far the largest single bucket — worth Master confirming these raw zips must stay locally at all vs. being re-downloadable-on-demand |
| Curated music/SFX library tracks | Free (extracted from archives) | Single-source-of-truth (curated selection, not "iterate many") | `music/library/`, `sfx/library/` | |
| Render-diagnostics probe images | Free (diagnostic re-render) | Iterate-and-compare (explicitly a diffing/comparison harness) | `render-diagnostics/<case>/*.png` + `REPORT.json`/`REPORT.diff.json` | Already has its own report/diff convention — worth preserving that shape inside any new taxonomy, not flattening it away |
| `viz-harness` notation/overlay iteration frames | Free (harness re-render) | Iterate-and-compare (filenames literally encode iteration: `.FIXED`, `.FIXED2`, `.FIXED3`, `.V3DIAG`, `.instrumented`) | `viz-harness/notation/*` | Same manual-suffix-versioning problem as the render dirs, one level down at the filename grain instead of dirname grain |
| Compiled episode intermediate cache (IR/props JSON, translate/align/narrate-code cache) | Free (derived from source content/IR) | Content-cache (hash-keyed, not "iterate many") | `.narrative-cache/{translate,narrate,align,video-audio}/<hash>.json|wav` | Pure derived-cache class, already hash-keyed correctly |

## Part 3 — Path-construction call sites (file:line, exact template)

Directly read/confirmed by me this session:

- **`packages/hud-sm-shorts/src/render/paths.mjs:21-27`** — `outDir(protocolSlug)`: `path.join(mediaRoot, "renders", "hud", protocolSlug)`. No timestamp, no collision check.
- **`packages/render-cli/src/paths.mjs:45`** (shared `makePaths` factory, re-exported `packages/render-cli/src/index.mjs:14`) — `outDir(slug)`: `path.join(mediaRoot, "renders", outSubdir, slug)` where `outSubdir` is supplied by the caller (`comic-slides` uses this via `packages/comic-slides/src/render/paths.mjs:18-21` with `outSubdir: "comic-slides"`). No timestamp, no collision check, no versioning of any kind — confirmed no `Date.now()`, no counter.
- **`packages/comic-episodes/src/render/render.mjs:81-87`** — **duplicates** the same pattern inline instead of importing `makePaths` from `@sa/render-cli` (which the file does import, but only for `arg`/`flag`, not `makePaths`): `path.join(mediaRoot, "renders", "episodes", slug)`. This is a real "two copies of the same convention, already capable of drifting" finding — a restructure ruling should collapse both onto one shared resolver, not just change the string template in each place independently.
- **`packages/cast-art-pipeline/src/core/stagingPath.ts:67-93`** — `stagingRoot()`: `resolve(mediaRoot, "cast-art-staging")`; `stagingDir(characterId, poseId)`: `resolve(stagingRoot, characterId, poseId)`; `cacheManifestPath()`: `resolve(stagingRoot, ".cache", "manifest.json")`; parallel vectorize track at `:116-131` (`.vectorize/<sourceHash>.svg`, `.vectorize/manifest.json`). **This file carries its own governing ruling in its header comment** (`SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20 s2.1`) establishing the "staging outside repo, content-hash IS the filename, no separate id scheme" convention — direct, load-bearing prior art for this restructure. Also establishes the doctrine precedent this restructure should match: `MediaRootUnsetError` (`:44-53`) — **never fall back to a scratch/tmp path when `SA_MEDIA_ROOT` is unset**, throw instead.
- **`packages/cast-art-pipeline/src/core/cache.ts:48-60`** — `deriveCacheKey(parts)`: `sha256(characterId + " " + poseId + " " + seedImageHash + " " + modelId + " " + paramsHash)` hex. Confirmed by direct byte check: the anchor/staging filename hash does **not** equal `sha256` of the artifact's own bytes (checked by hand: `shasum -a 256` of a real anchor PNG ≠ its filename) — this is a hash of the **cache-key inputs**, not the output content. Real nuance: not strict content-addressing, input/params-addressing.
- **`packages/episode-materializer/src/synth/cache-key.ts:45-51`** — `computeAudioCacheKey`: `sha256(text|voiceId|register|speedAlpha[|modelId])` hex, writes into `.narrative-cache/audio`. File's own header (`:5-12`) states this **must stay byte-identical** to `@sa/studio`'s `preview/cache-key.ts` copy or "the cache silently splits and every asset re-synthesizes" — an already-documented fragility, independent of this restructure, but a real risk if a restructure touches this path.
- **`packages/episode-materializer/src/music-bed/chiptune-adapter.ts:116-141`** — write targets `compiled/${slug}/bed.wav`, `compiled/${slug}/bed.mid`, `compiled/${slug}/grid.json` (slug-keyed, not hash-keyed); separately, `bedCacheKeyFor(episodeId, mood, targetSeconds)` calls `computeBedCacheKey` (imported from `@sa/chiptune`, not read this session) to key the **separate** `.narrative-cache/chiptune/<hash>/{bed.wav,bed.mid,grid.json,meta.json}` cache layer confirmed on disk. **Two locations for the same asset type, one slug-keyed (consumed by render) one hash-keyed (cache/reuse)** — both currently bundle the free-to-regenerate WAV with the IR files the operator wants kept, in the same directory.
- **`packages/render-diagnostics/src/cli.ts:200-209`** — `path.join(saMediaRoot, "render-diagnostics")`, falls back to `<repo>/.render-diagnostics` **only** if `SA_MEDIA_ROOT` is unset (same fallback-avoidance posture as cast-art-pipeline, but here it's a soft fallback rather than a thrown error — worth Master normalizing to one policy).
- **`packages/image/src/sourceCards/resolveAvatar.ts:14,42`** — `AVATAR_DIR = "avatars"`, `join(mediaRoot, AVATAR_DIR, `${name}.png`)`. Name-keyed (not hash-keyed), throws if missing and placeholders disabled (`:53-55`).
- **`packages/cli/src/ops/media/vault-links.ts`** (per agent + spot-check) — `VAULT_PUBLIC_LINKS` (~line 21-28): `media, anchors, compiled, music, recordings, sfx` (+`fonts` separately). `linkAllVaultPublic` mkdir's: `generated/covers`, `generated/hud-sm-shorts-thumbs`, `generated/backgrounds`, `generated/blog-headers`, `renders/videos`, `renders/comics`, `renders/hud`, `renders/comic-slides`, `renders/episodes`, `recordings/humanrod`, `anchors`, `compiled`, `music`, `sfx`. This is the tooling's own canonical list of "load-bearing top-level dirs" — **`render-diagnostics`, `test-fixtures`, `viz-harness`, `voice-cast-holding`, `stills`, `archives`, `avatars`, `cast-art-staging`, `.narrative-cache` are all absent from this list**, meaning `dt link-media`/`worktree-provision` currently does nothing to provision them on a fresh worktree — a real gap regardless of any restructure (each of those currently exists only because someone's local vault already has it, not because tooling creates it).
- **`packages/episode-visuals/src/overlays/README.md:31-32`** (doc, not code, but names the convention) — `recordings/{episode-slug}/{recording-id}.mp4` + `.asr.json`.
- **`packages/episode-visuals/src/anchors/{StickerImage,SourceCard,PaperAnchor}.tsx`** — all reference `anchors/<cacheKey>.png` as the resolved path convention.

**Addendum — full independent sweep landed after the above was drafted (folded in now, not a separate rev, per SELF-CORRECTION discipline: my own Part 3 above was real but materially incomplete next to this):**

A background agent ran a full `grep -rn SA_MEDIA_ROOT` sweep across every package/app (not just the ones I sampled) and found substantially more call sites, plus real findings I missed:

- **~30 real call sites**, not the ~10 I sampled — additional ones worth citing directly: `packages/comic-episodes/src/render/still-cover.mjs:169-174` and `still-cover-frame.mjs:82,156` (mirror `render.mjs`'s `renders/episodes/<slug>/` exactly, a third copy of the same duplicated pattern, worsening Risk 2 below); `packages/composition-canvas/scripts/composition-still.mjs:74-78` (`renders/composition-canvas/<slug>`, a render surface not in the prompt's own enumeration at all); `packages/office-hours-scenes/src/lib/output-paths.ts:31-44` (`office-hours-scenes/{1080p,2160p}/...` and `.../animations/`); `packages/episode-compiler/src/stages/04-resolve.ts:390-392,479-480` (defines the `compiled/<slug>/voice/<id>.mp3` and `compiled/<slug>/sfx/<id>-sfxText.mp3` path *strings*, written downstream by the materializer); `apps/studio-web/src/server/distribution.ts:213` (serves rendered mp4s back out of `renders/episodes/<slug>/` to the browser — a read-side consumer, not just producers).
- **Two more doctor implementations found, for a total of at least three, none sharing code**: `packages/cli/src/ops/doctor/preflight.mjs:403-413`, `apps/studio-web/src/server/doctor.ts:155`, and `packages/render-diagnostics/src/checks/env-resolution.ts` — each independently checks `SA_MEDIA_ROOT` is set/exists.
- **A fourth independent cache-key scheme**, not three: `episode-compiler/src/stages/04-resolve.ts:687-742`'s anchor/overlay cache (`sourceCardCacheKey`, `overlayCacheKey`) sits *outside* `.narrative-cache/` entirely (writes straight to `anchors/<hash>.png`) and uses yet another field-join convention — Unicode "information separator" control pictures `␞`/`␟` — distinct from cast-art-staging's plain space, synth's `|`, and narrate-code's ` ` NUL separator. **All four schemes are sha256-hex, but all four pick a different field-join delimiter and a different manifest shape** (flat JSON map / per-key JSON file / no manifest at all for anchors, just an existence check) — confirmed inconsistent by construction, not merely "could be."
- **Two real doctrine violations found**, both silently falling back to a scratch path instead of throwing when `SA_MEDIA_ROOT` is unset — directly contradicting the doctrine `cast-art-pipeline/src/core/stagingPath.ts` documents and enforces ("never a scratch/tmp path... Makefile:1166's own guard"): `packages/chiptune/scripts/preference-session.ts:30` (`process.env.SA_MEDIA_ROOT ?? "/tmp/sa-media"`) and `packages/cli/archive/hardened-batch-render.mjs:50` (`process.env.SA_MEDIA_ROOT ?? process.cwd()`, still git-tracked, last touched 2026-08-16 despite living in an `archive/` dir).
- **The git-tracked hardcoded-path finding is bigger than I recorded**: not 28 but **34+** `.episode-cache/*.audio-report.json` files, generated by `packages/voice/src/cli/generate-from-ir.ts:359,370-374` and a near-total duplicate in `packages/studio/src/cli/generate-from-ir.ts` — and critically, some of these tracked files carry `/Users/riverar/Documents/SA_Media`, a **different operator's home directory**, not just mine. This confirms the leak is a real, live, multi-contributor fossil, not a one-machine artifact. Confirmed inert (grep found nothing reads `saMediaRoot`/`cacheDir` back out of these report files at path-resolution time), but a real thing any restructure ruling should explicitly decide to ignore, backfill, or lint against, not silently inherit.
- **Env var reads are scattered across 15+ independent sites**, confirmed, with exactly two islands of good centralization: `episode-materializer`'s `buildMaterializeCtx` (threads `ctx.mediaRoot` to all its own stages internally) and `apps/studio-web/src/server/paths.ts`'s `resolvePaths()` (scoped only to studio-web, but `vault.ts`/`distribution.ts` correctly consume `paths.mediaRoot` rather than re-reading `process.env` directly). No repo-wide shared resolver exists — `packages/hud-sm-shorts/src/render/extract-post.mjs:313-326` goes as far as a bespoke three-tier fallback (env → regex-parse `.env` file → realpath the `media` symlink) found nowhere else in the repo.
- `renders/covers/` being empty (Part 1b) is confirmed fixture/example-only, not a dead feature — consistent with what I found independently.

Not yet independently re-verified even after this sweep: the `@sa/chiptune` package's `computeBedCacheKey` implementation itself (only its call site was read, both by me and by the sweep).

## Part 4 — Risks / gotchas

1. **No code generates the `-old`/`-oldN` suffix.** Confirmed by grep (`"-old"` pattern, `renameExisting`, `backupExisting` — no hits in `packages/*/src`). This is 100% a manual human workaround for the missing freshness convention, done by hand every time — directly caused by Risk 5 below (deterministic, collision-prone path templates).
2. **`makePaths`/`outDir` is duplicated, not shared, between `render-cli` and `comic-episodes`.** A restructure that only edits the shared `makePaths` factory will silently miss `comic-episodes/render.mjs`'s inline copy. Any migration must grep for **both**.
3. **Cache-key ≠ content hash, in at least the cast-art-pipeline / anchors case.** The filename hash is a hash of generation *inputs* (character+pose+seed+model+params), not of the resulting bytes. A restructure that assumes "hash-named file = content-addressed, safe to dedupe-by-content-equality" would be wrong here — two byte-identical outputs from different params get different filenames (correct per the ruling's intent), and there's no independent way to verify a file's bytes against its own filename.
4. **Chiptune WAV and IR are currently co-located, not separated**, in both the `compiled/<slug>/` output and the `.narrative-cache/chiptune/<hash>/` cache. The operator's "keep the IR, WAV is free" instruction has no existing structural support — implementing it requires either a real split (WAV moves to a clearly-marked free-render bucket, IR stays in a kept bucket) or a retention-policy annotation, not just a rename.
5. **Two different render-dir keying conventions already coexist**: content-slug-keyed (`comic-slides/<slug>`, `episodes/<slug>`) vs. date-keyed (`hud/<date>`, `comics/<date>`). A single "prefix every render dir with `YYYYMMDDHHMMSS-`" rule needs to define, for the date-keyed surfaces, whether the *existing* date segment is replaced, kept alongside, or folded — these are not the same shape today and a naive global rule would produce `20260821153000-2026-08-21/` (redundant/confusing) unless explicitly resolved.
6. **`.episode-cache/*.audio-report.json` (28 files) are git-tracked and hardcode the literal absolute local path `/Users/rodbot/Documents/SA_Media`** (confirmed: `git grep -n "Documents/SA_Media" -- '.episode-cache/*'` → 28 hits; `git ls-files .episode-cache/` confirms 283 files genuinely tracked, per an explicit operator directive recorded at `.gitignore:179`, "compiled episode artifacts are TRACKED"). These are self-describing debug reports (per-run TTS cache-hit/miss summaries), not pipeline inputs, so the hardcoded path is stale-but-harmless for correctness — but it is a real fossil: any restructure that changes `.narrative-cache`'s location or `SA_MEDIA_ROOT`'s value will make these 28 tracked files display a **wrong** path forever, since `.episode-cache/` compiled artifacts are apparently not meant to be regenerated/re-committed casually. Master should decide whether this is acceptable (historical record, harmless) or worth a lint rule going forward.
7. **Dead directories exist and would be silently "migrated" as empty by any naive script**: `renders/covers/` (0B), `renders/videos/` (0B), `generated/backgrounds/` (0B), `generated/blog-headers/` (0B), and `renders/episodes/981-fixture-matern-residual-channels/` (exists, empty — a stale/incomplete render). A migration script should explicitly decide to prune empties rather than carry them forward as ceremony.
8. **`cast-art-staging-old` is itself evidence of the exact problem being solved**: real code (`stagingPath.ts`) targets `cast-art-staging/` (no suffix), but the on-disk dir is named `cast-art-staging-old` — meaning either the pipeline hasn't run against the "real" path yet on this machine, or a prior staging tree was manually renamed out of the way exactly like the render dirs. This should NOT be touched by this stream (read-only), but Master should note it's a live discrepancy between code's expectation and disk's current state, independent of the restructure.
9. **Archives (22G) and music/raw are the largest cost by far** and are pure vendor-sourced, re-downloadable content with zero code references found. Not a correctness risk, but worth Master explicitly deciding whether the new taxonomy needs to house 22G of zip files at all, or whether they're candidates to move fully outside the "studio media" mental model (e.g. a separate vendor-cache location) since no `SA_MEDIA_ROOT`-reading code ever touches them directly (only the derived `sfx/library`, `music/library` are consumed).
10. **`vault-links.ts`'s own provisioning list is already narrower than the real top-level directory set** (Part 3) — meaning `dt worktree-provision` / `dt link-media` on a fresh machine today would NOT recreate `render-diagnostics/`, `test-fixtures/`, `viz-harness/`, `voice-cast-holding/`, `stills/`, `archives/`, `avatars/`, `cast-art-staging/`, or `.narrative-cache/`. Any new taxonomy should either fix this gap as part of the same change (since it's touching this exact file anyway) or explicitly scope it out and say so.
11. **Two confirmed doctrine violations, pre-existing and independent of this restructure**: `packages/chiptune/scripts/preference-session.ts:30` (`process.env.SA_MEDIA_ROOT ?? "/tmp/sa-media"`) and `packages/cli/archive/hardened-batch-render.mjs:50` (`process.env.SA_MEDIA_ROOT ?? process.cwd()`) both silently fall back to a non-vault scratch path instead of throwing when `SA_MEDIA_ROOT` is unset — directly contradicting the doctrine `cast-art-pipeline/src/core/stagingPath.ts`'s `MediaRootUnsetError` enforces and documents ("never a scratch/tmp path... Makefile:1166's own guard for the precedent"). Neither of these needs the restructure to land to be worth fixing, but a restructure that touches `SA_MEDIA_ROOT` resolution broadly should sweep these two into the same pass rather than leave them as the only two holdouts of the old (wrong) pattern.
12. **At least three independent `doctor`-style `SA_MEDIA_ROOT` checks exist** (`packages/cli/src/ops/doctor/preflight.mjs:403-413`, `apps/studio-web/src/server/doctor.ts:155`, `packages/render-diagnostics/src/checks/env-resolution.ts`), none sharing code. A restructure that changes what "healthy vault state" means (e.g. new required subdirectories) would need to update all three or leave two of them silently blind to the new shape.
13. **The `.episode-cache/*.audio-report.json` git-tracked path leak is confirmed multi-contributor**, not single-machine: some tracked files carry `/Users/riverar/Documents/SA_Media` alongside others carrying `/Users/rodbot/Documents/SA_Media`. This rules out "it's just my local fossil" as a reason to ignore it — it's a real, repeatable byproduct of the current `generate-from-ir.ts` report writer (two near-duplicate copies: `packages/voice/src/cli/generate-from-ir.ts` and `packages/studio/src/cli/generate-from-ir.ts`) that will keep recurring on every contributor's machine until fixed, independent of whether the restructure changes `SA_MEDIA_ROOT`'s internal layout.

## Part 5 — Draft taxonomy proposal (for Master → Sparring review, NOT implemented)

**Design goal recap**: timestamp-prefix on render dirs; clean cost x cardinality split at the top;
a named home for external/inserted images distinct from studio character art; zero dependency on
RULING-348/349/350; human-navigable without mtime-checking.

### Proposed top-level shape

```
$SA_MEDIA_ROOT/
  source/                    # single-source-of-truth, NEVER auto-pruned, never "-old"
    fonts/                   # = today's fonts/, unchanged
    avatars/                 # = today's avatars/ — external/inserted images (Karpathy etc.)
    recordings/              # = today's recordings/ — human-recorded video/audio
    voice-references/        # = today's voice-cast-holding/, renamed for clarity
    vendor-archives/         # = today's archives/ — Sonniss/Kenney zips, 22G
    music-library/           # = today's music/{library,raw,credits,manifest.json,...}
    sfx-library/             # = today's sfx/{library,credits,manifest.json}
  cast-art/
    canonical/                # = packages/assets/src/assets/<character>/ stays IN-repo (unchanged;
                               #   noted here only so the split is visible end-to-end)
    staging/<character>/<pose-id>/<contentHash>.{png,svg,json}
                               # = today's cast-art-staging/ (fixes the -old drift noted in Risk 8
                               #   as a side effect of adopting the already-ruled convention, not as
                               #   new design — stagingPath.ts already specifies this exact shape)
  cache/                      # free-to-regenerate, content/input-hash-keyed, safe to wipe wholesale
    audio/                    # = .narrative-cache/audio
    translate/                # = .narrative-cache/translate
    narrate/                  # = .narrative-cache/narrate
    align/                    # = .narrative-cache/align
    video-audio/              # = .narrative-cache/video-audio
    anchors/                  # = today's top-level anchors/ — same cache semantics, moved for consistency
    chiptune-wav/<hash>/bed.wav, bed.mid
                               # WAV + performance-mid together (both free, both regenerable
                               #   from grid.json) — see chiptune-ir/ below for the split half
  chiptune-ir/<hash>/grid.json, meta.json
                               # the operator's explicit "keep this" half, pulled OUT of the
                               # free-cache bucket into its own top-level location so a retention
                               # policy ("never auto-prune this dir") can be applied at the
                               # directory-tree level instead of per-file
  renders/                    # free, iterate-and-compare, THIS is where the timestamp prefix lives
    comic-slides/<YYYYMMDDHHMMSS>-<slug>/
    hud/<YYYYMMDDHHMMSS>-<slug-or-date>/     # replaces bare <date> keying — see note below
    episodes/<YYYYMMDDHHMMSS>-<slug>/
    comics-legacy/<YYYYMMDDHHMMSS>-<date>/   # = today's renders/comics/, renamed to mark legacy status
                                              #   for Master to confirm still-live vs. archivable
    covers/<YYYYMMDDHHMMSS>-<batch-name>/    # absorbs the covers-v3-phase23-batch /
                                              #   covers-palette-f1-prime-delta-sample* naming sprawl
                                              #   into one consistent parent, batch-name still free-form
                                              #   but timestamp-prefixed so freshness reads without mtime
  compiled/                   # = today's compiled/ mostly unchanged (per-episode working tree:
                               #   voice/*.mp3 [cost-money — flag, do not casually delete],
                               #   ir/props json, etc.) — NOT prefixed with timestamp since this is
                               #   a working/staging tree keyed by slug, re-used across a slug's whole
                               #   lifetime, not a point-in-time render artifact
  generated/                  # one-shot batch tool outputs — prune the two empty dead subdirs
                               #   (backgrounds/, blog-headers/) as part of landing this, or explicitly
                               #   keep them with a note if a near-term feature needs them
  diagnostics/                # = today's render-diagnostics/ + viz-harness/, merged: both are
                               #   "iteration/comparison harness output," same cardinality/cost class
    render-diagnostics/...    # unchanged internal shape (REPORT.json, per-case dirs)
    viz-harness/...           # unchanged internal shape
  test-fixtures/              # unchanged — tiny, single-purpose, no reason to move
```

### How this satisfies the five stated requirements

- **(a) timestamp prefix**: lives at the `renders/*/` leaf level only — not on `source/`, `cache/`,
  `compiled/`, or `chiptune-ir/`, because those are either canonical (no "freshness" question to
  answer) or keyed by content/input hash (freshness is a non-concept for a cache entry — it's either
  present or it's a miss). Prefixing everything uniformly would be over-generalizing a
  render-specific problem onto directories that don't have it.
- **(b) cost x cardinality split at the top**: `source/` and `chiptune-ir/` = single-source-of-truth
  branch (irreplaceable or cost-bearing-to-redo); `cache/` and `renders/` = free-to-regenerate branch;
  `cast-art/staging/` is the one deliberately hybrid case (cost-bearing generation, but
  iterate-and-compare cardinality within a pose bucket) and is called out as its own top-level
  concern rather than forced into either pure bucket, mirroring how `cast-art-pipeline`'s own ruling
  already treats it as a distinct thing.
- **(c) external/inserted image home**: `source/avatars/` — unchanged from today's actual path and
  actual code (`resolveAvatar.ts`), just re-homed under `source/` so its single-source-of-truth
  status is structurally visible instead of sitting at the same directory depth as an iteration
  scratch space. Explicitly distinct from `cast-art/canonical/` (studio-owned character art, stays
  in-repo, not even in `$SA_MEDIA_ROOT` at all).
- **(d) no dependency on RULING-348/349/350**: nothing above requires the still-unbuilt cover
  contract, HUD content-engine, or episode cinematography work — it only reshapes where existing,
  already-produced artifact *classes* land. The rasa-episode/rasa-comic-slides/rasa-hud content
  chains specifically are not touched or referenced by this proposal at all (per the dispatch's own
  explicit exclusion) — this recon did not open or read any rasa-episode content or render output.
- **(e) navigable without mtime-checking**: the `YYYYMMDDHHMMSS-` prefix directly replaces the
  `-old`/`-oldN` manual-suffix workaround with a sortable, human-legible freshness signal baked into
  the directory name itself — `ls` in lexical order becomes chronological order.

### Open design questions for Sparring (not resolved by this recon — flagging, not ruling)

1. **HUD's date-vs-timestamp keying**: today's `renders/hud/<date>` uses a *post date*, not a
   render timestamp — multiple renders of the same post-date are the exact `-old`/`-old2` collision
   case. Does the new `<YYYYMMDDHHMMSS>-<slug-or-date>` fold the post-date into the slug portion
   (`renders/hud/20260821153000-2026-08-21/`, redundant-looking but preserves both facts), or does
   HUD's "slug" become something else entirely (e.g. the daily-post's own content slug, if it has
   one distinct from its calendar date)? This needs the HUD content model, likely intersects
   RULING-349's scope even though the directory *location* doesn't depend on it landing first.
2. **Does the timestamp prefix apply to the whole render group or per-format-file?** Today one
   render call produces multiple files/formats (`_9x16_social.mp4`, `_1x1_social.mp4`, etc.) inside
   one dir. This proposal prefixes the **directory**, not each file — worth Sparring confirming
   that's the right grain (vs., e.g., a manifest.json inside the dir carrying the precise timestamp
   and the dirname staying slug-only).
3. **Migration mechanics** (explicitly not this stream's job to implement, but Master will need an
   answer before chartering): the full independent sweep (Part 3 addendum) puts the real call-site
   count at ~30, not the ~10 I sampled directly — at minimum `render-cli/src/paths.mjs`,
   `comic-episodes/src/render/{render,still-cover,still-cover-frame}.mjs` (three copies of the same
   `renders/episodes/<slug>` pattern, per Risk 2), `hud-sm-shorts/src/render/paths.mjs`,
   `composition-canvas/scripts/composition-still.mjs`, `office-hours-scenes/src/lib/output-paths.ts`,
   `cast-art-pipeline/src/core/stagingPath.ts`, episode-materializer's five narrative-cache writers
   (`synth`, `align`, `translate`, `extract`, `narrate-code`), episode-compiler's anchor/overlay cache
   (`04-resolve.ts:687-742`), `voice/src/cli/generate-from-ir.ts` and its near-duplicate
   `studio/src/cli/generate-from-ir.ts`, `render-diagnostics/src/cli.ts`, `resolveAvatar.ts`, and
   `vault-links.ts`'s provisioning list (which per Risk 10 should also be widened to cover the
   currently-unprovisioned dirs regardless of the rename) — plus the three independent doctor
   implementations (Risk 12) if the restructure changes what "healthy vault" means. None of these are
   large diffs individually, but they are NOT all one shared module today (Risk 2, and the 15+
   scattered env-reads in Part 3's addendum §6), so "change the config" is not sufficient — each
   duplicated copy needs its own edit, or a real consolidation onto one shared resolver becomes a
   prerequisite step before the rename itself, which meaningfully changes the shape of the eventual
   charter (a refactor-then-rename two-phase charter, not a single rename pass).
4. **Whether `archives/` (22G) belongs in `$SA_MEDIA_ROOT` at all** (Risk 9) — flagged as an open
   question, not resolved here, since it's a storage-location call, not a taxonomy-shape call.

## Carry-forward

- A background research agent (dispatched to cross-check the Part 3 call-site sweep against a fresh,
  independent grep pass and to read `@sa/chiptune`'s `computeBedCacheKey` directly) completed before
  this SOW was filed and its findings are folded into Part 3's addendum and Risks 11-13 above — this
  is a same-rev fold, not a follow-up. The one thing it also did not resolve: `@sa/chiptune`'s
  `computeBedCacheKey` implementation itself (only its call site, in `chiptune-adapter.ts:136-140`,
  has been read by either pass) — a genuine residual gap for whoever picks up the next rev or the
  eventual charter.
- This recon did not attempt to size the *rate* of growth precisely (no historical snapshot to diff
  against) — the "~180+/month" figure is the operator's own stated math, not independently verified
  by this stream; the 67-dir current count and the 6x/3x/2x observed duplication on real slugs is the
  closest this recon got to corroborating it.
- Read-only discipline held: no file under `$SA_MEDIA_ROOT` was created, moved, renamed, or deleted
  this session — every command against that tree was `find`, `ls`, `du`, `shasum`, or `cat`/`head`.
  The background agent's own read-only grep/read sweep against the ducktyper repo (not the vault)
  carried the same discipline — no edits, confirmed by its own report containing only `grep`/`Read`
  citations, zero `Write`/`Edit` mentions.

## Resume pointer

Master: this recon is ready for your review and for handoff to Sparring's design pass. The taxonomy
in Part 5 is a proposal, not a ruling — it's built directly from Part 1-4's grounded findings, but
the four open questions at the end of Part 5 are genuine forks I'm surfacing, not resolving. No
`RULING-REQUESTED` status was used here since nothing in this recon hit a blocking fork *for this
stream's own next act* — the open questions are for the eventual charter/ruling, not for continuing
this recon.
