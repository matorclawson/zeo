# SOW Revision 25 — resolve-overlays Portability (Decision B), Overlay-IR Change Scope & MS Flip Groundwork

**Status:** 🟢 ACTIVE & AUTHORITATIVE on its topics.
**Relationship to Rev 24:** Rides on Rev 24 §I–§IX unchanged. **Supersedes Rev 24 only where noted:** §V.4's "`resolve-overlays` … port the current source-card resolve" line (now governed by §III below), the §VII/§VIII `resolve-overlays`-is-the-next-MS-stage sequencing, and the §III/§VIII/§IX `SCHEMA_VERSION` value (now pinned from live bytes — §IV). Everything else in Rev 24 stands. Where this doc disagrees with the live repo, **the live repo wins.**
**Repo:** `sovereignagents-platform`, branch `feat/54-arxiv`. zod 4.x. Node v24.14.1 / npm 10.2.3 (engines want ≥22 / ≥10.9 — §VIII Rev 24). Operator = riverar.
**Trigger:** recon before cutting `phase-ms-07m-resolve-overlays` surfaced a hard architectural blocker (§I). Operator decided **B** (§II): make the stage portable via an IR change, accept the `SCHEMA_VERSION` bump.

---

## 0. What changed since Rev 24

1. **`SCHEMA_VERSION` is `7`** — settled from the live constant (`packages/episode-ir/src/constants.ts:213` → `export const SCHEMA_VERSION = 7`). The long-running 5-vs-7 dispute is closed: **it is 7.** Freeze at 7 across MS/RT/E6 until the deliberate bump in §III.
2. **`translate` (05.5) is shipped & live-green** (`phase-ms-07l-translate`, verify-full passed). The entire pre-flip audio/dialect chain is now ported: synth · align · extract-video-audio · retime · music-bed · **translate**.
3. **`resolve-overlays` is NOT portable as a `MaterializeStage` against the frozen IR** (§I). Operator chose **Decision B** — enrich the IR so it becomes portable (§II/§III). This is the one planned `SCHEMA_VERSION` bump in MS (7→8).

---

## I. Finding — the resolve-overlays portability blocker (decision memo)

**Claim under test:** can `resolve-overlays` move out of the compile path into `@sa/episode-materializer` as a `MaterializeStage<TStats>` (run on the compiled `CompiledEpisode`), like the audio stages did?

**Answer: no — not against the current IR.** The evidence, all from live bytes:

1. **The compiled `overlayVisual` event carries only `resolvedPath`.** The orchestrator's own stage-4.5 comment states it outright: the source + mode needed to render an overlay live only on the pre-compile `ResolvedMoment.overlays`, because the emitted IR's `overlayVisual` events carry just `resolvedPath`. (`orchestrator.ts`, "Stage 4.5: materialize overlay media".)
2. **The source-card content lives on `ResolvedOverlay` and is dropped at emit.** `04-resolve` (`resolveOverlays` → `assignSourceCardContent`) attaches `outlet/title/authors/arxivId/handle/displayName/text/timestamp/avatar/theme/verified` to each `ResolvedOverlay`; `05-emit` turns `ResolvedOverlay → overlayVisual` and keeps only the path. The materialize-time render input is gone by the time the IR exists.
3. **A post-compile stage would have nothing to render *from*.** Reading `stageTimeline.filter(kind === "overlayVisual")` yields only `resolvedPath`. Such a stage could at most *check existence* and fail if absent — useless, because nothing upstream would have produced the PNG. To actually materialize bytes it needs the authored content.
4. **`resolve-overlays` was never a member of `runMaterializationStages`.** That sequence is the audio chain (Rev 24 §III.71: narrate-code → translate → extract-video-audio → synth → align → retime → music-bed). `resolve-overlays` is a compile-path stage-4.5 step, not part of the sequence the MS-08 flip swaps. So it is neither *in* the flip's scope nor structurally able to join it without change.

