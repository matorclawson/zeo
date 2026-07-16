# SOW Revision 26 — `SCHEMA_VERSION` Rebase to v8, Overlay-IR Change Re-scoped (8→9), E6/E7 Gate Lifted

**Status:** 🟢 ACTIVE & AUTHORITATIVE on its topics.
**Relationship to Rev 25:** Rides on Rev 25 §I–§VII unchanged in *intent*. **Supersedes Rev 25 only where the version arithmetic and sequencing premises changed under us:** the §0.1/§IV `SCHEMA_VERSION = 7` pin and the "the OV change is the ONE planned bump: 7 → 8" claim (the E6/E7 track already consumed 7→8 — §I); the §III OV bump arithmetic and golden-regen base (now **8→9**, regenerated **from live v8** — §III); and the §V/§VII "wait for E6 to land" gate (E6/E7 has landed and is `verify-full`-green — the gate is lifted, §V). Adds a file-layout heads-up from the `02-validate` decomposition (§II.5). Everything else in Rev 25 — **Decision B, the OV-1…OV-4 mechanics, ports-à-la-carte, cache preservation, the IR-preserving MS-08 flip, MS-09/10** — stands. Where this doc disagrees with the live repo, **the live repo wins.**
**Repo:** `sovereignagents-platform`, branch `feat/54-arxiv`. zod 4.x. Node v24.14.1 / npm 10.2.3 (engines want ≥22 / ≥10.9). Operator = riverar.
**Trigger:** the cross-track `SCHEMA_VERSION` relay finally surfaced. Rev 25 pinned 7 and reserved 7→8 for the overlay-IR change, but the parallel E6/E7 (code-block presentation) track shipped a 7→8 bump first. Rev 26 reconciles the two so the OV cut lands on the correct base instead of clobbering the E6/E7 IR addition.

---

## 0. What changed since Rev 25

1. **`SCHEMA_VERSION` is now `8`, not 7 — and the OV change did not get the 7→8 bump.** The E6/E7 track's `phase-e7-auto-variety` shipped the 7→8 bump (it added a per-moment `ResolvedBackground.seed` for seeded living-background variety, compile-time into the IR) and **regenerated `minimal-ir.json` + the goldens to v8**. So Rev 25 §IV's "the OV change is the ONE planned bump: 7 → 8" is void: 7→8 is **spent**, by a different track, for a different field. *(Grep `packages/episode-ir/src/constants.ts` as the first action of the OV cut to confirm `8` — Rev 25 §IV.discipline; live bytes win.)*
2. **The E6/E7 track has landed and is `verify-full`-green.** The whole CodeBlock + CodeNarrator spine, the presentation/pacing layer (paged caption, anchored code-panel grid, all-present reveal, pacing-lint, auto-variety, bg-expression/showcase), the **anchored-group** continuity primitive, and a **`02-validate.ts` decomposition** are all shipped. The Rev 25 §V/§VII gate — "`phase-e6-paged-caption` in flight … both the OV bump and the MS-08 flip must wait for E6 to land + commit + a fresh git check" — is therefore **satisfied**: E6 is no longer hot. MS's code cuts are unblocked, pending only a fresh `git status` check at cut time.
3. **The OV change rebases to a single 8→9 bump, additive onto live v8.** Adding the optional `sourceCard?` to `overlayVisual` is additive (a v8 IR still parses), but it remains a deliberate version event; it now reads **8 → 9**, and its golden regeneration starts **from the seed-bearing v8 base** so it never reverts `ResolvedBackground.seed` (§III).
4. **No collision to *prevent* — one to *reconcile*.** The cross-track `SCHEMA_VERSION` contention Rev 24 §IX warned about did occur, and it was resolved cleanly on the E6/E7 side (auto-variety shipped the bump + full golden regen as one coordinated cut). What remains for MS is purely to **rebase its plan onto v8**, which this revision does.

---

## I. The `SCHEMA_VERSION` reality (pinned from live, with provenance)

