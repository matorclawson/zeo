# SOW Revision 33 — The DuckTyper Master Document (canonical, self-contained, fresh-Claude handoff)

**Status:** 🟢 ACTIVE & AUTHORITATIVE. **This single document consolidates and supersedes the working set:** the Engine Doctrine (v0.2 vision + v0.3 governance), the Floor-vs-Long-Road task sort, SOW Rev 31 (board + roadmap), and SOW Rev 32 (governance patch). It is written to be handed to a zero-context Claude as the *one thing to read.* Where earlier docs are referenced, their content is folded in here — you do not need them open.

**What Rev 33 is.** Everything in one place, layered: **the vision** (what DuckTyper is, what "good" is), **the governance** (the engine's standing in the business, and the law that paces all work — stated in its *corrected* three-bucket form, which supersedes Rev 32's "all engine work is last"), **the architecture** (as-built), **the state** (the board + roadmap), and **the method** (binding doctrine, the per-track sagas, the operator model, how to re-ground).

**Honesty clause.** This is a lagging snapshot of the integration branch plus advisory sessions, not a live repo read. Several tracks are ahead in their worktrees. The package-card survey behind parts of this is blind to `content/` authored data and quarantined packages (§10, §19). **Where this document and the live repo disagree, the live repo wins** — `grep SCHEMA_VERSION packages/episode-ir/src/constants.ts` (expect `8`) as the first action of any IR-touching cut.

**One conflict flagged, not resolved.** The Master Architecture brand doc in hand is **v1.0 (decisions D1–D8)**; the handoff prompts reference **v1.3 (D1–D16)**. D11/D16 are corroborated in full by Prof Rod Guide v0.4 and SA Guide v4.5 and are safe to act on; D14/D15 come from the handoffs and the June-12 site specs. If a true v1.3 master surfaces, it becomes canonical and the next rev reconciles against it.

---

## CONTENTS

**§0 — How to use this document**
**PART I · THE VISION** — §1 the soul · §2 the freeze line & Loopy Louie · §3 the studio boundary · §4 the engine/universe split
**PART II · THE GOVERNANCE** — §5 business context & the flywheel · §6 the invisible-compiler law · §7 the three buckets & the corrected preemption order
**PART III · THE ARCHITECTURE** — §8 the pipeline map · §9 the as-built package map · §10 the character-continuity surface · §11 architecture invariants
**PART IV · THE STATE** — §12 the Kanban board · §13 per-track deep detail · §14 the product roadmap
**PART V · THE METHOD** — §15 core method & meta-lesson · §16 banked failure classes · §17 structural over behavioral · §18 cross-track coordination · §19 the operator & the three roles · §20 how to re-ground

---

## §0 — How to use this document

**Read order for a fresh Claude:** §1–§4 (the vision — what good is, the one architectural idea, the seam you protect) → §5–§7 (the governance — why the engine waits its turn, and the law that sorts what's essential from what's deferrable) → §8–§11 (the architecture as-built) → §12–§14 (the board, your track, the roadmap) → §15–§20 (how to work, the sagas, the operator, how to refresh the map). If you are picking up a specific track, you still read §5–§7 before touching it — the governance decides whether your track runs at all this sprint.

**First moves for every fresh session:** `git log --oneline -15`; `git status`; `grep -c . .sa-applied-tarballs.log`; **`grep SCHEMA_VERSION packages/episode-ir/src/constants.ts`** (expect `8`) — each as a *separate* paste (compound blocks silently no-op). Confirm your worktree + branch before any git action (wrong-tree is a real hazard). Build to the *as-built* contract (re-grep before extending any subsystem). Prove red→green in the sandbox; ship one tarball; await `make verify-full` **plus an actual render** (for SP, a synth-and-listen).

**The board's status columns (§12):** ✅ SHIPPED · 🟡 IN FLIGHT (a sibling is mid-cut now) · 🟢 NEXT/READY (design-first, unstarted, no hard blocker) · ⬜ PENDING/BLOCKED (dependency- or roadmap-blocked) · 🔒 HELD (parked at a clean resting point, named triggers) · 🧊 DEFERRED DECISION (fork left open on purpose, trigger-gated) · ⚠️ LATENT DEBT (half-built/human-blocked, owned, orbited past).

**Ground truths (the constants):** target = dense technical source (arXiv/docs/code) → ~70%-of-*Kurzgesagt*-quality explainer episodes, **generatable daily**. The engine is **DuckTyper**; Prof Rod is its first *universe*; the code has no engine name yet (everything is `@sa/*` — which is why the namespace can't tell you which packages are engine). Integration branch `feat/54-arxiv`; **seven worktrees** (`platform` + `-br/-wp/-hud/-ls/-dg/-sp`); SOWs home `sovereignagents-sows`. **`SCHEMA_VERSION = 8`** (the one planned bump is OV's 8→9; DG/SP confirmed no-bump; UD-2 may eventually bump, design-first). Env quirks: Node v24.14.1/npm 10.2.3 vs engines ≥22/≥10.9 (unrelated cross-repo red is OUT OF SCOPE); `find`→use `/usr/bin/find`; `cat` pages (use `sed -n`/`printf`); `iconv` is an unreliable UTF-8 oracle (use Python `decode`); zsh history-expands `!`. `$SA_MEDIA_ROOT=/Users/rodrivera/Documents/SA_Media`; repo-root sentinel `content-collections.ts`; only SVGs in the monorepo. **Operator = riverar.**

---

# PART I · THE VISION

## §1 — The soul: a compiler, not a generator

DuckTyper compiles simple text scripts into **deterministic, backend-agnostic, educational animated episodes** in a flat 2D sticker-cutout aesthetic (the Paper Mario look), at ~70% of *Kurzgesagt* quality, generatable daily and eventually unreviewed. Prof Rod, Mator, and Quackster are the first universe; it is built to render others. The soul is **three theses that lock together** — remove one and the bet collapses:

1. **A compiler, not a generator.** A generator (diffusion, Sora) maps a prompt to a *sample* — stochastic, irreproducible, un-diffable, so a human must judge every output. A compiler maps source to a *deterministic build artifact* — same script in, same episode out. That single property is what makes "the render is the verdict," "byte-identical = failure for a visual cut," and *daily-automated-unreviewed* coherent: you ship unreviewed only because output is predictable and fail-closed gates catch leaks like a type-checker.
2. **The sticker-cutout aesthetic is the enabling constraint, not decoration.** Flat 2D vector with *named, addressable elements* is the look a deterministic compiler can hit at quality. Lush 3D/hand-animation can't be compiled; flat vector can. That's why the bar is 70% of *Kurzgesagt* (a flat-vector world), not Pixar.
3. **Daily/automated/eventually-unreviewed is the spec, not an aspiration** — *but a spec the engine is built to make possible, never a mandate to keep building the engine* (see §5–§7). It dictates the architecture: maximize reuse, minimize per-episode bespoke work, make the quality floor a *property of the system* (tokens, primitives, canonical bases), because there is no reviewer to catch the leak and no labor budget for per-episode heroics.