**Conclusion.** With the IR frozen (Rev 24 §V.4: "the IR does not change — no `SCHEMA_VERSION` bump, the safety case"), `resolve-overlays` cannot become a `MaterializeStage`. The Rev 24 roadmap line "port the current source-card resolve" was written before reconciling that `overlayVisual` carries only the path. Per Operating Doctrine §I.1 (live bytes beat the plan), the port was correctly *not* cut; the choice was escalated as a §VII-class gated decision.

---

## II. Decision B (RECORDED)

**Operator decision: B — make `resolve-overlays` portable by enriching the IR, accepting the `SCHEMA_VERSION` bump.**

Rejected alternative **A** (leave it in the compiler as the effectful source-card sidecar — the overlay twin of the `07-emit-actions-json` dispute). A keeps the IR frozen but permanently forfeits MS's "`compile()` is pure" goal for source-card byte materialization.

**Rationale for B.** MS's north star is a pure `compile()` and a single effectful `materialize()` arrow (Rev 24 §VI.5). Overlay byte materialization is one of the three documented compile impurities (Rev 24 §III.71: `loadAllCharacters`, music-bed I/O, **source-card resolution**). B is the only option that actually removes it. The cost — a single deliberate `SCHEMA_VERSION` bump — is paid once, with eyes open, under the §IX coordination protocol.

**Cost owned by this decision.** A `SCHEMA_VERSION` 7→8 bump is a Rev 24 §IX coordination event: it invalidates every IR fixture/golden that embeds the literal version (the `002` reference golden, `minimal-ir.json`, all `@sa/scene` goldens once RT exists) and any committed compiled-IR snapshot. Content-addressed warm caches (`translate`/`audio`/`align`/`video-audio`/`anchors`) are keyed by content hashes, **not** `SCHEMA_VERSION`, so they survive. The bump must be a single, coordinated cut with full golden regeneration — **not** interleaved with E6's in-flight IR work.

---

## III. Scope — the Overlay-IR Change (`phase-ms-ov-*`)

A small, self-contained program that makes the overlay content survive into the IR, then ports the stage. **Lands as its own coordinated cut(s), after E6 settles** (§V sequencing). Dependency direction unchanged: materializer → compiler/episode-ir, never the reverse.

**OV-1 — enrich the `overlayVisual` StageEvent (`@sa/episode-ir`).** Add the source-card render inputs to the `overlayVisual` member as an optional `sourceCard?` sub-object (mirror `SourceCardOverlayContent`: `outlet, title, authors[], arxivId, handle, displayName, text, timestamp, avatar, theme, verified`) plus the `kind`/`source` already needed for the sticker-vs-card branch. Keep `resolvedPath` (+ existing placement/size). **Additions are optional**, so a v7 IR still parses — but the materializer requires them present to render a cache *miss* (see migration). Bump `SCHEMA_VERSION` 7→8.

**OV-2 — populate at emit (`05-emit`).** Where `ResolvedOverlay → overlayVisual` today drops content, copy the source-card fields through. **Do not recompute `cacheKey`** — carry the one `04-resolve` already computed (`sourceCardCacheKey` = `sha256("source-card|<content fields joined>|CARD_STYLE_VERSION")`; `CARD_STYLE_VERSION` currently `"2"`). Import the real key derivation; never reimplement (Rev 24 §III.69 — a drifted key burns API quota and orphans the `anchors` cache).

**OV-3 — port the stage into `@sa/episode-materializer/src/resolve-overlays/`** as `resolveOverlaysStage: MaterializeStage<ResolveOverlaysStats>`:
* `run(ep, ctx)` walks `ep.stageTimeline.filter(e => e.kind === "overlayVisual")`, de-dupes by `cacheKey`, and per unique overlay ensures `<ctx.mediaRoot>/<resolvedPath>` exists.
* **source-card** miss → `ctx.renderSourceCard(content, avatarDataUri)` → write PNG. **sticker-image** miss → fail-loud (or warn under `ctx.allowPlaceholders`); never fetch/transcode. **paper-anchor/`capture`** route is **vestigial post-T6-pivot** (Rev 24 §V.1) — port the type for completeness but it is unreachable; do not wire a screenshot port.
* Avatar data-URI resolution stays in the stage (it owns fs + `ctx.mediaRoot`): `<mediaRoot>/avatars/<avatar>.png` → base64 data URI, else placeholder/throw per `allowPlaceholders`.
* **Ports à la carte via `MaterializeCtx`** (the synth/align pattern): add `renderSourceCard?: RenderSourceCardFn`. The materializer declares the port type and **never imports `@sa/image`** (Playwright/SSR stays out of its import graph — Rev 24 §VI.3). The orchestrator injects `@sa/image`'s `renderArxivCard`/`renderXCard`.
* No IR mutation — like the original, it returns stats only and writes bytes to the `anchors` cache. Tests narrow to a `stageTimeline` overlayVisual slice (never a full strict `CompiledEpisode`).

