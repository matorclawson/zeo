# SOW Revision 28 — Unified Master State: the End-to-End arXiv→Episode Pipeline, the Per-Track Agent Programs Folded In, and the Notation-Narration Gap Named

**Status:** 🟢 ACTIVE & AUTHORITATIVE.
**Relationship to Rev 27:** Rides on Rev 27 (and Rev 21–26 beneath it) **unchanged** for every platform topic — the MS materializer-split (MS-08 flip shipped, MS-09 + OV the front), the RT dual-renderer plan, the E6/E7 code-block spine, the T-series diagram/agent roadmap, the fixture discipline, `SCHEMA_VERSION = 8` (OV is the single planned 8→9 bump), and the whole Operating Doctrine. **Rev 28 adds three things Rev 27 did not carry, and supersedes nothing:**
1. **It folds the four per-track *agent* programs into the master state for the first time** — BR (speech-bubble redesign), WP (world-props / scene-director), HUD (social-shorts), LS (LLM language server). These ran as their own SOW lineages (`sow/speechbubble`, `sow/worldprops`, `sow/hud`, `sow/llmals`) and were never reconciled into the master roadmap. §IV catalogs them.
2. **It draws the end-to-end arXiv→episode pipeline as one map** (§II) so the gaps between "a primitive renders" and "a paper becomes an episode at daily cadence" are visible in one place.
3. **It names a real, undocumented, unbuilt gap the operator surfaced: notation does not reach the *voice* in spoken form** — KaTeX/math/`\term{}` in a caption renders correctly on screen (T4) but is handed to the TTS as literal characters, so `$x^2$` is spoken as "dollar sign x caret two." §V scopes the fix as a new workstream.

**Repo (platform):** `sovereignagents-platform`, branch `feat/54-arxiv`. **Per-track worktrees:** `sovereignagents-br` (`feat/br-bubble-redesign`), `sovereignagents-wp` (`feat/wp-world-props`), `sovereignagents-hud` (`feat/hud-format-repatriation`), `sovereignagents-ls` (`feat/ls-notation`) — per-track git worktrees over a shared object store; integration is `feat/54-arxiv`. zod 4.x. Node v24.14.1 / npm 10.2.3 (engines want ≥22 / ≥10.9). Operator = riverar. SOWs home: `sovereignagents-sows`.
**Where this doc disagrees with the live repo, the live repo wins.** Grep `packages/episode-ir/src/constants.ts` for `SCHEMA_VERSION` as the first action of any IR-touching cut.

---

## 0. Read first — the two-sentence state

