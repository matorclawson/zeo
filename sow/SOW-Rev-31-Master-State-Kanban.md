# SOW Revision 31 — Unified Master State + Canonical Kanban (handover rev: the product roadmap made explicit and put on the board)

**Status:** 🟢 ACTIVE & AUTHORITATIVE. The single canonical board; supersedes Rev 30 on all status, extends it with the **product roadmap** (§10) and the board tracks that carry it.
**What changed since Rev 30.** Rev 30 made the *vision* explicit (§9) but left the *roadmap* implicit — a future Master would have to deduce what comes after the daily engine. Rev 31 fixes that. The strategy surfaced across CTO advisory — **the brand leaking into the engine, the cast of agents not being wired, the asset-generation loop that doesn't exist, the monorepo-split blockers** — is now **tracked work on the board**, not tribal knowledge. Specifically: (1) **§10 is a new phased product roadmap** (the strategic arc: daily engine → characters-as-agents → engine/universe cleanliness + split → real-time + second universe); (2) **five new tracks are minted and placed on the board** — **UD** (universe-descriptor / brand-seam), **CA** (character-agent wiring), **AG** (asset-generate-and-freeze loop), **LL** (Loopy Louie decision layer), **MH** (manifest hygiene / the split-blocker); (3) the **debt ledger is promoted to tracked status** (husks, dead code, undeclared deps now have owners and IDs); (4) new **invariants** (the engine/universe split, the two-orthogonal-worlds, the Margin Rule) and **pivots** (U–Z) are banked; (5) **the canonical vision now lives in the sister doc `DuckTyper-Engine-Doctrine v0.2`** — §9 here is the operational distillation and points there.
**Relationship to prior revs.** Rides on Rev 27/28/29/30 unchanged for platform topics and per-track sagas; the live repo always wins — grep `packages/episode-ir/src/constants.ts` for `SCHEMA_VERSION` as the first action of any IR-touching cut.

---

## 0. How to use this document (for a zero-context Claude)

