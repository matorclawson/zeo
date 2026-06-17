# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev I)

**Status:** 🟢 As-built state unchanged from Rev H (LS-00→LS-08 shipped, committed, green; both acceptance pixels reviewed and PASSED; emphasis-seam fork RESOLVED; tree clean). **Rev I is an architecture & vision revision: it ships no cut, changes no code, and does not alter Rev H's green state.** Its job is to put on paper the north-star architecture and the migration doctrine that the long architecture dialogue (operator + Chad + architect) produced across mid-2026, so that other agents can work from a written reference instead of a chat history. Everything here is **destination and doctrine**, not a work order; §V states precisely what is licensed to build now (almost nothing) versus what is deferred and evidence-gated (almost everything).

**Supersedes:** Rev H. **Carries forward verbatim** everything not amended here (§A–§M, the cut ledger, the decisions, the lessons §E.1–§E.7). Rev I **amends** the governing doctrine (the freeze-line reframe, §0.4 below), and **adds** §N–§W (the architecture, the engine stack, the two-mode pattern, the authoring loop, editorial coalescence, the freeze-line-placement doctrine, asset/character decoupling, the correctness gate, and the migration doctrine + roadmap placement).

**Governing doctrine (amended — see §0.4):** *the model proposes source; humans freeze it; everything downstream is deterministic.* → generalized to: ***search proposes; the freeze line ratifies; lowering is deterministic.*** Plus, unchanged: convention over configuration, one best way, explicit > implicit; *reality wins — re-grep before trusting* (§E.4); *for downstream claims, re-render, don't just re-grep* (§E.7); rule-of-three / single-owner (§A.3).

**Why this revision exists (the one-paragraph version):** Phase LS was scoped as "an LLM labels intent; a human freezes; the compiler lowers deterministically." That is correct and shipped. But the dialogue that ran alongside the build revealed that this is one instance of a much larger and more durable architecture — a *studio pipeline* of deterministic engines with locks between them, fed by a *generate-critique-judge-ratify loop* whose loss signal is the engines' own diagnostics. None of that was written down; it lived in a chat. Rev I writes it down. It is forward-looking, it is gated hard against the project's own anti-speculative discipline, and it is the map the LS-10/LS-11 work and everything after should be built against — **migrated into, one evidence-gated cut at a time, never assembled in a big bang.**

---

## 0.4 (amended) — The governing doctrine, reframed: the freeze line is between *search* and *lowering*

The original doctrine — "the model proposes source; humans freeze it; everything downstream is deterministic" — placed the critical boundary between **author and compiler**. The dialogue produced a strictly better formulation that the rest of this document depends on:

> **The freeze line is not between author and compiler. It is between *search* and *lowering*.**

Two consequences, both load-bearing:

**There are two modes, not two parties.** *Search mode* is everything upstream of the freeze line: messy, iterative, non-deterministic, allowed to use models, optimizers, scoring, and retry. *Production (lowering) mode* is everything downstream: pure, deterministic, byte-reproducible, no models, no search, no loops. The same engine often has **both** modes (§P) — a "scene engine" can have a search face (try day-lab / night-lab / cluttered-lab, score, iterate) and a lowering face (frozen scene definition → Scene IR, pure). The original "humans freeze it" is preserved as the *mechanism by which a candidate crosses the freeze line* — but the thing on the search side need no longer be a single human typing. It can be a loop (§Q), with a human ratifying the consolidated result rather than authoring every line.

**The Pixar model, not (only) the LLVM model.** LLVM IRs are transient internal hand-offs nobody reviews. *This* pipeline's IR is the opposite: a candidate is **frozen** (the git commit is the freeze gate), human-reviewable, diffable, and `compile()` is pure over it. The better mental model is a film studio: departments (story, layout, animation, lighting) with **locks** between them. The important word is *lock*, not *schema*. A lock means: **upstream may be regenerated; downstream may never mutate upstream; once frozen, `compile()` is pure.** This is the spine of §O.

Everything that follows is this reframe, elaborated.

---

## N. The architecture north-star (what we are actually building)