The **platform** can compile a hand-authored `source.md` into a deterministic, materialized IR and render it to a Kurzgesagt-tier MP4 (compile pure-ish, materialize effectful, Remotion renders); the architecture endgame (MS-09 compiler purity + the OV 8→9 overlay cut) and the dual-renderer (RT) are the remaining platform work, and four diagram primitives + the authoring agent (T15) are the remaining content/automation work. The **per-track agent programs** are polishing the visual substrate the episodes are built from — BR is landing speech-bubble placement (a long coordinate-space saga, now root-caused and near committed-complete), WP has shipped the scene-director and is authoring the *world-logic* (what belongs in each scene; the two-world physical/ether split), HUD is mid-Arc-2 building the social-shorts elevation (adopting WP's atmospherics), LS is held at a clean resting point pending HUD's schema freeze. **The biggest end-to-end gaps for "an arXiv paper becomes an episode daily" are: the authoring agent (T15) does not exist, four explanatory diagram primitives are unbuilt, and — newly named — math/notation never gets converted to spoken form for the narration.**

---

## I. Operating Doctrine (binding on every session, every track)

These rules were paid for with regression tails and multi-rev debugging saga. They are the accumulated, load-bearing wisdom of the whole program — platform and per-track alike.

### I.A — The core method
1. **Grep first; live bytes win.** Over recon, over this SOW's prior claims, over inferences, over a file's own comments, over a prior rev's pin, over the plan. Pin anchors against the real current bytes; build to the *as-built* contract. When a doc and the repo disagree, the repo is right.
2. **Everything ships as one idempotent, uniquely-versioned tarball** — never loose edits. File set → prove mechanics in the sandbox against faithful strict fixtures → package one tarball → operator applies + runs `verify.sh` then `make verify-full`. **APPLY ≠ COMMIT.** Tarball-name prefixes must be mutually non-prefixing.
3. **The sandbox proves mechanics; the render is the only aesthetic verdict.** A green tsc/lint/test/sandbox can sit atop a render that fails. **Verify the FULL gate — `lint:ci` + tsc + tests, fresh cache — not a subset; a cache can hide a failing gate** (the cached-green is a prediction, the fresh run is the measurement). Per-package green hides cross-package breakage; the bar is `make verify-full` *plus an actual render*.
4. **One defect / cut / gate at a time**, each independently green before the next. Design-first for cross-cutting decisions: surface the design with byte evidence + a recommendation, get it ruled, build on the ratification. Never author an abstraction against an undefined target (defer until a real second consumer shapes it).
5. **When in doubt, ASK; resolve gated decisions before building the gated thing.** Escalate shared-contract changes rather than self-directing them. A conditional ruling plus the recon that resolves its condition *is* the decision — don't re-escalate it.
6. **Every feature ships a `fixture-*` coverage episode** — the regression net, the living documentation, and the RT fold input. A feature isn't done until its fixture exercises the whole surface + an empty/negative closer, renders, and has a capture baseline.

### I.B — The meta-lesson (the spine of the whole program)
**Every verification layer can be green while a more-ground-truth layer reveals failure. Measure the most-ground-truth thing; verify against the shipped artifact, not a proxy. When the instrument and the render disagree, suspect the instrument and ask *why* — that question surfaces the real bug.** The render is the verdict; the formula must predict the render before you change the formula (read the unread transform first). This single lesson, in different clothes, is behind nearly every banked failure class below.

### I.C — Banked failure classes (all are *fail-closed-vs-silent-default* / *wrong-frame-of-reference*)
- **Cached / proxy green:** a `--cache` (lint), a `git worktree list` (vs the dir's existence), an affine-fit prediction — all can report green while the fresh/ground-truth run reports red. Run the fresh thing; check the real condition, not a proxy.
- **Grep-count false-green:** a grep that *counts* is not fail-closed; the parser/compiler is (a `\n`-corrupted string greps as present, tsc rejects it). Use the compiler as the exhaustiveness oracle for closed enumerations.
- **Grep-miss ≠ bytes-absence:** a narrow pattern missing is an inference, not a measurement; confirm absence with a targeted read.
- **Silent-default key-miss:** a per-key lookup with a default fallback fails *silently into the default* on a key mismatch (the `rod`≠`profrod` bug — dead per-character anchor for an entire arc), looking partially-working when never-consumed. Assert the key over a closed keyset; don't default silently.
- **Lying text next to code:** a doc-comment / a SOW pin / a "stays here" comment can lie about the code it sits beside (the `sceneHooks` shim named the wrong re-export target; `posts.ts` claimed a mirror it wasn't). Trust the `export`/the bytes. **Don't *create* the lying comment** — fix a comment in the same cut that invalidates it.
- **Lying error message:** a `catch` that guesses ("sharp not resolvable") masks the real `ERR_MODULE_NOT_FOUND`. An error reports the real condition, never a guess.
- **One-layer-shallow recon:** confirming a field is *referenced* is not confirming it is *consumed for the purpose claimed* — trace to the geometry that uses it, not the prop that passes it (`SpeechBubble` *received* `tailAnchorY` but ignored it for tail length).
- **Wrong frame of reference:** two subsystems internally consistent but disagreeing on a shared meaning (the bubble grounded scene-blind on `floorLine` while the sprite grounded scene-aware via `INDOOR_DROP` — a 422px gap a 174px head-fraction knob could never close). The structural fix is one source both consume, at the layer that owns the fact.
- **Non-ASCII silent no-op:** `perl` without `-CSD` / a regex over a multibyte run silently no-ops on box-drawing/em-dash; source edits must be ASCII; comment-touching edits need a UTF-8-native tool (Python3) + a count==1 fail-loud assert. The right correctness check is "valid UTF-8," not "is it ASCII."
- **Tracked-shadow propagation:** a dead tracked duplicate of a live package (`.sa-backup/packages/*`) committed into the shared integration branch propagates to every track that takes the merge — worse than `.bak` cruft. Refactors that relocate a package must remove the old tracked copy.

### I.D — Structural over behavioral (the standing preference)
Make bad state unconstructable, not merely detected: per-track worktrees over remember-the-branch, `.gitignore *.bak` over don't-commit-backups, a declared per-character anchor over a brittle fraction, one scene-aware grounding source over two that must be kept in sync, two worlds whose vocabularies are structurally confined over "remember not to put an atom in an office." When a fix patches a symptom the structural cure usually lives one layer down — read for it.

### I.E — Architecture invariants (binding on all new work)
- **One pipeline, two operations:** `compile()` (pure) → IR → `materialize()` (effectful) → IR′ → renderers. MS refactors the materialize arrow; RT adds renderers off IR′ (reads materialized IR′, never runs the materializer).
- **The IR is render-target-agnostic — but notation IS in it.** No resolved ms, no panel fractions, no presentation params in the IR (carousel/dual-renderer depend on this). Reach for a new IR field only after proving the adapter/dispatcher can't derive it. KaTeX/notation is an episode concern present in the IR/render path — fold it, don't drop it.
- **Pure-core / shell split at every scale:** a primitive = pure `<name>Layout.ts` core + thin Remotion shell; the whole episode gets the same seam in RT (`sceneAt(IR,t)→SceneGraph` pure + per-renderer driver). The pure core is the golden-test surface and the Pixi/export reuse surface.
- **Heavy deps are compile-time only, reached via injected ports.** Shiki, Playwright/`@sa/image`, Rime/Speechmatics/Nebius never enter a renderer or a stage's import graph. MS's à-la-carte `MaterializeCtx` ports + `CacheStore` and RT's `IRAdapter` seam are one instinct: when `SCHEMA_VERSION` moves, edit one small adapter, not the fold.
- **Native primitives so pedagogy can participate in term-binding.** Anything explaining a concept (equations, diagrams, code) is a native primitive with *named addressable elements*, never a screenshot — that is what lets `\term{}` bind to and animate the right element (Thing 2). This is the load-bearing reason behind the source-card policy and the diagram-element-naming requirement.

---

## II. The end-to-end arXiv→episode pipeline (the map)

This is the whole arrow, paper to MP4, with the status of each stage. Read it to see where "a primitive renders" stops and "a paper becomes an episode at daily cadence" is still missing.

```
  arXiv paper / source material
        │
        ▼
 ┌──────────────────────────────────────────────────────────────────┐
 │ STAGE A — AUTHORING (source.md)                                   │   ⬜ MANUAL TODAY
 │   fetch → parse LaTeX → structure → narrative-map → dialogue →    │   (T15 agent unbuilt;
 │   insert \term{} → figure-translate → compose moments → validate  │    episodes hand-authored)
 └──────────────────────────────────────────────────────────────────┘
        │  source.md
        ▼
 ┌──────────────────────────────────────────────────────────────────┐
 │ STAGE B — COMPILE()  (pure, stages 01–05)                         │   ✅ SHIPPED
 │   parse → validate(02, now decomposed) → resolve(04) →            │   (compile not yet PURE:
 │   emit(05) → IR with EMPTY wordTimings                            │    MS-09 closes that)
 └──────────────────────────────────────────────────────────────────┘
        │  IR (notation present as display text; voice text RAW)
        ▼
 ┌──────────────────────────────────────────────────────────────────┐
 │ STAGE C — MATERIALIZE()  (effectful, runStages via materializer)  │   ✅ MOSTLY SHIPPED
 │   narrate-code → translate → extract-video-audio →                │   (MS-08 flip done;
 │   [‼ SPOKEN-FORM NORMALIZATION — MISSING, §V] →                   │    music-bed UNWIRED;
 │   synth(TTS) → align(ASR) → retime → music-bed(unwired) →         │    resolve-overlays = OV cut;
 │   resolve-overlays(OV 8→9)                                        │    ‼ no math-to-speech)
 └──────────────────────────────────────────────────────────────────┘
        │  IR′ (wordTimings populated; overlay PNGs materialized)
        ▼
 ┌──────────────────────────────────────────────────────────────────┐
 │ STAGE D — RENDER  (Remotion dispatchers paint IR′ → MP4)          │   ✅ SHIPPED (Remotion)
 │   captions · code-blocks · source-cards · video-human ·           │   🟡 substrate polish in flight:
 │   KaTeX/notation · diagrams · SPEECH BUBBLES(BR) ·                │      BR bubbles, WP world,
 │   WORLD/SCENE props+backgrounds(WP) · HUD shorts(HUD)             │      HUD shorts
 │   RT dual-renderer (Pixi real-time + headless export) — PLANNING  │   🟡 RT in planning
 └──────────────────────────────────────────────────────────────────┘
        │
        ▼
   Kurzgesagt-tier episode (and the real-time "teaching tamagotchi", once RT lands)
```

**The honest read of the map.** Stages B–D work today for a *hand-authored* paper: the operator can write a `source.md`, compile/materialize/render it, and get a high-quality episode. Three things stand between that and "daily, from an arXiv ID":
- **Stage A (the agent) does not exist** — every episode is hand-authored. This is the single biggest end-to-end gap (T15).
- **Stage C has a hole in the voice path** — math/notation reaches the TTS as literal characters (§V). The episode *looks* right; it *sounds* wrong wherever there's an equation.
- **Stage D's explanatory vocabulary is incomplete** — only one of five diagram primitives is built (matrix/T8), and the substrate primitives (bubbles, world) are mid-polish on the per-track programs.

---

## III. The platform tracks (ride on Rev 27 — status + the front)

### III.1 — MS · Materializer split (`phase-ms-*`) — the architecture endgame
- **Done & committed:** the entire audio/timing chain ported and live-green; the **MS-08 flip shipped** (`runMaterializationStages` delegates to the materializer's `runStages`; six inline `05.x` stages deleted; preserved v8, no bump). The flip's one residual formality is a live warm re-materialize asserting **0 provider / 0 ffmpeg calls** over the full chain (cheap; not in `make verify-full`).
- **The front (Rev 27 §V):**
  - **MS-09 (compiler purity + boundary) — NEXT, the headline.** The flip left the composition root (`buildMaterializeCtx` + `RimeTTS`/`AudioCache`/`SpeechmaticsASR` imports) *inside* `@sa/episode-compiler`, so compile is not yet pure. Relocate it into `@sa/episode-materializer` (export `materialize(episode, options)`), migrate `apps/preview` + `cli/materialize.ts` (no shim), add the root `no-restricted-imports` boundary + STRICT tsconfig registration + a `verify.sh` negative grep.
  - **OV 8→9 (overlay-IR change) — independent, the single planned bump.** Enrich `overlayVisual` with optional `sourceCard?`, populate at emit (carry the existing `cacheKey`, never recompute), port `resolve-overlays` into the materializer, relocate the call. Golden-regen **from the seed-bearing v8 base** (assert `ResolvedBackground.seed` survives). Do G-1 (strict-fake recon) first.
  - **Music-bed home decision:** it runs in `compile()` while the materializer `music-bed/` module sits built-but-unwired — forkable dead code. **C1** wire it in + remove from compile (completes purity) or **C2** delete the dangling module. Recommend C1 if MS-09 is being done anyway.
  - **MS-10** (immutable hand-off): optional, recommend defer/drop. **`07-emit-actions-json`:** recommend leave in the compiler (ring-fenced effectful CLI sidecar).

### III.2 — RT · Real-time + export dual-renderer (`phase-rt-*`) — PLANNING
Drive the same IR to a **real-time Pixi renderer (the "teaching tamagotchi" learning platform)** and to MP4 from one pure fold `sceneAt(IR,t)→SceneGraph`, and unlock GPU-native backgrounds beyond the SVG/DOM ceiling. New packages `@sa/scene` (the fold + `IRAdapter` seam), `@sa/render-pixi`, `@sa/render-export`. Sequence: real-time first, export later, retire Remotion last. **RT-00 recon is the open gate** — it must pin the notation→episode-IR seam (KaTeX is a first-class episode concern RT folds, §I.E), the live `CameraDispatcher` magnitudes, the Position→pixel map, background internals, and `SCHEMA_VERSION`. The 905 notation fixture (§III.5) is RT's canonical notation fold input.

### III.3 — E6/E7 · Code-block + presentation — ✅ SHIPPED & verify-full-green
The CodeBlock + CodeNarrator spine, the presentation/pacing layer (paged caption, anchored code-panel grid, all-present reveal, pacing-lint, auto-variety, bg-expression), the **anchored-group** continuity primitive, and the **`02-validate.ts` decomposition** (now a ~106-line orchestrator + `stages/validate/**` modules; overlay validation lives in `validate/overlays.ts` — re-anchor any preflight grep there). The `auto-variety` cut is what spent the 7→8 bump (added `ResolvedBackground.seed`).

### III.4 — T-series · Content primitives & automation
- **Shipped:** T1–T8 (chassis, animated-text, furniture, **T4 KaTeX notation + `\term{}` Things 1&3**, video-human, diagram framework T7, **matrix diagram T8**), T6 source-cards, T10 code-block.
- **⬜ The four remaining diagram primitives** (each is "add a primitive to the T7 framework," template = T8's `attention-pattern`; each needs named addressable elements for term-binding + a coverage fixture):
  - **T9 `point-cloud-diagram`** — embeddings, RAG, semantic search.
  - **T11 `sequence-diagram`** — inference walkthroughs, agent loops, tool-calling traces.
  - **T12 `graph-diagram`** — architecture/concept maps, agent topology.
  - **T13 `probability-distribution`** — logits, sampling, temperature, top-k.
- **⬜ T14 `compile-integration`** — consolidate all incremental IR additions into the unified strict schema; sequence after MS-08 settles (done) + re-confirm the live schema.
- **⬜ T15 Phase F — `paper-to-episode` agent** (Stage A of the map; the biggest end-to-end gap). Manager agent + CLI limbs (`QuackPaperFetch`, `LatexParser`, `PaperStructurizer`, `NarrativeMapper`, `DialogueGenerator`, `EquationExtractor`, `FigureTranslator`, `MomentComposer`, `EpisodeValidator`) + the **Term-Binding limb (Thing 2)** that animates named diagram elements in sync with spoken `\term{}`. Gated on the primitives + T14. **The agent must author the surfaces shipped since the original spec** — code-narrated moments, source-cards, anchored groups, and (new) spoken-form notation (§V).
- **⬜ T16 `lint-modernize`** (own branch) — kill the ts-eslint OOM via `projectService: true`; ts-eslint is now 8.59.3.

### III.5 — Fixtures (standing discipline; current gaps)
Corpus: 900 captions, 901 furniture, 902 video-overlay, 903 source-card, 904 code-narrated. **Missing, priority order:**
- **905 `fixture-notation-text-coverage`** — KaTeX inline/display math + `\term{}` (Thing 1) + ASR-aligned highlight (Thing 3) + the 10 T2 animated-text primitives + empty closer. The standing proof that KaTeX renders in comic-episodes (it has none today) and RT's canonical notation fold fixture. **Now doubly important** — it is also where the spoken-form normalization (§V) gets its regression beat.
- **906 `fixture-text-effects-coverage`** — split target if 905 is unwieldy.
- **907 `fixture-diagram-matrix-coverage`** (T8) + one per new diagram as it lands.
- A small **`video-human` fixture** (002 is cartoon-only) — needed for the MS-08 warm-cache formality and RT lipsync.

---

## IV. The per-track agent programs (folded into the master state for the first time)

These four programs run as sibling implementing-Claude agents on their own worktrees, advised by Master Claude, with their own SOW lineages. They polish the *visual substrate* episodes are built from. Their committed work lands into `feat/54-arxiv` via per-track PRs (never bundled); mid-flight uncommitted work stays out.

### IV.1 — BR · Speech-bubble redesign (`feat/br-bubble-redesign`) — placement saga near committed-complete
- **Shipped (committed):** the organic-balloon arc — shadow, smooth body, tail-join, spiky-shout + tailless — through `bce0b30e` (31/31 green), reachable from integration via the earlier three-track merge.
- **The placement saga (the dominant recent thread, root PROVEN, near landing):** a long multi-rev hunt resolved through the program's core discipline (stop reasoning forward, read the live bytes). The chain of root causes, each correcting the prior:
  - A one-word **dead-key bug** (`HEAD_ANCHOR` keyed `rod` while the dispatcher passes `profrod` → every profrod lookup fell to the default; the per-character anchor was dead code for an entire arc).
  - A **detached tail** — `placeBubble`'s down-tail return carried `tailAnchorX` but no `tailAnchorY` (and `SpeechBubble` ignored it for length anyway — the one-layer-shallow recon lesson).
  - The **root: scene-blind grounding** — the bubble's `anchorYPx` knew only `floorLine`, but the sprite grounds scene-aware (`indoorGroundedBottom = floorLine − INDOOR_DROP%`), so the bubble anchored **422px too high** for every indoor character. A 174px head-fraction knob over a 422px structural gap.
  - **The fix (ruled, building):** scene-aware **grounding unification** — one `groundedBottomPx` source in `@sa/core` (next to `floorTreatment`, where its deps `floorLine`/`midLine`/`floorTreatment` live; the operator's scene-vs-character distinction: grounding is a scene concern, placement is the consumer), both `CharacterDispatcher` (sprite) and `characterLayout.anchorYPx` (bubble) consume it. Control renders prove non-indoor branches byte-stable + the indoor gap closes; the probe becomes scene-aware (sprite-grounded cross-check, so it can't stay green through a coordinate-space disagreement again).
  - **The landing:** grounding committed → `f` recalibrated on the corrected box (it *collapses* toward ~0–0.05 because grounding and the head-fraction were the same correction applied twice) → the placement saga commits complete (grounding + rekey + `tailAnchorY` + `f`), which unblocks BR's owed integration give-back.
- **The 921 stress fixture surfaced four *separable* follow-on issues** (one-defect-per-cut), sequenced: (4) move the title banner out of the character zone *first* (it's a fixture artifact contaminating every top-row read — clean the instrument before measuring); then (1) **option B — the variable-length tail connects the body to the mouth across the anticlash gap** (the proven V-d spline geometry re-pointed at the body→mouth gap, not the frame-height gap that needled 917 — this is the structural cure for detachment and the saga's true finish, landing at the true mouth vs the 0.26-eyeline floor); then (2) text-wrap overflow and (3) spiky-shout collision bounding-box as independent follow-ons.
- **Banked architecture finding (deferred cut):** the `@sa/comic-primitives` barrel welds the pure placement geometry to the React tree, which is *why* placement debugging needed full renders — a React-free subpath export is the durable fix, flagged not built.

### IV.2 — WP · World-props / scene-director (`feat/wp-world-props`) — mechanism shipped; world-logic is the live phase
- **Shipped (committed):** the **three-brick scene-director arc** — brick one (atmosphere-per-variant), brick two (weather-per-variant: the `WeatherField` primitive), brick three (THE SCENE DIRECTOR: one core `VARIANT_MAP` recipe table the engine reads to decide each scene's props + atmosphere + weather; the render layer reads and paints). Plus the **Rev R office-cityscape correction** (the skyline was a `HorizonStrip` from `addIndoorFixed`, a separate code path from `VARIANT_MAP`; dropped from windowless interiors, render-verified). All golden-light by construction (recipe-data additions don't perturb the prop-stream goldens). This work is the **`@sa/atmospherics` machinery HUD-5 adopts.**
- **The live phase — the world-logic / recipe-authoring pass (the real next work the mechanism unlocked):** the scene-director *can* decide per-scene recipes from one place, but *what each scene's recipe should be* is barely authored. The durable finding: the world-logic problem spans **both** `VARIANT_MAP` (what props) **and** `addFixedElements` (what fixed structural elements) — both encode "what belongs in this scene," both carry pre-director stale answers.
- **The operator's two-world framing (the organizing principle for the pass):** there are **two valid worlds** — a **physical** world (rooms/exteriors with floors, walls, ceilings; marketplace, lab, office, and the *missing* scenes: university hall, classroom, house) and an **ether** world (the void/living scenes with free-floating atoms/orbitals/diamonds, where explanations and the viz/infographics live). Both are valuable; the bug is a **category leak** (ether vocabulary in physical rooms reads as schlock), not junk to delete. `floorTreatment` already half-encodes the registry (`tiled`+`ground` = physical, `none` = ether). The pass is **purify** (each world's vocabulary structurally confined to its world — the immediate recipe fixes) + **grow** (author more vocabulary per world — physical scenes/props, richer ether elements). **The ether vocabulary is shared with HUD** (HUD's living-backgrounds are the same atmospherics register), so growing it serves both tracks.
- **Scope discipline for the pass:** bound it by *visible incongruity* (fix the scenes that read wrong against renders, render-verify before claiming — Rev Q's overclaim was asserting "reads as an office" without reading the pixels), not an exhaustive author-everything sweep. Each scene's authoring can be its own render-verified investigation (the office skyline took three falsified theories and a replay). Deferred: the framed-window-view primitive (a new build, scoped down by the office-bare render), WP-04b art pass, the `Z.weather` foreground band, R3 (03c clamp re-judge).

### IV.3 — HUD · Social-shorts (`feat/hud-format-repatriation`) — Arc 1 complete, Arc 2 underway
- **Arc 1 (Consolidate) ✅** — format repatriation, the **render-gate harness** (RH-3 pipeline-C still-diff, the standing render-neutrality instrument), shim-retire, cache-redirect. Four cuts, every render-neutrality claim *measured* byte-identical, not asserted.
- **Arc 2 (Finish & Elevate) underway** — the gate **inverts** (byte-identical = FAILURE; pass = the *expected* delta localized to the changed region):
  - **HUD-4 (watermark) ✅** — relocated the hud-local `MatorWatermark` to `brand/` (bytes-over-pin: the code marked it hud-specific, contradicting Rev E's generic-`BrandWatermark` pin), mounted on-by-default, verified via the inverted gate.
  - **HUD-5 (living-backgrounds) — cutting.** **Adopts WP's `@sa/atmospherics` `renderLivingBackground`** (the cross-track unblock: discovery → take the integration merge → recon against the atmospherics-bearing tree → adopt, not rebuild). New L1 layer in `VideoShell`; per-format `{variant, palette}` preset map, **all-null (opt-in)**, per-post override; **palette = the format's existing palette identity** (the bytes corrected Q1: `AtmosphericPalette` is a 5-named enum, not a color — and the HUDs were built with palettes for cross-element consistency, so the living-bg consumes the format's existing palette, not a re-derived accent match); seed = post-date; full-frame inverted gate (substantial-diff AND high-opacity-foreground-reference-unchanged); a living-bg-set fixture.
  - **Remaining:** HUD-6 motion-signatures, HUD-7 template-primitives, **HUD-8a/b/c new formats — HUD-8 freezes `DailyVideoSchema`, which is LS's trigger**, HUD-9 audio, HUD-10 guards (last).
- **Cross-track owed:** HUD's Arc-1+HUD-4 give-back *into* integration (currently a clean minimal delta — don't let it defer-decay). The lint-debt lesson (verify the full gate, not tsc-only) and the `.sa-backup` tracked-shadow flag (WP's to remove) are banked program-wide.

### IV.4 — LS · LLM language server (`feat/ls-notation`) — HELD at a clean resting point
The `SuggestionProvider` seam is built and merged (vocabulary-agnostic intent-authoring). **Held** with three named gated triggers: (1) a visual-intent render (gated on a scene-engine stage-able-vocab recon); (2) the **HUD-LS thin adapter** (gated on HUD freezing `DailyVideoSchema` via HUD-8 → fork `feat/hud-ls` from the current integration tip); (3) notation-narrator wiring. **HUD-8 is the most likely trigger to fire first** — signal LS when it lands. The pending closing SOW names the three triggers, then holds.

---

## V. ‼ The notation-narration gap — math never reaches the voice in spoken form (NEW workstream)

**The operator's flag, confirmed against the pipeline and genuinely undocumented/unbuilt.** T4 makes KaTeX render *visually* (Things 1 & 3 — the equation displays, `\term{}` colors, ASR highlights). But the **audio** path has no step that converts notation to speakable English. A caption/dialogue carrying `$x^2$`, `\sum_{i=1}^{n}`, `\alpha`, or `\term{attention}` flows into `05.6-synth` (Rime TTS) as **raw characters**, so the voice says "dollar sign x caret two," "backslash sum," "backslash alpha," "backslash term attention." The episode *looks* right and *sounds* broken wherever there is math — a direct Kurzgesagt-tier-quality blocker for the very arXiv content the system exists to explain.

**Where the hole is (Stage C of the map).** The materialize chain is `narrate-code → translate → extract-video-audio → synth → align → retime → music-bed → resolve-overlays`. **There is no spoken-form normalization between the caption/dialogue text and `synth`.** The visual text and the spoken text are the same string today; they must diverge — the screen keeps the rendered math, the voice gets the verbalized form.

**The new workstream — `phase-sp-*` (spoken-form / "speakify"):** a normalization that, before synth, rewrites narration text into speakable English:
- **Strip `\term{word}` → `word`** (keep the term, drop the macro).
- **Verbalize `$...$` / `$$...$$` math → spoken English** ("x squared," "the sum from i equals one to n," "alpha," "the integral of f of x"). This is the hard part — LaTeX/MathML-to-speech (cf. the Speech Rule Engine that drives MathJax/screen-reader math).
- **Map symbols / Greek / operators / sub-and-superscripts / fractions** to spoken names.
- **Produce a distinct spoken-text field** consumed only by synth; the display text (with notation) is untouched, so the screen and the ASR-highlight path keep the rendered form.

**The design fork to surface before building (design-first per I.A.4):**
- **Rule-based & compile-time (pure):** a deterministic LaTeX→spoken converter producing a `spokenText` IR field at compile. Pure, golden-testable, no API. Risk: math verbalization is genuinely hard to get natural with rules alone.
- **LLM-based & materialize-time (effectful, cached):** a `05.x-speakify` stage (the CodeNarrator `05.4-narrate-code` is the precedent — an LLM pass in materialize, content-hash cached) that rewrites notation-bearing text to spoken form. Higher quality on complex math; effectful, so it lives in the materializer and respects the purity boundary.
- **Recommendation to surface, not pre-decide:** likely **a hybrid** — a deterministic pass for the mechanical cases (`\term{}` strip, common symbols/Greek, simple super/subscripts) that handles most beats purely, with an optional LLM port for complex display math, injected à la carte like the other materialize ports. Recon first: how `\term{}`/`$...$` actually reach `frameCaption`/`bubble`/`overlayText`/the voice event in the live IR, and whether a `spokenText` field is the clean seam (it likely is — it keeps the IR render-target-agnostic while separating the two consumers).

**Why this is the right thing to move forward on now (§VII):** it is high-value (it fixes the single most audible quality gap for math-heavy arXiv content), well-scoped, **disjoint from BR/WP/HUD's files** (it lives in the compile/materialize pipeline, not the render substrate the siblings are polishing), and it has a clear fixture home (the 905 notation fixture gets a spoken-form beat). It is also a **T15 prerequisite** — the agent's `EquationExtractor` inserts `\term{}`/math, and those must be speakable for the agent's output to be shippable.

---

## VI. End-to-end gap inventory (what stands between today and "daily, from an arXiv ID")

Ordered roughly by leverage on the end-to-end goal.

1. **Stage A — the authoring agent (T15) does not exist.** Every episode is hand-authored. This is the largest gap; it is gated on the diagram primitives + T14 integration, and now also on §V (the agent emits notation that must be speakable).
2. **§V — notation never reaches the voice in spoken form.** The most audible quality gap; well-scoped; movable now.
3. **Four explanatory diagram primitives unbuilt (T9/T11/T12/T13).** The vocabulary to *explain* ML papers (embeddings, inference walkthroughs, architectures, distributions) is one-fifth built. Each is a framework-add on T7/T8, each needs named elements + a fixture.
4. **Thing 2 — the Term-Binding limb** (animate named diagram elements in sync with spoken `\term{}`). Part of T15; depends on the diagrams having named elements and on §V making the terms speakable.
5. **MS-09 + OV — compile is not yet pure.** The architecture endgame; unblocks clean reasoning about the pipeline and the RT split.
6. **RT dual-renderer — the real-time "tamagotchi" platform + GPU backgrounds.** Planning; RT-00 recon open.
7. **Substrate polish (BR/WP/HUD) — in flight on the per-track programs.** Bubbles landing, world-logic authoring, shorts elevation. Siblings own these.
8. **Fixtures 905/906/907 + the `video-human` fixture** — the regression net for notation, text effects, the matrix diagram, and the video-audio path.
9. **`SplitScreenDispatcher` is a week-3 stub** (panel/grid layout unconsumed) — a latent presentation gap.

---

## VII. Forward queue — what to move on NOW (parallel to the siblings)

The siblings own **BR** (land the bubble placement saga + the 921 follow-ons), **WP** (the world-logic authoring pass + the give-back merge), and **HUD** (cut HUD-5, march to the HUD-8 schema freeze). Master/operator can move the **platform and pipeline** work forward in parallel, because it is disjoint from the render-substrate files the siblings are editing. In recommended order:

1. **‼ The notation-narration workstream (§V) — `phase-sp-*`. The highest-leverage movable-now item, and the operator's flag.** Start with the **design-first recon**: how `\term{}`/`$...$`/math reach the voice event vs the visual caption in the live IR, whether a `spokenText` seam is clean, and the rule-based-compile vs LLM-materialize vs hybrid fork. Surface the design with byte evidence + the hybrid recommendation, get it ruled, then build — deterministic pass first (handles most beats, pure, golden-testable), LLM port second if complex math needs it. Land its beat in the 905 fixture.
2. **905 `fixture-notation-text-coverage`.** Build it next regardless — it is the standing proof KaTeX renders in comic-episodes (it has none), RT's canonical notation fold input, *and* the regression home for §V's spoken-form output. (906 split if unwieldy.)
3. **MS-09 (compiler purity) + the music-bed home decision (C1).** The architecture endgame; independent of §V and the siblings. Then the **OV 8→9** cut (G-1 recon first; golden-regen from the v8 base; assert `seed` survives). Either order.
4. **The diagram primitives (T9 → T11/T12/T13).** Each is a T7-framework add (template = T8); each needs named addressable elements + a coverage fixture. Start with **T9 point-cloud** (embeddings/RAG — broad applicability) or sequence by the next paper's needs. These unblock T15's `FigureTranslator` + Thing 2.
5. **RT-00 recon.** Pin the notation→IR seam (now even more load-bearing given §V splits display vs spoken text), camera magnitudes, the Position→pixel map, background internals, `SCHEMA_VERSION`. Cheap, unblocks the whole RT plan, and the 905 fixture feeds it.
6. **T15 groundwork (the agent).** Gated on the primitives + T14 + §V, but the limb decomposition and the `@sa/render-cli` harness can be scoped now. This is the end-to-end prize — keep it in view so the platform work above is sequenced toward it.

**Standing tension to watch (the velocity-vs-strategy clock):** the engine and substrate are deep and keep deepening; the *composed world* (world-logic authoring) and the *automated pipeline* (the agent, the notation narration) are the work that turns a capable engine into "a paper becomes an episode daily." Keep engine-depth from eating the shipping oxygen — §V and the agent are the items most directly on the end-to-end goal.

---

## VIII. Cross-track coordination (read before any IR-touching or cross-track cut)

1. **Single schema owner; `SCHEMA_VERSION = 8` frozen; OV is the one planned 8→9 bump.** Grep `constants.ts` first on every IR-touching cut. A bump invalidates IR goldens + (eventually) `@sa/scene` goldens at once; regenerate from the seed-bearing v8 base. **§V must decide whether `spokenText` is an IR field (a bump, coordinate it) or a materialize-time derivation (no bump) — surface this in the design recon.**
2. **Per-track committed work merges into `feat/54-arxiv` via per-track PRs, never bundled; mid-flight uncommitted work stays out** (BR's grounding fix stays in its tree until the saga commits complete; WP's scene-director set is merged and is what HUD-5 adopts). The `.gitignore` is the one recurring conflict — resolve as a union. Confirm worktree + branch before every git action (S11).
3. **The ether vocabulary is shared between WP and HUD** via `@sa/atmospherics` — WP grows it (the world-logic pass's "grow" half), HUD reads it (HUD-5). Read-only for HUD; WP owns the package.
4. **Signal LS when HUD-8 freezes `DailyVideoSchema`** (fork `feat/hud-ls` from the current integration tip; the dead `posts.ts` deletion resolves at the same moment — the intent-owner confronts the name-collision then).
5. **Tracked-shadow / hygiene:** the `.sa-backup/packages/*` dead duplicate is WP's to remove (it propagates through integration); refactors that relocate a package must remove the old tracked copy. Route `animated-comic/.render-cache` (same package-internal-cache violation class) to that package's owner.
6. **Names stay split and mutually non-prefixing** (`phase-ms-*` / `phase-rt-*` / `phase-e*` / `phase-sp-*` / `fixture-*` / the per-track `phase-br/wp/hud/ls-*`).

---

*End — Rev 28. The unified master state: the platform tracks (MS-09 + OV the architecture front; RT planning; E6/E7 shipped; four diagram primitives + the T15 agent the content/automation front; fixtures 905+ the regression net) ride on Rev 27 unchanged. New here: the four per-track agent programs (BR landing the bubble-placement saga; WP authoring the two-world world-logic the scene-director unlocked; HUD mid-Arc-2 adopting WP's atmospherics; LS held for HUD-8) are folded into the master state; the end-to-end arXiv→episode pipeline is drawn as one map; and the notation-narration gap is named — math renders on screen but reaches the voice as literal characters, so `phase-sp-*` (spoken-form normalization before synth) is the new, high-leverage, movable-now workstream, alongside MS-09, the 905 fixture, and the diagram primitives, while the siblings land the substrate. Good engine; the work that remains is the composed world and the automated pipeline that turn it into an episode a day. Where this doc disagrees with the live repo, the live repo wins.*