**If you are picking up a specific track, read in this order:** §1 ground truths → **the sister doc `DuckTyper-Engine-Doctrine v0.2`** (the vision + what "good" is — read it *early*) → §2 the pipeline map → **§10 the product roadmap (where your track sits in the arc)** → §3 the board (your task's state) → §4 your track's deep detail → §5 pivots (wheels not to re-invent) → §6 doctrine → §7 invariants → §8 coordination.

**First moves for a fresh session, every time:** `git log --oneline -15`, `git status`, `grep -c . .sa-applied-tarballs.log` (separate pastes — compound blocks silently no-op); **`grep SCHEMA_VERSION packages/episode-ir/src/constants.ts`** (expect `8`, authoritative); confirm your worktree + branch before any git action (wrong-tree is a real hazard, see §6); build to the *as-built* contract (re-grep before extending any subsystem); prove red→green in the sandbox; ship one tarball; await `make verify-full` **plus an actual render (or, for SP, a synth-and-listen)**.

**The board's status columns mean exactly this:**
- ✅ **SHIPPED** — committed, live-green, done.
- 🟡 **IN FLIGHT** — a sibling Claude is mid-cut *right now*. (BR, WP, HUD, DG, SP.)
- 🟢 **NEXT / READY** — front of the queue, design-first, unstarted, no hard blocker.
- ⬜ **PENDING / BLOCKED** — unmet dependencies, OR roadmap-sequenced behind an earlier phase.
- 🔒 **HELD** — parked at a clean resting point with named triggers.
- 🧊 **DEFERRED DECISION** — a fork left open on purpose, trigger-gated, tracked.
- ⚠️ **LATENT DEBT** — half-built or human-blocked, documented and owned, orbited past.

---

## 1. Project ground truths

* **Target:** convert dense technical source material (arXiv, docs, code) into ~70%-of-Kurzgesagt-quality explainer episodes, **generatable daily** — and, longer term, the agentic cast + the real-time "teaching tamagotchi" + a second universe (see §10 and the Engine Doctrine).
* **The engine, named.** The animation engine is **DuckTyper**; Prof Rod is the first *universe* it renders. The engine has no name in the code yet (everything is `@sa/*`); reifying that is a Phase-3 item (§10). Canonical vision: the sister doc **`DuckTyper-Engine-Doctrine v0.2`**.
* **Integration branch:** `feat/54-arxiv`. **Seven live worktrees** (`sovereignagents-platform` integration; `-br`, `-wp`, `-hud`, `-ls`, `-dg`, `-sp`). SOWs home: `sovereignagents-sows`. New tracks (§10) take their own worktrees/prefixes when they spin up (`phase-ud|ca|ag|ll|mh-*`).
* **`SCHEMA_VERSION` = `8`** (live constant). The one planned bump is OV's **8 → 9**. DG and SP both confirmed no-bump. **UD-2 (descriptor extraction) may eventually touch the contract — when it does, it is a planned, design-first bump, not an incidental one.**
* **The universe descriptor decomposes** (Engine Doctrine §4.1): **{ shared character canon } × { world } × { lead emphasis }** — Mator/atomic-age on SA, Quackster/JRPG-alchemy on AIPE, Prof Rod/both on profrod.ai. World is swappable independently of characters. This is the structure UD makes real.
* **Pipeline:** `brief/source.md ──compile()(pure)──► IR ──materialize()(effectful)──► IR′ ──► renderers`. The IR is the **freeze line**: agentic/loopy upstream, deterministic downstream.
* **Env quirks (unchanged from Rev 30):** Node v24.14.1 / npm 10.2.3 vs engines ≥22/≥10.9 (known mismatch; unrelated cross-repo red is OUT OF SCOPE). `find`→`fd` (use `/usr/bin/find`); `cat`→`bat` pages/truncates (use `sed -n`/`printf`); `iconv` is an unreliable UTF-8 oracle (use Python `decode`); zsh history-expands `!`; run git/greps as separate pastes. `$SA_MEDIA_ROOT` = `/Users/rodrivera/Documents/SA_Media`; repo-root sentinel `content-collections.ts`; only SVGs in the monorepo. **Operator = riverar.**

---

## 2. The end-to-end pipeline map + the critical-path lens

```
  brief / source material
        │ Loopy Louie (LL) — decide, loop, converge        ⬜ SEED: narrative-author
        ▼
 STAGE A — AUTHORING (brief → moments)    ⬜ MANUAL/SEED  ◀── PHASE-1 CRITICAL PATH (T15)
        │ moments.md
        ▼
 STAGE B — COMPILE() (pure)               ✅ SHIPPED (MS-09 closes purity)
        │ IR  (the freeze line)
        ▼
 STAGE C — MATERIALIZE() (effectful)      ✅ MOSTLY SHIPPED
        │   SP (maths-narration) IN BUILD ◀── PHASE-1 CRITICAL PATH
        ▼ IR′
 STAGE D — RENDER (Remotion → MP4)        ✅ SHIPPED
        │   DIAGRAMS (DG) IN BUILD        ◀── PHASE-1 CRITICAL PATH
        │   RT dual-renderer (Pixi/WebGPU) ⬜ PHASE-4 HORIZON
        ▼
   Kurzgesagt-tier episode, daily
```

**The Phase-1 critical path** (the only things that move the *first ultra-polished daily brief→MP4* needle): **(1)** Stage A authoring agent (**T15**), on top of the `narrative-author`/LS seed; **(2)** **SP** maths-narration; **(3)** the **DG** diagram language. Everything else in Phase 1 is substrate polish (BR/WP/HUD) and platform health (MS-09/OV/T14/T16) — real, valuable, off the critical path.

**The roadmap beyond Phase 1 is now explicit — see §10.** In one line: **Phase 1** daily engine → **Phase 2** characters-as-agents + Loopy Louie (CA/LL/AG) → **Phase 3** engine/universe cleanliness + the split (UD/MH/SPLIT) → **Phase 4** real-time + second universe (RT). The cross-cutting hygiene tracks (**UD-1**, **MH**) start *now*, in Phase 1, because their cost is marginal and their payoff (a clean, extractable engine) compounds.

---

## 3. THE KANBAN BOARD

### ✅ SHIPPED (unchanged from Rev 30)
T1–T8, T10 code-block, E7/W1 presentation, **MS-08** materializer flip. **BR organic arc**. **WP scene-director + Rev S purify** (68/68). **HUD Arc 1 + HUD-4 watermark + HUD-5 living-bg mechanism** (v1–v3, committed inert). **LS seam.** **905**, **907**.

### 🟡 IN FLIGHT (a sibling Claude is mid-cut right now) — *all unchanged from Rev 30; see §4*

| Track | Current cut | One-line state |
|:---|:---|:---|
| **BR** | The placement saga's structural finish: the **spline side-tail detour** | Tier 2 ruled & building — mirror the down-tail's spline detour onto the vertical axis, zero new constants; render 01/05, give back on the operator's eye. |
| **WP** | **GROW (Rev T)** — interior ceilings + scene-native props + the `fixed`-recipe-slot fix | Settle the director-owns-fixed-placement architecture BEFORE propagating GROW-2 to lab/office/server-room. |
| **HUD** | **HUD-5.1 legibility** → march to HUD-8 | Edge-anchored gradient scrims (ruled); chrome-color brand-fixed-vs-scrim-ownable is the operator's call; HUD-8 freezes `DailyVideoSchema` (LS's trigger). |
| **DG** | The explanatory-diagram **visual language** (rev-f) | The canonical `DiagramScreen` + sticker-cutout + BlueprintNodes grammar + pillar-palette + whisper-grid, factored in `@sa/episode-visuals/diagrams` so T11/T12/T13 inherit it. rev-f corrections: rebuild palette from `colorTokens`, brand shapes not circles, register Space Grotesk at root. **render-remotion stays lean.** |
| **SP** | **Stage 1 spoken-form verbalizer** (the listen is the verdict) | Translate-seam, no-bump; fail-closed G-stage guard; sandbox 20/20. OWED before close: the `make episode-materialize` listen — "the value Q," not "dollar sign Q." |