Phase LS's executive summary (§0 of the master guide) already states the north-star for *one* axis: the author writes only the story; a deterministic compiler infers presentation. The dialogue generalized this from a single labeling+lowering seam into a **hierarchy of compilers**, each owning one decision class.

### N.1 — The collapse to avoid, named

Today the Moments DSL collapses concerns from many layers into one representation: a single beat can carry narrative intent (`beat: explain`, `emphasis: high`), blocking (`position: mid-right`), scene (`scene: lab`), camera (`camera: push-in`), and character state (`variant: pointing`) all at once. Each of those belongs to a *different system*. The danger the architecture defends against is the one every long-lived compiler project hits: **every stage slowly learns about everything**, presentation leaks upward into intent, and authors quietly become cinematographers. The emphasis-seam bug (Rev E→H) was the first visible symptom: "intent" (`emphasis`) and "staging" (`size`) turned out entangled through authored-wins, and nobody saw it until the IR contradicted the doc. If two concerns are that coupled on one field, the case for explicit boundaries is made.

### N.2 — The layered target (responsibilities, not packages)

The destination is a sequence of decision layers, each answering exactly one question. **This is a responsibility map, not a package plan** (see §O.3 and §V for why you do *not* go build these as eight packages):

| Layer | Question it answers | As-built today |
|---|---|---|
| LLMaLS | "What does the author mean?" | **Live** (the suggester, LS-05/06) |
| Narrative intent | "What is happening?" (beat, register, emphasis, cast) | **Live & frozen** (`@sa/intent`, Tier-1/2) |
| Scene | "What world are we in, and what's in it?" | **Partial** (`buildScene`/`composeScene` lowering exists in WP `@sa/core`; no *search* face) |
| Blocking | "Where do the actors stand?" | **Partial** (cinematographer-v0 `stagingDefault`; WP band makes it character-aware) |
| Camera | "How do we look at the stage?" | **Authored, not inferred** (no engine) |
| Character direction | "How should the actors perform?" (pose, prop, accessory) | **Hole** (`variant` is half-asset, half-intent) |
| Asset resolution | "Which concrete assets?" (sprite/clip files) | **Convention-only** (live-action sidecar is the first real instance) |
| Render | "How do pixels get drawn?" | **Live** (Remotion; RT dual-renderer; future Pixi/etc.) |

The author's job shrinks as the freeze line rises: today they (implicitly) author most of these; the north-star is they author the top one or two and the rest are *derived*.

### N.3 — What is genuinely already true

The project is roughly 60% of the way to this map, bottom-up, and it got there the right way — **forced by real consumers, not by a diagram**: `SceneSpec`/`composeScene` was extracted because *two* mount sites needed it (episode `EnvironmentDispatcher` + slides `PanelCore`). The WP band channel is the Blocking layer learning about characters so it can reject a placement. The live-action sidecar is the first real Asset Resolver. Each was a rule-of-three extraction, not speculative scaffolding. **Rev I documents the destination; it does not authorize abandoning that discipline to sprint toward it.**

---

## O. The engine stack and the lock model

### O.1 — The flow, with locks

```
  Story (brief, natural language)
        │   ┌──────────── SEARCH SIDE (loopy, non-deterministic, models OK) ──────────┐
        ▼
   LLMaLS  ──►  Narrative IR        "what is happening" (no pixels, no camera, no assets)
        │            │  ◄══ LOCK ══  (human/loop ratifies; frozen; diffable)
        │            ▼
        │     ┌──────┼───────────────┬──────────────────┐
        │     ▼      ▼                ▼                  ▼
        │  Scene   Blocking        Camera         Character Direction
        │  engine  engine          engine         engine
        │     │      │                │                  │
        │     ▼      ▼                ▼                  ▼
        │  Scene IR  Layout IR     Camera IR      Character-state IR
        │     └──────┴───────┬────────┴──────────────────┘
        │                    ▼
        │             Composition  (visibility, overlap, safe-areas, captions, bubbles, props)
        │                    ▼
        │              Asset Resolver  (semantic state → concrete sprite/clip files)
        │                    ▼
        │               Render IR     (pixels, textures, coordinates)
        └─────────────────────────────────────────────────────────────────────────────────┘
                             │   ◄══ FREEZE LINE: everything below is PURE ══►
                             ▼
              Backends: Remotion · Pixi · WebGPU · Comics · Slides · …
```