* **Live value: `8`** (`packages/episode-ir/src/constants.ts`). The long-running 5-vs-7 dispute Rev 25 §0.1 closed at 7 is now moot — the constant moved to 8.
* **How it got to 8:** `phase-e7-auto-variety` (E6/E7 track, shipped + green) bumped 7→8 to carry a new **`ResolvedBackground.seed`** field (per-moment seeded/bounded visual variety, computed at compile into the IR). That cut also regenerated `minimal-ir.json` and the IR goldens to v8, so the v8 base on disk already embeds `seed` on every `ResolvedBackground`.
* **Zero-IR-footprint E6/E7 work (for completeness):** the `anchored-group` primitive (`codeBlock.span:"act"`) and the background-expression wiring made **no** schema change — they ride existing fields. So the *only* IR delta between the Rev 25 v7 assumption and live is `ResolvedBackground.seed` (+ the version literal). The OV change must preserve it.
* **Discipline (unchanged, Rev 24 §IX.1 / Rev 25 §IV):** no further bump without sign-off; grep `constants.ts` first on every IR-touching cut; on a literal-mismatch test failure suspect a stale fixture (`minimal-ir.json` / `002`) before suspecting logic.

---

## II. Decision B still stands — only the arithmetic and the golden base move

**Decision B is unchanged:** make `resolve-overlays` portable by enriching the IR so the source-card render inputs survive into `overlayVisual`, then port the stage into `@sa/episode-materializer`, accepting one deliberate `SCHEMA_VERSION` bump. The §I finding behind it (the compiled `overlayVisual` carries only `resolvedPath`; the source-card content is dropped at emit; a post-compile stage has nothing to render *from*) is untouched by the version rebase.

What Rev 26 changes about B is narrow and mechanical:

1. The bump is **8 → 9**, not 7 → 8.
2. The additive-parse guarantee reads **"a v8 IR still parses"** (the new `sourceCard?` is optional).
3. **Golden regeneration starts from the live v8 base** (which carries `ResolvedBackground.seed`), so the regenerated `002` / `minimal-ir.json` go **v8 → v9 on top of `seed`** — never from a stale v7 snapshot, which would silently drop `seed` and re-break the E6/E7 track. This is the load-bearing correction of Rev 26.
4. The MS-08 audio flip remains **IR-preserving** — it now preserves **v8** (soon v9), still no bump.
5. **File-layout heads-up — `02-validate.ts` was decomposed (E6/E7 `phase-e7-validate-split`).** The 2495-line monolith is now a ~106-line orchestrator plus section modules under `packages/episode-compiler/src/stages/validate/**`; **overlay validation now lives in `stages/validate/overlays.ts`** (and the retired generated-track blocks under `validate/fx/`). The split is behavior-preserving (public surface unchanged: `validateProtocol` + the validated-shape types still export from `02-validate.ts`), but **any OV/MS preflight `grep -qF` anchor that previously matched overlay-validation strings inside `02-validate.ts` must be re-anchored on `validate/overlays.ts`.** The `04-resolve` `resolveOverlays`/`assignSourceCardContent` and `05-emit` `ResolvedOverlay → overlayVisual` paths the OV cut actually edits are **unchanged** by the split.

---

## III. Scope — the Overlay-IR Change (`phase-ms-ov-*`), rebased to v8→9

Unchanged from Rev 25 §III except the version arithmetic and golden base. Restated with the corrections folded in:

**OV-1 — enrich the `overlayVisual` StageEvent (`@sa/episode-ir`).** Add the source-card render inputs as an optional `sourceCard?` sub-object (mirror `SourceCardOverlayContent`: `outlet, title, authors[], arxivId, handle, displayName, text, timestamp, avatar, theme, verified`) plus the `kind`/`source` for the sticker-vs-card branch. Keep `resolvedPath` (+ placement/size). **Additions optional** ⇒ a **v8** IR still parses; the materializer requires them present to render a cache *miss*. **Bump `SCHEMA_VERSION` 8 → 9.**

**OV-2 — populate at emit (`05-emit`).** Where `ResolvedOverlay → overlayVisual` drops content today, copy the source-card fields through. **Do not recompute `cacheKey`** — carry the one `04-resolve` already computed (`sourceCardCacheKey = sha256("source-card|<content fields joined>|CARD_STYLE_VERSION")`, `CARD_STYLE_VERSION` currently `"2"`). Import the real key derivation; never reimplement (Rev 24 §III.69 — a drifted key burns API quota and orphans the `anchors` cache).