### 🟢 NEXT / READY (design-first, unstarted, no hard blocker)

| ID | Task | First move |
|:---|:---|:---|
| **MS-09** | Compiler purity + boundary | Relocate the composition root out of `@sa/episode-compiler` into the materializer; `grep -rn runMaterializationStages apps/preview/src packages/studio/src` first. Fold in the **music-bed C1** decision. |
| **OV** | Overlay-IR change (8→9) | Enrich `overlayVisual` w/ optional `sourceCard?`, carry `cacheKey`, port `resolve-overlays`; G-1 strict-fake recon first; golden-regen from the seed-bearing v8 base. |
| **UD-1** ‼NEW | **Brand-seam injection discipline** (the brand leaking into the engine — start now, incremental) | This is a *standing discipline plus incremental remediation*, not a big-bang cut. On every cut that touches a brand fact (palette/character/scene/world/typography), **sample it from the one source, never re-author it**, and prefer the signature that *demands* the token as a parameter. First remediation: grep the worst Q-class leaks (the `dynamics→atmospherics` palette copy, the `episode-ir↔atmospherics` `LIVING_BACKGROUND_VARIANTS` sync, the `preview` static-hex `sa` palette, the compiler's `CANONICAL_REGISTERS`) and route each to its single source — the `voice.yaml`-is-SSOT / `rime-voices.ts`-is-cache shape is the model. See §4.6, §10 Phase 3. |
| **MH** ‼NEW | **Manifest hygiene** (the #1 blocker to the clean DuckTyper monorepo split) | Per package, diff *imported* `@sa/*` against `package.json` deps; declare the missing edges. The manifests currently lie about the topology (deps resolved only via `tsconfig` paths / Remotion webpack aliases) — you cannot lift packages whose manifests don't declare their edges. Incremental, safe, do-now. See §4.10, §10 Phase 3. |

### ⬜ PENDING / BLOCKED (dependency-blocked, or roadmap-sequenced)

**Phase-1 platform:** **T11 sequence / T12 graph / T13 distribution** (inherit DG's canonical language — each a small cut once it lands). **T14** compile-integration (after MS settles). **T15** brief-to-episode agent (Stage A; the prize; blocked on the diagram primitives + T14 + SP). **T16** lint-modernize. **908+** per-diagram fixtures + a `video-human` fixture.

**Phase-2 tracks (the agentic decision layer — design-first, sequenced behind the daily engine; the operator owns the timing):**
- **CA** ‼NEW — **Character-agent continuity wiring.** The data surface exists (`content/definitions/characters/*` bibles + `relationships.yaml` + `voice.yaml` + append-only `memory/ep-NNN.jsonl`, extract→`pending/`→review→canonical loop), but the **consumer is quarantined** in `@sa/sa-agents`. CA un-quarantines the memory-reading character agent so a character can read its own arc to make decisions. *Smallest and partially-built of Phase 2 — can lead it.* See §4.7.
- **LL** ‼NEW — **Loopy Louie (the decision layer).** Grow `narrative-author`'s `suggest→stage→emit→freeze` seed into a multi-model **propose / critique / iterate** loop (the writers' room: the cast debates lines, tries delivery variations) that converges, then **freezes**. Everything upstream of the IR; the engine stays deterministic. See §4.8.
- **AG** ‼NEW — **Asset generate-and-freeze loop.** Director-agent requests an asset that doesn't exist (e.g. "Quackster + jetpack") → genAI proposes → operator's eye blesses → fingerprint + register → **frozen**. The bridge from the all-pre-generated present to on-demand; the architectural home for stochastic-at-authoring / deterministic-at-render. **Does not exist today.** See §4.9.

**Phase-4 horizon:** **RT** dual-renderer (Pixi/WebGPU — the teaching tamagotchi; RT-00 recon open; `atmospherics` already runtime-agnostic, keep `render-remotion` lean). A **second universe descriptor** (far-off; a configuration act once UD lands, not a fork).

### 🔒 HELD
**LS** — `SuggestionProvider` seam merged; three named triggers; **HUD-8 most likely first** — signal LS when it lands (the dead `posts.ts` deletion resolves the same moment).

### 🧊 DEFERRED DECISIONS
**Music-bed home** (C1 wire-it if MS-09 is being done — recommended). **`07-emit-actions-json`** (leave in compiler). **MS-10 immutable hand-off** (defer/drop). **DG per-scene-y for fixed diagram elements** (slot allows, not built, no consumer).
**NEW — UD-2 (universe-descriptor extraction):** lift the universe vocabulary out of the contract into an injected descriptor (the three axes). **Trigger:** UD-1 discipline holding + a real second universe, or the operator's call. Pure cost until then.
**NEW — SPLIT (DuckTyper monorepo extraction):** extract the engine packages into their own monorepo. **Trigger:** MH done (manifests declare real edges) + UD-1 holding + the operator's call. Archaeology if attempted before MH.

### ⚠️ LATENT DEBT (now owned and tracked, not just narrated)
- `SplitScreenDispatcher` stub (unconsumed grid layout).
- **Narrator audition** (human-blocked — voiceIds `TODO-fill-after-audition`, **never fabricate them**).
- Incidental-fixture staleness (900–904).
- BR package-barrel coupling (`@sa/comic-primitives` welds geometry to the React tree).
- Space Grotesk root registration (DG owns it as an infra fix; benefits every surface).
- **NEW — the husk/dead-code trail (the report-card finds; small cleanups, each owned):** `comic-slides/index.ts` is **empty** (legacy husk — importing it yields nothing); `render-diagnostics` **Pipeline C built+tested but not wired**; `hud-sm-shorts/posts.ts` self-labeled DEAD CODE (resolves with HUD-8/LS); most `QUACKSTER_ASSETS` variants are `// TODO`→`default` fallbacks; `@sa/sa-agents` tests/fixtures referenced but source absent.
- **NEW — the mirrored-fact / stale-comment class** (subsumed by UD-1 / single-source remediation): the `SCHEMA_VERSION`-comment-says-6, `CHARACTER_IDS`-header-says-3, `LIVING_BACKGROUND_VARIANTS`-test-asserts-9-but-is-10 contradictions; the cache-key copies (`materializer↔studio↔compiler`, guarded only by golden hashes). Fix opportunistically when a cut is already in the file.

---

## 4. The per-track deep detail

**4.1 BR, 4.2 WP, 4.3 HUD, 4.4 DG, 4.5 SP — unchanged from Rev 30.** (The BR placement-saga chain, the WP two-world/scene-director detail, the HUD living-bg/legibility detail, the DG inherit-the-shipped-vocabulary recovery, the SP two-producer/G-stage detail all carry forward verbatim. Re-read Rev 30 §4 for the chains; nothing in them changed this rev.)

### 4.6 — UD · Universe descriptor / the brand-seam (NEW)
The engine is meant to render a *universe descriptor*, not contain a universe (Engine Doctrine §4). Today the Prof Rod universe is baked into the contract (`@sa/episode-ir` enums), mirrored in `content-collections.ts`, and re-declared in the compiler's validators — **scattered across ~20 packages, concentrated in `episode-ir`/`dynamics`/`brand`.** UD has two parts. **UD-1 (NEXT, incremental):** the standing discipline — sample brand facts from one source, never re-author; the `voice.yaml`-SSOT / `rime-voices.ts`-cache shape is the proven model in-repo. The stress test for any cut: *would this render a kids-math universe AND a pulp universe by swapping one descriptor, or would I edit code?* If edit, a brand fact got inlined. **UD-2 (DEFERRED, trigger-gated):** the structural extraction of the descriptor (the three axes — canon × world × emphasis). Do **not** rename `@sa/*`→`@ducktyper/*` or extract now — archaeology across seven worktrees. **Watch the two orthogonal "two-worlds"** (Engine Doctrine §4.2): the engine's *physical/ether* axis (WP) is NOT the brand's *atomic-age/JRPG-alchemy* axis; they're independent.

### 4.7 — CA · Character-agent continuity wiring (NEW)
The vision's "Prof Rod decides how to deliver a line; Mator/Quackster judge whether a paper fits their arc" requires each character to *have* an arc. The continuity surface exists and is well-shaped (§3 PENDING) — bibles as `§`-canon-contracts (the `§`-structure is the stable contract; the prose is malleable), `relationships.yaml`, `voice.yaml`, and the append-only `memory/ep-NNN.jsonl` with the human-reviewed extract loop. **What's missing is the consumer:** the agent that reads `memory/*.jsonl` (never `pending/`) to role-play a future episode lives quarantined in `@sa/sa-agents`. CA-1 = un-quarantine it and close the loop. This sits on the **decision side of the freeze** — the character-agent reads its arc to make choices; the engine still compiles the frozen result. *Read `content/` and `@sa/sa-agents` directly — the package cards can't see this surface.*

### 4.8 — LL · Loopy Louie (the decision layer) (NEW)
"Agentic to decide, deterministic to render." Loopy Louie is the upstream half: loops of models proposing and judging until a loop closes, then advancing. The seed is `@sa/narrative-author`'s `suggest→stage→emit→freeze` (solid; the `923` brief→episode canary proves the plumbing). LL grows it into a real writers' room — the cast debating lines, trying delivery variations, a paper being judged for arc-fit (depends on CA for arc state) — that **converges and freezes into the brief/moments.** Held OFF the render path by the purity boundary (lint-enforced). The product-loop boundary stays **brief-in → mp4-out**; *acquisition* (where briefs come from, incl. the research agent) remains the deliberately-open upstream edge (Engine Doctrine §3).

### 4.9 — AG · Asset generate-and-freeze loop (NEW)
The one place the vision *looks* like it breaks determinism, resolved: the genAI image model runs **once, at authoring time, on the decision side of the freeze** — director-agent requests → model proposes → operator blesses → asset enters the library **fingerprinted and frozen** → every later render is deterministic. Stochastic generation is a decision-layer act; the asset is a render-layer fact. **Does not exist today** (all assets are pre-authored SVGs with no request→generate→approve→register path). The fingerprint+freeze step is the load-bearing part — it's what keeps "the same script renders the same episode" true after on-demand generation lands.

### 4.10 — MH · Manifest hygiene (NEW)
Nearly every package imports `@sa/*` deps not declared in its `package.json` (resolved only via `tsconfig` paths / Remotion webpack aliases). This is the **#1 concrete blocker to the SPLIT**: you cannot cleanly lift packages whose manifests don't declare their real edges. MH is incremental and safe — per package, diff imported `@sa/*` against declared deps and add the missing ones. Pairs with UD-1: both are "make the implicit explicit / single-source the truth." Do it *before* attempting SPLIT.

---

## 5. Reconciled pivots, lost ideas & course corrections (extended)

*Platform pivots A–F, per-track G–M, and Rev-30's N–T are unchanged. New this cycle:*

- **U. The universe descriptor decomposes — and the brand surfaces prove it.** One Mator/Quackster/Prof Rod, identical canon; what varies per surface is lead character + active world. **Lesson: the brand pack is not a blob — it's canon × world × emphasis; expose the axes separately (world is swappable independently of characters; Prof Rod needs both).**
- **V. Two orthogonal "two-worlds."** The engine's physical/ether axis ≠ the brand's atomic-age/JRPG-alchemy axis. **Lesson: an ether scene can render in either aesthetic universe — don't conflate the two axes in code or conversation.**
- **W. Determinism is also the operator's discipline scaffold.** The freeze line removes per-episode judgment — exactly the surface perfectionism and the fear-of-being-derivative expand to fill. **Lesson: the daily/ship-at-80% discipline is load-bearing for the *operator*, not just the throughput; a steward who lets it slip pulls out the scaffold.** (See `ROD.md`: inconsistency is the decade-long #1 risk — help him ship, don't help him polish.)
- **X. The Margin Rule is an encodable constraint.** Characters in the margins (social fabric), never in the substance (credibility surfaces) — verbal and visual. **Lesson: encode it as a constraint, not a per-episode taste call; a Loopy Louie agent must be unable to drop a character onto a receipt.**
- **Y. The package cards are blind to `content/` and quarantined packages.** The character-continuity surface and `sa-agents` are invisible to any package-graph survey. **Lesson: re-grounding must read `content/` and the quarantined packages directly — a card sweep is necessary but not sufficient.**
- **Z. The roadmap must be on the board, not in a steward's head.** Rev 30's vision without a tracked roadmap meant the next Master would deduce the order. **Lesson: strategy that isn't a tracked task is strategy that gets lost on handover — mint the ID, place it on the board.**

---

## 6. Operating Doctrine & banked failure classes (binding)

**The method (unchanged from Rev 30):** grep first / live bytes win; one idempotent uniquely-named tarball, APPLY ≠ COMMIT; **the render (or for SP, the synth-and-listen) is the only verdict; verify the FULL gate plus an actual render**; one defect/cut/gate; **design-first for cross-cutting decisions**; escalate shared-contract changes; every feature ships a fixture; **file progress revs, not close revs, when the verdict isn't in hand.**

**The meta-lesson (unchanged):** every verification layer can be green while a more-ground-truth layer reveals failure. Measure the most-ground-truth thing; suspect the instrument when it disagrees with the render.

**Banked failure classes (unchanged from Rev 30), plus this cycle:** **a brand fact re-authored locally instead of sampled from one source** (the Q-class — the cure is single-source + injection, the `voice.yaml` shape); **a manifest that doesn't declare its real edges** (a topology lie — blocks extraction); **strategy that isn't a tracked task** (lost on handover).

**Structural over behavioral (unchanged), plus:** make the universe a *swappable descriptor*, not a compiled-in constant; make the asset *fingerprinted-and-frozen*, not regenerated per render; make the roadmap a *tracked board item*, not a steward's memory. **When the operator names a structural disease ("the brand is leaking into the engine," "the cast isn't wired"), it becomes a tracked track, not a one-off fix.**

---

## 7. Architectural invariants (cannot be broken)

1–8 **unchanged from Rev 30** (render-target-agnostic IR; notation IS in the IR; pure-core/shell split; heavy deps compile-time via injected ports; native named-addressable primitives; one pipeline two operations; every feature ships a fixture; render-remotion stays lean / Remotion is one backend of several).

9. **NEW — the engine renders a universe descriptor; it must not contain a universe.** Brand facts (palette/character/scene/world/typography) are *injected tokens*, never compiled-in constants. The descriptor is `canon × world × emphasis`. Until UD-2 lands, this is enforced *at the margin* (UD-1 discipline) rather than structurally — but no *new* cut may inline a brand fact.
10. **NEW — the two "two-worlds" are orthogonal.** Engine axis (physical/ether) ≠ brand axis (atomic-age/JRPG-alchemy). Keep them separate.
11. **NEW — the Margin Rule.** Characters live in the social fabric, never on the credibility surfaces. Encode it; don't leave it to per-episode taste.

---

## 8. Cross-track coordination

1–6 **unchanged from Rev 30** (SCHEMA_VERSION=8 frozen, OV the one bump; per-track PRs never bundled; the ether/atmospherics vocabulary shared three ways WP/HUD/DG; signal LS at HUD-8; hygiene ownership; names stay split `phase-<track>-*`).

7. **NEW — UD-1 is everyone's job, not a track in isolation.** Any cut that touches a brand fact routes it through the single source. The ether/atmospherics palette tie (coord #3) is exactly the seam UD-1 hardens — WP/HUD/DG changes to shared palette names are shared-contract changes: announce design-first, assert the name identity, don't re-author.
8. **NEW — CA/LL depend on each other and on `content/`.** LL's "does this fit the arc?" needs CA's arc state; both read `content/definitions/characters/*` and `@sa/sa-agents`. Coordinate so the memory schema (`@sa/studio/src/schema/memory.ts`) stays single-source across the extract loop and the consumer.
9. **NEW — AG touches `@sa/assets` and the fingerprint/freeze contract.** The freeze step (fingerprint → register) is a shared contract with the renderers (they must resolve frozen assets deterministically); design-first before wiring.
10. **NEW — MH and SPLIT are prerequisites in series.** MH (declare edges) must complete before SPLIT (extract). Neither bundles with feature work; both are hygiene PRs.
11. **NEW — new prefixes:** `phase-ud-*`, `phase-ca-*`, `phase-ag-*`, `phase-ll-*`, `phase-mh-*`. Same non-prefixing, split-names rule.

---

## 9. The vision and the operator model (now in the sister doc)

The full vision, aesthetic philosophy, and operator-working-model — what the project is *for*, what "good" looks like, and how riverar collaborates — now live in the canonical sister doc **`DuckTyper-Engine-Doctrine v0.2`**. Read it early. The operational distillation a track Claude needs:

- **The soul:** a *compiler, not a generator* — agentic/loopy to decide, deterministic to render; the IR is the freeze line. Sticker-cutout flat-2D is the *compilable* aesthetic. Daily-automated-unreviewed is the spec.
- **The operator (from `ROD.md`):** the eye is the final verdict; he names the disease, not the symptom; his #1 risk is inconsistency, so **help him ship, don't help him polish**, and **hold him to his own rules** (reflect back the rule, ask before breaking it). Voice: warm-formal, no exclamation/hype/emoji, framework-named, conclusion-first.
- **The three roles:** operator = director + art director; Master Claude = technical director/CTO (rules cross-cutting forks, protects the seam and the canonical bases, keeps this doc honest, catches over-escalation); implementer Claudes = the departments (recon → surface design with evidence + a rec → ruled → smallest correct cut → render → verdict → file honestly).
- **The texture of good work:** recon to ground truth → design-first with a recommendation → ruled → smallest correct cut → red→green → render → let the operator's eye be the verdict → progress-rev if the verdict isn't in hand.

---

## 10. The Product Roadmap (the strategic arc — read this to know what comes next)

The board (§3) tracks *cuts*; this section tracks *where the cuts are going*, so a future Master reads the arc instead of deducing it. **The phases overlap** — cross-cutting disciplines (UD-1, MH) start now even though their payoff (the split) is later. **The near-term, the whole near-term, is Phase 1.**

### Phase 1 — The Daily Engine *(NOW — the near-term prize)*
**Goal:** the first ultra-polished, fully-rolling **brief → MP4**, generatable daily like writing a tweet, on-model, end-to-end.
- **Critical path:** **SP** (maths-narration) · **DG** (diagram language) · **T15** (brief→episode agent on the `narrative-author`/LS seed), with **T11–T14** feeding it.
- **Substrate polish (in flight):** BR · WP · HUD.
- **Platform health:** MS-09 (purity) · OV (overlay 8→9) · T16 (lint).
- **Cross-cutting hygiene, started now:** **UD-1** (stop the brand leak at the margin) · **MH** (declare real deps — the split-blocker).
- **Exit:** a brief reliably becomes a Kurzgesagt-tier episode end-to-end, daily, with the quality floor a property of the system (encoded taste: the brand pack, the Margin Rule) rather than per-episode heroics.

### Phase 2 — Characters as Agents + Loopy Louie *(NEXT — the "agentic to decide" half becomes real)*
**Goal:** the cast becomes agents — Prof Rod decides how to land a line; Mator/Quackster judge whether a paper fits their arc — and the writers' room becomes a real propose-and-judge loop. All **upstream of the freeze**; the engine stays deterministic.
- **CA** — character-agent continuity wiring (un-quarantine the memory consumer; close the loop). *Smallest, partially built — leads Phase 2.*
- **LL** — Loopy Louie: grow the `narrative-author` seed into a multi-model converge-then-freeze loop.
- **AG** — generate-and-freeze asset loop (on-demand assets, fingerprinted and frozen).
- **Sequencing is the operator's call** (staging is riverar's): CA can begin late-Phase-1; LL/AG are larger and follow.