### O.2 — The rules of the locks (the actual contract)

The locks, not the schemas, are the architecture. Four rules, each already visible somewhere in the codebase:

1. **A downstream stage may *reject* upstream; it may never *mutate* it.** If Camera detects a character overlap, it does not move the character 50px (that would make Camera own Blocking, and the abstraction collapses). It **rejects**, and Blocking regenerates. This is precisely how the WP band works — Blocking learned about characters so it could *reject* a prop placement, not so Camera could nudge a sprite. Encode this as doctrine: **reject-upstream, never-mutate-downstream-into-upstream.**
2. **Narrative IR contains no pixels; Render IR contains no story words.** If `explain`/`teacher`/`emphasis` appears in Render IR, or `x: 712`/`texture` appears in Narrative IR, a boundary has leaked. This is the §A.3 single-owner discipline applied to *concepts*: each concept has exactly one layer that may name it. (Contract-test candidate, §U.2 — walk the schema, fail the build if a coordinate appears in Narrative IR. Cheap, durable, the same family as the WP draw-neutrality invariant and the boundary lint that already forbids the compiler importing the LLM.)
3. **Once frozen, `compile()` is pure over the frozen artifact.** Unchanged from day one. The freeze line is where non-determinism stops, full stop.
4. **A backend engineer can build a new backend having never read a story script; the sticker pack can be swapped without touching a story.** These are the two acceptance tests for "the boundaries are real" (§T.3). Make them CI-able north stars.

### O.3 — The migration discipline (the most important section for not getting hurt)

The diagram in O.1 is the **destination**, and the single largest risk in this whole document is reading it as a build plan. It is not. The discipline, stated as hard rules:

- **Do not build eight packages.** Today there is essentially one frozen artifact (the Moments source) and one freeze line. That is the *correct current shape*. You split a department out only when **measured retry pain** (you keep regenerating the whole Moment for one bad prop) *and* a **determinism golden** for the new seam both justify it. This is rule-of-three applied to pipeline stages.
- **Let the failure distribution pick the next cut.** When the loop's reject edges cluster at one stage (e.g. props keep failing Blocking), *that* stage has earned its own lock — the same way two real consumers, not a diagram, earned `SceneSpec` its extraction. Until then: one artifact, one lock, whole-Moment regeneration.
- **Every lock split carries its own determinism cost.** One Moment + one freeze-round-trip golden is easy to keep byte-identical. N locked artifacts with cross-references is N goldens plus a coalescence golden, and every seam is a place an RNG draw count can drift (the WP draw-neutrality saga is the warning — a tiny character-aware tweak had to consume identical draws on both paths or the transcript golden failed). Price this per split; do not pay it speculatively.
- **Decision E is the gateway, and it is still deferred.** "Does intent survive into the IR?" (the SCHEMA-bumping question) is the formal gate between "one frozen Moment" and "multiple locked IRs." Phase LS deliberately does not answer it. The multi-IR destination is *downstream of Decision E being ruled YES*, which is downstream of a real forcing function. Naming the destination does not pre-rule Decision E.

---

## P. The two-mode engine pattern, and where optimizers are allowed

### P.1 — Every engine has (up to) two faces

The dialogue's sharpest single correction: the engines in O.1 are **not** purely deterministic transforms. Each potentially has two modes:

- **A search face** (authoring-time): e.g. a *Scene Search Engine* that tries day-lab / night-lab / cluttered-lab, scores them, iterates. Loopy. Allowed to use a model, a scorer, even a literal optimizer. Its job is to *find a good frozen definition*.
- **A lowering face** (compile-time): e.g. a *Scene Lowering Engine* that takes the frozen scene definition → Scene IR, deterministically. Pure.

