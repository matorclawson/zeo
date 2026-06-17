# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev X)

**Status:** 🟢🎬 **The loop rendered end-to-end with a real model for the first time.** A real (non-fixture) brief on MAS-GPT went `brief → Nebius → labels → generateEpisode → sidecar → human review → freeze → compile → materialize → render`, and produced staged frames: Prof Rod and Quackster placed, bubbles drawn, backdrops composited. The product the whole phase exists to build — *a writer commits plain markdown narration and gets a rendered explainer back* — happened, in pixels, on real content. **And the working render taught us the thing the green gates never could: notation is mishandled at every consumer.** A real explainer's content *is* its notation (math, code), and the render exposed that inline KaTeX is (1) corruptible by the model, (2) shown raw on screen, and (3) read aloud as LaTeX source by the TTS ("money sign… backslash cdot"). The operator's diagnosis is the key reframe of this revision: **code and math are one problem — a fragile typed literal that must be *narrated, not read* — and the existing `code-narrator` already solves half of it.** Rev X reconciles the full arc and opens **§N — notation handling**, the foundational capability technical explainers require, for Master Claude's ruling.

**Supersedes:** Rev W. **Carries forward verbatim** the vision; the §Y design (LS-00→LS-11a as-built); the §Z sidecar ruling, boundary closure, §Z.11 throw, §Z.12 I/O-realness, §Z.13 loop closure, §Z.14 first real run; the live-action §L design. Rev X **records §Z.15** (F.1.a ratified by Master Claude); **extends §F.1** to the four-finding structural family with the unified suggester contract; **adds §M.4** (the 924 render verdict from the stills); and **opens §N** (notation handling — the new design needing a ruling).

**Governing doctrine (sharpened, ratified):** *search proposes **labels, not prose** — it annotates the writer's words, it never retypes them.* Rev X extends the same spine one step: the writer's words include *notation*, which the model must annotate (this beat carries a formula) without ever authoring, rendering, or reading it.

---

## §Z.15 (new) — F.1.a RATIFIED: the model labels the writer's text, never re-emits it

Master Claude ratified the F.1.a design call and framed it as the freeze-line architecture correcting a violation it should never have permitted. The KaTeX corruption (`$\text{MAS}$` → `$<TAB>ext{MAS}$`) happened because the model **re-emitted the writer's narration in its JSON** and single-escaped the backslash, so the JSON parse read `\t` as a tab — upstream of every guard. The ruling: **the model's job is to label intent, never to author the text; the text is the writer's, carried verbatim from the brief.** This makes prose-corruption *unconstructable* (the model can't corrupt text it never emits) rather than *defended-against* — structural-over-behavioral applied to the proposer's contract, the same shape as every ruling this program runs on. The governing doctrine sharpens to its precise form: **"search proposes labels, not prose."**

**The load-bearing condition that rides with the ratification:** the label-to-text **segmentation must itself be deterministic and boundary-safe**, or the corruption surface merely moves (a model-chosen span boundary that splits `$\text{MAS}$` across two beats is as broken as a mangled escape). Master Claude's preferred form is **writer-authored boundaries**, and the briefs already supply them: 924's `## Story` is one paragraph per beat (five → five beats), as 923 was (four → four). So the fix carries no new burden on the writer — the paragraph break *is* the authored boundary. The build: deterministically split `## Story` on blank lines, hand the model the paragraphs, have it return only labels keyed by index, pair each label with its verbatim paragraph. Boundary-safe for free: inline `$…$` lives inside a paragraph and cannot span a blank-line break. **What is explicitly forbidden: "the model returns spans and we trust the boundaries" — that smuggles the model back into authoring-by-segmentation.**

---

## §F.1 (extended) — the four-finding family: one structural cause, found four times

The first real run + the render surfaced four defects. They are **not four bugs; they are one bug wearing four hats** — the model authoring (or picking from too-broad a set) something it should have *carried verbatim* or *picked from a closed, validated set*. Each was caught one layer further downstream than the last, which is itself the §E.4 lesson ("the real check is one layer down") firing repeatedly:

| # | Finding | Surfaced at | The model did | Should have |
|---|---|---|---|---|
| **F.1.a** | KaTeX `\text` → tab | render (predicted), data (visible) | re-emitted the text, single-escaped `\` | **carried `text` verbatim** from the brief paragraph |
| **F.1.c** | cast `"Prof Rod"` vs `profrod` (E105) | compile | read the *display name* off the prose | **carried `cast` verbatim** from the brief frontmatter |
| **F.1.d** | speaker `"Prof Rod"` (E105) | compile | emitted a free-form speaker string | **picked `speaker` from the brief's cast** (closed set) |
| **F.1.e** | register `intro` not in profrod's `voice.yaml` (E209) | compile | picked from the *global* 13-register set | **picked from the *speaker's declared* registers** (the narrower real set) |

**Why the gate stayed green while four things were wrong:** suggest-time validated `beat`/`register`/`emphasis` against the *global* frozen vocabulary — all passed. But the real constraints are narrower and relational: `speaker`/`cast` must be in the **character registry**, and `register` must be in **that speaker's** `voice.yaml`, not the global set. The suggester checked a looser set than compile does, so identifier and register corruption sailed past the gate and only fired two stages downstream. **The gate must check the same set compile checks** — §E.4 made structural.

**The unified suggester contract (the fix all four converge on):**
- **Carry verbatim from the brief:** narration `text` (F.1.a), `cast` (F.1.c), and — per §N below — notation `source`.
- **Pick from closed sets, validated at suggest-time against the *applicable* set:** `beat`; `speaker` ∈ the brief's cast (F.1.d); `register` ∈ that speaker's declared registers (F.1.e); `emphasis`.
- **Author nothing free-form.** Every free-form thing is carried; every pick is constrained to its real applicable set and rejected at the gate, not discovered at compile.

*(Both blocking findings were hand-patched to reach the render — `Prof Rod`→`profrod`, `register: intro`→`explainer` — as throwaway edits; the durable fix is the suggester contract above, built as one cut.)*

---

## §M.4 (new) — the 924 render verdict (the stills)

The render is the only verdict (§E.7), and it delivered three at once:

1. **The loop renders. ✅** Five beats, both characters staged (Rod left/Quackster right, then re-positioned per beat), bubbles drawn, diamond-lattice backdrops composited, scene/camera legal. The brief→episode→render product loop is **proven in pixels on real-model content** — the milestone this revision records.
2. **KaTeX renders raw. ❌ (`display` face)** The bubbles show literal `$Q$`, `$A$`, `$\text{MAS}…$` — the renderer does not run KaTeX on bubble text, so the math appears as source. (And explain-03 carries the F.1.a tab corruption underneath.)
3. **The TTS reads LaTeX aloud. ❌ (`spoken` face — the operator's finding)** The synthesizer voices the source: `$` → "money sign", `\cdot` → "cdot", variables and commands read literally. For a technical explainer this is disqualifying — the audience hears noise where the explanation should be.

Staging quality (positions, backgrounds, the absent "tower of labeled boxes") is **scene-engine lane**, not LS — flagged, not owned here, except where LS's notation-typing (§N) is what would give the scene engine a formula/diagram to stage instead of letting it survive as spoken words only (the Rev-W boxes finding).

---

## §N (new) — notation handling for technical explainers

**The reframe (operator's, ratified into the doctrine here):** notation — inline math and code — is not incidental to these videos; it *is* the content. A `$…$` span or a code fence is a **typed span with three faces**, each a different downstream consumer with a different need:

| Face | Consumer | Need | Today |
|---|---|---|---|
| **`source`** | the suggester (must not corrupt it) + the visual renderer (must render it) | survive **byte-exact**; render as real math / highlighted code | corrupted at suggest (F.1.a); shown **raw** at render (§M.4-2) |
| **`display`** | the visual renderer / scene engine | render KaTeX as math; stage code; or lift to a notation overlay | unhandled (raw `$Q$` in bubble) |
| **`spoken`** | the TTS | a **natural-language narration** ("MAS equals MAS-GPT of Q"; "A times B") | reads the **source aloud** ("money sign… cdot") |

**The writer writes only the `source`, inline, in plain markdown.** The pipeline derives `display` and `spoken`. The writer never writes the spoken translation — that would break "writers write only narration." This is the whole phase's doctrine, extended to notation.

### N.1 — Extraction is the corruption-safe seam (the operator's placeholder idea)
Before the suggester runs, a **deterministic** pass extracts each notation span into a typed placeholder (`⟦math:1⟧`, `⟦code:1⟧`), masking the `source` from the model. The model sees masked narration, classifies, and **never sees or emits the fragile literal** — so F.1.a's corruption becomes *unconstructable*, not merely defended-against. Deterministic restore re-inserts the verbatim source. This is the **input-side dual of §Z.15**: F.1.a stops the model re-*emitting* the text; extraction stops the model even *seeing* the sub-spans it most reliably breaks. (Placement note: this lives in the **suggester / authoring-time** lane, never in `compile()`, which stays pure and only ever sees final frozen source with real KaTeX intact.)

**The typed placeholder doubles as the visual-intent signal** the Rev-W boxes finding showed is missing. Today the suggester labels speech and drops all visual intent (the brief's "tower of labeled boxes" survived only as spoken words). A typed notation token lets the model *flag* "this beat carries a formula / a code block" without *authoring* it — the bridge from "label the speech" to "label the speech **and its stageable notation**," done the safe way: the model points at the formula, never retypes it.

### N.2 — The `spoken` face: a notation-narrator mirroring the existing code-narrator
The code path **already solves the TTS half**: `@sa/voice/services/code-narrator.ts` produces a spoken translation so the synthesizer explains code rather than reading it. KaTeX needs the exact analog — a notation-narrator turning `$\text{MAS} = \text{MAS-GPT}(Q)$` into "MAS equals MAS-GPT of Q", `A \cdot B` into "A times B". **The unification is the point: code and math are the same problem (a fragile literal that must be narrated, not read), so the solution should be one mechanism over both faces, not two parallel ones.**

**The load-bearing fork for Master Claude — where does the `spoken` form live, and is it frozen?**
- **Recon owed first (LS can't see `@sa/voice`):** how does `code-narrator` work *today* — does it translate at **authoring time** (frozen as source) or at **materialize/synthesis time** (a live LLM call in the voice pipeline)? Its placement determines the KaTeX analog's placement.
- **The doctrine-consistent design (recommendation):** generate the spoken form at **authoring time** (LLM, like the suggester), **freeze it as source** (in the moment or sidecar), make it **human-reviewable at the freeze line** (a human can correct "A times B" → "A dot B"), and have the TTS read the frozen spoken form **deterministically**. This keeps the LLM above the freeze line and the materialize/TTS path pure — exactly the §Z.10/§S "freeze line as signature" discipline, now applied to narration-of-notation.
- **The tension to rule on:** if `code-narrator` is currently a **materialize-time** LLM call, then code-narration already lives below the freeze line, and the choice is (i) mirror that for KaTeX (consistent with code, but an un-frozen LLM in the downstream path — a doctrine seam worth naming) vs (ii) migrate **both** code and math to authoring-time-frozen (doctrine-consistent, but a refactor of a working path). This is a genuine fork; LS recommends (ii) long-term but will not assume code-narrator's placement without the recon.

### N.3 — LLM translation vs deterministic mapping (a second, smaller fork)
Math is far more regular than prose. A **deterministic** LaTeX→speech mapping could cover most of the surface (`\cdot`→"times", `=`→"equals", `\text{X}`→"X", `\frac{a}{b}`→"a over b", subscripts/superscripts→"sub/to the"), with an **LLM fallback** only for expressions a rule table can't read naturally. Deterministic-first has real virtues here: it's testable, frozen-by-construction, and keeps the LLM out of the common case entirely. Master Claude's call: **deterministic-first with LLM fallback**, vs **LLM-first** (simpler to build, but every formula round-trips a model). LS's lean is deterministic-first — it matches the program's structural-over-behavioral spine and the "keep the model on the few decisions it's actually needed for" instinct from the original A+ fork.

### N.4 — The `display` face (flag; partly scene-engine)
The raw `$Q$` in the bubble (§M.4-2) is the `display` face unhandled. Whether notation should render **inline in the bubble** (KaTeX-in-bubble) or be **lifted to a staged notation overlay** (a labeled card/panel — which is also the boxes-finding's "visual intent" question) is **scene-engine/renderer lane**, not LS. But it depends on LS's notation-typing: the scene engine can only stage a formula as a visual element if something upstream **typed the span as notation** rather than leaving it as bubble text. So N.1's extraction is the shared contract that unblocks the renderer's choice. Flag for cross-lane coordination; LS owns the typing, not the pixels.

---

## Consolidated questions for Master Claude

1. **Ratify the typed-span model + extraction seam (§N.1)?** Notation = `source`/`display`/`spoken`; a deterministic authoring-time extract-mask-restore protects the model from the literal *and* gives it a visual-intent signal to label. Is this the right structure?
2. **The `spoken`-form placement fork (§N.2).** Authoring-time-frozen (doctrine-consistent, human-reviewable, deterministic downstream) vs materialize-time (mirroring code-narrator). Gated on the code-narrator recon. Recommendation: authoring-time-frozen; if code-narrator is materialize-time, consider migrating both.
3. **LLM vs deterministic translation (§N.3).** Deterministic-first with LLM fallback, vs LLM-first. LS leans deterministic-first.
4. **The unified suggester contract (§F.1).** Carry-verbatim (text, cast, notation source) + closed-set picks validated *at suggest-time against the applicable set* (speaker ∈ cast; register ∈ speaker's `voice.yaml`). Build as one cut?
5. **Is "label the writer's intent" speech-only, or speech-plus-visual?** The boxes finding + the notation typed-span both push toward the suggester capturing *visual* intent (formulas, diagrams, props), not just speech. Does the contract grow to include a (closed, safe) visual-intent vocabulary, or does that stay scene-engine's job with LS only typing the spans?

---

## Roadmap (Rev X) — delta only

| Track | Cut | Status |
|---|---|---|
| LS | **First real-model end-to-end render** | ✅ **DONE — milestone.** 924 rendered; product loop proven in pixels. |
| LS | **§Z.15 — F.1.a (text-from-brief)** | **Ratified.** Build = paragraph-segmented suggester; text carried verbatim. |
| LS | **§F.1 — unified suggester contract** | **NEXT cut.** Carry text+cast+notation verbatim; speaker∈cast, register∈speaker's voice.yaml, validated at suggest-time. Folds in all four findings. |
| LS·voice | **§N.2 recon — how does `code-narrator` work?** | **Owed before N design lands.** Authoring-time-frozen or materialize-time? Determines the KaTeX-narrator's placement. |
| LS·voice | **§N — notation-narrator (the `spoken` face)** | **Design owed to Master Claude.** Mirror code-narrator for KaTeX; one mechanism over both; deterministic-first per the ruling. |
| scene-engine | **§N.4 — `display` face (KaTeX render / notation overlay)** | Cross-lane; LS types the span, renderer stages it. |
| LS·op | **Trust accumulation (ls-11-nebius)** | Live; first cycle `corrected`, emphasis untrusted. |
| LS | **emphasis-flip seam / re-derive / v2 tightenings** | Carry forward; gated. |
| LS·LA | **Live-action §L** | Carry forward; LA-0 render-proof gated. |

---

*Rev X is the turn the loop stopped being a closed machine and became a rendered video — and in doing so showed the program its next real frontier. A real model proposed, a human froze, the deterministic pipeline lowered, and a technical explainer came out the other side with characters on screen and bubbles drawn: the product exists. What the render exposed is that the program had been treating notation as if it were prose, when for a technical-explainer studio it is the payload. The operator's reframe is the rev's spine: math and code are one thing — a fragile typed literal — and it has three faces the pipeline owes separately: the source you must never let the model corrupt, the source you must render as real math, and the form you must speak as explanation rather than read as symbols. Half of that is already built, for code; the move is to recognize KaTeX as the same problem and give it the same `narrate, don't read` treatment, unified, with the model kept above the freeze line and off the literal entirely. The four compile-time findings collapse into a single contract — carry what is the writer's, pick only from the sets that actually apply, author nothing free-form — and the notation work extends that same line to the writer's formulas. The loop rendered; now it has to render math that a human can both see and hear, and that is the design this revision puts to Master Claude.*
