# SOW Revision 29 — Unified Master State + Canonical Kanban (the merge of the Rev 28 master state and the all-28-revision reconciliation)

**Status:** 🟢 ACTIVE & AUTHORITATIVE. This is the single canonical board.
**What this document is.** The merge of two reconciliations: the Rev 28 master state (deep on the platform pipeline and the four per-track agent programs, read from the last 7 master SOWs + the live per-track advisory threads) and the all-28-revision kanban reconciliation (the board structure, the pivots table, the invariants, read across all 28 master SOWs). Rev 29 takes Gemma's board *structure* as canonical, folds in Rev 28's per-track and pipeline *depth*, reconciles the status precisions, extends the pivots table with the per-track lost-ideas the master SOWs only summarized, surfaces the latent debt neither document caught, and adds the **critical-path-vs-infrastructure lens** so the operator's real question — "what stands between today and a paper becoming an episode daily" — is answerable from the board.
**Relationship to prior revs.** Rides on Rev 27/28 unchanged for all platform topics; supersedes nothing; it is the *reconciliation surface*, not a new decision. Where this doc disagrees with the live repo, **the live repo wins** — grep `packages/episode-ir/src/constants.ts` for `SCHEMA_VERSION` as the first action of any IR-touching cut.

---

## 0. How to use this document (for a zero-context Claude)

Read in this order: **§1 ground truths → §2 the pipeline map (where am I in the arrow?) → §3 the board (what's the state of my task?) → §4 if my task is a per-track program → §5 pivots (what wheels must I not re-invent?) → §6 doctrine (how do I act?) → §7 invariants (what can't I break?) → §8 coordination (who do I tell?).**

**First moves for a fresh session, every time:** `git log --oneline -15`, `git status`, `grep -c . .sa-applied-tarballs.log` (separate pastes — compound blocks silently no-op); **`grep SCHEMA_VERSION packages/episode-ir/src/constants.ts`** and treat it authoritative (expect `8`); confirm your worktree + branch before any git action; build to the *as-built* contract (re-grep before extending any subsystem); prove red→green in the sandbox; ship one tarball; await `make verify-full` **plus an actual render**.

**The board's status columns mean exactly this** (the Rev 29 reconciliation tightened them — do not read "in flight" loosely):
- ✅ **SHIPPED** — committed, live-green, done.
- 🟡 **IN FLIGHT** — a sibling Claude is mid-cut *right now*. **Only BR, WP, HUD qualify.** Nothing on the platform side is currently mid-cut.
- 🟢 **NEXT / READY** — front of the queue, *design-first, unstarted*. No code has moved. (SP, MS-09, OV, 905.) A board that calls these "in flight" misleads — they are picked-up-when-you-pick-them-up.
- ⬜ **PENDING / BLOCKED** — has unmet dependencies.
- 🔒 **HELD** — deliberately parked at a clean resting point with named triggers (not stuck). (LS.)
- 🧊 **DEFERRED DECISION** — a fork left open on purpose; tracked so it doesn't become a decision-by-default.
- ⚠️ **LATENT DEBT** — half-built or human-blocked, documented once and orbited past; not a named phase, but real.

---

## 1. Project ground truths

* **Target:** convert dense technical source material (arXiv, docs, code) into ~70%-of-Kurzgesagt-quality explainer episodes, **generatable daily.**
* **Integration branch:** `feat/54-arxiv`. **Per-track worktrees** (git worktrees over a shared object store): `sovereignagents-br` (`feat/br-bubble-redesign`), `sovereignagents-wp` (`feat/wp-world-props`), `sovereignagents-hud` (`feat/hud-format-repatriation`), `sovereignagents-ls` (`feat/ls-notation`). SOWs home: `sovereignagents-sows`.
* **`SCHEMA_VERSION` = `8`** (live `packages/episode-ir/src/constants.ts`). The one planned bump is OV's **8 → 9**. The 7→8 bump was *spent* by the E6/E7 `auto-variety` cut (added `ResolvedBackground.seed`), not by MS — so OV regenerates goldens **from the seed-bearing v8 base** (assert `seed` survives).
* **Pipeline:** `source.md ──compile()(pure)──► IR ──materialize()(effectful)──► IR′ ──► renderers`.
* **Env quirks (learned the hard way):** Node v24.14.1 / npm 10.2.3 vs engines ≥22/≥10.9 (a known mismatch; some unrelated cross-repo red is OUT OF SCOPE — `@sa/studio` `AudioCache.evict`, `@sa/voice` voice-loader, preview "no test files" — do NOT fix, do NOT claim the gate green when the log shows `make: *** Error 2`). The repo reformats applied files (Prettier hook) — hash-gate edits need a FROM-set or marker-append. `find` is aliased to `fd` — use `/usr/bin/find`. `$SA_MEDIA_ROOT` = `/Users/rodrivera/Documents/SA_Media`; repo-root sentinel `content-collections.ts`; only SVGs in the monorepo. zsh history-expands `!` — commit messages with `!` go through a bash `.sh`. **Operator = riverar.**