The freeze line runs *between* the two faces of the same engine. WP-00b already did this without naming it: it seed-searched 676 nonce candidates per beat **offline** to find adversarial scenes — that was an optimizer over a deterministic engine, run at authoring time, frozen, completely legitimate. Generalize and name the pattern: **search face proposes a frozen definition; lowering face is pure over it.**

### P.2 — The optimizer-placement rule (this resolves the "optimizer" tension permanently)

The operator's instinct ("position can be algorithmically optimized") and the doctrine ("no optimizer/solver/learned model in `compile()`") are **both correct**, because they apply to different sides of the freeze line:

- **Authoring-time, search side: optimizers welcome.** The loop that takes "Mator fell from the sky and cried" and searches for a good fall (speed, arc, parachute-or-not) may sample, score, get rejected, retry, even hill-climb. This is the WP-00b move, generalized.
- **Compile-time, lowering side: pure lowering only, forever.** Once the loop commits the chosen Moment, lowering is the same every time. The *chosen-ness* was decided upstream and frozen.

So: **the optimizer runs in the loop, not in the compiler.** The thing the loop produces is a frozen input *to* a pure compiler — exactly the same split as today, with the human authoring chair optionally replaced by a loop (§Q).

### P.3 — "Derived," not "optimized," on the lowering side; constraints, not positions, on the authoring side

Two clarifications the dialogue pinned:

- The lowering of intent→staging is **derived** (a total, ordered, seeded function — flexbox is the right analogy: a deterministic *algorithm*, not a search), never **optimized** (search over an objective, the enemy of byte-identity). Keep the cinematographer "frozen guard-rules with a total priority order," never a constraint solver.
- The *authoring* surface may eventually evolve from positions to **constraints/roles** (`role: teacher`, `observes: profrod`, `prominence: high`) — the CSS-flexbox shape, where the author declares intent and a deterministic layout engine solves it. That is a future Tier-1/Tier-2 vocabulary expansion (sized by an LS-00-style test, owned by `@sa/intent`), **not** a license to put a solver in `compile()`. The solver, if any, lives in the search-side Blocking engine and freezes its output; the lowering reads the frozen result.

---

## Q. The authoring loop (the largest evolution of the current one-pass design)

### Q.1 — The gap, stated plainly

Today the suggester is **one-pass**: it emits a Moment once, blind to whether what it emitted compiles well. The engine's diagnostics (`E-LS-*`, the seven invariants, the IR itself) are a **dead-end report** handed to a human, not a **loss signal** fed back to the generator. The project *built a deterministic adversary and then gave its verdict to a human instead of to the model.* Closing that loop is the single highest-leverage evolution of Phase LS, and most of the parts already exist.

### Q.2 — The loop, end to end

```
brief
  └─► generate Moment (suggester)
        └─► compile → IR + diagnostics (the engine as DETERMINISTIC ADVERSARY)
              ├─ HARD REJECT (a diagnostic / a false invariant): mechanical, unambiguous
              │     └─► append diagnostics to context → re-generate  ──┐
              └─ SOFT CRITIQUE (judge, qualitative, needs the render)   │
                    └─► critique → re-generate  ───────────────────────┤
                                                                        ▼
                              converge (0 diagnostics AND judge-pass)  OR  surrender (N exhausted → ESCALATE to human with diagnostics)
                                                                        ▼
                       consolidated render + narrated diff-against-brief (EDITORIAL, §R)
                                                                        ▼
                                      human RATIFIES the cut  ──►  FREEZE (byte-reproducible source)
```

### Q.3 — The two return paths are different; do not conflate them

- **Hard reject** (a diagnostic, a false invariant, `speaker ∉ cast`, a reserved beat): mechanical, deterministic, unambiguous. The loop **must** drive these to zero; they are not judgment calls. **This path is buildable almost now** — it is mostly wiring the diagnostics the compiler already emits back into the next suggester call, bounded and fail-loud. It requires no judge and no render in the loop. It is the cheap, high-value first step.
- **Soft critique** (the judge: "Mator's fall reads floaty," "the lab feels empty"): qualitative, needs the render/stills, calibrated against a human rubric. This is the **second** step, gated on LS-10's human gold set (it is the same trust question as Decision D).