### Phase 3 — Engine/Universe Cleanliness + the Split *(incremental now, structural later)*
**Goal:** make the engine genuinely brand-agnostic and extractable — a second universe becomes a config act, and DuckTyper can stand as its own monorepo.
- **UD-1** (from Phase 1): the injection discipline holds; scattered brand facts converge to the single-source shape.
- **MH** (from Phase 1): manifests declare real edges — **done before SPLIT.**
- **UD-2** *(deferred, trigger-gated)*: lift the universe vocabulary into an injected descriptor (the three axes).
- **SPLIT** *(deferred, trigger-gated)*: extract DuckTyper into its own monorepo; reify the `@ducktyper/*` name. **Trigger:** MH done + UD-1 holding + the operator's call (or a real second universe).

### Phase 4 — Real-Time + the Second Universe *(the horizon — architect toward, don't build now)*
**Goal:** the same IR drives a live Pixi/WebGPU companion (the teaching tamagotchi), and a second universe ships as configuration, not a fork.
- **RT** — dual-renderer (Pixi/WebGPU); `atmospherics` is already runtime-agnostic; keep `render-remotion` lean (invariant #8).
- **A second universe descriptor** — far-off fantasy (Matorov-family kids-math, the pulp vertical) used to *stress-test* the architecture, **not** near-term work. A steward who designs for universe #2 before universe #1 ships daily has misread the priority.

---

*End — Rev 31, the handover. The strategy is now on the board: **UD** (the brand-seam, start the discipline now), **CA** (wire the cast of agents), **AG** (the generate-and-freeze loop that doesn't yet exist), **LL** (the writers'-room decision layer), **MH** (declare the deps so the engine can be split out). The Phase-1 critical path is unchanged — SP, DG, T15 toward the first daily brief→MP4 — and the roadmap beyond it (§10) is explicit so the next Master inherits the arc, not a puzzle. The canonical vision is the sister doc `DuckTyper-Engine-Doctrine v0.2`. Where this doc disagrees with the live repo, the live repo wins.*
