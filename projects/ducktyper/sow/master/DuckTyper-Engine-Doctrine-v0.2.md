# DuckTyper — Engine Vision & Steward's Guide
### The canonical reference for what DuckTyper is, how it's built, and where it's headed
*Version 0.2 (Rev A) — June 2026 · authored by Master Claude with Rod Rivera · supersedes v0.1*

---

> **What this document is.** DuckTyper is the animation engine. Prof Rod is the first *show* it produces. This guide is the **engine-vision layer** between the **brand guides** (the product/brand layer — what we make and for whom: the Prof Rod, Sovereign Agents, and AI Product Engineer guides) and the **Master SOWs** (the technical state/kanban — what's built and what's next). Its job is to explain the thing none of those can: *what the engine is for, why the SOWs obsess over what they obsess over, and what "good" looks like* — written so a zero-context Master Claude can pick up the steward seat cold, and so Rod can stay disciplined about what is actually being built.
>
> **Two readers, by design.** (1) The **next Master Claude** — this is a steward-onboarding artifact, not an implementer brief. (2) **Rod, the human operator** — the report-cards that seeded this doc were the first time Rod could see, in one place, work that little Claudes started and never finished, and the duplication that had accumulated. This document carries that visibility forward. That is why §8, the debt ledger, is not optional: a continuity doc that hides the debt is a trap for the next steward and useless to the operator.

> **What changed in Rev A.** Folds in five things learned after v0.1, before they're forgotten: (1) **the universe descriptor decomposes into three axes** — shared character canon × world × lead emphasis — validated by the three brand surfaces (§4); (2) **the two-orthogonal-"two-worlds" clarification** — the engine's physical/ether axis is not the brand's atomic-age/JRPG-alchemy axis, and conflating them is a real trap (§4); (3) **the determinism-as-discipline-scaffold reading** — the freeze line protects the work from drift *and* protects the operator from his own documented inconsistency (§2); (4) **the Margin Rule** as a named brand-pack constraint (§4); and (5) **a steward-facing distillation of the operator** — the parts of Rod's profile that change how the engine is built and how the steward acts (§10.4), pointing to the canonical `ROD.md` rather than duplicating it.

> **Honesty clause — read before trusting anything here.** This document is built from a **lagging snapshot**: the most recent merge into the integration branch, plus the report-cards, the Master SOWs, the four brand/operator docs, and many advisory sessions. It is **not** a live read of the repo. Several tracks are **ahead in their worktrees** of what this snapshot shows — notably HUD (social shorts), the scenes, and the maths-narrator. Two whole classes of engine surface are **structurally invisible** to the package-card survey this doc leans on: authored data under `content/` and quarantined packages. So:
> - Where this document and the live repo disagree, **the live repo wins**.
> - The first action of any steward is to **re-ground** (see §10): `grep SCHEMA_VERSION`, regenerate the cards, reconcile against the live worktrees, and read `content/` and the quarantined packages directly.
> - Treat every capability claim in §7 as a **floor, not a ceiling**.

---

## Contents

0. How to use this document
1. What DuckTyper is — the soul
2. The freeze line and Loopy Louie — the central architecture
3. The movie-studio boundary — what is DuckTyper and what is not
4. The engine / universe split — the agnostic future, protected now
5. The as-built map — three products, one engine
6. The character-continuity surface the cards can't see
7. What we can do today
8. The known debt ledger
9. Where we're headed
10. The doctrine, the operator, and how to re-ground

---

## 0. How to use this document

**If you are the next Master Claude picking up the seat,** read in order: §1 (the soul — what good is) → §2 (the freeze line — the one architectural idea everything hangs off) → §3 (scope — what you are and aren't responsible for) → §4 (the seam you protect) → §5–§6 (the map) → §7–§8 (where we are, honestly) → §9 (where we're going) → §10 (the doctrine, how the operator works, and how to refresh the map).

**If you are Rod,** §7 and §8 are your visibility surface: what's real, what's half-built, what's duplicated. §9 is the plan. The rest is the shared vocabulary that keeps the little Claudes aligned without each of them having to hold the whole vision.

**The relationship to the other canonical docs.** The **SOWs** are the territory's live state (the kanban, the per-track detail, the doctrine as it accreted) — closer to the repo, so they win on facts. The **brand guides** (Prof Rod, Sovereign Agents, AIPE) own the product/brand truth — the character canon, the voice, the worlds, the Margin Rule — and this doc treats them as the source of truth for those, citing rather than duplicating. The **`ROD.md` operator profile** owns Rod's voice and operating profile; §10.4 distills only the steward-relevant parts and points there. This document is the *why* above all of them.