### Q.4 — Convergence-or-surrender, and determinism-of-the-result-not-the-path

- **Bounded iterations, fail-loud escalation.** The loop converges (clean + judge-pass) or surrenders after N tries and escalates to the human *with the diagnostics* — it never silently commits the least-bad attempt. Same fail-loud discipline as the installers.
- **The loop is non-deterministic; its committed output must not be.** The generate-critique-revise cycle thrashes freely, but the moment it converges the frozen Moment is byte-identical-replayable and the freeze-round-trip golden still holds. **Pin the result, not the path.** The iteration count / revision history belongs in **provenance** (alongside `suggesterVersion`), *not* in the frozen artifact — otherwise a loop that takes 3 tries Tuesday and 2 Wednesday breaks reproducibility through the back door.

### Q.5 — A loop is only as good as the diagnostics it gets — which is why the emphasis no-op had to become *loud*

The emphasis-seam lesson (Rev H §M.3) is also a loop lesson: the seam **no-opped silently**. A loop cannot correct a defect the engine does not report. So a standing implication of this section: **beats where intent is inert should WARN, not pass quietly.** The emphasis suppression (LS-08-fix-2) removes the dead label; the deeper fix the loop needs is that *any* "this label did nothing" condition emits a diagnostic the loop (or a human) can see. This is the generalization of "make the inert case loud" beyond emphasis.

---

## R. Editorial coalescence — the human-review surface

The dialogue's correction to "the human reviews the IR": **no human reads thousands of lines of IR.** The studios solve this with *editorial* — the director reviews the cut (the story reel, then the rendered sequence), not six department files. Two consequences for this system:

- **The human-facing artifact is the render + a narrated diff-against-brief, not the merged IR.** Concretely: the **brief**, the **midpoint stills / video**, and a **generated explanation** of what the engines decided ("Mator fell right-to-left, no parachute, 800ms; the lab got 4 racks; profrod is center-prominent on the emphasis beat"). That last item is *generated*, not read-from-IR-by-hand. The IR stays the machine substrate; the consolidation is human-legible.
- **The coalescence/report is itself a deliverable**, and it gets *more* important the more the pipeline fragments into locks (the more departments, the more you need editorial to reassemble them into one reviewable thing). It is also the perfect input to the next loop iteration: the human's "the fall should be slower" feeds back as a brief amendment and the loop reruns.

This is the practical answer to "how does the human stay out of the per-step weeds while still ratifying": they ratify the *cut*, at the stills/video level, with a narrated diff — exactly the acceptance bar already used for 920/923 (§M), generalized into a standing review surface.

---

## S. The freeze-line-placement doctrine, applied

Every field in the Moments DSL has a *freeze-line placement*: is it **frozen authored intent** (human/loop owns it) or **derived staging** (the deterministic layer owns it)? The recurring system-wide question is: **what does the deterministic layer guard, and what does the human freeze own?** Several recent decisions are instances of exactly this, and naming them as one doctrine makes future ones fall out.

- **`emphasis` → `size` (RESOLVED, Rev H).** Today the freeze line sits **low**: cinematographer-v0 pre-fills `size` into the frozen source, so `emphasis` (intent) tried to drive `size` (staging) and lost to authored-wins → dead label. Ruling: suppress emission now; after LS-10's eval earns trust, the suggester leaves `size` *unset* on emphasis beats and the existing single-owner seam lowers `high→lg`. **That fix is literally "move one field below the freeze line."** It is the smallest possible instance of the whole §N migration.
- **`position` (FUTURE — "cut two").** The cinematographer and the WP band already *compute* position; the open question is whether you stop *freezing* it in source and start *deriving* it from intent + the Blocking engine. Gated on Decision E and a forcing function. Do not pre-build.
- **`camera` (FUTURE — "cut three").** Today hand-authored in `visual.camera`; the least-inferred layer, probably the last to move below the line. No engine yet.
- **`hold` / pause beats (LS-09 instance).** The generator produces only speech; a silent hold is hand-typed by a human at the freeze step. **This is the freeze line working as designed, not a tool gap** — a pause is a pacing/directorial decision, and pacing correctly lives in the human's hands at the freeze step *until a deterministic pacing engine exists to earn that decision.* Record it as "design: holds are a freeze-step authoring act," never as "limitation: tool can't make pauses" (the latter invites someone to 'fix' the tool by letting the model make a pacing decision — the thing the architecture says it shouldn't, yet). The hold-duration determinism test survives; it just runs on a hand-authored fixture, pinned by a golden like any frozen artifact.
- **`register` guard (LS-09 instance).** Build the **adversary** (an automated closure test: any register outside the frozen 13 fails the build loudly), not the **witness** (one sample episode that exercises the path once). The adversary holds for all future generations and is the mechanism the loop (§Q) needs; the witness proves nothing about the next episode. Add a **liveness** check too if cheap (every one of the 13 is reachable) — a frozen-but-inert register is the same dead-label trap `emphasis` just was.