**OV-4 — relocate the call.** Remove the orchestrator's stage-4.5 `runResolveOverlaysStage(resolved, …)` from the compile path; run `resolveOverlaysStage` inside the materializer's `runStages`. This is what finally makes `compile()` pure w.r.t. overlay bytes. Sequence relative to the audio flip (MS-08): independent (resolve-overlays is not a `runMaterializationStages` member), but both are version-sensitive — do the OV bump as the single 7→8 event, settle goldens, then the IR-preserving audio flip.

**Cache preservation (must hold).** Because `cacheKey` is content-addressed and unchanged, every already-materialized `anchors/<cacheKey>.png` remains a hit after the move. The HARD proof: a warm-cache re-materialize of an overlay-bearing episode makes **0 `renderSourceCard` calls** (all existence hits).

**Acceptance.** (1) `@sa/episode-ir` typecheck/test green with `SCHEMA_VERSION = 8` and the enriched `overlayVisual`; (2) `002` golden + `minimal-ir.json` regenerated to v8 and deep-equality-asserted; (3) materializer `resolveOverlaysStage` green in sandbox against an overlayVisual fixture (source-card hit/miss, sticker hit/miss, avatar present/absent, empty timeline = zero work); (4) warm re-materialize = 0 render calls; (5) `make verify-full` + an actual render of an overlay-bearing fixture (903 `fixture-e2-paper-anchor`).

---

## IV. SCHEMA_VERSION — pinned & bump plan

* **Now: 7** (live constant, authoritative). Freeze across MS/RT/E6.
* **The OV change is the ONE planned bump: 7 → 8.** The audio MS-08 flip is IR-**preserving** (no bump). RT and T14 inherit the freeze; T14 runs after both MS-08 and the OV bump settle (Rev 24 §V.6).
* **Discipline (Rev 24 §IX.1):** no further bump without sign-off; on a literal-mismatch test failure suspect a stale fixture (`minimal-ir.json` / `002`) first. Grep `constants.ts` as the first action of every IR-touching cut.

---

## V. MS remaining work (updated) & sequencing

| Item | State |
|---|---|
| Audio/dialect chain (synth, align, extract, retime, music-bed, **translate**) | ✅ ported & live-green |
| `resolve-overlays` | 🔵 **Decision B** → the `phase-ms-ov-*` IR-change program (§III). Gated on E6 settling (bump + golden regen). |
| **MS-08 flip** (audio) — point `runMaterializationStages` → `runStages(ctx)`, retire inline `05.x` | 🟡 IR-preserving; gated on E6 settling + fresh git + fresh full-IR dump + heavy nested schemas + a `video-human` fixture + the warm-cache hard gate. |
| MS-09 (move + migrate `apps/preview`, no shim; root `no-restricted-imports`; register materializer tsconfig in root STRICT project) | ⬜ after flip |
| MS-10 (immutable hand-off) | ⬜ optional, gates on Decision B-of-Rev-24 (in-place vs hand-off) |
| `07-emit-actions-json` | ⬜ disputed — recommend leave in compiler |