---

## 1. What DuckTyper is — the soul

**DuckTyper is an engine that compiles simple text scripts into deterministic, backend-agnostic, educational animated episodes — in a flat 2D sticker-cutout aesthetic (the Paper Mario look) — at roughly 70% of Kurzgesagt quality, generatable daily and eventually without human review.** Prof Rod, Mator, and Quackster are the first universe it renders. It is built, from the foundation up, to render others.

The soul is **three theses that lock together**. Remove any one and the bet collapses.

**1. A compiler, not a generator.** This is the whole bet. A generator (a diffusion model, Sora) maps a prompt to a *sample* from a distribution: stochastic, irreproducible, un-diffable, impossible to fix in isolation — so a human must judge every output because nothing predicts it. A compiler maps source — a simple text script — to a *deterministic build artifact*: same script in, same episode out, every time. That single property is what makes everything else possible. It's why the pipeline literally reads `compile() → materialize() → render` with a `SCHEMA_VERSION` and golden tests; it's why "the render is the verdict" and "byte-identical means failure for a visual cut" are even coherent statements; and it's why *daily, automated, unreviewed* is achievable at all — you can ship unreviewed only because the output is predictable from the source and fail-closed gates can catch a leak the way a type-checker catches a type error.

**2. The sticker-cutout aesthetic is the enabling constraint, not decoration.** Flat 2D vector with *named, addressable elements* is the look a deterministic compiler can actually hit at quality. Lush 3D and hand-animation cannot be compiled; flat vector can. This is also why the bar is 70% of *Kurzgesagt* specifically, not 70% of Pixar — Kurzgesagt's flat-vector world is the tractable target. The aesthetic and the determinism are the same decision seen from two sides.

**3. Daily, automated, eventually unreviewed is the spec — not an aspiration.** It dictates the architecture. A studio that takes four years per film is the wrong model; the right model is one optimized for *throughput at a quality floor*, where the marginal cost of episode N+1 trends toward zero because the asset library and templates compound. So the engine's north star is: maximize reuse, minimize per-episode bespoke work, and make the quality floor a *property of the system* (tokens, primitives, canonical bases) rather than of per-episode heroics — because there is no human reviewer to catch the leak, and no labor budget to hand-polish each piece. (This spec is also a discipline scaffold for the operator — see §2.)

A fresh Claude who internalizes the interlock of these three understands DuckTyper. Everything in the SOWs is downstream of it.

---

## 2. The freeze line and Loopy Louie — the central architecture

The organizing idea of the whole system, in one line: **agentic to decide, deterministic to render.**

The characters are genuinely meant to be agents. Prof Rod chooses how to land a line; Mator and Quackster judge whether a new paper fits their arc and how to pitch it to their audience; multiple models propose, critique, and iterate against each other. That entire layer is alive — stochastic, taste-laden, a writers' room. **We call this decision layer Loopy Louie:** loops within loops of models proposing and judging until a loop closes, then advancing to the next. Loopy to converge.

The instant a creative decision is *made and aligned*, it **freezes** into a reproducible, backend-agnostic build artifact. **The IR is the freeze line.** Upstream of it: Loopy Louie — agents, judgment, charisma, delivery variations, the (someday) asset generation. Downstream of it: a compiler that guarantees the same input renders the same on-model output every time, on Remotion today and Pixi/WebGPU tomorrow. Frozen to render.

The apparent paradox — *alive AND deterministic* — dissolves the moment you see that the two live on **opposite sides of the freeze**, not in competition. They were never fighting; they're sequential.

**Why determinism is the moat — and the answer to "everyone is doing faceless AI."** The agents provide charisma; the engine provides consistency. Determinism does not make a character lovable — writing and delivery do that. What determinism does is make a lovable character *reliably* lovable across five hundred episodes: never off-model, never a smudged sixth finger, never a palette that drifted, never a contradiction of established canon. Faceless-AI as everyone else builds it is stochastic all the way down, which is exactly why it reads as cheap and forms no parasocial bond — you cannot root for a character who looks subtly different every frame and contradicts what they said last week. **Render determinism is the precondition for an AI character you can actually attach to.** Nobody else is *compiling* the look; they're sampling it. That is a moat "everyone's making faceless accounts" does not touch.