**The doctrine, stated once:** a field belongs *above* the freeze line (frozen intent) if a human/loop must decide it and no deterministic engine can yet earn it; it belongs *below* (derived) the moment a deterministic engine can produce it well enough, proven by evidence (eval / stills), and only then. Moving a field down is a real cut with a determinism golden, reversible if the stills say the derivation isn't good enough yet.

---

## T. Asset and character decoupling (the genuinely missing stage)

### T.1 — The gap

`variant: pointing` is already half-intent, half-asset, and the project would **fail the "replace every SVG tomorrow" test** today, because variant names are asset-ish. The missing layer is a **Character Director** (intent → pose/prop/accessory, semantic) feeding an **Asset Resolver** (semantic state → concrete file). The live-action work is the first real instance of the Resolver: the sidecar separates "which take" (the `variant`, semantic) from the concrete `.mp4` (resolved by convention, never named in the brief). **Generalize that pattern; do not build a Character Director inference engine yet.**

### T.2 — What to do now vs. never-yet

- **Now (cheap, real):** name the Asset Resolver as a single boundary (`(character, variant/pose, world) → asset path`) — it half-exists by convention; name it and add the leak test (no `.svg`/`.mp4` path appears above it). Glossary already pins `recording` = asset, `video-human` = species (Rev G); keep that discipline as the Resolver grows.
- **Not yet (speculative generality):** do **not** build semantic pose/prop *inference* ("magical example → wand") until a second sticker pack or a real world-modifier feature forces it. Same call as killing the `extensions:` slot's speculative use. Leave a breadcrumb at the Resolver: "pose/prop semantics sit above here when a second pack arrives."
- **Watch:** do not recreate the emphasis-seam inert-label trap with `videoShape` — if it becomes a cinematographer-pre-filled field with any authored-wins seam, the same silent no-op can occur. (And per Rev G §L.1, `videoShape` defaults are evidence-gated — un-tunable until a video-human renders on v8.)

### T.3 — The two acceptance tests for "the boundaries are real"

Adopt verbatim as CI-able north stars (they are the O.2-rule-4 restatement): **(1)** a backend engineer ships a new renderer having never read a story script; **(2)** the entire sticker pack swaps without touching a story. The day both pass, the freeze line is high and the boundaries are real.

---

## U. The correctness gate (load-bearing once LLMaLS feeds technical/educational content)

### U.1 — Why this is not optional here

LLMaLS's first real downstream consumer is technical/educational explainer content (the Prof Rod program — see cross-doc note §W). Educational math/CS has a **ground truth**. A loop that nails the staging but botches an eigendecomposition explanation produces confident, polished, *incorrect* teaching — the highest-harm failure mode, and one a purely aesthetic judge will pass. So the judge in §Q is **two gates, not one**: an aesthetic/quality gate *and* a **correctness gate**, and the correctness gate is the one that matters most for this consumer.

### U.2 — Shape