**OV-3 — port the stage into `@sa/episode-materializer/src/resolve-overlays/`** as `resolveOverlaysStage: MaterializeStage<ResolveOverlaysStats>`:
* `run(ep, ctx)` walks `ep.stageTimeline.filter(e => e.kind === "overlayVisual")`, de-dupes by `cacheKey`, ensures `<ctx.mediaRoot>/<resolvedPath>` exists per unique overlay.
* **source-card** miss → `ctx.renderSourceCard(content, avatarDataUri)` → write PNG. **sticker-image** miss → fail-loud (or warn under `ctx.allowPlaceholders`); never fetch/transcode. **paper-anchor/`capture`** is vestigial post-T6-pivot — port the type, do not wire a screenshot port.
* Avatar data-URI resolution stays in the stage (`<mediaRoot>/avatars/<avatar>.png` → base64 data URI, else placeholder/throw per `allowPlaceholders`).
* **Ports à la carte via `MaterializeCtx`:** add `renderSourceCard?: RenderSourceCardFn`. The materializer declares the port type and **never imports `@sa/image`** (Playwright/SSR out of its import graph — Rev 24 §VI.3); the orchestrator injects `@sa/image`'s `renderArxivCard`/`renderXCard`.
* No IR mutation — returns stats only, writes bytes to the `anchors` cache. Tests narrow to a `stageTimeline` overlayVisual slice, never a full strict `CompiledEpisode`.

**OV-4 — relocate the call.** Remove the orchestrator's stage-4.5 `runResolveOverlaysStage(resolved, …)` from the compile path; run `resolveOverlaysStage` inside the materializer's `runStages`. This makes `compile()` pure w.r.t. overlay bytes. Do the OV **8→9** bump as a single coordinated event, settle goldens, then the IR-preserving MS-08 audio flip.

**Cache preservation (must hold).** `cacheKey` is content-addressed and unchanged, so every already-materialized `anchors/<cacheKey>.png` stays a hit after the move. HARD proof: a warm-cache re-materialize of an overlay-bearing episode makes **0 `renderSourceCard` calls**.

**Acceptance (version-updated).** (1) `@sa/episode-ir` typecheck/test green with `SCHEMA_VERSION = 9` and the enriched `overlayVisual`, **`ResolvedBackground.seed` still present** (assert it survived); (2) `002` golden + `minimal-ir.json` regenerated **from the v8 base to v9** and deep-equality-asserted (diff shows the `overlayVisual` enrichment **and** the retained `seed`, nothing else); (3) materializer `resolveOverlaysStage` green in sandbox against an overlayVisual fixture (source-card hit/miss, sticker hit/miss, avatar present/absent, empty timeline = zero work); (4) warm re-materialize = 0 render calls; (5) `make verify-full` + an actual render of an overlay-bearing fixture (903 `fixture-e2-paper-anchor`).

---

## IV. SCHEMA_VERSION — pinned & bump plan (rebased)

* **Now: 8** (live constant; reached via the E6/E7 `auto-variety` 7→8 bump that added `ResolvedBackground.seed`). Freeze across MS/RT/E6/E7.
* **The OV change is MS's single planned bump: 8 → 9.** It must regenerate goldens **from the seed-bearing v8 base**. The audio MS-08 flip stays IR-**preserving** (no bump). RT and T14 inherit the v8→v9 freeze; T14 runs after MS-08 and the OV bump settle.
* **Coordination owners to notify before OV-1 lands:** the E6/E7 track (so it knows v9 supersedes its v8 and that `seed` was preserved), and any future RT / T14 work keyed to the version literal. The 7→8 event is **already done and communicated by virtue of being shipped**; OV is the next single event.

---

## V. MS remaining work (updated) & sequencing — gate lifted

| Item | State |
|---|---|
| Audio/dialect chain (synth, align, extract, retime, music-bed, translate) | ✅ ported & live-green (unchanged from Rev 25) |
| `resolve-overlays` | 🔵 **Decision B** → `phase-ms-ov-*` (§III), rebased to **8→9**. **No longer gated on E6** (E6/E7 landed); proceed after a fresh `git status` check. |
| **MS-08 flip** (audio) — point `runMaterializationStages` → `runStages(ctx)`, retire inline `05.x` | 🟡 IR-preserving (preserves **v8/soon-v9**). Ungated on E6; still needs fresh git + fresh full-IR dump + heavy nested schemas (G-1) + a `video-human` fixture (G-3) + the warm-cache hard gate (G-2). |
| MS-09 (move + migrate `apps/preview`; root `no-restricted-imports`; register materializer tsconfig in root STRICT) | ⬜ after flip |
| MS-10 (immutable hand-off) | ⬜ optional, per Rev 24 Decision B (in-place vs hand-off) |
| `07-emit-actions-json` | ⬜ disputed — recommend leave in compiler |

**Sequencing rule (rebased).** The E6/E7 gate is lifted. The remaining ordering is internal to MS: do **G-1 + G-2** groundwork now (they touch no schema and no E6 file), then the **OV 8→9** cut (bump + golden regen from v8), then the **IR-preserving MS-08** flip. Re-grep `constants.ts` (expect `8`) and run a fresh `git status` immediately before the OV cut — if any further E6/E7 or MS schema work has landed in the interim, reconcile the base again before bumping.

