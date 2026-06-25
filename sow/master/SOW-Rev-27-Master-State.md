# SOW Revision 27 — MS-08 Audio Flip Shipped & Committed; Compiler-Purity (MS-09) and OV (8→9) Are the Front

**Status:** 🟢 ACTIVE & AUTHORITATIVE on its topics.
**Relationship to Rev 26:** Rides on Rev 26 §I–§VII unchanged in *intent*. **Supersedes Rev 26 only where the MS-08 flip's completion inverts the sequencing premise:** Rev 26 §V sequenced "G-1 + G-2 groundwork → OV 8→9 → the MS-08 flip," but in fact **the IR-preserving MS-08 audio flip shipped first** — applied live-green and committed on `feat/54-arxiv`, at **v8, with no bump** — without needing the OV cut, the strict fake episode (G-1), or the `video-human` fixture (G-3). So OV is now a *standalone follow-on*, not a predecessor, and the load-bearing next step is **MS-09 (compiler purity + boundary)**, not the flip. Everything Rev 26 says about OV mechanics (Decision B, OV-1…OV-4), the v8 rebase, cache preservation, and the §VI groundwork **stands**; only the flip's status, the music-bed home, and the work queue move (§0-Δ, §V, §VII). Where this doc disagrees with the live repo, **the live repo wins.**
**Relationship to Rev 25 (inherited via Rev 26):** unchanged — Decision B, OV-1…OV-4 mechanics, ports-à-la-carte, cache preservation, MS-09/10 all stand.
**Repo:** `sovereignagents-platform`, branch `feat/54-arxiv`. zod 4.x. Node v24.14.1 / npm 10.2.3 (engines want ≥22 / ≥10.9). Operator = riverar.
**Trigger:** the MS-08 audio flip landed (the load-bearing swap pointing `runMaterializationStages` at the materializer's `runStages` and retiring the six inline `05.x` stages), proven live-green and committed. Rev 27 records that, corrects the now-inverted sequencing, surfaces the post-flip compiler-purity gap (the composition root still lives in the compiler), and flags the still-unwired music-bed module.

---

## 0-Δ. What changed since Rev 26 (read first — the MS-08 flip shipped)

1. **The IR-preserving MS-08 audio flip shipped (`phase-ms-10-flip`), applied live-green, committed.** `runMaterializationStages` (`packages/episode-compiler/src/stages/05-materialize.ts`) now delegates to the materializer's `runStages([narrate-code, translate, extract-video-audio, synth, align, retime], ctx)`; the **six inline `05.x` stage files are deleted**; a `compose-materialize` test locks chain order + skip offline; the narrate-code dead-init hardening is folded in. Gate PASSED: compiler `typecheck` + `lint:ci` + `test`, materializer `test`, and `make verify-full`. It **preserved v8 — no bump**, exactly as planned. (HEAD `3375181` is the follow-up "clean tarball" commit + this `sow/` doc; the flip itself is the commit beneath it. Installer artifacts are now `.gitignore`d.)
2. **Sequencing inverted vs Rev 26 §V.** The flip went *before* OV. Being IR-preserving, it needed neither the OV bump nor G-1/G-3; it was proven by an offline compose-order/skip test plus the live build gate. So Rev 26's "G-1 + G-2 then OV then flip" ordering is moot for the flip. What's left is **MS-09 (purity)** and the **OV 8→9** cut, which are independent of each other.
3. **The flagged AudioCache risk resolved green.** The flip was the first place `AudioCache` is typechecked against `CacheStore<Buffer>` (the materializer only ever took an injected `ctx.cache`; its tests use fakes). It compiled clean — AudioCache structurally satisfies the store; no adapter was needed.
4. **G-2 is structurally satisfied; one live confirmation remains.** The flip preserved every cache dir + key, and per-stage byte-identity was proven at each port, so warm hits hold by construction. The single outstanding *behavioral* confirmation is a live warm re-materialize of a real episode showing **0 provider / 0 ffmpeg calls** over the full flipped chain — recommended to formally close the MS-08 HARD gate (it is **not** part of `make verify-full`, which runs typecheck/lint/test only).
5. **Compiler-purity gap (new, load-bearing).** The flip made `05-materialize.ts` the *composition root* but left it **inside `@sa/episode-compiler`**, still statically importing `RimeTTS` / `AudioCache` / `SpeechmaticsASR`. The flip moved the *stage logic* out; it did **not** make the compiler pure. Closing that is **MS-09**, now promoted from tail-cleanup to the active next step (§V).
6. **Music-bed home confirmed unwired (correction to Rev 26 §V).** As Rev C suspected: music-bed is **not** in the flipped chain — it runs in `compile()` (orchestrator), while the materializer's `music-bed/` module (MS-07j/k) sits **built but unwired**. That dangling module is exactly the forkable dead code the doctrine warns against and needs a home decision (wire-in-and-purify vs delete-the-module — §V). Rev 26 §V's "music-bed ✅ ported & live-green" is corrected here to **ported but UNWIRED**.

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
4. The MS-08 audio flip **shipped IR-preserving at v8** (committed; §0-Δ) — still no bump. OV's **8 → 9** now lands *on top of* the already-flipped chain rather than before it.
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

**OV-4 — relocate the call.** Remove the orchestrator's stage-4.5 `runResolveOverlaysStage(resolved, …)` from the compile path; run `resolveOverlaysStage` inside the materializer's `runStages`. This makes `compile()` pure w.r.t. overlay bytes. Do the OV **8→9** bump as a single coordinated event and settle goldens. (The IR-preserving MS-08 audio flip **already shipped** at v8 — OV lands *on top of* the flipped chain, not before it.)

**Cache preservation (must hold).** `cacheKey` is content-addressed and unchanged, so every already-materialized `anchors/<cacheKey>.png` stays a hit after the move. HARD proof: a warm-cache re-materialize of an overlay-bearing episode makes **0 `renderSourceCard` calls**.

**Acceptance (version-updated).** (1) `@sa/episode-ir` typecheck/test green with `SCHEMA_VERSION = 9` and the enriched `overlayVisual`, **`ResolvedBackground.seed` still present** (assert it survived); (2) `002` golden + `minimal-ir.json` regenerated **from the v8 base to v9** and deep-equality-asserted (diff shows the `overlayVisual` enrichment **and** the retained `seed`, nothing else); (3) materializer `resolveOverlaysStage` green in sandbox against an overlayVisual fixture (source-card hit/miss, sticker hit/miss, avatar present/absent, empty timeline = zero work); (4) warm re-materialize = 0 render calls; (5) `make verify-full` + an actual render of an overlay-bearing fixture (903 `fixture-e2-paper-anchor`).

---

## IV. SCHEMA_VERSION — pinned & bump plan (rebased)

* **Now: 8** (live constant; reached via the E6/E7 `auto-variety` 7→8 bump that added `ResolvedBackground.seed`). Freeze across MS/RT/E6/E7.
* **The OV change is MS's single planned bump: 8 → 9.** It must regenerate goldens **from the seed-bearing v8 base**. The audio MS-08 flip **shipped** IR-**preserving** (no bump; it preserved v8). RT and T14 inherit the v8→v9 freeze; T14 runs after the OV bump settles.
* **Coordination owners to notify before OV-1 lands:** the E6/E7 track (so it knows v9 supersedes its v8 and that `seed` was preserved), and any future RT / T14 work keyed to the version literal. The 7→8 event is **already done and communicated by virtue of being shipped**; OV is the next single event.

---

## V. MS remaining work (updated) & sequencing — gate lifted

| Item | State |
|---|---|
| Audio/dialect chain **wired into the flipped chain** (narrate-code, translate, extract, synth, align, retime) | ✅ ported, live-green, **and now the active materialization path** (post-flip) |
| **music-bed** | ⚠️ **ported but UNWIRED** (correction to Rev 26): runs in `compile()`; the materializer `music-bed/` module is built but not in `runStages`. Needs a home decision (§V sequencing): **C1** wire it into the chain + remove from `compile()` (completes purity) or **C2** keep in `compile()` + delete the dangling module. Do not leave it dangling. |
| `resolve-overlays` | 🔵 **Decision B** → `phase-ms-ov-*` (§III), rebased to **8→9**. Ungated; now a standalone follow-on (no longer a flip predecessor). Proceed after a fresh `git status` + `constants.ts` grep. |
| **MS-08 flip** (audio) — point `runMaterializationStages` → `runStages(ctx)`, retire inline `05.x` | ✅ **SHIPPED & COMMITTED** (preserved v8; six inline stages deleted; compose-order test added). One formality remains: a live warm re-materialize = 0 provider/0 ffmpeg to close the HARD gate (§0-Δ.4). |
| **MS-09** (compiler purity + boundary) — **now the active endgame** | 🟡 **NEXT.** The flip left the composition root (`buildMaterializeCtx` + `RimeTTS`/`AudioCache`/`SpeechmaticsASR` imports) **inside the compiler**, so it is not yet pure. Relocate the composition root into `@sa/episode-materializer` (export `materialize(episode, options)`); drop the compiler's `@sa/voice/adapters/*` + `@sa/studio/preview` deps; migrate `apps/preview` (via `studio/src/preview/materialize-one.ts`) **and** the compiler `cli/materialize.ts` to import from the materializer (**no re-export shim**); add the root `no-restricted-imports` block on `packages/episode-compiler/src/**` (forbid TTS/ASR/ffmpeg/materializer-stage imports; grandfather `07`'s `@sa/studio/actions` import); register the materializer tsconfig in the root STRICT `parserOptions.project`; add a `verify.sh` negative grep. |
| MS-10 (immutable hand-off) | ⬜ optional, per Rev 24 Decision B (in-place vs hand-off) — recommend defer/drop unless a consumer needs it |
| `07-emit-actions-json` | ⬜ disputed — recommend leave in compiler (effectful CLI sidecar, ring-fenced) |