- The correctness gate should be as **checkable** as possible (symbolic math verification, worked-example validation, link/fact checks), not a second vibe-judge. Where it must be a model judge, it is **calibrated against a human-frozen rubric**, never an LLM-authored answer key — the same constraint as Decision D / the LS-10 gold set. Two LLMs agreeing each other into confident nonsense, laundered through a deterministic pipeline into something that *looks* rigorous, is the failure mode to design against.
- Human ratification (§R) **must include a subject-matter check** before anything ships in the technical-content path. The cadence-vs-correctness tension (daily volume vs. rigor) is real and is resolved by the gate, not by hoping. For this consumer, **the correctness gate is the product**, not a safety nicety.
- The contract/leak tests from §O.2-rule-2 ("Narrative IR has no coordinates; Render IR has no story words") are the cheapest member of this family and the one to adopt first — same kind as the existing boundary lint and the WP draw-neutrality invariant.

---

## V. Migration doctrine and roadmap placement (what is licensed now)

### V.1 — The hard line on building

**Almost nothing in §N–§U is licensed to build now.** Rev I is a map. The project's discipline — rule-of-three, evidence-gated, re-render-don't-just-re-grep, the studio-must-not-substitute-for-shipping rule (§W) — applies to this vision *more* strictly than to ordinary cuts, because the vision is exactly the kind of grand architecture that seduces a team into a big-bang rewrite. The anti-patterns to refuse, explicitly:

- ✗ The eight-package rewrite. ✗ A solver in `compile()`. ✗ Freezing six IRs. ✗ A Character Director or Camera-inference engine before a forcing feature. ✗ Splitting a department before its reject edges actually cluster there. ✗ Building the loop's judge/render stage before LS-10's gold set exists.

### V.2 — What *is* licensed now (small, real, evidence-backed)

- The **leak/contract tests** (§O.2-rule-2, §U.2): "Narrative intent contains no coordinates," "Render IR contains no story words." Cheapest, most durable, same family as existing lints. **Buildable now.**
- Naming the **Asset Resolver boundary** + its leak test (§T.2). The boundary half-exists; naming it costs little. **Buildable now (inside the live-action cut).**
- The **register adversary** (§S, LS-09): closure test + optional liveness. **Buildable now (LS-09).**
- The **emphasis suppression + 923 re-pin** (LS-08-fix-2, already ruled). **Buildable now.**
- Making **inert-intent cases loud** (§Q.5): the generalization of the emphasis WARN. **Small, buildable, high-leverage for the future loop.**

### V.3 — What is deferred, and on what

| Vision piece | Maps to | Gated on |
|---|---|---|
| Hard-reject loop (§Q.3) | post-LS-11 evolution of the suggester | LS-09/LS-10 stable; a decision to make the suggester multi-pass |
| Judge + stills loop (§Q.3) | post-LS-10 | the **human gold set** (Decision D / LS-10) |
| Editorial coalescence report (§R) | a new deliverable | a real second reviewer / a content cadence that needs it |
| `position` below the freeze line (§S) | "cut two" | **Decision E** + a forcing function |
| `camera` engine (§S) | "cut three" | a forcing function; likely last |
| Multi-IR / department locks (§O) | post-Decision-E | retry-pain clustering at a stage + a determinism golden per split |
| Character Director inference (§T) | future | a second sticker pack or a world-modifier feature |
| Constraint/role authoring (§P.3) | `@sa/intent` vocab expansion | an LS-00-style measurement; owner sign-off |
| Correctness gate (§U) | with the judge loop | LS-10; the technical-content consumer going live |

### V.4 — The roadmap, amended (additions only; LS-00→LS-08 unchanged, Rev H rows carried)