---

## VI. Non-E6 groundwork (still valid; base is now v8)

Unchanged in purpose; the only edit is that recon now dumps the **current v8** `overlayVisual` shape (pre-OV), not v7.

**G-1 — heavy nested-schema dump (recon; unblocks the strict fake episode + OV tests).** Build a *strict* fake `CompiledEpisode` so full-episode tests stop hitting the loose-fake-passes / strict-rejects failure mode. Need the real shapes of `ResolvedVisual`, `ResolvedCharacter`, `CoverConfig`, `CtaConfig`, `DebugSummary`, `EpisodeMeta`, the full **v8** `overlayVisual` member, **and `ResolvedBackground` (now carrying `seed`)** so the fake is v8-faithful. Recon command (label updated to v8):

```sh
{
echo "=== SCHEMA_VERSION (expect 8) ==="
grep -n "SCHEMA_VERSION" packages/episode-ir/src/constants.ts
echo "=== CompiledEpisode + EpisodeMeta ==="
F=$(grep -rl "CompiledEpisodeSchema\|export const CompiledEpisode" packages/episode-ir/src | head -1); echo "file: $F"
grep -n "EpisodeMeta\|CompiledEpisode\|DebugSummary\|CoverConfig\|CtaConfig\|pillar\|cover\|cta" "$F"
echo "=== heavy nested schemas (dump each block) ==="
for s in ResolvedVisual ResolvedCharacter ResolvedBackground CoverConfig CtaConfig DebugSummary; do
  echo "----- $s -----"
  G=$(grep -rl "$s" packages/episode-ir/src | head -1); grep -n "$s" "$G" | head -3
done
echo "=== overlayVisual member (current v8 shape, pre-OV) ==="
H=$(grep -rl "overlayVisual" packages/episode-ir/src | head -1)
sed -n "$(grep -n 'overlayVisual' "$H" | head -1 | cut -d: -f1),+30p" "$H"
} > /tmp/sa_ir_heavy.txt 2>&1
```

**G-2 — warm-cache 0-API/0-ffmpeg re-materialize gate (the MS-08 HARD gate; sandbox-buildable now).** Compose the ported stages via `runStages` over a fixture with *counting* ports (`tts`/`asr`/`extractor`/`renderSourceCard`), run `materialize` twice against shared warm caches, assert the **second run makes 0 provider calls / 0 ffmpeg invocations**. Unchanged; buildable today against the existing ported stages.

**G-3 — `video-human` fixture spec (recon-gated).** MS-08's `video-audio` branch and RT lipsync need a small `video-human` fixture (`002` is cartoon-only). Recon how `902 fixture-attention-video-overlay` authors the live `audioSource: "video"` surface before writing the `.md`. Deferred until after G-1/G-2.

---

## VII. Immediate next actions

1. **Now (one command):** grep `packages/episode-ir/src/constants.ts` to confirm `SCHEMA_VERSION = 8` and eyeball `ResolvedBackground` for `seed` — the two facts Rev 26 rebases on. If either differs from this doc, reconcile before proceeding (live bytes win).
2. **Now (recon):** run **G-1** so the strict fake `CompiledEpisode` + OV `overlayVisual` tests are v8-faithful (includes `ResolvedBackground.seed`).
3. **In parallel (sandbox, no recon):** build **G-2**, the warm-cache 0-call re-materialize gate over the already-ported audio stages.
4. **Then (ungated on E6; fresh `git status` first):** the `phase-ms-ov-*` cuts (OV-1…OV-4) as the single **8 → 9** bump with golden regen **from the v8 base** (assert `seed` survives), then the IR-preserving MS-08 audio flip.
5. Notify the §IV coordination owners (E6/E7, future RT, T14) that **v9 supersedes v8** and that `ResolvedBackground.seed` was carried through — so no one regenerates a golden from a pre-`seed` snapshot.

*End — Rev 26. Authoritative on the `SCHEMA_VERSION` rebase to v8 (the OV change did not get 7→8; the E6/E7 `auto-variety` cut did, for `ResolvedBackground.seed`), the overlay-IR change re-scoped to a single 8→9 bump regenerated from the seed-bearing base, the lifted E6/E7 sequencing gate, and the `02-validate` decomposition heads-up for overlay-validation anchors. Rides on Rev 25 (and Rev 24 beneath it) for all else — Decision B, OV-1…OV-4 mechanics, ports-à-la-carte, cache preservation, MS-08/09/10.*