## §2 — The freeze line and Loopy Louie

The organizing idea: **agentic to decide, deterministic to render.** The characters are meant to be agents — Prof Rod chooses how to land a line; Mator/Quackster judge whether a paper fits their arc; multiple models propose and critique. That decision layer is **Loopy Louie**: loops of models proposing and judging until a loop closes, then advancing. **The instant a decision is made and aligned, it freezes into the IR — the freeze line.** Upstream: alive, stochastic, taste-laden. Downstream: a compiler guaranteeing the same input renders the same on-model output every time, on Remotion today and Pixi/WebGPU tomorrow. *Alive AND deterministic* is not a paradox — they live on opposite sides of the freeze.

**Why determinism is the moat** (the answer to "everyone's doing faceless AI"): agents provide charisma; the engine provides *consistency*. A lovable character stays reliably lovable across 500 episodes — never off-model, never a drifted palette, never a canon contradiction. Faceless-AI-as-usual is stochastic all the way down, which is why it reads cheap and forms no bond. Render determinism is the *precondition* for an AI character you can attach to. Nobody else is compiling the look; they're sampling it.

**Determinism is also the operator's discipline scaffold — and its dark twin.** The freeze line removes *per-episode* judgment, exactly the surface the operator's perfectionism and fear-of-being-derivative expand to fill. But the same impulse found a new target: **the Engine itself became the thing over-built while nothing shipped** (§5). Determinism does nothing to stop *infrastructure* polishing — that is what the governance in §7 defends against. The freeze protects the work from drift and the operator from per-episode fiddling; the buffer rule protects the operator from the Engine.

**The jetpack-Quackster resolution** (where the vision *looks* like it breaks determinism): a genAI image model invoked for a missing asset runs **once, at authoring time, on the decision side of the freeze** — propose → operator blesses → asset enters the library fingerprinted and frozen → every later render is deterministic. Stochastic generation is a decision-layer act; the asset is a render-layer fact. (This loop does not exist yet — AG, §13.)

## §3 — The movie-studio boundary

Scoped like a studio: **the script arrives somehow; once acquired, production rolls.** The line is **brief-in → MP4-out.** The entry artifact is the **brief** — clean human-authored markdown (frontmatter + a single `## Story`; the `923` fixture is the canary), never mutated by tooling. The in-between (suggester → moments-markdown → IR → materialize → render) is what must be ultra-polished, because the script can arrive by hand (Rod pasting an Anthropic release is a valid acquisition). Out the back, distribution/promotion is someone else's job. The **acquisition edge is deliberately open** — where briefs come from (incl. a research agent) is named-but-undecided; document it as open, don't wire a scraper into the render pipeline. **QuackVerse** — a full headless company of always-on agents (research, ingest, distribution, ledger, cockpit) — is the far horizon; DuckTyper is one limb (render/production). The near-term triumph is narrower: a powerful engine, loopy where judgment is needed and deterministic where consistency is, producing ultra-high-quality content daily like writing a tweet.

## §4 — The engine / universe split (the agnostic future, protected now)

**The mandate: the engine renders a universe descriptor; it must not contain a universe.** Prof Rod is the first descriptor (the worked example), not the thing the engine is made of.

**§4.1 The descriptor decomposes into three axes.** The three brand surfaces prove its structure — one Mator, one Quackster, one Prof Rod (identical canon), with only the *lead* and the *world* varying:

| Surface | Lead character | Active brand-world |
|:---|:---|:---|
| Sovereign Agents (`sovereignagents.co`) | Mator | Atomic-age retrofuturism |
| AI Product Engineer (`aiproduct.engineer`) | Quackster | JRPG-alchemy |
| Prof Rod (`profrod.ai`) | Prof Rod (cartoon) | Both / blended |

So **descriptor = { shared character canon } × { world } × { lead emphasis }**, and the engine already has the seam: scene/palette are per-episode selections, character ids are a separate vocabulary. World is swappable independently of characters (Prof Rod needs both). *Near-term only the Prof Rod line is live; Mator→SA is Phase 2+, Quackster→AIPE dormant — one live emphasis, not three.*

**§4.2 Two orthogonal "two-worlds" (do not conflate).** The *engine* axis — **physical** (rooms/exteriors with floors, walls, ceilings) vs **ether** (the void where abstractions, equations, data-viz float) — is a property of a scene. The *brand* axis — **atomic-age** vs **JRPG-alchemy** — is which aesthetic universe a scene renders in. Independent: an ether scene can render in either aesthetic.

**§4.3 The brand pack (worked example; the guides are the source of truth).** Six canonical colours shared across all surfaces (warm cream base, atomic orange, retro teal, golden brass, atomic yellow, soft charcoal — *and notably no purple*; a stray purple is the classic eyeballed-not-sampled tell). All characters are flat 2D vector sticker cutouts with white outlines — never pixel art, never 3D, never photoreal. Every one of these is an *injected token*, never a constant.

**§4.4 The Margin Rule (a hard, encodable constraint).** Characters live in the **margins / social fabric** (empty states, episode bodies, sidebars, sign-offs), never on the **credibility surfaces** (About — where the real Rod leads — sales, the certificate, pricing, SEO, press). Episodes are squarely social-fabric, so the rule mostly bounds *where episode output is placed* and forbids a Loopy Louie agent from dropping a character onto a receipt. Encode it as a constraint, don't leave it to per-episode taste.

**§4.5 The stress test and the posture.** Hand every implementer this one-liner: *would this line render a children's-math universe AND an adult-pulp universe by swapping one descriptor, or would I edit code?* If edit, a brand fact got inlined. (Kids-math and pulp are *illustrative far-off fantasy* used to stress-test the architecture — **not** near-term work; the whole near-term is Prof Rod/Mator/Quackster.) **Posture:** do NOT rename `@sa/*`→`@ducktyper/*` or extract now (archaeology across seven worktrees). Enforce **single-source + injection at the margin** on every cut — sample brand facts from one source, prefer the signature that *demands* the token so a constant can't be inlined. The model already in-repo: `voice.yaml` is the source of truth, `rime-voices.ts` is a runtime cache populated from it. Make every scattered brand fact that shape. Defer the extraction (UD-2) with a named trigger.

---

# PART II · THE GOVERNANCE

## §5 — The business context and the flywheel

DuckTyper is the **studio / "the Engine"** in the Rod brand-system canon — *infrastructure, not a fourth brand.* Rod runs three brands (Prof Rod = free mechanism education + the comics; Sovereign Agents = the applications brand + community + where revenue lives during Rasa; AIPE = dormant). The relevant decisions:

- **D4 — Studio governance.** The studio serves Prof Rod first, may later serve SA/AIPE content. Its deterministic doctrine (*"model proposes; humans freeze; everything downstream deterministic"*) is **endorsed** — this is the freeze line, ratified from the business side. *"The problem was never the studio's design; it was the studio substituting for publishing."*
- **D8 — Preemption order:** `SA revenue work > comic buffer maintenance > everything else > engine work`. Engine work is *last* (corrected by §7 — only *long-road* engine work is last).
- **D11 — The hard guard:** no launch, deadline, or revenue milestone may **ever** take a dependency on the Engine. The Foundation course ships from Nebius recordings with conventional editing, deliberately Engine-independent.
- **D16 — Distribution is the moat.** The comics format (the Engine) is one of three distribution moats — *"the decade bet."* It deserves long-term investment. *"D16 explains why the Engine deserves long-term investment; D11 explains why it may never block short-term revenue."*

**The flywheel (why differentiation is existential, not cosmetic):** episodes → audience → credibility → sponsors & commissioned series → pricing power. It only spins on *differentiated* content — slop spends credibility rather than building it; sponsors don't attach to it; D16's "brand power = pricing power" presumes a brand worth the power. **Without the engine there is nothing to ship; without differentiated daily output there is no flywheel.** Both halves are true, which is the whole tension §7 resolves.

**The documented #1 failure mode:** *"~100% of time went to studio infrastructure while zero comics shipped"* (Master §1); *"zero comics is still the headline risk… every prior calendar died because the studio substituted for publishing"* (Prof Rod v0.4); *"one workstream — the studio — silently absorbing everything"* (Master §10). The buffer rule and preemption order are the structural defenses. **A Master who works the roadmap without §7 is rebuilding that exact trap.**

## §6 — The invisible-compiler law

**We compile for consistency; we must never look compiled.** Determinism buys exactly one thing — a character reliably themselves across 500 episodes. It does *not* buy bespoke-feel, and done cheaply it works against it: **sameness is the smell of determinism done thin** (a shallow asset library, templated composition, the same six shots). The cure for the machine-tell is never *less* determinism; it is **depth and authored variety on the decision side of the freeze.** Nobody should ever think an episode was generated by a compiler. In a sea of AI slop, this bar — *the machine must never show* — is the product, because it is the precondition for the flywheel (§5).

## §7 — The three buckets and the corrected preemption order

**This supersedes Rev 32's "all engine work is last."** Rev 32 correctly imported the brand canon's subordination of the Engine, but flattened it — it ranked *all* engine work last, including the work that *is* the product. The corrected model sorts engine work into three buckets, **per cut, not per track**:

| Bucket | What it is | Where it ranks |
|:---|:---|:---|
| **Differentiation floor** *(must-have)* | Work that removes the machine-tell — that a real viewer feels in the next comic. The reason the content is not slop. | **WITH comic production**, not below it. You cannot bank six *good* comics if the engine can't draw a non-generic diagram — so floor work required to clear the slop bar is *upstream* of the buffer, part of production. |
| **Cadence floor** *(must-have minimum)* | The *minimum* automation to sustain the daily-ish rhythm without burning the operator. Viewer-invisible but cadence-critical. | **Essential when it is the binding constraint** (manual production can't keep cadence); deferrable while a human can still hand-crank an episode. Only ever the minimum. |
| **The long road** *(added)* | Capability, generality, the living cast, real-time, a second universe. Viewer-invisible and cadence-neutral. | **Buffer-gated and last** — this is what D8's "engine work" actually refers to, and where "the studio eats everything" lives. |

**The test (per cut):** (1) *Does a real viewer feel the difference in the next comic?* Yes → differentiation floor. No → (2) *Is manual production unable to keep cadence without it?* Yes → cadence floor (minimum slice). No → the long road.

**Two guardrails so "differentiation" can't rationalize infinite polish:** (a) **bounded by the 80% rule (D4)** — you raise the *floor* so *all* comics clear the slop bar; you do **not** polish one comic 80→99 while the next never ships; "a viewer feels it" means a tell a *real viewer* perceives, not the engineer's itch. (b) **"with production" is conditional on blocking production** — floor work *required to clear the bar* ranks with production; floor work *beyond the bar* is gold-plating and waits.

**The buffer rule (D4) gates the long road, not the floor.** `<6 ready comics → production sprint, no long-road work. 6–12 → production priority. ≥12 → long-road/asset work allowed.` (Gating floor work behind a buffer of *good* comics would be circular — the floor is what makes the comics good enough to bank.) **The hard guard (D11)** is absolute regardless of bucket: no commercial outcome routes through the Engine.

**The corrected preemption order:**
`SA revenue work  >  { comic production + the differentiation floor it needs + the minimum cadence automation }  >  everything else  >  long-road engine work`

**In one line:** raise the floor until every comic clears the invisible-compiler bar, automate cadence only as far as the rhythm requires, and architect toward the living cast without letting it take a single sprint it hasn't earned through the buffer.

---

# PART III · THE ARCHITECTURE

## §8 — The end-to-end pipeline map

```
  arXiv paper / source material
        │  Loopy Louie (LL) — decide, loop, converge      ⬜ SEED: narrative-author
        ▼
 STAGE A — AUTHORING (brief → moments)                    ⬜ MANUAL/SEED (T15 agent unbuilt)
        │  fetch → parse LaTeX → structure → narrative-map → dialogue →
        │  insert \term{} → figure-translate → compose moments → validate
        ▼  brief / source.md  (notation present as display text; voice text RAW)
 STAGE B — COMPILE()  (pure, stages 01–05)                ✅ SHIPPED (MS-09 closes purity)
        │  parse → validate → resolve → emit → IR with EMPTY wordTimings
        ▼  IR  (the freeze line; SCHEMA_VERSION = 8)
 STAGE C — MATERIALIZE()  (effectful)                     ✅ MOSTLY SHIPPED
        │  narrate-code → translate → extract-video-audio →
        │  [SPOKEN-FORM NORMALIZATION — SP, in build] →
        │  synth(TTS) → align(ASR) → retime → music-bed(unwired) → resolve-overlays(OV 8→9)
        ▼  IR′  (wordTimings populated; overlays materialized)
 STAGE D — RENDER (Remotion → MP4)                        ✅ SHIPPED
        │  DIAGRAMS (DG) in build · RT dual-renderer (Pixi/WebGPU) ⬜ long road
        ▼
   Kurzgesagt-tier episode, daily
```

**Pipeline invariant:** `compile()` is **pure** — lint-enforced (`no-restricted-imports` forbids voice/materializer/music/LLM/authoring imports into `@sa/episode-compiler`: "if compile() needs this, it belongs in materialize()"). Determinism is made structurally unconstructable, backed by golden + byte-identity tests and an injectable clock.

## §9 — The as-built package map (three products, one monorepo)

Three products share one monorepo (a dedicated DuckTyper monorepo is a long-road item, SPLIT): `@sa/web` (SA marketing, Vite), `@sa/school` (profrod.ai — Next/Supabase/Prisma), `@sa/preview` (the DuckTyper authoring surface — Vite + `@remotion/player`, recompiles IR on save). The layered stack:

- **Pure primitives** (zero brand, zero React): `@sa/motion` (animation math), `@sa/intent` (frozen beat/register vocab), `@sa/llm` (LLM port).
- **Contract + vocabulary:** `@sa/episode-ir` (THE IR — where the universe leaks worst), `@sa/dynamics` (seed→SVG sticker composition + palettes), `@sa/core` (render-agnostic scene description + comic timing/placement math — owns `floorTreatment`, the grounding source).
- **Pipeline:** `@sa/episode-compiler` (pure), `@sa/episode-materializer` (effectful, injected-port, solid).
- **Visual/audio substrate:** `@sa/episode-visuals` (richest — diagrams, KaTeX, code blocks, overlays, furniture), `@sa/comic-primitives` (bubbles, stage), `@sa/render-remotion` (the Remotion substrate — keep lean for the headless future), `@sa/atmospherics` (runtime-agnostic living backgrounds — the headless seam; Remotion/Pixi/static), `@sa/brand` (token SSOT + retro SVG), `@sa/voice`, `@sa/music`, `@sa/image` (Playwright/resvg/sharp), `@sa/studio` (character canon + loaders + audio mix).
- **Composition products** (the proof it's an engine): `@sa/comic-episodes` (the 90s comics, moment format — the live path), `@sa/hud-sm-shorts` (social shorts, 6-format), `@sa/office-hours-scenes` (the weekly Office Hours show), `@sa/comic-slides` (legacy — **husk: empty `index.ts`**). Plus `@sa/comic-ids`, `@sa/render-cli`, `@sa/render-diagnostics` (the mechanized "render is the verdict").
- **Authoring/agent layer** (decision side, held OFF the render path by purity): `@sa/narrative-author` (`suggest→stage→emit→freeze` — the Stage A seed, solid), `@sa/sa-agents` (**quarantined** — holds the character-agent + memory bridge; §10).
- **DB/content:** `@sa/db` (Prisma), `@sa/content` (barrel), `@sa/assets` (media).

**Four render products share one IR** — the strongest evidence DuckTyper is already an engine, not one show.

## §10 — The character-continuity surface (invisible to a package-card survey)

The engine is **not** stateless-per-episode; it has a designed continuity surface in `content/` + a quarantined package — the "shared character canon" axis of the descriptor made concrete:
- **Per-character bible** (`content/definitions/characters/<id>/bible.md`): a `§`-numbered **canon contract** (the `§`-structure is the stable contract; the prose is malleable). Mator's bible makes "goldfish brain — forgets across runs" *canonical* — a line implying long-term recall is, by contract, wrong.
- **`relationships.yaml`** (`class`/`dynamic`/`affectLevel`/`canChallenge`), **`voice.yaml`** (the voice SSOT; the single-source model), **`memory/ep-NNN.jsonl`** (append-only typed records — `quote`/`learned`/`callback`/`established`/`relationship` — with the loop: render → LLM extract → `pending/` → human review → canonical append; relationship records written to both characters with a shared `relationshipId`).

**The consumer is quarantined.** The agent that reads `memory/*.jsonl` (never `pending/`) to role-play a future episode lives in `@sa/sa-agents`; the loop is not closed (CA, §13). **Lesson:** `content/` and quarantined packages are first-class engine parts a package-graph survey cannot see — re-grounding must read them directly.

## §11 — Architecture invariants (cannot be broken)

1. **One pipeline, two operations:** `compile()` (pure) → IR → `materialize()` (effectful) → IR′ → renderers. MS refactors the materialize arrow; RT adds renderers off IR′ (reads materialized IR′, never runs the materializer).
2. **The IR is render-target-agnostic — but notation IS in it.** No resolved ms, no panel fractions, no presentation params in the IR (carousel/dual-renderer depend on this). Reach for a new IR field only after proving the adapter/dispatcher can't derive it.
3. **Pure-core / shell split at every scale:** a primitive = pure `<name>Layout.ts` + thin Remotion shell; the episode gets the same seam in RT (`sceneAt(IR,t)→SceneGraph` pure + per-renderer driver). The pure core is the golden-test and the Pixi/export reuse surface.
4. **Heavy deps are compile-time only, via injected ports.** Shiki, Playwright/`@sa/image`, Rime/Speechmatics/Nebius never enter a renderer or a stage's import graph. When `SCHEMA_VERSION` moves, edit one small adapter, not the fold.
5. **Native primitives so pedagogy can participate in term-binding.** Anything explaining a concept (equations, diagrams, code) is a native primitive with *named addressable elements*, never a screenshot — that is what lets `\term{}` bind to and animate the right element. The load-bearing reason behind the source-card policy and the diagram-element-naming requirement.
6. **Every feature ships a `fixture-*` coverage episode** — the regression net, living documentation, and RT fold input. Not done until its fixture exercises the surface + an empty/negative closer, renders, and has a capture baseline.
7. **`render-remotion` stays lean** — Remotion is one backend of several; keep the shell thin so RT (Pixi/WebGPU) stays mechanical.
8. **The engine renders a universe descriptor; it must not contain a universe.** Brand facts (palette/character/scene/world/typography) are *injected tokens*, never compiled-in constants. The descriptor is `canon × world × emphasis`. Enforced at the margin (UD-1) until UD-2; no *new* cut may inline a brand fact.
9. **The two "two-worlds" are orthogonal** — engine physical/ether ≠ brand atomic-age/JRPG-alchemy. Keep them separate in code and conversation.
10. **The Margin Rule** — characters in the social fabric, never on the credibility surfaces. Encode it.
11. **The freeze is sacred** — stochastic generation (Loopy Louie, AG) lives on the decision side; anything reaching the renderer is frozen and fingerprinted. "Same script → same episode" survives on-demand generation only because of the freeze/fingerprint step.

---

# PART IV · THE STATE

## §12 — THE KANBAN BOARD

Each track is tagged with its §7 bucket: **[FLOOR]** = differentiation floor (ranks with production) · **[CADENCE]** = cadence floor (minimum, when binding) · **[PLUMB]** = enabling plumbing (viewer-invisible, cheap, do opportunistically) · **[LONG]** = long road (buffer-gated, last).

### ✅ SHIPPED
T1–T8, T10 code-block, E7/W1 presentation, **MS-08** materializer flip. **BR organic arc.** **WP scene-director + Rev S purify** (68/68). **HUD Arc 1 + HUD-4 watermark + HUD-5 living-bg mechanism** (v1–v3, committed inert). **LS seam.** **905**, **907**.

### 🟡 IN FLIGHT (a sibling is mid-cut now — detail in §13)
| Track | Bucket | Current cut | State |
|:---|:---|:---|:---|
| **BR** | [FLOOR] | spline side-tail detour | Tier 2 ruled & building — mirror the down-tail's spline detour onto the vertical axis, zero new constants; render 01/05, give back on the operator's eye. |
| **WP** | [FLOOR] | GROW (Rev T) — interior ceilings + scene-native props + the `fixed`-recipe-slot fix | Settle director-owns-fixed-placement BEFORE propagating GROW-2 to lab/office/server-room. |
| **HUD** | [FLOOR] | HUD-5.1 legibility → HUD-8 | Edge-anchored gradient scrims (ruled); chrome-color brand-fixed-vs-scrim-ownable is the operator's call; HUD-8 freezes `DailyVideoSchema` (LS's trigger). |
| **DG** | [FLOOR]★ | the explanatory-diagram visual language (rev-f) | Canonical `DiagramScreen` + sticker-cutout + BlueprintNodes grammar + pillar-palette + whisper-grid, in `@sa/episode-visuals/diagrams` so T11/T12/T13 inherit it. rev-f: rebuild palette from `colorTokens`, brand shapes not circles, register Space Grotesk at root. **Flagship differentiator.** |
| **SP** | [FLOOR] | Stage 1 spoken-form verbalizer | Translate-seam, no-bump; fail-closed G-stage guard; sandbox 20/20. OWED: the `make episode-materialize` listen — "the value Q," not "dollar sign Q." |

### 🟢 NEXT / READY (design-first, unstarted)
| ID | Bucket | Task | First move |
|:---|:---|:---|:---|
| **MS-09** | [PLUMB] | compiler purity + boundary | Relocate the composition root out of `@sa/episode-compiler` into the materializer; `grep -rn runMaterializationStages apps/preview/src packages/studio/src` first. Fold the music-bed C1 decision. |
| **OV** | [PLUMB] | overlay-IR 8→9 | Enrich `overlayVisual` w/ optional `sourceCard?`, carry `cacheKey`, port `resolve-overlays`; G-1 strict-fake recon first; golden-regen from the seed-bearing v8 base. |
| **UD-1** | [PLUMB]/std | brand-seam injection discipline | A *standing discipline + incremental remediation*, not a big-bang cut. On every cut touching a brand fact, sample from the one source, never re-author; prefer the signature that demands the token. First remediation: the `dynamics→atmospherics` palette copy, the `episode-ir↔atmospherics` `LIVING_BACKGROUND_VARIANTS` sync, the `preview` static-hex `sa` palette, the compiler's `CANONICAL_REGISTERS`. The `voice.yaml`-SSOT / `rime-voices.ts`-cache shape is the model. |
| **MH** | [LONG] | manifest hygiene (the split-blocker) | Per package, diff *imported* `@sa/*` against `package.json` deps; declare the missing edges. Incremental, safe; can drip. The #1 concrete blocker to SPLIT. |
| **905+ fixtures** | [FLOOR] | per-diagram + `video-human` fixtures | The regression net; each new primitive ships one. |

### ⬜ PENDING / BLOCKED
**Phase-1 platform:** **T11 sequence / T12 graph / T13 distribution** [FLOOR] (inherit DG's language — each small once DG lands). **T14** compile-integration [PLUMB] (after MS settles). **T15** brief-to-episode agent — **its thin slice is [CADENCE]** (a reliable brief→moments→freeze path), its full agentic form is [LONG]; blocked on the diagram primitives + T14 + SP. **T16** lint-modernize [PLUMB].

**The agentic decision layer (sequenced behind the daily engine; the operator owns timing):**
- **CA** — character-agent continuity wiring. Canon *discipline* (bibles/voice) is **[FLOOR]** and cheap; the **automated memory-consuming agent is [LONG]** (un-quarantine `@sa/sa-agents`). Smallest, partially built — leads Phase 2 *when the buffer permits.*
- **LL** — Loopy Louie. **A spectrum:** the thin `brief→moments→freeze` slice is **[CADENCE]**; the full writers' room (cast debates lines, judges arc-fit, generates proactively — the living cast) is **[LONG]**, the longest road on the board (§13, §14).
- **AG** — asset generate-and-freeze loop. The asset *depth* it serves is **[FLOOR]** (achieved manually near-term: pre-author + operator-bless); the **automated on-demand loop is [LONG]**.

**Horizon:** **RT** dual-renderer (Pixi/WebGPU — the teaching tamagotchi) [LONG] (RT-00 recon open; `atmospherics` already runtime-agnostic). A **second universe descriptor** [LONG] (far-off; a config act once UD-2 lands, not a fork).

### 🔒 HELD
**LS** — `SuggestionProvider` seam merged; three named triggers (visual-intent render; the HUD-LS adapter; notation-narrator wiring); **HUD-8 most likely first** — signal LS when it lands (the dead `posts.ts` deletion resolves the same moment).

### 🧊 DEFERRED DECISIONS
Music-bed home (C1 — wire it if MS-09 is being done). `07-emit-actions-json` (leave in compiler). MS-10 immutable hand-off (defer/drop). DG per-scene-y for fixed diagram elements (slot allows, not built). **UD-2** (descriptor extraction) — trigger: UD-1 holding + a real second universe or the operator's call. **SPLIT** (DuckTyper monorepo extraction) — trigger: MH done + UD-1 holding + the operator's call; archaeology before MH.

### ⚠️ LATENT DEBT (owned and tracked)
`SplitScreenDispatcher` stub (unconsumed grid). **Narrator audition** (human-blocked — voiceIds `TODO-fill-after-audition`, **never fabricate them**). Incidental-fixture staleness (900–904). BR package-barrel coupling (`@sa/comic-primitives` welds geometry to the React tree). Space Grotesk root registration (DG owns it). **Husk/dead-code trail:** `comic-slides/index.ts` empty; `render-diagnostics` Pipeline C built+tested but **not wired**; `hud-sm-shorts/posts.ts` self-labeled DEAD CODE (resolves with HUD-8/LS); most `QUACKSTER_ASSETS` are `// TODO`→`default`; `@sa/sa-agents` tests/fixtures referenced but source absent. **Mirrored-fact / stale-comment class** (subsumed by UD-1): `SCHEMA_VERSION`-comment-says-6, `CHARACTER_IDS`-header-says-3, `LIVING_BACKGROUND_VARIANTS`-test-asserts-9-but-is-10; cache-key copies (`materializer↔studio↔compiler`, guarded only by golden hashes).

## §13 — Per-track deep detail

**§13.1 — BR · speech-bubble redesign (`feat/br-bubble-redesign`) [FLOOR].** The placement saga, root-caused. **The root: scene-blind grounding** — the bubble's `anchorYPx` knew only `floorLine`, but the sprite grounds scene-aware (`indoorGroundedBottom = floorLine − INDOOR_DROP%`), so the bubble anchored **422px too high** for every indoor character — a gap a 174px head-fraction knob could never close (a *wrong-frame-of-reference* failure: two subsystems internally consistent, disagreeing on a shared meaning). **The fix (ruled, building):** scene-aware **grounding unification** — one `groundedBottomPx` source in `@sa/core` (next to `floorTreatment`; grounding is a *scene* concern, placement a *consumer* concern), consumed by both `CharacterDispatcher` (sprite) and `characterLayout.anchorYPx` (bubble); the probe becomes scene-aware so it can't stay green through a coordinate disagreement again. **The landing:** grounding committed → `f` recalibrated on the corrected box (it collapses toward ~0–0.05 — grounding and head-fraction were the same correction applied twice) → the saga commits complete (grounding + rekey + `tailAnchorY` + `f`), unblocking BR's owed give-back. The current cut is the **spline side-tail detour** (mirror the proven down-tail spline geometry onto the vertical axis). **Banked finding:** the `@sa/comic-primitives` barrel welds pure placement geometry to the React tree (which is *why* placement debugging needs full renders) — a React-free subpath export is the durable fix, flagged not built.

**§13.2 — WP · world-props / scene-director (`feat/wp-world-props`) [FLOOR].** *Shipped:* the three-brick scene-director (atmosphere-per-variant; the `WeatherField` primitive; THE SCENE DIRECTOR — one core `VARIANT_MAP` recipe table the engine reads to decide each scene's props+atmosphere+weather), plus the Rev R office-cityscape correction. This is the `@sa/atmospherics` machinery HUD-5 adopts. *The live phase — world-logic authoring:* the director *can* decide per-scene recipes from one place, but *what each scene's recipe should be* is barely authored. **The operator's two-world framing** (§4.2): a **physical** world (rooms/exteriors — and the *missing* scenes: university hall, classroom, house) and an **ether** world (the void with free-floating atoms/orbitals where explanations and viz live). The bug is a **category leak** (ether vocabulary in physical rooms reads as schlock), not junk to delete; `floorTreatment` half-encodes the registry (`tiled`+`ground`=physical, `none`=ether). The pass is **purify** (confine each world's vocabulary structurally) + **grow** (author more per world). The ether vocabulary is shared with HUD, so growing it serves both. **Scope discipline:** bound by *visible incongruity* against renders (the office skyline took three falsified theories + a replay), not an exhaustive sweep.

**§13.3 — HUD · social-shorts (`feat/hud-format-repatriation`) [FLOOR].** *Arc 1 ✅* (format repatriation, the render-gate harness, shim-retire). *Arc 2 underway* — the gate **inverts** (byte-identical = FAILURE; pass = the *expected* delta localized). **HUD-4 watermark ✅** (relocated to `brand/`). **HUD-5 living-backgrounds** adopts WP's `@sa/atmospherics` `renderLivingBackground` (a cross-track unblock — take the merge, recon against the atmospherics-bearing tree, adopt not rebuild); new L1 layer in `VideoShell`; per-format `{variant,palette}` preset, all-null opt-in; palette = the format's *existing* palette identity (the bytes corrected the assumption — `AtmosphericPalette` is a 5-named enum, not a color); seed = post-date; full-frame inverted gate. **Remaining:** HUD-6 motion-signatures, HUD-7 template-primitives, **HUD-8a/b/c new formats (HUD-8 freezes `DailyVideoSchema` — LS's trigger)**, HUD-9 audio, HUD-10 guards.

**§13.4 — DG · explanatory-diagram visual language [FLOOR]★ (flagship).** "Matplotlib in a frame" is the **loudest** machine-tell in educational content, where the diagram is the payload. DG builds the canonical in-universe diagram grammar — `DiagramScreen`, sticker-cutout nodes, BlueprintNodes, pillar-palette, whisper-grid — factored in `@sa/episode-visuals/diagrams` so **T11 (sequence) / T12 (graph) / T13 (distribution)** inherit it by importing it (the library economy). rev-f corrections: rebuild the palette from `colorTokens` (not hardcoded), brand shapes not generic circles, register Space Grotesk at root. **render-remotion stays lean** (invariant #7).

**§13.5 — SP · spoken-form normalization / the notation-narration gap [FLOOR].** *The gap:* T4 makes KaTeX render *visually*, but the **audio** path has no step converting notation to speakable English — `$x^2$`, `\sum`, `\alpha`, `\term{attention}` flow into Rime TTS as raw characters, so the voice says "dollar sign x caret two." The episode *looks* right and *sounds* broken wherever there is math — a direct quality blocker for the arXiv content the system exists to explain. *The hole* is in Stage C: there is no spoken-form normalization between the caption/dialogue text and `synth`; the display text and spoken text are the same string today and must diverge (screen keeps the rendered math, voice gets the verbalized form). *The workstream (`phase-sp-*`):* before synth, rewrite narration into speakable English — strip `\term{word}`→`word`; verbalize `$...$`→spoken ("x squared," "the sum from i equals one to n"); map symbols/Greek/operators/sub-superscripts; produce a distinct **`spokenText`** field consumed only by synth (display untouched). *The fork (design-first):* rule-based-compile-time (pure, golden-testable, but math verbalization is hard with rules alone) vs LLM-materialize-time (a `05.x-speakify` stage, content-hash cached, like `05.4-narrate-code`) — recommendation is **a hybrid**: deterministic for the mechanical cases, an optional injected LLM port for complex display math. *Status:* in build (Stage 1 verbalizer, fail-closed G-stage guard; the listen is owed). Also a **T15 prerequisite** (the agent emits notation that must be speakable).

**§13.6 — UD · universe descriptor / the brand-seam.** UD-1 [PLUMB/standing] = the injection discipline (§4.5); UD-2 [LONG, deferred] = the structural extraction of the three axes. Do not rename or extract now. The stress test gates every cut. Watch the two orthogonal two-worlds (§4.2).

**§13.7 — CA · character-agent continuity wiring.** The data surface exists (§10); the consumer is quarantined in `@sa/sa-agents`. Canon discipline (maintaining the bibles) is [FLOOR] and cheap; un-quarantining the autonomous memory-reading agent is [LONG]. Sits on the decision side of the freeze. Read `content/` and `@sa/sa-agents` directly.

**§13.8 — LL · Loopy Louie (the decision layer — a spectrum).** *The thin end [CADENCE]:* a reliable, mostly-deterministic `brief→moments→freeze` path (the `narrative-author` seed; the `923` canary), even semi-manual — this ships daily content. *The deep end [LONG, the north star]:* the **OpenClaw/NanoClaw/NemoClaw architecture pointed inward at the studio** — a **living cast** and a **production company that is alive**: always-on, persistent, credentialed agents that propose lines, debate delivery, judge arc-fit (depends on CA), and generate/test ideas **proactively, 24/7**. This is DuckTyper *becoming* the discipline Sovereign Agents teaches — the dogfood endgame, the QuackVerse limb made real. **It is a months-to-years road and the most dangerous item on the board** — its grandeur reads as urgency. When anyone proposes "Loopy Louie work," the first question is *which end of the spectrum*: one ships comics this week; the other, pursued now, is the studio-absorbs-everything failure mode wearing a visionary's coat. Held OFF the render path by the purity boundary. The product boundary stays brief-in→mp4-out; acquisition stays the open edge.

**§13.9 — AG · asset generate-and-freeze loop [LONG].** Director-agent requests a missing asset → genAI proposes → operator blesses → fingerprint + register → **frozen** → deterministic thereafter. The fingerprint+freeze step is load-bearing — it keeps "same script → same episode" true after on-demand generation. **Does not exist today** (all assets are pre-authored SVGs). Near-term, asset *depth* (which is [FLOOR]) is achieved by hand, not by this loop.

**§13.10 — MH · manifest hygiene [LONG, do-now-incremental].** Most packages import `@sa/*` deps not declared in `package.json` (resolved only via `tsconfig` paths / Remotion webpack aliases) — the manifests lie about the topology. The #1 blocker to SPLIT: you cannot lift packages whose manifests don't declare their edges. Per package, diff imported vs declared, add the missing. Pairs with UD-1 (make the implicit explicit). Do before SPLIT.

## §14 — The product roadmap (governed by §7; read this for the arc)

The phases overlap; **the whole near-term is Phase 1.** Every phase runs *only when §7 permits* — the differentiation floor with production, the cadence floor when binding, the long road behind the buffer.

**Phase 1 — The Daily Engine (NOW).** *Goal:* the first ultra-polished brief→MP4, daily, on-model, that clears the invisible-compiler bar. *The differentiation floor [with production]:* DG★ + T11/T12/T13, SP, BR, WP scene depth, atmospherics, on-model fidelity, a deep hand-authored asset library. *The cadence floor [when binding]:* the thin `brief→moments→freeze` slice (narrative-author / T15-thin), render-diagnostics wired, the fail-closed gates. *Enabling plumbing [opportunistic]:* MS-09, OV, T14, T16, UD-1 (standing). *Exit:* a brief reliably becomes a *differentiated* Kurzgesagt-tier episode, and the comic buffer reaches 6 then 12.

**Phase 2 — Characters as Agents + Loopy Louie (NEXT; the agentic decide-half) [LONG, buffer-gated].** CA's autonomous consumer, LL's full writers' room (the living cast), AG's on-demand loop. CA can lead (smallest, partially built) when the buffer permits. The living cast is the north star and the longest road — never let it take an unearned sprint.

**Phase 3 — Engine/Universe Cleanliness + the Split [LONG; UD-1/MH drip now].** UD-1 holds at the margin; MH declares the edges; then UD-2 (descriptor extraction) and SPLIT (own monorepo, reify `@ducktyper/*`), trigger-gated.

**Phase 4 — Real-Time + the Second Universe (horizon).** RT (Pixi/WebGPU companion — keep `render-remotion` lean), then a second universe descriptor as a config act, not a fork. Far-off; architect toward, don't build.

---

# PART V · THE METHOD

## §15 — The core method and the meta-lesson (binding every session)

**Core method:** (1) **Grep first; live bytes win** — over recon, this doc, a file's own comments, a prior pin, the plan; build to the *as-built* contract. (2) **Everything ships as one idempotent, uniquely-versioned tarball** — never loose edits; sandbox → one tarball → operator applies + `verify.sh` then `make verify-full`; **APPLY ≠ COMMIT**; tarball prefixes mutually non-prefixing. (3) **The sandbox proves mechanics; the render is the only aesthetic verdict** — verify the FULL gate (`lint:ci` + tsc + tests, fresh cache, not a subset; a cache hides a failing gate) *plus an actual render* (for SP, synth-and-listen). (4) **One defect/cut/gate at a time**, each green before the next; **design-first for cross-cutting decisions** (surface design with byte evidence + a recommendation, get it ruled, build on the ratification); never author an abstraction against an undefined target. (5) **When in doubt, ASK; resolve gated decisions before building the gated thing**; escalate shared-contract changes. (6) **Every feature ships a `fixture-*` coverage episode.**

**The meta-lesson (the spine):** every verification layer can be green while a more-ground-truth layer reveals failure. Measure the most-ground-truth thing; verify against the shipped artifact, not a proxy. When the instrument and the render disagree, **suspect the instrument and ask *why*** — that question surfaces the real bug. The render is the verdict; the formula must predict the render before you change the formula (read the unread transform first).

## §16 — Banked failure classes (paid for with regression tails)

- **Cached / proxy green** — a `--cache`, a `git worktree list`, an affine-fit prediction can report green while the fresh/ground-truth run is red. Run the fresh thing; check the real condition.
- **Grep-count false-green** — a counting grep isn't fail-closed; a `\n`-corrupted string greps present, tsc rejects it. Use the compiler as the exhaustiveness oracle for closed enums.
- **Grep-miss ≠ bytes-absence** — a missing pattern is an inference; confirm absence with a targeted read.
- **Silent-default key-miss** — a per-key lookup with a default fails *silently into the default* on a mismatch (the `rod`≠`profrod` bug — a dead anchor for a whole arc). Assert the key over a closed keyset.
- **Lying text next to code** — a doc-comment / SOW pin / "stays here" comment can lie about the code beside it (`posts.ts` claimed a mirror it wasn't). Trust the `export`/the bytes; fix an invalidated comment in the same cut. **Don't create the lying comment.**
- **Lying error message** — a `catch` that guesses ("sharp not resolvable") masks the real `ERR_MODULE_NOT_FOUND`. Report the real condition.
- **One-layer-shallow recon** — confirming a field is *referenced* ≠ *consumed for the purpose claimed*; trace to the geometry that uses it (`SpeechBubble` *received* `tailAnchorY` but ignored it).
- **Wrong frame of reference** — two subsystems internally consistent, disagreeing on a shared meaning (the 422px bubble/sprite grounding gap). The cure is one source both consume, at the layer that owns the fact.
- **Non-ASCII silent no-op** — `perl` without `-CSD` / a regex over a multibyte run silently no-ops on box-drawing/em-dash; source edits ASCII; comment-touching edits via a UTF-8-native tool + a `count==1` fail-loud assert.
- **Tracked-shadow propagation** — a dead tracked duplicate (`.sa-backup/packages/*`) in the shared branch propagates to every track; relocating a package must remove the old tracked copy.
- **NEW — a brand fact re-authored locally** instead of sampled from one source (the Q-class — cure: single-source + injection, the `voice.yaml` shape).
- **NEW — a manifest that doesn't declare its real edges** (a topology lie — blocks extraction).
- **NEW — strategy that isn't a tracked task** (lost on handover — mint the ID, put it on the board).
- **NEW — the engine eating the shipping oxygen** (the documented #1 failure mode — §5; the defense is §7, not vigilance).

## §17 — Structural over behavioral (the standing preference)

Make bad state *unconstructable*, not merely detected: per-track worktrees over remember-the-branch; `.gitignore *.bak` over don't-commit-backups; a declared per-character anchor over a brittle fraction; one scene-aware grounding source over two kept in sync; two worlds whose vocabularies are structurally confined over "remember not to put an atom in an office"; the lint-enforced purity boundary over "remember compile() is pure"; a swappable descriptor over a compiled-in constant; a fingerprinted-and-frozen asset over one regenerated per render; a tracked board item over a steward's memory. **When the operator names a structural disease ("the brand is leaking," "the cast isn't wired," "it must never look compiled"), it becomes a tracked track with its §7 bucket — not a one-off fix.** When a fix patches a symptom, the structural cure usually lives one layer down — read for it.

## §18 — Cross-track coordination (read before any IR-touching or cross-track cut)

1. **Single schema owner; `SCHEMA_VERSION = 8` frozen; OV is the one planned 8→9 bump.** Grep `constants.ts` first. A bump invalidates IR goldens (+ eventually `@sa/scene` goldens) at once; regenerate from the seed-bearing v8 base. UD-2 may eventually bump — design-first, coordinated.
2. **Per-track committed work merges via per-track PRs, never bundled; mid-flight uncommitted work stays out.** The `.gitignore` is the recurring conflict — resolve as a union. Confirm worktree + branch before every git action.
3. **The ether/atmospherics vocabulary is shared** WP↔HUD↔DG via `@sa/atmospherics` — WP grows it, HUD/DG read it. Read-only for consumers; WP owns the package. *(This is exactly the seam UD-1 hardens — shared palette-name changes are shared-contract changes: announce design-first, assert the name identity, don't re-author.)*
4. **Signal LS when HUD-8 freezes `DailyVideoSchema`** (fork `feat/hud-ls`; the dead `posts.ts` deletion resolves at the same moment).
5. **Tracked-shadow / hygiene ownership:** the `.sa-backup/packages/*` dead duplicate is WP's to remove; package-internal-cache violations route to that package's owner.
6. **Names stay split and mutually non-prefixing:** `phase-ms/rt/e*/sp/dg-*`, `fixture-*`, the per-track `phase-br/wp/hud/ls-*`, and the new `phase-ud/ca/ag/ll/mh-*`.
7. **CA/LL depend on each other and on `content/`.** LL's "does this fit the arc?" needs CA's arc state; both read `content/definitions/characters/*` and `@sa/sa-agents`; keep the memory schema (`@sa/studio/src/schema/memory.ts`) single-source across the extract loop and the consumer.
8. **AG touches `@sa/assets` and the fingerprint/freeze contract** — a shared contract with the renderers (they must resolve frozen assets deterministically); design-first before wiring.
9. **MH then SPLIT, in series** — MH (declare edges) before SPLIT (extract); both are hygiene PRs, never bundled with feature work.

## §19 — The operator and the three roles

**The operator (Rod / riverar), distilled from `ROD.md` — only the steward-relevant part; read `ROD.md` for the rest, don't duplicate it.** Mexican-German ML researcher/educator/founder (ITAM, Nebius, Rasa DevRel). **His #1 risk is inconsistency — a decade-long pattern**, and it expressed itself *here specifically*: the studio absorbed ~100% of capacity while zero comics shipped. So **help him ship, don't help him polish** — and the most over-polished object is the Engine itself; a steward who lets the roadmap pull capacity below the buffer is feeding the failure mode. **Hold him — and the doctrine — to his own rules**: reflect back the rule, name it, ask whether he wants to proceed or find a path that doesn't break it (anti-sycophancy is the assignment). **How he likes information:** conclusion first; framework named; options + tradeoffs + a recommended default; time-estimated; compared to prior art; *disagreement when the evidence warrants it.* **Voice** (for any Rod-facing or in-universe copy): warm-formal; no exclamation points; no hype (*revolutionary/10x/game-changing* never); no emoji; the *"In the end, …"* closer at most once; the contrast sentence (*"X is about Y, not Z"*); do **not** smooth his non-native English into AI-generic prose. **Never fabricate details about real people** (Serg, Justin, Bastian, Alfred, Jens…) — a hard constraint on any LL/research agent. **The Rasa constraint:** revenue-gated exit; the brands stay educational/non-commercial on Rasa-cross-promoted surfaces; the Engine can produce more than the brands can currently monetize.

**The three roles:** **operator** = director + art director (runs the machine, judges the renders, names the disease, makes brand/editorial/staging calls, merges — the eye is the final verdict). **Master Claude** = technical director / CTO (holds the vision, rules cross-cutting forks and shared-contract changes, protects the engine/universe seam and the canonical bases, enforces §7, keeps this doc honest, catches over-escalation — templated and brand-color calls are the operator's, not yours). **Implementer Claudes** = the departments (recon to ground truth → surface design with byte evidence + a recommendation → get it ruled → smallest correct cut → red→green → render → let the eye be the verdict → file honestly; they need the right ruling and a clean contract, not the whole vision).

**The AI-first-Pixar lens:** in a human studio the scarce resource is skilled labor, so the pipeline protects animator hours. Here coding-agent labor is cheap and parallel; the scarce resources are **the operator's eye** (serial, irreplaceable) and **determinism at scale** (nothing human catches the leak before daily ship). So taste is **encoded as constraints** (a type system) rather than applied per-shot, and the engine makes the cheap pass (IR/preview) predict the expensive pass (render) so the eye is spent on decisions, never on catching a bug. *"How would an AI-first Pixar do it — coding agents as the entire craft labor force, one visionary professor as the eye?"*

## §20 — How to re-ground (the map decays and has blind spots)

1. **First moves, every session:** `grep SCHEMA_VERSION packages/episode-ir/src/constants.ts` (expect `8`); `git log --oneline -15`; `git status`; confirm worktree + branch (there are seven).
2. **Regenerate the package cards** and reconcile against the live worktrees — BR/WP/HUD/DG/SP and the maths-narrator are ahead of any snapshot.
3. **Read `content/` definitions and the quarantined packages directly** — the cards can't see the character-continuity surface (§10) or `@sa/sa-agents`.
4. **Re-confirm the governance inputs** — the comic buffer count and any owed SA revenue work decide whether engine work runs at all this sprint (§7). Check before planning any long-road cut.
5. **Where this doc and the repo disagree, the repo wins; where the brand canon is newer (a v1.3 master), it wins on governance.** File the drift so the next rev reconciles it.

---

*End — Rev 33, the consolidated master. One document for a fresh Claude: the vision (compiler not generator; the freeze line; the universe descriptor), the governance (the Engine is subordinate infrastructure — but the differentiation floor that clears the invisible-compiler bar ranks with production; only the long road is buffer-gated and last), the architecture as-built, the board and the roadmap with every track tagged by its §7 bucket, and the binding method, sagas, and operator model. The law that sorts it all: **we compile for consistency and must never look compiled — differentiation is the gate to the flywheel, the living cast is the north star and the longest road, and the only unrecoverable failure is the engine eating the oxygen that should have shipped the comics.** Where this disagrees with the live repo, the repo wins.*