| Track | Cut | Contents | Blocked on |
|---|---|---|---|
| LS | **LS-08-fix-2** | Suppress `emphasis` emission + re-pin 923 golden (Decision 1). | — (fold into LS-09) |
| LS | **LS-09** | `922` register-enum **as a closure adversary (§S)** + hold-pad coverage on a hand-authored fixture (§S) + **make inert-intent cases loud (§Q.5)** + the **Narrative-IR-has-no-coordinates leak test (§O.2/§U.2)**. | — (tree clean) |
| LS | **LS-10** | Eval harness vs human gold set; **the gate that flips the emphasis seam on AND calibrates the §Q judge / §U correctness gate.** | Human gold set |
| LS | **LS-11** | Polished C2 CLI + editor Tab-accept. | LS-10 |
| **LV** | **LV-1 (post-LS-11)** | **Hard-reject loop (§Q.3):** wire compiler diagnostics back into the next suggester pass; bounded, fail-loud; iteration count → provenance, not frozen source (§Q.4). No judge, no render in-loop. | LS-11; explicit go-ahead |
| **LV** | **LV-2** | **Judge + stills loop + editorial coalescence report (§Q/§R/§U).** | LS-10 gold set; LV-1 |
| **LV** | **LV-3+** | Freeze-line migrations (`position`, then `camera`) and any department-lock split — **each its own evidence-gated cut with a determinism golden; only when reject-pain clusters there.** | **Decision E** + forcing functions |
| LS·LA | **LA-0 / LA-1 / LA-2** | (unchanged, Rev G/H) — render a video-human on v8 first (§E.7); the sidecar **is** the first Asset Resolver (§T.1). | per Rev H |
| hygiene | **§K.1** | cc-directory-correction (§J.2). | other-episode frontmatter recon |

(The **LV — "LLMaLS Vision"** track is the home for §N–§U migrations. It exists so these are *tracked* and *named*, not so they are *started*. Nothing on LV begins without an explicit go-ahead and the gate in V.3 met.)

---

## W. Cross-document coherence (so other agents see the whole system)

This vision is not LS-only; it is the spine of the whole studio and shows up in sibling SOWs. Pointers, so an agent picking up any one phase sees the shared architecture:

- **Phase MS (Materializer Split).** The functional-core / imperative-shell discipline LLMaLS borrows (effectful TTS/ASR quarantined; measured values fed to the pure compiler) is the same shape as "LLM is the imperative shell of authoring; frozen `.md` is the seam; `compile()` stays pure." MS is the as-built proof that the pattern holds.
- **Phase WP (World Props / Scene System).** The Scene engine's lowering face (`buildScene`/`composeScene` in `@sa/core`), the Blocking engine's character-awareness (the WP band channel, computed in `EnvironmentDispatcher`, the `characterBandAt` helper), and the **draw-neutrality invariant** (the canonical example of "a lock split costs a determinism golden"). WP is where §O/§P are most real today. The `position`-below-the-freeze-line future (§S) runs through WP's Blocking engine.
- **Phase FX (Bubble placement / flip-print).** `placeBubble` and the tail/seam work are the Composition layer (§O.1) made concrete; the `@sa/core.Rect` canonicalization (FX A1) is the same single-owner discipline as `@sa/intent`. FX's "ship no geometry without a render" lesson is §E.7 in another phase.
- **The Engine (studio governance) and the Prof Rod program.** "The studio is shared deterministic infrastructure — *model proposes; humans freeze; everything downstream deterministic* — serving all brands; it is infrastructure, not a fourth brand; **it must never substitute for shipping.**" That is this doctrine at the program level, and it is the binding constraint on how much of §N–§U gets built when: the vision is the moat's long-term shape, but **the moat never eats the oxygen** — comics/episodes ship first; engine work is gated behind the buffer rule. An agent tempted to build the §O stack should read that constraint as the answer to "should I build this now": almost always, no — ship the next episode, and let a real forcing function pull the next lock into existence.

---

*Rev I changes no code and ships no cut. It is the architecture dialogue, written down: the freeze line is between search and lowering; engines are deterministic adversaries with locks between them; the authoring loop's loss signal is the engines' own diagnostics; the human ratifies a coalesced cut, not raw IR; optimizers live in search, never in `compile()`; and every field has a freeze-line placement that moves down only when a deterministic engine earns it, proven by evidence. None of it licenses a big-bang — the whole point of writing it down is that the destination is now legible enough to migrate toward **one evidence-gated cut at a time**, which is the only way a working pipeline survives the trip. The discipline that got the project here — rule-of-three, re-render-don't-just-re-grep, the moat never eats the oxygen — is the same discipline that governs the road to here. Build the leak tests and the register adversary now; name the Asset Resolver; make the inert cases loud; and let the next lock announce itself by failing, the way every real boundary in this codebase already has.*