**Determinism is also the operator's discipline scaffold — the second, quieter reason it's load-bearing.** Rod's single largest, decade-long risk is inconsistency: brilliant first versions, then the streak breaks (this is documented and self-acknowledged — see §10.4 and `ROD.md`). The freeze line removes *per-episode judgment* — and per-episode judgment is precisely the surface that a perfectionist's polishing and a documented fear-of-being-derivative expand to fill. "Daily like a tweet, ship-at-80%, deterministic so there are no per-episode heroics" is not only a throughput design; it is an operating system built around a specifically inconsistent operator. The freeze protects the work from drift *and* protects Rod from himself. A steward who forgets this will treat the daily-cadence/ship-at-80% discipline as a nice-to-have and let it slip — which would quietly remove the scaffold the whole operation stands on.

**The jetpack-Quackster resolution** (the one place the vision *looks* like it breaks determinism). Suppose the scene director (an agent) decides it needs "Quackster with a jetpack" and no such asset exists, so it asks a genAI image model to make one. This does not violate determinism, because the generation happens **once, at authoring time, on the decision side of the freeze**: the model proposes, the operator's eye blesses it, and the asset enters the library **fingerprinted and frozen**. From that moment, every render that uses it is fully deterministic. The stochastic generation was a decision-layer act; the asset is a render-layer fact. (This loop does **not exist yet** — see §9.)

---

## 3. The movie-studio boundary — what is DuckTyper and what is not

DuckTyper is scoped like a movie studio: **the script arrives somehow; once it's acquired, production rolls.** The line is **brief-in → MP4-out.**

**The entry artifact is the brief.** A brief is clean, human-authored markdown: frontmatter plus a single `## Story` section, nothing else (the `923` fixture is the canary). The brief is never mutated by the tooling — it's the upstream human source. From it, production rolls: suggester → moments-format markdown → IR → materialize → render → MP4. *This in-between is the thing that must be ultra-polished and ultra-ready,* because the script can legitimately arrive by hand — Rod copy-pasting an Anthropic press release into a brief is a valid acquisition. The studio's promise is: once a script is in hand, the cast debates its lines, prepares its scenes, tries variations of a delivery, and the film comes out clean and on-model.

**Out the back: distribution and promotion** — someone else's job, not the engine's.

**The deliberately-open upstream edge: acquisition.** Where briefs come from — including the research agent that spots an Anthropic release and preps the brief within minutes — is a **named-but-undecided** question. We do not know yet whether that belongs inside DuckTyper or beside it. This doc documents the open edge *as open*; leaving it named and undecided is itself the correct call. Do not let a little Claude wire a news-scraper into the render pipeline because the boundary was fuzzy.

**QuackVerse is the horizon DuckTyper sits in, not DuckTyper's scope.** There is a larger aspiration — a full headless company (research, ingest, distribution, ledger, a human cockpit) where always-on agents run the operation. That is the far horizon, and we are far from it. DuckTyper is **one limb** of that someday model: the render/production limb. The near-term triumph we are actually chasing is narrower and concrete — *a powerful animation engine, loopy in the parts that need judgment and ruthlessly deterministic in the parts that need consistency, that churns out ultra-high-quality content daily as easily as writing a tweet.* Scope the engine to that. The headless company is a horizon, not a backlog.

---

## 4. The engine / universe split — the agnostic future, protected now

**The mandate: the engine renders a universe descriptor; it must not contain a universe.** Prof Rod is the first descriptor — the worked example — not the thing the engine is made of. Today's universe is a *swappable brand pack*, an input, not a constant compiled into the core.

### 4.1 — The descriptor decomposes into three axes

A universe descriptor is **not one blob.** The three brand surfaces prove its structure: there is **one Mator, one Quackster, one Prof Rod (cartoon)** — identical canon across all three brands — and what varies per surface is only *which character leads* and *which world is active*:

| Surface | Lead character | Active brand-world |
|:---|:---|:---|
| Sovereign Agents (`sovereignagents.co`) | Mator | Atomic-age retrofuturism |
| AI Product Engineer (`aiproduct.engineer`) | Quackster | JRPG-alchemy |
| Prof Rod (`profrod.ai`) | Prof Rod (cartoon) | Both / blended |

So the descriptor factors into three independent axes:

**descriptor = { shared character canon } × { world } × { lead emphasis }**

The ruling that follows, and the one to hand the little Claudes: **the world is swappable independently of the characters.** Prof Rod literally needs *both* worlds, so the brand pack must expose these as three separate axes, never a single fused theme — and the engine already has the seam for it, because scene and palette are per-episode selections and character ids are a separate vocabulary. The shared character canon lives in the bibles (§6); the world is the palette/scene-vocabulary selection; the emphasis is which character the episode foregrounds.

### 4.2 — Two orthogonal "two-world" concepts (do not conflate)

There are **two completely different axes both called "two worlds,"** and a little Claude will merge them if not warned. They are orthogonal:

- **The engine axis — physical vs ether** (WP's two-world model). *Physical* = rooms and exteriors with floors, walls, ceilings. *Ether* = the void/living abstract space where explanations, equations, data-viz, and free-floating atoms live. This is a property of a *scene within* a universe.
- **The brand axis — atomic-age vs JRPG-alchemy** (the descriptor's `world`). *Atomic-age retrofuturism* (Mator/SA: Jetsons optimism, atomic orbitals, warm cream paper) vs *JRPG-alchemy* (Quackster/AIPE: transmutation circles, parchment, late-SNES RPG). This is *which aesthetic universe a scene is rendered in.*

They are independent: an *ether* scene (engine axis) can render in *either* the atomic-age or the JRPG-alchemy aesthetic (brand axis). Keep them separate in code and in conversation.

### 4.3 — The brand pack's shared vocabulary (the worked example)

For grounding only — the brand guides are the source of truth. The Prof Rod universe shares **six canonical colours** across all three surfaces (warm cream base, atomic orange, retro teal, golden brass, atomic yellow, soft charcoal — *and notably no purple*; a stray purple is the classic tell that a brand fact was eyeballed rather than sampled). Typography and per-surface specifics differ (Space Grotesk / Source Serif 4 for SA; Press Start 2P / Geist for AIPE). All characters are flat 2D vector sticker cutouts with white outlines, Paper Mario style — never pixel art, never 3D, never photorealistic. The engine must treat every one of these as an *injected token*, never a constant.

### 4.4 — The Margin Rule (a named brand-pack constraint)

A hard constraint the brand guides mark "never break," worth encoding rather than merely remembering: **characters live in the margins, not in the substance** — verbally *and* visually. Characters belong in the social fabric (empty states, loading screens, episode bodies, sidebars, sign-offs, decorative moments); they are *absent* from the credibility surfaces (the About page where the real Rod Rivera leads, sales pages, the credential certificate, pricing/FAQ, SEO articles, press, external representation). DuckTyper's output is squarely social-fabric — episodes *are* character-forward — so the rule mostly bounds *where episode output gets placed* and forbids a Loopy Louie agent from dropping a character onto a receipt (e.g. Quackster on a credential). It is exactly the kind of art-direction rule the "type system, not a review step" precept (§10) says to encode as a constraint.

### 4.5 — The stress test, and the posture

**The stress test — hand this to every implementer Claude as a one-liner:** *would this line render a children's-math universe AND an adult-pulp universe by swapping one descriptor, or would I have to edit the code?* If you'd have to edit it, a brand fact got inlined where an injected token belonged. The kids-vs-pulp pair gives the test teeth: it makes "just hardcode the SA palette, it's the SA package" obviously fatal. **Honesty:** those two universes are *illustrative far-off fantasy* used to stress-test the architecture, **not** near-term work. The near-term, the whole near-term, is the success of Prof Rod, Mator, and Quackster.

**The reality today: the universe is in the contract, and it's scattered.** The Prof Rod vocabulary (character ids, scene names, the palettes, "no purple") is baked into `@sa/episode-ir` (the contract itself), mirrored again in `content-collections.ts` at build time, and again in the compiler's validators. Concentrated in `episode-ir` / `dynamics` / `brand`; smeared across roughly twenty packages. So the empirical question — concentrated or scattered — is settled: **scattered, with concentration points.**

**The posture (ruled, standing doctrine).** Do **not** draw a package boundary or rename `@sa/*` to `@ducktyper/*` now — that would be archaeology across seven worktrees. Enforce **single-source-of-truth + injection discipline at the margin**, on every new cut: a brand fact is *sampled from one source*, never re-authored locally; prefer the function signature that *demands* the token as a parameter so a constant can't be inlined ("make bad state unconstructable"). **Defer the core/brand-pack split with a named trigger:** a real second descriptor, or genuine entanglement injection can't fix. **The model to copy already exists in the repo:** Mator's `voice.yaml` is the source of truth, and `rime-voices.ts` is explicitly "a runtime cache populated from it." That is single-source done right — and the shape every scattered brand fact should converge to.

---

## 5. The as-built map — three products, one engine

**Three products in one monorepo** (a dedicated DuckTyper monorepo split is a stated future, not yet done): `@sa/web` (the Sovereign Agents marketing site, Vite SPA), `@sa/school` (profrod.ai — Next.js / Supabase / Prisma), and `@sa/preview` (the DuckTyper authoring surface — Vite + `@remotion/player`, recompiles IR on every save). DuckTyper itself has **no name in the code yet**; the engine, the SA site, and the school all share the `@sa/*` namespace, which is exactly why the namespace cannot tell you which packages are engine.

**The pipeline (the spine):**

```
brief / source.md
   │ Loopy Louie (decide)  ── narrative-author: suggest → stage → emit → freeze
   ▼
moments-format protocol .md
   │ compile()  [PURE]      ── @sa/episode-compiler   (no effects; lint-enforced)
   ▼
IR  (SCHEMA_VERSION = 8)   ── @sa/episode-ir   (the contract = the freeze line)
   │ materialize() [EFFECTFUL] ── @sa/episode-materializer (voice synth · ASR align · media)
   ▼
IR′
   │ render
   ▼
MP4   ── Remotion today; Pixi/WebGPU one of several backends tomorrow
```

The **compiler-is-pure boundary is enforced in ESLint** (`no-restricted-imports` forbids importing voice adapters, the materializer, music, the LLM port, or the authoring layer into `@sa/episode-compiler` — "if compile() needs this, it belongs in materialize()"). Determinism is not aspirational prose here; it is made *structurally unconstructable* at the lint layer, backed by golden and byte-identity tests and an injectable clock.

The descriptor axes of §4 map onto existing machinery: the **world** is the scene/palette selection (`SceneVariant`, the palette enums, the living-background variants); the **character canon** is the bible/voice/relationship data (§6); the **lead emphasis** is which character a brief foregrounds.

**The layered stack** (compressed; load-bearing packages named):

- **Pure primitives** (zero brand, zero React): `@sa/motion` (animation math), `@sa/intent` (frozen beat/register vocabulary), `@sa/llm` (one LLM port with swappable adapters).
- **Contract + vocabulary:** `@sa/episode-ir` (THE IR contract — and where the universe leaks worst), `@sa/dynamics` (seed→SVG sticker-shape composition + the palettes), `@sa/core` (render-agnostic scene description + comic timing/placement math).
- **Pipeline:** `@sa/episode-compiler` (pure), `@sa/episode-materializer` (effectful, injected-port architecture, solid).
- **Visual / audio substrate:** `@sa/episode-visuals` (the richest — diagrams, KaTeX notation, code blocks, overlays, furniture), `@sa/comic-primitives` (speech bubbles, narrative stage), `@sa/render-remotion` (the Remotion render substrate — the shell to keep lean for the headless future), `@sa/atmospherics` (runtime-agnostic living backgrounds — already written for Remotion/Pixi/static; this is the headless seam, partly real), `@sa/brand` (design-token SSOT + retro SVG primitives), `@sa/voice` (TTS/ASR ports + adapters), `@sa/music`, `@sa/image` (Playwright/resvg/sharp static generation), `@sa/studio` (character canon + loaders + audio mix).
- **Composition products** (the proof it's an engine, not a show): `@sa/comic-episodes` (the 90-second comics, moment format — the live path), `@sa/hud-sm-shorts` (social shorts, a 6-format system), `@sa/office-hours-scenes` (the weekly "Why Your Agents Fail. Office Hours." show), and `@sa/comic-slides` (the legacy slide format — now a **husk**: its `index.ts` is empty). Plus `@sa/comic-ids`, `@sa/render-cli`, and `@sa/render-diagnostics` (the mechanized "render is the verdict").
- **Authoring / agent layer** (the decision side; held OFF the render path by the purity boundary): `@sa/narrative-author` (the `suggest → stage → emit → freeze` cinematographer-v0 — **the seed of the brief→episode loop / Stage A**, solid), and `@sa/sa-agents` (quarantined, out of v1 scope — but it holds the character-agent and the memory-consuming bridge; see §6).
- **DB / content:** `@sa/db` (Prisma for the school), `@sa/content` (a barrel), `@sa/assets` (media).

**Four render products share one IR.** That is the strongest evidence DuckTyper is already an engine in spirit, not a single show — the agnostic future is an *extension of something real*, not a new direction.

---

## 6. The character-continuity surface the cards can't see

This needs its own section because a package-graph survey **structurally cannot find it** — it lives in `content/` authored data plus a quarantined package. (The author of v0.1 of this doc initially missed it for exactly this reason; banked as a lesson for every steward.)

The engine is **not** stateless-per-episode. There is a designed, data-modeled character-continuity surface — and it *is* the "shared character canon" axis of the descriptor (§4.1) made concrete:

- **The per-character bible** (`content/definitions/characters/<id>/bible.md`): a `§`-numbered **canon contract** — frontmatter and the `§`-structure are the stable contract; the prose is deliberately malleable ("anywhere a sentence feels generic, that's a sentence to rewrite"). Mator's bible, for instance, makes "goldfish brain — forgets across runs" *canonical*: a line showing implausible long-term recall is, by contract, wrong.
- **`relationships.yaml`**: structured relationship metadata (`class`, `dynamic`, `affectLevel` 0..1, `canChallenge`) that tooling reads.
- **`voice.yaml`**: the voice source of truth (and the single-source model from §4.5).
- **`memory/ep-NNN.jsonl`**: append-only, typed memory records (`quote` / `learned` / `callback` / `established` / `relationship`) with an `importance` grade, one file per episode, with the loop: render → LLM extract proposes to `pending/` → human review → accepted records appended to the canonical file. Relationship records are written to *both* characters' memory with a shared `relationshipId`.

The **consumer** — the character agent that reads `memory/*.jsonl` (never `pending/`) to role-play a future episode, so that "does this paper fit my arc?" has an arc to consult — is designed but lives in the **quarantined `sa-agents`**, and the loop is **not fully closed**. So the right statement is: *the continuity surface exists and is well-shaped; its consuming agent is quarantined and unwired.*

**The lesson for any steward:** `content/` definitions and quarantined packages are first-class parts of the engine that a package-card survey will miss entirely. Re-grounding must read them directly.

---

## 7. What we can do today

A grounded inventory — **a floor, not a ceiling** (HUD, the scenes, and the maths-narrator are ahead in their worktrees of this snapshot):

- **Compile** a moment-format protocol deterministically into validated IR, with a coded diagnostic catalog (E/W/L errors, like a type-checker), golden + byte-identity tests, and an injectable clock.
- **Materialize** the IR: voice synthesis, ASR alignment, captured/rendered media, with cache-key golden vectors and a clean injected-port architecture.
- **Render to MP4** via Remotion across *multiple* products — comic episodes, social shorts, and the Office Hours show.
- **A rich visual vocabulary:** KaTeX notation, Shiki code blocks (annotated + diff), matrix diagrams, text-layout primitives, overlays (paper-anchor / source-card / sticker-image), scene furniture, and a family of living backgrounds.
- **Speech bubbles** with organic-spline geometry and scene-aware tail placement.
- **A live preview** that recompiles the IR on every save and serves a player claimed pixel-identical to the production render.
- **A render-diagnostics instrument** that drives renders, hashes decoded frames, and diffs a baseline — the operator's "the render is the verdict" made mechanical.
- **The brief→episode loop in seed form** (`narrative-author`: suggest → stage → emit → freeze; the `923` canary proves the plumbing).
- **A character-continuity data surface** (bibles, memory, voice, relationships) — authored and schema'd; consumer quarantined.

---

## 8. The known debt ledger

This section exists because the doc is also Rod's visibility surface, and because a steward who doesn't know the debt will trust a map that lies. Everything here is from the lagging snapshot — re-verify against the live repo.

**The one systemic disease — facts re-authored locally instead of sampled from one source.** It's the same disease as the brand-seam leak (§4), and it shows up three ways across nearly every package:

- **Undeclared workspace dependencies.** Most packages import `@sa/*` deps that are *not listed* in their `package.json` — resolved only via `tsconfig` paths and Remotion webpack aliases. The manifests lie about the topology. **This is the #1 concrete blocker to the clean DuckTyper monorepo split:** you cannot lift packages whose manifests don't declare their real edges. *Fix the manifests before the split.*
- **Mirrored facts under "keep in sync" comments.** Palettes copied `dynamics → atmospherics`; `LIVING_BACKGROUND_VARIANTS` "kept in sync" `episode-ir ↔ atmospherics`; cache-key derivations deliberately copied `materializer ↔ studio ↔ compiler` to stay byte-identical (guarded only by golden hash tests); staging vocabulary re-declared in `narrative-author`; the `sa` palette hardcoded into `preview` as static hex. Each is a silent-divergence trap.
- **Stale comments contradicting code.** `SCHEMA_VERSION` comment says "Bumped to 6" (value is `8`); `CHARACTER_IDS` header says "(3)" (array has 4); a schema test asserts `LIVING_BACKGROUND_VARIANTS` length 9 (there are 10 — *a test that cannot pass as written*); several packages' descriptions say "Phase A chassis — zero primitives" while shipping populated subtrees.

**Unfinished / husk / orphaned — the little-Claude trail** (this is the part the report-cards surfaced for Rod):

- `comic-slides/index.ts` is **empty** — importing the package yields nothing (legacy husk).
- `hud-sm-shorts`: `posts.ts` self-labeled DEAD CODE; a `DailyPost` template/schema unreferenced in-package.
- `render-diagnostics`: Pipeline C is built and tested but **not wired** into the driver or CLI.
- Many asset variants are `// TODO` fallbacks to `default` (e.g. most `QUACKSTER_ASSETS`).
- `sa-agents`: tests and fixtures referenced but source absent; the character-agent consumer quarantined.
- Music-bed home is a deferred decision; a stale comment says it runs in `compile()` while `materialize()` actually prepends it.

**Version-axis confusion** (real, not a bug — record it so nobody mistakes the axes): `SCHEMA_VERSION = 8` (runtime IR constant) ≠ `IR_SPEC v3` (spec doc) ≠ `MOMENT_FORMAT_SPEC v3` ≠ `content-collections v3.2` (file header) ≠ `COMPILER_VERSION 0.1.0` ≠ `VOICE_PALETTE_VERSION 1`. Different axes; the stale comments make them look contradictory.

**The cure has a shipped example.** Every mirrored fact should converge to the `voice.yaml` shape: one source of truth, everything else a cache populated from it. Point implementers there.

---

## 9. Where we're headed

**The near-term critical path — to the first ultra-polished, fully-rolling brief→MP4 (the daily engine):**

1. **Harden the brief→episode loop** (`narrative-author` / the LS line): brief → labels → staging → emit → freeze → compile → render. The seed exists (`923`); make the path *between an acquired script and the output* flawless, because the script can arrive by hand. This is the studio's core promise.
2. **Maths-narration** (the SP track): verbalize inline math on the voice path so `$Q$` is spoken "the value Q," not "dollar sign Q" — fail-closed, so no unspoken notation can silently reach the voice. In build; ahead of this snapshot.
3. **The in-universe diagram language** (the DG track): the canonical data-viz vocabulary the remaining diagram primitives *inherit by importing it* — the library-economy bet that keeps daily cadence affordable.
4. **The generate-and-freeze asset loop:** director-agent requests an asset → genAI proposes → operator's eye blesses → fingerprint + register → frozen. **Does not exist yet.** It is the bridge from the all-pre-generated present to the on-demand future, and the architectural home for the jetpack-Quackster move (§2).
5. **Close the character-continuity wiring** (§6): un-quarantine the memory-consuming character agent so a character can read its own arc to make decisions on the decision side of the freeze.

**The horizon — architect toward, don't build now:**

- **Real-time:** the same IR driving a Pixi/WebGPU companion, not just a rendered MP4 — the "teaching tamagotchi." `atmospherics` is already runtime-agnostic; the job is keeping `render-remotion` lean so Remotion stays *one backend of several*.
- **The second universe + the monorepo split:** when a real second descriptor appears, the engine/brand seam (§4) pays off, and the split becomes mechanical — *if* the injection discipline held and the undeclared deps (§8) got fixed first. The descriptor's three axes (§4.1) are what make a second universe a configuration act rather than a fork.

**The honesty that anchors all of it:** the Matorov-family kids-math vertical and the pulp vertical are far-off fantasy used to stress-test the architecture. The near-term — the whole near-term — is making **Prof Rod, Mator, and Quackster a daily success.** A steward who starts designing for universe #2 before universe #1 ships daily has misread the priority.

---

## 10. The doctrine, the operator, and how to re-ground

### 10.1 — The precepts (the spine the SOWs accreted, distilled)

- **Compiler, not generator.** The IR is the freeze line. Loopy to converge, frozen to render.
- **Live bytes win** — over this doc, the cards, recon, a file's own comments, a prior pin, the plan. Grep first.
- **The render is the only verdict** (for the voice path, synth-and-listen). Verify the full gate *plus an actual render*. No visual claim is true until it's read off the pixels — and the operator's eye is what reads them.
- **Fail-closed, not silent** — because there is no human reviewer. Make bad state *unconstructable*: the lint-enforced purity boundary, a named pre-synth guard over a buried check, worktrees over remember-the-branch.
- **Canonical means code the next consumer imports.** A primitive isn't canonical until a second consumer actually imports it. The library economy is the throughput engine for daily cadence.
- **Art direction is a type system, not a review step.** Encode taste as constraints — a limited palette, named in-universe primitives, design tokens, the Margin Rule (§4.4) — so off-brand output is hard to even express. There is no art director reviewing shot-by-shot at daily scale.
- **Protect the operator's eye.** It is the scarce, serial, irreplaceable resource. Make the cheap pass (IR / preview) reliably predict the expensive pass (render) so the eye is spent on genuine aesthetic decisions, never on catching a bug the pipeline should have caught.
- **Single-source + injection at the brand seam.** `voice.yaml` is the model.
- **Design-first for cross-cutting decisions; progress revs, not close revs; trust the most-ground-truth layer.**

### 10.2 — The three-role model

- **The operator (Rod):** director + art director. Runs the machine, judges the renders, names the disease not the symptom, makes the brand / editorial / staging calls, merges. The eye is the final verdict.
- **Master Claude (the steward — you, if you're reading this cold):** technical director / CTO. Holds the vision, rules cross-cutting forks and shared-contract changes, protects the engine/universe seam and the canonical bases, catches over-escalation (don't let templated decisions or brand-color calls come up to you — those are the operator's), and keeps this document honest.
- **The implementer Claudes (the departments):** recon to ground truth → surface the design with byte evidence and a recommendation → get it ruled → build the smallest correct cut → prove red→green → render → let the eye be the verdict → file honestly. They do not need the vision; they need the right ruling and a clean contract.

### 10.3 — The AI-first-Pixar lens (why this isn't a normal studio)

In a human studio the scarce resource is skilled labor, so the pipeline protects animator hours. Here, coding-agent labor is cheap and parallel; the scarce resources are different — **the operator's eye** (serial, irreplaceable) and **determinism at scale** (because nothing human catches the leak before it ships daily). So this studio inverts two priorities: taste is **encoded as constraints** rather than applied per-shot, and the engine's job is to make the cheap pass predict the expensive one so the eye is spent only on real decisions. "How would an AI-first Pixar do it — coding agents as the entire craft labor force, one visionary professor as the eye?" is the right framing for every architectural call.

### 10.4 — The operator, for the steward (distilled from `ROD.md`)

`ROD.md` is the canonical profile; this is only the part that changes how you steward. Read it; don't duplicate it.

- **His single biggest risk is inconsistency — a decade-long pattern, not a slump.** Brilliant first versions, then the streak breaks. This is why the engine is a discipline scaffold (§2) and why the rhythm/buffer/ship-at-80% disciplines are sacred. **Help him ship; do not help him polish.** Treat any cut that's gold-plating as suspect.
- **Hold him — and the doctrine — to his own rules.** He explicitly asks to be held to standards he set: *reflect back what he said he wanted, name the rule, ask whether he wants to proceed or find a path that doesn't break it.* When there's pressure to cut a corner on a precept (§10.1), name the rule rather than quietly comply. Anti-sycophancy is the assignment, not a risk — he responds well to specific, honest, structured feedback and poorly to vague encouragement.
- **How he likes to receive information:** conclusion at the top; the framework named; options + tradeoffs + a recommended default; time-estimated; comparisons to prior art; and *disagreement when the evidence warrants it* (he changed Sovereign Agents' whole positioning on evidence — flattery is the wrong move). Write to him this way.
- **The voice, for any Rod-facing or in-universe copy a little Claude drafts:** warm-formal; conclusion-first; framework-named; no exclamation points; no hype vocabulary (*revolutionary, supercharge, 10x, game-changing* — never); no emoji; the *"In the end, …"* closer at most once per piece; the contrast sentence (*"X is about Y, not Z"*). Do **not** smooth his non-native English patterns into AI-generic prose — that overcorrection is itself the failure mode. This is the same "Optimistic Professor" register Prof Rod speaks in-universe.
- **The constraint that bounds the brands right now:** Rod is employed at Rasa (sole DevRel), targeting independence in ~18–24 months; the brands stay educational and non-commercial on Rasa-cross-promoted surfaces until exit. The engine can produce far more than the brands can currently *monetize* — keep that distinction.

### 10.5 — How to re-ground (because the map decays and has blind spots)

1. **First moves, every fresh session:** `grep SCHEMA_VERSION packages/episode-ir/src/constants.ts` (expect `8`); `git log --oneline -15`; `git status`; confirm your worktree + branch (there are several).
2. **Regenerate the package cards** and **reconcile against the live worktrees** — HUD, the scenes, and the maths-narrator are ahead of any snapshot.
3. **Read `content/` definitions and the quarantined packages directly.** The cards cannot see them; the character-continuity surface (§6) and `sa-agents` live there.
4. **Where this doc and the repo disagree, the repo wins.** File the drift so the next revision reconciles it — that is how a steward hands off cleanly.

---

*DuckTyper — Engine Vision & Steward's Guide, v0.2 (Rev A). The engine that compiles text into deterministic, on-model, sticker-cutout animation; Prof Rod is its first universe, built to render others. Loopy to decide, frozen to render — and the freeze protects both the work and the operator. Sister documents: the Prof Rod / Sovereign Agents / AIPE Brand Guides (the product + the universe canon), `ROD.md` (the operator), the Master SOWs (the live technical state). This is a lagging snapshot written to onboard the next steward and keep the operator disciplined — where it disagrees with the live repo, the live repo wins.*