---

## 2. The end-to-end pipeline map + the critical-path lens

The whole arrow, paper to MP4, with status. **The kanban below organizes by *track* (how the work was done); this map organizes by *pipeline stage* (what the operator actually asked) — and it reveals that only three of the many open items are on the critical path to the *first automated arXiv→episode*. Everything else is important infrastructure, not critical path.**

```
  arXiv paper / source material
        │
        ▼
 ┌──────────────────────────────────────────────────────────────────┐
 │ STAGE A — AUTHORING (source.md)                                   │  ⬜ MANUAL  ◀── CRITICAL PATH
 │   fetch→parse LaTeX→structure→narrative-map→dialogue→\term{}→     │     (T15 agent unbuilt;
 │   figure-translate→compose moments→validate                      │      every episode hand-authored)
 └──────────────────────────────────────────────────────────────────┘
        │ source.md
        ▼
 ┌──────────────────────────────────────────────────────────────────┐
 │ STAGE B — COMPILE() (pure, 01–05)                                 │  ✅ SHIPPED
 │   parse→validate(02,decomposed)→resolve(04)→emit(05)→IR           │     (not yet PURE; MS-09 closes)
 └──────────────────────────────────────────────────────────────────┘
        │ IR (notation present as DISPLAY text; voice text still RAW)
        ▼
 ┌──────────────────────────────────────────────────────────────────┐
 │ STAGE C — MATERIALIZE() (effectful, runStages)                    │  ✅ MOSTLY SHIPPED
 │   narrate-code→translate→extract-video-audio→                    │     music-bed UNWIRED;
 │   [‼ SPOKEN-FORM NORMALIZATION — MISSING] →                       │     resolve-overlays = OV cut;
 │   synth(TTS)→align(ASR)→retime→music-bed→resolve-overlays         │  ‼ no math-to-speech ◀── CRITICAL PATH
 └──────────────────────────────────────────────────────────────────┘
        │ IR′ (wordTimings populated; overlay PNGs materialized)
        ▼
 ┌──────────────────────────────────────────────────────────────────┐
 │ STAGE D — RENDER (Remotion dispatchers paint IR′ → MP4)           │  ✅ SHIPPED (Remotion)
 │   captions·code·source-cards·video-human·KaTeX·                  │  🟡 substrate polish (BR/WP/HUD)
 │   DIAGRAMS(1 of 5)◀──CRITICAL PATH·bubbles(BR)·world(WP)·HUD      │  🟡 RT dual-renderer planning
 └──────────────────────────────────────────────────────────────────┘
        │
        ▼
   Kurzgesagt-tier episode  (+ the real-time "teaching tamagotchi" once RT lands)
```

**The three critical-path items** (the only things that move the *first automated arXiv→episode* needle):
1. **Stage A — the authoring agent (T15) does not exist.** Largest gap; every episode hand-authored.
2. **Stage C — notation never reaches the voice in spoken form** (the new SP workstream). Most audible quality gap; movable now; a T15 prerequisite.
3. **Stage D — the explanatory diagram vocabulary is one-fifth built** (4 of 5 primitives missing). The vocabulary to *explain* ML papers.

**Everything else is infrastructure** (real, valuable, but not critical path to the first automated episode): MS-09 compiler purity, the OV cut, the RT dual-renderer, the BR/WP/HUD substrate polish, T14 consolidation, T16 lint. Sequence the critical-path items first when the goal is the end-to-end pipeline; sequence infrastructure when the goal is architectural health.

---

## 3. THE KANBAN BOARD

### ✅ SHIPPED