**Sequencing rule (E6 is HOT now).** Live `git status` shows `phase-e6-paged-caption` in flight (`BubbleDispatcher.tsx`, `core/captionPaging.ts`, `core/tests/`) — T10 Wave 1 item ii. Both the OV bump (schema-touching) and the MS-08 flip (`05.4-narrate-code` collision) must wait for E6 to land + commit + a fresh git check (Rev 24 §IX.4). Until then, MS has no *code* cut available — only the non-E6 groundwork in §VI.

---

## VI. Non-E6 flip groundwork (do now — touches no E6 file, needs no schema bump)

These prep both the OV port and the MS-08 flip without touching E6's hot files or the live schema:

**G-1 — heavy nested-schema dump (recon; unblocks the strict fake episode + OV tests).** Build a *strict* fake `CompiledEpisode` so full-episode tests stop hitting the #1 failure mode (loose fake passes, real `.strict()` rejects). Need the real shapes of `ResolvedVisual`, `ResolvedCharacter`, `CoverConfig`, `CtaConfig`, `DebugSummary`, `EpisodeMeta` (`pillar/cover/cta`), and the full `overlayVisual` member. Recon command:

```sh
{
echo "=== CompiledEpisode + EpisodeMeta ==="
F=$(grep -rl "CompiledEpisodeSchema\|export const CompiledEpisode" packages/episode-ir/src | head -1); echo "file: $F"
grep -n "EpisodeMeta\|CompiledEpisode\|DebugSummary\|CoverConfig\|CtaConfig\|pillar\|cover\|cta" "$F"
echo "=== heavy nested schemas (dump each block) ==="
for s in ResolvedVisual ResolvedCharacter CoverConfig CtaConfig DebugSummary; do
  echo "----- $s -----"
  G=$(grep -rl "$s" packages/episode-ir/src | head -1); grep -n "$s" "$G" | head -3
done
echo "=== overlayVisual member (current v7 shape, pre-OV) ==="
H=$(grep -rl "overlayVisual" packages/episode-ir/src | head -1)
sed -n "$(grep -n 'overlayVisual' "$H" | head -1 | cut -d: -f1),+30p" "$H"
} > /tmp/sa_ir_heavy.txt 2>&1
```

**G-2 — warm-cache 0-API/0-ffmpeg re-materialize gate (the MS-08 HARD gate; sandbox-buildable now).** A harness that composes the ported stages via `runStages` over a fixture with *counting* ports (wrap `tts`/`asr`/`extractor`/`renderSourceCard` to tally calls), runs `materialize` twice against shared warm caches, and asserts **the second run makes 0 provider calls / 0 ffmpeg invocations** (all cache hits). This is the behaviour-preservation proof the flip rides on. Buildable in the sandbox today against the existing ported stages + memory/file caches; uses the structural-cast fixture (`{…read surface…} as unknown as CompiledEpisode`, Rev 24 §I.3b) so it needs no full strict episode.

**G-3 — `video-human` fixture spec (recon-gated).** MS-08's `video-audio` branch and RT lipsync both need a small `video-human` fixture (`002` is cartoon-only). Author once, share. Recon how `902 fixture-attention-video-overlay` is authored (the live `audioSource: "video"` surface) before writing the `.md`. Not a code cut; deferred until after G-1/G-2.

---

## VII. Immediate next actions

1. **Now:** run **G-1** (heavy-schema dump) so the strict fake `CompiledEpisode` + the OV `overlayVisual` tests can be built faithfully.
2. **In parallel (sandbox, no recon needed):** build **G-2**, the warm-cache 0-call re-materialize gate harness over the already-ported stages — the MS-08 behaviour-preservation proof, ready before E6 settles.
3. **Gated on E6 landing + commit + fresh git:** the `phase-ms-ov-*` cuts (OV-1…OV-4, the 7→8 bump with golden regen), then the IR-preserving MS-08 audio flip.
4. Carry the `SCHEMA_VERSION = 7→8` bump to the §IX coordination owners (E6 / future RT / T14) before OV-1 lands.

*End — Rev 25. Authoritative on resolve-overlays portability (Decision B), the overlay-IR change, the `SCHEMA_VERSION = 7` pin and its single planned 7→8 bump, and the non-E6 MS flip groundwork. Rides on Rev 24 for all else.*