**Sequencing rule (post-flip).** The E6/E7 gate is lifted *and* the flip is done, so the remaining work is two independent tracks. **Track 1 (the headline — finish purity):** **MS-09** — relocate the composition root out of the compiler so it's genuinely pure, migrate `apps/preview` + the compiler CLI, and lock the boundary lint; fold the **music-bed home decision** (C1 vs C2) into it. **Track 2 (independent, optional, the one schema-touching cut):** the **OV 8→9** cut — do **G-1** recon first so the strict fake `CompiledEpisode` + OV tests are v8-faithful, then OV-1…OV-4 (bump + golden regen from the v8 base, assert `seed` survives), with **G-3** for the `video-audio` proof. MS-09 and OV can land in either order. Re-grep `constants.ts` (expect `8`) and run a fresh `git status` immediately before the OV cut; if any further schema work has landed, reconcile the base again before bumping. (The flip's own HARD-gate formality — a warm 0-API/0-ffmpeg re-materialize — can be run at any time; it's cheap and closes §0-Δ.4.)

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

**G-2 — warm-cache 0-API/0-ffmpeg re-materialize gate (the MS-08 HARD gate).** ✅ **Structurally satisfied by the flip** (which preserved every cache dir + key; per-stage byte-identity was proven at each port) — see §0-Δ.4. The one residual is a *live* warm re-materialize of a real episode asserting **0 provider calls / 0 ffmpeg invocations** over the full flipped chain; it is not part of `make verify-full`, so run it once as the closing formality. The counting-port harness shape below remains the template for that confirmation: compose the ported stages via `runStages` over a fixture with *counting* ports (`tts`/`asr`/`extractor`/`renderSourceCard`), run `materialize` twice against shared warm caches, assert the **second run makes 0 provider calls / 0 ffmpeg invocations**. (It also remains the harness OV-3's `renderSourceCard` 0-call proof reuses.)

**G-3 — `video-human` fixture spec (recon-gated).** MS-08's `video-audio` branch and RT lipsync need a small `video-human` fixture (`002` is cartoon-only). Recon how `902 fixture-attention-video-overlay` authors the live `audioSource: "video"` surface before writing the `.md`. Deferred until after G-1/G-2.

---

## VII. Immediate next actions

1. **Now (formality, closes the MS-08 HARD gate):** run a live warm re-materialize of a real overlay/audio-bearing episode and confirm **0 provider / 0 ffmpeg calls** over the flipped chain (§0-Δ.4). Cheap; it's the one behavioral proof `make verify-full` didn't cover.
2. **Decide music-bed's home (don't leave the module dangling):** **C1** wire the materializer `music-bed/` into the chain + remove the call from `compile()` (completes purity; a compile-only IR then carries no music events — `materialize` re-runs `buildDebugSummary`, confirm no consumer reads music off an un-materialized IR), or **C2** keep music-bed in `compile()` + delete the unwired module. Recommend C1 if MS-09 is being done anyway.
3. **MS-09 (the headline — make the compiler pure):** relocate the composition root (`runMaterializationStages` + `buildMaterializeCtx` + the `RimeTTS`/`AudioCache`/`SpeechmaticsASR` imports) out of `@sa/episode-compiler` into `@sa/episode-materializer`; migrate `apps/preview` + the compiler `cli/materialize.ts` (no shim); add the root `no-restricted-imports` boundary + materializer-tsconfig STRICT registration + `verify.sh` negative grep. First recon: `grep -rn runMaterializationStages apps/preview/src packages/studio/src`, the materializer `src/index.ts` exports, and `cli/materialize.ts`.
4. **In parallel / either order — the OV 8→9 cut (ungated):** grep `packages/episode-ir/src/constants.ts` to confirm `8` + eyeball `ResolvedBackground` for `seed`; run **G-1** so the strict fake + OV tests are v8-faithful; then `phase-ms-ov-*` (OV-1…OV-4) as the single **8 → 9** bump with golden regen **from the v8 base** (assert `seed` survives), with **G-3** (`video-human` fixture) for the `video-audio` branch.
5. Notify the §IV coordination owners (E6/E7, future RT, T14) that **v9 supersedes v8** and that `ResolvedBackground.seed` was carried through — so no one regenerates a golden from a pre-`seed` snapshot.

*End — Rev 27. Authoritative on the **MS-08 audio flip having shipped** (IR-preserving at v8, committed; six inline `05.x` stages retired; chain wired through the materializer's `runStages`), the now-inverted sequencing (flip went before OV), the post-flip **compiler-purity gap** that promotes **MS-09** to the active next step, the **unwired music-bed** correction, and the **OV 8→9** cut as a standalone follow-on. Rides on Rev 26 (and Rev 25/24 beneath it) for all else — the `SCHEMA_VERSION` v8 rebase, Decision B, OV-1…OV-4 mechanics, ports-à-la-carte, cache preservation, the `02-validate` decomposition heads-up, and MS-10. Where this doc disagrees with the live repo, the live repo wins.*