| ID | Feature | Where it lives | Detail & binding facts |
|:---|:---|:---|:---|
| **T1–T3** | Foundation / chassis / text-overlays / furniture | `@sa/motion`, `@sa/render-cli`, `@sa/render-remotion/{tokens,viz}`, `@sa/episode-visuals/furniture` | 10 animated-text primitives in `viz`; `viz-discovery --audit` enforces docs+harness. |
| **T4** | KaTeX notation + term-binding (Things 1 & 3) | `@sa/render-remotion/viz/notation` (shared across **all** formats) | KaTeX renders math; Thing 1 = shared `\term{}` colours (`NOTATION_COLORS`); Thing 3 = ASR-aligned caption highlight. **Weakness: no fixture guard** (→ 905). **Renders visually only — does NOT reach the voice in spoken form (→ SP, §3 NEXT).** Thing 2 (animate named elements on spoken `\term{}`) is unbuilt (part of T15). |
| **T5** | Video-human overlays | `VideoOverlayDispatcher`, `RodRegistry` | `species==="video-human"`; Rod's real footage composites; ASR extracts/aligns; `videoShape` clips. `rod` = video-human; `profrod` = drawn cartoon (locked terminology). |
| **T6 (E.2)** | Overlays → Source-Card | `@sa/image` (SSR→PNG), `OverlayDispatcher` | YAML-authored authentic recreation of arXiv/X to deterministic PNG; no network/keys. Card interiors use **literal colours, never `var(--x)`** (CSS vars don't resolve in SSR). Fixture **903**. |
| **T7** | Typed-diagram framework | `@sa/episode-visuals/src/diagrams/` | Base interface + `staticHold` harness convention (never negative-`startFrame` math). |
| **T8** | Matrix diagram (`attention-pattern`) | `diagrams/` | The **one** worked diagram primitive — the canonical template for T9/T11/T12/T13. |
| **T10 (E.6)** | Code-block + CodeNarrator spine | `phase-e6-*`, `05.4-narrate-code` | Shiki tokenizes **in the compiler**; 2-pass didactic narration from code; Rime→Speechmatics word-times; dispatcher reveals at render. Fixture **904** (live-API). |
| **E7 / W1** | Presentation & pacing | `phase-e7-*` | Paged captions, anchored code-panel grid, all-present reveal, pacing-lint, **auto-variety (spent the 7→8 bump, added `ResolvedBackground.seed`)**, **anchored-group** continuity primitive, **`02-validate.ts` decomposition** (now `stages/validate/**`; overlay validation in `validate/overlays.ts`). |
| **MS-08** | Materializer flip | `05-materialize.ts` → materializer `runStages` | The load-bearing swap; six inline `05.x` stages deleted; **preserved v8, no bump**. Residual formality: a live warm re-materialize asserting **0 provider / 0 ffmpeg** calls (not in `verify-full`). |
| **BR (organic arc)** | Organic balloons | `feat/br-bubble-redesign` @ `bce0b30e` | Shadow→smooth→tail-join→spiky-shout+tailless, 31/31; reachable from integration. (The *placement* saga is IN FLIGHT below.) |
| **WP (scene-director)** | 3-brick arc + Rev R | `feat/wp-world-props`, `@sa/core VARIANT_MAP`, `@sa/atmospherics` | Atmosphere + weather + props from one core recipe table the engine reads, render paints. Golden-light by construction. **This is the `@sa/atmospherics` HUD-5 adopts.** (The *world-logic authoring* is IN FLIGHT below.) |
| **HUD (Arc 1)** | Consolidate + render-gate | `feat/hud-format-repatriation` | Format repatriation, the RH-3 render-neutrality gate, shim-retire, cache-redirect. Every claim *measured* byte-identical. |
| **LS (seam)** | `SuggestionProvider` | `feat/ls-notation` | Vocabulary-agnostic intent-authoring seam, merged. (The track is HELD below.) |

### 🟡 IN FLIGHT (a sibling Claude is mid-cut right now — and ONLY these)

| Track | Current cut | Where | Detail |
|:---|:---|:---|:---|
| **BR** | Land the placement saga + 921 follow-ons | `@sa/core`, `characterLayout`, `SpeechBubble`, `BubbleDispatcher` | Root PROVEN (scene-blind 422px grounding). Building scene-aware **`groundedBottomPx` unification** in `@sa/core`; then commit grounding → recalibrate `f` on the render (collapses ~0.52→~0.05) → commit the saga complete → unblock the owed integration give-back. Then the 921 follow-ons in order: **banner-move (clean the instrument) → option-B variable tail (body→mouth across the anticlash gap, the proven V-d geometry re-pointed) → text-wrap → spiky-shout bbox.** Each its own cut. |
| **WP** | World-logic / recipe-authoring pass | `VARIANT_MAP` **and** `addFixedElements` | The mechanism is shipped; *what belongs in each scene* is barely authored. The **two-world** framing: physical (rooms/exteriors) vs ether (void/living, the abstract/explanation world). **Purify** (confine each world's vocabulary structurally — the orbital-atoms-in-rooms leak) + **grow** (author missing scenes: university hall, classroom, house; richer ether vocabulary shared with HUD). Bound by *visible incongruity*, render-verify before claiming. |
| **HUD** | HUD-5 living-backgrounds (cutting) → march to HUD-8 | `VideoShell` L1 layer | **Adopts WP's `@sa/atmospherics`** (read-only). `FORMAT_LIVING_BG: {variant,palette}` all-null (opt-in), per-post override; palette = the format's **existing palette identity** (bytes corrected Q1: `AtmosphericPalette` is a 5-named enum, and HUDs were built with palettes for cross-element consistency); seed = post-date; full-frame inverted gate. Then HUD-6/7, **HUD-8a/b/c (freezes `DailyVideoSchema` = LS's trigger)**, HUD-9, HUD-10. **Owed:** the Arc-1+HUD-4 give-back into integration (clean minimal delta now — don't defer-decay). |

### 🟢 NEXT / READY (design-first, UNSTARTED — no code has moved; pick these up to move the platform forward in parallel with the siblings)

| ID | Task | Where it will live | Detail, the design fork, and the first move |
|:---|:---|:---|:---|
| **SP** ‼ | `phase-sp-*` spoken-form normalization (the notation-narration gap) | compile or materialize, before `synth` | **The operator's flag; the most audible quality gap; a T15 prerequisite.** Math/`\term{}` reach the TTS as raw chars (`$x^2$` → "dollar sign x caret two"). Build a normalization that, before synth, **strips `\term{word}`→`word`, verbalizes `$...$`/`$$...$$`→spoken English** ("x squared", "the sum from i equals one to n"), maps symbols/Greek/operators/sub-superscripts, and **produces a distinct `spokenText` consumed only by synth** (display text untouched, so the screen + ASR-highlight keep the rendered form). **Design fork to surface (design-first):** rule-based-compile (pure, golden-testable, `spokenText` IR field — a possible bump, coordinate with OV) vs LLM-materialize (effectful, cached, the CodeNarrator precedent) vs **hybrid** (deterministic for `\term{}`+common symbols, an optional injected LLM port for complex display math — recommended). **First move:** recon how `\term{}`/`$...$`/math reach the voice event vs the visual caption in the live IR, and whether `spokenText` is the clean seam. Land its beat in **905**. |
| **MS-09** | Compiler purity + boundary | `@sa/episode-compiler` → `@sa/episode-materializer` | The flip left the composition root (`buildMaterializeCtx` + `RimeTTS`/`AudioCache`/`SpeechmaticsASR` imports) *inside* the compiler. Relocate it into the materializer (export `materialize(episode, options)`); migrate `apps/preview` + `cli/materialize.ts` (**no shim**); add root `no-restricted-imports` on `episode-compiler/src/**` (grandfather `07`'s `@sa/studio/actions`); register the materializer tsconfig in root STRICT; `verify.sh` negative grep. **First move:** `grep -rn runMaterializationStages apps/preview/src packages/studio/src`, the materializer `src/index.ts` exports, `cli/materialize.ts`. |
| **OV** | Overlay-IR change (8→9) | `@sa/episode-ir`, `05-emit`, `@sa/episode-materializer/resolve-overlays/` | Enrich `overlayVisual` with optional `sourceCard?` (OV-1, bump 8→9); populate at emit **carrying the existing `cacheKey`, never recompute** (OV-2); port `resolve-overlays` as `MaterializeStage` with a `renderSourceCard?` à-la-carte port — materializer **never imports `@sa/image`** (OV-3); relocate the call out of the compile path (OV-4). **Golden-regen from the v8 base; assert `ResolvedBackground.seed` survives.** Do **G-1** (strict-fake `CompiledEpisode` recon, v8-faithful incl. `seed`) first. Independent of MS-09 — either order. Re-grep `constants.ts` + fresh `git status` immediately before. |
| **905** | `fixture-notation-text-coverage` | `content/episodes/` | KaTeX inline/display math + `\term{}` (Thing 1) + one live-API ASR-highlight beat (Thing 3) + the 10 T2 animated-text primitives + empty closer. **The standing proof KaTeX renders in episodes (none today), RT's canonical notation fold input, AND the regression home for SP's spoken-form output.** Split text-effects into **906** if unwieldy. Author against the live `viz/notation` surface — grep how 900's captions/`\term{}` are authored; don't assume the field shape. |

### ⬜ PENDING / BLOCKED

| ID | Task | Where | Dependencies & detail |
|:---|:---|:---|:---|
| **T9** | `point-cloud-diagram` | `diagrams/` (`phase-e5-*`) | Embeddings/RAG/semantic-search. 2D/3D dots, coloured clusters, optional cosine-similarity overlay between **named** points. T7-framework add (template T8). Named elements + coverage fixture. **Critical-path** (explanatory vocabulary). |
| **T11** | `sequence-diagram` | `diagrams/` | Inference walkthroughs, agent loops, tool-calling traces. Step-through with state highlight. Named: each step. Companion to T13. |
| **T12** | `graph-diagram` (concept map) | `diagrams/` | Architecture/agent-topology/RAG-pipeline. Boxes-and-arrows. Named: each node + edge. |
| **T13** | `probability-distribution` | `diagrams/` | Logits/sampling/temperature/top-k. Animated bar chart. Named: each bar. Companion to T11. |
| **T14** | `compile-integration` | `@sa/episode-ir` | Consolidate all incremental IR additions (overlayVisual/source-card, codeBlockVisual, gridMode, narrate block, **all diagram types + props**, term-binding events) into the unified strict schema; formalize the furniture-track dispatcher schema; one fixture per primitive; render-diagnostics baselines. **After MS settles + re-confirm live schema.** |
| **T15** | `paper-to-episode` agent (Stage A) | `@sa/render-cli` limbs | **The end-to-end prize; the largest gap.** Manager + limbs (`QuackPaperFetch`, `LatexParser`, `PaperStructurizer`, `NarrativeMapper`, `DialogueGenerator`, `EquationExtractor`, `FigureTranslator`, `MomentComposer`, `EpisodeValidator`) + the **Term-Binding limb (Thing 2)**. **Blocked on:** the 4 diagram primitives + T14 + **SP** (the agent emits `\term{}`/math that must be speakable). Must author *all* shipped surfaces (code-narrated, source-cards, anchored groups, spoken-form notation). **Critical-path.** |
| **T16** | `lint-modernize` | own branch, unbundled | Kill the ts-eslint OOM via `projectService: true` + `tsconfigRootDir`; revert the 6 GB heap bump; CI guard against reintroducing `--max-old-space-size`. ts-eslint now 8.59.3. |
| **RT** | Dual-renderer (real-time + export) | `@sa/scene`, `@sa/render-pixi`, `@sa/render-export` | The "teaching tamagotchi" real-time platform + GPU backgrounds, from one pure fold `sceneAt(IR,t)→SceneGraph`. **RT-00 recon is the open gate:** pin the notation→IR seam (now load-bearing given SP splits display vs spoken text), camera magnitudes, Position→pixel map, background internals, `SCHEMA_VERSION`. Real-time first, export later, retire Remotion last. 905 is its notation fold fixture. |
| **907 / 908+** | Diagram fixtures + `video-human` fixture | `content/episodes/` | 907 = matrix (T8); one per new diagram as it lands; a small `video-human` fixture (002 is cartoon-only) for the MS-08 warm-cache formality + RT lipsync. |

### 🔒 HELD (deliberately parked, not blocked)

| ID | Task | Triggers |
|:---|:---|:---|
| **LS** | LLM language server | `SuggestionProvider` seam shipped + merged. Held with three named triggers: (1) visual-intent render (gated on a scene-engine stage-able-vocab recon); (2) **HUD-LS thin adapter (gated on HUD-8 freezing `DailyVideoSchema` → fork `feat/hud-ls` from current integration tip)**; (3) notation-narrator wiring. **HUD-8 most likely to fire first — signal LS when it lands** (the dead `posts.ts` deletion resolves at the same moment). Pending: the closing SOW naming the triggers. |

### 🧊 DEFERRED DECISIONS (forks left open on purpose — tracked so they don't become decisions-by-default)

| Decision | The fork | Standing recommendation |
|:---|:---|:---|
| **Music-bed home** | C1 wire the materializer `music-bed/` module into `runStages` + remove from `compile()` (completes purity) vs C2 delete the dangling module, keep it in `compile()` | **C1 if MS-09 is being done anyway.** It is built-but-UNWIRED today — forkable dead code; do not leave it dangling. |
| **`07-emit-actions-json`** | Move to materializer vs leave in compiler | **Leave in compiler** (effectful CLI sidecar, ring-fenced; grandfathered in the MS-09 boundary lint). |
| **MS-10 immutable hand-off** | In-place mutation vs immutable hand-off of the materialized IR | **Defer/drop** unless a consumer needs it. |
| **SP placement** | `spokenText` as an IR field (a bump — coordinate with OV) vs a materialize-time derivation (no bump) | Surface in the SP design recon; lean materialize-time/no-bump unless a renderer needs the spoken text. |

### ⚠️ LATENT DEBT (half-built or human-blocked; documented once, orbited past — not named phases, but real)

| Item | What it is | Why it bites |
|:---|:---|:---|
| **`SplitScreenDispatcher` stub** | A week-3 STUB (panel/grid layout unconsumed) that `OverlayDispatcher`/`CodeBlockDispatcher` mount inside | The presentation layer has an unfinished load-bearing dispatcher. Not in any phase; surfaces when split-screen/grid layouts are actually authored. |
| **Narrator audition (human-blocked)** | narrator-palette voiceIds are `TODO-fill-after-audition` | **A human task that cannot be faked — never fabricate voiceIds.** The CodeNarrator path exists but the narrator voice is unusable until a human records it. A non-engineering blocker on the end-to-end goal. |
| **Incidental-fixture staleness** | Bubbles, camera moves, character variants, backgrounds are covered only *incidentally* across 900–904, never with dedicated coverage fixtures | As BR/WP ship substrate changes, these incidental coverages go stale with no dedicated guard. Add coverage fixtures opportunistically. |
| **BR package-barrel coupling** | `@sa/comic-primitives/index.ts` welds the pure placement geometry to the React tree | *Why* placement debugging needed full renders (the nine-turn archaeology). Durable fix = a React-free subpath export. Flagged, not built; its own deferred cut. |
| **`animated-comic/.render-cache`** | Same package-internal build-artifact violation class as HUD-3 fixed for hud | Routed to that package's owner; the hygiene policy forbids build artifacts under `packages/*/`. |

---

## 4. The per-track agent programs (deep detail — for a Claude advising or picking up BR/WP/HUD/LS)

### 4.1 — BR · Speech-bubble redesign
**Shipped:** organic-balloon arc through `bce0b30e` (31/31). **The placement saga** resolved through the program's core discipline (stop reasoning forward, read live bytes) as a chain of four nested root causes, each correcting the prior — *preserve the chain, not just the final fix; the sequence is the teaching case for the meta-lesson:*
1. **Dead-key bug** — `HEAD_ANCHOR` keyed `rod` while the dispatcher passes `profrod`; every profrod lookup fell to the default; the per-character anchor was dead code for an entire arc (mator/quackster near the default masked it).
2. **Detached tail** — `placeBubble`'s down-tail return carried `tailAnchorX` but no `tailAnchorY`.
3. **`SpeechBubble` ignored `tailAnchorY` for length** anyway (a fixed `TAIL_H=46` stub) — the one-layer-shallow recon: a field *referenced* is not a field *consumed for the purpose claimed*.
4. **The root: scene-blind grounding** — the bubble's `anchorYPx` knew only `floorLine`, but the sprite grounds scene-aware (`indoorGroundedBottom = floorLine − INDOOR_DROP%`), so the bubble anchored **422px too high** for every indoor character.

**The fix (ruled, building):** scene-aware **grounding unification** — one `groundedBottomPx` in `@sa/core` (next to `floorTreatment`, where its deps live; grounding is a *scene* concern, placement is the *consumer* — the operator's distinction), consumed by both sprite and bubble. Control renders prove non-indoor branches byte-stable + the indoor gap closes; the probe becomes scene-aware (sprite-grounded cross-check). **Then:** commit grounding → recalibrate `f` on the render (collapses ~0.52→~0.05 — it was compensating for the 422px error) → commit the saga complete → give-back. **921 follow-ons** (sequenced): banner-move → option-B variable tail → text-wrap → spiky-shout bbox.

### 4.2 — WP · World-props / scene-director
**Shipped:** the three-brick scene-director (atmosphere/weather/props from one core `VARIANT_MAP` the engine reads, render paints — golden-light by construction) + the Rev R office-cityscape correction. **The live phase — world-logic authoring** — the mechanism *can* decide recipes; *what each recipe should be* is barely authored. The **deepest finding: the world-logic spans two tables** — `VARIANT_MAP` (what props) **and** `addFixedElements` (what fixed structural elements; the office skyline was a `HorizonStrip` here, a *separate code path* from the recipe table, which is why a correct `VARIANT_MAP` edit couldn't touch it). The **two-world framing**: physical (rooms/exteriors; missing scenes: university hall, classroom, house) vs ether (void/living; the abstract/explanation world, the viz/infographics). The pass = **purify** (confine each world's vocabulary structurally — the orbital-atoms-in-rooms category leak) + **grow** (author missing scenes + richer ether vocabulary, *shared with HUD*). Bound by *visible incongruity*, render-verify before claiming.

### 4.3 — HUD · Social-shorts
**Arc 1 shipped** (consolidate + the RH-3 render-neutrality gate). **Arc 2 underway** — the gate **inverts** (byte-identical = FAILURE for a visual cut; pass = the *expected* delta localized to the changed region). HUD-4 (watermark) done; **HUD-5 (living-backgrounds) cutting** — adopts WP's `@sa/atmospherics` (the cross-track unblock: discovery → take the integration merge → recon against the atmospherics-bearing tree → adopt, not rebuild). Then HUD-6/7, **HUD-8 (freezes `DailyVideoSchema` = LS's trigger)**, HUD-9, HUD-10.

### 4.4 — LS · LLM language server
`SuggestionProvider` seam shipped + merged; **HELD** (see board). HUD-8 is the most likely trigger.

---

## 5. Reconciled pivots, lost ideas & course corrections (the extended table — platform + per-track)

*Tracking these prevents re-inventing bad wheels. The platform pivots (A–F) are from the all-28-revision read; the per-track pivots (G–M) are from the live advisory threads the master SOWs only summarized.*

### Platform pivots
- **A. The screenshot/capture pivot (T6).** Original: Playwright-screenshot arXiv pages/PDFs as anchors. Reality: rendered duds (unreadable, shrunk), violated authenticity. → **Source-Cards** (YAML→authentic SSR→PNG recreation). Casualties retired: PDF-raster (Decision A / E251 / T6-10), arXiv DOM-selector fragility.
- **B. The `SCHEMA_VERSION` contention (7 vs 8 vs 9).** MS planned the 7→8 bump for OV; the E6/E7 `auto-variety` cut took it first (for `ResolvedBackground.seed`). → pinned at **8**; OV rebased to **8→9**, golden-regen from the seed-bearing base.
- **C. Notation-dropping for episodes (corrected).** Rev-3/Phase-R advised dropping `NotationNode`, assuming KaTeX was shorts-only. Structurally wrong — comic-episodes is the flagship and renders KaTeX. → notation is a **first-class episode primitive**; RT must fold it.
- **D. The music-bed dangling module.** A materializer `music-bed/` module was built but never wired into `runStages` — forkable dead code while music-bed still runs in `compile()`. → pending C1/C2 (see Deferred Decisions).
- **E. `SplitScreenDispatcher` left a stub.** Built as a week-3 stub, panel/grid layout unconsumed; never finished. → latent debt (see board).
- **F. The notation-narration gap (NEW — the operator's flag).** T4 renders math *visually* but the audio path has no spoken-form normalization — `$x^2$` → "dollar sign x caret two". → the **SP `phase-sp-*` workstream**; critical-path; blocks T15 from shipping.

### Per-track pivots (the depth the master SOWs compressed)
- **G. BR — `HEAD_FRACTION` death (the doomed knob).** An entire arc tuned a per-character head-fraction (0.18→0.52→…) that was architecturally doomed — a 174px behavioral knob can't close a 422px structural gap. **Banked rule: a fraction over a coordinate bug is a patch, not a fix; the structural cure is one layer down.** → replaced by scene-aware grounding unification.
- **H. BR — the four-root-cause chain.** The placement bug was diagnosed four times, each correcting the prior (dead-key → missing `tailAnchorY` → `SpeechBubble`-ignores-it → 422px grounding), each "green on every instrument while the render said no." **The teaching case for: read live bytes, don't reason forward; when the render overrules the instruments, the instruments measure the wrong thing.**
- **I. WP — the world-logic spans TWO tables.** The recipe-authoring pass was scoped as a `VARIANT_MAP` job; the bytes proved it extends to `addFixedElements` (fixed structural elements like the `HorizonStrip` skyline). **Anyone authoring world-logic against only `VARIANT_MAP` repeats the office overclaim.**
- **J. WP — Rev Q overclaimed; the still caught it.** WP asserted "the office reads as an office" from *expectation*, not from reading the pixels; the render falsified it. **The assert-instead-of-check class; the reason "render before claiming" is doctrine.**
- **K. HUD — the gate inversion.** Arc 1: byte-identical = pass (render-neutral). Arc 2: byte-identical = **FAILURE** (a visual change that renders identical didn't take); pass = the *expected* delta localized to the changed region. **A reusable testing insight: the gate's question flips when the goal flips from "prove nothing changed" to "prove the right thing changed."**
- **L. HUD/WP — the tracked-shadow propagation.** A dead tracked duplicate package (`.sa-backup/packages/*`) committed into the shared integration branch propagates to every track that merges — worse than `.bak` cruft. **Refactors that relocate a package must remove the old tracked copy.**
- **M. HUD — the cached-green / full-gate lesson.** Three cuts were declared sound on tsc alone while lint warnings sat latent under the lint `--cache`; a cache invalidation surfaced them at the worst time. **Verify the FULL gate (lint:ci + tsc + tests), fresh cache; a cache can hide a failing gate.** (Most likely to bite the *platform* work being picked up next.)

---

## 6. Operating Doctrine & banked failure classes (binding — §I of every prior rev, consolidated)

**The method:** grep first / live bytes win (over recon, this SOW's prior claims, inferences, a file's own comments, a prior rev's pin, the plan); one idempotent uniquely-named tarball at a time, sandbox-proven, APPLY ≠ COMMIT; **the render is the only aesthetic verdict; verify the FULL gate (lint:ci + tsc + tests, fresh cache) plus an actual render**; one defect/cut/gate; design-first for cross-cutting decisions (surface with byte evidence + recommendation → ruled → build); when in doubt ASK and resolve gated decisions first; escalate shared-contract changes; every feature ships a fixture.

**The meta-lesson (the spine):** every verification layer can be green while a more-ground-truth layer reveals failure. Measure the most-ground-truth thing; verify against the shipped artifact, not a proxy; when the instrument and the render disagree, suspect the instrument and ask *why* — the formula must predict the render before you change the formula (read the unread transform first).

**Banked failure classes (all = fail-closed-vs-silent-default / wrong-frame-of-reference):** cached/proxy green (run the fresh thing; check the real condition); grep-count false-green (a counting grep isn't fail-closed; the compiler is — use it as the exhaustiveness oracle); grep-miss ≠ bytes-absence (confirm with a targeted read); silent-default key-miss (assert the key over a closed keyset); lying text next to code (trust the export/bytes; don't *create* the lying comment); lying error message (report the real error, never a guess); one-layer-shallow recon (trace to consumption, not reference); wrong frame of reference (one source both consume, at the layer that owns the fact); non-ASCII silent no-op (source edits ASCII; comment edits via a UTF-8 tool + count==1 assert; the check is "valid UTF-8," not "is it ASCII"); tracked-shadow propagation (remove the old tracked copy on relocation).

**Structural over behavioral:** make bad state unconstructable, not merely detected (worktrees over remember-the-branch; declared anchor over brittle fraction; one grounding source over two kept-in-sync; two worlds structurally confined over remember-not-to-leak). When a fix patches a symptom, the structural cure usually lives one layer down — read for it.

---

## 7. Architectural invariants (the golden rules — cannot be broken)

1. **Render-target-agnostic IR** — no resolved ms, panel fractions, or presentation params in the IR (carousel + RT depend on this). Reach for a new IR field only after proving the adapter/dispatcher can't derive it.
2. **Notation IS in the IR** — KaTeX/notation is a first-class episode concern; fold it, don't drop it (corrects pivot C).
3. **Pure-core / shell split at every scale** — pure `<name>Layout.ts` core (0 Remotion) + thin shell; the episode gets the same seam in RT (`sceneAt(IR,t)→SceneGraph` pure + per-renderer driver). The pure core is the golden-test + Pixi-reuse surface.
4. **Heavy deps are compile-time only, via injected ports** — Shiki, Playwright/`@sa/image`, Rime/Speechmatics never enter a renderer or stage import graph. MS's à-la-carte `MaterializeCtx` ports + `CacheStore` and RT's `IRAdapter` seam are one instinct.
5. **Native primitives for pedagogy, named addressable elements** — equations/diagrams/code are native primitives with named elements, never screenshots, so `\term{}` (Thing 2) can bind and animate the right element. (The reason behind the source-card policy and the diagram-naming requirement.)
6. **One pipeline, two operations** — `compile()` pure → IR → `materialize()` effectful → IR′ → renderers. Materializer → compiler/episode-ir, never the reverse. RT reads materialized IR′, never runs the materializer.
7. **Every feature ships a fixture** (the 900s).

---

## 8. Cross-track coordination (read before any IR-touching or cross-track cut)

1. **Single schema owner; `SCHEMA_VERSION = 8` frozen; OV is the one planned 8→9 bump.** Grep `constants.ts` first; regenerate goldens from the seed-bearing v8 base. **SP must decide in its recon whether `spokenText` is an IR field (a bump — coordinate with OV) or a materialize-time derivation (no bump).**
2. **Per-track committed work merges into `feat/54-arxiv` via per-track PRs, never bundled; mid-flight uncommitted work stays out.** (BR's grounding fix stays in its tree until the saga commits complete; WP's scene-director set is merged = what HUD-5 adopts.) The `.gitignore` is the one recurring conflict — resolve as a union. Confirm worktree + branch before every git action.
3. **The ether vocabulary is shared (WP grows it, HUD reads it) via `@sa/atmospherics`** — read-only for HUD; WP owns the package. Growing the ether world's vocabulary serves both tracks.
4. **Signal LS when HUD-8 freezes `DailyVideoSchema`** (fork `feat/hud-ls` from the current integration tip; the dead `posts.ts` deletion resolves at the same moment).
5. **Hygiene:** the `.sa-backup/packages/*` dead duplicate is WP's to remove (it propagates through integration); refactors that relocate a package must remove the old tracked copy; route `animated-comic/.render-cache` to that package's owner.
6. **Names stay split and mutually non-prefixing:** `phase-ms-*` / `phase-rt-*` / `phase-e*` / `phase-sp-*` / `fixture-*` / per-track `phase-br|wp|hud|ls-*`.

---

*End — Rev 29, the canonical merge. The board (§3) is the single source of task state — read the column legend (§0) literally: IN FLIGHT is BR/WP/HUD only; SP/MS-09/OV/905 are NEXT/READY and unstarted; LS is HELD not blocked. The critical path to the first automated arXiv→episode is three items scattered across the tracks — the **SP spoken-form workstream**, the **four diagram primitives**, and the **T15 agent** — while MS-09 purity, the OV cut, RT, and the BR/WP/HUD substrate polish are important infrastructure off the critical path. The pivots table (§5) preserves the wheels not to re-invent, platform and per-track; the doctrine (§6) and invariants (§7) are binding. Good engine; the remaining work is the composed world (WP's world-logic), the spoken voice (SP), and the automated pipeline (the agent) that turn it into an episode a day. Where this doc disagrees with the live repo, the live repo wins.*
