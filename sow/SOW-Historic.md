# Handoff Note — Visual Grammar SOW (Revision 4)

**Status: Revision 4 is approved and both gating decisions are
confirmed.** A review pass confirmed all three of Revision 4's changes are
correct, verified the cross-references independently, and explicitly
declined to produce a Revision 5. Rod has since confirmed §10.9 (KaTeX)
and §10.6 (cadence + phase order). **Revision 4 is final and ready to hand
to an implementing Claude.** No further edits to the SOW are needed.

This note travels *with* `SOW-visual-grammar-rev4.md`. It is not part of
the SOW. It records the confirmed gating decisions, the one remaining open
item (§10.1), and one framing instruction from the reviewer that the SOW
states only implicitly.

---

## 1. Gating decisions — BOTH CONFIRMED

The SOW's two resolve-before-handoff decisions (§10.6, §10.9) are both
answered. Recorded here:

- **§10.9 — LaTeX engine: CONFIRMED KaTeX.** Rod has confirmed KaTeX as
  the LaTeX rendering engine for the `viz/notation` subpath. The SOW's
  §10.9 recommendation stands as decided — no replacement evaluation
  needed. Phase A implements against KaTeX directly; the four §10.9 axes
  (term-addressability, the `\term` macro, SVG-asset-free rendering,
  bundle-weight isolation behind `viz/notation`) are now requirements, not
  open options.

- **§10.6 — cadence: CONFIRMED, prioritized.** Rod has confirmed the
  notation/diagram/chart layer is crucial to Office Hours, the huds, and
  the animated comics, and that this work is a priority with focused
  attention. The Revision 4 phase order (A→B→C→D→E→F) is kept as-is — Rod
  reviewed the option to pull notation earlier and chose to keep the
  Revision 4 sequencing. "Priority" is therefore satisfied by resourcing
  Phases D and E (notation + diagrams) heavily when they come, not by
  resequencing. No Revision 5; Revision 4 is final.

**Still genuinely open — §10.1 (TTS word-alignment).** This is *not* one
of the two gates above, but it is a hard Phase D blocker and remains
unanswered: the current TTS provider must expose word-level timestamps
for speech-synced term-binding to work in production. Note the SOW's §6A.3
ordering softens this — the KaTeX `equation` primitive is built
driver-agnostic and is fully testable against `termTimeline` *before* the
speech driver exists, so §10.1 does not block the notation primitives
themselves, only the `animated-comic` speech-synced driver. Still, §10.1
should be resolved before Phase D's speech-driver work begins; flag it to
the implementing Claude as the next decision to close.

Three smaller items (§10.8 — the two `eslint.config.mjs` entries, the
`hud-sm-shorts` `rootDir` editor warning, the `TerminalCard`/`CodeSnippet`
consolidation) do **not** block handoff. They are correctly scoped: the
consolidation is folded into Phase B §4.1, and the other two are
Phase-A-or-separate-fix decisions the implementing Claude can take.

---

## 2. Framing instruction for the implementing Claude

The reviewer's closing point, recorded here because the SOW says it only
implicitly:

> The SOW is four revisions deep and very thorough. The next failure mode
> is **not** an under-specified SOW — it is an implementing Claude
> treating the document as more settled than reality.

**Phase A is a real gate with real discovery still inside it.** It
contains the §10.9 LaTeX-engine confirmation, the §10.3 brand-token
mapping, and the §10.8 deferred-item decisions. The output of Phase A is
*allowed and expected* to feed back and amend later phases — if the
LaTeX-engine reality differs from the KaTeX assumption, or the token
mapping forces a change, Phases B–F adjust accordingly.

An implementing Claude must not treat Phases B–F as frozen. They are
sequenced and well-specified, but Phase A is precisely where the remaining
unknowns get resolved, and resolving them is permitted to ripple forward.
The SOW's phase gating implies this; the implementer should be told it
directly so they do not over-freeze the plan.

---

## 3. What to hand the implementing Claude

Both gates (§10.9, §10.6) are confirmed, so the SOW is ready to hand over
now. The next session should receive:

1. **`SOW-visual-grammar-rev4.md`** — the approved SOW, as-is.
2. **This handoff note** — so the implementer sees §10.9 and §10.6 are
   confirmed (recorded in §1), knows §10.1 is the next open item, and
   understands the Phase-A-can-amend-later-phases framing.
3. **`HANDOFF-next-phase.md`** (from the extraction handoff) — the
   platform surface of `@sa/motion` / `@sa/render-cli` /
   `@sa/render-remotion/viz` the SOW builds on.
4. **Current source** for the files Phase A touches: the
   `render-remotion/src/tokens` module, the three `viz/` files, the
   `render-remotion` and `animated-comic` `package.json` and webpack/
   `remotion.config.ts` files, `eslint.config.mjs`, and the repo-root
   `package.json` + `tsconfig.base.json`.

The implementing Claude should produce Phase A as a deliverable in the
established shape — a `payload/`-rooted tarball with idempotent, fail-loud
`install.sh` + `verify.sh`, per the SOW §11.1 conventions.

# SOW: Visual Grammar Extension for arXiv-Grade Episodes
**Revision 4 — test-harness split, notation behind its own subpath, Phase A re-budgeted**
**Sovereign Agents monorepo · `packages/animated-comic` + `packages/render-remotion` · Post-v1 §12–§14 consolidated**

---

## Revision history

- **Revision 1** — authored before the Shared Package Extraction landed; described all primitives as net-new work inside `packages/animated-comic`.
- **Revision 2** — reconciled with the completed extraction (`@sa/motion`, `@sa/render-cli`, `@sa/render-remotion/viz`); reframed Phase B as "extend four, build six"; added `▸ Status / Home` lines; propagated the SVG-asset-free constraint.
- **Revision 3** — reclassified the notation primitives as shared; added §6A (the two-driver `termStates` interface), §10.9 (LaTeX engine + `\term` macro), §8.3 (`--discovery` format), §8.4 (test corpus as an owned deliverable).
- **Revision 4 (this document)** — closes the two structural gaps found in review of Revision 3, plus a budget correction:
  - **Test harness split from the moment-format corpus (§8.4, rewritten).** Revision 3 placed the test corpus — including the shared-primitive examples — inside `packages/animated-comic/test-corpus/` as moment-format `.md` fragments. But `hud-sm-shorts` does not use the moment-format; it has its own template/post system. A moment-format fragment cannot be a hud-context test. Revision 4 splits this into two deliverables: a **moment-format corpus** (in `animated-comic`, exercises the grammar + compiler) and a **product-neutral viz primitive harness** (in `render-remotion`, renders shared primitives directly from props, exercises both §6A drivers). See §8.4.
  - **Notation moved behind its own subpath, `@sa/render-remotion/viz/notation` (§4.3, §10.9, §0.5).** Putting a LaTeX engine (KaTeX) behind the shared `viz` barrel risks pulling KaTeX's JS and font assets into every bundle that imports anything from `viz` — including dialogue-only episodes and notation-free hud shorts — which cuts against the §1.3 "keep dialogue-heavy episodes cheap" non-goal. Notation primitives now live behind a dedicated subpath so the LaTeX engine only lands in bundles that explicitly import notation. See §4.3 and §10.9.
  - **§10.9 expanded** to call out KaTeX's non-SVG asset footprint: it adds a `katex` runtime dependency to `@sa/render-remotion` and ships `woff2` font files that both products' webpack configs must bundle. The "SVG-asset-free" rule covers `.svg` imports; KaTeX fonts are a separate, explicitly-accepted asset class scoped to the notation subpath.
  - **Phase A re-budgeted from ~4 days to ~1.5 weeks (§2, §10.6).** Revision 3's §9.1 loaded Phase A with the spec, token work, `easeOutQuint`, the `--discovery` format *and* the `viz-discovery` CLI, the corpus skeleton *plus* render target *plus* corpus content for four primitives, the new viz harness, the `frameCaption` refactor, and the §10.9 decision. Four days does not cover that. The gate is unchanged; only the estimate is corrected.
  - Sentence-level fixes: §4.4 `architecture-diagram` cross-reference updated to the notation subpath; §9.1 Phase A definition-of-done updated for the harness/corpus split; §11 prerequisites list updated.

Everything from Revision 3 not contradicted above is preserved.

---

## 0. Context and motivation

### 0.1 What problem this solves

The v1 animated-comic pipeline produces episodes with three characters talking in front of an atmospheric background. This is good. It is not yet sponsor-grade, and it is not yet sufficient to convert dense technical source material — arXiv papers, framework documentation, code repositories — into episodes at the visual density needed for a daily Kurzgesagt-tier output cadence.

The deficit is structural, not stylistic. The current grammar has two text primitives (edge-style `frameCaption`, center `overlayText`), both static and single-line. It has no notation primitives, no diagram primitives, no ambient frame furniture, and no mechanism for synchronizing on-screen visual emphasis to specific words in spoken dialogue. The frame outside the character zone is doing nothing.

### 0.2 Design constraint: the arXiv paper

The organizing design constraint is: the grammar must be expressive enough that a notation-heavy arXiv paper can be reliably translated into a polished episode by a Claude-driven agent pipeline. If the grammar handles equations, theorems, algorithms, results tables, architecture diagrams, and citations as first-class primitives, it handles everything below that ceiling for free.

This inverts the failure mode of asking Claude to generate raw SVG or anime.js: making the target format more structured and semantic than the input flips Claude's reliability from hit-and-miss to predictable. LaTeX is already semantic; the DSL becomes a typed schema; the agent's job becomes filling slots correctly.

### 0.3 Where this sits in the post-v1 plan

This consolidates the former addendums §12 (animated text primitives), §13 (frame furniture vizlets), §14 (concept vizlets via Motion Canvas) into one grammar extension, sequenced after §11 (stochastic motion). It is post-v1: it begins after the 6-week v1 plan reaches episode 001 reproduction and the moment-format compiler is stable.

The three former addendums share a single compiler architecture, a single set of speech-event synchronization mechanics, and a single house-style spec. Building them sequentially would re-architect the same plumbing three times.

### 0.4 What this SOW supersedes

The earlier "Sovereign Intelligence Report" proposal is partially carried forward, partially superseded:

- **Carried forward:** Nuclear Retro-Futurist brand grounding (palettes atomic, blueprint, lounge, solar_radiance; variants drift-field, diamond-wave-lattice, marble-atmosphere, gradient-atmosphere), character-role mapping (Rod=theory, Mator=implementation, Quackster=edge case) as the spine of the narrative transformation prompt, sticker-treated screenshot pattern, Ken Burns micro-zoom as a named camera move, Atomic Orange as the standardized "insight" highlight token, layer-architecture performance discipline.
- **Superseded:** "Translate math into Visual Notation gauges" — replaced by real LaTeX-faithful equations with term-binding. The coarse `ScientificReport` primitive — replaced by fine-grained composable primitives.

### 0.5 Foundation already in place — the Shared Package Extraction

The Shared Package Extraction SOW shipped three packages (branch `feat/52-shared-package`, all phases verified). This SOW builds on them; do not rebuild any of this.

**`@sa/motion`** (`packages/motion`) — pure animation math. Zero React, zero Remotion, zero dependencies, tsx-importable, ships a `package.json` `exports` map. Exports: `clamp01`, `easeOutCubic`, `easeInOutCubic`, `easeOutBack`, `easeOutElastic`, `easeOutBounce`, `easeOutSpringAnticipate`, `lerpClamp`, `interpolateEased`, `lerp`, `remap`, `analyticalSpring`, type `SpringConfig`. Single source of easing truth. Gap: the catalog uses "quintic-out" (§8.1) and `@sa/motion` tops out at cubic, so Phase A adds `easeOutQuint` (and any other missing curve) to `@sa/motion`, not locally.

**`@sa/render-cli`** (`packages/render-cli`) — Node-only (`.mjs`) render orchestration. Zero React/Remotion, tsx-safe, ships an `exports` map with subpaths (`.`, `./args`, `./paths`, `./levenshtein`, `./render-loop`). Exports: `arg`, `flag`, `levenshtein`, `closestMatch`, `makePaths`, `packageRootFromRenderScript`, `runJobs`, `stagePropsFile`. Every new CLI surface in this SOW — compiler passes, new flags, `PaperToEpisode` limbs, Motion Canvas headless-render orchestration — uses this package.

**`@sa/render-remotion/viz`** (`packages/render-remotion/src/viz`) — a subpath of the existing `@sa/render-remotion` package (covered by the existing `@sa/render-remotion/*` alias glob; no new package). The shared, format-neutral visual layer both video products consume. It already contains:

- Eight Remotion-bound motion hooks (`motionHooks.ts`): `useSceneFrame`, `useStagger`, `useStaggerBlur`, `useBlurIn`, `useImpact`, `useWipe`, `useDrift`, `useRise`.
- Format-neutral primitives (`primitives.tsx`): `AccentBar`, `CategoryLabel`, `Hairline`, `BulletList`, `PullQuote`, `SectionHeading`, `AnimatedCounter`, `TerminalCard`, helper `buildTypeTimings`. These import `colors`/`fonts` from the sibling `render-remotion/src/tokens` module.
- Generalised vocabulary aliases named for this SOW: `ValueCounter` (= `AnimatedCounter`), `BulletReveal` (= `BulletList`), `QuotePull` (= `PullQuote`), `CodeSnippet` (= `TerminalCard`).

`viz` is shared. `hud-sm-shorts` consumes it through its `scenes.tsx` / `sceneHooks.ts` re-export shims. Every change to a `viz` primitive is governed by the extraction SOW's acceptance bar — `hud-sm-shorts` compositions must continue to render identically. New primitive parameters must be additive and optional, with defaults that reproduce current behaviour.

`viz` carries a hard inherited constraint: **`viz` primitives must not import `.svg` asset files.** `hud-sm-shorts` (webpack `svgo:false`) and `animated-comic` (`svgo:true`) process SVG differently, so any primitive needing vector art renders it procedurally / as runtime-emitted inline SVG. This shapes the §4 placement decisions and the §10.9 LaTeX-engine choice.

**Subpath structure (Revision 4).** `viz` is itself a subpath of `@sa/render-remotion`; the extraction established subpaths as the unit of separation. This SOW extends that: the LaTeX-heavy **notation** primitives go behind a *further* subpath, `@sa/render-remotion/viz/notation`, so that the LaTeX engine and its font assets are only pulled into bundles that import notation. The plain text/overlay primitives stay at `@sa/render-remotion/viz`. See §4.3 and §10.9.

---

## 1. Scope

### 1.1 In scope

- Extension of the moment-format grammar with new fields, new tracks, and term-binding syntax in speech (`packages/animated-comic`).
- A primitive catalog covering animated text/overlays, notation, ambient frame furniture, and diagrams. Placement is split (see §4): format-neutral text/overlay primitives extend `@sa/render-remotion/viz`; format-neutral notation primitives extend the new `@sa/render-remotion/viz/notation` subpath; furniture and diagram primitives are show-specific and live in `packages/animated-comic`.
- Compiler extensions: term parsing, speech-event synchronization, layer management, optional Motion Canvas compositing — built on `@sa/render-cli` for all CLI/orchestration surfaces.
- A house-style specification reconciled with the existing `render-remotion/src/tokens` module and `@sa/motion`, including the `--discovery` doc format (§8.3).
- Two test deliverables (§8.4): a moment-format corpus in `animated-comic`, and a product-neutral viz primitive harness in `render-remotion`.
- The `PaperToEpisode` manager agent and its limbs.
- A `hud-sm-shorts` integration path for the shared notation primitives (§4.3, §6A, §9.3).
- `--discovery` documentation for every new primitive.

### 1.2 Out of scope

- Changes to character rendering, pose system, or expression mechanics (§11 territory).
- Live-action / non-Remotion compositing pipelines.
- Real-time interactive playback.
- Multilingual rendering (English-only; revisit later).
- Audio mixing, music beds, sound design beyond what the existing audio pipeline produces.
- Re-architecting `@sa/motion` / `@sa/render-cli` / `@sa/render-remotion/viz` — this SOW extends them additively.
- New `hud-sm-shorts` formats. Hud consumes the shared notation primitives within its existing five formats; adding a sixth format (e.g. a paper-summary format) is a separate, later effort.

### 1.3 Non-goals

- Not a general-purpose animation library — a constrained, named, composable set for this grammar.
- Not every episode visually maximal. The grammar must make dialogue-heavy episodes **cheap** (default ambient layer, no diagrams, light text, no LaTeX engine loaded) and notation-heavy episodes **possible**. Daily cadence depends on this ratio — and the §4.3 subpath split is what keeps the cheap path cheap.
- Not replacing the moment-format — extending it. Existing `animated-comic` episodes must render unchanged, and so must every `hud-sm-shorts` composition, since both products share `viz`.

---

## 2. Phasing

**Phase A — House-style spec + project scaffolding (gate, ~1.5 weeks).** Typography, color tokens, motion timings, box styles — reconciled with `render-remotion/src/tokens` (Phase A extends that module, not a parallel one) and with `@sa/motion` (named easings wrap `@sa/motion` functions; add `easeOutQuint` here). Pins the `--discovery` doc format (§8.3) and builds the `viz-discovery` CLI. Creates **both** test deliverables (§8.4): the moment-format corpus skeleton in `animated-comic` and the product-neutral viz primitive harness in `render-remotion`, each with its render/audit target, and content for the four already-existing `viz` primitives. Resolves §10.9 (LaTeX engine) — Phase B/D's `equation` work cannot start until §10.9 is decided. Nothing downstream proceeds without Phase A.

*Budget note (Revision 4):* Revision 3 estimated ~4 days. That did not cover the spec, token work, the new `@sa/motion` curve, the `--discovery` format **and** the `viz-discovery` CLI, **two** test deliverables with their tooling and seed content, the `frameCaption` refactor, and the §10.9 decision write-up. ~1.5 weeks is the corrected estimate. The gate semantics are unchanged.

**Phase B — Text/overlay primitive set (~2 weeks).** Ten core animated-text primitives in `@sa/render-remotion/viz`. Four already exist (`BulletReveal`, `ValueCounter`, `QuotePull`, `CodeSnippet`) — extended additively; six are new. Pure Remotion-native. Every extension to the four existing primitives is verified to keep `hud-sm-shorts` rendering identically.

**Phase C — Ambient frame furniture (~2 weeks).** Whiteboard, terminal, dashboard, sticky-notes, framed-posters, plant. Builds on §11's ambient-props infrastructure, extended to semantically-driven content. Default-on. Show-specific — lives in `packages/animated-comic` (§4.2).

**Phase D — Notation primitives + term-binding (~3.5 weeks).** Equation, theorem-box, definition-box, lemma-box, algorithm, proof-step, notation-glossary, citation-pop, paper-spine. The notation primitives are shared — they live behind `@sa/render-remotion/viz/notation` (§4.3, §10.9) — except `paper-spine`, which stays `animated-comic`. Term-binding is the load-bearing mechanism (§6, §6A); the term-parsing and speech-event compiler passes are built on `@sa/render-cli`. Phase D is ~0.5 week larger than Revision 2 estimated because the notation primitives ship a two-driver interface (§6A) and a `hud-sm-shorts` integration path, not a single-product one.

**Phase E — Diagram primitives via Motion Canvas (~3 weeks).** Axes/plots, architecture-diagram, neuron/layer/network, data-table, comparison-bars, flowchart, stickered-figure. Motion Canvas integration as composited clip layer. Lives in `packages/animated-comic`; the headless-render-and-cache orchestration extends `@sa/render-cli` (§5.3).

**Phase F — `PaperToEpisode` agent (~3 weeks).** Manager agent with the §7 limb set. Narrative transformation prompt. Evaluation harness against 5–10 papers. Each limb is a CLI tool built on `@sa/render-cli`.

**Total: roughly 14.5–15.5 weeks** of focused work (Revision 4 adds ~1 week over Revision 3, entirely in the Phase A correction; see §10.6). Same order of magnitude as v1; treat the plan accordingly.

---

## 3. Grammar extension

The moment-format grammar belongs to `packages/animated-comic`; the fields below extend it and its IR compiler.

### 3.1 New top-level moment fields

```yaml
- id: explain-loss-function
  audio:
    kind: speech
    speaker: rod
    register: explainer
    text: "The {loss:L} balances {accuracy:Acc} against {complexity:λΩ}."
  visual:
    camera: hold
    layers:
      ambient: default
      furniture: lab-default
      foreground: equation-loss
  characters:
    - id: rod
      position: mid-left
      size: md
  overlays:
    - id: equation-loss
      kind: equation
      latex: "\\term{loss}{L} = \\term{accuracy}{\\text{CE}(y,\\hat{y})} + \\term{complexity}{\\lambda\\Omega(\\theta)}"
      terms:
        loss:       { color: insight }
        accuracy:   {}
        complexity: {}
      position: mid-right
      size: lg
      reveal: term-by-term
  furnitureEvents:
    - target: whiteboard
      action: write
      content: "L = CE + λΩ"
      after: "balances"
```

Note the `latex` field: bound terms are wrapped in the authored `\term{id}{glyphs}` macro (see §10.9). The `terms` map is keyed by `id` only — styling per term — and the macro, not a fragile string-match, is what makes each term an addressable render node.

**`overlays`** — list of overlay primitives in this moment. Each has a `kind`, required `kind`-specific params, and standard layout fields (`position`, `size`, `opacity`, `entry`/`exit` motion).

**`furnitureEvents`** — state changes to ambient furniture, synchronized to speech words (`after: "balances"`) or absolute timing (`at: "1.2s"`).

**`visual.layers`** — explicit layer assignment, composing top-to-bottom: `ambient`, `furniture`, `characters`, `foreground`. The current `background` field is preserved as syntactic sugar for `layers.ambient`.

### 3.2 Term-binding syntax in speech

Speech text supports inline term bindings using `{semanticId:displayForm}`:

```yaml
text: "The {loss:L} balances {accuracy:Acc} against {complexity:λΩ}."
```

Rules:

- `semanticId` is a stable identifier referenced from overlays in the same moment.
- `displayForm` is what gets spoken and appears in the caption (if captions are on).
- The compiler emits a `term-highlight` event for each binding at the timestamp when the displayForm is spoken (TTS alignment, §5.2).
- Any overlay whose `terms` map contains that `semanticId` receives the highlight event.

This is the mechanism that makes notation feel alive rather than parallel. The contract between the speech binding, the IR event, and the shared primitive is specified in §6A.

### 3.3 New stage-timeline IR tracks

The `animated-comic` compiler emits these tracks in addition to existing `characters`, `camera`, `background`, `audio`:

- **`overlays`** — overlay primitives with entry/hold/exit timing
- **`furniture`** — furniture state events (`write`, `clear`, `tick`, `log`)
- **`termEvents`** — `term-highlight` events with timestamps and target overlay IDs. This track is `animated-comic`-only; it is one of two drivers of the shared primitive's `termStates` prop (§6A).
- **`diagrams`** — diagram primitives, separate track because they may be composited from Motion Canvas

---

## 4. Primitive catalog

Every primitive ships with: a typed schema, default styling derived from house-style tokens, entry/exit motion bound to named house-style timings (which wrap `@sa/motion`), a `--discovery` doc (§8.3), and test coverage per §8.4.

Each entry carries a `▸ Status / Home` line. The placement rule follows the extraction SOW's principle — *does this serve more than one product?* Text/overlay and notation primitives are format-neutral (`hud-sm-shorts` consumes both — equations and key-result callouts in posts) and live under `@sa/render-remotion`. Furniture and diagram primitives are show-specific and stay in `packages/animated-comic`.

`Home` values used below:

- `viz` = `@sa/render-remotion/viz` (the existing shared subpath).
- `viz/notation` = `@sa/render-remotion/viz/notation` (the **new** subpath introduced by this SOW — see §4.3 and §10.9 for why notation is separated from `viz`).
- `animated-comic` = `packages/animated-comic`.

### 4.1 Animated text and overlay primitives — Phase B

All Phase B primitives live in `@sa/render-remotion/viz`. The four marked **EXISTS** are extended additively — new params optional with behaviour-preserving defaults so `hud-sm-shorts` renders unchanged.

- **`bullet-reveal`** — sequential list with stagger entry. Params: `items`, `pace`, `style` (numbered/dotted/dashed/iconed). ▸ *Status / Home:* **EXISTS** as `BulletReveal`, in `viz`. Extend with `pace`/`style`; reuse `useStagger`/`useStaggerBlur`.
- **`term-highlight`** — a word in dialogue manifests as a labeled callout. Params: `term`, `gloss` (optional), `anchor` (which speaker). ▸ *Status / Home:* **NEW**, in `viz`. Couples to the Phase D term-event track via the §6A interface.
- **`definition-card`** — term + short definition that slides in and out. Params: `term`, `definition`, `dwell`. ▸ *Status / Home:* **NEW**, in `viz`. Lightweight sliding card; distinct from the Phase D `definition-box` (see §8 box-styles).
- **`value-counter`** — animated number tick-up. Params: `from`, `to`, `duration`, `format` (integer/decimal/percent/dollar). ▸ *Status / Home:* **EXISTS** as `ValueCounter`, in `viz`. Extend with `format`.
- **`comparison`** — A vs B with values, animated reveal. Params: `left`, `right`, `axis` (optional unit). ▸ *Status / Home:* **NEW**, in `viz`. Text A-vs-B card; the Phase E `comparison-bars` is the chart-grade Motion Canvas variant.
- **`quote-pull`** — large styled text for a punchy line. Params: `text`, `attribution` (optional). ▸ *Status / Home:* **EXISTS** as `QuotePull`, in `viz`. Likely usable as-is; confirm against house-style.
- **`code-snippet`** — syntax-highlighted code with line-by-line reveal. Params: `language`, `code`, `highlightLines`, `revealMode`. ▸ *Status / Home:* **EXISTS (extend significantly)** as `CodeSnippet`, in `viz`. `TerminalCard` is the typewriter base; `code-snippet` adds syntax highlighting + line-range reveal. Resolve the deferred `TerminalCard`/`CodeSnippet` consolidation here — make `code-snippet` canonical, keep `TerminalCard` as a back-compat alias for `hud-sm-shorts`.
- **`arrow-callout`** — pointing arrow from text to a character or overlay. Params: `from`, `to`, `label`. ▸ *Status / Home:* **NEW**, in `viz`. Arrow rendered procedurally (no SVG asset import).
- **`pull-quote-card`** — the closing "This Week's Pattern" format, social-media-shareable by default. Params: `pattern`, `episode`, `date`. ▸ *Status / Home:* **NEW**, in `viz`, composing `PullQuote` + `SectionHeading` + `AccentBar`.
- **`location-card`** — richer animated entry replacing `locationCaption`. Params: `location`, `subtitle` (optional). ▸ *Status / Home:* **NEW**, in `viz` (composes `CategoryLabel`). The moment-format field that triggers it stays in `animated-comic`.

### 4.2 Ambient frame furniture primitives — Phase C

**Home: `packages/animated-comic`.** The lab environment is show-specific and several need bespoke art. They build on the shared foundation (`@sa/motion`, viz motion hooks, house-style tokens) but are not promoted to `viz` unless a second show needs them — and if promoted, must first be made SVG-asset-free.

- **`whiteboard`** — wall-mounted writable surface. State: list of items; supports `write`, `underline`, `clear`, `circle`.
- **`terminal`** — desktop terminal window with cursor. State: log lines; supports `log`, `clear`, `prompt-blink`. Reuse `buildTypeTimings` from `viz` rather than re-implementing typewriter mechanics.
- **`dashboard`** — small monitoring panel. State: 1–4 metrics; supports `tick`, `flash`, `alarm`.
- **`sticky-notes`** — bulletin board. State: list of notes; supports `add`, `remove`, `peel`.
- **`framed-poster`** — wall art. Static per-episode, selectable per-scene.
- **`plant`** — leaf motion + occasional sway. Overlaps §11 ambient props; resolved by §11 being the rendering engine and Phase C being the semantic placement.

Each furniture primitive has a `preset` mode (`lab-default` = whiteboard + terminal + plant + dashboard) producing the default-populated environment without per-moment authoring.

**Scope clarification (carried from Revision 3):** "semantically-driven" furniture means furniture state is driven by authored `furnitureEvents` (§3.1), optionally speech-synced via `after: "word"`. It does **not** mean a content-inference engine reads dialogue and decides what to write. The whiteboard "filling as Rod speaks" is the author scheduling `write` events; the `PaperToEpisode` agent (Phase F) authors those events when it generates the episode. No inference component is in scope.

### 4.3 Notation primitives — Phase D

**Home: `@sa/render-remotion/viz/notation` — a new subpath** (reclassified from `animated-comic` in Revision 3; moved from the `viz` barrel to its own subpath in Revision 4 — see §10.9). The one exception is `paper-spine`, which stays in `animated-comic`.

**Why a separate subpath, not the `viz` barrel.** `hud-sm-shorts` is an intended consumer of notation — a `feature-update` or `article-spotlight` post covering an arXiv paper wants a real equation on screen and a styled key-result callout, in the house style. That makes notation shared. But the notation primitives depend on a LaTeX rendering engine (KaTeX, §10.9), which carries JS weight and font assets. If notation sat in the `viz` barrel, any consumer importing *anything* from `viz` — including dialogue-only comic episodes and notation-free hud shorts — would risk pulling the LaTeX engine into its bundle. That breaks the §1.3 "dialogue-heavy episodes stay cheap" non-goal. A dedicated subpath means `import { Equation } from "@sa/render-remotion/viz/notation"` is the *only* thing that pulls KaTeX; `import { BulletReveal } from "@sa/render-remotion/viz"` never does. This mirrors the extraction's own pattern — `viz` is itself a subpath introduced precisely to keep separable things separate.

The notation primitives must be **SVG-asset-free** (§10.9 constrains the LaTeX engine to a DOM or runtime-inline-SVG renderer accordingly) and ship the two-driver `termStates` interface (§6A) so both products can drive term emphasis from their own clocks.

- **`equation`** — LaTeX-rendered equation with term-addressable glyphs. Params: `latex` (terms wrapped in `\term{id}{glyphs}`, §10.9), `terms` (map of id → styling), `termStates` (declarative, §6A), `termTimeline` (optional self-contained reveal for non-IR consumers, §6A), `reveal` (all-at-once / left-to-right / term-by-term / at-mention). ▸ *Status / Home:* **NEW**, in `viz/notation`.
- **`theorem-box`** — labeled styled callout matching arXiv conventions. Params: `kind` (theorem/lemma/corollary/proposition), `label`, `statement`. ▸ *Status / Home:* **NEW**, in `viz/notation`.
- **`definition-box`** — definition callout (the formal arXiv-style box; distinct from §4.1's lightweight `definition-card`). Params: `term`, `statement`. ▸ *Status / Home:* **NEW**, in `viz/notation`.
- **`lemma-box`** — folded into `theorem-box` via its `kind` param; listed for catalog completeness. ▸ *Status / Home:* **NEW**, in `viz/notation` (no separate component).
- **`algorithm`** — pseudocode with line numbers and step-through. Params: `lines`, `revealMode`, `highlightStep`. ▸ *Status / Home:* **NEW**, in `viz/notation` (a paper-summary hud post may show an algorithm; shared).
- **`proof-step`** — sequential argument reveal. Params: `steps`, `qedSymbol`. ▸ *Status / Home:* **NEW**, in `viz/notation`.
- **`notation-glossary`** — small persistent legend mapping symbols to meaning. Params: `entries`. ▸ *Status / Home:* **NEW**, in `viz/notation`.
- **`citation-pop`** — referenced result appears as a small card. Params: `reference`, `claim`. ▸ *Status / Home:* **NEW**, in `viz/notation`.
- **`paper-spine`** — persistent breadcrumb (`§3.2 Experiments`) shown small in a frame corner during a paper-walkthrough. Params: `path`, `position`. ▸ *Status / Home:* **NEW**, in `packages/animated-comic` — a narrative-walkthrough device specific to the episode format; a hud short has no multi-section walkthrough to breadcrumb. (`paper-spine` has no LaTeX dependency, so its placement is a format-specificity call, not a bundle-weight one.)

### 4.4 Diagram primitives via Motion Canvas — Phase E

**Home: `packages/animated-comic`** for the primitive definitions and moment-format wiring; the headless-render-and-cache orchestration extends `@sa/render-cli` (§5.3). Motion Canvas output is composited MP4 — a `<Video>` layer, not an SVG-asset import — so it does not violate the `viz` SVG-asset-free rule, and these primitives are not promoted to `viz` (the compositing seam is heavy and hud has no near-term need; revisit if hud's paper coverage deepens).

- **`axes-plot`** — line plot, scatter, or bar chart. Params: `data`, `kind`, `axes`, `reveal`.
- **`architecture-diagram`** — block-and-arrow diagram. Params: `nodes`, `edges`, `layout`. If labels need rendered math, reuse the §4.3 `equation` primitive's renderer from `@sa/render-remotion/viz/notation` — do not reinvent LaTeX rendering (see §10.9 note on the two LaTeX paths).
- **`neuron-network`** — neural network visualization. Params: `layers`, `activations`, `weights`.
- **`data-table`** — results table with row-by-row reveal and column-highlight. Params: `columns`, `rows`, `highlight`.
- **`flowchart`** — decision flow. Params: `nodes`, `edges`, `kind`.
- **`stickered-figure`** — paper screenshot in StickerWrapper treatment. Params: `imagePath`, `rotation`, `highlight` (region + brass-glow), `pointer` (optional, anchored to a character).

---

## 5. Compiler extensions

The compiler is `animated-comic`'s existing moment-format → stage-timeline IR pipeline (`extract-ir.mjs`, `render-v2.mjs`, `preflight*.mjs`, `produce-report.mjs`). New passes are written against `@sa/render-cli`; migrating the existing IR scripts to `@sa/render-cli`'s `arg()` is cheap cleanup folded into Phase D.

### 5.1 Parsing pipeline

The compiler gains a `parse-speech-terms` pass that:

1. Extracts `{id:display}` bindings from speech text.
2. Replaces them with `display` in the rendered text and caption.
3. Emits a `termBindings` map on the moment AST.
4. Validates that every bound id is referenced in at least one overlay's `terms` map (warning, not error).

It also gains a `parse-latex-terms` pass that scans `latex` fields for `\term{id}{...}` macros and validates that every macro id has a matching entry in that overlay's `terms` map (and vice versa — a `terms` entry with no macro is a warning).

Both passes are pure logic — React/Remotion-free, runnable under `tsx`/Node alongside `@sa/render-cli`.

### 5.2 Speech-event synchronization

Term-binding requires word-level timing alignment between speech text and TTS audio. The compiler:

1. Sends the displayed speech text to the existing TTS pipeline.
2. Receives audio + word-level timestamps (see §10.1 — Phase D blocker if the current provider does not expose these).
3. For each term binding, computes the timestamp of the bound word.
4. Emits a `term-highlight` event at that timestamp in the `termEvents` track.

Furniture events with `after: "word"` follow the same mechanism.

### 5.3 Motion Canvas compositing

Diagram primitives compile to Motion Canvas scene specs (TypeScript modules). The orchestration — generating scenes, invoking a headless renderer, caching by param hash — is render-job orchestration and extends `@sa/render-cli` (`runJobs` is the job-loop primitive; `stagePropsFile` stages per-job input). The compiler:

1. Generates a `.tsx` Motion Canvas scene per diagram instance, parameterized by primitive params.
2. Invokes Motion Canvas headless render to MP4 with transparent background — as a `@sa/render-cli` job.
3. Caches the rendered clip keyed by primitive params hash.
4. Embeds the clip as a `<Video>` layer at the layer position from `visual.layers.foreground`.

Cache invalidation is param-hash-based. House-style token changes that affect all diagrams trigger a full rebuild via `--rebuild-diagrams` (`@sa/render-cli`'s `flag()`). `@sa/render-cli` stays React/Remotion-free; the Motion Canvas renderer runs as a subprocess invoked by a job, not an imported dependency.

### 5.4 Layer management

The compiler enforces layer ordering:

1. Ambient (drift fields, particles) — most behind
2. Furniture (room contents)
3. Characters
4. Overlays (text, notation)
5. Diagrams (composited foreground)
6. Camera frame effects (vignette, edge captions, paper-spine breadcrumb)

Notation and code overlays live on a stable layer that does not transform during camera moves like Ken Burns. Camera moves affect only ambient + furniture + characters by default; overlays compensate to stay on-screen and crisp. Configurable per-overlay via `cameraBehavior: fixed | tracking`.

### 5.5 Ken Burns and named camera primitives

The Ken Burns micro-zoom becomes a named camera move alongside `push-in`, `pull-back`, `pan-right`. Params: `target` (which on-screen element to zoom toward), `duration`, `ease` (an `@sa/motion` easing). Common usage: zoom from trio-in-lab into a floating paper on the desk, fade to void, paper unfolds into a blueprint diagram — achieved through grammar composition, not a bespoke primitive.

---

## 6. Term-binding to speech (deep-dive)

The single highest-leverage mechanism in the SOW.

### 6.1 Why it matters

Without term-binding, notation on screen and dialogue are two parallel tracks the viewer must mentally synchronize. Sponsor-grade technical content does that synchronization for the viewer — and the synchronization is the *visible signal* that the visualization and the narration are the same artifact. It is what makes paper-translation feel like an episode rather than slides-plus-voiceover.

### 6.2 Authoring example

```yaml
- id: explain-attention-01
  audio:
    kind: speech
    speaker: rod
    text: "Attention scores the {query:Q} against every {key:K}, then weighs the {value:V}."
  overlays:
    - id: attention-eq
      kind: equation
      latex: "\\text{Attention}(\\term{query}{Q}, \\term{key}{K}, \\term{value}{V}) = \\text{softmax}\\!\\left(\\frac{\\term{query}{Q}\\term{key}{K}^T}{\\sqrt{d_k}}\\right)\\term{value}{V}"
      terms:
        query: { color: insight }
        key:   { color: insight }
        value: { color: insight }
      position: mid-right
      size: lg
      reveal: at-mention
```

When this moment plays: the equation appears with `Q`, `K`, `V` glyphs rendered dimmed. As Rod speaks "query", every `\term{query}{...}` node brightens to Atomic Orange. As he speaks "key", `K` brightens; "value", `V`. After a `term-rest-delay` (a named house-style timing, §8.1 — nominally ~0.8s) each term eases back to its rest color via `interpolateEased` from `@sa/motion`. Note `query` appears twice in the LaTeX — the `\term` macro makes both occurrences addressable and both brighten together, which a string-match approach could not do. One grammar primitive doing the work of a dozen hand-tuned animations.

### 6.3 Reveal modes for `equation`

- **`all-at-once`** — equation fully rendered, term-highlights fire on mention.
- **`left-to-right`** — equation types in left to right, then term-highlights fire on mention.
- **`term-by-term`** — equation builds piece by piece as each term is mentioned (most dramatic, used sparingly).
- **`at-mention`** — equation appears fully when its first bound term is mentioned, then term-highlights continue.

### 6.4 Failure modes to handle

- **Term mentioned in speech but not in any overlay.** Compiler warning. Highlight event still emitted, no consumer.
- **Term in overlay but never mentioned in speech.** Term renders at default styling; no highlight events. No warning (a notation glossary lists terms without speaking them).
- **`\term` macro id with no `terms` map entry, or vice versa.** Compiler warning from `parse-latex-terms` (§5.1).
- **TTS word-alignment unavailable or inaccurate.** Fall back to estimated word timing (character-count-and-WPM heuristic), with a `--accurate-alignment` flag (`@sa/render-cli`'s `flag()`) requiring the alignment provider. Estimated alignment is acceptable for development; production renders require accurate alignment.

---

## 6A. The term-state interface vs. its drivers

This section closes the most important architectural gap in Revisions 1–2: the `equation` primitive is shared (`@sa/render-remotion/viz/notation`), but the speech-synchronized term-binding is `animated-comic`-specific. The two are reconciled by a declarative interface.

### 6A.1 The interface

The shared `equation` primitive (and `theorem-box`, `notation-glossary`, any notation primitive with addressable terms) exposes term emphasis through declarative props, never through an embedded clock:

- **`termStates: Record<termId, "dim" | "rest" | "highlight">`** — the current visual state of every term. The primitive renders exactly what this map says, for the current frame. It does not know *why* a term is highlighted.
- **`termTimeline?: TermTimelineEntry[]`** — an optional, self-contained schedule (`{ termId, state, atMs }[]`) for consumers that have no external event stream. When provided, the primitive resolves `termStates` from this timeline against the current frame itself.

A consumer supplies either `termStates` (driven externally, per-frame) or `termTimeline` (self-contained). The primitive's term-state-to-color mapping, the rest-delay easing, and the `reveal` modes are all internal to the primitive and identical for every consumer.

### 6A.2 The two drivers

- **`animated-comic` — the speech driver.** The compiler's `termEvents` IR track (§3.3) carries `term-highlight` events at TTS word timestamps. A thin adapter in `animated-comic` reads the active `termEvents` for the current frame and produces the `termStates` map, passing it to the shared primitive. The episode is speech-synced because the IR track is.
- **`hud-sm-shorts` — the scene-timing driver.** Hud has no IR, no TTS, no per-word audio timeline. A hud post that displays an equation supplies a `termTimeline` instead — terms light up on a fixed schedule as the post plays, driven by the same `useSceneFrame`/`useStagger` clock hud already uses for every other element. No speech, no `termEvents`, no `animated-comic` dependency.

Same primitive, same house style, same `\term` addressability, same reveal modes — two drivers. This is the SOW's governing principle applied to notation: unity at the primitive, distinction at the driver.

### 6A.3 What this means for implementation order

The shared `equation` primitive (Phase D, `viz/notation`) is built driver-agnostic — it is finished and testable with `termTimeline` alone, before the `animated-comic` `termEvents` adapter exists. The `hud-sm-shorts` integration path is therefore not extra work bolted on at the end; it is the first way the primitive is exercised, because `termTimeline` is simpler than the IR adapter. Build and test the primitive against `termTimeline` (in the viz harness, §8.4), then build the `animated-comic` `termEvents` → `termStates` adapter, then wire the speech driver. This ordering also satisfies §9.3's hud-render-identical bar naturally — hud's path is proven before the comic's.

---

## 7. The `PaperToEpisode` manager agent

### 7.1 Architecture

`PaperToEpisode` is a manager agent in the Sovereign Agent Architecture — discretion over which limbs to invoke and in what order. Not a single LLM call; a sequenced pipeline with intermediate artifacts Rod can inspect and modify. Each limb is a CLI tool parsing arguments with `@sa/render-cli`'s `arg()`/`flag()`.

```
Commander's Intent (Rod)
        │
        ▼
PaperToEpisode (manager)
        │
        ├─► QuackPaperFetch     (limb: pull arXiv source)
        ├─► LatexParser         (limb: parse LaTeX to AST)
        ├─► PaperStructurizer   (limb: identify sections, contributions, key results)
        ├─► NarrativeMapper     (limb: paper-flow → episode-flow)
        ├─► DialogueGenerator   (limb: episode-flow → three-character dialogue)
        ├─► EquationExtractor   (limb: identify equations + term-binding candidates + insert \term macros)
        ├─► FigureTranslator    (limb: paper figures → diagram primitives or sticker treatments)
        ├─► MomentComposer      (limb: assemble moment-format YAML)
        └─► EpisodeValidator    (limb: lint + render-check)
                │
                ▼
        Draft episode YAML  →  Rod edits  →  Ships
```

Each limb has a single deterministic job. The manager has discretion over re-invocation when intermediate artifacts fail validation.

### 7.2 The narrative transformation phase

The most intellectually load-bearing step. Mechanical translation produces faithful-but-boring episodes.

**Input:** paper structure (abstract → intro → related work → method → experiments → discussion) plus Rod's Commander's Intent (which contribution to emphasize, target audience level, episode length target).

**Output:** episode skeleton in the Mator-Rod-Quackster narrative shape:

1. **Hook** — Mator brings naive confusion from the paper's motivating problem.
2. **Pivot** — Rod takes the problem seriously, proposes the paper's framing.
3. **Build** — Rod walks the contribution. Mator interrupts with implementation questions. Equations, diagrams, code, tables enter here. The visually-dense section.
4. **Edge** — Quackster delivers the deadpan disruption. Rod=theory, Mator=implementation, Quackster=edge case.
5. **Payoff** — Rod restates the contribution memorably. The `pull-quote-card` primitive lands.
6. **Resolution** — return to Mator, now seeing the original problem differently.

**Cut aggressively.** ~30 pages → ~5 minutes. The Commander's Intent prompt instructs: cut related work entirely, cut all but the single most striking result, compress proofs to their key step, expand the one insight that justifies the paper.

**Preserve faithfulness on notation.** Equations appear with original notation. `EquationExtractor` inserts the `\term` macros (§10.9); term-binding ensures notation is mentioned in dialogue at the right moments.

### 7.3 Limb specifications (sketch)

- **`QuackPaperFetch`** — arXiv ID → `.tar.gz` source. Exists in QuackVerse or trivial to add.
- **`LatexParser`** — `.tex` → structured AST. Use an existing library (`unified-latex` or `latex2json`); do not write from scratch.
- **`PaperStructurizer`** — AST → outline with section roles, equation list, theorem/lemma list, figure list, key-result identification. Mostly LLM over the parsed AST.
- **`NarrativeMapper`** — outline + Commander's Intent → six-beat skeleton. Pure LLM, structured prompt.
- **`DialogueGenerator`** — skeleton → three-character dialogue. Pure LLM with per-character voice prompts (version-controlled prompt assets).
- **`EquationExtractor`** — identifies equations to include, proposes term-binding candidates, inserts `\term{id}{glyphs}` macros into the LaTeX, suggests reveal modes. Mostly LLM with rule-based fallbacks.
- **`FigureTranslator`** — per figure: redraw as a diagram primitive (preferred), use sticker treatment (fallback), or omit.
- **`MomentComposer`** — assembles moment-format YAML from prior artifacts. Largely mechanical.
- **`EpisodeValidator`** — runs the episode linter, attempts a render, surfaces failures to the manager. Use `@sa/render-cli`'s `levenshtein`/`closestMatch` for "unknown primitive `equaton` — did you mean `equation`?" suggestions.

### 7.4 Commander's Intent prompt structure

```
arxiv: 2502.18600
emphasize: the QA-based eval framework
audience: AI engineers, not academics
length: 5min target
tone: paper-walkthrough with two production-engineering edge cases from Quackster
constraints: include the main results table, skip related work, compress §2 setup
```

The agent runs the pipeline, produces a draft, returns a `RunID` and an artifact path in the `.quack/` store. Rod opens the YAML, edits the dialogue, ships.

---

## 8. House-style spec (Phase A deliverable)

A separate document — `house-style.md` plus token additions — but its outline is part of this SOW because nothing downstream proceeds without it.

**Reconciliation note:** the `viz` primitives already import `colors`/`fonts` from `packages/render-remotion/src/tokens`. Phase A extends that module — no parallel token source. If a standalone `house-style.tokens.json` is wanted as an authoring artifact, it must generate (or be generated into) `render-remotion/src/tokens` so there is exactly one runtime source. Named motion timings are thin wrappers over `@sa/motion` easings — Phase A does not hand-code curve math.

### 8.1 Required sections

- **Typography:** primary face for dialogue/captions (Space Grotesk per prior proposal — confirm), secondary face for code/notation (mono — specify), tertiary face for headers/quote-pulls. Sizes xs/sm/md/lg/xl. Line-height, letter-spacing.
- **Color tokens:** semantic names → hex. Reserved: `insight` = Atomic Orange (`#E8621A`), `theory-line` = Retro Teal (`#3D9990`), `surface-warm` = Card Cream (`#F5F1E8`). New tokens: equation-dim, equation-rest, equation-highlight, theorem-border, definition-fill, algorithm-line-current, terminal-cursor, dashboard-alert. These extend `render-remotion/src/tokens`.
- **Motion timings:** named easings — `entry-confident` (quintic-out 350ms), `dwell` (800–2000ms range), `exit-soft` (quartic-in 250ms), and `term-rest-delay` (the delay before a highlighted term eases back to rest — nominally 800ms; §6.2 references this name, not a raw number). Every primitive's entry/exit references named timings. Each maps to an `@sa/motion` function; "quintic-out" requires adding `easeOutQuint` to `@sa/motion` — a Phase A task.
- **Box styles:** corner radii, border weights, shadow tokens for theorem/definition/algorithm/code/sticker frames. Sticker treatment specifies rotation range, border weight, shadow offset. Document the `definition-card` vs `definition-box` distinction here: `definition-card` (§4.1) is a lightweight, transient sliding card for a quick gloss during dialogue; `definition-box` (§4.3) is the formal, persistent, arXiv-styled boxed definition. Different box styles, different lifetimes, deliberately both exist.
- **Layer opacity rules:** ambient 0.30–0.50 (existing convention), furniture 0.85–1.0, characters 1.0, overlays 1.0, diagrams 1.0. Camera moves preserve these.

### 8.2 Acceptance for Phase A

The spec is acceptable when a third party can read it and consistently style a new primitive from scratch without consulting Rod. Additionally: the one refactored primitive (§9.1) renders identically in both `animated-comic` and `hud-sm-shorts` after switching to token consumption.

### 8.3 The `--discovery` doc format

The pedagogical mandate requires every primitive to be self-documenting. Revisions 1–2 mandated `--discovery` without defining it. Phase A pins the format:

- Every primitive ships a sibling `<primitive>.discovery.md` file colocated with its source (e.g. `viz/notation/equation.discovery.md`).
- The file has four fixed sections: **What it is** (one paragraph), **When to use it** (and when not), **Params** (table: name, type, default, meaning), **Composes with** (which other primitives it is typically combined with, and any it conflicts with).
- A single CLI tool, `viz-discovery` (a `@sa/render-cli`-based script), takes a primitive name and prints its `.discovery.md` to stdout — this is the `--discovery` surface for primitives (which, being React components, have no CLI flag of their own). `viz-discovery --list` enumerates all primitives.
- `viz-discovery --audit` (run in `verify.sh`) fails if any primitive in the §4 catalog lacks a `.discovery.md` or its required §8.4 test coverage.

This makes the pedagogical mandate a checkable build artifact, not an aspiration.

### 8.4 Test deliverables — corpus and harness (Revision 4, rewritten)

Revisions 1–3 referred to "the test corpus" as a single artifact and placed it, including the shared-primitive examples, inside `packages/animated-comic/test-corpus/` as moment-format `.md` fragments. That conflates two different things, and one of them cannot live there: **`hud-sm-shorts` does not consume the moment-format.** A moment-format fragment can exercise a primitive's `termTimeline` code path, but doing so from within `animated-comic` is still a comic test simulating hud's driver — it is not a hud-context test, and it cannot live in a hud bundle. Revision 4 splits this into **two owned deliverables**:

**(a) The moment-format corpus — `packages/animated-comic/test-corpus/`.**
A directory of moment-format `.md` fragments. Its job is to exercise the **grammar and the compiler**: the new moment fields (§3.1), term-binding syntax (§3.2), the IR tracks (§3.3), `furnitureEvents`, the `parse-speech-terms` / `parse-latex-terms` passes (§5.1), and the `animated-comic` speech driver (§6A.2). Each grammar feature and each `animated-comic`-homed primitive (furniture §4.2, diagrams §4.4, `paper-spine`) gets at least two corpus moments — one minimal, one exercising the full parameter surface. A `make render-corpus` target (a `@sa/render-cli` job) renders every corpus moment to a still grid for visual review.

**(b) The viz primitive harness — `packages/render-remotion/src/viz/__harness__/`.**
A product-neutral harness that renders a shared `viz` / `viz/notation` primitive **directly from a props object** — storybook-style — with no moment-format and no product context. Its job is to exercise the **shared primitives themselves**, including both §6A drivers: a harness case can pass an `equation` a `termTimeline` (the hud-style driver) or a pre-computed `termStates` map (the comic-style driver) and assert the render. Every shared primitive (the four extended §4.1 primitives, the six new §4.1 primitives, and all §4.3 notation primitives) gets at least two harness cases — one minimal, one full-surface — plus, for notation primitives, one case per §6A driver. A `make render-harness` target renders every harness case to a still grid.

**Why the split matters.** The corpus proves the grammar; the harness proves the primitives. The harness lives in `render-remotion` because that is where the shared primitives live and where their only honest "both products" test can run — it depends on neither `animated-comic` nor `hud-sm-shorts`. The §9.3 hud-render-identical bar is then verified separately and properly: by re-rendering actual pre-existing `hud-sm-shorts` compositions, not by a moment-format fragment pretending to be a hud post.

**Phase A** creates both directories, both render targets, the `viz-discovery --audit` wiring that checks them, and the seed content for the four already-existing `viz` primitives (harness cases) — there is no existing grammar feature to seed the corpus with, so the corpus starts as the directory + target + a README defining the fragment format. Each later phase adds corpus and/or harness content for what it introduces, as part of that phase's definition-of-done.

---

## 9. Acceptance criteria

### 9.1 Per-phase

- **Phase A:** spec doc + token additions checked into `render-remotion/src/tokens`; `easeOutQuint` (and any other missing curve) added to `@sa/motion` with the package staying React/Remotion-free and tsx-importable; the `--discovery` format pinned and the `viz-discovery` CLI working (`--list`, `--audit`); **both** test deliverables created per §8.4 — the moment-format corpus directory + `render-corpus` target + format README, and the viz harness directory + `render-harness` target + harness cases for the four existing `viz` primitives; §10.9 (LaTeX engine) resolved and documented; the `@sa/render-remotion/viz/notation` subpath stubbed in the package `exports` map so Phase D has a home to build into; one existing primitive (e.g. `frameCaption`) refactored to consume tokens with no render regression in either consuming product.
- **Phase B:** ten text/overlay primitives available in `@sa/render-remotion/viz` (four extended, six new); each has a `.discovery.md` and ≥2 harness cases; episode 001 re-rendered with ≥3 new primitives integrated; visual diff reviewed and approved; every `hud-sm-shorts` composition still renders identically (§9.3) — the four extended primitives' new params optional with behaviour-preserving defaults.
- **Phase C:** six furniture primitives implemented in `animated-comic`; `lab-default` preset renders with whiteboard + terminal + plant + dashboard populated; authored `furnitureEvents` fire correctly synchronized to speech in test moments; corpus moments added.
- **Phase D:** notation primitives implemented behind `@sa/render-remotion/viz/notation` (except `paper-spine` in `animated-comic`); the `equation` primitive built driver-agnostic and verified against `termTimeline` first in the viz harness (§6A.3, §8.4); the `animated-comic` `termEvents` → `termStates` adapter built and the speech driver wired; term-binding compiler passes (`parse-speech-terms`, `parse-latex-terms`) pass 100% of corpus binding cases and run React/Remotion-free under `tsx`; equation with three bound terms renders correctly with all four reveal modes under both drivers; word-alignment TTS provider integrated; the LaTeX engine and its font assets are confined to the `viz/notation` subpath (a bundle importing only `@sa/render-remotion/viz` does not pull KaTeX — verified); harness cases and corpus moments added.
- **Phase E:** Motion Canvas compositing pipeline operational as a `@sa/render-cli` job type; six diagram primitives implemented; cache invalidation works; `--rebuild-diagrams` triggers a full rebuild; one full diagram-rich episode produced end-to-end; corpus moments added.
- **Phase F:** `PaperToEpisode` pipeline operational; `EquationExtractor` correctly inserts `\term` macros; produces a shippable draft for each of five test papers (list fixed at the start of Phase F); narrative transformation evaluated against Rod's manual edits to measure agent-vs-human delta.

### 9.2 End-to-end acceptance

Complete when: Rod gives `PaperToEpisode` an arXiv ID and Commander's Intent prompt, receives a draft episode YAML, makes ~30 minutes of dialogue edits, and ships a 5-minute episode visually polished enough to show an Anthropic developer-relations contact without apology.

### 9.3 Cross-cutting acceptance

Inherited from the Shared Package Extraction SOW and binding throughout:

- **Render-identical for the other product.** No change in this SOW may alter `hud-sm-shorts` output for its **existing** compositions. Any `viz` primitive change is verified with a before/after render diff of representative pre-existing `hud-sm-shorts` compositions — not a moment-format fragment, the actual hud compositions. The bar is byte-identical where achievable; visually-identical with a justified, reviewed diff is the fallback for legitimate float-precision or font-hinting changes from token refactoring. (Note: hud gaining new equation/notation displays is new capability, not a regression — the render-identical bar covers compositions that existed before this SOW.)
- **tsx-safety preserved.** `@sa/motion`, `@sa/render-cli`, and the new compiler passes built on them stay free of React/Remotion in their import graph and importable under `tsx`. A smoke test in the delivery's `verify.sh` asserts this.
- **`viz` stays SVG-asset-free.** No new `viz` or `viz/notation` primitive imports a `.svg` asset file. (KaTeX's `woff2` fonts are a distinct, explicitly-accepted asset class scoped to `viz/notation` — see §10.9.)
- **Bundle-weight isolation (Revision 4).** A bundle that imports only from `@sa/render-remotion/viz` must not pull the LaTeX engine. This is verified as part of Phase D's definition-of-done.

---

## 10. Open questions and decisions needed from Rod

### 10.1 TTS word-alignment provider

The current audio pipeline's TTS provider must expose word-level timestamps for term-binding in production. **Decision needed:** confirm support, or identify a replacement. Phase D blocker; if a provider switch is needed, it must happen before Phase D.

### 10.2 Motion Canvas vs. TS-native-on-Remotion for diagrams

The SOW commits to Motion Canvas for diagram primitives because not-building is faster. **Decision needed:** confirm comfort with the compositing seam (Motion Canvas renders MP4 → embedded as `<Video>`, orchestrated as a `@sa/render-cli` job). The alternative is rebuilding in Remotion-native TS — slower, seamless. The argument for Motion Canvas is purely build-velocity.

### 10.3 Brand tokens beyond the existing palette

Partially resolved: the `viz` primitives consume `colors`/`fonts` from `render-remotion/src/tokens`, so the home is settled — Phase A extends that module. **Still needed from Rod:** the mapping of prior-proposal color names (Retro Teal, Card Cream, Atomic Orange) to existing palette tokens, or sign-off to add the new named tokens in §8.1.

### 10.4 Sticker treatment for paper screenshots

Sponsor-grade content increasingly avoids screenshots in favor of redrawn diagrams. Sticker treatment is preserved as a fallback for figures that cannot be redrawn. **Decision needed:** is Rod comfortable with sticker treatments appearing in some episodes, or a hard rule "no screenshots — redraw or omit"? The pipeline supports both; the question is policy.

### 10.5 Character voice prompts in version control

`DialogueGenerator` depends on stable voice prompts for Rod, Mator, Quackster. **Decision needed:** Rod authors v1 as Phase F input — ~one page per character (example dialogue, characteristic phrasings, things-they-never-say). Worth doing as a small standalone effort before Phase F.

### 10.6 Cadence assumption

This SOW assumes **~14.5–15.5 weeks** of focused execution (Revision 3 estimated ~14–15; Revision 4 adds ~1 week, all in the Phase A correction from ~4 days to ~1.5 weeks — see the Revision 4 budget note in §2). **Decision needed:** is that compatible with Why Your Agents Fail Office Hours running weekly and the Sovereign Agent Architectures v1 timeline? If not, which phases compress? Phase E compresses most easily (four diagram primitives instead of six). Phase F is hardest to compress — the narrative transformation layer is where most of the value lives. **This question is unanswered as of Revision 4 and should be resolved before handoff to an implementing Claude, not discovered mid-build.**

### 10.7 Primitive placement — resolved for text/overlay and notation, open for furniture/diagrams

**Resolved:** text/overlay primitives (§4.1) are shared, in `@sa/render-remotion/viz`. Notation primitives (§4.3) are shared, behind the new `@sa/render-remotion/viz/notation` subpath (Revision 3 made them shared; Revision 4 gave them their own subpath so the LaTeX engine does not burden notation-free bundles — see §10.9). `paper-spine` is the one notation-catalog exception (narrative-walkthrough-specific, `animated-comic`).

**Still open:** furniture (§4.2) and diagram (§4.4) primitives are placed in `animated-comic`. **Decision needed:** confirm, or, if Rod foresees a near-term hud need for them, decide to build SVG-asset-free in `viz` from the start. Furniture is very likely correctly placed (a hud short has no persistent lab room). Diagrams are the more plausible future promotion — flag for revisit if hud's paper coverage deepens.

### 10.8 Deferred items from the extraction SOW

Three small items the extraction SOW left open. **Decision needed:** clear them in Phase A or keep as separate fixes:

- `eslint.config.mjs` — two manual entries pending (a STRICT-project entry for `@sa/motion`; a Node-globals block for `@sa/render-cli`'s `.mjs`).
- `hud-sm-shorts/tsconfig.json` — a pre-existing `rootDir` editor warning (`../../content-collections.ts` above `rootDir`). CLI typecheck green; editor-only.
- `TerminalCard` / `CodeSnippet` consolidation — Phase B §4.1 folds this in (make `code-snippet` canonical, keep `TerminalCard` as a back-compat alias).

### 10.9 LaTeX rendering engine + term-addressability (Phase A decision, Phase B/D blocker)

The `equation` primitive (and any notation primitive with addressable terms) requires a LaTeX rendering engine. Revisions 1–2 never specified one. The choice is constrained on **four** axes and must be resolved in Phase A:

1. **Term-addressability.** Term-binding (§6, §6A) requires individual terms to be addressable, stylable render nodes. A flat SVG render with no per-glyph structure cannot support this. The engine must produce a queryable structure (a DOM tree, or an SVG with stable per-term group ids).
2. **The authoring mechanism is the `\term{id}{glyphs}` macro.** Bound terms are wrapped in the LaTeX source: `\term{loss}{L}`. This is decisively better than string-matching a `terms`-map key against the rendered output (which fails on repeated glyphs, glyphs inside `\text{}`, and compound multi-glyph terms like `λΩ` — see §6.2, where `query` appears twice and both occurrences must highlight). The chosen engine must let `\term` be defined as a macro that wraps its second argument's rendered output in an addressable, stylable node carrying the id from its first argument. `EquationExtractor` (§7.3) inserts these macros automatically; hand-authored equations include them directly.
3. **SVG-asset-free.** Per §0.5 and §9.3, a `viz` primitive must not import `.svg` asset files. The engine must render to DOM (CSS-stylable) or to inline SVG emitted at runtime — never to a build-time `.svg` asset.
4. **Bundle-weight isolation (new in Revision 4).** The engine and its assets must be confined to the `@sa/render-remotion/viz/notation` subpath, so that a bundle importing only `@sa/render-remotion/viz` (a dialogue-only episode, a notation-free hud short) does not pay for the LaTeX engine. The notation primitives are a distinct subpath precisely to make this enforceable; the engine must be a normal module dependency that tree-shakes cleanly along that subpath boundary.

**Recommended direction (for Rod / Phase A to confirm): KaTeX.** It renders to a DOM tree (term nodes are queryable and CSS-stylable, satisfying axes 1 and 3), it is fast enough for per-frame Remotion rendering, and a `\term` macro is straightforward to define via KaTeX's macro support — the macro wraps its content in a `\htmlClass`/`\htmlId`-tagged span the primitive then styles per `termStates`. MathJax is the alternative (also DOM-capable) but heavier per-render. A pre-rendered flat-SVG approach is rejected — it fails axis 1.

**KaTeX's asset footprint (Revision 4 — explicit).** "SVG-asset-free" (axis 3, §9.3) is about `.svg` *import* statements; it does not mean "zero assets." KaTeX adds a `katex` runtime dependency to `@sa/render-remotion/package.json` and ships a set of `woff2`/`ttf` math fonts that must be bundled by **both** products' webpack configs for notation to render. This is an accepted, deliberate cost — it is the price of real LaTeX — but it is a real change to both `animated-comic` and `hud-sm-shorts` build configs and must be called out in the Phase D deliverable's `install.sh` as a config change (flagged, not silent, per the extraction conventions). Confining KaTeX to the `viz/notation` subpath (axis 4) ensures the *JS* weight is opt-in; the *font* assets are loaded only when a notation primitive actually mounts.

**Note — two LaTeX paths.** Phase E's Motion Canvas diagrams may also need rendered math (labels on an `architecture-diagram`). Motion Canvas has its own LaTeX support. This SOW accepts two LaTeX paths — the `viz/notation` `equation` primitive (KaTeX-or-equivalent, Remotion-native, term-addressable) for inline equations, and Motion Canvas's native LaTeX for diagram labels — because they serve different layers and unifying them would couple the Remotion and Motion Canvas stacks. Phase E implementers must not reinvent the `viz/notation` equation renderer; if a diagram needs a term-addressable equation (rare), composite the `viz/notation` `equation` as an overlay rather than rendering it inside the Motion Canvas scene. Diagram labels (non-addressable) use Motion Canvas's native LaTeX. Document this boundary in the Phase E `--discovery` docs.

---

## 11. Out-of-band notes for the implementing Claude

- This is post-v1. Do not start until v1 (the 6-week pipeline, episode 001 reproduction) is shipped and stable.
- The Shared Package Extraction SOW is a hard prerequisite and it is complete (branch `feat/52-shared-package`). `@sa/motion`, `@sa/render-cli`, `@sa/render-remotion/viz` exist, are wired, and pass `verify.sh`. Build on them; do not recreate them.
- **Phase A is a hard gate.** Do not begin Phase B before the house-style spec, token additions, the `--discovery` format + `viz-discovery` CLI, **both** test deliverables (§8.4 — moment-format corpus and viz harness), the `viz/notation` subpath stub, and the §10.9 LaTeX-engine decision are all checked in and approved.
- The pedagogical mandate is a checkable artifact: every primitive ships a `<primitive>.discovery.md` (§8.3) and `viz-discovery --audit` enforces it against the §8.4 test coverage.
- The headless company doctrine applies. `PaperToEpisode` is a manager agent invoking limbs; not a single LLM call. Each limb is independently testable, single-purpose, parses CLI args via `@sa/render-cli`.
- Atomic Orange (`#E8621A`) is reserved for the insight treatment. Do not use it elsewhere.
- The grammar must be backward-compatible. Existing `animated-comic` episodes (including the episode 001 showcase) and all pre-existing `hud-sm-shorts` compositions must render unchanged — `viz` is shared.
- **Notation primitives are shared, behind their own subpath.** They live at `@sa/render-remotion/viz/notation`, are SVG-asset-free, expose the §6A two-driver `termStates` interface, and confine the LaTeX engine to that subpath. Build them driver-agnostic, test against `termTimeline` first (in the viz harness), then wire the `animated-comic` speech driver. Do not embed the IR or TTS dependency in the shared primitive, and do not put notation in the `viz` barrel.
- The two test deliverables are not the same thing. The moment-format corpus (`animated-comic`) tests the grammar and compiler; the viz harness (`render-remotion`) tests the shared primitives. The hud-render-identical bar (§9.3) is verified against real hud compositions, not corpus fragments.
- `@sa/motion` and `@sa/render-cli` must stay React/Remotion-free and tsx-importable. New compiler logic goes in `@sa/render-cli` or `animated-comic`'s IR pipeline — never Remotion-rendering code in `render-cli`.
- New `viz` / `viz/notation` primitives must be SVG-asset-free. KaTeX's `woff2` fonts are a distinct accepted asset class scoped to `viz/notation`; flag the webpack-config change for both products in the Phase D `install.sh`.
- §10.6 (cadence) and §10.9 (LaTeX engine) should both be resolved before this is handed to an implementing Claude — 10.9 because Phase A cannot complete without it, 10.6 because the implementer should not inherit an unconfirmed ~15-week plan.

### 11.1 Delivery conventions to reuse

The Shared Package Extraction deliverable established conventions this SOW's deliverables should match:

- **Single-directory tarball** — everything inside `payload/`; extracting at the repo root adds exactly one untracked entry.
- **`install.sh`** — phase-structured, idempotent, reversible (`<file>.bak` on first run only), fail-loud (a Node patcher throws on any drifted anchor and writes nothing), network-free, deletes its own tarball on success.
- **`verify.sh`** — read-only, network-free; runs tsx-safety smoke tests, `viz-discovery --audit`, the bundle-weight-isolation check (§9.3), and static checks; documents the manual render-diff acceptance step.
- **Config edits** are surgical and anchored; hand-tuned config files (`eslint.config.mjs`, the two products' webpack configs for the KaTeX font assets) are flagged for manual application, not edited silently.
- **New shared packages / subpaths** ship a `package.json` `exports`/`types` map entry so they resolve via the workspace symlink in every tsconfig — the `viz/notation` subpath gets its own `exports` entry.
- **Acceptance bar:** every pre-existing composition in both products renders identically (byte-identical where achievable; visually-identical with a justified diff as the reviewed fallback) before and after.

# SOW: Visual Grammar Extension for arXiv-Grade Episodes
**Revision 5 — reconciled with the completed comic-package split**
**Sovereign Agents monorepo · `packages/comic-episodes` + `packages/comic-slides` + `packages/render-remotion` · Post-v1 §12–§14 consolidated**

---

## Revision history

- **Revision 1** — authored before the Shared Package Extraction landed; described all primitives as net-new work inside `packages/animated-comic`.
- **Revision 2** — reconciled with the completed extraction (`@sa/motion`, `@sa/render-cli`, `@sa/render-remotion/viz`); reframed Phase B as "extend four, build six"; added `▸ Status / Home` lines; propagated the SVG-asset-free constraint.
- **Revision 3** — reclassified the notation primitives as shared; added §6A (the two-driver `termStates` interface), §10.9 (LaTeX engine + `\term` macro), §8.3 (`--discovery` format), §8.4 (test corpus as an owned deliverable).
- **Revision 4** — closed two structural gaps and corrected a budget: the test-harness split (§8.4), notation moved behind its own subpath (§4.3, §10.9, §0.5), Phase A re-budgeted (§2, §10.6).
- **Revision 5 (this document)** — reconciled with the completed comic-package split. The monolithic `packages/animated-comic` no longer exists; its source has been split along the pipeline boundary into `@sa/comic-slides` (Pipeline A, slide-format protocol rendering — shared compositions, schemas, web embed) and `@sa/comic-episodes` (Pipeline B, moment-format episode rendering — dispatchers, timeline, IR compiler), with `@sa/comic-primitives` and `@sa/comic-ids` underneath both. Verified pixel-identical to baseline across three aspect ratios on both pipelines. This SOW's work targets `@sa/comic-episodes` — the moment-format compiler and episode-shaped primitives now live there. `@sa/comic-slides` enters as the dependency that `@sa/comic-episodes` imports from for shared compositions and types. Changes are mechanical (path strings) plus one structural addition (§0.5 expansion) plus one subtle expansion of the render-identical bar (§9.3 now covers two pre-existing render surfaces in the comic packages, not one). Phase structure, primitive catalog, acceptance criteria, KaTeX decision, `viz/notation` subpath design, and budget are all unchanged from Revision 4.

Everything from Revision 4 not contradicted above is preserved.

---

## 0. Context and motivation

### 0.1 What problem this solves

The v1 animated-comic pipeline produces episodes with three characters talking in front of an atmospheric background. This is good. It is not yet sponsor-grade, and it is not yet sufficient to convert dense technical source material — arXiv papers, framework documentation, code repositories — into episodes at the visual density needed for a daily Kurzgesagt-tier output cadence.

The deficit is structural, not stylistic. The current grammar has two text primitives (edge-style `frameCaption`, center `overlayText`), both static and single-line. It has no notation primitives, no diagram primitives, no ambient frame furniture, and no mechanism for synchronizing on-screen visual emphasis to specific words in spoken dialogue. The frame outside the character zone is doing nothing.

### 0.2 Design constraint: the arXiv paper

The organizing design constraint is: the grammar must be expressive enough that a notation-heavy arXiv paper can be reliably translated into a polished episode by a Claude-driven agent pipeline. If the grammar handles equations, theorems, algorithms, results tables, architecture diagrams, and citations as first-class primitives, it handles everything below that ceiling for free.

This inverts the failure mode of asking Claude to generate raw SVG or anime.js: making the target format more structured and semantic than the input flips Claude's reliability from hit-and-miss to predictable. LaTeX is already semantic; the DSL becomes a typed schema; the agent's job becomes filling slots correctly.

### 0.3 Where this sits in the post-v1 plan

This consolidates the former addendums §12 (animated text primitives), §13 (frame furniture vizlets), §14 (concept vizlets via Motion Canvas) into one grammar extension, sequenced after §11 (stochastic motion). It is post-v1: it begins after the 6-week v1 plan reaches episode 001 reproduction and the moment-format compiler is stable. ("The moment-format compiler" now lives in `@sa/comic-episodes`; see §0.5.)

The three former addendums share a single compiler architecture, a single set of speech-event synchronization mechanics, and a single house-style spec. Building them sequentially would re-architect the same plumbing three times.

### 0.4 What this SOW supersedes

The earlier "Sovereign Intelligence Report" proposal is partially carried forward, partially superseded:

- **Carried forward:** Nuclear Retro-Futurist brand grounding (palettes atomic, blueprint, lounge, solar_radiance; variants drift-field, diamond-wave-lattice, marble-atmosphere, gradient-atmosphere), character-role mapping (Rod=theory, Mator=implementation, Quackster=edge case) as the spine of the narrative transformation prompt, sticker-treated screenshot pattern, Ken Burns micro-zoom as a named camera move, Atomic Orange as the standardized "insight" highlight token, layer-architecture performance discipline.
- **Superseded:** "Translate math into Visual Notation gauges" — replaced by real LaTeX-faithful equations with term-binding. The coarse `ScientificReport` primitive — replaced by fine-grained composable primitives.

### 0.5 Foundation already in place

Two prior pieces of structural work landed before this SOW begins. Both are complete on `feat/52-shared-package`, both passed verify gates, both are hard prerequisites. Do not rebuild any of this.

#### 0.5.1 The Shared Package Extraction

Shipped three packages of foundation code:

**`@sa/motion`** (`packages/motion`) — pure animation math. Zero React, zero Remotion, zero dependencies, tsx-importable, ships a `package.json` `exports` map. Exports: `clamp01`, `easeOutCubic`, `easeInOutCubic`, `easeOutBack`, `easeOutElastic`, `easeOutBounce`, `easeOutSpringAnticipate`, `lerpClamp`, `interpolateEased`, `lerp`, `remap`, `analyticalSpring`, type `SpringConfig`. Single source of easing truth. Gap: the catalog uses "quintic-out" (§8.1) and `@sa/motion` tops out at cubic, so Phase A adds `easeOutQuint` (and any other missing curve) to `@sa/motion`, not locally.

**`@sa/render-cli`** (`packages/render-cli`) — Node-only (`.mjs`) render orchestration. Zero React/Remotion, tsx-safe, ships an `exports` map with subpaths (`.`, `./args`, `./paths`, `./levenshtein`, `./render-loop`). Exports: `arg`, `flag`, `levenshtein`, `closestMatch`, `makePaths`, `packageRootFromRenderScript`, `runJobs`, `stagePropsFile`. Every new CLI surface in this SOW — compiler passes, new flags, `PaperToEpisode` limbs, Motion Canvas headless-render orchestration — uses this package.

**`@sa/render-remotion/viz`** (`packages/render-remotion/src/viz`) — a subpath of the existing `@sa/render-remotion` package. The shared, format-neutral visual layer both video products consume. It already contains:

- Eight Remotion-bound motion hooks (`motionHooks.ts`): `useSceneFrame`, `useStagger`, `useStaggerBlur`, `useBlurIn`, `useImpact`, `useWipe`, `useDrift`, `useRise`.
- Format-neutral primitives (`primitives.tsx`): `AccentBar`, `CategoryLabel`, `Hairline`, `BulletList`, `PullQuote`, `SectionHeading`, `AnimatedCounter`, `TerminalCard`, helper `buildTypeTimings`. These import `colors`/`fonts` from the sibling `render-remotion/src/tokens` module.
- Generalised vocabulary aliases named for this SOW: `ValueCounter` (= `AnimatedCounter`), `BulletReveal` (= `BulletList`), `QuotePull` (= `PullQuote`), `CodeSnippet` (= `TerminalCard`).

`viz` is shared. `hud-sm-shorts` consumes it through its `scenes.tsx` / `sceneHooks.ts` re-export shims. Every change to a `viz` primitive is governed by the extraction SOW's acceptance bar — `hud-sm-shorts` compositions must continue to render identically. New primitive parameters must be additive and optional, with defaults that reproduce current behaviour.

`viz` carries a hard inherited constraint: **`viz` primitives must not import `.svg` asset files.** `hud-sm-shorts` (webpack `svgo:false`) and the comic packages (`svgo:true`, inherited from the original animated-comic webpack config and preserved in `@sa/comic-slides` and `@sa/comic-episodes`) process SVG differently, so any primitive needing vector art renders it procedurally / as runtime-emitted inline SVG. This shapes the §4 placement decisions and the §10.9 LaTeX-engine choice.

**Subpath structure.** `viz` is itself a subpath of `@sa/render-remotion`; the extraction established subpaths as the unit of separation. This SOW extends that: the LaTeX-heavy **notation** primitives go behind a *further* subpath, `@sa/render-remotion/viz/notation`, so that the LaTeX engine and its font assets are only pulled into bundles that import notation. The plain text/overlay primitives stay at `@sa/render-remotion/viz`. See §4.3 and §10.9.

#### 0.5.2 The Comic Package Split (new in Revision 5)

The monolithic `packages/animated-comic` no longer exists. Its source was split along the pipeline boundary into four packages, all on the same `feat/52-shared-package` branch:

| Package | Pipeline | Contents |
|---|---|---|
| `@sa/comic-ids` | shared | Stable string-typed identifiers (slugs, role keys). Pure types + literal unions. |
| `@sa/comic-primitives` | shared | Pure data primitives (rendering-types, time math, shared schemas). Depends on `@sa/comic-ids`. |
| `@sa/comic-slides` | Pipeline A (slide-format) | Compositions (`BubbleNode`, `CharacterNode`, `ComicCover`, `ComicSlide`, helpers including `animation.ts`, `layout.ts`, `assetRegistry.ts`, `characterKinematics.ts`, `musicCredits.ts`), schemas (`ProtocolData`), Remotion `root.tsx`, registry, web embed (`WebComicCarousel`), Pipeline A render scripts (`render.mjs`, `extract-protocol.mjs`, `preflight.mjs`, `produce-report.mjs`, `still.mjs`, `paths.mjs`). Depends on `@sa/comic-primitives`. |
| `@sa/comic-episodes` | Pipeline B (moment-format) | Dispatchers (`Character`, `Camera`, `Music`, `Captions`, `Bubble`, `Ambient`, `Environment`, `Voice`, `Sfx`, `SfxText`, `SplitScreen`), timeline computation (`activeStateAtTime`, `cameraSpans`, `captionIntervals`, `characterStates`, `musicPlan`), helpers (`coverFromIR`, `ratioToDimensions`, `timeMath`), the `EpisodeComposition` + Remotion `episodeRoot.tsx`, episode components (`EpisodeCover`, `EpisodeOutro`), the moment-format IR compiler scripts (`extract-ir.mjs`, `render-v2.mjs`, `preflight-audio.mjs`). Depends on `@sa/comic-slides` (asymmetric DAG — Pipeline B reuses several Pipeline A compositions and the `ProtocolData` type). |

**Dependency graph (asymmetric DAG):**

```
@sa/comic-episodes → @sa/comic-slides → @sa/comic-primitives → @sa/comic-ids
                                                          ↘
                                             @sa/render-remotion/viz, @sa/motion, @sa/render-cli
```

**Two Remotion roots, separate webpack bundles.** `@sa/comic-slides` owns `root.tsx` (Pipeline A's Remotion compositions: `MemoryArchitecture-Full-1x1`, etc.). `@sa/comic-episodes` owns `episodeRoot.tsx` (Pipeline B's `EpisodeComposition`). Each package has its own `remotion.config.ts`. Webpack bundles are independent; assets that need to be bundled (e.g. KaTeX `woff2` fonts under §10.9) must be configured per package.

**Two compositions to preserve under §9.3's render-identical bar (new in Revision 5).** Pre-split, the bar covered "all `animated-comic` compositions." Post-split it covers BOTH: every `@sa/comic-slides` composition (Pipeline A protocol renders — episode 001 in three aspect ratios is the canonical reference) AND every `@sa/comic-episodes` composition (Pipeline B moment-format episode renders), PLUS the pre-existing `hud-sm-shorts` compositions. Any change to a `viz` primitive that touches code consumed by either comic package must verify against the relevant pre-existing renders. See §9.3.

**Render orchestration: `@sa/render-diagnostics`.** Capture-and-diff tooling that exercises both pipelines against a baseline. Pipeline A goes through `make animated-comic-render` (the Makefile targets retained their historical names; the body now points at `@sa/comic-slides`). Pipeline B is invoked directly with `cwd = packages/comic-episodes` via the diagnostics package's render-driver. Both produce `.mp4` output to `$SA_MEDIA_ROOT/renders/{comics,episodes}/<slug>/`. The capture + ffmpeg-framemd5 + pixel-adjudication harness is what proved the split was bit-identical to baseline and is what this SOW should use to re-verify after major Phase B/D changes that touch viz primitives.

**This SOW's work targets `@sa/comic-episodes`.** The grammar extension is to the moment-format. The compiler extensions extend the moment-format → IR pipeline (`extract-ir.mjs` and friends in `@sa/comic-episodes/src/render/`). The show-specific primitives this SOW introduces (furniture §4.2, diagrams §4.4, `paper-spine` from §4.3) live in `@sa/comic-episodes`. `@sa/comic-slides` enters the picture as the existing dependency from which `@sa/comic-episodes` already imports `BubbleNode`, `CharacterNode`, `ComicCover`, `SfxNode`, `SwapEffect`, `OutroSlide`, the composition helpers, and the `ProtocolData` type. No new work is planned in `@sa/comic-slides` by this SOW; preserving its render output (the Pipeline A protocol renders) is part of §9.3.

---

## 1. Scope

### 1.1 In scope

- Extension of the moment-format grammar with new fields, new tracks, and term-binding syntax in speech (`packages/comic-episodes`).
- A primitive catalog covering animated text/overlays, notation, ambient frame furniture, and diagrams. Placement is split (see §4): format-neutral text/overlay primitives extend `@sa/render-remotion/viz`; format-neutral notation primitives extend the new `@sa/render-remotion/viz/notation` subpath; furniture and diagram primitives are episode-specific and live in `packages/comic-episodes`.
- Compiler extensions: term parsing, speech-event synchronization, layer management, optional Motion Canvas compositing — built on `@sa/render-cli` for all CLI/orchestration surfaces, written against the moment-format compiler in `@sa/comic-episodes`.
- A house-style specification reconciled with the existing `render-remotion/src/tokens` module and `@sa/motion`, including the `--discovery` doc format (§8.3).
- Two test deliverables (§8.4): a moment-format corpus in `comic-episodes`, and a product-neutral viz primitive harness in `render-remotion`.
- The `PaperToEpisode` manager agent and its limbs.
- A `hud-sm-shorts` integration path for the shared notation primitives (§4.3, §6A, §9.3).
- `--discovery` documentation for every new primitive.

### 1.2 Out of scope

- Changes to character rendering, pose system, or expression mechanics (§11 territory).
- Live-action / non-Remotion compositing pipelines.
- Real-time interactive playback.
- Multilingual rendering (English-only; revisit later).
- Audio mixing, music beds, sound design beyond what the existing audio pipeline produces.
- Re-architecting `@sa/motion` / `@sa/render-cli` / `@sa/render-remotion/viz` / the four comic packages — this SOW extends them additively. The comic-package split is done; this SOW does not re-litigate the comic-episodes ↔ comic-slides boundary, restructure the asymmetric DAG, or promote anything between the two new packages.
- New `hud-sm-shorts` formats. Hud consumes the shared notation primitives within its existing five formats; adding a sixth format (e.g. a paper-summary format) is a separate, later effort.
- Notation in Pipeline A protocols. The slide-format protocols (`@sa/comic-slides`) do not currently use equations or other notation; if a future protocol needs notation, that's a separate effort (which would primarily involve adding KaTeX font config to `comic-slides/remotion.config.ts`).

### 1.3 Non-goals

- Not a general-purpose animation library — a constrained, named, composable set for this grammar.
- Not every episode visually maximal. The grammar must make dialogue-heavy episodes **cheap** (default ambient layer, no diagrams, light text, no LaTeX engine loaded) and notation-heavy episodes **possible**. Daily cadence depends on this ratio — and the §4.3 subpath split is what keeps the cheap path cheap.
- Not replacing the moment-format — extending it. Existing `comic-episodes` episodes must render unchanged, and so must every `comic-slides` protocol composition (Pipeline A) and every `hud-sm-shorts` composition, since all three products share `viz`. See §9.3.

---

## 2. Phasing

**Phase A — House-style spec + project scaffolding (gate, ~1.5 weeks).** Typography, color tokens, motion timings, box styles — reconciled with `render-remotion/src/tokens` (Phase A extends that module, not a parallel one) and with `@sa/motion` (named easings wrap `@sa/motion` functions; add `easeOutQuint` here). Pins the `--discovery` doc format (§8.3) and builds the `viz-discovery` CLI. Creates **both** test deliverables (§8.4): the moment-format corpus skeleton in `comic-episodes` and the product-neutral viz primitive harness in `render-remotion`, each with its render/audit target, and content for the four already-existing `viz` primitives. Resolves §10.9 (LaTeX engine) — Phase B/D's `equation` work cannot start until §10.9 is decided. Nothing downstream proceeds without Phase A.

*Budget note (Revision 4):* Revision 3 estimated ~4 days. That did not cover the spec, token work, the new `@sa/motion` curve, the `--discovery` format **and** the `viz-discovery` CLI, **two** test deliverables with their tooling and seed content, the `frameCaption` refactor, and the §10.9 decision write-up. ~1.5 weeks is the corrected estimate. The gate semantics are unchanged.

**Phase B — Text/overlay primitive set (~2 weeks).** Ten core animated-text primitives in `@sa/render-remotion/viz`. Four already exist (`BulletReveal`, `ValueCounter`, `QuotePull`, `CodeSnippet`) — extended additively; six are new. Pure Remotion-native. Every extension to the four existing primitives is verified to keep `hud-sm-shorts` AND `comic-slides` AND `comic-episodes` rendering identically for their pre-existing compositions.

**Phase C — Ambient frame furniture (~2 weeks).** Whiteboard, terminal, dashboard, sticky-notes, framed-posters, plant. Builds on §11's ambient-props infrastructure, extended to semantically-driven content. Default-on. Episode-specific — lives in `packages/comic-episodes` (§4.2).

**Phase D — Notation primitives + term-binding (~3.5 weeks).** Equation, theorem-box, definition-box, lemma-box, algorithm, proof-step, notation-glossary, citation-pop, paper-spine. The notation primitives are shared — they live behind `@sa/render-remotion/viz/notation` (§4.3, §10.9) — except `paper-spine`, which stays `comic-episodes`. Term-binding is the load-bearing mechanism (§6, §6A); the term-parsing and speech-event compiler passes are built on `@sa/render-cli` and extend the moment-format compiler in `@sa/comic-episodes`. Phase D is ~0.5 week larger than Revision 2 estimated because the notation primitives ship a two-driver interface (§6A) and a `hud-sm-shorts` integration path, not a single-product one.

**Phase E — Diagram primitives via Motion Canvas (~3 weeks).** Axes/plots, architecture-diagram, neuron/layer/network, data-table, comparison-bars, flowchart, stickered-figure. Motion Canvas integration as composited clip layer. Lives in `packages/comic-episodes`; the headless-render-and-cache orchestration extends `@sa/render-cli` (§5.3).

**Phase F — `PaperToEpisode` agent (~3 weeks).** Manager agent with the §7 limb set. Narrative transformation prompt. Evaluation harness against 5–10 papers. Each limb is a CLI tool built on `@sa/render-cli`.

**Total: roughly 14.5–15.5 weeks** of focused work (Revision 4 added ~1 week over Revision 3, entirely in the Phase A correction; see §10.6). Same order of magnitude as v1; treat the plan accordingly.

---

## 3. Grammar extension

The moment-format grammar belongs to `packages/comic-episodes`; the fields below extend it and its IR compiler (`extract-ir.mjs`, the materialization stages, and downstream `render-v2.mjs` consumption, all in `comic-episodes/src/render/`).

### 3.1 New top-level moment fields

```yaml
- id: explain-loss-function
  audio:
    kind: speech
    speaker: rod
    register: explainer
    text: "The {loss:L} balances {accuracy:Acc} against {complexity:λΩ}."
  visual:
    camera: hold
    layers:
      ambient: default
      furniture: lab-default
      foreground: equation-loss
  characters:
    - id: rod
      position: mid-left
      size: md
  overlays:
    - id: equation-loss
      kind: equation
      latex: "\\term{loss}{L} = \\term{accuracy}{\\text{CE}(y,\\hat{y})} + \\term{complexity}{\\lambda\\Omega(\\theta)}"
      terms:
        loss:       { color: insight }
        accuracy:   {}
        complexity: {}
      position: mid-right
      size: lg
      reveal: term-by-term
  furnitureEvents:
    - target: whiteboard
      action: write
      content: "L = CE + λΩ"
      after: "balances"
```

Note the `latex` field: bound terms are wrapped in the authored `\term{id}{glyphs}` macro (see §10.9). The `terms` map is keyed by `id` only — styling per term — and the macro, not a fragile string-match, is what makes each term an addressable render node.

**`overlays`** — list of overlay primitives in this moment. Each has a `kind`, required `kind`-specific params, and standard layout fields (`position`, `size`, `opacity`, `entry`/`exit` motion).

**`furnitureEvents`** — state changes to ambient furniture, synchronized to speech words (`after: "balances"`) or absolute timing (`at: "1.2s"`).

**`visual.layers`** — explicit layer assignment, composing top-to-bottom: `ambient`, `furniture`, `characters`, `foreground`. The current `background` field is preserved as syntactic sugar for `layers.ambient`.

### 3.2 Term-binding syntax in speech

Speech text supports inline term bindings using `{semanticId:displayForm}`:

```yaml
text: "The {loss:L} balances {accuracy:Acc} against {complexity:λΩ}."
```

Rules:

- `semanticId` is a stable identifier referenced from overlays in the same moment.
- `displayForm` is what gets spoken and appears in the caption (if captions are on).
- The compiler emits a `term-highlight` event for each binding at the timestamp when the displayForm is spoken (TTS alignment, §5.2).
- Any overlay whose `terms` map contains that `semanticId` receives the highlight event.

This is the mechanism that makes notation feel alive rather than parallel. The contract between the speech binding, the IR event, and the shared primitive is specified in §6A.

### 3.3 New stage-timeline IR tracks

The `comic-episodes` compiler emits these tracks in addition to existing `characters`, `camera`, `background`, `audio`:

- **`overlays`** — overlay primitives with entry/hold/exit timing
- **`furniture`** — furniture state events (`write`, `clear`, `tick`, `log`)
- **`termEvents`** — `term-highlight` events with timestamps and target overlay IDs. This track is `comic-episodes`-only; it is one of two drivers of the shared primitive's `termStates` prop (§6A).
- **`diagrams`** — diagram primitives, separate track because they may be composited from Motion Canvas

---

## 4. Primitive catalog

Every primitive ships with: a typed schema, default styling derived from house-style tokens, entry/exit motion bound to named house-style timings (which wrap `@sa/motion`), a `--discovery` doc (§8.3), and test coverage per §8.4.

Each entry carries a `▸ Status / Home` line. The placement rule follows the extraction SOW's principle — *does this serve more than one product?* Text/overlay and notation primitives are format-neutral (`hud-sm-shorts` consumes both — equations and key-result callouts in posts) and live under `@sa/render-remotion`. Furniture and diagram primitives are episode-specific and stay in `packages/comic-episodes`.

`Home` values used below:

- `viz` = `@sa/render-remotion/viz` (the existing shared subpath).
- `viz/notation` = `@sa/render-remotion/viz/notation` (the **new** subpath introduced by this SOW — see §4.3 and §10.9 for why notation is separated from `viz`).
- `comic-episodes` = `packages/comic-episodes`.

### 4.1 Animated text and overlay primitives — Phase B

All Phase B primitives live in `@sa/render-remotion/viz`. The four marked **EXISTS** are extended additively — new params optional with behaviour-preserving defaults so `hud-sm-shorts`, `comic-slides`, and `comic-episodes` all render unchanged for their pre-existing compositions.

- **`bullet-reveal`** — sequential list with stagger entry. Params: `items`, `pace`, `style` (numbered/dotted/dashed/iconed). ▸ *Status / Home:* **EXISTS** as `BulletReveal`, in `viz`. Extend with `pace`/`style`; reuse `useStagger`/`useStaggerBlur`.
- **`term-highlight`** — a word in dialogue manifests as a labeled callout. Params: `term`, `gloss` (optional), `anchor` (which speaker). ▸ *Status / Home:* **NEW**, in `viz`. Couples to the Phase D term-event track via the §6A interface.
- **`definition-card`** — term + short definition that slides in and out. Params: `term`, `definition`, `dwell`. ▸ *Status / Home:* **NEW**, in `viz`. Lightweight sliding card; distinct from the Phase D `definition-box` (see §8 box-styles).
- **`value-counter`** — animated number tick-up. Params: `from`, `to`, `duration`, `format` (integer/decimal/percent/dollar). ▸ *Status / Home:* **EXISTS** as `ValueCounter`, in `viz`. Extend with `format`.
- **`comparison`** — A vs B with values, animated reveal. Params: `left`, `right`, `axis` (optional unit). ▸ *Status / Home:* **NEW**, in `viz`. Text A-vs-B card; the Phase E `comparison-bars` is the chart-grade Motion Canvas variant.
- **`quote-pull`** — large styled text for a punchy line. Params: `text`, `attribution` (optional). ▸ *Status / Home:* **EXISTS** as `QuotePull`, in `viz`. Likely usable as-is; confirm against house-style.
- **`code-snippet`** — syntax-highlighted code with line-by-line reveal. Params: `language`, `code`, `highlightLines`, `revealMode`. ▸ *Status / Home:* **EXISTS (extend significantly)** as `CodeSnippet`, in `viz`. `TerminalCard` is the typewriter base; `code-snippet` adds syntax highlighting + line-range reveal. Resolve the deferred `TerminalCard`/`CodeSnippet` consolidation here — make `code-snippet` canonical, keep `TerminalCard` as a back-compat alias for `hud-sm-shorts`.
- **`arrow-callout`** — pointing arrow from text to a character or overlay. Params: `from`, `to`, `label`. ▸ *Status / Home:* **NEW**, in `viz`. Arrow rendered procedurally (no SVG asset import).
- **`pull-quote-card`** — the closing "This Week's Pattern" format, social-media-shareable by default. Params: `pattern`, `episode`, `date`. ▸ *Status / Home:* **NEW**, in `viz`, composing `PullQuote` + `SectionHeading` + `AccentBar`.
- **`location-card`** — richer animated entry replacing `locationCaption`. Params: `location`, `subtitle` (optional). ▸ *Status / Home:* **NEW**, in `viz` (composes `CategoryLabel`). The moment-format field that triggers it stays in `comic-episodes`.

### 4.2 Ambient frame furniture primitives — Phase C

**Home: `packages/comic-episodes`.** The lab environment is episode-format-specific (Pipeline B); Pipeline A protocols are dialogue-only and have no use for furniture. Several furniture primitives need bespoke art. They build on the shared foundation (`@sa/motion`, viz motion hooks, house-style tokens) but are not promoted to `viz` unless another consumer (e.g. a future hud paper-summary format) needs them — and if promoted, must first be made SVG-asset-free.

- **`whiteboard`** — wall-mounted writable surface. State: list of items; supports `write`, `underline`, `clear`, `circle`.
- **`terminal`** — desktop terminal window with cursor. State: log lines; supports `log`, `clear`, `prompt-blink`. Reuse `buildTypeTimings` from `viz` rather than re-implementing typewriter mechanics.
- **`dashboard`** — small monitoring panel. State: 1–4 metrics; supports `tick`, `flash`, `alarm`.
- **`sticky-notes`** — bulletin board. State: list of notes; supports `add`, `remove`, `peel`.
- **`framed-poster`** — wall art. Static per-episode, selectable per-scene.
- **`plant`** — leaf motion + occasional sway. Overlaps §11 ambient props; resolved by §11 being the rendering engine and Phase C being the semantic placement.

Each furniture primitive has a `preset` mode (`lab-default` = whiteboard + terminal + plant + dashboard) producing the default-populated environment without per-moment authoring.

**Scope clarification (carried from Revision 3):** "semantically-driven" furniture means furniture state is driven by authored `furnitureEvents` (§3.1), optionally speech-synced via `after: "word"`. It does **not** mean a content-inference engine reads dialogue and decides what to write. The whiteboard "filling as Rod speaks" is the author scheduling `write` events; the `PaperToEpisode` agent (Phase F) authors those events when it generates the episode. No inference component is in scope.

### 4.3 Notation primitives — Phase D

**Home: `@sa/render-remotion/viz/notation` — a new subpath** (reclassified from `animated-comic` in Revision 3; moved from the `viz` barrel to its own subpath in Revision 4 — see §10.9). The one exception is `paper-spine`, which stays in `comic-episodes`.

**Why a separate subpath, not the `viz` barrel.** `hud-sm-shorts` is an intended consumer of notation — a `feature-update` or `article-spotlight` post covering an arXiv paper wants a real equation on screen and a styled key-result callout, in the house style. That makes notation shared. But the notation primitives depend on a LaTeX rendering engine (KaTeX, §10.9), which carries JS weight and font assets. If notation sat in the `viz` barrel, any consumer importing *anything* from `viz` — including dialogue-only comic episodes and notation-free hud shorts — would risk pulling the LaTeX engine into its bundle. That breaks the §1.3 "dialogue-heavy episodes stay cheap" non-goal. A dedicated subpath means `import { Equation } from "@sa/render-remotion/viz/notation"` is the *only* thing that pulls KaTeX; `import { BulletReveal } from "@sa/render-remotion/viz"` never does. This mirrors the extraction's own pattern — `viz` is itself a subpath introduced precisely to keep separable things separate.

The notation primitives must be **SVG-asset-free** (§10.9 constrains the LaTeX engine to a DOM or runtime-inline-SVG renderer accordingly) and ship the two-driver `termStates` interface (§6A) so both consumer products can drive term emphasis from their own clocks.

- **`equation`** — LaTeX-rendered equation with term-addressable glyphs. Params: `latex` (terms wrapped in `\term{id}{glyphs}`, §10.9), `terms` (map of id → styling), `termStates` (declarative, §6A), `termTimeline` (optional self-contained reveal for non-IR consumers, §6A), `reveal` (all-at-once / left-to-right / term-by-term / at-mention). ▸ *Status / Home:* **NEW**, in `viz/notation`.
- **`theorem-box`** — labeled styled callout matching arXiv conventions. Params: `kind` (theorem/lemma/corollary/proposition), `label`, `statement`. ▸ *Status / Home:* **NEW**, in `viz/notation`.
- **`definition-box`** — definition callout (the formal arXiv-style box; distinct from §4.1's lightweight `definition-card`). Params: `term`, `statement`. ▸ *Status / Home:* **NEW**, in `viz/notation`.
- **`lemma-box`** — folded into `theorem-box` via its `kind` param; listed for catalog completeness. ▸ *Status / Home:* **NEW**, in `viz/notation` (no separate component).
- **`algorithm`** — pseudocode with line numbers and step-through. Params: `lines`, `revealMode`, `highlightStep`. ▸ *Status / Home:* **NEW**, in `viz/notation` (a paper-summary hud post may show an algorithm; shared).
- **`proof-step`** — sequential argument reveal. Params: `steps`, `qedSymbol`. ▸ *Status / Home:* **NEW**, in `viz/notation`.
- **`notation-glossary`** — small persistent legend mapping symbols to meaning. Params: `entries`. ▸ *Status / Home:* **NEW**, in `viz/notation`.
- **`citation-pop`** — referenced result appears as a small card. Params: `reference`, `claim`. ▸ *Status / Home:* **NEW**, in `viz/notation`.
- **`paper-spine`** — persistent breadcrumb (`§3.2 Experiments`) shown small in a frame corner during a paper-walkthrough. Params: `path`, `position`. ▸ *Status / Home:* **NEW**, in `packages/comic-episodes` — a narrative-walkthrough device specific to the episode format; a hud short has no multi-section walkthrough to breadcrumb, and a `comic-slides` protocol has no section structure either. (`paper-spine` has no LaTeX dependency, so its placement is a format-specificity call, not a bundle-weight one.)

### 4.4 Diagram primitives via Motion Canvas — Phase E

**Home: `packages/comic-episodes`** for the primitive definitions and moment-format wiring; the headless-render-and-cache orchestration extends `@sa/render-cli` (§5.3). Motion Canvas output is composited MP4 — a `<Video>` layer, not an SVG-asset import — so it does not violate the `viz` SVG-asset-free rule, and these primitives are not promoted to `viz` (the compositing seam is heavy and hud has no near-term need; revisit if hud's paper coverage deepens).

- **`axes-plot`** — line plot, scatter, or bar chart. Params: `data`, `kind`, `axes`, `reveal`.
- **`architecture-diagram`** — block-and-arrow diagram. Params: `nodes`, `edges`, `layout`. If labels need rendered math, reuse the §4.3 `equation` primitive's renderer from `@sa/render-remotion/viz/notation` — do not reinvent LaTeX rendering (see §10.9 note on the two LaTeX paths).
- **`neuron-network`** — neural network visualization. Params: `layers`, `activations`, `weights`.
- **`data-table`** — results table with row-by-row reveal and column-highlight. Params: `columns`, `rows`, `highlight`.
- **`flowchart`** — decision flow. Params: `nodes`, `edges`, `kind`.
- **`stickered-figure`** — paper screenshot in StickerWrapper treatment. Params: `imagePath`, `rotation`, `highlight` (region + brass-glow), `pointer` (optional, anchored to a character).

---

## 5. Compiler extensions

The compiler is `comic-episodes`'s existing moment-format → stage-timeline IR pipeline. The relevant scripts, all in `packages/comic-episodes/src/render/`, are:

- `extract-ir.mjs` — moment-format `.md` → IR JSON. The primary entry point for new compiler passes in this SOW.
- `render-v2.mjs` — IR JSON → Remotion render → `.mp4`.
- `preflight-audio.mjs` — validates audio assets referenced by the IR before render.

(Pipeline A's `produce-report.mjs` and `preflight.mjs` live in `comic-slides/src/render/`; they're not part of the moment-format compiler this SOW extends.)

New passes are written against `@sa/render-cli`; migrating the existing IR scripts to `@sa/render-cli`'s `arg()` is cheap cleanup folded into Phase D.

### 5.1 Parsing pipeline

The compiler gains a `parse-speech-terms` pass that:

1. Extracts `{id:display}` bindings from speech text.
2. Replaces them with `display` in the rendered text and caption.
3. Emits a `termBindings` map on the moment AST.
4. Validates that every bound id is referenced in at least one overlay's `terms` map (warning, not error).

It also gains a `parse-latex-terms` pass that scans `latex` fields for `\term{id}{...}` macros and validates that every macro id has a matching entry in that overlay's `terms` map (and vice versa — a `terms` entry with no macro is a warning).

Both passes are pure logic — React/Remotion-free, runnable under `tsx`/Node alongside `@sa/render-cli`.

### 5.2 Speech-event synchronization

Term-binding requires word-level timing alignment between speech text and TTS audio. The compiler:

1. Sends the displayed speech text to the existing TTS pipeline.
2. Receives audio + word-level timestamps (see §10.1 — Phase D blocker if the current provider does not expose these).
3. For each term binding, computes the timestamp of the bound word.
4. Emits a `term-highlight` event at that timestamp in the `termEvents` track.

Furniture events with `after: "word"` follow the same mechanism.

### 5.3 Motion Canvas compositing

Diagram primitives compile to Motion Canvas scene specs (TypeScript modules). The orchestration — generating scenes, invoking a headless renderer, caching by param hash — is render-job orchestration and extends `@sa/render-cli` (`runJobs` is the job-loop primitive; `stagePropsFile` stages per-job input). The compiler:

1. Generates a `.tsx` Motion Canvas scene per diagram instance, parameterized by primitive params.
2. Invokes Motion Canvas headless render to MP4 with transparent background — as a `@sa/render-cli` job.
3. Caches the rendered clip keyed by primitive params hash.
4. Embeds the clip as a `<Video>` layer at the layer position from `visual.layers.foreground`.

Cache invalidation is param-hash-based. House-style token changes that affect all diagrams trigger a full rebuild via `--rebuild-diagrams` (`@sa/render-cli`'s `flag()`). `@sa/render-cli` stays React/Remotion-free; the Motion Canvas renderer runs as a subprocess invoked by a job, not an imported dependency.

The Motion Canvas scene cache lives at the repo root under `.render-cache/comic-episodes/diagrams/` (mirroring the `.render-cache/` + `.episode-cache/` patterns established by the comic-package split; build artifacts do not live inside `packages/`).

### 5.4 Layer management

The compiler enforces layer ordering:

1. Ambient (drift fields, particles) — most behind
2. Furniture (room contents)
3. Characters
4. Overlays (text, notation)
5. Diagrams (composited foreground)
6. Camera frame effects (vignette, edge captions, paper-spine breadcrumb)

Notation and code overlays live on a stable layer that does not transform during camera moves like Ken Burns. Camera moves affect only ambient + furniture + characters by default; overlays compensate to stay on-screen and crisp. Configurable per-overlay via `cameraBehavior: fixed | tracking`.

### 5.5 Ken Burns and named camera primitives

The Ken Burns micro-zoom becomes a named camera move alongside `push-in`, `pull-back`, `pan-right`. Params: `target` (which on-screen element to zoom toward), `duration`, `ease` (an `@sa/motion` easing). Common usage: zoom from trio-in-lab into a floating paper on the desk, fade to void, paper unfolds into a blueprint diagram — achieved through grammar composition, not a bespoke primitive.

---

## 6. Term-binding to speech (deep-dive)

The single highest-leverage mechanism in the SOW.

### 6.1 Why it matters

Without term-binding, notation on screen and dialogue are two parallel tracks the viewer must mentally synchronize. Sponsor-grade technical content does that synchronization for the viewer — and the synchronization is the *visible signal* that the visualization and the narration are the same artifact. It is what makes paper-translation feel like an episode rather than slides-plus-voiceover.

### 6.2 Authoring example

```yaml
- id: explain-attention-01
  audio:
    kind: speech
    speaker: rod
    text: "Attention scores the {query:Q} against every {key:K}, then weighs the {value:V}."
  overlays:
    - id: attention-eq
      kind: equation
      latex: "\\text{Attention}(\\term{query}{Q}, \\term{key}{K}, \\term{value}{V}) = \\text{softmax}\\!\\left(\\frac{\\term{query}{Q}\\term{key}{K}^T}{\\sqrt{d_k}}\\right)\\term{value}{V}"
      terms:
        query: { color: insight }
        key:   { color: insight }
        value: { color: insight }
      position: mid-right
      size: lg
      reveal: at-mention
```

When this moment plays: the equation appears with `Q`, `K`, `V` glyphs rendered dimmed. As Rod speaks "query", every `\term{query}{...}` node brightens to Atomic Orange. As he speaks "key", `K` brightens; "value", `V`. After a `term-rest-delay` (a named house-style timing, §8.1 — nominally ~0.8s) each term eases back to its rest color via `interpolateEased` from `@sa/motion`. Note `query` appears twice in the LaTeX — the `\term` macro makes both occurrences addressable and both brighten together, which a string-match approach could not do. One grammar primitive doing the work of a dozen hand-tuned animations.

### 6.3 Reveal modes for `equation`

- **`all-at-once`** — equation fully rendered, term-highlights fire on mention.
- **`left-to-right`** — equation types in left to right, then term-highlights fire on mention.
- **`term-by-term`** — equation builds piece by piece as each term is mentioned (most dramatic, used sparingly).
- **`at-mention`** — equation appears fully when its first bound term is mentioned, then term-highlights continue.

### 6.4 Failure modes to handle

- **Term mentioned in speech but not in any overlay.** Compiler warning. Highlight event still emitted, no consumer.
- **Term in overlay but never mentioned in speech.** Term renders at default styling; no highlight events. No warning (a notation glossary lists terms without speaking them).
- **`\term` macro id with no `terms` map entry, or vice versa.** Compiler warning from `parse-latex-terms` (§5.1).
- **TTS word-alignment unavailable or inaccurate.** Fall back to estimated word timing (character-count-and-WPM heuristic), with a `--accurate-alignment` flag (`@sa/render-cli`'s `flag()`) requiring the alignment provider. Estimated alignment is acceptable for development; production renders require accurate alignment.

---

## 6A. The term-state interface vs. its drivers

This section closes the most important architectural gap in Revisions 1–2: the `equation` primitive is shared (`@sa/render-remotion/viz/notation`), but the speech-synchronized term-binding is `comic-episodes`-specific. The two are reconciled by a declarative interface.

### 6A.1 The interface

The shared `equation` primitive (and `theorem-box`, `notation-glossary`, any notation primitive with addressable terms) exposes term emphasis through declarative props, never through an embedded clock:

- **`termStates: Record<termId, "dim" | "rest" | "highlight">`** — the current visual state of every term. The primitive renders exactly what this map says, for the current frame. It does not know *why* a term is highlighted.
- **`termTimeline?: TermTimelineEntry[]`** — an optional, self-contained schedule (`{ termId, state, atMs }[]`) for consumers that have no external event stream. When provided, the primitive resolves `termStates` from this timeline against the current frame itself.

A consumer supplies either `termStates` (driven externally, per-frame) or `termTimeline` (self-contained). The primitive's term-state-to-color mapping, the rest-delay easing, and the `reveal` modes are all internal to the primitive and identical for every consumer.

### 6A.2 The two drivers

- **`comic-episodes` — the speech driver.** The compiler's `termEvents` IR track (§3.3) carries `term-highlight` events at TTS word timestamps. A thin adapter in `comic-episodes` (likely in `packages/comic-episodes/src/dispatchers/` alongside the other IR-driven dispatchers) reads the active `termEvents` for the current frame and produces the `termStates` map, passing it to the shared primitive. The episode is speech-synced because the IR track is.
- **`hud-sm-shorts` — the scene-timing driver.** Hud has no IR, no TTS, no per-word audio timeline. A hud post that displays an equation supplies a `termTimeline` instead — terms light up on a fixed schedule as the post plays, driven by the same `useSceneFrame`/`useStagger` clock hud already uses for every other element. No speech, no `termEvents`, no `comic-episodes` dependency.

Same primitive, same house style, same `\term` addressability, same reveal modes — two drivers. This is the SOW's governing principle applied to notation: unity at the primitive, distinction at the driver.

### 6A.3 What this means for implementation order

The shared `equation` primitive (Phase D, `viz/notation`) is built driver-agnostic — it is finished and testable with `termTimeline` alone, before the `comic-episodes` `termEvents` adapter exists. The `hud-sm-shorts` integration path is therefore not extra work bolted on at the end; it is the first way the primitive is exercised, because `termTimeline` is simpler than the IR adapter. Build and test the primitive against `termTimeline` (in the viz harness, §8.4), then build the `comic-episodes` `termEvents` → `termStates` adapter, then wire the speech driver. This ordering also satisfies §9.3's render-identical bar naturally — the hud path is proven before the episode path attempts to alter anything in `comic-episodes`.

---

## 7. The `PaperToEpisode` manager agent

### 7.1 Architecture

`PaperToEpisode` is a manager agent in the Sovereign Agent Architecture — discretion over which limbs to invoke and in what order. Not a single LLM call; a sequenced pipeline with intermediate artifacts Rod can inspect and modify. Each limb is a CLI tool parsing arguments with `@sa/render-cli`'s `arg()`/`flag()`.

```
Commander's Intent (Rod)
        │
        ▼
PaperToEpisode (manager)
        │
        ├─► QuackPaperFetch     (limb: pull arXiv source)
        ├─► LatexParser         (limb: parse LaTeX to AST)
        ├─► PaperStructurizer   (limb: identify sections, contributions, key results)
        ├─► NarrativeMapper     (limb: paper-flow → episode-flow)
        ├─► DialogueGenerator   (limb: episode-flow → three-character dialogue)
        ├─► EquationExtractor   (limb: identify equations + term-binding candidates + insert \term macros)
        ├─► FigureTranslator    (limb: paper figures → diagram primitives or sticker treatments)
        ├─► MomentComposer      (limb: assemble moment-format YAML)
        └─► EpisodeValidator    (limb: lint + render-check)
                │
                ▼
        Draft episode YAML  →  Rod edits  →  Ships
```

Each limb has a single deterministic job. The manager has discretion over re-invocation when intermediate artifacts fail validation.

### 7.2 The narrative transformation phase

The most intellectually load-bearing step. Mechanical translation produces faithful-but-boring episodes.

**Input:** paper structure (abstract → intro → related work → method → experiments → discussion) plus Rod's Commander's Intent (which contribution to emphasize, target audience level, episode length target).

**Output:** episode skeleton in the Mator-Rod-Quackster narrative shape:

1. **Hook** — Mator brings naive confusion from the paper's motivating problem.
2. **Pivot** — Rod takes the problem seriously, proposes the paper's framing.
3. **Build** — Rod walks the contribution. Mator interrupts with implementation questions. Equations, diagrams, code, tables enter here. The visually-dense section.
4. **Edge** — Quackster delivers the deadpan disruption. Rod=theory, Mator=implementation, Quackster=edge case.
5. **Payoff** — Rod restates the contribution memorably. The `pull-quote-card` primitive lands.
6. **Resolution** — return to Mator, now seeing the original problem differently.

**Cut aggressively.** ~30 pages → ~5 minutes. The Commander's Intent prompt instructs: cut related work entirely, cut all but the single most striking result, compress proofs to their key step, expand the one insight that justifies the paper.

**Preserve faithfulness on notation.** Equations appear with original notation. `EquationExtractor` inserts the `\term` macros (§10.9); term-binding ensures notation is mentioned in dialogue at the right moments.

### 7.3 Limb specifications (sketch)

- **`QuackPaperFetch`** — arXiv ID → `.tar.gz` source. Exists in QuackVerse or trivial to add.
- **`LatexParser`** — `.tex` → structured AST. Use an existing library (`unified-latex` or `latex2json`); do not write from scratch.
- **`PaperStructurizer`** — AST → outline with section roles, equation list, theorem/lemma list, figure list, key-result identification. Mostly LLM over the parsed AST.
- **`NarrativeMapper`** — outline + Commander's Intent → six-beat skeleton. Pure LLM, structured prompt.
- **`DialogueGenerator`** — skeleton → three-character dialogue. Pure LLM with per-character voice prompts (version-controlled prompt assets).
- **`EquationExtractor`** — identifies equations to include, proposes term-binding candidates, inserts `\term{id}{glyphs}` macros into the LaTeX, suggests reveal modes. Mostly LLM with rule-based fallbacks.
- **`FigureTranslator`** — per figure: redraw as a diagram primitive (preferred), use sticker treatment (fallback), or omit.
- **`MomentComposer`** — assembles moment-format YAML from prior artifacts. Largely mechanical.
- **`EpisodeValidator`** — runs the episode linter, attempts a render, surfaces failures to the manager. Use `@sa/render-cli`'s `levenshtein`/`closestMatch` for "unknown primitive `equaton` — did you mean `equation`?" suggestions.

### 7.4 Commander's Intent prompt structure

```
arxiv: 2502.18600
emphasize: the QA-based eval framework
audience: AI engineers, not academics
length: 5min target
tone: paper-walkthrough with two production-engineering edge cases from Quackster
constraints: include the main results table, skip related work, compress §2 setup
```

The agent runs the pipeline, produces a draft, returns a `RunID` and an artifact path in the `.quack/` store. Rod opens the YAML, edits the dialogue, ships.

---

## 8. House-style spec (Phase A deliverable)

A separate document — `house-style.md` plus token additions — but its outline is part of this SOW because nothing downstream proceeds without it.

**Reconciliation note:** the `viz` primitives already import `colors`/`fonts` from `packages/render-remotion/src/tokens`. Phase A extends that module — no parallel token source. If a standalone `house-style.tokens.json` is wanted as an authoring artifact, it must generate (or be generated into) `render-remotion/src/tokens` so there is exactly one runtime source. Named motion timings are thin wrappers over `@sa/motion` easings — Phase A does not hand-code curve math.

### 8.1 Required sections

- **Typography:** primary face for dialogue/captions (Space Grotesk per prior proposal — confirm), secondary face for code/notation (mono — specify), tertiary face for headers/quote-pulls. Sizes xs/sm/md/lg/xl. Line-height, letter-spacing.
- **Color tokens:** semantic names → hex. Reserved: `insight` = Atomic Orange (`#E8621A`), `theory-line` = Retro Teal (`#3D9990`), `surface-warm` = Card Cream (`#F5F1E8`). New tokens: equation-dim, equation-rest, equation-highlight, theorem-border, definition-fill, algorithm-line-current, terminal-cursor, dashboard-alert. These extend `render-remotion/src/tokens`.
- **Motion timings:** named easings — `entry-confident` (quintic-out 350ms), `dwell` (800–2000ms range), `exit-soft` (quartic-in 250ms), and `term-rest-delay` (the delay before a highlighted term eases back to rest — nominally 800ms; §6.2 references this name, not a raw number). Every primitive's entry/exit references named timings. Each maps to an `@sa/motion` function; "quintic-out" requires adding `easeOutQuint` to `@sa/motion` — a Phase A task.
- **Box styles:** corner radii, border weights, shadow tokens for theorem/definition/algorithm/code/sticker frames. Sticker treatment specifies rotation range, border weight, shadow offset. Document the `definition-card` vs `definition-box` distinction here: `definition-card` (§4.1) is a lightweight, transient sliding card for a quick gloss during dialogue; `definition-box` (§4.3) is the formal, persistent, arXiv-styled boxed definition. Different box styles, different lifetimes, deliberately both exist.
- **Layer opacity rules:** ambient 0.30–0.50 (existing convention), furniture 0.85–1.0, characters 1.0, overlays 1.0, diagrams 1.0. Camera moves preserve these.

### 8.2 Acceptance for Phase A

The spec is acceptable when a third party can read it and consistently style a new primitive from scratch without consulting Rod. Additionally: the one refactored primitive (§9.1) renders identically in all three consumers — `comic-slides`, `comic-episodes`, and `hud-sm-shorts` — after switching to token consumption.

### 8.3 The `--discovery` doc format

The pedagogical mandate requires every primitive to be self-documenting. Revisions 1–2 mandated `--discovery` without defining it. Phase A pins the format:

- Every primitive ships a sibling `<primitive>.discovery.md` file colocated with its source (e.g. `viz/notation/equation.discovery.md`).
- The file has four fixed sections: **What it is** (one paragraph), **When to use it** (and when not), **Params** (table: name, type, default, meaning), **Composes with** (which other primitives it is typically combined with, and any it conflicts with).
- A single CLI tool, `viz-discovery` (a `@sa/render-cli`-based script), takes a primitive name and prints its `.discovery.md` to stdout — this is the `--discovery` surface for primitives (which, being React components, have no CLI flag of their own). `viz-discovery --list` enumerates all primitives.
- `viz-discovery --audit` (run in `verify.sh`) fails if any primitive in the §4 catalog lacks a `.discovery.md` or its required §8.4 test coverage.

This makes the pedagogical mandate a checkable build artifact, not an aspiration.

### 8.4 Test deliverables — corpus and harness

Two **owned deliverables**:

**(a) The moment-format corpus — `packages/comic-episodes/test-corpus/`.**
A directory of moment-format `.md` fragments. Its job is to exercise the **grammar and the compiler**: the new moment fields (§3.1), term-binding syntax (§3.2), the IR tracks (§3.3), `furnitureEvents`, the `parse-speech-terms` / `parse-latex-terms` passes (§5.1), and the `comic-episodes` speech driver (§6A.2). Each grammar feature and each `comic-episodes`-homed primitive (furniture §4.2, diagrams §4.4, `paper-spine`) gets at least two corpus moments — one minimal, one exercising the full parameter surface. A `make render-corpus` target (a `@sa/render-cli` job) renders every corpus moment to a still grid for visual review.

**(b) The viz primitive harness — `packages/render-remotion/src/viz/__harness__/`.**
A product-neutral harness that renders a shared `viz` / `viz/notation` primitive **directly from a props object** — storybook-style — with no moment-format and no product context. Its job is to exercise the **shared primitives themselves**, including both §6A drivers: a harness case can pass an `equation` a `termTimeline` (the hud-style driver) or a pre-computed `termStates` map (the comic-episode-style driver) and assert the render. Every shared primitive (the four extended §4.1 primitives, the six new §4.1 primitives, and all §4.3 notation primitives) gets at least two harness cases — one minimal, one full-surface — plus, for notation primitives, one case per §6A driver. A `make render-harness` target renders every harness case to a still grid.

**Why the split matters.** The corpus proves the grammar; the harness proves the primitives. The harness lives in `render-remotion` because that is where the shared primitives live and where their only honest "all consumers" test can run — it depends on neither `comic-slides`, `comic-episodes`, nor `hud-sm-shorts`. The §9.3 render-identical bar is then verified separately and properly: by re-rendering actual pre-existing `comic-slides` protocol compositions, `comic-episodes` episode compositions, and `hud-sm-shorts` post compositions, using `@sa/render-diagnostics` (the existing capture-and-diff harness from the comic-package split work).

**Phase A** creates both directories, both render targets, the `viz-discovery --audit` wiring that checks them, and the seed content for the four already-existing `viz` primitives (harness cases) — there is no existing grammar feature to seed the corpus with, so the corpus starts as the directory + target + a README defining the fragment format. Each later phase adds corpus and/or harness content for what it introduces, as part of that phase's definition-of-done.

---

## 9. Acceptance criteria

### 9.1 Per-phase

- **Phase A:** spec doc + token additions checked into `render-remotion/src/tokens`; `easeOutQuint` (and any other missing curve) added to `@sa/motion` with the package staying React/Remotion-free and tsx-importable; the `--discovery` format pinned and the `viz-discovery` CLI working (`--list`, `--audit`); **both** test deliverables created per §8.4 — the moment-format corpus directory + `render-corpus` target + format README, and the viz harness directory + `render-harness` target + harness cases for the four existing `viz` primitives; §10.9 (LaTeX engine) resolved and documented; the `@sa/render-remotion/viz/notation` subpath stubbed in the package `exports` map so Phase D has a home to build into; one existing primitive (e.g. `frameCaption`) refactored to consume tokens with no render regression in any of the three consuming products (`comic-slides`, `comic-episodes`, `hud-sm-shorts`).
- **Phase B:** ten text/overlay primitives available in `@sa/render-remotion/viz` (four extended, six new); each has a `.discovery.md` and ≥2 harness cases; episode 001 re-rendered with ≥3 new primitives integrated; visual diff reviewed and approved; every pre-existing `hud-sm-shorts`, `comic-slides`, and `comic-episodes` composition still renders identically (§9.3) — the four extended primitives' new params optional with behaviour-preserving defaults.
- **Phase C:** six furniture primitives implemented in `comic-episodes`; `lab-default` preset renders with whiteboard + terminal + plant + dashboard populated; authored `furnitureEvents` fire correctly synchronized to speech in test moments; corpus moments added.
- **Phase D:** notation primitives implemented behind `@sa/render-remotion/viz/notation` (except `paper-spine` in `comic-episodes`); the `equation` primitive built driver-agnostic and verified against `termTimeline` first in the viz harness (§6A.3, §8.4); the `comic-episodes` `termEvents` → `termStates` adapter built and the speech driver wired; term-binding compiler passes (`parse-speech-terms`, `parse-latex-terms`) pass 100% of corpus binding cases and run React/Remotion-free under `tsx`; equation with three bound terms renders correctly with all four reveal modes under both drivers; word-alignment TTS provider integrated; the LaTeX engine and its font assets are confined to the `viz/notation` subpath (a bundle importing only `@sa/render-remotion/viz` does not pull KaTeX — verified by inspecting both `comic-episodes` and `hud-sm-shorts` bundle outputs); harness cases and corpus moments added.
- **Phase E:** Motion Canvas compositing pipeline operational as a `@sa/render-cli` job type; six diagram primitives implemented; cache invalidation works; `--rebuild-diagrams` triggers a full rebuild; one full diagram-rich episode produced end-to-end; the diagram-cache lives under the repo-root `.render-cache/comic-episodes/diagrams/` (not inside `packages/`); corpus moments added.
- **Phase F:** `PaperToEpisode` pipeline operational; `EquationExtractor` correctly inserts `\term` macros; produces a shippable draft for each of five test papers (list fixed at the start of Phase F); narrative transformation evaluated against Rod's manual edits to measure agent-vs-human delta.

### 9.2 End-to-end acceptance

Complete when: Rod gives `PaperToEpisode` an arXiv ID and Commander's Intent prompt, receives a draft episode YAML, makes ~30 minutes of dialogue edits, and ships a 5-minute episode visually polished enough to show an Anthropic developer-relations contact without apology.

### 9.3 Cross-cutting acceptance

Inherited from the Shared Package Extraction SOW and from the Comic Package Split SOW; both bars are binding throughout. The render-identical bar now covers **three** pre-existing render surfaces, not one (this is the post-split expansion noted in Revision 5):

- **Render-identical for `@sa/comic-slides` (Pipeline A).** No change in this SOW may alter the output of pre-existing slide-format protocol renders. Episode 001 in three aspect ratios (1x1, 9x16, 4x5) is the canonical reference; `@sa/render-diagnostics` captures and diffs against the Phase 0 baseline from the comic-package split. Any `viz` primitive change that touches code consumed by `comic-slides` (`frameCaption`, the existing text primitives, etc.) is verified with a Pipeline A render-and-diff.
- **Render-identical for `@sa/comic-episodes` (Pipeline B).** Same bar applied to pre-existing moment-format episodes. The split's verify gate confirmed bit-identity across both pipelines and three aspect ratios; that bar carries into this SOW. Any new field, new track, or new primitive is **additive only** — existing episode .md files must compile to the same IR and render the same .mp4 bytes (within tolerance) as before this SOW.
- **Render-identical for `hud-sm-shorts`.** No change to any pre-existing `hud-sm-shorts` composition. Verified by re-rendering the actual hud compositions, not a moment-format fragment pretending to be a hud post.
- The bar across all three is byte-identical where achievable; visually-identical with a justified, reviewed diff is the fallback for legitimate float-precision or font-hinting changes from token refactoring. (Note: hud or comic gaining new equation/notation displays is new capability, not a regression — the render-identical bar covers compositions that existed before this SOW.)
- **tsx-safety preserved.** `@sa/motion`, `@sa/render-cli`, the comic-* packages's non-Remotion code (compiler scripts, dispatchers as pure logic where applicable), and the new compiler passes built on them stay free of React/Remotion in their import graph and importable under `tsx`. A smoke test in the delivery's `verify.sh` asserts this.
- **`viz` stays SVG-asset-free.** No new `viz` or `viz/notation` primitive imports a `.svg` asset file. (KaTeX's `woff2` fonts are a distinct, explicitly-accepted asset class scoped to `viz/notation` — see §10.9.)
- **Bundle-weight isolation.** A bundle that imports only from `@sa/render-remotion/viz` must not pull the LaTeX engine. Verified as part of Phase D's definition-of-done, inspecting BOTH `comic-episodes` and `hud-sm-shorts` build outputs.
- **`make hygiene-check` passes.** The Comic Package Split established `packages/*/.render-cache/` as a forbidden pattern; the Motion Canvas diagram cache (§5.3) must live at the repo root, not under any package. This is part of the standing pre-push hook gate and is verified by `verify.sh` in this SOW's deliverables.

---

## 10. Open questions and decisions needed from Rod

### 10.1 TTS word-alignment provider

The current audio pipeline's TTS provider must expose word-level timestamps for term-binding in production. **Decision needed:** confirm support, or identify a replacement. Phase D blocker; if a provider switch is needed, it must happen before Phase D.

### 10.2 Motion Canvas vs. TS-native-on-Remotion for diagrams

The SOW commits to Motion Canvas for diagram primitives because not-building is faster. **Decision needed:** confirm comfort with the compositing seam (Motion Canvas renders MP4 → embedded as `<Video>`, orchestrated as a `@sa/render-cli` job). The alternative is rebuilding in Remotion-native TS — slower, seamless. The argument for Motion Canvas is purely build-velocity.

### 10.3 Brand tokens beyond the existing palette

Partially resolved: the `viz` primitives consume `colors`/`fonts` from `render-remotion/src/tokens`, so the home is settled — Phase A extends that module. **Still needed from Rod:** the mapping of prior-proposal color names (Retro Teal, Card Cream, Atomic Orange) to existing palette tokens, or sign-off to add the new named tokens in §8.1.

### 10.4 Sticker treatment for paper screenshots

Sponsor-grade content increasingly avoids screenshots in favor of redrawn diagrams. Sticker treatment is preserved as a fallback for figures that cannot be redrawn. **Decision needed:** is Rod comfortable with sticker treatments appearing in some episodes, or a hard rule "no screenshots — redraw or omit"? The pipeline supports both; the question is policy.

### 10.5 Character voice prompts in version control

`DialogueGenerator` depends on stable voice prompts for Rod, Mator, Quackster. **Decision needed:** Rod authors v1 as Phase F input — ~one page per character (example dialogue, characteristic phrasings, things-they-never-say). Worth doing as a small standalone effort before Phase F.

### 10.6 Cadence assumption

This SOW assumes **~14.5–15.5 weeks** of focused execution (Revision 3 estimated ~14–15; Revision 4 added ~1 week, all in the Phase A correction from ~4 days to ~1.5 weeks; Revision 5 makes no budget change — the comic-package split was a prerequisite, not part of this SOW). **Decision needed:** is that compatible with Why Your Agents Fail Office Hours running weekly and the Sovereign Agent Architectures v1 timeline? If not, which phases compress? Phase E compresses most easily (four diagram primitives instead of six). Phase F is hardest to compress — the narrative transformation layer is where most of the value lives. **This question is unanswered as of Revision 4 and should be resolved before handoff to an implementing Claude, not discovered mid-build.**

### 10.7 Primitive placement — resolved for text/overlay and notation, open for furniture/diagrams

**Resolved:** text/overlay primitives (§4.1) are shared, in `@sa/render-remotion/viz`. Notation primitives (§4.3) are shared, behind the new `@sa/render-remotion/viz/notation` subpath (Revision 3 made them shared; Revision 4 gave them their own subpath so the LaTeX engine does not burden notation-free bundles — see §10.9). `paper-spine` is the one notation-catalog exception (narrative-walkthrough-specific, `comic-episodes`).

**Still open:** furniture (§4.2) and diagram (§4.4) primitives are placed in `comic-episodes`. **Decision needed:** confirm, or, if Rod foresees a near-term hud need for them, decide to build SVG-asset-free in `viz` from the start. Furniture is very likely correctly placed (a hud short has no persistent lab room, and a Pipeline A protocol is dialogue-only). Diagrams are the more plausible future promotion — flag for revisit if hud's paper coverage deepens.

### 10.8 Deferred items from the extraction SOW

Three small items the original extraction SOW left open. **Decision needed:** clear them in Phase A or keep as separate fixes:

- `eslint.config.mjs` — two manual entries pending (a STRICT-project entry for `@sa/motion`; a Node-globals block for `@sa/render-cli`'s `.mjs`). (Note: the comic-package split added its own eslint config blocks for `comic-slides` and `comic-episodes`; those are settled.)
- `hud-sm-shorts/tsconfig.json` — a pre-existing `rootDir` editor warning (`../../content-collections.ts` above `rootDir`). CLI typecheck green; editor-only.
- `TerminalCard` / `CodeSnippet` consolidation — Phase B §4.1 folds this in (make `code-snippet` canonical, keep `TerminalCard` as a back-compat alias).

### 10.9 LaTeX rendering engine + term-addressability (Phase A decision, Phase B/D blocker)

The `equation` primitive (and any notation primitive with addressable terms) requires a LaTeX rendering engine. Revisions 1–2 never specified one. The choice is constrained on **four** axes and must be resolved in Phase A:

1. **Term-addressability.** Term-binding (§6, §6A) requires individual terms to be addressable, stylable render nodes. A flat SVG render with no per-glyph structure cannot support this. The engine must produce a queryable structure (a DOM tree, or an SVG with stable per-term group ids).
2. **The authoring mechanism is the `\term{id}{glyphs}` macro.** Bound terms are wrapped in the LaTeX source: `\term{loss}{L}`. This is decisively better than string-matching a `terms`-map key against the rendered output (which fails on repeated glyphs, glyphs inside `\text{}`, and compound multi-glyph terms like `λΩ` — see §6.2, where `query` appears twice and both occurrences must highlight). The chosen engine must let `\term` be defined as a macro that wraps its second argument's rendered output in an addressable, stylable node carrying the id from its first argument. `EquationExtractor` (§7.3) inserts these macros automatically; hand-authored equations include them directly.
3. **SVG-asset-free.** Per §0.5 and §9.3, a `viz` primitive must not import `.svg` asset files. The engine must render to DOM (CSS-stylable) or to inline SVG emitted at runtime — never to a build-time `.svg` asset.
4. **Bundle-weight isolation.** The engine and its assets must be confined to the `@sa/render-remotion/viz/notation` subpath, so that a bundle importing only `@sa/render-remotion/viz` (a dialogue-only episode in `comic-episodes`, a notation-free hud short, a Pipeline A protocol in `comic-slides`) does not pay for the LaTeX engine. The notation primitives are a distinct subpath precisely to make this enforceable; the engine must be a normal module dependency that tree-shakes cleanly along that subpath boundary.

**Recommended direction (for Rod / Phase A to confirm): KaTeX.** It renders to a DOM tree (term nodes are queryable and CSS-stylable, satisfying axes 1 and 3), it is fast enough for per-frame Remotion rendering, and a `\term` macro is straightforward to define via KaTeX's macro support — the macro wraps its content in a `\htmlClass`/`\htmlId`-tagged span the primitive then styles per `termStates`. MathJax is the alternative (also DOM-capable) but heavier per-render. A pre-rendered flat-SVG approach is rejected — it fails axis 1.

**KaTeX's asset footprint — explicit.** "SVG-asset-free" (axis 3, §9.3) is about `.svg` *import* statements; it does not mean "zero assets." KaTeX adds a `katex` runtime dependency to `@sa/render-remotion/package.json` and ships a set of `woff2`/`ttf` math fonts that must be bundled by the **two consuming products' webpack configs** for notation to render: `packages/comic-episodes/remotion.config.ts` and the `hud-sm-shorts` webpack config. (`packages/comic-slides/remotion.config.ts` does not currently need the fonts because Pipeline A protocols don't use notation; if a future protocol wants notation, the same config change applies to comic-slides at that time — explicitly out of scope for this SOW.) This is an accepted, deliberate cost — it is the price of real LaTeX — but it is a real change to two products' build configs and must be called out in the Phase D deliverable's `install.sh` as a config change (flagged, not silent, per the extraction conventions). Confining KaTeX to the `viz/notation` subpath (axis 4) ensures the *JS* weight is opt-in; the *font* assets are loaded only when a notation primitive actually mounts.

**Note — two LaTeX paths.** Phase E's Motion Canvas diagrams may also need rendered math (labels on an `architecture-diagram`). Motion Canvas has its own LaTeX support. This SOW accepts two LaTeX paths — the `viz/notation` `equation` primitive (KaTeX-or-equivalent, Remotion-native, term-addressable) for inline equations, and Motion Canvas's native LaTeX for diagram labels — because they serve different layers and unifying them would couple the Remotion and Motion Canvas stacks. Phase E implementers must not reinvent the `viz/notation` equation renderer; if a diagram needs a term-addressable equation (rare), composite the `viz/notation` `equation` as an overlay rather than rendering it inside the Motion Canvas scene. Diagram labels (non-addressable) use Motion Canvas's native LaTeX. Document this boundary in the Phase E `--discovery` docs.

---

## 11. Out-of-band notes for the implementing Claude

- This is post-v1. Do not start until v1 (the 6-week pipeline, episode 001 reproduction) is shipped and stable.
- **Two prior SOWs are hard prerequisites and both are complete (branch `feat/52-shared-package`):** the Shared Package Extraction (which produced `@sa/motion`, `@sa/render-cli`, `@sa/render-remotion/viz`) and the Comic Package Split (which split `packages/animated-comic` into `@sa/comic-ids`, `@sa/comic-primitives`, `@sa/comic-slides`, `@sa/comic-episodes` — see §0.5). Both passed verify gates. Build on them; do not recreate them, and do not re-litigate the comic-episodes ↔ comic-slides boundary.
- **Mental model: `packages/animated-comic` no longer exists.** If you read older docs, internal comments, or this SOW's predecessors that say "animated-comic," they refer to work that now lives in `@sa/comic-episodes` (moment-format episode rendering, the IR compiler, dispatchers) or `@sa/comic-slides` (slide-format protocol rendering, the compositions that comic-episodes depends on). The Makefile target names retain their historical `animated-comic-` prefix for compatibility with `@sa/render-diagnostics` — that is intentional, not stale.
- **Phase A is a hard gate.** Do not begin Phase B before the house-style spec, token additions, the `--discovery` format + `viz-discovery` CLI, **both** test deliverables (§8.4 — moment-format corpus in `comic-episodes` and viz harness in `render-remotion`), the `viz/notation` subpath stub, and the §10.9 LaTeX-engine decision are all checked in and approved.
- The pedagogical mandate is a checkable artifact: every primitive ships a `<primitive>.discovery.md` (§8.3) and `viz-discovery --audit` enforces it against the §8.4 test coverage.
- The headless company doctrine applies. `PaperToEpisode` is a manager agent invoking limbs; not a single LLM call. Each limb is independently testable, single-purpose, parses CLI args via `@sa/render-cli`.
- Atomic Orange (`#E8621A`) is reserved for the insight treatment. Do not use it elsewhere.
- **The grammar must be backward-compatible across THREE pre-existing render surfaces.** Existing `comic-episodes` episodes (including the episode 001 showcase), all pre-existing `comic-slides` protocol compositions, and all pre-existing `hud-sm-shorts` compositions must render unchanged. `viz` is shared by all three. Verify with `@sa/render-diagnostics`'s capture-and-diff harness — that's the tool the comic-package split used to prove bit-identity, and it's how this SOW's `viz` changes get verified against the comic packages.
- **Notation primitives are shared, behind their own subpath.** They live at `@sa/render-remotion/viz/notation`, are SVG-asset-free, expose the §6A two-driver `termStates` interface, and confine the LaTeX engine to that subpath. Build them driver-agnostic, test against `termTimeline` first (in the viz harness), then wire the `comic-episodes` speech driver. Do not embed the IR or TTS dependency in the shared primitive, and do not put notation in the `viz` barrel.
- The two test deliverables are not the same thing. The moment-format corpus (`comic-episodes`) tests the grammar and compiler; the viz harness (`render-remotion`) tests the shared primitives. The render-identical bar (§9.3) is verified against real pre-existing compositions in all three products, not corpus fragments.
- `@sa/motion` and `@sa/render-cli` must stay React/Remotion-free and tsx-importable. New compiler logic goes in `@sa/render-cli` or `comic-episodes`'s IR pipeline (`packages/comic-episodes/src/render/`) — never Remotion-rendering code in `render-cli`.
- New `viz` / `viz/notation` primitives must be SVG-asset-free. KaTeX's `woff2` fonts are a distinct accepted asset class scoped to `viz/notation`; flag the webpack-config change for `comic-episodes` AND `hud-sm-shorts` in the Phase D `install.sh`.
- **Build artifacts must NOT land inside `packages/*/`.** The comic-package split established `.render-cache/` and `.episode-cache/` at the repo root, with a `make hygiene-check` target wired into the pre-push hook that fails if any `packages/*/.render-cache/` directory appears. The Motion Canvas diagram cache (§5.3) goes under `.render-cache/comic-episodes/diagrams/` at the repo root, not inside the package.
- §10.6 (cadence) and §10.9 (LaTeX engine) should both be resolved before this is handed to an implementing Claude — 10.9 because Phase A cannot complete without it, 10.6 because the implementer should not inherit an unconfirmed ~15-week plan.

### 11.1 Delivery conventions to reuse

The Shared Package Extraction deliverable and the Comic Package Split deliverable established conventions this SOW's deliverables should match. The Comic Package Split refined several conventions worth highlighting (lessons learned across Phase 3a/3b and three supplements):

- **Single-directory tarball** — everything inside `payload/`; extracting at the repo root adds exactly one untracked entry.
- **`install.sh`** — phase-structured, idempotent, reversible (`<file>.bak` on first run only), fail-loud (a Node patcher throws on any drifted anchor and writes nothing), network-free, deletes its own tarball on success.
- **`verify.sh` — always shipped, even with supplements.** Supplement payloads should be self-contained even when they layer on a parent; missing-script issues during verify cost real time. Every deliverable includes its own verify.sh.
- **Pre-flight scans must include string literals, not just imports.** The Comic Package Split's most painful supplements (supplement-2's `COMIC_PACKAGE_REL` constant; supplement-2's `preflight-audio.mjs` `__dirname`-relative lookup) were caused by `path.join(...)` and runtime-constructed paths that don't appear in `import` statements and were missed by the import-only pre-flight. Any new patcher in this SOW that moves files must `grep` for string literals containing the moved names too.
- **`git rm -rf` leaves empty directory shells on disk.** A patcher that deletes a directory must follow `git rm -rf` with an `fs.rmSync` sweep, or idempotency checks will misfire on re-runs.
- **Two-strategy idempotency.** Patches where the replacement contains the anchor (e.g. appending to a list) need a different "already applied" check than patches where the anchor disappears (e.g. path renames). The Comic Package Split's patcher uses `anchor.includes(replacement)` to pick the strategy; copy that pattern.
- **Lockfiles must be excluded from external-consumer scans.** `package-lock.json`, `yarn.lock`, and `pnpm-lock.yaml` mention every workspace by name but aren't consumers; npm regenerates them on next install.
- **For tsconfig path-entry patches, ship two trailing-comma variants.** JSONC tolerates trailing commas; one of two soft variants always matches the file's actual shape, the other is skipped. Avoids brittle multi-line anchors.
- **Config edits are surgical and anchored**; hand-tuned config files (`eslint.config.mjs`, the two products' webpack configs for the KaTeX font assets, `remotion.config.ts` files) are flagged for manual application, not edited silently.
- **New shared packages / subpaths** ship a `package.json` `exports`/`types` map entry so they resolve via the workspace symlink in every tsconfig — the `viz/notation` subpath gets its own `exports` entry.
- **Acceptance bar:** every pre-existing composition across all three products (`comic-slides`, `comic-episodes`, `hud-sm-shorts`) renders identically (byte-identical where achievable; visually-identical with a justified diff as the reviewed fallback) before and after. Use `@sa/render-diagnostics` for the comic packages; the hud product has its own existing render-verify path.

# SOW Revision 6 delta — folding in Decision 0001 (LaTeX engine, KaTeX 0.17.0)

**Status:** delta to Revision 5; ready to merge.
**Authored:** 2026-05-23.
**Resolves:** §10.9 — LaTeX engine choice and confining mechanics.
**Companion document:** Decision 0001 — "LaTeX rendering engine for `@sa/render-remotion/viz/notation`" (r2).
**Blocks nothing.** Phase A can now start; this delta makes the SOW implementation-ready for another Claude.

---

## What Revision 6 changes (at a glance)

Eight clarifying edits and one new pointer block. Nothing in the body of Revision 5 is repudiated; this is purely integration of Decision 0001 r2's resolutions back into the SOW so the two documents agree.

1. §10.9 (body) — replace the "decision needed" content with the resolved decision (KaTeX 0.17.0, `\term` macro, `viz/notation` subpath).
2. §0.5.1 — add KaTeX 0.17.0 to the new dependency that Phase A introduces into `@sa/render-remotion`.
3. §6 — append §6.5 documenting the `\term` macro expansion (the load-bearing contract).
4. §9.1 Phase A — expand the acceptance bullet to include the seven memo §8 checklist items.
5. §9.1 Phase D — reference memo §3.2 for the per-frame render pattern, memo §6 for bundle-isolation verification.
6. §9.3 — point the "Bundle-weight isolation" bullet at memo §6's implementation (the `@sa/render-diagnostics` check).
7. §10.9 in the open-questions list — relabel **RESOLVED** with a one-line pointer.
8. §11 — add Decision 0001 to the prerequisites list.
9. **New §11.2** — "Implementation pointers for `viz/notation`" — three-line index of what the implementing Claude reads, in what order, plus three loose ends specific to viz/notation that aren't worth promoting into the body.

Phasing, the primitive catalog, the SVG-asset-free rule, the §6A two-driver interface, the corpus/harness split, the §10.6 cadence estimate, and the still-open items (§10.1 TTS word-alignment, §10.2 Motion Canvas, §10.4 sticker policy, §10.5 voice prompts, §10.6 cadence, §10.7 furniture/diagram placement, §10.8 deferred items) are all carried forward unchanged.

---

## A. Replace §10.9 (body) entirely

> ### 10.9 LaTeX rendering engine + term-addressability — RESOLVED
>
> **Resolution.** KaTeX 0.17.0, scoped to `@sa/render-remotion/viz/notation`. Bound terms are addressed through a single authored macro `\term{id}{glyphs}` that expands to KaTeX's `\htmlClass{sa-term sa-term-#1}{#2}`. KaTeX renders once per `latex` prop change (memoized); per-frame work is direct `element.style` mutation through `useLayoutEffect` against the resulting DOM tree. The §6A `termStates` interface is the only thing the primitive needs to drive emphasis — same primitive, two drivers.
>
> The full implementation specification is **Decision 0001 — "LaTeX rendering engine for `@sa/render-remotion/viz/notation`" (r2)**. That memo is normative for all viz/notation work; this SOW is the broader context. Specifically:
>
> - **§3** — `\term` macro contract and per-frame render mechanics (the implementation sketch).
> - **§4** — `viz/notation` directory layout and the `package.json` `exports` diff.
> - **§5** — webpack diffs for `comic-episodes` and `hud-sm-shorts` (the woff2 font rule).
> - **§6** — bundle-weight isolation verification (lives in `@sa/render-diagnostics`).
> - **§8** — Phase A acceptance checklist (seven items).
>
> The four axes — term-addressability, the `\term` macro, SVG-asset-free, and bundle-weight isolation — are all satisfied. Versions and conventions pinned: `katex@^0.17.0`, font filename template `static/fonts/[name].[hash:8][ext]` (matching the existing `[hash:8]` convention used by both products' SVG file-loader rules; verified against the live `comic-episodes/remotion.config.ts` and `hud-sm-shorts/remotion.config.ts`).

---

## B. Augment §0.5.1

In the paragraph listing what `@sa/render-remotion` already contains and what Phase A extends, append:

> Phase A adds one new runtime dependency to this package: `katex@^0.17.0`. The dependency is consumed only by the new `viz/notation` subpath (§4.3); webpack tree-shaking confines its bundle weight accordingly (§9.3, Decision 0001 §6). No `@types/katex` is required — KaTeX has shipped its own TypeScript types in-package since 0.16.16.

---

## C. Append §6.5

> ### 6.5 The `\term` macro contract
>
> Bound terms in any `latex` field use the authored macro `\term{id}{glyphs}`. The macro is defined in `packages/render-remotion/src/viz/notation/katexOptions.ts` and expands during KaTeX's parse phase to:
>
> ```latex
> \term{loss}{L}   →   \htmlClass{sa-term sa-term-loss}{L}
> ```
>
> …which KaTeX renders to:
>
> ```html
> <span class="sa-term sa-term-loss">L</span>
> ```
>
> `sa-term` is the universal hook (every term span in the document — `querySelectorAll('.sa-term')`). `sa-term-<id>` is the per-term hook (one term, queryable specifically). Repeated occurrences of the same term — `\term{query}{Q}` appearing twice in the attention equation — produce two spans with the same per-term class; both light up together via a single `querySelectorAll('.sa-term-query')` call. This is the load-bearing reason for using a macro rather than post-hoc string-matching against the `terms` map: see Decision 0001 §2.1.
>
> The `parse-latex-terms` compiler pass (§5.1) validates that every `\term` macro id has a matching `terms` map entry and vice versa, before the primitive ever mounts.

---

## D. Replace the §9.1 Phase A acceptance bullet

> - **Phase A:** spec doc + token additions checked into `render-remotion/src/tokens`; `easeOutQuint` (and any other missing curve) added to `@sa/motion` with the package staying React/Remotion-free and tsx-importable; the `--discovery` format pinned and the `viz-discovery` CLI working (`--list`, `--audit`); **both** test deliverables created per §8.4 — the moment-format corpus directory + `render-corpus` target + format README, and the viz harness directory + `render-harness` target + harness cases for the four existing `viz` primitives; one existing primitive (e.g. `frameCaption`) refactored to consume tokens with no render regression in any of the three consuming products (`comic-slides`, `comic-episodes`, `hud-sm-shorts`).
>
>   **§10.9 deliverables, per Decision 0001 §8 (seven items):**
>
>   1. Decision 0001 (r2) filed in the monorepo and approved by Rod.
>   2. `katex@^0.17.0` added to `@sa/render-remotion`'s `dependencies`. (No `@types/katex`.)
>   3. `packages/render-remotion/src/viz/notation/` stubbed: empty `index.ts`, `katexOptions.ts` exporting `KATEX_OPTIONS` with the `\term` macro defined, and a `README.md` explaining the subpath boundary.
>   4. `packages/render-remotion/package.json` `exports` map updated with explicit `"./viz"` and `"./viz/notation"` entries — more-specific patterns first, the existing `"./*"` glob last (Decision 0001 §4.2).
>   5. A new third `Config.overrideWebpackConfig` block added to `packages/comic-episodes/remotion.config.ts` registering the woff2/woff/ttf `asset/resource` rule (Decision 0001 §5.1).
>   6. The parallel rule added to `packages/hud-sm-shorts/remotion.config.ts` (Decision 0001 §5.2). Both webpack edits flagged for manual application per §11.1's "config edits are surgical and anchored" convention, not patched silently by `install.sh`.
>   7. Phase A `verify.sh` smoke-tests: (a) `import { KATEX_OPTIONS } from "@sa/render-remotion/viz/notation/katexOptions"` resolves under both webpack and tsx; (b) `katex.renderToString("\\term{x}{x}", KATEX_OPTIONS)` produces an HTML string containing the class `sa-term-x`.

---

## E. Augment the §9.1 Phase D acceptance bullet

After the existing Phase D bullet, append:

> The `equation` primitive implementation follows the sketch in Decision 0001 §3.2 — `useMemo(katex.renderToString)` for the once-per-`latex` HTML, `useLayoutEffect` with `querySelectorAll('[class*="sa-term-"]')` and direct `el.style` assignment for per-frame styling. No per-frame KaTeX re-renders. No React state churn on the term spans. The 800ms `term-rest-delay` named timing (§8.1) is read from the house-style tokens module, not hard-coded in the primitive.
>
> Bundle-weight isolation is verified per Decision 0001 §6 and lives in `@sa/render-diagnostics` as a permanent versioned verify-gate, not a one-shot grep. The diagnostics CLI builds both `comic-episodes` and `hud-sm-shorts` in their pre-notation state (a known commit before any notation primitive is mounted), asserts the strings `katex` and KaTeX's signature class names (`mord`, `mrel`) do not appear in the resulting bundles, and fails the build otherwise. The positive-side property (that bundles consuming `viz/notation` do pick up KaTeX correctly) is covered implicitly by the harness and corpus rendering notation correctly.

---

## F. Replace the §9.3 "Bundle-weight isolation" bullet

> - **Bundle-weight isolation.** A bundle that imports only from `@sa/render-remotion/viz` must not pull the LaTeX engine. Implementation per Decision 0001 §6: a CLI check in `@sa/render-diagnostics` builds both `comic-episodes` and `hud-sm-shorts` in their pre-notation state and grep-asserts the negative-side property against the resulting bundles. Wired into the Phase D verify gate and the standing pre-push diagnostic suite — not a one-shot Phase-D-closure check.

---

## G. Replace the §10.9 entry in the open-questions list

> ### 10.9 LaTeX rendering engine — RESOLVED in Decision 0001 (r2)
>
> KaTeX 0.17.0, scoped to `viz/notation`, `\term` macro for term-addressability. The memo is normative for implementation; §10.9 (body, above) summarizes. No further input needed from Rod; Phase A proceeds.

---

## H. Augment §11's prerequisites bullet

In the bullet that already names the Shared Package Extraction and the Comic Package Split as hard prerequisites, append:

> - **Decision 0001 — "LaTeX rendering engine for `@sa/render-remotion/viz/notation`" (r2)** — normative for all viz/notation implementation work. Phase A cannot complete without applying its §8 checklist; Phase D cannot start with a different LaTeX engine. The memo is filed alongside this SOW and is co-versioned with it.

---

## I. New §11.2 — Implementation pointers for `viz/notation`

Append after the existing §11.1 ("Delivery conventions to reuse"):

> ### 11.2 Implementation pointers for `viz/notation`
>
> For the Claude assigned to implement the notation primitives, read in this order:
>
> 1. **Decision 0001 (r2) — the LaTeX engine memo.** Specifically §3 (macro + per-frame mechanics — the implementation sketch you will be expanding), §4 (subpath layout + `package.json` `exports` diff), §5 (webpack diffs for both consuming products), §6 (bundle isolation verification), §8 (Phase A acceptance checklist). This memo is normative; if it conflicts with anything in the SOW body, the memo wins on viz/notation matters.
> 2. **SOW §6A — the two-driver interface.** The `equation` primitive must accept either `termStates` (driver-supplied, per-frame, used by the `comic-episodes` adapter) or `termTimeline` (self-contained, used by `hud-sm-shorts`). Build and test against `termTimeline` first — in the viz harness (§8.4), with no `comic-episodes` dependency — then build the `comic-episodes` `termEvents` → `termStates` adapter and wire the speech driver. This ordering satisfies §9.3's render-identical bar naturally: the hud path is proven before the episode path attempts to alter anything in `comic-episodes`.
> 3. **SOW §4.3 — the notation primitive catalog.** Seven shared primitives go in `viz/notation` (Equation, TheoremBox — which subsumes LemmaBox via its `kind` param, DefinitionBox, Algorithm, ProofStep, NotationGlossary, CitationPop) plus the one `comic-episodes`-only exception (`paper-spine`). Each ships a `.discovery.md` per §8.3 and ≥2 harness cases (plus, for notation primitives, one case per §6A driver) per §8.4.
>
> Three loose ends specific to viz/notation that don't merit promotion into the SOW body but should not be re-discovered mid-implementation:
>
> - **Hash length is `[hash:8]`.** Both consuming products' existing SVG file-loader rules use that hash length (verified live against `hud-sm-shorts/remotion.config.ts` and `comic-episodes/remotion.config.ts`). The new woff2 rules adopt the same. Do not normalize the existing SVG rules while you are in the file; just match.
> - **Webpack 5 `asset/resource` vs file-loader template syntax differ.** The existing SVG rules use file-loader and write `[name].[hash:8].[ext]` (a dot before `[ext]`). The new font rules use webpack 5's `asset/resource` type and write `[name].[hash:8][ext]` (no dot — `[ext]` already includes the leading dot in webpack 5's asset-module conventions). Both are correct for their respective loaders; the difference is not a typo.
> - **`viz/index.ts` must never re-export from `viz/notation`.** A casual `export * from "./notation"` in the `viz` barrel would silently break the bundle-weight isolation invariant by promoting KaTeX into every bundle that imports any `viz` primitive — including dialogue-only episodes and notation-free hud posts. The `@sa/render-diagnostics` check from Phase D's verify gate is the long-term enforcement; code review on `viz/index.ts` is the short-term. Treat any PR that touches `viz/index.ts` as bundle-impacting.
>
> Everything else — primitive catalog, two-driver interface, term-binding compiler passes, the corpus/harness split, the SVG-asset-free rule, the hash length, the version pin — is already specified in the SOW body or Decision 0001 (r2). If something looks unspecified, search both before assuming a gap; if it is genuinely unspecified, raise it as a question rather than inventing the answer.

---

## End of Revision 6 delta

Apply changes A–I above to the SOW Revision 5 body. Revision 6 is purely additive integration of Decision 0001 (r2) — no facts, phases, primitives, acceptance bars, or open questions from Revision 5 (other than §10.9) are altered. The result is implementation-ready for Phase A.

# Decision 0001 — LaTeX rendering engine for `@sa/render-remotion/viz/notation`

**Status:** Proposed — pending Rod's sign-off; all three open items from r1 resolved (see §9)
**Closes (when approved):** SOW Revision 5, §10.9 — only.
**Does NOT close:** the rest of Phase A's gate (house-style spec, pinned notation tokens per §10.3, discovery format, viz-discovery CLI, corpus/harness READMEs). Phase D depends on those too, not on this memo alone.
**Authored:** 2026-05-23
**Revision:** r3 — corrects an over-claim in r2 that this memo's approval would let Phase D begin (it would not; Phase A has additional gates). Earlier revisions folded in the actual `hud-sm-shorts/remotion.config.ts`, the KaTeX 0.17.0 changelog (released 2026-05-22), and Rod's confirmations on subpath naming and hash length.

---

## 1. Decision

The `equation` primitive and every other notation primitive with addressable terms will use **KaTeX**, scoped to a new `@sa/render-remotion/viz/notation` subpath. Bound terms are addressed through a single authored macro:

```latex
\term{loss}{L}     % "L" rendered, addressable as term id "loss"
\term{accuracy}{\text{CE}(y,\hat{y})}
\term{complexity}{\lambda\Omega(\theta)}
```

The macro expands to KaTeX's `\htmlClass` command, producing a DOM tree with stable per-term span classes. React renders KaTeX once per `latex` change (memoized) and drives per-term styling per-frame through direct style assignment — never per-frame KaTeX re-renders. The §6A `termStates` interface receives whatever styling map the driver (`comic-episodes` speech driver or `hud-sm-shorts` scene-timing driver) computes for the current frame, and the primitive paints it.

The rest of this memo justifies each piece of that decision against the four axes the SOW lays out in §10.9, specifies the `\term` macro contract, gives the exact `package.json` and webpack diffs for the two consuming products, and enumerates what this decision rules out.

## 2. The four axes, walked

### 2.1 Axis 1 — Term-addressability

Term-binding (§6, §6A) requires that, after rendering, every occurrence of a bound term be a queryable, stylable node — not a pixel region, not a path, not a glyph buried in flat SVG output. KaTeX renders to HTML by default (`output: "html"`), producing a tree of nested `<span>` elements. Standard KaTeX commands like `\htmlClass{className}{content}` wrap their content in a `<span class="className">…</span>`, and `\htmlId{id}{content}` attaches a DOM id. Both pass through KaTeX's renderer unchanged when the option `trust: true` (or a narrower predicate, see §3.2) is supplied.

This is what makes the `\term` macro work. After rendering, a `querySelectorAll('[class*="sa-term-"]')` returns every term span — repeated terms included. The §6.2 example where `query` appears twice in `Attention(Q,K,V) = softmax(QK^T / √d_k)V` lights up both Qs in lockstep, with no string-matching, no glyph counting, no per-render registry. The macro is the addressability mechanism. The DOM is the data structure.

A pre-rendered flat-SVG approach (build-time `\term` extraction → static SVGs) fails this axis: SVG output strips most of the structural markers KaTeX uses internally, and even where `\htmlId` survives in the SVG path, the multi-occurrence case (`query` appearing twice) doesn't, because SVG export typically collapses repeated subexpressions. KaTeX's HTML output preserves them naturally.

### 2.2 Axis 2 — The `\term{id}{glyphs}` macro

KaTeX accepts user-defined macros at render time through the `macros` option, with `#1`, `#2` parameter substitution. The full definition lives in §3 below, but the load-bearing observation is that this is *boring infrastructure* — KaTeX has supported macros since v0.5, and `\htmlClass` since v0.10. The macro expansion happens during KaTeX's parse phase, before HTML emission, so the resulting DOM is indistinguishable from one where the author hand-wrote `\htmlClass` everywhere. `EquationExtractor` (§7.3) inserts `\term` macros automatically; hand-authored equations include them directly; both paths go through the same expansion.

MathJax could do the same thing — it also supports user macros and HTML-introducing commands. The reason KaTeX wins on this axis is performance, not capability (see §2.4).

### 2.3 Axis 3 — SVG-asset-free

The §0.5 / §9.3 rule is that no `viz` or `viz/notation` primitive may import a `.svg` *asset file*, because `hud-sm-shorts`'s webpack (`svgo: false`) and the comic packages' webpack (`svgo: true`, inherited from the historical animated-comic config and preserved in `@sa/comic-slides` and `@sa/comic-episodes`) process SVG assets differently. A shared primitive importing an `.svg` would be processed inconsistently between consumers, breaking the render-identical bar.

KaTeX renders to **HTML+CSS, not SVG**, and ships its math glyphs as **`woff2` font files**, not SVG assets. There are no `.svg` import statements anywhere in KaTeX's distribution. This is a strict, mechanical satisfaction of axis 3.

The `woff2` fonts are a distinct, explicitly-accepted asset class. The SOW makes this distinction explicit in §0.5 and §10.9: "SVG-asset-free" is about `.svg` imports, not "zero assets." KaTeX's eight font families (KaTeX_Main, KaTeX_Math, KaTeX_AMS, KaTeX_Caligraphic, KaTeX_Fraktur, KaTeX_SansSerif, KaTeX_Script, KaTeX_Size) ship as `woff2` files and must be bundled by each consuming product's webpack config (§5 below). That's deliberate, real, and one-time-per-product.

### 2.4 Axis 4 — Bundle-weight isolation

The SOW's hardest constraint: a bundle that imports only from `@sa/render-remotion/viz` must not pay for the LaTeX engine. A dialogue-only `comic-episodes` episode, a notation-free `hud-sm-shorts` post, and a Pipeline A `comic-slides` protocol all import `viz` primitives without ever wanting KaTeX in their bundles. This is what justifies a separate subpath — `viz/notation` rather than the `viz` barrel — and it's what makes the "dialogue-heavy episodes stay cheap" non-goal (§1.3) actually achievable.

KaTeX cooperates because its npm package is a normal ES module with no top-level side effects. Webpack tree-shakes cleanly along module boundaries. If `viz/notation/index.ts` is the only place that imports `katex`, and `viz/index.ts` never re-exports from `viz/notation`, then a consumer's `import { BulletReveal } from "@sa/render-remotion/viz"` produces a module graph that doesn't touch `viz/notation`, and KaTeX is excluded from the resulting bundle. This is verifiable as a one-shot check in Phase D's definition-of-done by inspecting the built bundles for the two products — see §6.

KaTeX's bundle weight, for context: roughly 280 KB of JS minified (~85 KB gzipped) plus the woff2 fonts. The fonts are loaded only when a notation primitive actually mounts (a `<style>` reference to a `@font-face` resource triggers the font fetch lazily), so the asset weight is dynamic-but-opt-in. The JS weight is what the subpath isolation eliminates for notation-free bundles.

MathJax weighs roughly 2–3× more JS and is harder to tree-shake (its modular package structure was designed for v2's runtime, and v3's TypeScript surface is improving but still bulkier in practice). On a per-bundle basis MathJax could be made to work, but the burden of proving each notation-free bundle stays clean would be higher.

## 3. The `\term` macro — definition and per-frame mechanics

### 3.1 Macro expansion

```typescript
// packages/render-remotion/src/viz/notation/katexOptions.ts
import type { KatexOptions } from "katex";

export const KATEX_OPTIONS: KatexOptions = {
  output: "html",
  throwOnError: false,
  strict: "ignore",                     // suppress "trust" warnings
  trust: ({ command }) => command === "\\htmlClass",
  macros: {
    "\\term": "\\htmlClass{sa-term sa-term-#1}{#2}",
  },
};
```

A bound term `\term{loss}{L}` expands during KaTeX's parse phase to `\htmlClass{sa-term sa-term-loss}{L}`, which renders to:

```html
<span class="sa-term sa-term-loss">L</span>
```

The `sa-term` class is the universal hook (all term spans, queryable with one selector). The `sa-term-<id>` class is the per-term hook (one term, queryable specifically). The `sa-` prefix prevents collisions with any classes KaTeX itself uses or that a consumer's app-level CSS might define.

`strict: "ignore"` suppresses KaTeX's warning that `\htmlClass` is a trust-requiring command; `trust` is the actual gate. Narrowing `trust` to `command === "\\htmlClass"` keeps the door open *only* for our macro's expansion — every other trust-requiring command (`\includegraphics`, `\href`, etc.) stays blocked. The `\term` macro is the only HTML-introducing surface the equation primitive exposes; the macro id space is constrained to the strings the authoring tools emit, all of which `parse-latex-terms` (§5.1) validates.

### 3.2 Per-frame render mechanics

The expensive operation is `katex.renderToString(latex, KATEX_OPTIONS)`. It must happen exactly once per `latex` prop change — never per frame. Per frame, the only work is reading `termStates` and applying styles to existing DOM nodes.

```tsx
// packages/render-remotion/src/viz/notation/Equation.tsx (sketch)
import katex from "katex";
import "katex/dist/katex.min.css";
import React, { useLayoutEffect, useMemo, useRef } from "react";
import { useCurrentFrame, useVideoConfig } from "remotion";
import { KATEX_OPTIONS } from "./katexOptions";

type TermState = "dim" | "rest" | "highlight";

interface EquationProps {
  latex: string;
  terms?: Record<string, { color?: string }>;
  termStates?: Record<string, TermState>;          // driver-supplied
  termTimeline?: { termId: string; state: TermState; atMs: number }[];
  reveal?: "all-at-once" | "left-to-right" | "term-by-term" | "at-mention";
  // ...layoutProps
}

export const Equation: React.FC<EquationProps> = ({
  latex, termStates, termTimeline, terms,
}) => {
  // (1) Render KaTeX once per latex change.
  const html = useMemo(
    () => katex.renderToString(latex, KATEX_OPTIONS),
    [latex],
  );

  const containerRef = useRef<HTMLDivElement>(null);
  const frame = useCurrentFrame();
  const { fps } = useVideoConfig();

  // (2) Resolve termStates for THIS frame.
  //     If a driver supplied termStates, use them directly.
  //     If a self-contained termTimeline was passed (hud path),
  //     walk it forward to the current frame's ms.
  const tMs = (frame / fps) * 1000;
  const resolved = useMemo<Record<string, TermState>>(() => {
    if (termStates) return termStates;
    if (!termTimeline) return {};
    const out: Record<string, TermState> = {};
    for (const entry of termTimeline) {
      if (entry.atMs > tMs) break;
      out[entry.termId] = entry.state;
    }
    return out;
  }, [termStates, termTimeline, tMs]);

  // (3) Per-frame: apply styles to the term spans by class lookup.
  //     useLayoutEffect runs synchronously after DOM mutations, before paint.
  useLayoutEffect(() => {
    const root = containerRef.current;
    if (!root) return;
    const spans = root.querySelectorAll<HTMLElement>("[class*='sa-term-']");
    for (const el of spans) {
      const m = /sa-term-([^\s]+)/.exec(el.className);
      if (!m) continue;
      const termId = m[1];
      const state = resolved[termId] ?? "rest";
      el.style.color = colorForState(state, terms?.[termId]);
      el.style.transition = "color 800ms cubic-bezier(0.33, 1, 0.68, 1)";
    }
  }, [resolved, terms, html]);

  return <div ref={containerRef} dangerouslySetInnerHTML={{ __html: html }} />;
};
```

A few choices worth flagging:

- **`useLayoutEffect`, not `useEffect`.** Remotion captures frames synchronously; we need the styles applied before paint, not after. `useLayoutEffect` runs before the browser's next paint.
- **Direct style assignment, not React state.** Setting `el.style.color` directly avoids re-rendering KaTeX's HTML tree. The DOM is stable across frames; only the styles change. This is what makes per-frame cost trivial.
- **The 800ms transition is the `term-rest-delay` named timing** (§8.1, §6.2). It's hard-coded in the sketch above; the real implementation reads it from the house-style tokens module.
- **`reveal` modes** are layered on top of this foundation by manipulating per-span opacity or clip-path on the same DOM, again without re-rendering KaTeX. The full implementation lives in Phase D.

### 3.3 Failure modes

The §6.4 failure list maps cleanly onto this design:

- **Term mentioned in speech but not in any overlay.** `parse-speech-terms` emits a `term-highlight` event with a target overlay that doesn't carry that term in its `terms` map; the adapter passes through `termStates` for the active equation; the equation primitive has no span matching that id, so `querySelectorAll` returns nothing and the event is a no-op. Compiler warning surfaced upstream.
- **Term in overlay but never mentioned in speech.** The span renders at the "rest" color forever; no warning needed.
- **`\term` macro id with no `terms` map entry, or vice versa.** Caught by `parse-latex-terms` (§5.1) at compile time, not at render time. The primitive doesn't need a guard.
- **TTS word-alignment unavailable.** Falls back to the character-count heuristic per §6.4; doesn't affect this primitive.

## 4. The `viz/notation` subpath structure

### 4.1 What's already in place

`@sa/render-remotion`'s `package.json` already exports:

```json
"exports": {
  ".":   { "default": "./src/index.ts" },
  "./*": { "default": "./src/*.ts" }
}
```

The `./*` glob means `@sa/render-remotion/viz` is *not* strictly resolved through the exports map for workspace consumers (the glob would map to `./src/viz.ts`, which doesn't exist). What actually works today is the combination of (a) webpack aliases in each consuming product's `remotion.config.ts` that map `"@sa/render-remotion"` to `packages/render-remotion/src`, and (b) tsconfig paths that do the same for the TypeScript compiler. Webpack and tsc then do directory resolution from there, finding `src/viz/index.ts` for an import of `@sa/render-remotion/viz`. The existing `src/viz/index.ts` header documents this explicitly: *"the alias is already wired in both products' webpack configs and tsconfig path maps via the existing `@sa/render-remotion/*` glob, so no new package.json / tsconfig entry is needed."*

For `viz/notation` to follow the same pattern, the same resolution does the work — webpack and tsc will find `src/viz/notation/index.ts` from `@sa/render-remotion/viz/notation` via the same alias mechanism. No package.json or tsconfig change is strictly required to make imports resolve.

### 4.2 What this decision proposes to add anyway

Even though it isn't required for resolution, the package.json `exports` map should grow explicit entries for the two subpaths. This is hygiene: the exports map is the most-readable specification of the package's public surface, and the bundle-weight isolation claim (§2.4) is easier to reason about when the boundary is named explicitly. The proposed diff:

```diff
 "exports": {
   ".":   { "default": "./src/index.ts" },
+  "./viz":          { "default": "./src/viz/index.ts" },
+  "./viz/notation": { "default": "./src/viz/notation/index.ts" },
   "./*": { "default": "./src/*.ts" }
 }
```

Order matters: more-specific patterns first, the glob last as a fallback. This is the standard exports-map ordering convention.

### 4.3 Directory layout

```
packages/render-remotion/src/viz/
├── index.ts            # existing — re-exports BulletReveal, ValueCounter, etc.
├── motionHooks.ts      # existing
├── primitives.tsx      # existing
├── utils.ts            # existing
└── notation/           # new in Phase D (stubbed in Phase A)
    ├── index.ts        # re-exports Equation, TheoremBox, etc.
    ├── katexOptions.ts # the KATEX_OPTIONS const, including the \term macro
    ├── Equation.tsx
    ├── Equation.discovery.md
    ├── TheoremBox.tsx
    ├── TheoremBox.discovery.md
    ├── DefinitionBox.tsx
    ├── DefinitionBox.discovery.md
    ├── Algorithm.tsx
    ├── Algorithm.discovery.md
    ├── ProofStep.tsx
    ├── ProofStep.discovery.md
    ├── NotationGlossary.tsx
    ├── NotationGlossary.discovery.md
    ├── CitationPop.tsx
    └── CitationPop.discovery.md
```

**Phase A stubs:** `notation/index.ts` exists and exports nothing; `notation/katexOptions.ts` exists and exports `KATEX_OPTIONS` with the macro definition; the package.json exports diff above is checked in. No primitives yet — those are Phase D. The stub is what makes Phase B's "viz primitives extended additively" verifiable without Phase D being underway, and what gives Phase D a home to build into.

**Critically:** `viz/index.ts` does not re-export from `viz/notation`. The two are siblings. A consumer importing `@sa/render-remotion/viz` resolves to `src/viz/index.ts`, whose module graph never touches `src/viz/notation/*`, and webpack tree-shakes accordingly. This is the mechanical basis for the bundle-weight isolation claim.

## 5. Webpack configuration — the two consumers

Both consuming products need two new webpack rules to bundle the KaTeX font assets that the KaTeX CSS references. Remotion's base webpack config already handles CSS imports (`import "katex/dist/katex.min.css"` works out of the box because Remotion ships with `style-loader` + `css-loader`), so the only addition is `woff2` (and `woff`/`ttf` as defensive fallbacks for older clients of the same fonts).

### 5.1 `packages/comic-episodes/remotion.config.ts`

The existing config chains two `Config.overrideWebpackConfig` calls — one for `node:` protocol externals, one for the workspace aliases and the SVG rule. The KaTeX additions go in a third chained call, deliberately separate so the patch is surgical and the existing two calls are untouched. This matches §11.1's "Config edits are surgical and anchored" convention.

```diff
 // ─── node:protocol-externals ─────────────────────────────────
 Config.overrideWebpackConfig((cfg) => { /* … */ });

 import path from "path";

 Config.setLevel("info");

 Config.overrideWebpackConfig((config) => {
   const pkgRoot = process.cwd();
   const brandSrc = path.resolve(pkgRoot, "..", "brand", "src");
   /* … existing aliases + SVG rule unchanged … */
 });

+// ─── KaTeX font assets ───────────────────────────────────────
+// KaTeX renders LaTeX to HTML+CSS and ships its math glyphs as woff2
+// font files. Remotion's base config handles the CSS import
+// (`import "katex/dist/katex.min.css"` in the notation primitives);
+// this rule lets webpack process the font URL() references inside
+// that CSS. Required only because @sa/render-remotion/viz/notation
+// is consumed by this package. See SOW §10.9.
+Config.overrideWebpackConfig((config) => ({
+  ...config,
+  module: {
+    ...config.module,
+    rules: [
+      ...(config.module?.rules ?? []),
+      {
+        test: /\.(woff2?|ttf)$/,
+        type: "asset/resource",
+        generator: {
+          filename: "static/fonts/[name].[hash:8][ext]",
+        },
+      },
+    ],
+  },
+}));

 Config.setVideoImageFormat("png");
 Config.setOverwriteOutput(true);
 Config.setPublicDir(path.resolve(process.cwd(), "..", "assets", "public"));
```

### 5.2 `packages/hud-sm-shorts/remotion.config.ts`

The hud config has a single existing `Config.overrideWebpackConfig` call (the aliases + the SVG rule with `svgo: false`). The KaTeX font addition is a SECOND chained call slotted between the existing override and `Config.setPublicDir`. Identical shape and identical `[hash:8]` filename template to the comic-episodes diff above — confirmed by inspecting the existing SVG rules in both files, which both use `static/media/[name].[hash:8].[ext]`.

```diff
 Config.overrideWebpackConfig((config) => {
   const pkgRoot = process.cwd();
   /* … existing aliases + SVG rule with svgo: false, unchanged … */
 });

+// ─── KaTeX font assets ───────────────────────────────────────
+// Mirrors the rule added to comic-episodes/remotion.config.ts.
+// KaTeX renders LaTeX to HTML+CSS and ships its math glyphs as
+// woff2 font files; Remotion's base config handles the CSS import
+// (`import "katex/dist/katex.min.css"` in the notation primitives),
+// this rule lets webpack process the font URL() references inside
+// that CSS. See SOW §10.9, decision memo §5.
+Config.overrideWebpackConfig((config) => ({
+  ...config,
+  module: {
+    ...config.module,
+    rules: [
+      ...(config.module?.rules ?? []),
+      {
+        test: /\.(woff2?|ttf)$/,
+        type: "asset/resource",
+        generator: {
+          filename: "static/fonts/[name].[hash:8][ext]",
+        },
+      },
+    ],
+  },
+}));

 Config.setPublicDir(path.resolve(process.cwd(), "..", "assets", "public"));
```

Per §11.1's "hand-tuned config files… flagged for manual application, not edited silently" convention, this diff is documented here and the Phase D `install.sh` will surface it as a manual step rather than silently patching. The same applies to the comic-episodes block in §5.1.

### 5.3 `comic-slides` — explicitly out of scope

Pipeline A protocols don't use notation today; `@sa/comic-slides`'s `remotion.config.ts` does not need the font rule. If a future protocol wants an equation on a slide, the same one-rule addition applies to `comic-slides/remotion.config.ts` at that time. This is called out as a non-goal in §1.2 of the SOW and is preserved here.

### 5.4 `@sa/render-remotion` package.json

```diff
   "dependencies": {
+    "katex": "^0.17.0"
   }
```

KaTeX is pinned to `^0.17.0`. The 0.17.0 release shipped 2026-05-22 (one day before this memo). Its sole breaking change is to the INTERNAL `__defineFunction` API — an extension-author escape hatch added in 0.16.5, used to register custom KaTeX commands outside the standard `macros` option. Our design uses the standard `macros` option only; we never touch `__defineFunction`. Every other public surface this decision depends on (`renderToString`, `macros`, `\htmlClass`, the `trust` predicate, the `output: "html"` mode) is unchanged. The other 0.17.0 change is a typing/destructuring perf improvement to the same `defineFunction` internal — pure upside.

A more conservative alternative would be `^0.16.47` (the last 0.16 release, 2026-05-16). The 0.16 line is rock-solid: the `\htmlClass` and `macros` API has been stable since 0.10. For a brand-new dependency that's only consumed in a NEW subpath that doesn't yet exist (`viz/notation`), there's no upgrade pressure either way — `^0.17.0` is the simpler default and 0.17.x doesn't break us; `^0.16.47` is the more risk-averse default and forfeits nothing real. Pinning to `^0.17.0` unless Rod prefers otherwise.

No `@types/katex` needed. KaTeX has shipped its own TypeScript types in-package since 0.16.16 (Dec 2024).

## 6. Bundle-weight isolation — verification obligation

The claim that "a bundle importing only `@sa/render-remotion/viz` does not pull KaTeX" is mechanical, but it is verifiable, and it should be verified before Phase D closes. Phase D's definition-of-done includes this check, per §9.1 of the SOW:

> the LaTeX engine and its font assets are confined to the `viz/notation` subpath (a bundle importing only `@sa/render-remotion/viz` does not pull KaTeX — verified by inspecting both `comic-episodes` and `hud-sm-shorts` bundle outputs)

The check is straightforward and lives in the Phase D `verify.sh`:

1. Build `comic-episodes` and `hud-sm-shorts` in their pre-notation state (a known commit before any notation primitive is used in any composition).
2. Grep the resulting webpack bundle for the string `katex` (and for any of KaTeX's signature class names like `mord` or `mrel`).
3. The grep must return nothing.

If a `comic-episodes` episode or a `hud-sm-shorts` post then imports from `@sa/render-remotion/viz/notation`, that bundle SHOULD pick up KaTeX — the test is the negative side, that bundles using only `viz` do not. The positive side is implicitly covered by the test corpus and harness (§8.4) actually rendering notation correctly.

`@sa/render-diagnostics` is the right home for codifying this as a permanent verify-gate rather than a one-shot grep — Phase D adds a check to that package's CLI that reads two named pre- and post-notation bundles and asserts the negative-side property. This stays in line with the package's "permanent, versioned diagnostics" mandate and prevents future regressions where a casual `viz/index.ts` re-export accidentally promotes notation into the cheap path.

## 7. What this decision rules out

For completeness and to forestall later second-guessing, here is what was considered and rejected against the four axes:

**MathJax.** Also DOM-capable; also supports user macros and HTML-introducing commands. Rejected on axis 4: roughly 2–3× the JS bundle weight of KaTeX, and tree-shaking is harder because MathJax v3's modular structure was designed for v2-compatible runtime entry points rather than for a webpack-bundled environment. KaTeX is purpose-built for inline rendering in modern bundlers; MathJax is purpose-built for typesetting research papers in browsers. Different products for different problems.

**Pre-rendered SVG from a build step.** A script that, at build time, runs KaTeX (or MathJax) over every authored equation and writes static SVGs into the assets tree. Rejected on axis 1: SVG output collapses repeated subexpressions and strips most of the structural markers that make term-binding work. The §6.2 example where `Q` and `K` each appear twice in the attention equation cannot be made to highlight both occurrences via static SVG without rebuilding the addressability machinery on top — at which point the engineering cost exceeds simply running KaTeX at render time. The HTML path runs KaTeX once per `latex` change anyway; the build-time path adds operational complexity for no measurable saving.

**Temml** (a KaTeX-adjacent project that emits MathML). Rejected on axes 1 and 3: MathML rendering quality varies across browsers (Firefox renders it well; Chromium-based browsers, which Remotion's renderer uses, render it inconsistently), and the styling story for per-term emphasis through MathML is substantially worse than HTML+CSS. The promise of MathML was a standard math-typesetting layer in browsers; in 2026 that promise remains unfulfilled in the renderers we care about.

**Custom typesetting in TypeScript.** Out of scope by an order of magnitude.

**Promoting notation into the `viz` barrel.** Rejected on axis 4: it would break the "dialogue-heavy episodes stay cheap" non-goal (§1.3) by forcing every `viz` consumer to either pay for KaTeX or to maintain a tree-shaking discipline that is too easy to break by accident. The subpath separation makes the cost explicit at the import statement.

## 8. Phase A acceptance for this decision

For the decision to be considered settled (i.e., for Phase A to close on §10.9 specifically), the following must be in place:

1. This memo, filed in the monorepo and approved by Rod.
2. `katex` added to `@sa/render-remotion`'s `dependencies` at a pinned version range; `@types/katex` to `devDependencies` if not folded in by `katex` itself.
3. The `viz/notation` directory stubbed: an empty `index.ts`, the `katexOptions.ts` module with `KATEX_OPTIONS` and the `\term` macro defined, and a README explaining the boundary.
4. The `package.json` `exports` map updated per §4.2.
5. The third `Config.overrideWebpackConfig` block added to `packages/comic-episodes/remotion.config.ts` per §5.1.
6. The parallel webpack rule applied to `hud-sm-shorts`'s webpack config per §5.2 (manually if its config is hand-tuned, per §11.1 conventions).
7. The Phase A `verify.sh` smoke-tests that (a) `import { KATEX_OPTIONS } from "@sa/render-remotion/viz/notation/katexOptions"` resolves under both webpack and tsx, and (b) a trivial `katex.renderToString("\\term{x}{x}", KATEX_OPTIONS)` call produces an HTML string containing the class `sa-term-x`.

Items 1 through 6 are mechanical. Item 7 is the only one with real subtlety — it requires the package's stub to be reachable through the standard resolution paths in both consuming products. If item 7 cannot be made to pass in Phase A, that signals a resolution-mechanic problem this memo did not foresee, and we revisit before Phase D starts.

## 9. Resolutions (all open items from r1 closed)

The r1 draft of this memo left three items pending Rod's input. All three are now resolved and the answers are folded into the body above; this section is a recap so the audit trail is on-document.

**Version pin.** Resolved to `^0.17.0`. KaTeX 0.17.0 shipped 2026-05-22; its only breaking change is to the internal `__defineFunction` extension-author API, which this design does not use. The public macros / `\htmlClass` / `renderToString` / `trust` surface is unchanged. See §5.4 for the rationale and the more-conservative `^0.16.47` alternative.

**Font filename hash length.** Resolved to `[hash:8]`. Both consuming products' existing SVG file-loader rules use `static/media/[name].[hash:8].[ext]` (verified against the actual `comic-episodes/remotion.config.ts` and `hud-sm-shorts/remotion.config.ts`); the new font rules use the matching `static/fonts/[name].[hash:8][ext]` template. Consistent across products, no normalization debt.

**Subpath naming.** Resolved to `viz/notation`. Matches the SOW's vocabulary; the package.json `exports` diff in §4.2 commits to that string.

Otherwise: this memo's commitments are ready to apply. Phase A's `verify.sh` will exercise items 1–7 of the §8 acceptance checklist; once those pass, §10.9 is mechanically settled in the codebase.

**Scope check.** This memo closes §10.9 only. It does NOT by itself unblock Phase D. The full Phase A gate also requires (a) the house-style spec for the new `viz/notation` primitives, and (b) pinned hex values for the new notation tokens — `equation-rest`, `equation-dim`, `equation-highlight`, `theorem-border`, `definition-fill`, `algorithm-line-current`, and the rest enumerated in the SOW — which §10.3 flags as needing Rod's sign-off before any Phase D primitive is built. Building `TheoremBox` or `DefinitionBox` against unpinned tokens would mean inventing visual designs the gate is supposed to pin, then reworking them when the spec lands.

# SOW: Visual Grammar Extension for arXiv-Grade Episodes

**Revision 7 — Decisions 0001/0002/0003 integrated; corpus-location correction**
**Sovereign Agents monorepo · `packages/comic-episodes` + `packages/comic-slides` + `packages/render-remotion` · Post-v1 §12–§14 consolidated**

---

## Revision history

- **Revision 1** — authored before the Shared Package Extraction landed; described all primitives as net-new work inside `packages/animated-comic`.
- **Revision 2** — reconciled with the completed extraction (`@sa/motion`, `@sa/render-cli`, `@sa/render-remotion/viz`); reframed Phase B as "extend four, build six"; added `▸ Status / Home` lines; propagated the SVG-asset-free constraint.
- **Revision 3** — reclassified the notation primitives as shared; added §6A (the two-driver `termStates` interface), §10.9 (LaTeX engine + `\term` macro), §8.3 (`--discovery` format), §8.4 (test corpus as an owned deliverable).
- **Revision 4** — closed two structural gaps and corrected a budget: the test-harness split (§8.4), notation moved behind its own subpath (§4.3, §10.9, §0.5), Phase A re-budgeted (§2, §10.6).
- **Revision 5** — reconciled with the completed comic-package split: the monolithic `packages/animated-comic` no longer exists; its source was split along the pipeline boundary into `@sa/comic-slides` (Pipeline A) and `@sa/comic-episodes` (Pipeline B), with `@sa/comic-primitives` and `@sa/comic-ids` underneath. Verified pixel-identical across three aspect ratios on both pipelines. This SOW targets `@sa/comic-episodes`. §9.3's render-identical bar now covers two pre-existing comic render surfaces, not one. Phase structure, primitive catalog, acceptance criteria, KaTeX decision, `viz/notation` subpath design, and budget were unchanged from Revision 4.
- **Revision 6** — purely additive integration of Decision 0001 (r2) — LaTeX engine resolved to KaTeX 0.17.0, scoped to `viz/notation`, with the `\term` macro contract. No phases, primitives, or acceptance bars changed.
- **Revision 7 (this document)** — folds Revision 5 + Revision 6 delta into one body and updates Phase A status to reflect three shipped decisions: **Decision 0001** (LaTeX engine, §10.9 resolved), **Decision 0002** (house-style tokens and `easeOutQuint`, §10.3 + §10.5 resolved), and **Decision 0003** (discovery doc format, viz harness, `viz-discovery` audit gate, §8.3 + §8.4-scaffolding shipped). Adds §0.6 (Phase A status table), §10.10 (corpus-location correction — fixture protocols live in `content/episodes/`, not inside `packages/`), and §11.3 (fixture conventions). The remaining Phase A work is §10.4-style refactors against the now-stable token surface (the `frameCaption` refactor first), §10.6 cadence (organisational), §10.7 furniture/diagram placement (still Rod-decision), and §10.8 minor lint follow-up. Phase B can start immediately on the four already-extended `viz` primitives; Phase D blocks only on Rod's confirmation of the §10.6 cadence and the §10.7 placement.

Everything from Revision 5 / Revision 6 not contradicted below is preserved.

---

## 0. Context and motivation

### 0.1 What problem this solves

The v1 animated-comic pipeline produces episodes with three characters talking in front of an atmospheric background. This is good. It is not yet sponsor-grade, and it is not yet sufficient to convert dense technical source material — arXiv papers, framework documentation, code repositories — into episodes at the visual density needed for a daily Kurzgesagt-tier output cadence.

The deficit is structural, not stylistic. The current grammar has two text primitives (edge-style `frameCaption`, center `overlayText`), both static and single-line. It has no notation primitives, no diagram primitives, no ambient frame furniture, and no mechanism for synchronizing on-screen visual emphasis to specific words in spoken dialogue. The frame outside the character zone is doing nothing.

### 0.2 Design constraint: the arXiv paper

The organizing design constraint is: the grammar must be expressive enough that a notation-heavy arXiv paper can be reliably translated into a polished episode by a Claude-driven agent pipeline. If the grammar handles equations, theorems, algorithms, results tables, architecture diagrams, and citations as first-class primitives, it handles everything below that ceiling for free.

This inverts the failure mode of asking Claude to generate raw SVG or anime.js: making the target format more structured and semantic than the input flips Claude's reliability from hit-and-miss to predictable. LaTeX is already semantic; the DSL becomes a typed schema; the agent's job becomes filling slots correctly.

### 0.3 Where this sits in the post-v1 plan

This consolidates the former addendums §12 (animated text primitives), §13 (frame furniture vizlets), §14 (concept vizlets via Motion Canvas) into one grammar extension, sequenced after §11 (stochastic motion). It is post-v1: it begins after the 6-week v1 plan reaches episode 001 reproduction and the moment-format compiler is stable. ("The moment-format compiler" now lives in `@sa/comic-episodes`; see §0.5.)

The three former addendums share a single compiler architecture, a single set of speech-event synchronization mechanics, and a single house-style spec. Building them sequentially would re-architect the same plumbing three times.

### 0.4 What this SOW supersedes

The earlier "Sovereign Intelligence Report" proposal is partially carried forward, partially superseded:

- **Carried forward:** Nuclear Retro-Futurist brand grounding (palettes atomic, blueprint, lounge, solar_radiance; variants drift-field, diamond-wave-lattice, marble-atmosphere, gradient-atmosphere), character-role mapping (Rod=theory, Mator=implementation, Quackster=edge case) as the spine of the narrative transformation prompt, sticker-treated screenshot pattern, Ken Burns micro-zoom as a named camera move, Atomic Orange as the standardized "insight" highlight token, layer-architecture performance discipline.
- **Superseded:** "Translate math into Visual Notation gauges" — replaced by real LaTeX-faithful equations with term-binding. The coarse `ScientificReport` primitive — replaced by fine-grained composable primitives.

### 0.5 Foundation already in place

Two prior pieces of structural work landed before this SOW begins. Both are complete on `feat/52-shared-package`, both passed verify gates, both are hard prerequisites. Do not rebuild any of this.

#### 0.5.1 The Shared Package Extraction

Shipped three packages of foundation code:

**`@sa/motion`** (`packages/motion`) — pure animation math. Zero React, zero Remotion, zero dependencies, tsx-importable, ships a `package.json` `exports` map. Exports: `clamp01`, `easeOutCubic`, `easeInOutCubic`, `easeOutBack`, `easeOutElastic`, `easeOutBounce`, `easeOutSpringAnticipate`, `easeOutQuint` (added in Decision 0002), `lerpClamp`, `interpolateEased`, `lerp`, `remap`, `analyticalSpring`, type `SpringConfig`. Single source of easing truth.

**`@sa/render-cli`** (`packages/render-cli`) — Node-only (`.mjs`) render orchestration. Zero React/Remotion, tsx-safe, ships an `exports` map with subpaths (`.`, `./args`, `./paths`, `./levenshtein`, `./render-loop`). Exports: `arg`, `flag`, `levenshtein`, `closestMatch`, `makePaths`, `packageRootFromRenderScript`, `runJobs`, `stagePropsFile`. Every new CLI surface in this SOW — compiler passes, new flags, `PaperToEpisode` limbs, Motion Canvas headless-render orchestration — uses this package. Decision 0003 added the `viz-discovery` CLI as a sibling under `src/bin/`.

**`@sa/render-remotion/viz`** (`packages/render-remotion/src/viz`) — a subpath of the existing `@sa/render-remotion` package. The shared, format-neutral visual layer both video products consume. It already contains:

- Eight Remotion-bound motion hooks (`motionHooks.ts`): `useSceneFrame`, `useStagger`, `useStaggerBlur`, `useBlurIn`, `useImpact`, `useWipe`, `useDrift`, `useRise`.
- Format-neutral primitives (`primitives.tsx`): `AccentBar`, `CategoryLabel`, `Hairline`, `BulletList`, `PullQuote`, `SectionHeading`, `AnimatedCounter`, `TerminalCard`, helper `buildTypeTimings`. These import `colors`/`fonts` from the sibling `render-remotion/src/tokens` module (Decision 0002 extended that module with `NOTATION_COLORS`, `TIMINGS_MS`/`msToFrames`, `LAYER_OPACITY`, `BOX_STYLE`, and the `colors`/`fonts` re-export barrel).
- Generalised vocabulary aliases named for this SOW: `ValueCounter` (= `AnimatedCounter`), `BulletReveal` (= `BulletList`), `QuotePull` (= `PullQuote`), `CodeSnippet` (= `TerminalCard`).
- Decision 0003 added `discovery.manifest.json` and four `.discovery.md` files (one per primitive listed above as an alias), plus `__harness__/` — a self-contained Remotion entry point with 8 cases (2 per primitive) on a uniform 1080×1080 @ 30fps canvas.

`viz` is shared. `hud-sm-shorts` consumes it through its `scenes.tsx` / `sceneHooks.ts` re-export shims. Every change to a `viz` primitive is governed by the extraction SOW's acceptance bar — `hud-sm-shorts` compositions must continue to render identically. New primitive parameters must be additive and optional, with defaults that reproduce current behaviour.

`viz` carries a hard inherited constraint: **`viz` primitives must not import `.svg` asset files.** `hud-sm-shorts` (webpack `svgo:false`) and the comic packages (`svgo:true`, inherited from the original animated-comic webpack config and preserved in `@sa/comic-slides` and `@sa/comic-episodes`) process SVG differently, so any primitive needing vector art renders it procedurally / as runtime-emitted inline SVG. This shapes the §4 placement decisions and the §10.9 LaTeX-engine choice.

**Subpath structure.** `viz` is itself a subpath of `@sa/render-remotion`; the extraction established subpaths as the unit of separation. This SOW extends that: the LaTeX-heavy **notation** primitives go behind a *further* subpath, `@sa/render-remotion/viz/notation`, so that the LaTeX engine and its font assets are only pulled into bundles that import notation. The plain text/overlay primitives stay at `@sa/render-remotion/viz`. See §4.3 and §10.9.

**KaTeX dependency added by Decision 0001 (Phase A shipped).** `@sa/render-remotion`'s `dependencies` now include `katex@^0.17.0`. The dependency is consumed only by the new `viz/notation` subpath (§4.3); webpack tree-shaking confines its bundle weight accordingly (§9.3, Decision 0001 §6). No `@types/katex` is required — KaTeX has shipped its own TypeScript types in-package since 0.16.16.

#### 0.5.2 The Comic Package Split

The monolithic `packages/animated-comic` no longer exists. Its source was split along the pipeline boundary into four packages, all on the same `feat/52-shared-package` branch:

| Package | Pipeline | Contents |
|---|---|---|
| `@sa/comic-ids` | shared | Stable string-typed identifiers (slugs, role keys). Pure types + literal unions. |
| `@sa/comic-primitives` | shared | Pure data primitives (rendering-types, time math, shared schemas). Depends on `@sa/comic-ids`. |
| `@sa/comic-slides` | Pipeline A (slide-format) | Compositions (`BubbleNode`, `CharacterNode`, `ComicCover`, `ComicSlide`, helpers including `animation.ts`, `layout.ts`, `assetRegistry.ts`, `characterKinematics.ts`, `musicCredits.ts`), schemas (`ProtocolData`), Remotion `root.tsx`, registry, web embed (`WebComicCarousel`), Pipeline A render scripts. Depends on `@sa/comic-primitives`. |
| `@sa/comic-episodes` | Pipeline B (moment-format) | Dispatchers (`Character`, `Camera`, `Music`, `Captions`, `Bubble`, `Ambient`, `Environment`, `Voice`, `Sfx`, `SfxText`, `SplitScreen`), timeline computation, helpers, the `EpisodeComposition` + Remotion `episodeRoot.tsx`, episode components (`EpisodeCover`, `EpisodeOutro`), moment-format IR compiler scripts (`extract-ir.mjs`, `render-v2.mjs`, `preflight-audio.mjs`). Depends on `@sa/comic-slides` (asymmetric DAG — Pipeline B reuses Pipeline A compositions and types). |

**Dependency graph (asymmetric DAG):**

```
@sa/comic-episodes → @sa/comic-slides → @sa/comic-primitives → @sa/comic-ids
                                                          ↘
                                             @sa/render-remotion/viz, @sa/motion, @sa/render-cli
```

**Two Remotion roots, separate webpack bundles.** `@sa/comic-slides` owns `root.tsx`; `@sa/comic-episodes` owns `episodeRoot.tsx`. Each package has its own `remotion.config.ts`. Webpack bundles are independent; assets that need to be bundled (e.g. KaTeX `woff2` fonts under §10.9) must be configured per package.

**Two compositions to preserve under §9.3's render-identical bar.** The bar covers BOTH every `@sa/comic-slides` composition (Pipeline A protocol renders) AND every `@sa/comic-episodes` composition (Pipeline B moment-format episode renders), PLUS the pre-existing `hud-sm-shorts` compositions.

**`@sa/render-diagnostics` — the capture-and-diff harness.** A permanent, versioned diagnostics package (separate Phase 0a deliverable) that drives both pipelines through `make` targets, hashes decoded frames with `ffmpeg framemd5`, samples them (content-aware for Pipeline A, dense fixed-stride for Pipeline B), runs seven checks (env resolution, content identifier, content-collections validity, frame-count integrity, render-artifact existence, build provenance, materialized-IR alignment), runs a determinism probe that selects between exact and tolerance comparison modes, and emits/diffs a `REPORT.json`. This package proved the comic-split bit-identity baseline and is the load-bearing tool for verifying any §9.3 render-identical claim in this SOW. Decision 0001 §6's bundle-weight isolation check is implemented here as well, so the negative-side property ("a bundle importing only `viz` does not pull KaTeX") becomes a permanent verify-gate rather than a one-shot grep.

**This SOW's work targets `@sa/comic-episodes`.** The grammar extension is to the moment-format. The compiler extensions extend the moment-format → IR pipeline. The show-specific primitives this SOW introduces (furniture §4.2, diagrams §4.4, `paper-spine` from §4.3) live in `@sa/comic-episodes`. `@sa/comic-slides` enters the picture as the existing dependency from which `@sa/comic-episodes` already imports `BubbleNode`, `CharacterNode`, `ComicCover`, `SfxNode`, `SwapEffect`, `OutroSlide`, the composition helpers, and the `ProtocolData` type. No new work is planned in `@sa/comic-slides` by this SOW; preserving its render output is part of §9.3.

### 0.6 Phase A status as of Revision 7

| § | Phase A deliverable | Status | Landed by |
|---|---|---|---|
| §0.5.1 | `easeOutQuint` added to `@sa/motion` | ✅ Shipped | Decision 0002 |
| §0.5.1 | `katex@^0.17.0` added to `@sa/render-remotion`'s `dependencies` | ✅ Shipped | Decision 0001 |
| §4.3 / §10.9 | `viz/notation` subpath stubbed (`index.ts`, `katexOptions.ts`, `README.md`) with `KATEX_OPTIONS` and the `\term` macro defined | ✅ Shipped | Decision 0001 |
| §4.3 / §10.9 | `render-remotion/package.json` `exports` map updated with explicit `"./viz"` and `"./viz/notation"` entries | ✅ Shipped | Decision 0001 |
| §10.9 | `comic-episodes/remotion.config.ts` woff2 font rule added | ✅ Shipped | Decision 0001 (manual) |
| §10.9 | `hud-sm-shorts/remotion.config.ts` woff2 font rule added | ✅ Shipped | Decision 0001 (manual) |
| §10.9 | `verify.sh` smoke test resolving `KATEX_OPTIONS` under webpack + tsx | ✅ Shipped | Decision 0001 |
| §8.1 / §10.3 | House-style colour tokens (`NOTATION_COLORS`: 8 semantic aliases resolving through `@sa/brand`) in `render-remotion/src/tokens/colors.ts` | ✅ Shipped | Decision 0002 |
| §8.1 / §10.5 | Named timings (`TIMINGS_MS` + `msToFrames`) in `render-remotion/src/tokens/timings.ts` | ✅ Shipped | Decision 0002 |
| §8.1 | Layer opacity rules (`LAYER_OPACITY`) in `render-remotion/src/tokens/layers.ts` | ✅ Shipped | Decision 0002 |
| §8.1 | Box styles (`BOX_STYLE`) in `render-remotion/src/tokens/boxes.ts` | ✅ Shipped | Decision 0002 |
| §8.1 | `colors` and `fonts` re-exported from the tokens barrel | ✅ Shipped | Decision 0002 |
| §8.3 | `--discovery` doc format pinned (four required H2s); manifest registry; orphan-check audit | ✅ Shipped | Decision 0003 |
| §8.3 | `viz-discovery` CLI with `--list` and `--audit` modes | ✅ Shipped | Decision 0003 |
| §8.3 | `viz-discovery-audit` wired into the verify gate | ✅ Shipped | Decision 0003 |
| §8.4 | Viz primitive harness (`src/viz/__harness__/`) with 8 cases (≥2 per primitive) | ✅ Shipped | Decision 0003 |
| §8.4 | `.discovery.md` doc per existing primitive — 4/4 | ✅ Shipped | Decision 0003 |
| §8.4 | Fixture-protocol convention + first fixture (`fixture-captions-coverage`) | ⏳ Open | §10.4 work below |
| §9.1 Phase A | One existing primitive refactored to consume tokens with no render regression | ⏳ Open | §10.4 work below |
| §10.6 | Cadence resolution | ⏳ Open (Rod) | — |
| §10.7 | Furniture/diagram placement | ⏳ Open (Rod) | — |
| §10.8 | Deferred items (eslint hygiene, `TerminalCard`/`CodeSnippet` consolidation) | ⏳ Partly open | — |

**Net Phase A status.** Three of the four substantive Phase A decisions are shipped (LaTeX engine, tokens + easings, discovery/harness/audit). The remaining substantive work is one primitive refactor that proves the token surface end-to-end (the `frameCaption` refactor — `CaptionsDispatcher.tsx` in `@sa/comic-episodes`), backed by a fixture protocol exercising the caption layer, hashed before-and-after via `@sa/render-diagnostics`. Two Rod-decisions (§10.6 cadence, §10.7 furniture/diagram placement) are organisational and do not block primitive work in `viz`; they do block Phase D start.

---

## 1. Scope

### 1.1 In scope

- Extension of the moment-format grammar with new fields, new tracks, and term-binding syntax in speech (`packages/comic-episodes`).
- A primitive catalog covering animated text/overlays, notation, ambient frame furniture, and diagrams. Placement is split (see §4): format-neutral text/overlay primitives extend `@sa/render-remotion/viz`; format-neutral notation primitives extend `@sa/render-remotion/viz/notation`; furniture and diagram primitives are episode-specific and live in `packages/comic-episodes`.
- Compiler extensions: term parsing, speech-event synchronization, layer management, optional Motion Canvas compositing — built on `@sa/render-cli` for all CLI/orchestration surfaces, written against the moment-format compiler in `@sa/comic-episodes`.
- A house-style specification reconciled with the existing `render-remotion/src/tokens` module and `@sa/motion`, including the `--discovery` doc format (§8.3). **Shipped via Decisions 0002/0003.**
- Two test deliverables with deliberately different homes (§8.4, §10.10): a **viz primitive harness** inside `packages/render-remotion/` (package-internal API tests for shared primitives — shipped via Decision 0003) and a **fixture-protocol** convention under `content/episodes/` (regular content files with a naming prefix, used by `@sa/render-diagnostics` for end-to-end regression checks).
- The `PaperToEpisode` manager agent and its limbs.
- A `hud-sm-shorts` integration path for the shared notation primitives (§4.3, §6A, §9.3).
- `--discovery` documentation for every new primitive (mechanism shipped via Decision 0003).

### 1.2 Out of scope

- Changes to character rendering, pose system, or expression mechanics (§11 territory).
- Live-action / non-Remotion compositing pipelines.
- Real-time interactive playback.
- Multilingual rendering (English-only; revisit later).
- Audio mixing, music beds, sound design beyond what the existing audio pipeline produces. (The compiler's stage 05.9 auto-selects a music bed when `mood` is set in frontmatter; fixtures and dialogue-only renders deliberately omit `mood`.)
- Re-architecting `@sa/motion` / `@sa/render-cli` / `@sa/render-remotion/viz` / the four comic packages — this SOW extends them additively. The comic-package split is done; this SOW does not re-litigate the comic-episodes ↔ comic-slides boundary, restructure the asymmetric DAG, or promote anything between the two new packages.
- New `hud-sm-shorts` formats. Hud consumes the shared notation primitives within its existing five formats; adding a sixth format (e.g. a paper-summary format) is a separate, later effort.
- Notation in Pipeline A protocols. The slide-format protocols (`@sa/comic-slides`) do not currently use equations or other notation; if a future protocol needs notation, that's a separate effort.
- **Long-lived corpus baselines committed inside the repo.** Per §10.10, fixture renders are captured into `$SA_MEDIA_ROOT/render-diagnostics/` by `@sa/render-diagnostics`; PR-internal before-vs-after comparison is sufficient for the §10.4 refactor and most subsequent slices. A standing committed-baseline mechanism is a later slice if/when it's actually needed.

### 1.3 Non-goals

- Not a general-purpose animation library — a constrained, named, composable set for this grammar.
- Not every episode visually maximal. The grammar must make dialogue-heavy episodes **cheap** (default ambient layer, no diagrams, light text, no LaTeX engine loaded) and notation-heavy episodes **possible**. Daily cadence depends on this ratio — and the §4.3 subpath split is what keeps the cheap path cheap.
- Not replacing the moment-format — extending it. Existing `comic-episodes` episodes must render unchanged, and so must every `comic-slides` protocol composition (Pipeline A) and every `hud-sm-shorts` composition, since all three products share `viz`. See §9.3.

---

## 2. Phasing

**Phase A — House-style spec + project scaffolding (gate, ~1.5 weeks).** Most of Phase A is shipped via Decisions 0001/0002/0003 — see §0.6. The remaining Phase A work is the `frameCaption` refactor (§9.1) backed by the first fixture protocol (§10.10), the §10.6 cadence answer (Rod), the §10.7 furniture/diagram placement answer (Rod), and the §10.8 small follow-ups. Nothing downstream of the refactor proceeds without these, but Phase B's four already-extended primitives can be worked in parallel against the now-stable token surface.

**Phase B — Text/overlay primitive set (~2 weeks).** Ten core animated-text primitives in `@sa/render-remotion/viz`. Four already exist (`BulletReveal`, `ValueCounter`, `QuotePull`, `CodeSnippet`) — extended additively; six are new. Pure Remotion-native. Every extension to the four existing primitives is verified to keep `hud-sm-shorts` AND `comic-slides` AND `comic-episodes` rendering identically for their pre-existing compositions.

**Phase C — Ambient frame furniture (~2 weeks).** Whiteboard, terminal, dashboard, sticky-notes, framed-posters, plant. Builds on §11's ambient-props infrastructure, extended to semantically-driven content. Default-on. Episode-specific — lives in `packages/comic-episodes` (§4.2).

**Phase D — Notation primitives + term-binding (~3.5 weeks).** Equation, theorem-box, definition-box, lemma-box, algorithm, proof-step, notation-glossary, citation-pop, paper-spine. The notation primitives are shared — they live behind `@sa/render-remotion/viz/notation` (§4.3, §10.9) — except `paper-spine`, which stays `comic-episodes`. Term-binding is the load-bearing mechanism (§6, §6A, §6.5); the term-parsing and speech-event compiler passes are built on `@sa/render-cli` and extend the moment-format compiler in `@sa/comic-episodes`. Phase D's KaTeX foundation is shipped (Decision 0001); what remains is the primitives themselves and the `comic-episodes` `termEvents` → `termStates` adapter.

**Phase E — Diagram primitives via Motion Canvas (~3 weeks).** Axes/plots, architecture-diagram, neuron/layer/network, data-table, comparison-bars, flowchart, stickered-figure. Motion Canvas integration as composited clip layer. Lives in `packages/comic-episodes`; the headless-render-and-cache orchestration extends `@sa/render-cli` (§5.3).

**Phase F — `PaperToEpisode` agent (~3 weeks).** Manager agent with the §7 limb set. Narrative transformation prompt. Evaluation harness against 5–10 papers. Each limb is a CLI tool built on `@sa/render-cli`.

**Total: roughly 14.5–15.5 weeks** of focused work. Decisions 0001/0002/0003 have absorbed approximately the first 4–5 days of Phase A; the remaining Phase A work (the `frameCaption` refactor + first fixture + the two Rod decisions + the lint follow-up) is a few days more. The end-of-Phase-A line is in sight.

---

## 3. Grammar extension

The moment-format grammar belongs to `packages/comic-episodes`; the fields below extend it and its IR compiler (`extract-ir.mjs`, the materialization stages, and downstream `render-v2.mjs` consumption, all in `comic-episodes/src/render/`).

### 3.1 New top-level moment fields

```yaml
- id: explain-loss-function
  audio:
    kind: speech
    speaker: rod
    register: explainer
    text: "The {loss:L} balances {accuracy:Acc} against {complexity:λΩ}."
  visual:
    camera: hold
    layers:
      ambient: default
      furniture: lab-default
      foreground: equation-loss
  characters:
    - id: rod
      position: mid-left
      size: md
  overlays:
    - id: equation-loss
      kind: equation
      latex: "\\term{loss}{L} = \\term{accuracy}{\\text{CE}(y,\\hat{y})} + \\term{complexity}{\\lambda\\Omega(\\theta)}"
      terms:
        loss:       { color: insight }
        accuracy:   {}
        complexity: {}
      position: mid-right
      size: lg
      reveal: term-by-term
  furnitureEvents:
    - target: whiteboard
      action: write
      content: "L = CE + λΩ"
      after: "balances"
```

Note the `latex` field: bound terms are wrapped in the authored `\term{id}{glyphs}` macro (see §6.5 and §10.9). The `terms` map is keyed by `id` only — styling per term — and the macro, not a fragile string-match, is what makes each term an addressable render node.

**`overlays`** — list of overlay primitives in this moment. Each has a `kind`, required `kind`-specific params, and standard layout fields (`position`, `size`, `opacity`, `entry`/`exit` motion).

**`furnitureEvents`** — state changes to ambient furniture, synchronized to speech words (`after: "balances"`) or absolute timing (`at: "1.2s"`).

**`visual.layers`** — explicit layer assignment, composing top-to-bottom: `ambient`, `furniture`, `characters`, `foreground`. The current `background` field is preserved as syntactic sugar for `layers.ambient`.

### 3.2 Term-binding syntax in speech

Speech text supports inline term bindings using `{semanticId:displayForm}`:

```yaml
text: "The {loss:L} balances {accuracy:Acc} against {complexity:λΩ}."
```

Rules:

- `semanticId` is a stable identifier referenced from overlays in the same moment.
- `displayForm` is what gets spoken and appears in the caption (if captions are on).
- The compiler emits a `term-highlight` event for each binding at the timestamp when the displayForm is spoken (TTS alignment, §5.2).
- Any overlay whose `terms` map contains that `semanticId` receives the highlight event.

This is the mechanism that makes notation feel alive rather than parallel. The contract between the speech binding, the IR event, and the shared primitive is specified in §6A.

### 3.3 New stage-timeline IR tracks

The `comic-episodes` compiler emits these tracks in addition to existing `characters`, `camera`, `background`, `audio`:

- **`overlays`** — overlay primitives with entry/hold/exit timing
- **`furniture`** — furniture state events (`write`, `clear`, `tick`, `log`)
- **`termEvents`** — `term-highlight` events with timestamps and target overlay IDs. This track is `comic-episodes`-only; it is one of two drivers of the shared primitive's `termStates` prop (§6A).
- **`diagrams`** — diagram primitives, separate track because they may be composited from Motion Canvas

---

## 4. Primitive catalog

Every primitive ships with: a typed schema, default styling derived from house-style tokens (`render-remotion/src/tokens`), entry/exit motion bound to named house-style timings (`TIMINGS_MS`, which wrap `@sa/motion` curves), a `.discovery.md` per Decision 0003, and test coverage per §8.4.

`Home` values:

- `viz` = `@sa/render-remotion/viz` (the existing shared subpath).
- `viz/notation` = `@sa/render-remotion/viz/notation` (the subpath introduced by this SOW — see §4.3 and §10.9 for why notation is separated from `viz`).
- `comic-episodes` = `packages/comic-episodes`.

### 4.1 Animated text and overlay primitives — Phase B

All Phase B primitives live in `@sa/render-remotion/viz`. The four marked **EXISTS** are extended additively — new params optional with behaviour-preserving defaults so `hud-sm-shorts`, `comic-slides`, and `comic-episodes` all render unchanged for their pre-existing compositions.

- **`bullet-reveal`** — sequential list with stagger entry. Params: `items`, `pace`, `style` (numbered/dotted/dashed/iconed). ▸ *Status / Home:* **EXISTS** as `BulletReveal`, in `viz`. Decision 0003 shipped its `.discovery.md` and 2 harness cases. Extend with `pace`/`style`; reuse `useStagger`/`useStaggerBlur`.
- **`term-highlight`** — a word in dialogue manifests as a labeled callout. Params: `term`, `gloss` (optional), `anchor` (which speaker). ▸ *Status / Home:* **NEW**, in `viz`. Couples to the Phase D term-event track via the §6A interface.
- **`definition-card`** — term + short definition that slides in and out. Params: `term`, `definition`, `dwell`. ▸ *Status / Home:* **NEW**, in `viz`. Lightweight sliding card; distinct from the Phase D `definition-box` (see §8 box-styles).
- **`value-counter`** — animated number tick-up. Params: `from`, `to`, `duration`, `format` (integer/decimal/percent/dollar). ▸ *Status / Home:* **EXISTS** as `ValueCounter`, in `viz`. Decision 0003 shipped its `.discovery.md` and 2 harness cases. Extend with `format`.
- **`comparison`** — A vs B with values, animated reveal. Params: `left`, `right`, `axis` (optional unit). ▸ *Status / Home:* **NEW**, in `viz`. Text A-vs-B card; the Phase E `comparison-bars` is the chart-grade Motion Canvas variant.
- **`quote-pull`** — large styled text for a punchy line. Params: `text`, `attribution` (optional). ▸ *Status / Home:* **EXISTS** as `QuotePull`, in `viz`. Decision 0003 shipped its `.discovery.md` and 2 harness cases. Likely usable as-is; confirm against house-style.
- **`code-snippet`** — syntax-highlighted code with line-by-line reveal. Params: `language`, `code`, `highlightLines`, `revealMode`. ▸ *Status / Home:* **EXISTS (extend significantly)** as `CodeSnippet`, in `viz`. Decision 0003 shipped its `.discovery.md` and 2 harness cases under the `CodeSnippet` canonical name. `TerminalCard` is the typewriter base; `code-snippet` adds syntax highlighting + line-range reveal. The deferred `TerminalCard`/`CodeSnippet` consolidation resolves here — `code-snippet` is canonical, `TerminalCard` is a back-compat alias for `hud-sm-shorts` (this is part of §10.8).
- **`arrow-callout`** — pointing arrow from text to a character or overlay. Params: `from`, `to`, `label`. ▸ *Status / Home:* **NEW**, in `viz`. Arrow rendered procedurally (no SVG asset import).
- **`pull-quote-card`** — the closing "This Week's Pattern" format, social-media-shareable by default. Params: `pattern`, `episode`, `date`. ▸ *Status / Home:* **NEW**, in `viz`, composing `PullQuote` + `SectionHeading` + `AccentBar`.
- **`location-card`** — richer animated entry replacing `locationCaption`. Params: `location`, `subtitle` (optional). ▸ *Status / Home:* **NEW**, in `viz` (composes `CategoryLabel`). The moment-format field that triggers it stays in `comic-episodes`.

### 4.2 Ambient frame furniture primitives — Phase C

**Home: `packages/comic-episodes`.** The lab environment is episode-format-specific (Pipeline B); Pipeline A protocols are dialogue-only and have no use for furniture. Several furniture primitives need bespoke art. They build on the shared foundation (`@sa/motion`, viz motion hooks, house-style tokens) but are not promoted to `viz` unless another consumer (e.g. a future hud paper-summary format) needs them — and if promoted, must first be made SVG-asset-free.

- **`whiteboard`** — wall-mounted writable surface. State: list of items; supports `write`, `underline`, `clear`, `circle`.
- **`terminal`** — desktop terminal window with cursor. State: log lines; supports `log`, `clear`, `prompt-blink`. Reuse `buildTypeTimings` from `viz` rather than re-implementing typewriter mechanics.
- **`dashboard`** — small monitoring panel. State: 1–4 metrics; supports `tick`, `flash`, `alarm`.
- **`sticky-notes`** — bulletin board. State: list of notes; supports `add`, `remove`, `peel`.
- **`framed-poster`** — wall art. Static per-episode, selectable per-scene.
- **`plant`** — leaf motion + occasional sway. Overlaps §11 ambient props; resolved by §11 being the rendering engine and Phase C being the semantic placement.

Each furniture primitive has a `preset` mode (`lab-default` = whiteboard + terminal + plant + dashboard) producing the default-populated environment without per-moment authoring.

**Scope clarification:** "semantically-driven" furniture means furniture state is driven by authored `furnitureEvents` (§3.1), optionally speech-synced via `after: "word"`. It does **not** mean a content-inference engine reads dialogue and decides what to write. The whiteboard "filling as Rod speaks" is the author scheduling `write` events; the `PaperToEpisode` agent (Phase F) authors those events when it generates the episode. No inference component is in scope.

### 4.3 Notation primitives — Phase D

**Home: `@sa/render-remotion/viz/notation`.** The one exception is `paper-spine`, which stays in `comic-episodes`. The subpath itself is shipped (Decision 0001): `index.ts`, `katexOptions.ts` exporting `KATEX_OPTIONS` with the `\term` macro, and a `README.md` explaining the subpath boundary all exist; the explicit `"./viz"` and `"./viz/notation"` entries are in `package.json`'s `exports` map.

**Why a separate subpath, not the `viz` barrel.** `hud-sm-shorts` is an intended consumer of notation. But the notation primitives depend on KaTeX (§10.9), which carries JS weight (~280 KB minified / ~85 KB gzipped) plus woff2 font assets. If notation sat in the `viz` barrel, any consumer importing anything from `viz` — including dialogue-only comic episodes and notation-free hud shorts — would risk pulling KaTeX into its bundle. A dedicated subpath means `import { Equation } from "@sa/render-remotion/viz/notation"` is the only thing that pulls KaTeX; `import { BulletReveal } from "@sa/render-remotion/viz"` never does. **`viz/index.ts` must never re-export from `viz/notation`** — see §11.2 for the long-term enforcement via `@sa/render-diagnostics`.

The notation primitives must be SVG-asset-free (§10.9; KaTeX renders to HTML+CSS) and ship the two-driver `termStates` interface (§6A) so both consumer products can drive term emphasis from their own clocks.

- **`equation`** — LaTeX-rendered equation with term-addressable glyphs. Params: `latex` (terms wrapped in `\term{id}{glyphs}`, §6.5), `terms` (map of id → styling), `termStates` (declarative, §6A), `termTimeline` (optional self-contained reveal for non-IR consumers, §6A), `reveal` (all-at-once / left-to-right / term-by-term / at-mention). ▸ *Status / Home:* **NEW**, in `viz/notation`. Phase D implementation follows Decision 0001 §3.2.
- **`theorem-box`** — labeled styled callout matching arXiv conventions. Params: `kind` (theorem/lemma/corollary/proposition), `label`, `statement`. ▸ *Status / Home:* **NEW**, in `viz/notation`. Subsumes `lemma-box` via its `kind` param.
- **`definition-box`** — definition callout (the formal arXiv-style box; distinct from §4.1's lightweight `definition-card`). Params: `term`, `statement`. ▸ *Status / Home:* **NEW**, in `viz/notation`.
- **`algorithm`** — pseudocode with line numbers and step-through. Params: `lines`, `revealMode`, `highlightStep`. ▸ *Status / Home:* **NEW**, in `viz/notation`.
- **`proof-step`** — sequential argument reveal. Params: `steps`, `qedSymbol`. ▸ *Status / Home:* **NEW**, in `viz/notation`.
- **`notation-glossary`** — small persistent legend mapping symbols to meaning. Params: `entries`. ▸ *Status / Home:* **NEW**, in `viz/notation`.
- **`citation-pop`** — referenced result appears as a small card. Params: `reference`, `claim`. ▸ *Status / Home:* **NEW**, in `viz/notation`.
- **`paper-spine`** — persistent breadcrumb (`§3.2 Experiments`) shown small in a frame corner during a paper-walkthrough. Params: `path`, `position`. ▸ *Status / Home:* **NEW**, in `packages/comic-episodes` — a narrative-walkthrough device specific to the episode format. (`paper-spine` has no LaTeX dependency, so its placement is a format-specificity call, not a bundle-weight one.)

### 4.4 Diagram primitives via Motion Canvas — Phase E

**Home: `packages/comic-episodes`** for the primitive definitions and moment-format wiring; the headless-render-and-cache orchestration extends `@sa/render-cli` (§5.3). Motion Canvas output is composited MP4 — a `<Video>` layer, not an SVG-asset import — so it does not violate the `viz` SVG-asset-free rule.

- **`axes-plot`** — line plot, scatter, or bar chart. Params: `data`, `kind`, `axes`, `reveal`.
- **`architecture-diagram`** — block-and-arrow diagram. Params: `nodes`, `edges`, `layout`. If labels need rendered math, reuse the §4.3 `equation` primitive's renderer from `@sa/render-remotion/viz/notation`.
- **`neuron-network`** — neural network visualization. Params: `layers`, `activations`, `weights`.
- **`data-table`** — results table with row-by-row reveal and column-highlight. Params: `columns`, `rows`, `highlight`.
- **`flowchart`** — decision flow. Params: `nodes`, `edges`, `kind`.
- **`stickered-figure`** — paper screenshot in StickerWrapper treatment. Params: `imagePath`, `rotation`, `highlight` (region + brass-glow), `pointer` (optional, anchored to a character).

---

## 5. Compiler extensions

The compiler is `comic-episodes`'s existing moment-format → stage-timeline IR pipeline, sitting on top of `@sa/episode-compiler` (the parse/validate/resolve/emit/debug stages plus the materialize stages 05.5–05.9). The compiler exposes a discriminated `StageEvent[]` plus a `CompiledEpisode` IR (`@sa/episode-ir`). The relevant scripts live in `packages/comic-episodes/src/render/`:

- `extract-ir.mjs` — moment-format `.md` → IR JSON. The primary entry point for new compiler passes in this SOW.
- `render-v2.mjs` — IR JSON → Remotion render → `.mp4`.
- `preflight-audio.mjs` — validates audio assets referenced by the IR before render.

New passes are written against `@sa/render-cli`.

### 5.1 Parsing pipeline

The compiler gains a `parse-speech-terms` pass that:

1. Extracts `{id:display}` bindings from speech text.
2. Replaces them with `display` in the rendered text and caption.
3. Emits a `termBindings` map on the moment AST.
4. Validates that every bound id is referenced in at least one overlay's `terms` map (warning, not error).

It also gains a `parse-latex-terms` pass that scans `latex` fields for `\term{id}{...}` macros and validates that every macro id has a matching entry in that overlay's `terms` map (and vice versa — a `terms` entry with no macro is a warning).

Both passes are pure logic — React/Remotion-free, runnable under `tsx`/Node alongside `@sa/render-cli`.

### 5.2 Speech-event synchronization

Term-binding requires word-level timing alignment between speech text and TTS audio. The compiler:

1. Sends the displayed speech text to the existing TTS pipeline (`@sa/episode-compiler`'s stage 05.6 — Rime synthesis through `synthOrCache`).
2. Receives audio + word-level timestamps from stage 05.7 (Speechmatics forced alignment, populating `event.debug.align.wordTimings`).
3. For each term binding, computes the timestamp of the bound word.
4. Emits a `term-highlight` event at that timestamp in the `termEvents` track.

Furniture events with `after: "word"` follow the same mechanism. Check 7 in `@sa/render-diagnostics` already verifies materialized-IR alignment — duration is reported `measured` when every voice event carries a non-empty `debug.align.wordTimings`, `estimate-contaminated` otherwise. Term-binding builds on this existing verification.

### 5.3 Motion Canvas compositing

Diagram primitives compile to Motion Canvas scene specs (TypeScript modules). The orchestration — generating scenes, invoking a headless renderer, caching by param hash — is render-job orchestration and extends `@sa/render-cli` (`runJobs` is the job-loop primitive; `stagePropsFile` stages per-job input). The compiler:

1. Generates a `.tsx` Motion Canvas scene per diagram instance, parameterized by primitive params.
2. Invokes Motion Canvas headless render to MP4 with transparent background — as a `@sa/render-cli` job.
3. Caches the rendered clip keyed by primitive params hash.
4. Embeds the clip as a `<Video>` layer at the layer position from `visual.layers.foreground`.

Cache invalidation is param-hash-based. House-style token changes that affect all diagrams trigger a full rebuild via `--rebuild-diagrams`. `@sa/render-cli` stays React/Remotion-free; the Motion Canvas renderer runs as a subprocess.

The Motion Canvas scene cache lives at the repo root under `.render-cache/comic-episodes/diagrams/` (mirroring the `.render-cache/` + `.episode-cache/` patterns established by the comic-package split; build artifacts do not live inside `packages/`).

### 5.4 Layer management

The compiler enforces layer ordering:

1. Ambient (drift fields, particles) — most behind
2. Furniture (room contents)
3. Characters
4. Overlays (text, notation)
5. Diagrams (composited foreground)
6. Camera frame effects (vignette, edge captions, paper-spine breadcrumb)

Notation and code overlays live on a stable layer that does not transform during camera moves like Ken Burns. Camera moves affect only ambient + furniture + characters by default; overlays compensate to stay on-screen and crisp. Configurable per-overlay via `cameraBehavior: fixed | tracking`.

### 5.5 Ken Burns and named camera primitives

The Ken Burns micro-zoom becomes a named camera move alongside `push-in`, `pull-back`, `pan-right`. Params: `target` (which on-screen element to zoom toward), `duration`, `ease` (an `@sa/motion` easing — likely `easeOutQuint` from Decision 0002 for the entry, `easeInOutCubic` for the resolve). Common usage: zoom from trio-in-lab into a floating paper on the desk, fade to void, paper unfolds into a blueprint diagram — achieved through grammar composition, not a bespoke primitive.

---

## 6. Term-binding to speech (deep-dive)

The single highest-leverage mechanism in the SOW.

### 6.1 Why it matters

Without term-binding, notation on screen and dialogue are two parallel tracks the viewer must mentally synchronize. Sponsor-grade technical content does that synchronization for the viewer — and the synchronization is the *visible signal* that the visualization and the narration are the same artifact. It is what makes paper-translation feel like an episode rather than slides-plus-voiceover.

### 6.2 Authoring example

```yaml
- id: explain-attention-01
  audio:
    kind: speech
    speaker: rod
    text: "Attention scores the {query:Q} against every {key:K}, then weighs the {value:V}."
  overlays:
    - id: attention-eq
      kind: equation
      latex: "\\text{Attention}(\\term{query}{Q}, \\term{key}{K}, \\term{value}{V}) = \\text{softmax}\\!\\left(\\frac{\\term{query}{Q}\\term{key}{K}^T}{\\sqrt{d_k}}\\right)\\term{value}{V}"
      terms:
        query: { color: insight }
        key:   { color: insight }
        value: { color: insight }
      position: mid-right
      size: lg
      reveal: at-mention
```

When this moment plays: the equation appears with `Q`, `K`, `V` glyphs rendered dimmed (per `LAYER_OPACITY.equationInactive` = 0.4 from Decision 0002 by default — opacity at the layer, color via `NOTATION_COLORS.equationDim`). As Rod speaks "query", every `\term{query}{...}` node brightens to Atomic Orange (via `NOTATION_COLORS.equationHighlight` = `primary`). As he speaks "key", `K` brightens; "value", `V`. After `TIMINGS_MS.termRestDelay` (80 ms, per the named-timings table — the spec figure was 800 ms in early drafts; Decision 0002 pinned the floor between repeated term highlights at 80 ms), each term eases back to its rest color. Note `query` appears twice in the LaTeX — the `\term` macro makes both occurrences addressable and both brighten together, which a string-match approach could not do.

### 6.3 Reveal modes for `equation`

- **`all-at-once`** — equation fully rendered, term-highlights fire on mention.
- **`left-to-right`** — equation types in left to right, then term-highlights fire on mention.
- **`term-by-term`** — equation builds piece by piece as each term is mentioned (most dramatic, used sparingly).
- **`at-mention`** — equation appears fully when its first bound term is mentioned, then term-highlights continue.

### 6.4 Failure modes to handle

- **Term mentioned in speech but not in any overlay.** Compiler warning. Highlight event still emitted, no consumer.
- **Term in overlay but never mentioned in speech.** Term renders at default styling; no highlight events. No warning (a notation glossary lists terms without speaking them).
- **`\term` macro id with no `terms` map entry, or vice versa.** Compiler warning from `parse-latex-terms` (§5.1).
- **TTS word-alignment unavailable or inaccurate.** Fall back to estimated word timing (character-count-and-WPM heuristic), with a `--accurate-alignment` flag requiring the alignment provider. Production renders require accurate alignment; `@sa/render-diagnostics` check 7 enforces this for end-to-end fidelity.

### 6.5 The `\term` macro contract

Bound terms in any `latex` field use the authored macro `\term{id}{glyphs}`. The macro is defined in `packages/render-remotion/src/viz/notation/katexOptions.ts` and expands during KaTeX's parse phase to:

```latex
\term{loss}{L}   →   \htmlClass{sa-term sa-term-loss}{L}
```

…which KaTeX renders to:

```html
<span class="sa-term sa-term-loss">L</span>
```

`sa-term` is the universal hook (every term span in the document — `querySelectorAll('.sa-term')`). `sa-term-<id>` is the per-term hook (one term, queryable specifically). Repeated occurrences of the same term — `\term{query}{Q}` appearing twice in the attention equation — produce two spans with the same per-term class; both light up together via a single `querySelectorAll('.sa-term-query')` call. This is the load-bearing reason for using a macro rather than post-hoc string-matching against the `terms` map: see Decision 0001 §2.1.

The `parse-latex-terms` compiler pass (§5.1) validates that every `\term` macro id has a matching `terms` map entry and vice versa, before the primitive ever mounts.

---

## 6A. The term-state interface vs. its drivers

This section closes the most important architectural gap in Revisions 1–2: the `equation` primitive is shared (`@sa/render-remotion/viz/notation`), but the speech-synchronized term-binding is `comic-episodes`-specific. The two are reconciled by a declarative interface.

### 6A.1 The interface

The shared `equation` primitive (and `theorem-box`, `notation-glossary`, any notation primitive with addressable terms) exposes term emphasis through declarative props, never through an embedded clock:

- **`termStates: Record<termId, "dim" | "rest" | "highlight">`** — the current visual state of every term. The primitive renders exactly what this map says, for the current frame. It does not know *why* a term is highlighted.
- **`termTimeline?: TermTimelineEntry[]`** — an optional, self-contained schedule (`{ termId, state, atMs }[]`) for consumers that have no external event stream. When provided, the primitive resolves `termStates` from this timeline against the current frame itself.

A consumer supplies either `termStates` (driven externally, per-frame) or `termTimeline` (self-contained). The primitive's term-state-to-color mapping, the rest-delay easing, and the `reveal` modes are all internal to the primitive and identical for every consumer.

### 6A.2 The two drivers

- **`comic-episodes` — the speech driver.** The compiler's `termEvents` IR track (§3.3) carries `term-highlight` events at TTS word timestamps (via stage 05.7's `wordTimings`). A thin adapter in `comic-episodes` (alongside the other IR-driven dispatchers) reads the active `termEvents` for the current frame and produces the `termStates` map, passing it to the shared primitive. The episode is speech-synced because the IR track is.
- **`hud-sm-shorts` — the scene-timing driver.** Hud has no IR, no TTS, no per-word audio timeline. A hud post that displays an equation supplies a `termTimeline` instead — terms light up on a fixed schedule as the post plays, driven by the same `useSceneFrame`/`useStagger` clock hud already uses for every other element. No speech, no `termEvents`, no `comic-episodes` dependency.

Same primitive, same house style, same `\term` addressability, same reveal modes — two drivers. This is the SOW's governing principle applied to notation: unity at the primitive, distinction at the driver.

### 6A.3 What this means for implementation order

The shared `equation` primitive (Phase D, `viz/notation`) is built driver-agnostic — it is finished and testable with `termTimeline` alone, before the `comic-episodes` `termEvents` adapter exists. The `hud-sm-shorts` integration path is therefore not extra work bolted on at the end; it is the first way the primitive is exercised, because `termTimeline` is simpler than the IR adapter. Build and test the primitive against `termTimeline` (in the viz harness, §8.4), then build the `comic-episodes` `termEvents` → `termStates` adapter, then wire the speech driver. This ordering also satisfies §9.3's render-identical bar naturally — the hud path is proven before the episode path attempts to alter anything in `comic-episodes`.

---

## 7. The `PaperToEpisode` manager agent

### 7.1 Architecture

`PaperToEpisode` is a manager agent in the Sovereign Agent Architecture — discretion over which limbs to invoke and in what order. Not a single LLM call; a sequenced pipeline with intermediate artifacts Rod can inspect and modify. Each limb is a CLI tool parsing arguments with `@sa/render-cli`'s `arg()`/`flag()`.

```
Commander's Intent (Rod)
        │
        ▼
PaperToEpisode (manager)
        │
        ├─► QuackPaperFetch     (limb: pull arXiv source)
        ├─► LatexParser         (limb: parse LaTeX to AST)
        ├─► PaperStructurizer   (limb: identify sections, contributions, key results)
        ├─► NarrativeMapper     (limb: paper-flow → episode-flow)
        ├─► DialogueGenerator   (limb: episode-flow → three-character dialogue)
        ├─► EquationExtractor   (limb: identify equations + term-binding candidates + insert \term macros)
        ├─► FigureTranslator    (limb: paper figures → diagram primitives or sticker treatments)
        ├─► MomentComposer      (limb: assemble moment-format YAML)
        └─► EpisodeValidator    (limb: lint + render-check)
                │
                ▼
        Draft episode YAML  →  Rod edits  →  Ships
```

Each limb has a single deterministic job. The manager has discretion over re-invocation when intermediate artifacts fail validation.

### 7.2 The narrative transformation phase

The most intellectually load-bearing step. Mechanical translation produces faithful-but-boring episodes.

**Input:** paper structure (abstract → intro → related work → method → experiments → discussion) plus Rod's Commander's Intent (which contribution to emphasize, target audience level, episode length target).

**Output:** episode skeleton in the Mator-Rod-Quackster narrative shape:

1. **Hook** — Mator brings naive confusion from the paper's motivating problem.
2. **Pivot** — Rod takes the problem seriously, proposes the paper's framing.
3. **Build** — Rod walks the contribution. Mator interrupts with implementation questions. Equations, diagrams, code, tables enter here. The visually-dense section.
4. **Edge** — Quackster delivers the deadpan disruption. Rod=theory, Mator=implementation, Quackster=edge case.
5. **Payoff** — Rod restates the contribution memorably. The `pull-quote-card` primitive lands.
6. **Resolution** — return to Mator, now seeing the original problem differently.

**Cut aggressively.** ~30 pages → ~5 minutes. The Commander's Intent prompt instructs: cut related work entirely, cut all but the single most striking result, compress proofs to their key step, expand the one insight that justifies the paper.

**Preserve faithfulness on notation.** Equations appear with original notation. `EquationExtractor` inserts the `\term` macros (§6.5); term-binding ensures notation is mentioned in dialogue at the right moments.

### 7.3 Limb specifications (sketch)

- **`QuackPaperFetch`** — arXiv ID → `.tar.gz` source. Exists in QuackVerse or trivial to add.
- **`LatexParser`** — `.tex` → structured AST. Use an existing library (`unified-latex` or `latex2json`); do not write from scratch.
- **`PaperStructurizer`** — AST → outline with section roles, equation list, theorem/lemma list, figure list, key-result identification. Mostly LLM over the parsed AST.
- **`NarrativeMapper`** — outline + Commander's Intent → six-beat skeleton. Pure LLM, structured prompt.
- **`DialogueGenerator`** — skeleton → three-character dialogue. Pure LLM with per-character voice prompts (version-controlled prompt assets).
- **`EquationExtractor`** — identifies equations to include, proposes term-binding candidates, inserts `\term{id}{glyphs}` macros into the LaTeX, suggests reveal modes. Mostly LLM with rule-based fallbacks.
- **`FigureTranslator`** — per figure: redraw as a diagram primitive (preferred), use sticker treatment (fallback), or omit.
- **`MomentComposer`** — assembles moment-format YAML from prior artifacts. Largely mechanical.
- **`EpisodeValidator`** — runs the episode linter, attempts a render, surfaces failures to the manager. Use `@sa/render-cli`'s `levenshtein`/`closestMatch` for "unknown primitive `equaton` — did you mean `equation`?" suggestions (the same suggestion mechanism the episode-compiler already uses for E207, E209, etc.).

### 7.4 Commander's Intent prompt structure

```
arxiv: 2502.18600
emphasize: the QA-based eval framework
audience: AI engineers, not academics
length: 5min target
tone: paper-walkthrough with two production-engineering edge cases from Quackster
constraints: include the main results table, skip related work, compress §2 setup
```

The agent runs the pipeline, produces a draft, returns a `RunID` and an artifact path in the `.quack/` store. Rod opens the YAML, edits the dialogue, ships.

---

## 8. House-style spec (Phase A deliverable)

The token surface is shipped via Decision 0002. This section documents the surface that exists today; later phases consume it.

**Reconciliation note:** the `viz` primitives already import `colors`/`fonts` from `packages/render-remotion/src/tokens` (the barrel re-exports them from `@sa/brand`). Phase A extended that module — no parallel token source. Named motion timings are thin wrappers over `@sa/motion` easings; `easeOutQuint` (added by Decision 0002) is the curve that pairs with `TIMINGS_MS.entryConfident`.

### 8.1 Token surface (shipped)

**Typography:** primary face for dialogue/captions (Space Grotesk per prior proposal), secondary face for code/notation (mono), tertiary face for headers/quote-pulls. Sizes xs/sm/md/lg/xl. Line-height, letter-spacing. Re-exported from `@sa/brand/fonts` via the tokens barrel.

**Colour tokens (`NOTATION_COLORS`).** Eight semantic aliases, each pointing at a `@sa/brand/designTokens` value (Decision 0002 §"Notation colour mapping"):

| Notation token         | Brand value         | Why                                       |
|------------------------|---------------------|-------------------------------------------|
| `equationRest`         | `foreground`        | Default text colour for an equation.      |
| `equationDim`          | `foregroundMuted`   | De-emphasised term while sibling glows.   |
| `equationHighlight`    | `primary`           | The term currently under attention.       |
| `theoremBorder`        | `secondary`         | Structural, not attention-grabbing.       |
| `definitionFill`       | `card`              | Recessed surface (cream).                 |
| `algorithmLineCurrent` | `accent`            | Brass highlight without overusing orange. |
| `terminalCursor`       | `primary`           | The active animating element.             |
| `dashboardAlert`       | `terracotta`        | Warmer alert tone than destructive red.   |

Recolouring rules: brand-level changes go in `@sa/brand/tokens.ts`; semantic-mapping changes go in `tokens/colors.ts` here. The two are deliberately separate so brand sweeps don't accidentally change semantics, and semantic refinements don't accidentally drift from brand.

**Motion timings (`TIMINGS_MS`).** Named easings in milliseconds, with `msToFrames(ms, fps)` for callers:

| Name              | Duration | Pairs with curve | Intent                                       |
|-------------------|----------|------------------|----------------------------------------------|
| `entryConfident`  | 200 ms   | `easeOutQuint`   | Primitive arrives, asserts presence.         |
| `dwell`           | 400 ms   | (no curve)       | Hold at full presence.                       |
| `exitSoft`        | 150 ms   | `easeInOutCubic` | Soft departure before next primitive lands.  |
| `termRestDelay`   | 80 ms    | (no curve)       | Floor between repeated term highlights.      |

**Layer opacity (`LAYER_OPACITY`).** Used by §5.4 layer management and by the `equation` primitive's term dim/active behaviour:

| State              | Opacity | Used when                                          |
|--------------------|---------|----------------------------------------------------|
| `background`       | 1.0     | Static layer under everything.                     |
| `equationInactive` | 0.4     | Sibling equation while another is the focus.       |
| `equationActive`   | 1.0     | The equation currently being read.                 |
| `annotation`       | 0.9     | Arrows / callouts overlaid on an equation.         |

**Box styles (`BOX_STYLE`).** Numeric stroke widths and radii for theorem / definition / algorithm boxes; colour references are by NAME against `NOTATION_COLORS` (e.g. `borderColorFromNotation: "theoremBorder"`), never by literal. This is what lets a re-skin happen without touching the box primitives. `definition-card` (§4.1) is the lightweight, transient sliding card; `definition-box` (§4.3) is the formal, persistent, arXiv-styled boxed definition. Different box styles, different lifetimes, both deliberately exist.

### 8.2 Acceptance for Phase A

The spec is acceptable when a third party can read it and consistently style a new primitive from scratch without consulting Rod. **Status: shipped via Decision 0002.** The one refactored primitive (§9.1) — the `frameCaption` refactor in `comic-episodes`'s `CaptionsDispatcher.tsx` — renders identically before and after when switching to token consumption. **Status: open (the one substantive remaining Phase A work item).**

### 8.3 The `--discovery` doc format (shipped via Decision 0003)

Every primitive ships a sibling `<primitive>.discovery.md` file colocated with its source. Each doc has four fixed `H2` sections in order:

1. **`## What it is`** — one paragraph of behavioural description.
2. **`## When to use`** — usage guidance and explicit anti-patterns.
3. **`## Params`** — a table of props with type, default, and description.
4. **`## Composes with`** — composition guidance, host requirements, conflicts.

Adding sub-sections between them is fine; the audit checks only that the four required H2s appear.

A `discovery.manifest.json` file in `viz/` (and, when populated, `viz/notation/`) is the authoritative list of primitives that must have a discovery doc and at least one harness case. Adding a primitive is a three-step action: add to the manifest, drop in a `.discovery.md`, register at least one harness case.

The `viz-discovery` CLI (`packages/render-cli/src/bin/viz-discovery.mjs`) provides `--list` (human inspection) and `--audit` (CI gate, fails on any missing doc, missing section, zero harness cases, or orphan doc). Wired into the verify gate via `make viz-discovery-audit`.

### 8.4 Test deliverables — corpus and harness

Two **owned deliverables with deliberately different homes**:

**(a) Fixture protocols — under `content/episodes/`.** Regression fixtures for the moment-format grammar live where every other moment-format protocol lives: `content/episodes/`. Each fixture is a regular moment-format `.md` file with the `fixture-` filename prefix (e.g. `content/episodes/fixture-captions-coverage.md`). Its frontmatter `id` falls in the reserved `900`–`999` range so fixtures are visually distinct from production episodes in any sorted listing.

Content-collections excludes `fixture-*.md` from production builds (filename glob or `fixture: true` frontmatter flag; pinned in the §10.4 work). A fixture protocol never ships to the marketing site but is fully real input to the compiler and renderer — driven through the standard `extract-ir.mjs` + `render-v2.mjs` pipeline via `@sa/render-diagnostics`'s render-driver.

Fixtures' job is to exercise the **grammar and the compiler**: the new moment fields (§3.1), term-binding syntax (§3.2), the IR tracks (§3.3), `furnitureEvents`, the `parse-speech-terms` / `parse-latex-terms` passes (§5.1), and the `comic-episodes` speech driver (§6A.2). Each grammar feature and each `comic-episodes`-homed primitive (furniture §4.2, diagrams §4.4, `paper-spine`) gets at least one fixture; major features get a minimal fixture plus one full-surface fixture. See §11.3 for the naming and exclusion conventions.

Fixture renders are captured into `$SA_MEDIA_ROOT/render-diagnostics/` by `@sa/render-diagnostics`. Phase A pins the `make fixture-capture episode=<stem>` and `make fixture-diff baseline=… checkpoint=…` Makefile entries for this workflow. No committed baseline artifact lives in the repo — the §10.4 refactor (the only Phase A fixture-using deliverable) needs only PR-internal before-vs-after comparison. A standing committed-baseline mechanism is deferred to a separate slice if/when subsequent fixtures actually need one.

**(b) The viz primitive harness — `packages/render-remotion/src/viz/__harness__/` (shipped via Decision 0003).** A product-neutral harness that renders a shared `viz` / `viz/notation` primitive directly from a props object — storybook-style — with no moment-format and no product context. Its job is to exercise the **shared primitives themselves**, including both §6A drivers: a harness case can pass an `equation` a `termTimeline` (the hud-style driver) or a pre-computed `termStates` map (the comic-episode-style driver) and assert the render. Every shared primitive (the four extended §4.1 primitives, the six new §4.1 primitives, and all §4.3 notation primitives) gets at least two harness cases — one minimal, one full-surface — plus, for notation primitives, one case per §6A driver.

The harness lives inside `render-remotion` because it is package-internal test scaffolding consuming the package's own component API — the right kind of thing for a package to own. A `make render-harness` target renders every harness case to a still grid. `viz-discovery --audit` enforces a `.discovery.md` plus ≥1 harness case for every manifest-listed primitive.

**Why the homes differ.** Protocols are content; they belong with content. Storybook-style harness cases are package-internal API tests; they belong with their package. The two test deliverables therefore live in different roots of the repo, and that asymmetry is correct, not a smell. An earlier scaffold inside Decision 0003 placed the corpus at `packages/comic-episodes/test-corpus/`; that was corrected before any fixtures were authored (see §10.10).

The §9.3 render-identical bar is verified separately — by re-rendering actual pre-existing `comic-slides` protocol compositions, `comic-episodes` episode compositions, and `hud-sm-shorts` post compositions, using `@sa/render-diagnostics`. That bar covers compositions that existed before this SOW; fixtures cover new grammar features and the regression of subsequent refactors.

---

## 9. Acceptance criteria

### 9.1 Per-phase

- **Phase A — mostly shipped; one substantive item open.**
  - **Shipped via Decisions 0001/0002/0003:** token additions in `render-remotion/src/tokens` (colors, timings, layers, boxes); `easeOutQuint` added to `@sa/motion`; the `--discovery` format pinned and the `viz-discovery` CLI working; the viz harness with seed content for the four existing `viz` primitives; the `viz/notation` subpath stubbed with `KATEX_OPTIONS` and the `\term` macro; `package.json` `exports` updated; webpack font rules in both `comic-episodes` and `hud-sm-shorts`; KaTeX dependency pinned; smoke tests under `verify.sh`. See §0.6 table for the per-item checklist.
  - **Open:** the **`frameCaption` refactor in `@sa/comic-episodes`** (`CaptionsDispatcher.tsx`) routes its imports through the `render-remotion/src/tokens` barrel rather than reaching across to `@sa/brand` directly. Verified via a fixture protocol under `content/episodes/` exercising all three caption fields (`frameCaption`, `locationCaption`, `overlayText`), with before-and-after frame hashes captured by `@sa/render-diagnostics`. Because `CaptionsDispatcher.tsx` is `comic-episodes`-only (not shared `viz`), the render-identical bar applies only to `comic-episodes` for this refactor; the cross-product version of the bar applies as soon as a *shared* `viz` primitive is refactored.

  **§10.9 deliverables, per Decision 0001 §8 (seven items) — all shipped:**

  1. ✅ Decision 0001 (r2) filed and approved.
  2. ✅ `katex@^0.17.0` in `@sa/render-remotion`'s `dependencies`.
  3. ✅ `viz/notation/` stubbed with `index.ts`, `katexOptions.ts`, `README.md`.
  4. ✅ `render-remotion/package.json` `exports` map updated.
  5. ✅ `comic-episodes/remotion.config.ts` third `Config.overrideWebpackConfig` block added.
  6. ✅ `hud-sm-shorts/remotion.config.ts` parallel rule added.
  7. ✅ Phase A `verify.sh` smoke-tests resolve `KATEX_OPTIONS` and render `\\term{x}{x}` to an HTML string containing `sa-term-x`.

- **Phase B:** ten text/overlay primitives available in `@sa/render-remotion/viz` (four extended, six new); each has a `.discovery.md` and ≥2 harness cases (the four existing ones already do; the six new ones add their own); episode 001 re-rendered with ≥3 new primitives integrated; visual diff reviewed and approved; every pre-existing `hud-sm-shorts`, `comic-slides`, and `comic-episodes` composition still renders identically (§9.3) — the four extended primitives' new params optional with behaviour-preserving defaults.

- **Phase C:** six furniture primitives implemented in `comic-episodes`; `lab-default` preset renders with whiteboard + terminal + plant + dashboard populated; authored `furnitureEvents` fire correctly synchronized to speech in test fixtures (per §8.4(a)); fixture protocols added.

- **Phase D:** notation primitives implemented behind `@sa/render-remotion/viz/notation` (except `paper-spine` in `comic-episodes`); the `equation` primitive built driver-agnostic and verified against `termTimeline` first in the viz harness (§6A.3, §8.4); the `comic-episodes` `termEvents` → `termStates` adapter built and the speech driver wired; term-binding compiler passes (`parse-speech-terms`, `parse-latex-terms`) pass 100% of fixture binding cases and run React/Remotion-free under `tsx`; equation with three bound terms renders correctly with all four reveal modes under both drivers; word-alignment via stage 05.7 (Speechmatics) integrated and exercised; the LaTeX engine and its font assets are confined to the `viz/notation` subpath (verified by `@sa/render-diagnostics`'s bundle-isolation check; see §9.3); harness cases and fixtures added.

  The `equation` primitive implementation follows Decision 0001 §3.2 — `useMemo(katex.renderToString)` for the once-per-`latex` HTML, `useLayoutEffect` with `querySelectorAll('[class*="sa-term-"]')` and direct `el.style` assignment for per-frame styling. No per-frame KaTeX re-renders. No React state churn on the term spans. The `TIMINGS_MS.termRestDelay` (80 ms — Decision 0002) is read from the house-style tokens module, not hard-coded in the primitive.

  Bundle-weight isolation is verified per Decision 0001 §6 and lives in `@sa/render-diagnostics` as a permanent versioned verify-gate, not a one-shot grep. The diagnostics CLI builds both `comic-episodes` and `hud-sm-shorts` in their pre-notation state (a known commit before any notation primitive is mounted), asserts the strings `katex` and KaTeX's signature class names (`mord`, `mrel`) do not appear in the resulting bundles, and fails the build otherwise. The positive-side property (that bundles consuming `viz/notation` do pick up KaTeX correctly) is covered implicitly by the harness and fixtures rendering notation correctly.

- **Phase E:** Motion Canvas compositing pipeline operational as a `@sa/render-cli` job type; six diagram primitives implemented; cache invalidation works; `--rebuild-diagrams` triggers a full rebuild; one full diagram-rich episode produced end-to-end; the diagram-cache lives under the repo-root `.render-cache/comic-episodes/diagrams/` (not inside `packages/`); fixtures added.

- **Phase F:** `PaperToEpisode` pipeline operational; `EquationExtractor` correctly inserts `\term` macros; produces a shippable draft for each of five test papers (list fixed at the start of Phase F); narrative transformation evaluated against Rod's manual edits to measure agent-vs-human delta.

### 9.2 End-to-end acceptance

Complete when: Rod gives `PaperToEpisode` an arXiv ID and Commander's Intent prompt, receives a draft episode YAML, makes ~30 minutes of dialogue edits, and ships a 5-minute episode visually polished enough to show an Anthropic developer-relations contact without apology.

### 9.3 Cross-cutting acceptance

Inherited from the Shared Package Extraction SOW and from the Comic Package Split SOW; both bars are binding throughout. The render-identical bar covers **three** pre-existing render surfaces:

- **Render-identical for `@sa/comic-slides` (Pipeline A).** No change in this SOW may alter the output of pre-existing slide-format protocol renders. Episode 001 in three aspect ratios (1x1, 9x16, 4x5) is the canonical reference; `@sa/render-diagnostics` captures and diffs against the Phase 0 baseline. Any `viz` primitive change that touches code consumed by `comic-slides` is verified with a Pipeline A render-and-diff.
- **Render-identical for `@sa/comic-episodes` (Pipeline B).** Same bar applied to pre-existing moment-format episodes. New fields, new tracks, and new primitives are **additive only** — existing episode .md files must compile to the same IR and render the same .mp4 bytes (within tolerance) as before this SOW.
- **Render-identical for `hud-sm-shorts`.** No change to any pre-existing `hud-sm-shorts` composition. Verified by re-rendering the actual hud compositions, not a fragment pretending to be a hud post.
- The bar across all three is byte-identical where achievable; visually-identical with a justified, reviewed diff is the fallback for legitimate float-precision or font-hinting changes from token refactoring. (Note: hud or comic gaining new equation/notation displays is new capability, not a regression — the render-identical bar covers compositions that existed before this SOW.)
- **tsx-safety preserved.** `@sa/motion`, `@sa/render-cli`, the comic-* packages's non-Remotion code (compiler scripts, dispatchers as pure logic where applicable), and the new compiler passes built on them stay free of React/Remotion in their import graph and importable under `tsx`. A smoke test in the delivery's `verify.sh` asserts this.
- **`viz` stays SVG-asset-free.** No new `viz` or `viz/notation` primitive imports a `.svg` asset file. (KaTeX's `woff2` fonts are a distinct, explicitly-accepted asset class scoped to `viz/notation`.)
- **Bundle-weight isolation.** A bundle that imports only from `@sa/render-remotion/viz` must not pull the LaTeX engine. Implementation per Decision 0001 §6: a CLI check in `@sa/render-diagnostics` builds both `comic-episodes` and `hud-sm-shorts` in their pre-notation state and grep-asserts the negative-side property against the resulting bundles. Wired into the Phase D verify gate and the standing pre-push diagnostic suite — not a one-shot Phase-D-closure check.
- **`make hygiene-check` passes.** The Comic Package Split established `packages/*/.render-cache/` as a forbidden pattern; the Motion Canvas diagram cache (§5.3) must live at the repo root, not under any package. This is part of the standing pre-push hook gate.
- **No content artifacts inside `packages/`.** Per §10.10's correction: fixture protocols live in `content/episodes/`, never inside any `packages/*/test-corpus/`-style directory. `make hygiene-check` should grow a rule enforcing this if a future contributor reaches for it again.

---

## 10. Open questions and decisions needed from Rod

### 10.1 TTS word-alignment provider

The audio pipeline's TTS + alignment providers (Rime for synthesis at stage 05.6, Speechmatics for forced alignment at stage 05.7) already expose word-level timestamps; `@sa/render-diagnostics` check 7 already verifies them. Term-binding builds on this existing surface. **No open decision; the SOW assumed an open question that the platform has since closed.**

### 10.2 Motion Canvas vs. TS-native-on-Remotion for diagrams

The SOW commits to Motion Canvas for diagram primitives because not-building is faster. **Decision needed:** confirm comfort with the compositing seam (Motion Canvas renders MP4 → embedded as `<Video>`, orchestrated as a `@sa/render-cli` job). The alternative is rebuilding in Remotion-native TS — slower, seamless. The argument for Motion Canvas is purely build-velocity.

### 10.3 Brand tokens beyond the existing palette — RESOLVED in Decision 0002

The `NOTATION_COLORS` aliases in `render-remotion/src/tokens/colors.ts` resolve through `@sa/brand/designTokens`. The mapping is documented in §8.1. **No further input needed.**

### 10.4 Sticker treatment for paper screenshots

Sponsor-grade content increasingly avoids screenshots in favor of redrawn diagrams. Sticker treatment is preserved as a fallback for figures that cannot be redrawn. **Decision needed:** is Rod comfortable with sticker treatments appearing in some episodes, or a hard rule "no screenshots — redraw or omit"? The pipeline supports both; the question is policy.

### 10.5 Named easings — RESOLVED in Decision 0002

`easeOutQuint` shipped in `@sa/motion`; pairs with `TIMINGS_MS.entryConfident` per §8.1. **No further input needed.**

### 10.6 Cadence assumption

This SOW assumes **~14.5–15.5 weeks** of focused execution. Decisions 0001/0002/0003 have already absorbed approximately the first 4–5 days; the remaining Phase A work (the `frameCaption` refactor + first fixture + the two Rod decisions in this list + the lint follow-up) is a few days more. **Decision needed:** is the remaining ~14 weeks of focused execution compatible with Why Your Agents Fail Office Hours running weekly and the Sovereign Agent Architectures v1 timeline? If not, which phases compress? Phase E compresses most easily (four diagram primitives instead of six). Phase F is hardest to compress — the narrative transformation layer is where most of the value lives. **This question is unanswered as of Revision 7 and should be resolved before Phase D starts.**

### 10.7 Primitive placement — resolved for text/overlay and notation, open for furniture/diagrams

**Resolved:** text/overlay primitives (§4.1) are shared, in `@sa/render-remotion/viz`. Notation primitives (§4.3) are shared, behind the new `@sa/render-remotion/viz/notation` subpath. `paper-spine` is the one notation-catalog exception (narrative-walkthrough-specific, `comic-episodes`).

**Still open:** furniture (§4.2) and diagram (§4.4) primitives are placed in `comic-episodes`. **Decision needed:** confirm, or, if Rod foresees a near-term hud need for them, decide to build SVG-asset-free in `viz` from the start. Furniture is very likely correctly placed (a hud short has no persistent lab room, and a Pipeline A protocol is dialogue-only). Diagrams are the more plausible future promotion — flag for revisit if hud's paper coverage deepens.

### 10.8 Deferred items from the extraction SOW

Small items the original extraction SOW left open. Status as of Revision 7:

- ✅ `eslint.config.mjs` — `TerminalCard` / `CodeSnippet` aliases acknowledged (Decision 0003-adjacent). STRICT-project entry for `@sa/motion` and Node-globals block for `@sa/render-cli`'s `.mjs` files **still pending** — a ~5-file slice, no external context needed.
- `hud-sm-shorts/tsconfig.json` — pre-existing `rootDir` editor warning. CLI typecheck green; editor-only. **Open, low priority.**
- `TerminalCard` / `CodeSnippet` consolidation — Phase B §4.1 folds this in (make `code-snippet` canonical, keep `TerminalCard` as a back-compat alias). **Tracked, lands with Phase B.**

### 10.9 LaTeX rendering engine — RESOLVED in Decision 0001 (r2)

KaTeX 0.17.0, scoped to `viz/notation`, `\term` macro for term-addressability. Decision 0001 is normative for implementation; §6.5 and §8.1 summarise. **No further input needed from Rod; the work is shipped.**

### 10.10 The Decision 0003 corpus-location correction

Decision 0003 (§8.4 scaffolding) initially placed the moment-format test corpus at `packages/comic-episodes/test-corpus/`. That location was wrong by the repo's own conventions: protocols are content (they live in `content/`), generated IR is cache (it lives in `.episode-cache/`), and packages contain code plus package-internal test scaffolding (the viz harness counts — it tests a package's own components against the package's own API). A content-shaped test directory inside a package mixes the conventions and creates a duplication pressure (canonical source in the package, installed copy in `content/episodes/`) that is its own anti-pattern.

The corrected shape lives in §8.4(a) and the conventions in §11.3: fixture protocols are regular `content/episodes/fixture-*.md` files, content-collections filters them out of production builds, and `@sa/render-diagnostics` captures their renders into `$SA_MEDIA_ROOT/render-diagnostics/`. No repo location holds a long-lived corpus baseline yet; that question is deferred to a separate slice (subsequent fixtures may want it; Phase A's `frameCaption` refactor doesn't).

This correction is non-blocking — the `test-corpus/` directory created by Decision 0003 was empty (a README scaffold only). Decision 0003 stands; its §8.4 corpus placement is amended by this section. `make hygiene-check` should grow a rule that fails on any `packages/*/test-corpus/`-shaped directory if a future contributor reaches for that pattern again.

---

## 11. Out-of-band notes for the implementing Claude

- This is post-v1. Do not start until v1 (the 6-week pipeline, episode 001 reproduction) is shipped and stable.
- **Three Decisions and two prior SOWs are hard prerequisites.** All are complete (`feat/52-shared-package`):
  - **Shared Package Extraction** — `@sa/motion`, `@sa/render-cli`, `@sa/render-remotion/viz`.
  - **Comic Package Split** — `@sa/comic-ids`, `@sa/comic-primitives`, `@sa/comic-slides`, `@sa/comic-episodes`.
  - **Decision 0001** — KaTeX 0.17.0 in `viz/notation`. Normative for all viz/notation implementation work; Phase D cannot start with a different LaTeX engine.
  - **Decision 0002** — house-style tokens (`NOTATION_COLORS`, `TIMINGS_MS`, `LAYER_OPACITY`, `BOX_STYLE`) in `render-remotion/src/tokens` + `easeOutQuint` in `@sa/motion`. Normative for all primitive styling and entry/exit motion.
  - **Decision 0003** — `.discovery.md` format, `discovery.manifest.json`, viz harness, `viz-discovery` CLI. Normative for the discoverability + audit gate of every primitive.
  - Build on them; do not recreate them; do not re-litigate the comic-episodes ↔ comic-slides boundary.
- **Mental model: `packages/animated-comic` no longer exists.** If you read older docs or internal comments that say "animated-comic," they refer to work that now lives in `@sa/comic-episodes` or `@sa/comic-slides`. The Makefile target names retain their historical `animated-comic-` prefix for compatibility with `@sa/render-diagnostics`.
- **Phase A is mostly shipped.** Do not begin Phase B before the §10.4 frameCaption refactor + first fixture, §10.6 cadence, §10.7 placement, and §10.8 lint follow-up are all closed. The §0.6 table is the live status surface.
- The pedagogical mandate is a checkable artifact: every primitive ships a `.discovery.md` (§8.3) and `viz-discovery --audit` enforces it against the §8.4 test coverage.
- The headless company doctrine applies. `PaperToEpisode` is a manager agent invoking limbs; not a single LLM call. Each limb is independently testable, single-purpose, parses CLI args via `@sa/render-cli`.
- Atomic Orange (`#E8621A`, the brand `primary`, `NOTATION_COLORS.equationHighlight`) is reserved for the insight treatment. Do not use it elsewhere.
- **The grammar must be backward-compatible across THREE pre-existing render surfaces.** Existing `comic-episodes` episodes, all pre-existing `comic-slides` protocol compositions, and all pre-existing `hud-sm-shorts` compositions must render unchanged. Verify with `@sa/render-diagnostics`'s capture-and-diff harness.
- **Notation primitives are shared, behind their own subpath.** They live at `@sa/render-remotion/viz/notation`, are SVG-asset-free, expose the §6A two-driver `termStates` interface, and confine the LaTeX engine to that subpath. Build them driver-agnostic, test against `termTimeline` first (in the viz harness), then wire the `comic-episodes` speech driver. Do not embed the IR or TTS dependency in the shared primitive, and do not put notation in the `viz` barrel.
- The two test deliverables are not the same thing. **Fixture protocols** live in `content/episodes/` and test the grammar and compiler end-to-end (§8.4(a), §10.10, §11.3). **The viz harness** lives in `packages/render-remotion/src/viz/__harness__/` and tests the shared primitives storybook-style (§8.4(b)). They have different homes for a reason — protocols are content, harness cases are package-internal API tests. The render-identical bar (§9.3) is verified against real pre-existing compositions in all three products, not fixtures.
- `@sa/motion` and `@sa/render-cli` must stay React/Remotion-free and tsx-importable. New compiler logic goes in `@sa/render-cli` or `comic-episodes`'s IR pipeline (`packages/comic-episodes/src/render/`) — never Remotion-rendering code in `render-cli`.
- New `viz` / `viz/notation` primitives must be SVG-asset-free. KaTeX's `woff2` fonts are a distinct accepted asset class scoped to `viz/notation`; the webpack config edits are already shipped.
- **Build artifacts and content fixtures must NOT land inside `packages/*/`.** `.render-cache/` and `.episode-cache/` live at the repo root, with a `make hygiene-check` target wired into the pre-push hook that fails if any `packages/*/.render-cache/` directory appears. The Motion Canvas diagram cache (§5.3) goes under `.render-cache/comic-episodes/diagrams/` at the repo root, not inside the package. Per §10.10, the same principle extends to fixture content — protocols live in `content/episodes/`, not in a `packages/*/test-corpus/` directory.
- §10.2 (Motion Canvas), §10.4 (sticker policy), §10.6 (cadence), and §10.7 (furniture/diagram placement) are the open items requiring Rod's input. §10.6 and §10.7 should be resolved before Phase D starts.

### 11.1 Delivery conventions to reuse

The Shared Package Extraction deliverable and the Comic Package Split deliverable established conventions this SOW's deliverables should match. The split's three supplements refined several worth highlighting:

- **Single-directory tarball** — everything inside `payload/`; extracting at the repo root adds exactly one untracked entry.
- **`install.sh`** — phase-structured, idempotent, reversible (`<file>.bak` on first run only), fail-loud (a Node patcher throws on any drifted anchor and writes nothing), network-free, deletes its own tarball on success.
- **`verify.sh` — always shipped**, even with supplements. Supplement payloads should be self-contained even when they layer on a parent.
- **Pre-flight scans must include string literals, not just imports.** Path constants like `COMIC_PACKAGE_REL` and `__dirname`-relative lookups don't appear in `import` statements; any new patcher that moves files must `grep` for string literals containing the moved names too.
- **`git rm -rf` leaves empty directory shells on disk.** A patcher that deletes a directory must follow `git rm -rf` with an `fs.rmSync` sweep, or idempotency checks will misfire on re-runs.
- **Two-strategy idempotency.** Patches where the replacement contains the anchor need `anchor.includes(replacement)`; patches where the anchor disappears need the inverse. Copy the comic-split pattern.
- **Lockfiles must be excluded from external-consumer scans.** `package-lock.json`, `yarn.lock`, `pnpm-lock.yaml` mention every workspace but aren't consumers.
- **For tsconfig path-entry patches, ship two trailing-comma variants.** JSONC tolerates trailing commas; one of two soft variants always matches.
- **Config edits are surgical and anchored.** Hand-tuned config files (`eslint.config.mjs`, the two products' webpack configs for the KaTeX font assets, `remotion.config.ts` files) are flagged for manual application — Decision 0001's webpack edits were applied manually and the convention holds.
- **New shared packages / subpaths** ship a `package.json` `exports`/`types` map entry — `viz/notation` has its explicit entries per Decision 0001 §4.2.
- **Acceptance bar:** every pre-existing composition across all three products renders identically (byte-identical where achievable; visually-identical with a justified diff as the reviewed fallback) before and after. Use `@sa/render-diagnostics` for the comic packages; the hud product has its own existing render-verify path.

### 11.2 Implementation pointers for `viz/notation`

For the Claude assigned to implement the notation primitives, read in this order:

1. **Decision 0001 (r2) — the LaTeX engine memo.** Specifically §3 (macro + per-frame mechanics — the implementation sketch you will be expanding), §4 (subpath layout + `package.json` `exports` diff), §5 (webpack diffs for both consuming products), §6 (bundle isolation verification), §8 (Phase A acceptance checklist). This memo is normative; if it conflicts with anything in the SOW body, the memo wins on viz/notation matters.
2. **Decision 0002 — the house-style tokens memo.** `NOTATION_COLORS`, `TIMINGS_MS`, `LAYER_OPACITY`, `BOX_STYLE`. Every notation primitive's colours, motion timings, opacity transitions, and box geometry resolve through this module. Do not hard-code; do not duplicate.
3. **SOW §6A — the two-driver interface.** The `equation` primitive must accept either `termStates` (driver-supplied, per-frame, used by the `comic-episodes` adapter) or `termTimeline` (self-contained, used by `hud-sm-shorts`). Build and test against `termTimeline` first — in the viz harness (§8.4), with no `comic-episodes` dependency — then build the `comic-episodes` `termEvents` → `termStates` adapter and wire the speech driver. This ordering satisfies §9.3's render-identical bar naturally: the hud path is proven before the episode path attempts to alter anything in `comic-episodes`.
4. **SOW §4.3 — the notation primitive catalog.** Seven shared primitives go in `viz/notation` (Equation, TheoremBox — which subsumes LemmaBox via its `kind` param, DefinitionBox, Algorithm, ProofStep, NotationGlossary, CitationPop) plus the one `comic-episodes`-only exception (`paper-spine`). Each ships a `.discovery.md` per §8.3 and ≥2 harness cases (plus, for notation primitives, one case per §6A driver) per §8.4(b).

Three loose ends specific to viz/notation that don't merit promotion into the body:

- **Hash length is `[hash:8]`.** Both consuming products' existing SVG file-loader rules use that hash length. The new woff2 rules adopt the same. Do not normalize the existing SVG rules while you are in the file; just match.
- **Webpack 5 `asset/resource` vs file-loader template syntax differ.** The existing SVG rules use file-loader and write `[name].[hash:8].[ext]` (a dot before `[ext]`). The new font rules use webpack 5's `asset/resource` type and write `[name].[hash:8][ext]` (no dot — `[ext]` already includes the leading dot in webpack 5's asset-module conventions). Both correct, the difference is not a typo.
- **`viz/index.ts` must never re-export from `viz/notation`.** A casual `export * from "./notation"` in the `viz` barrel would silently break the bundle-weight isolation invariant by promoting KaTeX into every bundle that imports any `viz` primitive — including dialogue-only episodes and notation-free hud posts. The `@sa/render-diagnostics` check is the long-term enforcement; code review on `viz/index.ts` is the short-term. Treat any PR that touches `viz/index.ts` as bundle-impacting.

### 11.3 Fixture conventions (per §10.10)

Conventions for fixture protocols, as introduced by the §10.4 frameCaption refactor and used by every subsequent grammar-feature slice:

- **Filename pattern:** `content/episodes/fixture-<descriptive-slug>.md`. The `fixture-` prefix is the load-bearing marker — content-collections filters on it, `@sa/render-diagnostics` ignores it for production rendering routines, and a human can grep for it. The descriptive slug names the feature being exercised (`fixture-captions-coverage`, `fixture-music-switch`, `fixture-term-binding-three-terms`, etc.).
- **Frontmatter `id`:** numeric string in the reserved `900`–`999` range. Production episode IDs occupy `001`–`099`. The numeric prefix is visible in `content/episodes/` directory listings sorted alphabetically, making fixtures easy to find and easy to leave alone.
- **Content-collections exclusion:** filter by filename prefix in the content-collections config so the marketing site never picks up a fixture. (The frontmatter `id` distinction is a sort-order convenience; the *exclusion* is on the filename so a missing-id fixture still gets filtered out correctly.)
- **Materialization deliberateness:** fixtures are usually hold-only audio so the materialization stages (translate, synth, align) are no-ops and the fixture is deterministic with zero API keys. Fixtures that *need* to exercise materialized speech (e.g. a term-binding fixture) explicitly opt in and document why.
- **`mood` deliberately absent.** Stage 05.9 (music-bed) auto-picks a track when `mood` is set; fixtures omit `mood` so no music event lands in the audioTimeline. Fixtures specifically testing the music-bed flow set `mood` and document the expected pick.
- **No baselines committed.** Fixture renders go to `$SA_MEDIA_ROOT/render-diagnostics/` and live for the duration of a PR's review. PR-internal before-vs-after comparison via `render-diagnostics diff` is the standing pattern. If a future slice needs a long-lived committed baseline (because the regression check should span multiple PRs), that's a separate slice with its own decision memo.
- **Fixture renders use ratio `1x1` by convention.** `@sa/render-diagnostics`' determinism probe uses `1x1` as the representative ratio to bound render cost; fixtures follow suit unless they're specifically testing a ratio-dependent feature.

Everything else — primitive catalog, two-driver interface, term-binding compiler passes, the corpus/harness split, the SVG-asset-free rule, the hash length, the version pin — is already specified in the SOW body, in the three Decisions, or in the prior extraction SOWs. If something looks unspecified, search all four before assuming a gap; if it is genuinely unspecified, raise it as a question rather than inventing the answer.

---

**End of Revision 7.**

# SOW: Visual Grammar Extension for arXiv-Grade Episodes

**Revision 8 — Reconciled with the post-cleanup monorepo state (R1–R6 landed; render-script name corrected; prerequisite list bumped to three)**
**Sovereign Agents monorepo · `packages/comic-episodes` + `packages/comic-slides` + `packages/render-remotion` · Post-v1 §12–§14 consolidated**

---

## Revision history

- **Revision 1** — authored before the Shared Package Extraction landed; described all primitives as net-new work inside `packages/animated-comic`.
- **Revision 2** — reconciled with the completed extraction (`@sa/motion`, `@sa/render-cli`, `@sa/render-remotion/viz`); reframed Phase B as "extend four, build six"; added `▸ Status / Home` lines; propagated the SVG-asset-free constraint.
- **Revision 3** — reclassified the notation primitives as shared; added §6A (the two-driver `termStates` interface), §10.9 (LaTeX engine + `\term` macro), §8.3 (`--discovery` format), §8.4 (test corpus as an owned deliverable).
- **Revision 4** — closed two structural gaps and corrected a budget: the test-harness split (§8.4), notation moved behind its own subpath (§4.3, §10.9, §0.5), Phase A re-budgeted (§2, §10.6).
- **Revision 5** — reconciled with the completed comic-package split: the monolithic `packages/animated-comic` no longer exists; its source was split along the pipeline boundary into `@sa/comic-slides` (Pipeline A) and `@sa/comic-episodes` (Pipeline B), with `@sa/comic-primitives` and `@sa/comic-ids` underneath. Verified pixel-identical across three aspect ratios on both pipelines. This SOW targets `@sa/comic-episodes`. §9.3's render-identical bar now covers two pre-existing comic render surfaces, not one. Phase structure, primitive catalog, acceptance criteria, KaTeX decision, `viz/notation` subpath design, and budget were unchanged from Revision 4.
- **Revision 6** — purely additive integration of Decision 0001 (r2) — LaTeX engine resolved to KaTeX 0.17.0, scoped to `viz/notation`, with the `\term` macro contract. No phases, primitives, or acceptance bars changed.
- **Revision 7** — folded Revision 5 + Revision 6 delta into one body and updated Phase A status to reflect three shipped decisions: **Decision 0001** (LaTeX engine, §10.9 resolved), **Decision 0002** (house-style tokens and `easeOutQuint`, §10.3 + §10.5 resolved), and **Decision 0003** (discovery doc format, viz harness, `viz-discovery` audit gate, §8.3 + §8.4-scaffolding shipped). Added §0.6 (Phase A status table), §10.10 (corpus-location correction — fixture protocols live in `content/episodes/`, not inside `packages/`), and §11.3 (fixture conventions).
- **Revision 8 (this document)** — reconciles the SOW body with the actual state of the monorepo after the Cross-Package Sharing — Cleanup and Catch-Up SOW (R1–R6) landed on `feat/54-arxiv`. Several Revisions-5-through-7 statements about completed foundation work were aspirational rather than landed in the tree; this revision adds §0.5.3 documenting the Cleanup SOW outcomes, corrects the moment-format render script name in §5 (`render-v2.mjs` → `render.mjs` as it actually exists in `packages/comic-episodes/src/render/`), bumps §11's prerequisite list from "two prior SOWs" to three (and §9.3's inheritance line from two SOWs to three), and refreshes §10.8's deferred-items status to reflect the just-landed R5 eslint cleanup. Decisions 0001/0002/0003 and the §0.6 substantive status are unchanged. The Phase A "open" items (the §10.4 `frameCaption` refactor + first fixture, §10.6 cadence answer, §10.7 furniture/diagram placement answer) remain open. R6 (decoration primitive consolidation in `@sa/brand`) is noted in §0.5.3 and §11 as a useful precedent for the additive-prop pattern Phase B will exercise on the four pre-existing `viz` primitives, though R6 itself was scoped to `@sa/brand` decoration primitives and is otherwise independent of this SOW.

Everything from Revision 7 not contradicted below is preserved.

---

## 0. Context and motivation

### 0.1 What problem this solves

The v1 animated-comic pipeline produces episodes with three characters talking in front of an atmospheric background. This is good. It is not yet sponsor-grade, and it is not yet sufficient to convert dense technical source material — arXiv papers, framework documentation, code repositories — into episodes at the visual density needed for a daily Kurzgesagt-tier output cadence.

The deficit is structural, not stylistic. The current grammar has two text primitives (edge-style `frameCaption`, center `overlayText`), both static and single-line. It has no notation primitives, no diagram primitives, no ambient frame furniture, and no mechanism for synchronizing on-screen visual emphasis to specific words in spoken dialogue. The frame outside the character zone is doing nothing.

### 0.2 Design constraint: the arXiv paper

The organizing design constraint is: the grammar must be expressive enough that a notation-heavy arXiv paper can be reliably translated into a polished episode by a Claude-driven agent pipeline. If the grammar handles equations, theorems, algorithms, results tables, architecture diagrams, and citations as first-class primitives, it handles everything below that ceiling for free.

This inverts the failure mode of asking Claude to generate raw SVG or anime.js: making the target format more structured and semantic than the input flips Claude's reliability from hit-and-miss to predictable. LaTeX is already semantic; the DSL becomes a typed schema; the agent's job becomes filling slots correctly.

### 0.3 Where this sits in the post-v1 plan

This consolidates the former addendums §12 (animated text primitives), §13 (frame furniture vizlets), §14 (concept vizlets via Motion Canvas) into one grammar extension, sequenced after §11 (stochastic motion). It is post-v1: it begins after the 6-week v1 plan reaches episode 001 reproduction and the moment-format compiler is stable. ("The moment-format compiler" now lives in `@sa/comic-episodes`; see §0.5.)

The three former addendums share a single compiler architecture, a single set of speech-event synchronization mechanics, and a single house-style spec. Building them sequentially would re-architect the same plumbing three times.

### 0.4 What this SOW supersedes

The earlier "Sovereign Intelligence Report" proposal is partially carried forward, partially superseded:

- **Carried forward:** Nuclear Retro-Futurist brand grounding (palettes atomic, blueprint, lounge, solar_radiance; variants drift-field, diamond-wave-lattice, marble-atmosphere, gradient-atmosphere), character-role mapping (Rod=theory, Mator=implementation, Quackster=edge case) as the spine of the narrative transformation prompt, sticker-treated screenshot pattern, Ken Burns micro-zoom as a named camera move, Atomic Orange as the standardized "insight" highlight token, layer-architecture performance discipline.
- **Superseded:** "Translate math into Visual Notation gauges" — replaced by real LaTeX-faithful equations with term-binding. The coarse `ScientificReport` primitive — replaced by fine-grained composable primitives.

### 0.5 Foundation already in place

Three prior pieces of structural work landed before this SOW begins. All three are complete (Shared Package Extraction and Comic Package Split via `feat/52-shared-package`; Cross-Package Sharing Cleanup via `feat/54-arxiv`); all three passed verify gates; all three are hard prerequisites. Do not rebuild any of this.

#### 0.5.1 The Shared Package Extraction

Shipped three packages of foundation code:

**`@sa/motion`** (`packages/motion`) — pure animation math. Zero React, zero Remotion, zero dependencies, tsx-importable, ships a `package.json` `exports` map. Exports: `clamp01`, `easeOutCubic`, `easeInOutCubic`, `easeOutBack`, `easeOutElastic`, `easeOutBounce`, `easeOutSpringAnticipate`, `easeOutQuint` (added in Decision 0002), `lerpClamp`, `interpolateEased`, `lerp`, `remap`, `analyticalSpring`, type `SpringConfig`. Single source of easing truth. (Revisions 5–7 described this as complete; the actual migration of the last consumers off `@sa/core`'s re-exports landed via the Cleanup SOW's R1 — see §0.5.3.)

**`@sa/render-cli`** (`packages/render-cli`) — Node-only (`.mjs`) render orchestration. Zero React/Remotion, tsx-safe, ships an `exports` map with subpaths (`.`, `./args`, `./paths`, `./levenshtein`, `./render-loop`). Exports: `arg`, `flag`, `levenshtein`, `closestMatch`, `makePaths`, `packageRootFromRenderScript`, `runJobs`, `stagePropsFile`. Every new CLI surface in this SOW — compiler passes, new flags, `PaperToEpisode` limbs, Motion Canvas headless-render orchestration — uses this package. Decision 0003 added the `viz-discovery` CLI as a sibling under `src/bin/`. (Revisions 5–7 assumed `@sa/comic-episodes` already consumed `@sa/render-cli`; the actual deletion of local `arg()` / `flag()` parsers from `comic-episodes`'s render scripts landed via the Cleanup SOW's R2 — see §0.5.3.)

**`@sa/render-remotion/viz`** (`packages/render-remotion/src/viz`) — a subpath of the existing `@sa/render-remotion` package. The shared, format-neutral visual layer both video products consume. It already contains:

- Eight Remotion-bound motion hooks (`motionHooks.ts`): `useSceneFrame`, `useStagger`, `useStaggerBlur`, `useBlurIn`, `useImpact`, `useWipe`, `useDrift`, `useRise`.
- Format-neutral primitives (`primitives.tsx`): `AccentBar`, `CategoryLabel`, `Hairline`, `BulletList`, `PullQuote`, `SectionHeading`, `AnimatedCounter`, `TerminalCard`, helper `buildTypeTimings`. These import `colors`/`fonts` from the sibling `render-remotion/src/tokens` module (Decision 0002 extended that module with `NOTATION_COLORS`, `TIMINGS_MS`/`msToFrames`, `LAYER_OPACITY`, `BOX_STYLE`, and the `colors`/`fonts` re-export barrel).
- Generalised vocabulary aliases named for this SOW: `ValueCounter` (= `AnimatedCounter`), `BulletReveal` (= `BulletList`), `QuotePull` (= `PullQuote`), `CodeSnippet` (= `TerminalCard`).
- Decision 0003 added `discovery.manifest.json` and four `.discovery.md` files (one per primitive listed above as an alias), plus `__harness__/` — a self-contained Remotion entry point with 8 cases (2 per primitive) on a uniform 1080×1080 @ 30fps canvas.

`viz` is shared. `hud-sm-shorts` consumes it through its `scenes.tsx` / `sceneHooks.ts` re-export shims. Every change to a `viz` primitive is governed by the extraction SOW's acceptance bar — `hud-sm-shorts` compositions must continue to render identically. New primitive parameters must be additive and optional, with defaults that reproduce current behaviour. The Cleanup SOW's R4 added a permanent typecheck-level verify-gate for the `@sa/comic-primitives` ↔ `@sa/render-remotion/viz` import boundary (see §0.5.3); it now runs on every `./payload/install.sh` invocation.

`viz` carries a hard inherited constraint: **`viz` primitives must not import `.svg` asset files.** `hud-sm-shorts` (webpack `svgo:false`) and the comic packages (`svgo:true`, inherited from the original animated-comic webpack config and preserved in `@sa/comic-slides` and `@sa/comic-episodes`) process SVG differently, so any primitive needing vector art renders it procedurally / as runtime-emitted inline SVG. This shapes the §4 placement decisions and the §10.9 LaTeX-engine choice.

**Subpath structure.** `viz` is itself a subpath of `@sa/render-remotion`; the extraction established subpaths as the unit of separation. This SOW extends that: the LaTeX-heavy **notation** primitives go behind a *further* subpath, `@sa/render-remotion/viz/notation`, so that the LaTeX engine and its font assets are only pulled into bundles that import notation. The plain text/overlay primitives stay at `@sa/render-remotion/viz`. See §4.3 and §10.9.

**KaTeX dependency added by Decision 0001 (Phase A shipped).** `@sa/render-remotion`'s `dependencies` now include `katex@^0.17.0`. The dependency is consumed only by the new `viz/notation` subpath (§4.3); webpack tree-shaking confines its bundle weight accordingly (§9.3, Decision 0001 §6). No `@types/katex` is required — KaTeX has shipped its own TypeScript types in-package since 0.16.16.

#### 0.5.2 The Comic Package Split

The monolithic `packages/animated-comic` no longer exists. Its source was split along the pipeline boundary into four packages, all on the same `feat/52-shared-package` branch:

| Package | Pipeline | Contents |
|---|---|---|
| `@sa/comic-ids` | shared | Stable string-typed identifiers (slugs, role keys). Pure types + literal unions. |
| `@sa/comic-primitives` | shared | Pure data primitives (rendering-types, time math, shared schemas). Depends on `@sa/comic-ids`. Easings imports now resolve to `@sa/motion` directly (R1, §0.5.3). |
| `@sa/comic-slides` | Pipeline A (slide-format) | Compositions (`BubbleNode`, `CharacterNode`, `ComicCover`, `ComicSlide`, helpers including `animation.ts`, `layout.ts`, `assetRegistry.ts`, `characterKinematics.ts`, `musicCredits.ts`), schemas (`ProtocolData`), Remotion `root.tsx`, registry, web embed (`WebComicCarousel`), Pipeline A render scripts. Depends on `@sa/comic-primitives`. |
| `@sa/comic-episodes` | Pipeline B (moment-format) | Dispatchers (`Character`, `Camera`, `Music`, `Captions`, `Bubble`, `Ambient`, `Environment`, `Voice`, `Sfx`, `SfxText`, `SplitScreen`), timeline computation, helpers, the `EpisodeComposition` + Remotion `episodeRoot.tsx`, episode components (`EpisodeCover`, `EpisodeOutro`), moment-format IR compiler scripts (`extract-ir.mjs`, `render.mjs`, `preflight-audio.mjs`). Depends on `@sa/comic-slides` (asymmetric DAG — Pipeline B reuses Pipeline A compositions and types). Render scripts now consume `@sa/render-cli`'s `arg()` / `flag()` (R2, §0.5.3). |

**Dependency graph (asymmetric DAG):**

```
@sa/comic-episodes → @sa/comic-slides → @sa/comic-primitives → @sa/comic-ids
                                                          ↘
                                             @sa/render-remotion/viz, @sa/motion, @sa/render-cli
```

**Two Remotion roots, separate webpack bundles.** `@sa/comic-slides` owns `root.tsx`; `@sa/comic-episodes` owns `episodeRoot.tsx`. Each package has its own `remotion.config.ts`. Webpack bundles are independent; assets that need to be bundled (e.g. KaTeX `woff2` fonts under §10.9) must be configured per package.

**Two compositions to preserve under §9.3's render-identical bar.** The bar covers BOTH every `@sa/comic-slides` composition (Pipeline A protocol renders) AND every `@sa/comic-episodes` composition (Pipeline B moment-format episode renders), PLUS the pre-existing `hud-sm-shorts` compositions.

**`@sa/render-diagnostics` — the capture-and-diff harness.** A permanent, versioned diagnostics package (separate Phase 0a deliverable) that drives both pipelines through `make` targets, hashes decoded frames with `ffmpeg framemd5`, samples them (content-aware for Pipeline A, dense fixed-stride for Pipeline B), runs seven checks (env resolution, content identifier, content-collections validity, frame-count integrity, render-artifact existence, build provenance, materialized-IR alignment), runs a determinism probe that selects between exact and tolerance comparison modes, and emits/diffs a `REPORT.json`. This package proved the comic-split bit-identity baseline and is the load-bearing tool for verifying any §9.3 render-identical claim in this SOW. Decision 0001 §6's bundle-weight isolation check is implemented here as well, so the negative-side property ("a bundle importing only `viz` does not pull KaTeX") becomes a permanent verify-gate rather than a one-shot grep.

**This SOW's work targets `@sa/comic-episodes`.** The grammar extension is to the moment-format. The compiler extensions extend the moment-format → IR pipeline. The show-specific primitives this SOW introduces (furniture §4.2, diagrams §4.4, `paper-spine` from §4.3) live in `@sa/comic-episodes`. `@sa/comic-slides` enters the picture as the existing dependency from which `@sa/comic-episodes` already imports `BubbleNode`, `CharacterNode`, `ComicCover`, `SfxNode`, `SwapEffect`, `OutroSlide`, the composition helpers, and the `ProtocolData` type. No new work is planned in `@sa/comic-slides` by this SOW; preserving its render output is part of §9.3.

#### 0.5.3 The Cross-Package Sharing — Cleanup and Catch-Up SOW (R1–R6)

A third structural-work parcel landed on `feat/54-arxiv` immediately before this SOW's Phase A could begin in earnest. It did not introduce new packages or change any boundary; its purpose was to **actually apply** the foundation rearrangements that Revisions 5/6/7 of this document had described as complete. The arXiv-SOW assumptions are now grounded in monorepo state, not in plans:

- **R1 — Easings consolidation.** The `easeOutCubic` / `easeInOutCubic` / `easeOutBack` / `easeOutElastic` / `easeOutBounce` / `easeOutSpringAnticipate` / `lerp` / `lerpClamp` / `interpolateEased` / `remap` exports moved from `@sa/core` to `@sa/motion` as the single source of truth. `@sa/core` no longer re-exports easings. Consumers in `@sa/comic-primitives` (`BubbleRenderer.tsx`, `characterKinematics.ts`) were flipped to `from "@sa/motion"`. `@sa/motion` already shipped `easeOutQuint` (Decision 0002); R1 is what made `@sa/motion` truly canonical for the rest of the easing surface, eliminating the dual-source-of-truth that had existed between Revisions 5 and 7.
- **R2 — `@sa/comic-episodes` adopts `@sa/render-cli`.** The local `arg()` / `flag()` parsers in `packages/comic-episodes/src/render/render.mjs` and `packages/comic-episodes/src/render/extract-ir.mjs` were deleted; both scripts now `import { arg, flag } from "@sa/render-cli"`. A sibling-script audit confirmed no other render-helper duplication remained under `packages/comic-episodes/src/render/`. This is the §1 "Compiler extensions built on `@sa/render-cli`" assumption made real.
- **R3 — Static SVG decoration audit (read-only).** Inventoried every reference to `Starburst` / `AtomicOrbital` / `NoiseOverlay` across the monorepo and flagged the inline duplicates in `packages/comic-primitives/src/OutroSlide.tsx`. The audit informed R6 below; it is read-only and offers three valid outcomes (delete-local / extend-and-delete / keep-local-with-comment).
- **R4 — `@sa/render-remotion/viz` importability smoke test.** A one-line `Hairline` import was added to `@sa/comic-primitives`, `tsc --noEmit` was run, the file was removed. PASSED. This is the standing typecheck-level verify-gate for the `@sa/comic-primitives` ↔ `@sa/render-remotion/viz` boundary that this SOW's Phase D and the harness work depend on; it now runs on every install.
- **R5 — Documentation refresh.** Top-of-file headers in `@sa/comic-primitives` that still read `// packages/animated-comic/...` from before the Comic Package Split were rewritten to `// packages/comic-primitives/...`. A monorepo-wide scan inventoried surviving `@sa/animated-comic` references (47 source, 10 doc) and split them into "fatal" (a package.json dep or source import — fixed), "historical / archaeology — keep accurate" (the Phase 2 split notes in `packages/brand`, `packages/comic-ids`, the `livingBackgrounds/*.tsx` provenance headers, the `motion/easing.ts` provenance block), and "stale instruction — update" (a handful of READMEs naming the dead package). The fatal eslint.config.mjs globs (three dead `packages/animated-comic/**` patterns) were redirected to their post-split successors (`packages/comic-primitives/src/**`, `packages/comic-episodes/src/render/**`, `packages/comic-slides/src/render/**`); the doc-reference README updates remain available as housekeeping but are not load-bearing.
- **R6 — Decoration consolidation.** The `Starburst` / `AtomicOrbital` / `NoiseOverlay` inline duplicates in `OutroSlide.tsx` were deleted; the shared brand primitives gained additive optional props (`rotation`, `opacity`, `innerRadius`, `rings`, `electrons`, `secondaryColor`, `baseFrequency`, `absolute`, plus geometry overrides) with defaults that reproduce the previous look. The corresponding `Static*` adapters in `packages/render-remotion/src/adapters.tsx` now declare their prop types as `Omit<...Props, "animate">`, so any future addition to a brand primitive's prop surface flows through to Remotion consumers without an adapter edit. `NoiseOverlay`'s filter id switched from `Math.random()` to React 18+ `useId()` for per-instance determinism (Remotion-render-friendly, SSR-safe). These are decoration primitives in `@sa/brand`, not the format-neutral `viz` primitives this SOW extends — R6 is independent of the arXiv work but establishes the additive-prop pattern (and the `Omit<...Props, "animate">` adapter type) as proven precedent for Phase B's extension of the four existing `viz` primitives. See §11.

The §9.3 render-identical bar held across all three pre-existing render surfaces (`@sa/comic-slides`, `@sa/comic-episodes`, `hud-sm-shorts`) under `make verify-full` after R1–R6 landed.

### 0.6 Phase A status as of Revision 8

Unchanged from Revision 7 except where noted in the rightmost column.

| § | Phase A deliverable | Status | Landed by |
|---|---|---|---|
| §0.5.1 | `easeOutQuint` added to `@sa/motion` | ✅ Shipped | Decision 0002 |
| §0.5.1 | Remaining easings (`easeOutCubic` etc.) actually-moved to `@sa/motion`; `@sa/core` no longer re-exports them | ✅ Shipped | Cleanup R1 |
| §0.5.1 | `@sa/comic-episodes` render scripts actually consume `@sa/render-cli`'s `arg()` / `flag()` | ✅ Shipped | Cleanup R2 |
| §0.5.1 | `@sa/comic-primitives` ↔ `@sa/render-remotion/viz` importability verified at typecheck (standing gate) | ✅ Shipped | Cleanup R4 |
| §0.5.1 | `katex@^0.17.0` added to `@sa/render-remotion`'s `dependencies` | ✅ Shipped | Decision 0001 |
| §4.3 / §10.9 | `viz/notation` subpath stubbed (`index.ts`, `katexOptions.ts`, `README.md`) with `KATEX_OPTIONS` and the `\term` macro defined | ✅ Shipped | Decision 0001 |
| §4.3 / §10.9 | `render-remotion/package.json` `exports` map updated with explicit `"./viz"` and `"./viz/notation"` entries | ✅ Shipped | Decision 0001 |
| §10.9 | `comic-episodes/remotion.config.ts` woff2 font rule added | ✅ Shipped | Decision 0001 (manual) |
| §10.9 | `hud-sm-shorts/remotion.config.ts` woff2 font rule added | ✅ Shipped | Decision 0001 (manual) |
| §10.9 | `verify.sh` smoke test resolving `KATEX_OPTIONS` under webpack + tsx | ✅ Shipped | Decision 0001 |
| §8.1 / §10.3 | House-style colour tokens (`NOTATION_COLORS`: 8 semantic aliases resolving through `@sa/brand`) in `render-remotion/src/tokens/colors.ts` | ✅ Shipped | Decision 0002 |
| §8.1 / §10.5 | Named timings (`TIMINGS_MS` + `msToFrames`) in `render-remotion/src/tokens/timings.ts` | ✅ Shipped | Decision 0002 |
| §8.1 | Layer opacity rules (`LAYER_OPACITY`) in `render-remotion/src/tokens/layers.ts` | ✅ Shipped | Decision 0002 |
| §8.1 | Box styles (`BOX_STYLE`) in `render-remotion/src/tokens/boxes.ts` | ✅ Shipped | Decision 0002 |
| §8.1 | `colors` and `fonts` re-exported from the tokens barrel | ✅ Shipped | Decision 0002 |
| §8.3 | `--discovery` doc format pinned (four required H2s); manifest registry; orphan-check audit | ✅ Shipped | Decision 0003 |
| §8.3 | `viz-discovery` CLI with `--list` and `--audit` modes | ✅ Shipped | Decision 0003 |
| §8.3 | `viz-discovery-audit` wired into the verify gate | ✅ Shipped | Decision 0003 |
| §8.4 | Viz primitive harness (`src/viz/__harness__/`) with 8 cases (≥2 per primitive) | ✅ Shipped | Decision 0003 |
| §8.4 | `.discovery.md` doc per existing primitive — 4/4 | ✅ Shipped | Decision 0003 |
| §10.8 | `eslint.config.mjs` dead `packages/animated-comic/**` globs redirected to post-split successors | ✅ Shipped | Cleanup R5 |
| §8.4 | Fixture-protocol convention + first fixture (`fixture-captions-coverage`) | ⏳ Open | §10.4 work below |
| §9.1 Phase A | One existing primitive refactored to consume tokens with no render regression | ⏳ Open | §10.4 work below |
| §10.6 | Cadence resolution | ⏳ Open (Rod) | — |
| §10.7 | Furniture/diagram placement | ⏳ Open (Rod) | — |
| §10.8 | Remaining eslint hygiene (`@sa/motion` and `@sa/render-cli` STRICT-project entries) | ⏳ Open | — |
| §10.8 | `TerminalCard` / `CodeSnippet` consolidation | ⏳ Tracked for Phase B | — |

**Net Phase A status.** Six structural foundation pieces are now confirmed-shipped in the tree (Decisions 0001/0002/0003, plus R1, R2, R4, and the R5 eslint fix from the Cleanup SOW). The remaining substantive Phase A work is one primitive refactor that proves the token surface end-to-end (the `frameCaption` refactor — `CaptionsDispatcher.tsx` in `@sa/comic-episodes`), backed by a fixture protocol exercising the caption layer, hashed before-and-after via `@sa/render-diagnostics`. Two Rod-decisions (§10.6 cadence, §10.7 furniture/diagram placement) are organisational and do not block primitive work in `viz`; they do block Phase D start. The remaining §10.8 lint item (`@sa/motion` / `@sa/render-cli` STRICT-project entries) is a ~5-file slice that can land alongside the `frameCaption` refactor.

---

## 1. Scope

### 1.1 In scope

- Extension of the moment-format grammar with new fields, new tracks, and term-binding syntax in speech (`packages/comic-episodes`).
- A primitive catalog covering animated text/overlays, notation, ambient frame furniture, and diagrams. Placement is split (see §4): format-neutral text/overlay primitives extend `@sa/render-remotion/viz`; format-neutral notation primitives extend `@sa/render-remotion/viz/notation`; furniture and diagram primitives are episode-specific and live in `packages/comic-episodes`.
- Compiler extensions: term parsing, speech-event synchronization, layer management, optional Motion Canvas compositing — built on `@sa/render-cli` for all CLI/orchestration surfaces, written against the moment-format compiler in `@sa/comic-episodes`.
- A house-style specification reconciled with the existing `render-remotion/src/tokens` module and `@sa/motion`, including the `--discovery` doc format (§8.3). **Shipped via Decisions 0002/0003.**
- Two test deliverables with deliberately different homes (§8.4, §10.10): a **viz primitive harness** inside `packages/render-remotion/` (package-internal API tests for shared primitives — shipped via Decision 0003) and a **fixture-protocol** convention under `content/episodes/` (regular content files with a naming prefix, used by `@sa/render-diagnostics` for end-to-end regression checks).
- The `PaperToEpisode` manager agent and its limbs.
- A `hud-sm-shorts` integration path for the shared notation primitives (§4.3, §6A, §9.3).
- `--discovery` documentation for every new primitive (mechanism shipped via Decision 0003).

### 1.2 Out of scope

- Changes to character rendering, pose system, or expression mechanics (§11 territory).
- Live-action / non-Remotion compositing pipelines.
- Real-time interactive playback.
- Multilingual rendering (English-only; revisit later).
- Audio mixing, music beds, sound design beyond what the existing audio pipeline produces. (The compiler's stage 05.9 auto-selects a music bed when `mood` is set in frontmatter; fixtures and dialogue-only renders deliberately omit `mood`.)
- Re-architecting `@sa/motion` / `@sa/render-cli` / `@sa/render-remotion/viz` / the four comic packages — this SOW extends them additively. The comic-package split is done; this SOW does not re-litigate the comic-episodes ↔ comic-slides boundary, restructure the asymmetric DAG, or promote anything between the two new packages.
- New `hud-sm-shorts` formats. Hud consumes the shared notation primitives within its existing five formats; adding a sixth format (e.g. a paper-summary format) is a separate, later effort.
- Notation in Pipeline A protocols. The slide-format protocols (`@sa/comic-slides`) do not currently use equations or other notation; if a future protocol needs notation, that's a separate effort.
- **Long-lived corpus baselines committed inside the repo.** Per §10.10, fixture renders are captured into `$SA_MEDIA_ROOT/render-diagnostics/` by `@sa/render-diagnostics`; PR-internal before-vs-after comparison is sufficient for the §10.4 refactor and most subsequent slices. A standing committed-baseline mechanism is a later slice if/when it's actually needed.

### 1.3 Non-goals

- Not a general-purpose animation library — a constrained, named, composable set for this grammar.
- Not every episode visually maximal. The grammar must make dialogue-heavy episodes **cheap** (default ambient layer, no diagrams, light text, no LaTeX engine loaded) and notation-heavy episodes **possible**. Daily cadence depends on this ratio — and the §4.3 subpath split is what keeps the cheap path cheap.
- Not replacing the moment-format — extending it. Existing `comic-episodes` episodes must render unchanged, and so must every `comic-slides` protocol composition (Pipeline A) and every `hud-sm-shorts` composition, since all three products share `viz`. See §9.3.

---

## 2. Phasing

**Phase A — House-style spec + project scaffolding (gate, ~1.5 weeks).** Most of Phase A is shipped via Decisions 0001/0002/0003 and the Cleanup SOW (R1–R6) — see §0.5 and §0.6. The remaining Phase A work is the `frameCaption` refactor (§9.1) backed by the first fixture protocol (§10.10), the §10.6 cadence answer (Rod), the §10.7 furniture/diagram placement answer (Rod), and the §10.8 small follow-ups (the `@sa/motion` / `@sa/render-cli` STRICT-project entries). Nothing downstream of the refactor proceeds without these, but Phase B's four already-extended primitives can be worked in parallel against the now-stable token surface.

**Phase B — Text/overlay primitive set (~2 weeks).** Ten core animated-text primitives in `@sa/render-remotion/viz`. Four already exist (`BulletReveal`, `ValueCounter`, `QuotePull`, `CodeSnippet`) — extended additively; six are new. Pure Remotion-native. Every extension to the four existing primitives is verified to keep `hud-sm-shorts` AND `comic-slides` AND `comic-episodes` rendering identically for their pre-existing compositions. The additive-prop pattern proven by Cleanup R6 (§0.5.3) is the template — see §11.

**Phase C — Ambient frame furniture (~2 weeks).** Whiteboard, terminal, dashboard, sticky-notes, framed-posters, plant. Builds on §11's ambient-props infrastructure, extended to semantically-driven content. Default-on. Episode-specific — lives in `packages/comic-episodes` (§4.2).

**Phase D — Notation primitives + term-binding (~3.5 weeks).** Equation, theorem-box, definition-box, lemma-box, algorithm, proof-step, notation-glossary, citation-pop, paper-spine. The notation primitives are shared — they live behind `@sa/render-remotion/viz/notation` (§4.3, §10.9) — except `paper-spine`, which stays `comic-episodes`. Term-binding is the load-bearing mechanism (§6, §6A, §6.5); the term-parsing and speech-event compiler passes are built on `@sa/render-cli` and extend the moment-format compiler in `@sa/comic-episodes`. Phase D's KaTeX foundation is shipped (Decision 0001); what remains is the primitives themselves and the `comic-episodes` `termEvents` → `termStates` adapter.

**Phase E — Diagram primitives via Motion Canvas (~3 weeks).** Axes/plots, architecture-diagram, neuron/layer/network, data-table, comparison-bars, flowchart, stickered-figure. Motion Canvas integration as composited clip layer. Lives in `packages/comic-episodes`; the headless-render-and-cache orchestration extends `@sa/render-cli` (§5.3).

**Phase F — `PaperToEpisode` agent (~3 weeks).** Manager agent with the §7 limb set. Narrative transformation prompt. Evaluation harness against 5–10 papers. Each limb is a CLI tool built on `@sa/render-cli`.

**Total: roughly 14.5–15.5 weeks** of focused work. Decisions 0001/0002/0003 plus the Cleanup SOW absorbed approximately the first 5–6 days of Phase A; the remaining Phase A work (the `frameCaption` refactor + first fixture + the two Rod decisions + the lint follow-up) is a few days more. The end-of-Phase-A line is in sight.

---

## 3. Grammar extension

The moment-format grammar belongs to `packages/comic-episodes`; the fields below extend it and its IR compiler (`extract-ir.mjs`, the materialization stages, and downstream `render.mjs` consumption, all in `comic-episodes/src/render/`).

### 3.1 New top-level moment fields

```yaml
- id: explain-loss-function
  audio:
    kind: speech
    speaker: rod
    register: explainer
    text: "The {loss:L} balances {accuracy:Acc} against {complexity:λΩ}."
  visual:
    camera: hold
    layers:
      ambient: default
      furniture: lab-default
      foreground: equation-loss
  characters:
    - id: rod
      position: mid-left
      size: md
  overlays:
    - id: equation-loss
      kind: equation
      latex: "\\term{loss}{L} = \\term{accuracy}{\\text{CE}(y,\\hat{y})} + \\term{complexity}{\\lambda\\Omega(\\theta)}"
      terms:
        loss:       { color: insight }
        accuracy:   {}
        complexity: {}
      position: mid-right
      size: lg
      reveal: term-by-term
  furnitureEvents:
    - target: whiteboard
      action: write
      content: "L = CE + λΩ"
      after: "balances"
```

Note the `latex` field: bound terms are wrapped in the authored `\term{id}{glyphs}` macro (see §6.5 and §10.9). The `terms` map is keyed by `id` only — styling per term — and the macro, not a fragile string-match, is what makes each term an addressable render node.

**`overlays`** — list of overlay primitives in this moment. Each has a `kind`, required `kind`-specific params, and standard layout fields (`position`, `size`, `opacity`, `entry`/`exit` motion).

**`furnitureEvents`** — state changes to ambient furniture, synchronized to speech words (`after: "balances"`) or absolute timing (`at: "1.2s"`).

**`visual.layers`** — explicit layer assignment, composing top-to-bottom: `ambient`, `furniture`, `characters`, `foreground`. The current `background` field is preserved as syntactic sugar for `layers.ambient`.

### 3.2 Term-binding syntax in speech

Speech text supports inline term bindings using `{semanticId:displayForm}`:

```yaml
text: "The {loss:L} balances {accuracy:Acc} against {complexity:λΩ}."
```

Rules:

- `semanticId` is a stable identifier referenced from overlays in the same moment.
- `displayForm` is what gets spoken and appears in the caption (if captions are on).
- The compiler emits a `term-highlight` event for each binding at the timestamp when the displayForm is spoken (TTS alignment, §5.2).
- Any overlay whose `terms` map contains that `semanticId` receives the highlight event.

This is the mechanism that makes notation feel alive rather than parallel. The contract between the speech binding, the IR event, and the shared primitive is specified in §6A.

### 3.3 New stage-timeline IR tracks

The `comic-episodes` compiler emits these tracks in addition to existing `characters`, `camera`, `background`, `audio`:

- **`overlays`** — overlay primitives with entry/hold/exit timing
- **`furniture`** — furniture state events (`write`, `clear`, `tick`, `log`)
- **`termEvents`** — `term-highlight` events with timestamps and target overlay IDs. This track is `comic-episodes`-only; it is one of two drivers of the shared primitive's `termStates` prop (§6A).
- **`diagrams`** — diagram primitives, separate track because they may be composited from Motion Canvas

---

## 4. Primitive catalog

Every primitive ships with: a typed schema, default styling derived from house-style tokens (`render-remotion/src/tokens`), entry/exit motion bound to named house-style timings (`TIMINGS_MS`, which wrap `@sa/motion` curves), a `.discovery.md` per Decision 0003, and test coverage per §8.4.

`Home` values:

- `viz` = `@sa/render-remotion/viz` (the existing shared subpath).
- `viz/notation` = `@sa/render-remotion/viz/notation` (the subpath introduced by this SOW — see §4.3 and §10.9 for why notation is separated from `viz`).
- `comic-episodes` = `packages/comic-episodes`.

### 4.1 Animated text and overlay primitives — Phase B

All Phase B primitives live in `@sa/render-remotion/viz`. The four marked **EXISTS** are extended additively — new params optional with behaviour-preserving defaults so `hud-sm-shorts`, `comic-slides`, and `comic-episodes` all render unchanged for their pre-existing compositions. The additive-prop pattern proven by Cleanup R6 in `@sa/brand` (§0.5.3, §11) is the implementation template.

- **`bullet-reveal`** — sequential list with stagger entry. Params: `items`, `pace`, `style` (numbered/dotted/dashed/iconed). ▸ *Status / Home:* **EXISTS** as `BulletReveal`, in `viz`. Decision 0003 shipped its `.discovery.md` and 2 harness cases. Extend with `pace`/`style`; reuse `useStagger`/`useStaggerBlur`.
- **`term-highlight`** — a word in dialogue manifests as a labeled callout. Params: `term`, `gloss` (optional), `anchor` (which speaker). ▸ *Status / Home:* **NEW**, in `viz`. Couples to the Phase D term-event track via the §6A interface.
- **`definition-card`** — term + short definition that slides in and out. Params: `term`, `definition`, `dwell`. ▸ *Status / Home:* **NEW**, in `viz`. Lightweight sliding card; distinct from the Phase D `definition-box` (see §8 box-styles).
- **`value-counter`** — animated number tick-up. Params: `from`, `to`, `duration`, `format` (integer/decimal/percent/dollar). ▸ *Status / Home:* **EXISTS** as `ValueCounter`, in `viz`. Decision 0003 shipped its `.discovery.md` and 2 harness cases. Extend with `format`.
- **`comparison`** — A vs B with values, animated reveal. Params: `left`, `right`, `axis` (optional unit). ▸ *Status / Home:* **NEW**, in `viz`. Text A-vs-B card; the Phase E `comparison-bars` is the chart-grade Motion Canvas variant.
- **`quote-pull`** — large styled text for a punchy line. Params: `text`, `attribution` (optional). ▸ *Status / Home:* **EXISTS** as `QuotePull`, in `viz`. Decision 0003 shipped its `.discovery.md` and 2 harness cases. Likely usable as-is; confirm against house-style.
- **`code-snippet`** — syntax-highlighted code with line-by-line reveal. Params: `language`, `code`, `highlightLines`, `revealMode`. ▸ *Status / Home:* **EXISTS (extend significantly)** as `CodeSnippet`, in `viz`. Decision 0003 shipped its `.discovery.md` and 2 harness cases under the `CodeSnippet` canonical name. `TerminalCard` is the typewriter base; `code-snippet` adds syntax highlighting + line-range reveal. The deferred `TerminalCard`/`CodeSnippet` consolidation resolves here — `code-snippet` is canonical, `TerminalCard` is a back-compat alias for `hud-sm-shorts` (this is part of §10.8).
- **`arrow-callout`** — pointing arrow from text to a character or overlay. Params: `from`, `to`, `label`. ▸ *Status / Home:* **NEW**, in `viz`. Arrow rendered procedurally (no SVG asset import).
- **`pull-quote-card`** — the closing "This Week's Pattern" format, social-media-shareable by default. Params: `pattern`, `episode`, `date`. ▸ *Status / Home:* **NEW**, in `viz`, composing `PullQuote` + `SectionHeading` + `AccentBar`.
- **`location-card`** — richer animated entry replacing `locationCaption`. Params: `location`, `subtitle` (optional). ▸ *Status / Home:* **NEW**, in `viz` (composes `CategoryLabel`). The moment-format field that triggers it stays in `comic-episodes`.

### 4.2 Ambient frame furniture primitives — Phase C

**Home: `packages/comic-episodes`.** The lab environment is episode-format-specific (Pipeline B); Pipeline A protocols are dialogue-only and have no use for furniture. Several furniture primitives need bespoke art. They build on the shared foundation (`@sa/motion`, viz motion hooks, house-style tokens) but are not promoted to `viz` unless another consumer (e.g. a future hud paper-summary format) needs them — and if promoted, must first be made SVG-asset-free.

- **`whiteboard`** — wall-mounted writable surface. State: list of items; supports `write`, `underline`, `clear`, `circle`.
- **`terminal`** — desktop terminal window with cursor. State: log lines; supports `log`, `clear`, `prompt-blink`. Reuse `buildTypeTimings` from `viz` rather than re-implementing typewriter mechanics.
- **`dashboard`** — small monitoring panel. State: 1–4 metrics; supports `tick`, `flash`, `alarm`.
- **`sticky-notes`** — bulletin board. State: list of notes; supports `add`, `remove`, `peel`.
- **`framed-poster`** — wall art. Static per-episode, selectable per-scene.
- **`plant`** — leaf motion + occasional sway. Overlaps §11 ambient props; resolved by §11 being the rendering engine and Phase C being the semantic placement.

Each furniture primitive has a `preset` mode (`lab-default` = whiteboard + terminal + plant + dashboard) producing the default-populated environment without per-moment authoring.

**Scope clarification:** "semantically-driven" furniture means furniture state is driven by authored `furnitureEvents` (§3.1), optionally speech-synced via `after: "word"`. It does **not** mean a content-inference engine reads dialogue and decides what to write. The whiteboard "filling as Rod speaks" is the author scheduling `write` events; the `PaperToEpisode` agent (Phase F) authors those events when it generates the episode. No inference component is in scope.

### 4.3 Notation primitives — Phase D

**Home: `@sa/render-remotion/viz/notation`.** The one exception is `paper-spine`, which stays in `comic-episodes`. The subpath itself is shipped (Decision 0001): `index.ts`, `katexOptions.ts` exporting `KATEX_OPTIONS` with the `\term` macro, and a `README.md` explaining the subpath boundary all exist; the explicit `"./viz"` and `"./viz/notation"` entries are in `package.json`'s `exports` map.

**Why a separate subpath, not the `viz` barrel.** `hud-sm-shorts` is an intended consumer of notation. But the notation primitives depend on KaTeX (§10.9), which carries JS weight (~280 KB minified / ~85 KB gzipped) plus woff2 font assets. If notation sat in the `viz` barrel, any consumer importing anything from `viz` — including dialogue-only comic episodes and notation-free hud shorts — would risk pulling KaTeX into its bundle. A dedicated subpath means `import { Equation } from "@sa/render-remotion/viz/notation"` is the only thing that pulls KaTeX; `import { BulletReveal } from "@sa/render-remotion/viz"` never does. **`viz/index.ts` must never re-export from `viz/notation`** — see §11.2 for the long-term enforcement via `@sa/render-diagnostics`.

The notation primitives must be SVG-asset-free (§10.9; KaTeX renders to HTML+CSS) and ship the two-driver `termStates` interface (§6A) so both consumer products can drive term emphasis from their own clocks.

- **`equation`** — LaTeX-rendered equation with term-addressable glyphs. Params: `latex` (terms wrapped in `\term{id}{glyphs}`, §6.5), `terms` (map of id → styling), `termStates` (declarative, §6A), `termTimeline` (optional self-contained reveal for non-IR consumers, §6A), `reveal` (all-at-once / left-to-right / term-by-term / at-mention). ▸ *Status / Home:* **NEW**, in `viz/notation`. Phase D implementation follows Decision 0001 §3.2.
- **`theorem-box`** — labeled styled callout matching arXiv conventions. Params: `kind` (theorem/lemma/corollary/proposition), `label`, `statement`. ▸ *Status / Home:* **NEW**, in `viz/notation`. Subsumes `lemma-box` via its `kind` param.
- **`definition-box`** — definition callout (the formal arXiv-style box; distinct from §4.1's lightweight `definition-card`). Params: `term`, `statement`. ▸ *Status / Home:* **NEW**, in `viz/notation`.
- **`algorithm`** — pseudocode with line numbers and step-through. Params: `lines`, `revealMode`, `highlightStep`. ▸ *Status / Home:* **NEW**, in `viz/notation`.
- **`proof-step`** — sequential argument reveal. Params: `steps`, `qedSymbol`. ▸ *Status / Home:* **NEW**, in `viz/notation`.
- **`notation-glossary`** — small persistent legend mapping symbols to meaning. Params: `entries`. ▸ *Status / Home:* **NEW**, in `viz/notation`.
- **`citation-pop`** — referenced result appears as a small card. Params: `reference`, `claim`. ▸ *Status / Home:* **NEW**, in `viz/notation`.
- **`paper-spine`** — persistent breadcrumb (`§3.2 Experiments`) shown small in a frame corner during a paper-walkthrough. Params: `path`, `position`. ▸ *Status / Home:* **NEW**, in `packages/comic-episodes` — a narrative-walkthrough device specific to the episode format. (`paper-spine` has no LaTeX dependency, so its placement is a format-specificity call, not a bundle-weight one.)

### 4.4 Diagram primitives via Motion Canvas — Phase E

**Home: `packages/comic-episodes`** for the primitive definitions and moment-format wiring; the headless-render-and-cache orchestration extends `@sa/render-cli` (§5.3). Motion Canvas output is composited MP4 — a `<Video>` layer, not an SVG-asset import — so it does not violate the `viz` SVG-asset-free rule.

- **`axes-plot`** — line plot, scatter, or bar chart. Params: `data`, `kind`, `axes`, `reveal`.
- **`architecture-diagram`** — block-and-arrow diagram. Params: `nodes`, `edges`, `layout`. If labels need rendered math, reuse the §4.3 `equation` primitive's renderer from `@sa/render-remotion/viz/notation`.
- **`neuron-network`** — neural network visualization. Params: `layers`, `activations`, `weights`.
- **`data-table`** — results table with row-by-row reveal and column-highlight. Params: `columns`, `rows`, `highlight`.
- **`flowchart`** — decision flow. Params: `nodes`, `edges`, `kind`.
- **`stickered-figure`** — paper screenshot in StickerWrapper treatment. Params: `imagePath`, `rotation`, `highlight` (region + brass-glow), `pointer` (optional, anchored to a character).

---

## 5. Compiler extensions

The compiler is `comic-episodes`'s existing moment-format → stage-timeline IR pipeline, sitting on top of `@sa/episode-compiler` (the parse/validate/resolve/emit/debug stages plus the materialize stages 05.5–05.9). The compiler exposes a discriminated `StageEvent[]` plus a `CompiledEpisode` IR (`@sa/episode-ir`). The relevant scripts live in `packages/comic-episodes/src/render/`:

- `extract-ir.mjs` — moment-format `.md` → IR JSON. The primary entry point for new compiler passes in this SOW. Already imports `arg` / `flag` from `@sa/render-cli` (R2).
- `render.mjs` — IR JSON → Remotion render → `.mp4`. Already imports `arg` / `flag` from `@sa/render-cli` (R2). (Earlier revisions of this SOW referred to it as `render-v2.mjs`; the actual filename in the post-split layout is `render.mjs`.)
- `preflight-audio.mjs` — validates audio assets referenced by the IR before render.

New passes are written against `@sa/render-cli` and follow the same `arg` / `flag` pattern.

### 5.1 Parsing pipeline

The compiler gains a `parse-speech-terms` pass that:

1. Extracts `{id:display}` bindings from speech text.
2. Replaces them with `display` in the rendered text and caption.
3. Emits a `termBindings` map on the moment AST.
4. Validates that every bound id is referenced in at least one overlay's `terms` map (warning, not error).

It also gains a `parse-latex-terms` pass that scans `latex` fields for `\term{id}{...}` macros and validates that every macro id has a matching entry in that overlay's `terms` map (and vice versa — a `terms` entry with no macro is a warning).

Both passes are pure logic — React/Remotion-free, runnable under `tsx`/Node alongside `@sa/render-cli`.

### 5.2 Speech-event synchronization

Term-binding requires word-level timing alignment between speech text and TTS audio. The compiler:

1. Sends the displayed speech text to the existing TTS pipeline (`@sa/episode-compiler`'s stage 05.6 — Rime synthesis through `synthOrCache`).
2. Receives audio + word-level timestamps from stage 05.7 (Speechmatics forced alignment, populating `event.debug.align.wordTimings`).
3. For each term binding, computes the timestamp of the bound word.
4. Emits a `term-highlight` event at that timestamp in the `termEvents` track.

Furniture events with `after: "word"` follow the same mechanism. Check 7 in `@sa/render-diagnostics` already verifies materialized-IR alignment — duration is reported `measured` when every voice event carries a non-empty `debug.align.wordTimings`, `estimate-contaminated` otherwise. Term-binding builds on this existing verification.

### 5.3 Motion Canvas compositing

Diagram primitives compile to Motion Canvas scene specs (TypeScript modules). The orchestration — generating scenes, invoking a headless renderer, caching by param hash — is render-job orchestration and extends `@sa/render-cli` (`runJobs` is the job-loop primitive; `stagePropsFile` stages per-job input). The compiler:

1. Generates a `.tsx` Motion Canvas scene per diagram instance, parameterized by primitive params.
2. Invokes Motion Canvas headless render to MP4 with transparent background — as a `@sa/render-cli` job.
3. Caches the rendered clip keyed by primitive params hash.
4. Embeds the clip as a `<Video>` layer at the layer position from `visual.layers.foreground`.

Cache invalidation is param-hash-based. House-style token changes that affect all diagrams trigger a full rebuild via `--rebuild-diagrams`. `@sa/render-cli` stays React/Remotion-free; the Motion Canvas renderer runs as a subprocess.

The Motion Canvas scene cache lives at the repo root under `.render-cache/comic-episodes/diagrams/` (mirroring the `.render-cache/` + `.episode-cache/` patterns established by the comic-package split; build artifacts do not live inside `packages/`).

### 5.4 Layer management

The compiler enforces layer ordering:

1. Ambient (drift fields, particles) — most behind
2. Furniture (room contents)
3. Characters
4. Overlays (text, notation)
5. Diagrams (composited foreground)
6. Camera frame effects (vignette, edge captions, paper-spine breadcrumb)

Notation and code overlays live on a stable layer that does not transform during camera moves like Ken Burns. Camera moves affect only ambient + furniture + characters by default; overlays compensate to stay on-screen and crisp. Configurable per-overlay via `cameraBehavior: fixed | tracking`.

### 5.5 Ken Burns and named camera primitives

The Ken Burns micro-zoom becomes a named camera move alongside `push-in`, `pull-back`, `pan-right`. Params: `target` (which on-screen element to zoom toward), `duration`, `ease` (an `@sa/motion` easing — likely `easeOutQuint` from Decision 0002 for the entry, `easeInOutCubic` for the resolve). Common usage: zoom from trio-in-lab into a floating paper on the desk, fade to void, paper unfolds into a blueprint diagram — achieved through grammar composition, not a bespoke primitive.

---

## 6. Term-binding to speech (deep-dive)

The single highest-leverage mechanism in the SOW.

### 6.1 Why it matters

Without term-binding, notation on screen and dialogue are two parallel tracks the viewer must mentally synchronize. Sponsor-grade technical content does that synchronization for the viewer — and the synchronization is the *visible signal* that the visualization and the narration are the same artifact. It is what makes paper-translation feel like an episode rather than slides-plus-voiceover.

### 6.2 Authoring example

```yaml
- id: explain-attention-01
  audio:
    kind: speech
    speaker: rod
    text: "Attention scores the {query:Q} against every {key:K}, then weighs the {value:V}."
  overlays:
    - id: attention-eq
      kind: equation
      latex: "\\text{Attention}(\\term{query}{Q}, \\term{key}{K}, \\term{value}{V}) = \\text{softmax}\\!\\left(\\frac{\\term{query}{Q}\\term{key}{K}^T}{\\sqrt{d_k}}\\right)\\term{value}{V}"
      terms:
        query: { color: insight }
        key:   { color: insight }
        value: { color: insight }
      position: mid-right
      size: lg
      reveal: at-mention
```

When this moment plays: the equation appears with `Q`, `K`, `V` glyphs rendered dimmed (per `LAYER_OPACITY.equationInactive` = 0.4 from Decision 0002 by default — opacity at the layer, color via `NOTATION_COLORS.equationDim`). As Rod speaks "query", every `\term{query}{...}` node brightens to Atomic Orange (via `NOTATION_COLORS.equationHighlight` = `primary`). As he speaks "key", `K` brightens; "value", `V`. After `TIMINGS_MS.termRestDelay` (80 ms, per the named-timings table — the spec figure was 800 ms in early drafts; Decision 0002 pinned the floor between repeated term highlights at 80 ms), each term eases back to its rest color. Note `query` appears twice in the LaTeX — the `\term` macro makes both occurrences addressable and both brighten together, which a string-match approach could not do.

### 6.3 Reveal modes for `equation`

- **`all-at-once`** — equation fully rendered, term-highlights fire on mention.
- **`left-to-right`** — equation types in left to right, then term-highlights fire on mention.
- **`term-by-term`** — equation builds piece by piece as each term is mentioned (most dramatic, used sparingly).
- **`at-mention`** — equation appears fully when its first bound term is mentioned, then term-highlights continue.

### 6.4 Failure modes to handle

- **Term mentioned in speech but not in any overlay.** Compiler warning. Highlight event still emitted, no consumer.
- **Term in overlay but never mentioned in speech.** Term renders at default styling; no highlight events. No warning (a notation glossary lists terms without speaking them).
- **`\term` macro id with no `terms` map entry, or vice versa.** Compiler warning from `parse-latex-terms` (§5.1).
- **TTS word-alignment unavailable or inaccurate.** Fall back to estimated word timing (character-count-and-WPM heuristic), with a `--accurate-alignment` flag requiring the alignment provider. Production renders require accurate alignment; `@sa/render-diagnostics` check 7 enforces this for end-to-end fidelity.

### 6.5 The `\term` macro contract

Bound terms in any `latex` field use the authored macro `\term{id}{glyphs}`. The macro is defined in `packages/render-remotion/src/viz/notation/katexOptions.ts` and expands during KaTeX's parse phase to:

```latex
\term{loss}{L}   →   \htmlClass{sa-term sa-term-loss}{L}
```

…which KaTeX renders to:

```html
<span class="sa-term sa-term-loss">L</span>
```

`sa-term` is the universal hook (every term span in the document — `querySelectorAll('.sa-term')`). `sa-term-<id>` is the per-term hook (one term, queryable specifically). Repeated occurrences of the same term — `\term{query}{Q}` appearing twice in the attention equation — produce two spans with the same per-term class; both light up together via a single `querySelectorAll('.sa-term-query')` call. This is the load-bearing reason for using a macro rather than post-hoc string-matching against the `terms` map: see Decision 0001 §2.1.

The `parse-latex-terms` compiler pass (§5.1) validates that every `\term` macro id has a matching `terms` map entry and vice versa, before the primitive ever mounts.

---

## 6A. The term-state interface vs. its drivers

This section closes the most important architectural gap in Revisions 1–2: the `equation` primitive is shared (`@sa/render-remotion/viz/notation`), but the speech-synchronized term-binding is `comic-episodes`-specific. The two are reconciled by a declarative interface.

### 6A.1 The interface

The shared `equation` primitive (and `theorem-box`, `notation-glossary`, any notation primitive with addressable terms) exposes term emphasis through declarative props, never through an embedded clock:

- **`termStates: Record<termId, "dim" | "rest" | "highlight">`** — the current visual state of every term. The primitive renders exactly what this map says, for the current frame. It does not know *why* a term is highlighted.
- **`termTimeline?: TermTimelineEntry[]`** — an optional, self-contained schedule (`{ termId, state, atMs }[]`) for consumers that have no external event stream. When provided, the primitive resolves `termStates` from this timeline against the current frame itself.

A consumer supplies either `termStates` (driven externally, per-frame) or `termTimeline` (self-contained). The primitive's term-state-to-color mapping, the rest-delay easing, and the `reveal` modes are all internal to the primitive and identical for every consumer.

### 6A.2 The two drivers

- **`comic-episodes` — the speech driver.** The compiler's `termEvents` IR track (§3.3) carries `term-highlight` events at TTS word timestamps (via stage 05.7's `wordTimings`). A thin adapter in `comic-episodes` (alongside the other IR-driven dispatchers) reads the active `termEvents` for the current frame and produces the `termStates` map, passing it to the shared primitive. The episode is speech-synced because the IR track is.
- **`hud-sm-shorts` — the scene-timing driver.** Hud has no IR, no TTS, no per-word audio timeline. A hud post that displays an equation supplies a `termTimeline` instead — terms light up on a fixed schedule as the post plays, driven by the same `useSceneFrame`/`useStagger` clock hud already uses for every other element. No speech, no `termEvents`, no `comic-episodes` dependency.

Same primitive, same house style, same `\term` addressability, same reveal modes — two drivers. This is the SOW's governing principle applied to notation: unity at the primitive, distinction at the driver.

### 6A.3 What this means for implementation order

The shared `equation` primitive (Phase D, `viz/notation`) is built driver-agnostic — it is finished and testable with `termTimeline` alone, before the `comic-episodes` `termEvents` adapter exists. The `hud-sm-shorts` integration path is therefore not extra work bolted on at the end; it is the first way the primitive is exercised, because `termTimeline` is simpler than the IR adapter. Build and test the primitive against `termTimeline` (in the viz harness, §8.4), then build the `comic-episodes` `termEvents` → `termStates` adapter, then wire the speech driver. This ordering also satisfies §9.3's render-identical bar naturally — the hud path is proven before the episode path attempts to alter anything in `comic-episodes`.

---

## 7. The `PaperToEpisode` manager agent

### 7.1 Architecture

`PaperToEpisode` is a manager agent in the Sovereign Agent Architecture — discretion over which limbs to invoke and in what order. Not a single LLM call; a sequenced pipeline with intermediate artifacts Rod can inspect and modify. Each limb is a CLI tool parsing arguments with `@sa/render-cli`'s `arg()`/`flag()`.

```
Commander's Intent (Rod)
        │
        ▼
PaperToEpisode (manager)
        │
        ├─► QuackPaperFetch     (limb: pull arXiv source)
        ├─► LatexParser         (limb: parse LaTeX to AST)
        ├─► PaperStructurizer   (limb: identify sections, contributions, key results)
        ├─► NarrativeMapper     (limb: paper-flow → episode-flow)
        ├─► DialogueGenerator   (limb: episode-flow → three-character dialogue)
        ├─► EquationExtractor   (limb: identify equations + term-binding candidates + insert \term macros)
        ├─► FigureTranslator    (limb: paper figures → diagram primitives or sticker treatments)
        ├─► MomentComposer      (limb: assemble moment-format YAML)
        └─► EpisodeValidator    (limb: lint + render-check)
                │
                ▼
        Draft episode YAML  →  Rod edits  →  Ships
```

Each limb has a single deterministic job. The manager has discretion over re-invocation when intermediate artifacts fail validation.

### 7.2 The narrative transformation phase

The most intellectually load-bearing step. Mechanical translation produces faithful-but-boring episodes.

**Input:** paper structure (abstract → intro → related work → method → experiments → discussion) plus Rod's Commander's Intent (which contribution to emphasize, target audience level, episode length target).

**Output:** episode skeleton in the Mator-Rod-Quackster narrative shape:

1. **Hook** — Mator brings naive confusion from the paper's motivating problem.
2. **Pivot** — Rod takes the problem seriously, proposes the paper's framing.
3. **Build** — Rod walks the contribution. Mator interrupts with implementation questions. Equations, diagrams, code, tables enter here. The visually-dense section.
4. **Edge** — Quackster delivers the deadpan disruption. Rod=theory, Mator=implementation, Quackster=edge case.
5. **Payoff** — Rod restates the contribution memorably. The `pull-quote-card` primitive lands.
6. **Resolution** — return to Mator, now seeing the original problem differently.

**Cut aggressively.** ~30 pages → ~5 minutes. The Commander's Intent prompt instructs: cut related work entirely, cut all but the single most striking result, compress proofs to their key step, expand the one insight that justifies the paper.

**Preserve faithfulness on notation.** Equations appear with original notation. `EquationExtractor` inserts the `\term` macros (§6.5); term-binding ensures notation is mentioned in dialogue at the right moments.

### 7.3 Limb specifications (sketch)

- **`QuackPaperFetch`** — arXiv ID → `.tar.gz` source. Exists in QuackVerse or trivial to add.
- **`LatexParser`** — `.tex` → structured AST. Use an existing library (`unified-latex` or `latex2json`); do not write from scratch.
- **`PaperStructurizer`** — AST → outline with section roles, equation list, theorem/lemma list, figure list, key-result identification. Mostly LLM over the parsed AST.
- **`NarrativeMapper`** — outline + Commander's Intent → six-beat skeleton. Pure LLM, structured prompt.
- **`DialogueGenerator`** — skeleton → three-character dialogue. Pure LLM with per-character voice prompts (version-controlled prompt assets).
- **`EquationExtractor`** — identifies equations to include, proposes term-binding candidates, inserts `\term{id}{glyphs}` macros into the LaTeX, suggests reveal modes. Mostly LLM with rule-based fallbacks.
- **`FigureTranslator`** — per figure: redraw as a diagram primitive (preferred), use sticker treatment (fallback), or omit.
- **`MomentComposer`** — assembles moment-format YAML from prior artifacts. Largely mechanical.
- **`EpisodeValidator`** — runs the episode linter, attempts a render, surfaces failures to the manager. Use `@sa/render-cli`'s `levenshtein`/`closestMatch` for "unknown primitive `equaton` — did you mean `equation`?" suggestions (the same suggestion mechanism the episode-compiler already uses for E207, E209, etc.).

### 7.4 Commander's Intent prompt structure

```
arxiv: 2502.18600
emphasize: the QA-based eval framework
audience: AI engineers, not academics
length: 5min target
tone: paper-walkthrough with two production-engineering edge cases from Quackster
constraints: include the main results table, skip related work, compress §2 setup
```

The agent runs the pipeline, produces a draft, returns a `RunID` and an artifact path in the `.quack/` store. Rod opens the YAML, edits the dialogue, ships.

---

## 8. House-style spec (Phase A deliverable)

The token surface is shipped via Decision 0002. This section documents the surface that exists today; later phases consume it.

**Reconciliation note:** the `viz` primitives already import `colors`/`fonts` from `packages/render-remotion/src/tokens` (the barrel re-exports them from `@sa/brand`). Phase A extended that module — no parallel token source. Named motion timings are thin wrappers over `@sa/motion` easings; `easeOutQuint` (added by Decision 0002) is the curve that pairs with `TIMINGS_MS.entryConfident`. The Cleanup R1 work guarantees the rest of the `@sa/motion` surface is the sole canonical source of those easings.

### 8.1 Token surface (shipped)

**Typography:** primary face for dialogue/captions (Space Grotesk per prior proposal), secondary face for code/notation (mono), tertiary face for headers/quote-pulls. Sizes xs/sm/md/lg/xl. Line-height, letter-spacing. Re-exported from `@sa/brand/fonts` via the tokens barrel.

**Colour tokens (`NOTATION_COLORS`).** Eight semantic aliases, each pointing at a `@sa/brand/designTokens` value (Decision 0002 §"Notation colour mapping"):

| Notation token         | Brand value         | Why                                       |
|------------------------|---------------------|-------------------------------------------|
| `equationRest`         | `foreground`        | Default text colour for an equation.      |
| `equationDim`          | `foregroundMuted`   | De-emphasised term while sibling glows.   |
| `equationHighlight`    | `primary`           | The term currently under attention.       |
| `theoremBorder`        | `secondary`         | Structural, not attention-grabbing.       |
| `definitionFill`       | `card`              | Recessed surface (cream).                 |
| `algorithmLineCurrent` | `accent`            | Brass highlight without overusing orange. |
| `terminalCursor`       | `primary`           | The active animating element.             |
| `dashboardAlert`       | `terracotta`        | Warmer alert tone than destructive red.   |

Recolouring rules: brand-level changes go in `@sa/brand/tokens.ts`; semantic-mapping changes go in `tokens/colors.ts` here. The two are deliberately separate so brand sweeps don't accidentally change semantics, and semantic refinements don't accidentally drift from brand.

**Motion timings (`TIMINGS_MS`).** Named easings in milliseconds, with `msToFrames(ms, fps)` for callers:

| Name              | Duration | Pairs with curve | Intent                                       |
|-------------------|----------|------------------|----------------------------------------------|
| `entryConfident`  | 200 ms   | `easeOutQuint`   | Primitive arrives, asserts presence.         |
| `dwell`           | 400 ms   | (no curve)       | Hold at full presence.                       |
| `exitSoft`        | 150 ms   | `easeInOutCubic` | Soft departure before next primitive lands.  |
| `termRestDelay`   | 80 ms    | (no curve)       | Floor between repeated term highlights.      |

**Layer opacity (`LAYER_OPACITY`).** Used by §5.4 layer management and by the `equation` primitive's term dim/active behaviour:

| State              | Opacity | Used when                                          |
|--------------------|---------|----------------------------------------------------|
| `background`       | 1.0     | Static layer under everything.                     |
| `equationInactive` | 0.4     | Sibling equation while another is the focus.       |
| `equationActive`   | 1.0     | The equation currently being read.                 |
| `annotation`       | 0.9     | Arrows / callouts overlaid on an equation.         |

**Box styles (`BOX_STYLE`).** Numeric stroke widths and radii for theorem / definition / algorithm boxes; colour references are by NAME against `NOTATION_COLORS` (e.g. `borderColorFromNotation: "theoremBorder"`), never by literal. This is what lets a re-skin happen without touching the box primitives. `definition-card` (§4.1) is the lightweight, transient sliding card; `definition-box` (§4.3) is the formal, persistent, arXiv-styled boxed definition. Different box styles, different lifetimes, both deliberately exist.

### 8.2 Acceptance for Phase A

The spec is acceptable when a third party can read it and consistently style a new primitive from scratch without consulting Rod. **Status: shipped via Decision 0002.** The one refactored primitive (§9.1) — the `frameCaption` refactor in `comic-episodes`'s `CaptionsDispatcher.tsx` — renders identically before and after when switching to token consumption. **Status: open (the one substantive remaining Phase A work item).**

### 8.3 The `--discovery` doc format (shipped via Decision 0003)

Every primitive ships a sibling `<primitive>.discovery.md` file colocated with its source. Each doc has four fixed `H2` sections in order:

1. **`## What it is`** — one paragraph of behavioural description.
2. **`## When to use`** — usage guidance and explicit anti-patterns.
3. **`## Params`** — a table of props with type, default, and description.
4. **`## Composes with`** — composition guidance, host requirements, conflicts.

Adding sub-sections between them is fine; the audit checks only that the four required H2s appear.

A `discovery.manifest.json` file in `viz/` (and, when populated, `viz/notation/`) is the authoritative list of primitives that must have a discovery doc and at least one harness case. Adding a primitive is a three-step action: add to the manifest, drop in a `.discovery.md`, register at least one harness case.

The `viz-discovery` CLI (`packages/render-cli/src/bin/viz-discovery.mjs`) provides `--list` (human inspection) and `--audit` (CI gate, fails on any missing doc, missing section, zero harness cases, or orphan doc). Wired into the verify gate via `make viz-discovery-audit`.

### 8.4 Test deliverables — corpus and harness

Two **owned deliverables with deliberately different homes**:

**(a) Fixture protocols — under `content/episodes/`.** Regression fixtures for the moment-format grammar live where every other moment-format protocol lives: `content/episodes/`. Each fixture is a regular moment-format `.md` file with the `fixture-` filename prefix (e.g. `content/episodes/fixture-captions-coverage.md`). Its frontmatter `id` falls in the reserved `900`–`999` range so fixtures are visually distinct from production episodes in any sorted listing.

Content-collections excludes `fixture-*.md` from production builds (filename glob or `fixture: true` frontmatter flag; pinned in the §10.4 work). A fixture protocol never ships to the marketing site but is fully real input to the compiler and renderer — driven through the standard `extract-ir.mjs` + `render.mjs` pipeline via `@sa/render-diagnostics`'s render-driver.

Fixtures' job is to exercise the **grammar and the compiler**: the new moment fields (§3.1), term-binding syntax (§3.2), the IR tracks (§3.3), `furnitureEvents`, the `parse-speech-terms` / `parse-latex-terms` passes (§5.1), and the `comic-episodes` speech driver (§6A.2). Each grammar feature and each `comic-episodes`-homed primitive (furniture §4.2, diagrams §4.4, `paper-spine`) gets at least one fixture; major features get a minimal fixture plus one full-surface fixture. See §11.3 for the naming and exclusion conventions.

Fixture renders are captured into `$SA_MEDIA_ROOT/render-diagnostics/` by `@sa/render-diagnostics`. Phase A pins the `make fixture-capture episode=<stem>` and `make fixture-diff baseline=… checkpoint=…` Makefile entries for this workflow. No committed baseline artifact lives in the repo — the §10.4 refactor (the only Phase A fixture-using deliverable) needs only PR-internal before-vs-after comparison. A standing committed-baseline mechanism is deferred to a separate slice if/when subsequent fixtures actually need one.

**(b) The viz primitive harness — `packages/render-remotion/src/viz/__harness__/` (shipped via Decision 0003).** A product-neutral harness that renders a shared `viz` / `viz/notation` primitive directly from a props object — storybook-style — with no moment-format and no product context. Its job is to exercise the **shared primitives themselves**, including both §6A drivers: a harness case can pass an `equation` a `termTimeline` (the hud-style driver) or a pre-computed `termStates` map (the comic-episode-style driver) and assert the render. Every shared primitive (the four extended §4.1 primitives, the six new §4.1 primitives, and all §4.3 notation primitives) gets at least two harness cases — one minimal, one full-surface — plus, for notation primitives, one case per §6A driver.

The harness lives inside `render-remotion` because it is package-internal test scaffolding consuming the package's own component API — the right kind of thing for a package to own. A `make render-harness` target renders every harness case to a still grid. `viz-discovery --audit` enforces a `.discovery.md` plus ≥1 harness case for every manifest-listed primitive.

**Why the homes differ.** Protocols are content; they belong with content. Storybook-style harness cases are package-internal API tests; they belong with their package. The two test deliverables therefore live in different roots of the repo, and that asymmetry is correct, not a smell. An earlier scaffold inside Decision 0003 placed the corpus at `packages/comic-episodes/test-corpus/`; that was corrected before any fixtures were authored (see §10.10).

The §9.3 render-identical bar is verified separately — by re-rendering actual pre-existing `comic-slides` protocol compositions, `comic-episodes` episode compositions, and `hud-sm-shorts` post compositions, using `@sa/render-diagnostics`. That bar covers compositions that existed before this SOW; fixtures cover new grammar features and the regression of subsequent refactors.

---

## 9. Acceptance criteria

### 9.1 Per-phase

- **Phase A — mostly shipped; one substantive item open.**
  - **Shipped via Decisions 0001/0002/0003 and Cleanup R1/R2/R4/R5:** token additions in `render-remotion/src/tokens` (colors, timings, layers, boxes); `easeOutQuint` added to `@sa/motion`; the rest of the easing surface actually-moved to `@sa/motion` (R1); `@sa/comic-episodes` render scripts actually-using `@sa/render-cli` (R2); the standing typecheck-level `@sa/comic-primitives` ↔ `viz` verify-gate (R4); the comic-primitives source-header rewrites (R5); the `--discovery` format pinned and the `viz-discovery` CLI working; the viz harness with seed content for the four existing `viz` primitives; the `viz/notation` subpath stubbed with `KATEX_OPTIONS` and the `\term` macro; `package.json` `exports` updated; webpack font rules in both `comic-episodes` and `hud-sm-shorts`; KaTeX dependency pinned; smoke tests under `verify.sh`; the dead `packages/animated-comic/**` eslint globs redirected to their post-split successors. See §0.6 table for the per-item checklist.
  - **Open:** the **`frameCaption` refactor in `@sa/comic-episodes`** (`CaptionsDispatcher.tsx`) routes its imports through the `render-remotion/src/tokens` barrel rather than reaching across to `@sa/brand` directly. Verified via a fixture protocol under `content/episodes/` exercising all three caption fields (`frameCaption`, `locationCaption`, `overlayText`), with before-and-after frame hashes captured by `@sa/render-diagnostics`. Because `CaptionsDispatcher.tsx` is `comic-episodes`-only (not shared `viz`), the render-identical bar applies only to `comic-episodes` for this refactor; the cross-product version of the bar applies as soon as a *shared* `viz` primitive is refactored.

  **§10.9 deliverables, per Decision 0001 §8 (seven items) — all shipped:**

  1. ✅ Decision 0001 (r2) filed and approved.
  2. ✅ `katex@^0.17.0` in `@sa/render-remotion`'s `dependencies`.
  3. ✅ `viz/notation/` stubbed with `index.ts`, `katexOptions.ts`, `README.md`.
  4. ✅ `render-remotion/package.json` `exports` map updated.
  5. ✅ `comic-episodes/remotion.config.ts` third `Config.overrideWebpackConfig` block added.
  6. ✅ `hud-sm-shorts/remotion.config.ts` parallel rule added.
  7. ✅ Phase A `verify.sh` smoke-tests resolve `KATEX_OPTIONS` and render `\\term{x}{x}` to an HTML string containing `sa-term-x`.

- **Phase B:** ten text/overlay primitives available in `@sa/render-remotion/viz` (four extended, six new); each has a `.discovery.md` and ≥2 harness cases (the four existing ones already do; the six new ones add their own); episode 001 re-rendered with ≥3 new primitives integrated; visual diff reviewed and approved; every pre-existing `hud-sm-shorts`, `comic-slides`, and `comic-episodes` composition still renders identically (§9.3) — the four extended primitives' new params optional with behaviour-preserving defaults. The R6 additive-prop pattern (§0.5.3, §11) is the implementation template.

- **Phase C:** six furniture primitives implemented in `comic-episodes`; `lab-default` preset renders with whiteboard + terminal + plant + dashboard populated; authored `furnitureEvents` fire correctly synchronized to speech in test fixtures (per §8.4(a)); fixture protocols added.

- **Phase D:** notation primitives implemented behind `@sa/render-remotion/viz/notation` (except `paper-spine` in `comic-episodes`); the `equation` primitive built driver-agnostic and verified against `termTimeline` first in the viz harness (§6A.3, §8.4); the `comic-episodes` `termEvents` → `termStates` adapter built and the speech driver wired; term-binding compiler passes (`parse-speech-terms`, `parse-latex-terms`) pass 100% of fixture binding cases and run React/Remotion-free under `tsx`; equation with three bound terms renders correctly with all four reveal modes under both drivers; word-alignment via stage 05.7 (Speechmatics) integrated and exercised; the LaTeX engine and its font assets are confined to the `viz/notation` subpath (verified by `@sa/render-diagnostics`'s bundle-isolation check; see §9.3); harness cases and fixtures added.

  The `equation` primitive implementation follows Decision 0001 §3.2 — `useMemo(katex.renderToString)` for the once-per-`latex` HTML, `useLayoutEffect` with `querySelectorAll('[class*="sa-term-"]')` and direct `el.style` assignment for per-frame styling. No per-frame KaTeX re-renders. No React state churn on the term spans. The `TIMINGS_MS.termRestDelay` (80 ms — Decision 0002) is read from the house-style tokens module, not hard-coded in the primitive.

  Bundle-weight isolation is verified per Decision 0001 §6 and lives in `@sa/render-diagnostics` as a permanent versioned verify-gate, not a one-shot grep. The diagnostics CLI builds both `comic-episodes` and `hud-sm-shorts` in their pre-notation state (a known commit before any notation primitive is mounted), asserts the strings `katex` and KaTeX's signature class names (`mord`, `mrel`) do not appear in the resulting bundles, and fails the build otherwise. The positive-side property (that bundles consuming `viz/notation` do pick up KaTeX correctly) is covered implicitly by the harness and fixtures rendering notation correctly.

- **Phase E:** Motion Canvas compositing pipeline operational as a `@sa/render-cli` job type; six diagram primitives implemented; cache invalidation works; `--rebuild-diagrams` triggers a full rebuild; one full diagram-rich episode produced end-to-end; the diagram-cache lives under the repo-root `.render-cache/comic-episodes/diagrams/` (not inside `packages/`); fixtures added.

- **Phase F:** `PaperToEpisode` pipeline operational; `EquationExtractor` correctly inserts `\term` macros; produces a shippable draft for each of five test papers (list fixed at the start of Phase F); narrative transformation evaluated against Rod's manual edits to measure agent-vs-human delta.

### 9.2 End-to-end acceptance

Complete when: Rod gives `PaperToEpisode` an arXiv ID and Commander's Intent prompt, receives a draft episode YAML, makes ~30 minutes of dialogue edits, and ships a 5-minute episode visually polished enough to show an Anthropic developer-relations contact without apology.

### 9.3 Cross-cutting acceptance

Inherited from the Shared Package Extraction SOW, the Comic Package Split SOW, and the Cross-Package Sharing — Cleanup and Catch-Up SOW; all three bars are binding throughout. The render-identical bar covers **three** pre-existing render surfaces:

- **Render-identical for `@sa/comic-slides` (Pipeline A).** No change in this SOW may alter the output of pre-existing slide-format protocol renders. Episode 001 in three aspect ratios (1x1, 9x16, 4x5) is the canonical reference; `@sa/render-diagnostics` captures and diffs against the Phase 0 baseline. Any `viz` primitive change that touches code consumed by `comic-slides` is verified with a Pipeline A render-and-diff.
- **Render-identical for `@sa/comic-episodes` (Pipeline B).** Same bar applied to pre-existing moment-format episodes. New fields, new tracks, and new primitives are **additive only** — existing episode .md files must compile to the same IR and render the same .mp4 bytes (within tolerance) as before this SOW.
- **Render-identical for `hud-sm-shorts`.** No change to any pre-existing `hud-sm-shorts` composition. Verified by re-rendering the actual hud compositions, not a fragment pretending to be a hud post.
- The bar across all three is byte-identical where achievable; visually-identical with a justified, reviewed diff is the fallback for legitimate float-precision or font-hinting changes from token refactoring. (Note: hud or comic gaining new equation/notation displays is new capability, not a regression — the render-identical bar covers compositions that existed before this SOW.)
- **tsx-safety preserved.** `@sa/motion`, `@sa/render-cli`, the comic-* packages's non-Remotion code (compiler scripts, dispatchers as pure logic where applicable), and the new compiler passes built on them stay free of React/Remotion in their import graph and importable under `tsx`. A smoke test in the delivery's `verify.sh` asserts this. The standing R4 typecheck-gate (§0.5.3) also covers the `@sa/comic-primitives` ↔ `@sa/render-remotion/viz` boundary.
- **`viz` stays SVG-asset-free.** No new `viz` or `viz/notation` primitive imports a `.svg` asset file. (KaTeX's `woff2` fonts are a distinct, explicitly-accepted asset class scoped to `viz/notation`.)
- **Bundle-weight isolation.** A bundle that imports only from `@sa/render-remotion/viz` must not pull the LaTeX engine. Implementation per Decision 0001 §6: a CLI check in `@sa/render-diagnostics` builds both `comic-episodes` and `hud-sm-shorts` in their pre-notation state and grep-asserts the negative-side property against the resulting bundles. Wired into the Phase D verify gate and the standing pre-push diagnostic suite — not a one-shot Phase-D-closure check.
- **`make hygiene-check` passes.** The Comic Package Split established `packages/*/.render-cache/` as a forbidden pattern; the Motion Canvas diagram cache (§5.3) must live at the repo root, not under any package. This is part of the standing pre-push hook gate.
- **No content artifacts inside `packages/`.** Per §10.10's correction: fixture protocols live in `content/episodes/`, never inside any `packages/*/test-corpus/`-style directory. `make hygiene-check` should grow a rule enforcing this if a future contributor reaches for it again.

---

## 10. Open questions and decisions needed from Rod

### 10.1 TTS word-alignment provider

The audio pipeline's TTS + alignment providers (Rime for synthesis at stage 05.6, Speechmatics for forced alignment at stage 05.7) already expose word-level timestamps; `@sa/render-diagnostics` check 7 already verifies them. Term-binding builds on this existing surface. **No open decision; the SOW assumed an open question that the platform has since closed.**

### 10.2 Motion Canvas vs. TS-native-on-Remotion for diagrams

The SOW commits to Motion Canvas for diagram primitives because not-building is faster. **Decision needed:** confirm comfort with the compositing seam (Motion Canvas renders MP4 → embedded as `<Video>`, orchestrated as a `@sa/render-cli` job). The alternative is rebuilding in Remotion-native TS — slower, seamless. The argument for Motion Canvas is purely build-velocity.

### 10.3 Brand tokens beyond the existing palette — RESOLVED in Decision 0002

The `NOTATION_COLORS` aliases in `render-remotion/src/tokens/colors.ts` resolve through `@sa/brand/designTokens`. The mapping is documented in §8.1. **No further input needed.**

### 10.4 Sticker treatment for paper screenshots

Sponsor-grade content increasingly avoids screenshots in favor of redrawn diagrams. Sticker treatment is preserved as a fallback for figures that cannot be redrawn. **Decision needed:** is Rod comfortable with sticker treatments appearing in some episodes, or a hard rule "no screenshots — redraw or omit"? The pipeline supports both; the question is policy.

### 10.5 Named easings — RESOLVED in Decision 0002

`easeOutQuint` shipped in `@sa/motion`; pairs with `TIMINGS_MS.entryConfident` per §8.1. Cleanup R1 made `@sa/motion` the truly canonical source for the rest of the easing surface. **No further input needed.**

### 10.6 Cadence assumption

This SOW assumes **~14.5–15.5 weeks** of focused execution. Decisions 0001/0002/0003 plus the Cleanup SOW (R1–R6) have already absorbed approximately the first 5–6 days; the remaining Phase A work (the `frameCaption` refactor + first fixture + the two Rod decisions in this list + the lint follow-up) is a few days more. **Decision needed:** is the remaining ~14 weeks of focused execution compatible with Why Your Agents Fail Office Hours running weekly and the Sovereign Agent Architectures v1 timeline? If not, which phases compress? Phase E compresses most easily (four diagram primitives instead of six). Phase F is hardest to compress — the narrative transformation layer is where most of the value lives. **This question is unanswered as of Revision 8 and should be resolved before Phase D starts.**

### 10.7 Primitive placement — resolved for text/overlay and notation, open for furniture/diagrams

**Resolved:** text/overlay primitives (§4.1) are shared, in `@sa/render-remotion/viz`. Notation primitives (§4.3) are shared, behind the new `@sa/render-remotion/viz/notation` subpath. `paper-spine` is the one notation-catalog exception (narrative-walkthrough-specific, `comic-episodes`).

**Still open:** furniture (§4.2) and diagram (§4.4) primitives are placed in `comic-episodes`. **Decision needed:** confirm, or, if Rod foresees a near-term hud need for them, decide to build SVG-asset-free in `viz` from the start. Furniture is very likely correctly placed (a hud short has no persistent lab room, and a Pipeline A protocol is dialogue-only). Diagrams are the more plausible future promotion — flag for revisit if hud's paper coverage deepens.

### 10.8 Deferred items from the extraction SOW

Small items the original extraction SOW left open. Status as of Revision 8:

- 🟡 `eslint.config.mjs` — partially updated. `TerminalCard` / `CodeSnippet` aliases acknowledged (Decision 0003-adjacent). Dead post-split globs corrected by the R5 cleanup work (three `packages/animated-comic/**` patterns redirected to `packages/comic-primitives/src/**`, `packages/comic-episodes/src/render/**`, `packages/comic-slides/src/render/**`). **Still pending:** STRICT `parserOptions.project` entries for `@sa/motion` and `@sa/render-cli`'s tsconfigs, plus a Node-globals block for `@sa/render-cli`'s `.mjs` files. A ~5-file slice, no external context needed; can land alongside the `frameCaption` refactor.
- `hud-sm-shorts/tsconfig.json` — pre-existing `rootDir` editor warning. CLI typecheck green; editor-only. **Open, low priority.**
- `TerminalCard` / `CodeSnippet` consolidation — Phase B §4.1 folds this in (make `code-snippet` canonical, keep `TerminalCard` as a back-compat alias). **Tracked, lands with Phase B.**

### 10.9 LaTeX rendering engine — RESOLVED in Decision 0001 (r2)

KaTeX 0.17.0, scoped to `viz/notation`, `\term` macro for term-addressability. Decision 0001 is normative for implementation; §6.5 and §8.1 summarise. **No further input needed from Rod; the work is shipped.**

### 10.10 The Decision 0003 corpus-location correction

Decision 0003 (§8.4 scaffolding) initially placed the moment-format test corpus at `packages/comic-episodes/test-corpus/`. That location was wrong by the repo's own conventions: protocols are content (they live in `content/`), generated IR is cache (it lives in `.episode-cache/`), and packages contain code plus package-internal test scaffolding (the viz harness counts — it tests a package's own components against the package's own API). A content-shaped test directory inside a package mixes the conventions and creates a duplication pressure (canonical source in the package, installed copy in `content/episodes/`) that is its own anti-pattern.

The corrected shape lives in §8.4(a) and the conventions in §11.3: fixture protocols are regular `content/episodes/fixture-*.md` files, content-collections filters them out of production builds, and `@sa/render-diagnostics` captures their renders into `$SA_MEDIA_ROOT/render-diagnostics/`. No repo location holds a long-lived corpus baseline yet; that question is deferred to a separate slice (subsequent fixtures may want it; Phase A's `frameCaption` refactor doesn't).

This correction is non-blocking — the `test-corpus/` directory created by Decision 0003 was empty (a README scaffold only). Decision 0003 stands; its §8.4 corpus placement is amended by this section. `make hygiene-check` should grow a rule that fails on any `packages/*/test-corpus/`-shaped directory if a future contributor reaches for that pattern again.

---

## 11. Out-of-band notes for the implementing Claude

- This is post-v1. Do not start until v1 (the 6-week pipeline, episode 001 reproduction) is shipped and stable.
- **Three Decisions and three prior SOWs are hard prerequisites.** All are complete:
  - **Shared Package Extraction** — `@sa/motion`, `@sa/render-cli`, `@sa/render-remotion/viz`. Landed on `feat/52-shared-package`.
  - **Comic Package Split** — `@sa/comic-ids`, `@sa/comic-primitives`, `@sa/comic-slides`, `@sa/comic-episodes`. Landed on `feat/52-shared-package`.
  - **Cross-Package Sharing — Cleanup and Catch-Up (R1–R6)** — easings actually-moved to `@sa/motion` (R1), `@sa/comic-episodes` actually-adopted `@sa/render-cli` (R2), comic-primitives source headers rewritten (R5 — plus the dead `packages/animated-comic/**` eslint globs redirected to their post-split successors), `@sa/comic-primitives` ↔ `@sa/render-remotion/viz` importability verified at typecheck (R4 — now a standing verify-gate), decoration primitives parameterised in `@sa/brand` (R6 — see additive-prop bullet below). Landed on `feat/54-arxiv`. The Revisions-5-through-7 statements about easings and `@sa/render-cli` adoption being already-done were aspirational; R1/R2 are what made them real. The R4 verify-gate is the standing typecheck-level proof that the `viz` → `comic-primitives` import boundary works; build on it, don't reinvent it.
  - **Decision 0001** — KaTeX 0.17.0 in `viz/notation`. Normative for all viz/notation implementation work; Phase D cannot start with a different LaTeX engine.
  - **Decision 0002** — house-style tokens (`NOTATION_COLORS`, `TIMINGS_MS`, `LAYER_OPACITY`, `BOX_STYLE`) in `render-remotion/src/tokens` + `easeOutQuint` in `@sa/motion`. Normative for all primitive styling and entry/exit motion.
  - **Decision 0003** — `.discovery.md` format, `discovery.manifest.json`, viz harness, `viz-discovery` CLI. Normative for the discoverability + audit gate of every primitive.
  - Build on them; do not recreate them; do not re-litigate the comic-episodes ↔ comic-slides boundary.
- **Mental model: `packages/animated-comic` no longer exists.** If you read older docs or internal comments that say "animated-comic," they refer to work that now lives in `@sa/comic-episodes` or `@sa/comic-slides`. The Makefile target names retain their historical `animated-comic-` prefix for compatibility with `@sa/render-diagnostics`.
- **The `comic-episodes` render scripts are `extract-ir.mjs` and `render.mjs`.** Not `render-v2.mjs` (earlier revisions had this name from an older layout). Both files import `arg` / `flag` from `@sa/render-cli` (R2); new compiler passes should follow the same pattern.
- **Phase A is mostly shipped.** Do not begin Phase B before the §10.4 frameCaption refactor + first fixture, §10.6 cadence, §10.7 placement, and §10.8 lint follow-up are all closed. The §0.6 table is the live status surface.
- The pedagogical mandate is a checkable artifact: every primitive ships a `.discovery.md` (§8.3) and `viz-discovery --audit` enforces it against the §8.4 test coverage.
- The headless company doctrine applies. `PaperToEpisode` is a manager agent invoking limbs; not a single LLM call. Each limb is independently testable, single-purpose, parses CLI args via `@sa/render-cli`.
- Atomic Orange (`#E8621A`, the brand `primary`, `NOTATION_COLORS.equationHighlight`) is reserved for the insight treatment. Do not use it elsewhere.
- **The grammar must be backward-compatible across THREE pre-existing render surfaces.** Existing `comic-episodes` episodes, all pre-existing `comic-slides` protocol compositions, and all pre-existing `hud-sm-shorts` compositions must render unchanged. Verify with `@sa/render-diagnostics`'s capture-and-diff harness.
- **Cleanup R6's additive-prop pattern is the template for Phase B's "extend four" work.** R6 extended the shared `@sa/brand` decoration primitives (`Starburst`, `AtomicOrbital`, `NoiseOverlay`) the same shape Phase B will extend the four pre-existing `viz` primitives (`BulletReveal`, `ValueCounter`, `QuotePull`, `CodeSnippet`): every new prop is optional with a default that reproduces the previous look, and the corresponding `Static*` adapters in `packages/render-remotion/src/adapters.tsx` use `Omit<BrandProps, "animate">` (or the analogous `Omit<VizProps, "animate">` for `viz` consumers) so new shared-primitive props propagate to Remotion consumers without an adapter edit. Mirror that shape. The §9.3 render-identical bar holds by construction when you do. (R6 is in `@sa/brand`, not `viz` — the pattern is what transfers, not the primitives themselves.)
- **Notation primitives are shared, behind their own subpath.** They live at `@sa/render-remotion/viz/notation`, are SVG-asset-free, expose the §6A two-driver `termStates` interface, and confine the LaTeX engine to that subpath. Build them driver-agnostic, test against `termTimeline` first (in the viz harness), then wire the `comic-episodes` speech driver. Do not embed the IR or TTS dependency in the shared primitive, and do not put notation in the `viz` barrel.
- The two test deliverables are not the same thing. **Fixture protocols** live in `content/episodes/` and test the grammar and compiler end-to-end (§8.4(a), §10.10, §11.3). **The viz harness** lives in `packages/render-remotion/src/viz/__harness__/` and tests the shared primitives storybook-style (§8.4(b)). They have different homes for a reason — protocols are content, harness cases are package-internal API tests. The render-identical bar (§9.3) is verified against real pre-existing compositions in all three products, not fixtures.
- `@sa/motion` and `@sa/render-cli` must stay React/Remotion-free and tsx-importable. New compiler logic goes in `@sa/render-cli` or `comic-episodes`'s IR pipeline (`packages/comic-episodes/src/render/`) — never Remotion-rendering code in `render-cli`.
- New `viz` / `viz/notation` primitives must be SVG-asset-free. KaTeX's `woff2` fonts are a distinct accepted asset class scoped to `viz/notation`; the webpack config edits are already shipped.
- **Build artifacts and content fixtures must NOT land inside `packages/*/`.** `.render-cache/` and `.episode-cache/` live at the repo root, with a `make hygiene-check` target wired into the pre-push hook that fails if any `packages/*/.render-cache/` directory appears. The Motion Canvas diagram cache (§5.3) goes under `.render-cache/comic-episodes/diagrams/` at the repo root, not inside the package. Per §10.10, the same principle extends to fixture content — protocols live in `content/episodes/`, not in a `packages/*/test-corpus/` directory.
- §10.2 (Motion Canvas), §10.4 (sticker policy), §10.6 (cadence), and §10.7 (furniture/diagram placement) are the open items requiring Rod's input. §10.6 and §10.7 should be resolved before Phase D starts.

### 11.1 Delivery conventions to reuse

The Shared Package Extraction deliverable, the Comic Package Split deliverable, and the Cross-Package Sharing Cleanup deliverable established conventions this SOW's deliverables should match. The Cleanup SOW in particular refined several worth highlighting:

- **Single-directory tarball** — everything inside `payload/`; extracting at the repo root adds exactly one untracked entry.
- **`install.sh`** — phase-structured, idempotent, reversible (`<file>.bak` on first run only), fail-loud (a Node patcher throws on any drifted anchor and writes nothing), network-free, deletes its own tarball on success. The Cleanup SOW added `sa_install_file`'s `cmp -s` short-circuit — re-running `--all` is a true no-op when files match, which is how phase ordering survives multi-pass installs.
- **`verify.sh` — always shipped**, even with supplements. Supplement payloads should be self-contained even when they layer on a parent.
- **macOS-bash-3.2-safety.** Any `set -u` script that conditionally builds an array must use the `${arr[@]+"${arr[@]}"}` idiom for empty-array expansion, or the script breaks on macOS even when bash 4+ is installed. The Cleanup R4 phase had to retrofit this in.
- **Pre-flight scans must include string literals, not just imports.** Path constants like `COMIC_PACKAGE_REL` and `__dirname`-relative lookups don't appear in `import` statements; any new patcher that moves files must `grep` for string literals containing the moved names too.
- **`git rm -rf` leaves empty directory shells on disk.** A patcher that deletes a directory must follow `git rm -rf` with an `fs.rmSync` sweep, or idempotency checks will misfire on re-runs.
- **Two-strategy idempotency.** Patches where the replacement contains the anchor need `anchor.includes(replacement)`; patches where the anchor disappears need the inverse. Copy the comic-split pattern.
- **Lockfiles must be excluded from external-consumer scans.** `package-lock.json`, `yarn.lock`, `pnpm-lock.yaml` mention every workspace but aren't consumers.
- **For tsconfig path-entry patches, ship two trailing-comma variants.** JSONC tolerates trailing commas; one of two soft variants always matches.
- **Config edits are surgical and anchored.** Hand-tuned config files (`eslint.config.mjs`, the two products' webpack configs for the KaTeX font assets, `remotion.config.ts` files) are flagged for manual application — Decision 0001's webpack edits were applied manually and the convention holds.
- **New shared packages / subpaths** ship a `package.json` `exports`/`types` map entry — `viz/notation` has its explicit entries per Decision 0001 §4.2.
- **Acceptance bar:** every pre-existing composition across all three products renders identically (byte-identical where achievable; visually-identical with a justified diff as the reviewed fallback) before and after. Use `@sa/render-diagnostics` for the comic packages; the hud product has its own existing render-verify path.

### 11.2 Implementation pointers for `viz/notation`

For the Claude assigned to implement the notation primitives, read in this order:

1. **Decision 0001 (r2) — the LaTeX engine memo.** Specifically §3 (macro + per-frame mechanics — the implementation sketch you will be expanding), §4 (subpath layout + `package.json` `exports` diff), §5 (webpack diffs for both consuming products), §6 (bundle isolation verification), §8 (Phase A acceptance checklist). This memo is normative; if it conflicts with anything in the SOW body, the memo wins on viz/notation matters.
2. **Decision 0002 — the house-style tokens memo.** `NOTATION_COLORS`, `TIMINGS_MS`, `LAYER_OPACITY`, `BOX_STYLE`. Every notation primitive's colours, motion timings, opacity transitions, and box geometry resolve through this module. Do not hard-code; do not duplicate.
3. **SOW §6A — the two-driver interface.** The `equation` primitive must accept either `termStates` (driver-supplied, per-frame, used by the `comic-episodes` adapter) or `termTimeline` (self-contained, used by `hud-sm-shorts`). Build and test against `termTimeline` first — in the viz harness (§8.4), with no `comic-episodes` dependency — then build the `comic-episodes` `termEvents` → `termStates` adapter and wire the speech driver. This ordering satisfies §9.3's render-identical bar naturally: the hud path is proven before the episode path attempts to alter anything in `comic-episodes`.
4. **SOW §4.3 — the notation primitive catalog.** Seven shared primitives go in `viz/notation` (Equation, TheoremBox — which subsumes LemmaBox via its `kind` param, DefinitionBox, Algorithm, ProofStep, NotationGlossary, CitationPop) plus the one `comic-episodes`-only exception (`paper-spine`). Each ships a `.discovery.md` per §8.3 and ≥2 harness cases (plus, for notation primitives, one case per §6A driver) per §8.4(b).

Three loose ends specific to viz/notation that don't merit promotion into the body:

- **Hash length is `[hash:8]`.** Both consuming products' existing SVG file-loader rules use that hash length. The new woff2 rules adopt the same. Do not normalize the existing SVG rules while you are in the file; just match.
- **Webpack 5 `asset/resource` vs file-loader template syntax differ.** The existing SVG rules use file-loader and write `[name].[hash:8].[ext]` (a dot before `[ext]`). The new font rules use webpack 5's `asset/resource` type and write `[name].[hash:8][ext]` (no dot — `[ext]` already includes the leading dot in webpack 5's asset-module conventions). Both correct, the difference is not a typo.
- **`viz/index.ts` must never re-export from `viz/notation`.** A casual `export * from "./notation"` in the `viz` barrel would silently break the bundle-weight isolation invariant by promoting KaTeX into every bundle that imports any `viz` primitive — including dialogue-only episodes and notation-free hud posts. The `@sa/render-diagnostics` check is the long-term enforcement; code review on `viz/index.ts` is the short-term. Treat any PR that touches `viz/index.ts` as bundle-impacting.

### 11.3 Fixture conventions (per §10.10)

Conventions for fixture protocols, as introduced by the §10.4 frameCaption refactor and used by every subsequent grammar-feature slice:

- **Filename pattern:** `content/episodes/fixture-<descriptive-slug>.md`. The `fixture-` prefix is the load-bearing marker — content-collections filters on it, `@sa/render-diagnostics` ignores it for production rendering routines, and a human can grep for it. The descriptive slug names the feature being exercised (`fixture-captions-coverage`, `fixture-music-switch`, `fixture-term-binding-three-terms`, etc.).
- **Frontmatter `id`:** numeric string in the reserved `900`–`999` range. Production episode IDs occupy `001`–`099`. The numeric prefix is visible in `content/episodes/` directory listings sorted alphabetically, making fixtures easy to find and easy to leave alone.
- **Content-collections exclusion:** filter by filename prefix in the content-collections config so the marketing site never picks up a fixture. (The frontmatter `id` distinction is a sort-order convenience; the *exclusion* is on the filename so a missing-id fixture still gets filtered out correctly.)
- **Materialization deliberateness:** fixtures are usually hold-only audio so the materialization stages (translate, synth, align) are no-ops and the fixture is deterministic with zero API keys. Fixtures that *need* to exercise materialized speech (e.g. a term-binding fixture) explicitly opt in and document why.
- **`mood` deliberately absent.** Stage 05.9 (music-bed) auto-picks a track when `mood` is set; fixtures omit `mood` so no music event lands in the audioTimeline. Fixtures specifically testing the music-bed flow set `mood` and document the expected pick.
- **No baselines committed.** Fixture renders go to `$SA_MEDIA_ROOT/render-diagnostics/` and live for the duration of a PR's review. PR-internal before-vs-after comparison via `render-diagnostics diff` is the standing pattern. If a future slice needs a long-lived committed baseline (because the regression check should span multiple PRs), that's a separate slice with its own decision memo.
- **Fixture renders use ratio `1x1` by convention.** `@sa/render-diagnostics`' determinism probe uses `1x1` as the representative ratio to bound render cost; fixtures follow suit unless they're specifically testing a ratio-dependent feature.

Everything else — primitive catalog, two-driver interface, term-binding compiler passes, the corpus/harness split, the SVG-asset-free rule, the hash length, the version pin — is already specified in the SOW body, in the three Decisions, or in the prior extraction / split / cleanup SOWs. If something looks unspecified, search all five before assuming a gap; if it is genuinely unspecified, raise it as a question rather than inventing the answer.

---

**End of Revision 8.**

# SOW: Visual Grammar Extension for arXiv-Grade Episodes

**Revision 9 — Reconciled against the rendered monorepo state. Rev 8's foundation claims are confirmed in-tree; the remaining Phase A loose ends are renamed from "open" to "in-flight," and the corpus-correction cleanup (§10.10) is upgraded from "non-blocking note" to a concrete deletion task. The `frameCaption` refactor target is pinned to a specific file + import surface. R5's eslint redirect and the `viz-discovery` CLI are flagged as verify-in-tree because they were not visible in the source set this revision was reconciled against.**

**Sovereign Agents monorepo · `packages/comic-episodes` + `packages/comic-slides` + `packages/render-remotion` · Post-v1 §12–§14 consolidated**

---

## Revision history

- **Revisions 1–7** — see Revision 8 for the running summary. The short version: R1 extracted shared packages, R2 split the animated-comic monolith into the comic-* quartet, R3–R6 reconciled the SOW with the actual landed state and resolved Decisions 0001 (KaTeX in `viz/notation`), 0002 (house-style tokens + `easeOutQuint`), and 0003 (discovery doc format + viz harness + audit CLI).
- **Revision 8** — folded the "Cross-Package Sharing — Cleanup and Catch-Up" SOW (R1–R6) into the Phase A status. Corrected the moment-format render script name from `render-v2.mjs` → `render.mjs`. Bumped the prerequisite list to three SOWs. Documented R6's additive-prop pattern (Cleanup R6 on `@sa/brand` decoration primitives) as the template for Phase B's extension of the four pre-existing `viz` primitives.
- **Revision 9 (this document)** — verified Rev 8's foundation claims against the rendered package sources for `@sa/motion`, `@sa/core`, `@sa/comic-primitives`, `@sa/comic-episodes`, and `@sa/render-remotion`. Findings:
  - All six confirmed-shipped Phase A items in Rev 8's §0.6 table are reflected in source: `@sa/motion` is the canonical easing source (R1); `@sa/core` re-exports easings from `@sa/motion` with `@deprecated` markers; `@sa/comic-episodes`'s `render.mjs` and `extract-ir.mjs` consume `arg`/`flag` from `@sa/render-cli` (R2); the four tokens modules (`colors.ts`, `timings.ts`, `layers.ts`, `boxes.ts`) ship the surface Decision 0002 specified; `viz/notation/katexOptions.ts` defines `KATEX_OPTIONS` with the `\term` macro per Decision 0001; `viz/__harness__/` ships 8 cases across the 4 existing primitives per Decision 0003; the four `.discovery.md` files and `discovery.manifest.json` are present; `OutroSlide.tsx` consumes the additive prop surface via `Static*` adapters that use `Omit<...Props, "animate">` (Cleanup R6).
  - Three Rev 8 claims could not be verified from the source set this revision was reconciled against and are flagged as **verify-in-tree** in §0.5.3 and §10.8: (a) the `eslint.config.mjs` redirect of the dead `packages/animated-comic/**` globs to their post-split successors, (b) the `viz-discovery` CLI under `packages/render-cli/src/bin/`, (c) whether the standing typecheck-level `@sa/comic-primitives` ↔ `@sa/render-remotion/viz` verify-gate (R4) runs from `install.sh`, `verify.sh`, or a CI step. None of these block Phase A's substantive work; the first Claude to touch them should confirm.
  - **One genuine Rev 8 gap closed:** the `packages/comic-episodes/test-corpus/` scaffold directory created by Decision 0003 still exists in the tree (Rev 8 §10.10 marked it "non-blocking" but didn't schedule its removal). Rev 9 §10.10 upgrades the correction from a note to a concrete deletion task that ships in the same slice as the first fixture protocol.
  - **`frameCaption` refactor target pinned.** Rev 8 §9.1 Phase A described the refactor abstractly. Rev 9 names the file (`packages/comic-episodes/src/dispatchers/CaptionsDispatcher.tsx`), the current import shape (`fonts` from `@sa/brand/fonts`, `colors` from `@sa/brand/colors` directly), and the target import shape (both via the `@sa/render-remotion/tokens` barrel). See §9.1 Phase A and §10.4.
  - **`viz/index.ts` re-export discipline.** Verified the barrel does not re-export from `viz/notation`. Added §11.2 the recommendation to put a one-line comment-in-source guard at the top of the barrel until the `@sa/render-diagnostics` enforcement lands.
  - **One terminology clarification.** Rev 8 referenced `worldProps` ambiguously — it lives at `@sa/render-remotion/src/worldProps.tsx`, NOT under `viz/`, and is consumed by `NarrativeStage` in `@sa/comic-primitives` via the root export. It is not a viz primitive (it's the procedural-scene prop catalog) and is out of scope for this SOW. See §1.2.

Everything from Revision 8 not contradicted below is preserved.

---

## 0. Context and motivation

### 0.1 What problem this solves

Unchanged from Rev 8. The v1 animated-comic pipeline produces episodes with three characters talking in front of an atmospheric background. The grammar is sponsor-grade for dialogue but not yet sufficient to convert dense technical source material — arXiv papers, framework documentation, code repositories — into episodes at the visual density needed for daily Kurzgesagt-tier output. The current grammar has two text primitives (edge-style `frameCaption`, center `overlayText`), both static and single-line. It has no notation primitives, no diagram primitives, no ambient frame furniture, and no mechanism for synchronizing on-screen visual emphasis to specific words in spoken dialogue.

### 0.2 Design constraint: the arXiv paper

Unchanged from Rev 8. The grammar must be expressive enough that a notation-heavy arXiv paper can be reliably translated into a polished episode by a Claude-driven agent pipeline. If the grammar handles equations, theorems, algorithms, results tables, architecture diagrams, and citations as first-class primitives, it handles everything below that ceiling for free. LaTeX is already semantic; the DSL becomes a typed schema; the agent's job becomes filling slots correctly.

### 0.3 Where this sits in the post-v1 plan

Unchanged from Rev 8. This consolidates the former addendums §12 (animated text primitives), §13 (frame furniture vizlets), §14 (concept vizlets via Motion Canvas) into one grammar extension, sequenced after §11 (stochastic motion). It is post-v1: it begins after the 6-week v1 plan reaches episode 001 reproduction and the moment-format compiler is stable. The moment-format compiler lives in `@sa/comic-episodes/src/render/` (`extract-ir.mjs` for moment-format → IR, `render.mjs` for IR → Remotion render).

### 0.4 What this SOW supersedes

Unchanged from Rev 8. Carries forward Nuclear Retro-Futurist brand grounding, character-role mapping (Rod=theory, Mator=implementation, Quackster=edge case), sticker-treated screenshots, Ken Burns micro-zoom, Atomic Orange as `NOTATION_COLORS.equationHighlight`, layer-architecture performance discipline. Supersedes the "Visual Notation gauges" idea (replaced by real LaTeX with term-binding) and the coarse `ScientificReport` primitive (replaced by fine-grained composable primitives).

### 0.5 Foundation already in place

Three prior pieces of structural work landed before this SOW begins. All three are complete and passed verify gates; all three are hard prerequisites; do not rebuild any of this. Rev 9 has verified the foundation claims below against the rendered package sources.

#### 0.5.1 The Shared Package Extraction — verified in tree

Shipped three packages of foundation code:

**`@sa/motion`** (`packages/motion`) — pure animation math. Zero React, zero Remotion, zero dependencies, tsx-importable, ships a `package.json` `exports` map. **Verified exports** (per `src/easing.ts`, `src/interpolation.ts`, `src/spring.ts`, `src/index.ts`): `clamp01`, `easeOutCubic`, `easeOutQuint`, `easeInOutCubic`, `easeOutBack`, `easeOutElastic`, `easeOutBounce`, `easeOutSpringAnticipate`, `lerp`, `lerpClamp`, `interpolateEased`, `remap`, `analyticalSpring`, type `SpringConfig`. Single source of easing truth. Provenance comments in `easing.ts` confirm R1 consolidation — `easeOutCubic`/`easeOutElastic`/`lerp`/`remap` carry verbatim bodies lifted from `@sa/core/compositionMath.ts` and `@sa/core` re-exports them from `@sa/motion` with `@deprecated` markers. `@sa/comic-primitives/BubbleRenderer.tsx` and `characterKinematics.ts` already import from `@sa/motion` directly (R1 confirmed at consumer side).

**`@sa/render-cli`** — referenced by `@sa/comic-episodes`'s render scripts. The `arg` and `flag` imports in `packages/comic-episodes/src/render/render.mjs` and `extract-ir.mjs` are both `from "@sa/render-cli"` (R2 confirmed at consumer side). The `viz-discovery` CLI is documented in Rev 8 §0.6 as living under `packages/render-cli/src/bin/`; the render-cli package source was not in the set this revision was reconciled against — **verify-in-tree before the audit gate work begins**.

**`@sa/render-remotion/viz`** — a subpath of the existing `@sa/render-remotion` package. **Verified contents**:
- `src/viz/motionHooks.ts` — `useSceneFrame`, `useStagger`, `useStaggerBlur`, `useBlurIn`, `useImpact`, `useWipe`, `useDrift`, `useRise` (per the visible file).
- `src/viz/primitives.tsx` — `AccentBar`, `CategoryLabel`, `Hairline`, `BulletList`, `PullQuote`, `SectionHeading`, `AnimatedCounter`, `TerminalCard`, helper `buildTypeTimings` (re-exported from `./utils`). Imports `colors`/`fonts` from `../tokens` (the barrel), NOT directly from `@sa/brand` — confirming Decision 0002 §"colors/fonts re-export from the tokens barrel."
- `src/viz/primitives.tsx` end of file — aliases exported: `AnimatedCounter as ValueCounter`, `BulletList as BulletReveal`, `PullQuote as QuotePull`, `TerminalCard as CodeSnippet`. Both names are exported.
- `src/viz/discovery.manifest.json` — lists the four canonical primitives.
- `src/viz/<Primitive>.discovery.md` × 4 — each with the four required H2 sections (`## What it is`, `## When to use`, `## Params`, `## Composes with`).
- `src/viz/__harness__/` — `root.tsx` (entry point with `registerRoot(HarnessRoot)`), `index.ts` (registry with 8 cases, 2 per primitive), `cases/<primitive>/<case>.tsx` for each.
- `src/viz/index.ts` (the barrel) — exports the 8 hooks and 8 primitives plus the 4 aliases plus `buildTypeTimings`. **Does NOT re-export from `viz/notation`** (verified — the bundle-isolation invariant holds at the import-graph level today).

`viz` is shared. `hud-sm-shorts` consumes it through its `scenes.tsx` / `sceneHooks.ts` re-export shims (per Rev 8 §0.5.1). Every change to a `viz` primitive is governed by the extraction SOW's acceptance bar — `hud-sm-shorts` compositions must continue to render identically. New primitive parameters must be additive and optional, with defaults that reproduce current behaviour. The Cleanup SOW's R4 added a typecheck-level verify-gate for the `@sa/comic-primitives` ↔ `@sa/render-remotion/viz` import boundary; Rev 8 said it "now runs on every install" — the actual artifact (install.sh smoke step, verify.sh CI step, or a separate gate) is **verify-in-tree**.

`viz` carries a hard inherited constraint: **`viz` primitives must not import `.svg` asset files.** `hud-sm-shorts` (webpack `svgo:false`) and the comic packages (`svgo:true`, inherited from the original animated-comic webpack config and visible in `packages/comic-episodes/remotion.config.ts`) process SVG differently, so any primitive needing vector art renders it procedurally / as runtime-emitted inline SVG. This shapes the §4 placement decisions and the §10.9 LaTeX-engine choice.

**Subpath structure.** `viz` is itself a subpath of `@sa/render-remotion`; the extraction established subpaths as the unit of separation. This SOW extends that: the LaTeX-heavy **notation** primitives go behind a *further* subpath, `@sa/render-remotion/viz/notation`, so that the LaTeX engine and its font assets are only pulled into bundles that import notation. The plain text/overlay primitives stay at `@sa/render-remotion/viz`. See §4.3 and §10.9.

**KaTeX dependency added by Decision 0001 (Phase A shipped).** `@sa/render-remotion`'s `dependencies` now include `katex@^0.17.0` (**verified** in `packages/render-remotion/package.json`). The dependency is consumed only by the new `viz/notation` subpath (§4.3); webpack tree-shaking confines its bundle weight accordingly (§9.3, Decision 0001 §6). No `@types/katex` is required — KaTeX has shipped its own TypeScript types in-package since 0.16.16. The `package.json` exports map has explicit `"./viz"` and `"./viz/notation"` entries (**verified**).

#### 0.5.2 The Comic Package Split — verified in tree

The monolithic `packages/animated-comic` no longer exists. Its source was split along the pipeline boundary into four packages:

| Package | Pipeline | Verified contents (Rev 9 read) |
|---|---|---|
| `@sa/comic-ids` | shared | Source not in revision set; assumed per Rev 8 (stable string-typed identifiers). |
| `@sa/comic-primitives` | shared | Verified: `BubbleRenderer`, `CharacterRenderer`, `ComicCover`, `OutroSlide`, `NarrativeStage`, `SpeechBubble`, `ComicFrame`, `PanelLayout`, `StickerWrapper`, `SwapEffect`, `SfxNode`, `assetRegistry`, `characterKinematics`, `characterLayout`, `musicCredits`, `outroConfig`, `rendering-types`, `stickerUtils`, `tokens`. Easings imports resolve to `@sa/motion` directly (R1 verified at `BubbleRenderer.tsx` line ~26). |
| `@sa/comic-slides` | Pipeline A (slide-format) | Source not in revision set; assumed per Rev 8 (compositions, schemas, Remotion `root.tsx`, registry, web embed, Pipeline A render scripts). |
| `@sa/comic-episodes` | Pipeline B (moment-format) | Verified: dispatcher set (`Voice`, `Music`, `Sfx`, `Ambient`, `Environment`, `Character`, `Camera`, `Captions`, `SfxText`, `SplitScreen`, `Bubble`), `EpisodeComposition`, `episodeRoot.tsx`, `loader.ts`, helpers (`timeMath`, `coverFromIR`, `ratioToDimensions`), timeline modules (`characterStates`, `cameraSpans`, `captionIntervals`, `musicPlan`, `activeStateAtTime`), `EpisodeCover`/`EpisodeOutro` components, and the three render scripts (`extract-ir.mjs`, `render.mjs`, `preflight-audio.mjs`). Both render scripts import `arg`/`flag` from `@sa/render-cli` (R2 verified). |

**Dependency graph (asymmetric DAG):**

```
@sa/comic-episodes → @sa/comic-slides → @sa/comic-primitives → @sa/comic-ids
                                                          ↘
                                             @sa/render-remotion/viz, @sa/motion, @sa/render-cli
```

**Two Remotion roots, separate webpack bundles.** `@sa/comic-slides` owns `root.tsx`; `@sa/comic-episodes` owns `episodeRoot.tsx` (verified). Each package has its own `remotion.config.ts`. Webpack bundles are independent; assets that need to be bundled (e.g. KaTeX `woff2` fonts under §10.9) must be configured per package. The `comic-episodes/remotion.config.ts` has the KaTeX woff2/ttf `asset/resource` rule (**verified** — two stacked `Config.overrideWebpackConfig` calls, the second adds the font rule with the comment "KaTeX font assets" and references SOW §10.9 / Decision 0001 §5.1).

**Two compositions to preserve under §9.3's render-identical bar.** The bar covers every `@sa/comic-slides` composition (Pipeline A protocol renders) AND every `@sa/comic-episodes` composition (Pipeline B moment-format episode renders), PLUS the pre-existing `hud-sm-shorts` compositions.

**`@sa/render-diagnostics`** — the capture-and-diff harness, per Rev 8. Source not in revision set but the consumer-side contract is unchanged: drives both pipelines through `make` targets, hashes decoded frames with `ffmpeg framemd5`, runs seven checks plus a determinism probe, emits/diffs a `REPORT.json`. Phase D's bundle-weight isolation verify-gate (per Decision 0001 §6) lives here.

**This SOW's work targets `@sa/comic-episodes`.** The grammar extension is to the moment-format. The compiler extensions extend the moment-format → IR pipeline. The show-specific primitives this SOW introduces (furniture §4.2, diagrams §4.4, `paper-spine` from §4.3) live in `@sa/comic-episodes`. `@sa/comic-slides` enters the picture as the existing dependency from which `@sa/comic-episodes` already imports `BubbleNode`-shape and other slide primitives (via `@sa/comic-primitives` — both depend on it). No new work is planned in `@sa/comic-slides` by this SOW; preserving its render output is part of §9.3.

#### 0.5.3 The Cross-Package Sharing — Cleanup and Catch-Up SOW (R1–R6)

Verified status of each phase, with verification source:

- **R1 — Easings consolidation.** ✅ Verified. `@sa/motion/src/easing.ts` carries provenance comments for each easing; `@sa/core/src/index.ts` re-exports from `@sa/motion` with `@deprecated`; `@sa/core/src/compositionMath.ts` imports from `@sa/motion` and re-exports for internal use; `@sa/comic-primitives/src/BubbleRenderer.tsx` imports `easeOutCubic`, `easeOutSpringAnticipate`, and `interpolateEased` from `@sa/motion` directly.
- **R2 — `@sa/comic-episodes` adopts `@sa/render-cli`.** ✅ Verified. Both `packages/comic-episodes/src/render/render.mjs` and `extract-ir.mjs` start with `import { arg, flag } from "@sa/render-cli"` (and `import { arg }` for the extract script). The header comments in both files reference R2 explicitly.
- **R3 — Static SVG decoration audit.** ✅ Effect verified via R6.
- **R4 — `@sa/render-remotion/viz` importability smoke test.** ⚠️ **Verify-in-tree.** Rev 8 §0.5.3 says the gate "now runs on every install" — the actual mechanism (install.sh step, verify.sh CI step, separate gate) is not visible from the source set this revision was reconciled against. The boundary itself works (verified by reading `@sa/comic-primitives/tsconfig.json` paths and the consumer pattern in `OutroSlide.tsx`), so a manual `Hairline`-import-then-typecheck is functional today; the question is whether it's automated.
- **R5 — Documentation refresh.** ⚠️ Partially verified. Source headers in `@sa/comic-primitives` files read `// packages/comic-primitives/...` (verified across `BubbleRenderer.tsx`, `CharacterRenderer.tsx`, `ComicCover.tsx`, `OutroSlide.tsx`, etc.). The `eslint.config.mjs` glob redirect to post-split successors is **verify-in-tree** — the file was not in the revision set.
- **R6 — Decoration consolidation.** ✅ Verified. `OutroSlide.tsx` declares `OUTRO_STARBURST_PROPS`, `OUTRO_ATOMIC_PROPS`, `OUTRO_NOISE_PROPS` and passes them through `StaticStarburst`/`StaticAtomicOrbital`/`StaticNoiseOverlay` adapters. The header comment in `OutroSlide.tsx` documents R6 with the rationale ("inline `Starburst`, `AtomicOrbital`, `NoiseOverlay` have been removed; ornate-look knobs are now first-class props on the shared brand primitives, accessed here through the `Static*` adapters in `@sa/render-remotion`"). `adapters.tsx` declares `StaticStarburst: React.FC<Omit<StarburstProps, "animate">>` and the parallel form for AtomicOrbital — confirming the `Omit<...Props, "animate">` adapter type. `NoiseOverlay`'s `Math.random()` → `useId()` fix is internal to `@sa/brand` and not visible from the consumer call sites; consumer-side verification by absence (no per-instance noise instability in the rendered slide compositions) is the practical check.

The §9.3 render-identical bar held across all three pre-existing render surfaces under `make verify-full` after R1–R6 landed (per Rev 8). Rev 9 does not re-claim render-identical verification beyond what Rev 8 documented.

### 0.6 Phase A status as of Revision 9

Restated with the verified-by-source column. Rows unchanged from Rev 8 §0.6 are marked "no change."

| § | Phase A deliverable | Status | Verification |
|---|---|---|---|
| §0.5.1 | `easeOutQuint` added to `@sa/motion` | ✅ Shipped | Source verified (`packages/motion/src/easing.ts`) |
| §0.5.1 | Remaining easings actually-moved to `@sa/motion`; `@sa/core` no longer re-exports them | ✅ Shipped | Source verified (`@sa/core/src/compositionMath.ts` + `index.ts` deprecation re-exports) |
| §0.5.1 | `@sa/comic-episodes` render scripts actually consume `@sa/render-cli`'s `arg()` / `flag()` | ✅ Shipped | Source verified (`render.mjs` + `extract-ir.mjs` import statements) |
| §0.5.1 | `@sa/comic-primitives` ↔ `@sa/render-remotion/viz` importability verified at typecheck (standing gate) | ⚠️ Verify-in-tree | Working at the boundary level; automation mechanism unverified |
| §0.5.1 | `katex@^0.17.0` in `@sa/render-remotion`'s `dependencies` | ✅ Shipped | Source verified (`package.json`) |
| §4.3 / §10.9 | `viz/notation` subpath stubbed | ✅ Shipped | Source verified (`index.ts`, `katexOptions.ts`, `README.md`) |
| §4.3 / §10.9 | `render-remotion/package.json` `exports` map updated | ✅ Shipped | Source verified |
| §10.9 | `comic-episodes/remotion.config.ts` woff2 font rule | ✅ Shipped | Source verified (second `Config.overrideWebpackConfig` call) |
| §10.9 | `hud-sm-shorts/remotion.config.ts` woff2 font rule | Assumed | Source not in revision set |
| §10.9 | `verify.sh` smoke test resolving `KATEX_OPTIONS` | Assumed | Per Rev 8 §0.6 |
| §8.1 / §10.3 | `NOTATION_COLORS` (8 semantic aliases) | ✅ Shipped | Source verified (`src/tokens/colors.ts`) |
| §8.1 / §10.5 | `TIMINGS_MS` + `msToFrames` | ✅ Shipped | Source verified (`src/tokens/timings.ts`) |
| §8.1 | `LAYER_OPACITY` | ✅ Shipped | Source verified (`src/tokens/layers.ts`) |
| §8.1 | `BOX_STYLE` | ✅ Shipped | Source verified (`src/tokens/boxes.ts`) |
| §8.1 | `colors` + `fonts` re-exported from tokens barrel | ✅ Shipped | Source verified (`src/tokens/index.ts`); consumer `primitives.tsx` imports via `../tokens` |
| §8.3 | `--discovery` doc format pinned (four required H2s) | ✅ Shipped | Source verified (four `.discovery.md` files conform) |
| §8.3 | `discovery.manifest.json` | ✅ Shipped | Source verified |
| §8.3 | `viz-discovery` CLI with `--list` and `--audit` | ⚠️ Verify-in-tree | Per Rev 8 §0.6, lives under `packages/render-cli/src/bin/`; not in revision set |
| §8.3 | `viz-discovery-audit` wired into verify gate | ⚠️ Verify-in-tree | Per Rev 8 §0.6 |
| §8.4 | Viz primitive harness with 8 cases (≥2 per primitive) | ✅ Shipped | Source verified (`__harness__/index.ts` has 8 cases, 2 per primitive) |
| §8.4 | `.discovery.md` per existing primitive — 4/4 | ✅ Shipped | Source verified |
| §10.8 | `eslint.config.mjs` glob redirects | ⚠️ Verify-in-tree | Not in revision set |
| §10.10 | Empty `packages/comic-episodes/test-corpus/` removed | ❌ Not done | Directory still in tree per source dump |
| §8.4 | Fixture-protocol convention + first fixture (`fixture-captions-coverage`) | ⏳ Open | §10.4 work below |
| §9.1 Phase A | `CaptionsDispatcher.tsx` refactored to consume tokens with no render regression | ⏳ Open | §10.4 work below |
| §10.6 | Cadence resolution | ⏳ Open (Rod) | — |
| §10.7 | Furniture/diagram placement | ⏳ Open (Rod) | — |
| §10.8 | Remaining eslint hygiene (`@sa/motion` and `@sa/render-cli` STRICT-project entries) | ⏳ Open | — |
| §10.8 | `TerminalCard` / `CodeSnippet` consolidation | ⏳ Tracked for Phase B | — |
| §11.2 | Comment-in-source guard on `viz/index.ts` warning against re-export from `viz/notation` | ❌ Not done | Verified: barrel does not re-export, but no preventive comment exists |

**Net Phase A status (Rev 9).** Six structural foundation pieces are confirmed-shipped in source: tokens module (Decision 0002), `viz/notation` subpath stub + `KATEX_OPTIONS` macro (Decision 0001), viz harness + discovery docs + manifest (Decision 0003), R1 easings consolidation, R2 render-cli adoption, R6 decoration consolidation. Three Rev 8 claims are flagged verify-in-tree (R4 automation mechanism, R5 eslint redirect, `viz-discovery` CLI) but do not block substantive Phase A work — the boundaries those gates protect are working today. The remaining open items are:

1. **The `frameCaption` refactor** in `@sa/comic-episodes/src/dispatchers/CaptionsDispatcher.tsx`, backed by the first fixture protocol exercising the caption layer, hashed before-and-after via `@sa/render-diagnostics` (§10.4).
2. **The §10.10 corpus-correction cleanup** — delete `packages/comic-episodes/test-corpus/` (or any future `packages/*/test-corpus/` shape), add the `make hygiene-check` rule that forbids it, and stand up the `make fixture-capture` / `make fixture-diff` Makefile entries that the §10.4 work consumes.
3. **The two Rod-decisions** (§10.6 cadence, §10.7 furniture/diagram placement) — organisational, do not block primitive work in `viz`, but DO block Phase D start.
4. **The §10.8 lint follow-up** — the `@sa/motion` / `@sa/render-cli` STRICT-project eslint entries; ~5-file slice; can land alongside the `frameCaption` refactor.
5. **The §11.2 guard comment** on `viz/index.ts` — one-line preventive comment, lands with the §10.4 work.

These five items are the entirety of the substantive Phase A remaining surface. Phase B's four already-extended primitives can be worked in parallel against the now-stable token surface.

---

## 1. Scope

### 1.1 In scope

- Extension of the moment-format grammar with new fields, new tracks, and term-binding syntax in speech (`packages/comic-episodes`).
- A primitive catalog covering animated text/overlays, notation, ambient frame furniture, and diagrams. Placement is split (see §4): format-neutral text/overlay primitives extend `@sa/render-remotion/viz`; format-neutral notation primitives extend `@sa/render-remotion/viz/notation`; furniture and diagram primitives are episode-specific and live in `packages/comic-episodes`.
- Compiler extensions: term parsing, speech-event synchronization, layer management, optional Motion Canvas compositing — built on `@sa/render-cli` for all CLI/orchestration surfaces, written against the moment-format compiler in `@sa/comic-episodes/src/render/`.
- A house-style specification reconciled with the existing `render-remotion/src/tokens` module and `@sa/motion`, including the `--discovery` doc format (§8.3). **Shipped via Decisions 0002/0003.**
- Two test deliverables with deliberately different homes (§8.4, §10.10): a **viz primitive harness** inside `packages/render-remotion/src/viz/__harness__/` (package-internal API tests for shared primitives — shipped via Decision 0003) and a **fixture-protocol** convention under `content/episodes/` (regular content files with a naming prefix, used by `@sa/render-diagnostics` for end-to-end regression checks).
- The `PaperToEpisode` manager agent and its limbs.
- A `hud-sm-shorts` integration path for the shared notation primitives (§4.3, §6A, §9.3).
- `--discovery` documentation for every new primitive (mechanism shipped via Decision 0003).

### 1.2 Out of scope

- Changes to character rendering, pose system, or expression mechanics (§11 territory).
- Live-action / non-Remotion compositing pipelines.
- Real-time interactive playback.
- Multilingual rendering (English-only; revisit later).
- Audio mixing, music beds, sound design beyond what the existing audio pipeline produces. (The compiler's stage 05.9 auto-selects a music bed when `mood` is set in frontmatter; fixtures and dialogue-only renders deliberately omit `mood`.)
- Re-architecting `@sa/motion` / `@sa/render-cli` / `@sa/render-remotion/viz` / the four comic packages — this SOW extends them additively. The comic-package split is done; this SOW does not re-litigate the comic-episodes ↔ comic-slides boundary, restructure the asymmetric DAG, or promote anything between the two new packages.
- New `hud-sm-shorts` formats. Hud consumes the shared notation primitives within its existing five formats; adding a sixth format (e.g. a paper-summary format) is a separate, later effort.
- Notation in Pipeline A protocols. The slide-format protocols (`@sa/comic-slides`) do not currently use equations or other notation; if a future protocol needs notation, that's a separate effort.
- **`worldProps.tsx`.** The procedural-scene prop catalog at `@sa/render-remotion/src/worldProps.tsx` (consumed by `NarrativeStage` in `@sa/comic-primitives`) is NOT under `viz/` and is not a viz primitive. It is the existing world-prop vocabulary that powers the L2/L6 layers in `NarrativeStage`. Out of scope for this SOW; no new world props are introduced. (If a future Phase C furniture primitive — §4.2 — feels like it overlaps with a world prop, the SOW's "furniture is `comic-episodes`-only by default, with semantic state events" rule still wins; world props are static-per-scene and don't have an event-driven state model.)
- **Long-lived corpus baselines committed inside the repo.** Per §10.10, fixture renders are captured into `$SA_MEDIA_ROOT/render-diagnostics/` by `@sa/render-diagnostics`; PR-internal before-vs-after comparison is sufficient for the §10.4 refactor and most subsequent slices. A standing committed-baseline mechanism is a later slice if/when it's actually needed.

### 1.3 Non-goals

Unchanged from Rev 8. Not a general-purpose animation library — a constrained, named, composable set for this grammar. Not every episode visually maximal — dialogue-heavy episodes stay cheap (default ambient layer, no diagrams, light text, no LaTeX engine loaded); notation-heavy episodes are possible. Daily cadence depends on this ratio. Not replacing the moment-format — extending it. Existing `comic-episodes` episodes, `comic-slides` protocols, and `hud-sm-shorts` posts must render unchanged. See §9.3.

---

## 2. Phasing

**Phase A — House-style spec + project scaffolding (gate, ~1.5 weeks; most shipped).** Per the §0.6 status table, most of Phase A is shipped via Decisions 0001/0002/0003 and Cleanup R1/R2/R6. The remaining Phase A work is:

1. The §10.4 `frameCaption` refactor on `packages/comic-episodes/src/dispatchers/CaptionsDispatcher.tsx`, backed by the first fixture protocol at `content/episodes/fixture-captions-coverage.md`.
2. The §10.10 cleanup — delete `packages/comic-episodes/test-corpus/`, add the `make hygiene-check` rule banning `packages/*/test-corpus/`-shape paths, and pin the `make fixture-capture` / `make fixture-diff` Makefile entries.
3. The §10.6 cadence answer (Rod).
4. The §10.7 furniture/diagram placement answer (Rod).
5. The §10.8 small follow-ups (`@sa/motion` / `@sa/render-cli` STRICT-project eslint entries; ~5-file slice).
6. The §11.2 comment-in-source guard on `viz/index.ts` warning against re-export from `viz/notation`.

Nothing downstream of items 1–2 proceeds without them, but Phase B's four already-extended primitives can be worked in parallel against the now-stable token surface. Items 3–4 block Phase D start but not Phase B.

**Phase B — Text/overlay primitive set (~2 weeks).** Ten core animated-text primitives in `@sa/render-remotion/viz`. Four already exist (`BulletReveal`, `ValueCounter`, `QuotePull`, `CodeSnippet`) and are extended additively per the R6 pattern; six are new. Pure Remotion-native. Every extension to the four existing primitives is verified to keep `hud-sm-shorts`, `comic-slides`, and `comic-episodes` rendering identically for their pre-existing compositions. The additive-prop pattern proven by Cleanup R6 (§0.5.3, §11.1) is the template.

**Phase C — Ambient frame furniture (~2 weeks).** Whiteboard, terminal, dashboard, sticky-notes, framed-posters, plant. Builds on §11's ambient-props infrastructure, extended to semantically-driven content. Default-on. Episode-specific — lives in `packages/comic-episodes` (§4.2). DO NOT confuse furniture primitives with world props (`@sa/render-remotion/src/worldProps.tsx`); the two are separate vocabularies. Furniture is event-driven and `comic-episodes`-only; world props are static-per-scene and shared via `NarrativeStage`.

**Phase D — Notation primitives + term-binding (~3.5 weeks).** Equation, theorem-box, definition-box, lemma-box, algorithm, proof-step, notation-glossary, citation-pop, paper-spine. The notation primitives are shared — they live behind `@sa/render-remotion/viz/notation` (§4.3, §10.9) — except `paper-spine`, which stays `comic-episodes`. Term-binding is the load-bearing mechanism (§6, §6A, §6.5); the term-parsing and speech-event compiler passes are built on `@sa/render-cli` and extend the moment-format compiler in `@sa/comic-episodes`. Phase D's KaTeX foundation is shipped (Decision 0001); what remains is the primitives themselves and the `comic-episodes` `termEvents` → `termStates` adapter (a new dispatcher in `packages/comic-episodes/src/dispatchers/`).

**Phase E — Diagram primitives via Motion Canvas (~3 weeks).** Axes/plots, architecture-diagram, neuron/layer/network, data-table, comparison-bars, flowchart, stickered-figure. Motion Canvas integration as composited clip layer. Lives in `packages/comic-episodes`; the headless-render-and-cache orchestration extends `@sa/render-cli` (§5.3).

**Phase F — `PaperToEpisode` agent (~3 weeks).** Manager agent with the §7 limb set. Narrative transformation prompt. Evaluation harness against 5–10 papers. Each limb is a CLI tool built on `@sa/render-cli`.

**Total: roughly 14–15 weeks** of focused work remaining. Decisions 0001/0002/0003 plus the Cleanup SOW absorbed roughly the first week; the six Phase A residuals listed above are a few days more. The end-of-Phase-A line is in sight.

---

## 3. Grammar extension

The moment-format grammar belongs to `packages/comic-episodes`; the fields below extend it and its IR compiler (`extract-ir.mjs`, the materialization stages via `@sa/episode-compiler`, and downstream `render.mjs` consumption, all in `comic-episodes/src/render/` and the dispatchers in `comic-episodes/src/dispatchers/`).

### 3.1 New top-level moment fields

```yaml
- id: explain-loss-function
  audio:
    kind: speech
    speaker: rod
    register: explainer
    text: "The {loss:L} balances {accuracy:Acc} against {complexity:λΩ}."
  visual:
    camera: hold
    layers:
      ambient: default
      furniture: lab-default
      foreground: equation-loss
  characters:
    - id: rod
      position: mid-left
      size: md
  overlays:
    - id: equation-loss
      kind: equation
      latex: "\\term{loss}{L} = \\term{accuracy}{\\text{CE}(y,\\hat{y})} + \\term{complexity}{\\lambda\\Omega(\\theta)}"
      terms:
        loss:       { color: insight }
        accuracy:   {}
        complexity: {}
      position: mid-right
      size: lg
      reveal: term-by-term
  furnitureEvents:
    - target: whiteboard
      action: write
      content: "L = CE + λΩ"
      after: "balances"
```

Bound terms are wrapped in the authored `\term{id}{glyphs}` macro (see §6.5 and §10.9). The `terms` map is keyed by `id` only — styling per term — and the macro, not a fragile string-match, is what makes each term an addressable render node.

**`overlays`** — list of overlay primitives in this moment. Each has a `kind`, required `kind`-specific params, and standard layout fields (`position`, `size`, `opacity`, `entry`/`exit` motion).

**`furnitureEvents`** — state changes to ambient furniture, synchronized to speech words (`after: "balances"`) or absolute timing (`at: "1.2s"`).

**`visual.layers`** — explicit layer assignment, composing top-to-bottom: `ambient`, `furniture`, `characters`, `foreground`. The current `background` field is preserved as syntactic sugar for `layers.ambient`.

### 3.2 Term-binding syntax in speech

Unchanged from Rev 8.

Speech text supports inline term bindings using `{semanticId:displayForm}`:

```yaml
text: "The {loss:L} balances {accuracy:Acc} against {complexity:λΩ}."
```

Rules:

- `semanticId` is a stable identifier referenced from overlays in the same moment.
- `displayForm` is what gets spoken and appears in the caption (if captions are on).
- The compiler emits a `term-highlight` event for each binding at the timestamp when the displayForm is spoken (TTS alignment, §5.2).
- Any overlay whose `terms` map contains that `semanticId` receives the highlight event.

This is the mechanism that makes notation feel alive rather than parallel. The contract between the speech binding, the IR event, and the shared primitive is specified in §6A.

### 3.3 New stage-timeline IR tracks

The `comic-episodes` compiler emits these tracks in addition to existing `characters`, `camera`, `background`, `audio` (which the existing dispatchers in `packages/comic-episodes/src/dispatchers/` consume):

- **`overlays`** — overlay primitives with entry/hold/exit timing.
- **`furniture`** — furniture state events (`write`, `clear`, `tick`, `log`).
- **`termEvents`** — `term-highlight` events with timestamps and target overlay IDs. This track is `comic-episodes`-only; it is one of two drivers of the shared primitive's `termStates` prop (§6A).
- **`diagrams`** — diagram primitives, separate track because they may be composited from Motion Canvas.

Each new track has a corresponding new dispatcher under `packages/comic-episodes/src/dispatchers/`, following the dispatcher-per-IR-track pattern already used by `VoiceDispatcher`, `MusicDispatcher`, `SfxDispatcher`, `AmbientDispatcher`, `EnvironmentDispatcher`, `CharacterDispatcher`, `CameraDispatcher`, `CaptionsDispatcher`, `SfxTextDispatcher`, `SplitScreenDispatcher`, `BubbleDispatcher`. The new dispatcher set:

- `OverlayDispatcher` (Phase B/D — consumes `overlays` track, mounts shared `viz` / `viz/notation` primitives).
- `FurnitureDispatcher` (Phase C — consumes `furniture` track, mounts furniture primitives from §4.2).
- `TermEventsDispatcher` (Phase D — consumes `termEvents` track, computes `termStates` per frame, passes to active notation overlays — see §6A.2).
- `DiagramDispatcher` (Phase E — consumes `diagrams` track, mounts `<Video>` layers from the Motion Canvas cache).

---

## 4. Primitive catalog

Every primitive ships with: a typed schema, default styling derived from house-style tokens (`render-remotion/src/tokens`), entry/exit motion bound to named house-style timings (`TIMINGS_MS`, which wrap `@sa/motion` curves), a `.discovery.md` per Decision 0003, and test coverage per §8.4.

`Home` values:

- `viz` = `@sa/render-remotion/viz` (the existing shared subpath).
- `viz/notation` = `@sa/render-remotion/viz/notation` (the subpath introduced by this SOW — see §4.3 and §10.9 for why notation is separated from `viz`).
- `comic-episodes` = `packages/comic-episodes`.

### 4.1 Animated text and overlay primitives — Phase B

All Phase B primitives live in `@sa/render-remotion/viz`. The four marked **EXISTS** are extended additively — new params optional with behaviour-preserving defaults so `hud-sm-shorts`, `comic-slides`, and `comic-episodes` all render unchanged for their pre-existing compositions. The additive-prop pattern proven by Cleanup R6 in `@sa/brand` (§0.5.3, §11.1) is the implementation template.

- **`bullet-reveal`** — sequential list with stagger entry. Params: `items`, `pace`, `style` (numbered/dotted/dashed/iconed). ▸ *Status / Home:* **EXISTS** as `BulletReveal`, in `viz`. Verified: 2 harness cases shipped (`short-list`, `long-list`); `BulletReveal.discovery.md` present. Extend with `pace`/`style`; reuse `useStagger`/`useStaggerBlur`.
- **`term-highlight`** — a word in dialogue manifests as a labeled callout. Params: `term`, `gloss` (optional), `anchor` (which speaker). ▸ *Status / Home:* **NEW**, in `viz`. Couples to the Phase D term-event track via the §6A interface.
- **`definition-card`** — term + short definition that slides in and out. Params: `term`, `definition`, `dwell`. ▸ *Status / Home:* **NEW**, in `viz`. Lightweight sliding card; distinct from the Phase D `definition-box` (see §8 box-styles).
- **`value-counter`** — animated number tick-up. Params: `from`, `to`, `duration`, `format` (integer/decimal/percent/dollar). ▸ *Status / Home:* **EXISTS** as `ValueCounter`, in `viz`. Verified: 2 harness cases shipped (`integer`, `with-suffix`); `ValueCounter.discovery.md` present. Extend with `format`.
- **`comparison`** — A vs B with values, animated reveal. Params: `left`, `right`, `axis` (optional unit). ▸ *Status / Home:* **NEW**, in `viz`. Text A-vs-B card; the Phase E `comparison-bars` is the chart-grade Motion Canvas variant.
- **`quote-pull`** — large styled text for a punchy line. Params: `text`, `attribution` (optional). ▸ *Status / Home:* **EXISTS** as `QuotePull`, in `viz`. Verified: 2 harness cases shipped (`short`, `long`); `QuotePull.discovery.md` present. Likely usable as-is; confirm against house-style.
- **`code-snippet`** — syntax-highlighted code with line-by-line reveal. Params: `language`, `code`, `highlightLines`, `revealMode`. ▸ *Status / Home:* **EXISTS (extend significantly)** as `CodeSnippet`, in `viz`. Verified: 2 harness cases shipped (`short-command`, `multiline`); `CodeSnippet.discovery.md` present. The current implementation is a single-line typewriter with a hardcoded "Agent memory hydrated successfully." success line (verified in `primitives.tsx` — `TerminalCard` body). Extending to syntax-highlighted multi-line code is the substantive Phase B work here; the discovery doc already flags this. The deferred `TerminalCard`/`CodeSnippet` consolidation resolves here — `code-snippet` is canonical, `TerminalCard` is a back-compat alias for `hud-sm-shorts` (this is part of §10.8).
- **`arrow-callout`** — pointing arrow from text to a character or overlay. Params: `from`, `to`, `label`. ▸ *Status / Home:* **NEW**, in `viz`. Arrow rendered procedurally (no SVG asset import).
- **`pull-quote-card`** — the closing "This Week's Pattern" format, social-media-shareable by default. Params: `pattern`, `episode`, `date`. ▸ *Status / Home:* **NEW**, in `viz`, composing `PullQuote` + `SectionHeading` + `AccentBar`.
- **`location-card`** — richer animated entry replacing `locationCaption`. Params: `location`, `subtitle` (optional). ▸ *Status / Home:* **NEW**, in `viz` (composes `CategoryLabel`). The moment-format field that triggers it stays in `comic-episodes`; the `CaptionsDispatcher` (refactored in Phase A per §10.4) mounts it.

### 4.2 Ambient frame furniture primitives — Phase C

**Home: `packages/comic-episodes`.** The lab environment is episode-format-specific (Pipeline B); Pipeline A protocols are dialogue-only and have no use for furniture. Several furniture primitives need bespoke art. They build on the shared foundation (`@sa/motion`, viz motion hooks, house-style tokens) but are not promoted to `viz` unless another consumer (e.g. a future hud paper-summary format) needs them — and if promoted, must first be made SVG-asset-free.

**Furniture is NOT world props.** `@sa/render-remotion/src/worldProps.tsx` (consumed by `@sa/comic-primitives/NarrativeStage`) is a separate, static-per-scene vocabulary that powers the L2/L6 layers in `NarrativeStage`. Furniture primitives in this SOW are event-driven (per `furnitureEvents` in the moment-format) and live entirely inside `@sa/comic-episodes`. If a Phase C primitive feels like it overlaps with a world prop (e.g. a "DeskTerminal" worldProp vs a `terminal` furniture primitive), the furniture primitive's state-event model wins — the world prop variant is the dialogue-only fallback.

- **`whiteboard`** — wall-mounted writable surface. State: list of items; supports `write`, `underline`, `clear`, `circle`.
- **`terminal`** — desktop terminal window with cursor. State: log lines; supports `log`, `clear`, `prompt-blink`. Reuse `buildTypeTimings` from `@sa/render-remotion/viz` (verified: exported from `viz/utils.ts`, re-exported from `viz/index.ts`) rather than re-implementing typewriter mechanics.
- **`dashboard`** — small monitoring panel. State: 1–4 metrics; supports `tick`, `flash`, `alarm`.
- **`sticky-notes`** — bulletin board. State: list of notes; supports `add`, `remove`, `peel`.
- **`framed-poster`** — wall art. Static per-episode, selectable per-scene.
- **`plant`** — leaf motion + occasional sway. Overlaps §11 ambient props; resolved by §11 being the rendering engine and Phase C being the semantic placement.

Each furniture primitive has a `preset` mode (`lab-default` = whiteboard + terminal + plant + dashboard) producing the default-populated environment without per-moment authoring.

**Scope clarification:** "semantically-driven" furniture means furniture state is driven by authored `furnitureEvents` (§3.1), optionally speech-synced via `after: "word"`. It does **not** mean a content-inference engine reads dialogue and decides what to write. The whiteboard "filling as Rod speaks" is the author scheduling `write` events; the `PaperToEpisode` agent (Phase F) authors those events when it generates the episode. No inference component is in scope.

### 4.3 Notation primitives — Phase D

**Home: `@sa/render-remotion/viz/notation`.** The one exception is `paper-spine`, which stays in `comic-episodes`. The subpath itself is shipped (Decision 0001 — verified in source): `viz/notation/index.ts` (empty barrel), `viz/notation/katexOptions.ts` exporting `KATEX_OPTIONS` with the `\term` macro defined, and `viz/notation/README.md` explaining the subpath boundary all exist; the explicit `"./viz"` and `"./viz/notation"` entries are in `package.json`'s `exports` map (verified).

**Why a separate subpath, not the `viz` barrel.** `hud-sm-shorts` is an intended consumer of notation. But the notation primitives depend on KaTeX (§10.9), which carries JS weight (~280 KB minified / ~85 KB gzipped) plus woff2 font assets. If notation sat in the `viz` barrel, any consumer importing anything from `viz` — including dialogue-only comic episodes and notation-free hud shorts — would risk pulling KaTeX into its bundle. A dedicated subpath means `import { Equation } from "@sa/render-remotion/viz/notation"` is the only thing that pulls KaTeX; `import { BulletReveal } from "@sa/render-remotion/viz"` never does.

**`viz/index.ts` must never re-export from `viz/notation`.** Verified: the current barrel does not re-export. §11.2 recommends a comment-in-source guard at the top of `viz/index.ts` to make this discipline visible to anyone editing the barrel, until the `@sa/render-diagnostics` enforcement gate lands in Phase D.

The notation primitives must be SVG-asset-free (§10.9; KaTeX renders to HTML+CSS) and ship the two-driver `termStates` interface (§6A) so both consumer products can drive term emphasis from their own clocks.

- **`equation`** — LaTeX-rendered equation with term-addressable glyphs. Params: `latex` (terms wrapped in `\term{id}{glyphs}`, §6.5), `terms` (map of id → styling), `termStates` (declarative, §6A), `termTimeline` (optional self-contained reveal for non-IR consumers, §6A), `reveal` (all-at-once / left-to-right / term-by-term / at-mention). ▸ *Status / Home:* **NEW**, in `viz/notation`. Phase D implementation follows Decision 0001 §3.2.
- **`theorem-box`** — labeled styled callout matching arXiv conventions. Params: `kind` (theorem/lemma/corollary/proposition), `label`, `statement`. ▸ *Status / Home:* **NEW**, in `viz/notation`. Subsumes `lemma-box` via its `kind` param.
- **`definition-box`** — definition callout (the formal arXiv-style box; distinct from §4.1's lightweight `definition-card`). Params: `term`, `statement`. ▸ *Status / Home:* **NEW**, in `viz/notation`.
- **`algorithm`** — pseudocode with line numbers and step-through. Params: `lines`, `revealMode`, `highlightStep`. ▸ *Status / Home:* **NEW**, in `viz/notation`.
- **`proof-step`** — sequential argument reveal. Params: `steps`, `qedSymbol`. ▸ *Status / Home:* **NEW**, in `viz/notation`.
- **`notation-glossary`** — small persistent legend mapping symbols to meaning. Params: `entries`. ▸ *Status / Home:* **NEW**, in `viz/notation`.
- **`citation-pop`** — referenced result appears as a small card. Params: `reference`, `claim`. ▸ *Status / Home:* **NEW**, in `viz/notation`.
- **`paper-spine`** — persistent breadcrumb (`§3.2 Experiments`) shown small in a frame corner during a paper-walkthrough. Params: `path`, `position`. ▸ *Status / Home:* **NEW**, in `packages/comic-episodes` — a narrative-walkthrough device specific to the episode format. (`paper-spine` has no LaTeX dependency, so its placement is a format-specificity call, not a bundle-weight one.)

### 4.4 Diagram primitives via Motion Canvas — Phase E

Unchanged from Rev 8.

**Home: `packages/comic-episodes`** for the primitive definitions and moment-format wiring; the headless-render-and-cache orchestration extends `@sa/render-cli` (§5.3). Motion Canvas output is composited MP4 — a `<Video>` layer, not an SVG-asset import — so it does not violate the `viz` SVG-asset-free rule.

- **`axes-plot`** — line plot, scatter, or bar chart. Params: `data`, `kind`, `axes`, `reveal`.
- **`architecture-diagram`** — block-and-arrow diagram. Params: `nodes`, `edges`, `layout`. If labels need rendered math, reuse the §4.3 `equation` primitive's renderer from `@sa/render-remotion/viz/notation`.
- **`neuron-network`** — neural network visualization. Params: `layers`, `activations`, `weights`.
- **`data-table`** — results table with row-by-row reveal and column-highlight. Params: `columns`, `rows`, `highlight`.
- **`flowchart`** — decision flow. Params: `nodes`, `edges`, `kind`.
- **`stickered-figure`** — paper screenshot in StickerWrapper treatment. Params: `imagePath`, `rotation`, `highlight` (region + brass-glow), `pointer` (optional, anchored to a character).

---

## 5. Compiler extensions

The compiler is `comic-episodes`'s existing moment-format → stage-timeline IR pipeline, sitting on top of `@sa/episode-compiler` (the parse/validate/resolve/emit/debug stages plus the materialize stages 05.5–05.9). The compiler exposes a discriminated `StageEvent[]` plus a `CompiledEpisode` IR (`@sa/episode-ir`). The relevant scripts live in `packages/comic-episodes/src/render/`:

- `extract-ir.mjs` — moment-format `.md` → IR JSON. The primary entry point for new compiler passes in this SOW. **Verified**: already imports `arg` from `@sa/render-cli` (R2).
- `render.mjs` — IR JSON → Remotion render → `.mp4`. **Verified**: already imports `arg` / `flag` from `@sa/render-cli` (R2). The historical `render-v2.mjs` name does not appear in tree; references in older docs are stale.
- `preflight-audio.mjs` — validates audio assets referenced by the IR before render. Verified in tree.

New passes are written against `@sa/render-cli` and follow the same `arg` / `flag` pattern.

### 5.1 Parsing pipeline

The compiler gains a `parse-speech-terms` pass that:

1. Extracts `{id:display}` bindings from speech text.
2. Replaces them with `display` in the rendered text and caption.
3. Emits a `termBindings` map on the moment AST.
4. Validates that every bound id is referenced in at least one overlay's `terms` map (warning, not error).

It also gains a `parse-latex-terms` pass that scans `latex` fields for `\term{id}{...}` macros and validates that every macro id has a matching entry in that overlay's `terms` map (and vice versa — a `terms` entry with no macro is a warning).

Both passes are pure logic — React/Remotion-free, runnable under `tsx`/Node alongside `@sa/render-cli`.

### 5.2 Speech-event synchronization

Term-binding requires word-level timing alignment between speech text and TTS audio. The compiler:

1. Sends the displayed speech text to the existing TTS pipeline (`@sa/episode-compiler`'s stage 05.6 — Rime synthesis through `synthOrCache`).
2. Receives audio + word-level timestamps from stage 05.7 (Speechmatics forced alignment, populating `event.debug.align.wordTimings`).
3. For each term binding, computes the timestamp of the bound word.
4. Emits a `term-highlight` event at that timestamp in the `termEvents` track.

Furniture events with `after: "word"` follow the same mechanism. The renderer-side consumer is the new `TermEventsDispatcher` (§3.3) which transforms the per-frame view of `termEvents` into the `termStates` prop for the active notation overlay (§6A.2).

Check 7 in `@sa/render-diagnostics` already verifies materialized-IR alignment — duration is reported `measured` when every voice event carries a non-empty `debug.align.wordTimings`, `estimate-contaminated` otherwise. Term-binding builds on this existing verification.

### 5.3 Motion Canvas compositing

Unchanged from Rev 8.

Diagram primitives compile to Motion Canvas scene specs (TypeScript modules). The orchestration — generating scenes, invoking a headless renderer, caching by param hash — is render-job orchestration and extends `@sa/render-cli`. The compiler:

1. Generates a `.tsx` Motion Canvas scene per diagram instance, parameterized by primitive params.
2. Invokes Motion Canvas headless render to MP4 with transparent background — as a `@sa/render-cli` job.
3. Caches the rendered clip keyed by primitive params hash.
4. Embeds the clip as a `<Video>` layer at the layer position from `visual.layers.foreground`.

Cache invalidation is param-hash-based. House-style token changes that affect all diagrams trigger a full rebuild via `--rebuild-diagrams`. `@sa/render-cli` stays React/Remotion-free; the Motion Canvas renderer runs as a subprocess.

The Motion Canvas scene cache lives at the repo root under `.render-cache/comic-episodes/diagrams/` (mirroring the existing `.render-cache/` + `.episode-cache/` patterns; build artifacts do not live inside `packages/`). This is enforced by the `make hygiene-check` rule introduced in §10.10 (which Phase A ships).

### 5.4 Layer management

Unchanged from Rev 8. The compiler enforces layer ordering:

1. Ambient (drift fields, particles) — most behind.
2. Furniture (room contents).
3. Characters.
4. Overlays (text, notation).
5. Diagrams (composited foreground).
6. Camera frame effects (vignette, edge captions, paper-spine breadcrumb).

Notation and code overlays live on a stable layer that does not transform during camera moves like Ken Burns. The Pipeline B layer model is visible in `packages/comic-episodes/src/EpisodeComposition.tsx` — the comment block at the top of the file documents the exact stack (audio layer, stage layer wrapped in `CameraDispatcher`, stable overlay layer NOT camera-transformed, frame chrome layer). The new dispatchers from §3.3 slot into this existing stack: `OverlayDispatcher` and `TermEventsDispatcher` go in the stable overlay layer (above `CaptionsDispatcher`); `FurnitureDispatcher` goes in the stage layer inside `CameraDispatcher` (between `EnvironmentDispatcher` and `CharacterDispatcher`); `DiagramDispatcher` goes in the stable overlay layer (above the `OverlayDispatcher`'s notation primitives, so a diagram can sit on top of an equation).

Configurable per-overlay via `cameraBehavior: fixed | tracking`.

### 5.5 Ken Burns and named camera primitives

Unchanged from Rev 8. The Ken Burns micro-zoom becomes a named camera move alongside `push-in`, `pull-back`, `pan-right` (these are already wired in `packages/comic-episodes/src/dispatchers/CameraDispatcher.tsx` — verified). Params: `target` (which on-screen element to zoom toward), `duration`, `ease` (an `@sa/motion` easing — likely `easeOutQuint` from Decision 0002 for the entry, `easeInOutCubic` for the resolve).

---

## 6. Term-binding to speech (deep-dive)

Unchanged from Rev 8 except where noted.

### 6.1 Why it matters

Without term-binding, notation on screen and dialogue are two parallel tracks the viewer must mentally synchronize. Sponsor-grade technical content does that synchronization for the viewer — and the synchronization is the *visible signal* that the visualization and the narration are the same artifact.

### 6.2 Authoring example

```yaml
- id: explain-attention-01
  audio:
    kind: speech
    speaker: rod
    text: "Attention scores the {query:Q} against every {key:K}, then weighs the {value:V}."
  overlays:
    - id: attention-eq
      kind: equation
      latex: "\\text{Attention}(\\term{query}{Q}, \\term{key}{K}, \\term{value}{V}) = \\text{softmax}\\!\\left(\\frac{\\term{query}{Q}\\term{key}{K}^T}{\\sqrt{d_k}}\\right)\\term{value}{V}"
      terms:
        query: { color: insight }
        key:   { color: insight }
        value: { color: insight }
      position: mid-right
      size: lg
      reveal: at-mention
```

When this moment plays: the equation appears with `Q`, `K`, `V` glyphs rendered at `LAYER_OPACITY.equationInactive` (0.4, **verified** in `src/tokens/layers.ts`). As Rod speaks "query", every `\term{query}{...}` node brightens to `NOTATION_COLORS.equationHighlight` (which resolves to `colors.primary` — atomic orange — **verified** in `src/tokens/colors.ts`). As he speaks "key", `K` brightens; "value", `V`. After `TIMINGS_MS.termRestDelay` (80 ms, **verified** in `src/tokens/timings.ts`), each term eases back to its rest color via `NOTATION_COLORS.equationRest` (`colors.foreground`). Note `query` appears twice in the LaTeX — the `\term` macro makes both occurrences addressable and both brighten together, which a string-match approach could not do.

### 6.3 Reveal modes for `equation`

Unchanged from Rev 8. Four modes: `all-at-once`, `left-to-right`, `term-by-term`, `at-mention`.

### 6.4 Failure modes to handle

Unchanged from Rev 8. Four cases: term mentioned in speech but not in any overlay (compiler warning); term in overlay but never mentioned in speech (no warning, renders at rest styling); `\term` macro id with no `terms` entry or vice versa (compiler warning from `parse-latex-terms`); TTS word-alignment unavailable (fall back to estimated word timing; production renders require accurate alignment per `@sa/render-diagnostics` check 7).

### 6.5 The `\term` macro contract — verified in source

Bound terms in any `latex` field use the authored macro `\term{id}{glyphs}`. The macro is defined in `packages/render-remotion/src/viz/notation/katexOptions.ts` (**verified** — file present, exports `KATEX_OPTIONS: KatexOptions` with the `macros: { "\\term": "\\htmlClass{sa-term sa-term-#1}{#2}" }` body). It expands during KaTeX's parse phase to:

```latex
\term{loss}{L}   →   \htmlClass{sa-term sa-term-loss}{L}
```

…which KaTeX renders to:

```html
<span class="sa-term sa-term-loss">L</span>
```

`sa-term` is the universal hook (every term span in the document — `querySelectorAll('.sa-term')`). `sa-term-<id>` is the per-term hook. Repeated occurrences of the same term produce two spans with the same per-term class; both light up together via a single `querySelectorAll('.sa-term-query')` call. This is the load-bearing reason for using a macro rather than post-hoc string-matching against the `terms` map: see Decision 0001 §2.1.

The `parse-latex-terms` compiler pass (§5.1) validates that every `\term` macro id has a matching `terms` map entry and vice versa, before the primitive ever mounts.

The `strict: "ignore"` / `trust` predicate pair in `KATEX_OPTIONS` is what permits `\htmlClass` to pass through KaTeX's safety check. The trust predicate is narrowed to exactly that one command — `({ command }) => command === "\\htmlClass"` (**verified** in source) — every other trust-requiring command stays blocked.

---

## 6A. The term-state interface vs. its drivers

Unchanged from Rev 8 except for the driver-binding location.

### 6A.1 The interface

The shared `equation` primitive (and `theorem-box`, `notation-glossary`, any notation primitive with addressable terms) exposes term emphasis through declarative props, never through an embedded clock:

- **`termStates: Record<termId, "dim" | "rest" | "highlight">`** — the current visual state of every term. The primitive renders exactly what this map says, for the current frame. It does not know *why* a term is highlighted.
- **`termTimeline?: TermTimelineEntry[]`** — an optional, self-contained schedule (`{ termId, state, atMs }[]`) for consumers that have no external event stream. When provided, the primitive resolves `termStates` from this timeline against the current frame itself.

A consumer supplies either `termStates` (driven externally, per-frame) or `termTimeline` (self-contained). The primitive's term-state-to-color mapping (via `NOTATION_COLORS`), the rest-delay easing (via `TIMINGS_MS.termRestDelay`), and the `reveal` modes are all internal to the primitive and identical for every consumer.

### 6A.2 The two drivers

- **`comic-episodes` — the speech driver.** The compiler's `termEvents` IR track (§3.3) carries `term-highlight` events at TTS word timestamps (via stage 05.7's `wordTimings`). The new `TermEventsDispatcher` in `packages/comic-episodes/src/dispatchers/` reads the active `termEvents` for the current frame and produces the `termStates` map, passing it to the active notation overlay (mounted by `OverlayDispatcher`). The episode is speech-synced because the IR track is. The dispatcher slots into the stable overlay layer in `EpisodeComposition.tsx` (per §5.4 layer placement).
- **`hud-sm-shorts` — the scene-timing driver.** Hud has no IR, no TTS, no per-word audio timeline. A hud post that displays an equation supplies a `termTimeline` instead — terms light up on a fixed schedule as the post plays, driven by the same `useSceneFrame`/`useStagger` clock hud already uses for every other element (**verified**: `useSceneFrame` and `useStagger` are exported from `@sa/render-remotion/viz/motionHooks.ts`). No speech, no `termEvents`, no `comic-episodes` dependency.

Same primitive, same house style, same `\term` addressability, same reveal modes — two drivers.

### 6A.3 What this means for implementation order

Unchanged from Rev 8. Build the shared `equation` primitive (Phase D, `viz/notation`) driver-agnostic — it is finished and testable with `termTimeline` alone, before the `comic-episodes` `termEvents` adapter exists. Build and test the primitive against `termTimeline` (in the viz harness, §8.4), then build the `comic-episodes` `TermEventsDispatcher` → `termStates` adapter, then wire the speech driver. This ordering also satisfies §9.3's render-identical bar naturally — the hud path is proven before the episode path attempts to alter anything in `comic-episodes`.

---

## 7. The `PaperToEpisode` manager agent

Unchanged from Rev 8 except where noted. See Rev 8 §7 for the full description: a manager agent invoking a sequence of limbs (`QuackPaperFetch`, `LatexParser`, `PaperStructurizer`, `NarrativeMapper`, `DialogueGenerator`, `EquationExtractor` — which inserts the `\term` macros from §6.5, `FigureTranslator`, `MomentComposer`, `EpisodeValidator`). Each limb parses CLI args via `@sa/render-cli`. The narrative transformation phase produces the Mator-Rod-Quackster six-beat skeleton (Hook → Pivot → Build → Edge → Payoff → Resolution).

Rev 9 clarification: the existing episode-compiler diagnostics already use `@sa/render-cli`'s `levenshtein`/`closestMatch` for "unknown primitive `equaton` — did you mean `equation`?" suggestions (per Rev 8 §7.3). `EpisodeValidator` extends that surface; it does not introduce a new suggestion mechanism.

---

## 8. House-style spec (Phase A deliverable)

The token surface is shipped via Decision 0002 and verified in source. This section documents the surface that exists today; later phases consume it.

**Reconciliation note (Rev 9):** the four token modules and the barrel are confirmed in source. `viz/primitives.tsx` imports `colors` and `fonts` from `../tokens` (the barrel), NOT directly from `@sa/brand` (verified). The Cleanup R1 work guarantees the rest of the `@sa/motion` surface is the sole canonical source of easings. `easeOutQuint` is in `@sa/motion` (verified).

### 8.1 Token surface (shipped — verified)

**Typography:** `colors` and `fonts` are re-exported from `@sa/render-remotion/tokens/index.ts` (verified). The barrel re-exports them from `@sa/brand`. Sizes xs/sm/md/lg/xl per the brand surface.

**Colour tokens (`NOTATION_COLORS`).** Eight semantic aliases (**verified** in `src/tokens/colors.ts`):

| Notation token         | Brand value                          | Why                                       |
|------------------------|--------------------------------------|-------------------------------------------|
| `equationRest`         | `colors.foreground`                  | Default text colour for an equation.      |
| `equationDim`          | `colors.foregroundMuted`             | De-emphasised term while sibling glows.   |
| `equationHighlight`    | `colors.primary`                     | The term currently under attention.       |
| `theoremBorder`        | `colors.secondary`                   | Structural, not attention-grabbing.       |
| `definitionFill`       | `colors.card`                        | Recessed surface (cream).                 |
| `algorithmLineCurrent` | `colors.accent`                      | Brass highlight without overusing orange. |
| `terminalCursor`       | `colors.primary`                     | The active animating element.             |
| `dashboardAlert`       | `colors.terracotta`                  | Warmer alert tone than destructive red.   |

Recolouring rules: brand-level changes go in `@sa/brand/tokens.ts`; semantic-mapping changes go in `tokens/colors.ts` here. The two are deliberately separate so brand sweeps don't accidentally change semantics, and semantic refinements don't accidentally drift from brand.

**Motion timings (`TIMINGS_MS`).** Named easings in milliseconds, with `msToFrames(ms, fps)` for callers (**verified** in `src/tokens/timings.ts`):

| Name              | Duration | Pairs with curve | Intent                                       |
|-------------------|----------|------------------|----------------------------------------------|
| `entryConfident`  | 200 ms   | `easeOutQuint`   | Primitive arrives, asserts presence.         |
| `dwell`           | 400 ms   | (no curve)       | Hold at full presence.                       |
| `exitSoft`        | 150 ms   | `easeInOutCubic` | Soft departure before next primitive lands.  |
| `termRestDelay`   | 80 ms    | (no curve)       | Floor between repeated term highlights.      |

**Layer opacity (`LAYER_OPACITY`).** **Verified** in `src/tokens/layers.ts`:

| State              | Opacity | Used when                                          |
|--------------------|---------|----------------------------------------------------|
| `background`       | 1.0     | Static layer under everything.                     |
| `equationInactive` | 0.4     | Sibling equation while another is the focus.       |
| `equationActive`   | 1.0     | The equation currently being read.                 |
| `annotation`       | 0.9     | Arrows / callouts overlaid on an equation.         |

**Box styles (`BOX_STYLE`).** Numeric stroke widths and radii for theorem / definition / algorithm boxes; colour references are by NAME against `NOTATION_COLORS` (**verified** in `src/tokens/boxes.ts`). This is what lets a re-skin happen without touching the box primitives.

`definition-card` (§4.1) is the lightweight, transient sliding card; `definition-box` (§4.3) is the formal, persistent, arXiv-styled boxed definition. Different box styles, different lifetimes, both deliberately exist.

### 8.2 Acceptance for Phase A

The spec is acceptable when a third party can read it and consistently style a new primitive from scratch without consulting Rod. **Status: shipped via Decision 0002, verified.** The one refactored primitive (§9.1) — the `CaptionsDispatcher.tsx` refactor in `@sa/comic-episodes` — renders identically before and after when switching to token consumption. **Status: open (the one substantive remaining Phase A work item; see §10.4 for the file-specific target).**

### 8.3 The `--discovery` doc format (shipped via Decision 0003, verified)

Every primitive ships a sibling `<primitive>.discovery.md` file colocated with its source. Each doc has four fixed `H2` sections in order:

1. **`## What it is`** — one paragraph of behavioural description.
2. **`## When to use`** — usage guidance and explicit anti-patterns.
3. **`## Params`** — a table of props with type, default, and description.
4. **`## Composes with`** — composition guidance, host requirements, conflicts.

Adding sub-sections between them is fine; the audit checks only that the four required H2s appear.

The four existing primitives have conforming docs (verified by reading the four `.discovery.md` files).

A `discovery.manifest.json` file in `viz/` (and, when populated, `viz/notation/`) is the authoritative list of primitives that must have a discovery doc and at least one harness case. The current `viz/discovery.manifest.json` lists `BulletReveal`, `ValueCounter`, `QuotePull`, `CodeSnippet` (verified). Adding a primitive is a three-step action: add to the manifest, drop in a `.discovery.md`, register at least one harness case in `__harness__/index.ts`.

The `viz-discovery` CLI under `packages/render-cli/src/bin/` provides `--list` (human inspection) and `--audit` (CI gate, fails on any missing doc, missing section, zero harness cases, or orphan doc). Wired into the verify gate via `make viz-discovery-audit`. **Verify-in-tree**: the render-cli package source was not in the revision set; the CLI's presence is per Rev 8 §0.6.

### 8.4 Test deliverables — corpus and harness

Two **owned deliverables with deliberately different homes**:

**(a) Fixture protocols — under `content/episodes/`.** Regression fixtures for the moment-format grammar live where every other moment-format protocol lives: `content/episodes/`. Each fixture is a regular moment-format `.md` file with the `fixture-` filename prefix (e.g. `content/episodes/fixture-captions-coverage.md`). Its frontmatter `id` falls in the reserved `900`–`999` range so fixtures are visually distinct from production episodes in any sorted listing.

Content-collections excludes `fixture-*.md` from production builds (filename glob or `fixture: true` frontmatter flag; pinned in the §10.4 work). A fixture protocol never ships to the marketing site but is fully real input to the compiler and renderer — driven through the standard `extract-ir.mjs` + `render.mjs` pipeline via `@sa/render-diagnostics`'s render-driver.

Fixtures' job is to exercise the **grammar and the compiler**: the new moment fields (§3.1), term-binding syntax (§3.2), the IR tracks (§3.3), `furnitureEvents`, the `parse-speech-terms` / `parse-latex-terms` passes (§5.1), and the `comic-episodes` speech driver (§6A.2). Each grammar feature and each `comic-episodes`-homed primitive (furniture §4.2, diagrams §4.4, `paper-spine`) gets at least one fixture; major features get a minimal fixture plus one full-surface fixture. See §11.3 for the naming and exclusion conventions.

Fixture renders are captured into `$SA_MEDIA_ROOT/render-diagnostics/` by `@sa/render-diagnostics`. Phase A pins the `make fixture-capture episode=<stem>` and `make fixture-diff baseline=… checkpoint=…` Makefile entries for this workflow (these are part of the §10.10 cleanup deliverable). No committed baseline artifact lives in the repo — the §10.4 refactor needs only PR-internal before-vs-after comparison.

**(b) The viz primitive harness — `packages/render-remotion/src/viz/__harness__/` (shipped via Decision 0003, verified).** A product-neutral harness that renders a shared `viz` / `viz/notation` primitive directly from a props object — storybook-style — with no moment-format and no product context. Its job is to exercise the **shared primitives themselves**, including both §6A drivers: a harness case can pass an `equation` a `termTimeline` (the hud-style driver) or a pre-computed `termStates` map (the comic-episode-style driver) and assert the render.

**Verified shipped contents** (per source):
- `__harness__/root.tsx` — Remotion entry point, registers `HarnessRoot` with one Composition per case.
- `__harness__/index.ts` — `HARNESS_VIEWPORT` constant (1080×1080 @ 30fps) and `HARNESS_CASES` registry with 8 entries:
  - `bullet-reveal-short-list`, `bullet-reveal-long-list`
  - `value-counter-integer`, `value-counter-with-suffix`
  - `quote-pull-short`, `quote-pull-long`
  - `code-snippet-short-command`, `code-snippet-multiline`
- `__harness__/cases/<primitive>/<case>.tsx` — eight case files, each exporting a React component that mounts the primitive in an `AbsoluteFill` against `colors.background`.
- `__harness__/README.md` — onboarding doc for adding cases and primitives.

Every shared primitive (the four extended §4.1 primitives, the six new §4.1 primitives, and all §4.3 notation primitives) gets at least two harness cases — one minimal, one full-surface — plus, for notation primitives, one case per §6A driver. The four existing primitives already have their two cases each; Phase B adds two cases per new primitive; Phase D adds harness cases for notation primitives.

The harness lives inside `render-remotion` because it is package-internal test scaffolding consuming the package's own component API. A `make render-harness` target renders every harness case to a still grid. `viz-discovery --audit` enforces a `.discovery.md` plus ≥1 harness case for every manifest-listed primitive.

**Why the homes differ.** Protocols are content; they belong with content. Storybook-style harness cases are package-internal API tests; they belong with their package. The two test deliverables therefore live in different roots of the repo, and that asymmetry is correct, not a smell. The §10.10 cleanup deletes the empty `packages/comic-episodes/test-corpus/` scaffold created prematurely by Decision 0003 and forbids the pattern going forward.

The §9.3 render-identical bar is verified separately — by re-rendering actual pre-existing `comic-slides` protocol compositions, `comic-episodes` episode compositions, and `hud-sm-shorts` post compositions, using `@sa/render-diagnostics`. That bar covers compositions that existed before this SOW; fixtures cover new grammar features and the regression of subsequent refactors.

---

## 9. Acceptance criteria

### 9.1 Per-phase

- **Phase A — mostly shipped; specific items open.**
  - **Shipped and verified via Decisions 0001/0002/0003 and Cleanup R1/R2/R6** (per §0.6 status table): tokens module (4 files + barrel), `easeOutQuint` in `@sa/motion`, easings actually-moved to `@sa/motion`, `@sa/comic-episodes` render scripts actually-using `@sa/render-cli`, `--discovery` format pinned, viz harness with 8 cases for 4 primitives, `viz/notation` subpath stubbed with `KATEX_OPTIONS` and the `\term` macro, `package.json` `exports` updated, webpack font rule in `comic-episodes/remotion.config.ts`, KaTeX dependency pinned, `OutroSlide.tsx` adopts `Static*` adapters with `Omit<...Props, "animate">`.
  - **Open — substantive Phase A residuals (Rev 9):**

    **(1) The `CaptionsDispatcher.tsx` refactor.** File: `packages/comic-episodes/src/dispatchers/CaptionsDispatcher.tsx`. Current state (verified): imports `fonts` from `@sa/brand/fonts` and `colors` from `@sa/brand/colors` directly. Target state: imports `colors` and `fonts` from `@sa/render-remotion/tokens`. The refactor MUST be additionally accompanied by inspecting whether any caption-specific style values (`captionBg`, `captionText`, `navy`, `white`, `primary` — all currently referenced from `@sa/brand/colors`) need to be promoted to semantic tokens in `NOTATION_COLORS` or stay as direct brand references. Tentative answer: stay as direct brand references for now (they're not notation-specific), but route through the barrel for the single-source-of-truth discipline.

    **Verified via** a fixture protocol at `content/episodes/fixture-captions-coverage.md` exercising all three caption fields (`frameCaption`, `locationCaption`, `overlayText`), with before-and-after frame hashes captured by `@sa/render-diagnostics`. Because `CaptionsDispatcher.tsx` is `comic-episodes`-only (not shared `viz`), the render-identical bar applies only to `comic-episodes` for this refactor; the cross-product version of the bar applies as soon as a *shared* `viz` primitive is refactored.

    **(2) The §10.10 cleanup.** Delete `packages/comic-episodes/test-corpus/`. Add a `make hygiene-check` rule forbidding any `packages/*/test-corpus/`-shape path. Pin the `make fixture-capture episode=<stem>` and `make fixture-diff baseline=… checkpoint=…` Makefile entries that the §10.4 work consumes.

    **(3) The §11.2 comment-in-source guard** on `viz/index.ts` — a single comment block at the top of the file warning against `export * from "./notation"`.

    **(4) The §10.8 lint follow-up** — STRICT `parserOptions.project` entries for `@sa/motion` and `@sa/render-cli` tsconfigs, plus a Node-globals block for `@sa/render-cli`'s `.mjs` files. ~5-file slice; lands alongside (1).

    **(5) Rod decisions** — §10.6 cadence, §10.7 furniture/diagram placement. These do not block Phase B but do block Phase D start.

  - **§10.9 deliverables, per Decision 0001 §8 (seven items) — verified shipped (4-of-7), assumed shipped (3-of-7):**
    1. ✅ Decision 0001 (r2) filed and approved.
    2. ✅ `katex@^0.17.0` in `@sa/render-remotion`'s `dependencies` (verified in `package.json`).
    3. ✅ `viz/notation/` stubbed with `index.ts`, `katexOptions.ts`, `README.md` (verified).
    4. ✅ `render-remotion/package.json` `exports` map updated with explicit `"./viz"` and `"./viz/notation"` entries (verified).
    5. ✅ `comic-episodes/remotion.config.ts` woff2 font rule (verified — second `Config.overrideWebpackConfig` block).
    6. Assumed: `hud-sm-shorts/remotion.config.ts` parallel rule (per Rev 8 §0.6; source not in revision set).
    7. Assumed: Phase A `verify.sh` smoke-tests resolve `KATEX_OPTIONS` and render `\\term{x}{x}` to an HTML string containing `sa-term-x` (per Rev 8 §0.6).

- **Phase B:** ten text/overlay primitives available in `@sa/render-remotion/viz` (four extended, six new); each has a `.discovery.md` and ≥2 harness cases (the four existing ones already do; the six new ones add their own); episode 001 re-rendered with ≥3 new primitives integrated; visual diff reviewed and approved; every pre-existing `hud-sm-shorts`, `comic-slides`, and `comic-episodes` composition still renders identically (§9.3). The four extended primitives' new params are optional with behaviour-preserving defaults. The R6 additive-prop pattern (§0.5.3, §11.1) is the implementation template. The new `OverlayDispatcher` in `packages/comic-episodes/src/dispatchers/` consumes the IR's `overlays` track and mounts the appropriate `viz` primitive per overlay `kind`.

- **Phase C:** six furniture primitives implemented in `comic-episodes`; `lab-default` preset renders with whiteboard + terminal + plant + dashboard populated; authored `furnitureEvents` fire correctly synchronized to speech in test fixtures (per §8.4(a)); fixture protocols added; the new `FurnitureDispatcher` in `packages/comic-episodes/src/dispatchers/` slots into the stage layer in `EpisodeComposition.tsx` (per §5.4).

- **Phase D:** notation primitives implemented behind `@sa/render-remotion/viz/notation` (except `paper-spine` in `comic-episodes`); the `equation` primitive built driver-agnostic and verified against `termTimeline` first in the viz harness (§6A.3, §8.4); the `comic-episodes` `TermEventsDispatcher` built (consuming the `termEvents` track, producing the `termStates` prop for active notation overlays); term-binding compiler passes (`parse-speech-terms`, `parse-latex-terms`) pass 100% of fixture binding cases and run React/Remotion-free under `tsx`; equation with three bound terms renders correctly with all four reveal modes under both drivers; word-alignment via stage 05.7 (Speechmatics) integrated and exercised; the LaTeX engine and its font assets are confined to the `viz/notation` subpath (verified by `@sa/render-diagnostics`'s bundle-isolation check); harness cases and fixtures added.

  The `equation` primitive implementation follows Decision 0001 §3.2 — `useMemo(katex.renderToString)` for the once-per-`latex` HTML, `useLayoutEffect` with `querySelectorAll('[class*="sa-term-"]')` and direct `el.style` assignment for per-frame styling. No per-frame KaTeX re-renders. No React state churn on the term spans. The `TIMINGS_MS.termRestDelay` (80 ms — verified) is read from the house-style tokens module, not hard-coded in the primitive.

  Bundle-weight isolation is verified per Decision 0001 §6 and lives in `@sa/render-diagnostics` as a permanent versioned verify-gate, not a one-shot grep. The diagnostics CLI builds both `comic-episodes` and `hud-sm-shorts` in their pre-notation state, asserts the strings `katex` and KaTeX's signature class names (`mord`, `mrel`) do not appear in the resulting bundles, and fails the build otherwise. The positive-side property (that bundles consuming `viz/notation` do pick up KaTeX correctly) is covered implicitly by the harness and fixtures rendering notation correctly.

- **Phase E:** Motion Canvas compositing pipeline operational as a `@sa/render-cli` job type; six diagram primitives implemented; cache invalidation works; `--rebuild-diagrams` triggers a full rebuild; one full diagram-rich episode produced end-to-end; the diagram-cache lives under the repo-root `.render-cache/comic-episodes/diagrams/` (not inside `packages/`); fixtures added; the new `DiagramDispatcher` in `packages/comic-episodes/src/dispatchers/` mounts `<Video>` layers from the cache.

- **Phase F:** `PaperToEpisode` pipeline operational; `EquationExtractor` correctly inserts `\term` macros; produces a shippable draft for each of five test papers (list fixed at the start of Phase F); narrative transformation evaluated against Rod's manual edits to measure agent-vs-human delta.

### 9.2 End-to-end acceptance

Unchanged from Rev 8. Complete when: Rod gives `PaperToEpisode` an arXiv ID and Commander's Intent prompt, receives a draft episode YAML, makes ~30 minutes of dialogue edits, and ships a 5-minute episode visually polished enough to show an Anthropic developer-relations contact without apology.

### 9.3 Cross-cutting acceptance

Inherited from the Shared Package Extraction SOW, the Comic Package Split SOW, and the Cross-Package Sharing — Cleanup and Catch-Up SOW. All three bars are binding throughout. The render-identical bar covers **three** pre-existing render surfaces:

- **Render-identical for `@sa/comic-slides` (Pipeline A).** No change in this SOW may alter the output of pre-existing slide-format protocol renders. Episode 001 in three aspect ratios (1x1, 9x16, 4x5) is the canonical reference; `@sa/render-diagnostics` captures and diffs against the Phase 0 baseline. Any `viz` primitive change that touches code consumed by `comic-slides` is verified with a Pipeline A render-and-diff.
- **Render-identical for `@sa/comic-episodes` (Pipeline B).** Same bar applied to pre-existing moment-format episodes. New fields, new tracks, and new primitives are **additive only** — existing episode .md files must compile to the same IR and render the same .mp4 bytes (within tolerance) as before this SOW.
- **Render-identical for `hud-sm-shorts`.** No change to any pre-existing `hud-sm-shorts` composition. Verified by re-rendering the actual hud compositions, not a fragment pretending to be a hud post.
- The bar across all three is byte-identical where achievable; visually-identical with a justified, reviewed diff is the fallback for legitimate float-precision or font-hinting changes from token refactoring.
- **tsx-safety preserved.** `@sa/motion`, `@sa/render-cli`, the comic-* packages's non-Remotion code (compiler scripts, dispatchers as pure logic where applicable), and the new compiler passes built on them stay free of React/Remotion in their import graph and importable under `tsx`. A smoke test in the delivery's `verify.sh` asserts this. The standing R4 typecheck-gate (§0.5.3) also covers the `@sa/comic-primitives` ↔ `@sa/render-remotion/viz` boundary.
- **`viz` stays SVG-asset-free.** No new `viz` or `viz/notation` primitive imports a `.svg` asset file. (KaTeX's `woff2` fonts are a distinct, explicitly-accepted asset class scoped to `viz/notation`.)
- **Bundle-weight isolation.** A bundle that imports only from `@sa/render-remotion/viz` must not pull the LaTeX engine. Implementation per Decision 0001 §6: a CLI check in `@sa/render-diagnostics` builds both `comic-episodes` and `hud-sm-shorts` in their pre-notation state and grep-asserts the negative-side property against the resulting bundles. Wired into the Phase D verify gate and the standing pre-push diagnostic suite — not a one-shot Phase-D-closure check.
- **`make hygiene-check` passes.** The Comic Package Split established `packages/*/.render-cache/` as a forbidden pattern; the Motion Canvas diagram cache (§5.3) must live at the repo root, not under any package. The §10.10 cleanup extends `make hygiene-check` to also forbid `packages/*/test-corpus/`-shape paths (the corpus-correction rule).
- **No content artifacts inside `packages/`.** Per §10.10's correction: fixture protocols live in `content/episodes/`, never inside any `packages/*/test-corpus/`-style directory.
- **`viz/index.ts` does not re-export from `viz/notation`.** Enforced short-term by the §11.2 comment-in-source guard and code review on that file; enforced long-term by the bundle-weight isolation gate in `@sa/render-diagnostics` (Phase D).

---

## 10. Open questions and decisions needed from Rod

### 10.1 TTS word-alignment provider — RESOLVED

The audio pipeline's TTS + alignment providers (Rime for synthesis at stage 05.6, Speechmatics for forced alignment at stage 05.7) already expose word-level timestamps; `@sa/render-diagnostics` check 7 already verifies them. Term-binding builds on this existing surface. **No open decision; the SOW assumed an open question that the platform has since closed.**

### 10.2 Motion Canvas vs. TS-native-on-Remotion for diagrams

The SOW commits to Motion Canvas for diagram primitives because not-building is faster. **Decision needed:** confirm comfort with the compositing seam (Motion Canvas renders MP4 → embedded as `<Video>`, orchestrated as a `@sa/render-cli` job). The alternative is rebuilding in Remotion-native TS — slower, seamless. The argument for Motion Canvas is purely build-velocity.

### 10.3 Brand tokens beyond the existing palette — RESOLVED in Decision 0002

The `NOTATION_COLORS` aliases in `render-remotion/src/tokens/colors.ts` resolve through `@sa/brand`. The mapping is documented in §8.1 and verified in source. **No further input needed.**

### 10.4 Sticker treatment for paper screenshots

Unchanged from Rev 8. **Decision needed:** is Rod comfortable with sticker treatments appearing in some episodes, or a hard rule "no screenshots — redraw or omit"? The pipeline supports both; the question is policy.

**Rev 9 addition (the §10.4 refactor — distinct concern, same numbered slot for historical continuity):** The Phase A `CaptionsDispatcher.tsx` refactor target is now pinned. The file is `packages/comic-episodes/src/dispatchers/CaptionsDispatcher.tsx`. Current import lines (verified):

```tsx
import { fonts } from "@sa/brand/fonts";
import { colors } from "@sa/brand/colors";
```

Target import lines:

```tsx
import { colors, fonts } from "@sa/render-remotion/tokens";
```

The dispatcher today references `colors.captionBg`, `colors.captionText`, `colors.navy`, `colors.white`, `colors.primary`, and `colors.foreground`. These stay as direct brand references (re-exported via the tokens barrel) — they are not notation-specific and don't earn semantic aliases. The refactor is purely about routing through the single tokens barrel, not about reorganising the semantic-vs-direct color split.

**Verification:** the first fixture protocol (`content/episodes/fixture-captions-coverage.md`) exercises all three caption fields (`frameCaption`, `locationCaption`, `overlayText`). Captured into `$SA_MEDIA_ROOT/render-diagnostics/` via `make fixture-capture episode=fixture-captions-coverage`. Diffed via `make fixture-diff baseline=<pre-refactor> checkpoint=<post-refactor>` — expect zero diff.

### 10.5 Named easings — RESOLVED in Decision 0002

`easeOutQuint` shipped in `@sa/motion` (verified); pairs with `TIMINGS_MS.entryConfident` per §8.1. Cleanup R1 made `@sa/motion` the truly canonical source for the rest of the easing surface (verified). **No further input needed.**

### 10.6 Cadence assumption

This SOW assumes **~14–15 weeks** of focused execution remaining. Decisions 0001/0002/0003 plus the Cleanup SOW (R1–R6) have already absorbed roughly the first week; the six Phase A residuals listed in §9.1 Phase A are a few days more. **Decision needed:** is the remaining ~14 weeks of focused execution compatible with Why Your Agents Fail Office Hours running weekly and the Sovereign Agent Architectures v1 timeline? If not, which phases compress? Phase E compresses most easily (four diagram primitives instead of six). Phase F is hardest to compress — the narrative transformation layer is where most of the value lives. **This question is unanswered as of Revision 9 and should be resolved before Phase D starts.**

### 10.7 Primitive placement — resolved for text/overlay and notation, open for furniture/diagrams

**Resolved:** text/overlay primitives (§4.1) are shared, in `@sa/render-remotion/viz`. Notation primitives (§4.3) are shared, behind the new `@sa/render-remotion/viz/notation` subpath. `paper-spine` is the one notation-catalog exception (narrative-walkthrough-specific, `comic-episodes`).

**Still open:** furniture (§4.2) and diagram (§4.4) primitives are placed in `comic-episodes`. **Decision needed:** confirm, or, if Rod foresees a near-term hud need for them, decide to build SVG-asset-free in `viz` from the start. Furniture is very likely correctly placed (a hud short has no persistent lab room, and a Pipeline A protocol is dialogue-only). Diagrams are the more plausible future promotion — flag for revisit if hud's paper coverage deepens.

### 10.8 Deferred items from the extraction SOW

Small items the original extraction SOW left open. Status as of Revision 9:

- 🟡 `eslint.config.mjs` — partially updated. `TerminalCard` / `CodeSnippet` aliases acknowledged (Decision 0003-adjacent). Dead post-split globs corrected by the R5 cleanup work (per Rev 8: three `packages/animated-comic/**` patterns redirected to post-split successors). **Verify-in-tree** — the file was not in the revision set. **Still pending:** STRICT `parserOptions.project` entries for `@sa/motion` and `@sa/render-cli`'s tsconfigs, plus a Node-globals block for `@sa/render-cli`'s `.mjs` files. A ~5-file slice, no external context needed; can land alongside the `frameCaption` refactor.
- `hud-sm-shorts/tsconfig.json` — pre-existing `rootDir` editor warning. CLI typecheck green; editor-only. **Open, low priority.**
- `TerminalCard` / `CodeSnippet` consolidation — Phase B §4.1 folds this in (make `code-snippet` canonical, keep `TerminalCard` as a back-compat alias). **Tracked, lands with Phase B.**

### 10.9 LaTeX rendering engine — RESOLVED in Decision 0001 (r2)

KaTeX 0.17.0, scoped to `viz/notation`, `\term` macro for term-addressability. Decision 0001 is normative for implementation. **All Decision 0001 §8 items are shipped or assumed-per-Rev-8** (see §9.1 Phase A for the 4-shipped + 3-assumed breakdown). **No further input needed from Rod; the work is shipped.**

### 10.10 The Decision 0003 corpus-location correction — UPGRADED TO ACTION ITEM

Decision 0003 (§8.4 scaffolding) initially placed the moment-format test corpus at `packages/comic-episodes/test-corpus/`. That location was wrong by the repo's own conventions: protocols are content (they live in `content/`), generated IR is cache (it lives in `.episode-cache/`), and packages contain code plus package-internal test scaffolding (the viz harness counts — it tests a package's own components against the package's own API). A content-shaped test directory inside a package mixes the conventions and creates a duplication pressure (canonical source in the package, installed copy in `content/episodes/`) that is its own anti-pattern.

The corrected shape lives in §8.4(a) and the conventions in §11.3: fixture protocols are regular `content/episodes/fixture-*.md` files, content-collections filters them out of production builds, and `@sa/render-diagnostics` captures their renders into `$SA_MEDIA_ROOT/render-diagnostics/`. No repo location holds a long-lived corpus baseline yet; that question is deferred to a separate slice (subsequent fixtures may want it; Phase A's `frameCaption` refactor doesn't).

**Rev 9 upgrade — this is now a concrete Phase A deliverable, not a "non-blocking note":**

1. **Delete** `packages/comic-episodes/test-corpus/` (verified-present in tree; contains only a README scaffold and never received fixture entries).
2. **Add `make hygiene-check` rule** forbidding any `packages/*/test-corpus/`-shape path. The rule body is a `find packages -type d -name test-corpus | grep . && exit 1` shape; integrate into the existing pre-push gate that already forbids `packages/*/.render-cache/`.
3. **Pin Makefile entries** for the fixture workflow: `make fixture-capture episode=<stem>` (drives `@sa/render-diagnostics`'s capture path) and `make fixture-diff baseline=<dir> checkpoint=<dir>` (drives the diff path). The §10.4 `CaptionsDispatcher` refactor consumes these.

This Rev-9 upgrade is the only material substantive change from Rev 8 in §10. Everything else is verification or rewording.

---

## 11. Out-of-band notes for the implementing Claude

- This is post-v1. Do not start until v1 (the 6-week pipeline, episode 001 reproduction) is shipped and stable.
- **Three Decisions and three prior SOWs are hard prerequisites.** All are complete (with Rev 9 verifications noted in §0.5.3):
  - **Shared Package Extraction** — `@sa/motion`, `@sa/render-cli`, `@sa/render-remotion/viz`. Landed on `feat/52-shared-package`.
  - **Comic Package Split** — `@sa/comic-ids`, `@sa/comic-primitives`, `@sa/comic-slides`, `@sa/comic-episodes`. Landed on `feat/52-shared-package`.
  - **Cross-Package Sharing — Cleanup and Catch-Up (R1–R6)** — Landed on `feat/54-arxiv`. R1 (easings), R2 (render-cli adoption), R6 (decoration consolidation) verified in source. R4 (typecheck gate automation), R5 (eslint redirect) flagged verify-in-tree (§0.5.3).
  - **Decision 0001** — KaTeX 0.17.0 in `viz/notation`. Verified shipped.
  - **Decision 0002** — house-style tokens + `easeOutQuint`. Verified shipped.
  - **Decision 0003** — `.discovery.md` format, manifest, viz harness, `viz-discovery` CLI. Harness + docs + manifest verified shipped; CLI flagged verify-in-tree.
- **Mental model: `packages/animated-comic` no longer exists.** If you read older docs or internal comments that say "animated-comic," they refer to work that now lives in `@sa/comic-episodes` or `@sa/comic-slides`. The Makefile target names retain their historical `animated-comic-` prefix for compatibility with `@sa/render-diagnostics`.
- **The `comic-episodes` render scripts are `extract-ir.mjs` and `render.mjs`.** Verified. Not `render-v2.mjs`. Both files import `arg` / `flag` from `@sa/render-cli` (R2 verified); new compiler passes should follow the same pattern.
- **Dispatchers go in `packages/comic-episodes/src/dispatchers/`.** Verified pattern: 11 dispatchers already live there, each consuming one IR track. New tracks introduced by this SOW (`overlays`, `furniture`, `termEvents`, `diagrams`) get their own dispatchers following the same pattern. The composition stack lives in `packages/comic-episodes/src/EpisodeComposition.tsx` — the top-of-file comment block documents the exact layer ordering (§5.4).
- **Phase A is mostly shipped.** Do not begin Phase B before the five §0.6 "Open" items are closed (§10.4 frameCaption refactor + first fixture; §10.10 test-corpus cleanup + Makefile entries + hygiene-check rule; §10.6 cadence; §10.7 placement; §10.8 lint follow-up; §11.2 viz/index.ts guard comment). The §0.6 table is the live status surface.
- The pedagogical mandate is a checkable artifact: every primitive ships a `.discovery.md` (§8.3) and `viz-discovery --audit` enforces it against the §8.4 test coverage.
- The headless company doctrine applies. `PaperToEpisode` is a manager agent invoking limbs; not a single LLM call. Each limb is independently testable, single-purpose, parses CLI args via `@sa/render-cli`.
- Atomic Orange (`colors.primary`, exposed as `NOTATION_COLORS.equationHighlight`) is reserved for the insight treatment. Do not use it elsewhere.
- **The grammar must be backward-compatible across THREE pre-existing render surfaces.** Existing `comic-episodes` episodes, all pre-existing `comic-slides` protocol compositions, and all pre-existing `hud-sm-shorts` compositions must render unchanged. Verify with `@sa/render-diagnostics`'s capture-and-diff harness.
- **Cleanup R6's additive-prop pattern is the template for Phase B's "extend four" work.** R6 extended the shared `@sa/brand` decoration primitives (`Starburst`, `AtomicOrbital`, `NoiseOverlay`) the same shape Phase B will extend the four pre-existing `viz` primitives (`BulletReveal`, `ValueCounter`, `QuotePull`, `CodeSnippet`): every new prop is optional with a default that reproduces the previous look, and the corresponding `Static*` adapters in `packages/render-remotion/src/adapters.tsx` use `Omit<BrandProps, "animate">` (verified — see `adapters.tsx` declarations of `StaticStarburst` and `StaticAtomicOrbital`) so new shared-primitive props propagate to Remotion consumers without an adapter edit. Mirror that shape. The §9.3 render-identical bar holds by construction when you do. (R6 is in `@sa/brand`, not `viz` — the pattern is what transfers, not the primitives themselves.)
- **Notation primitives are shared, behind their own subpath.** They live at `@sa/render-remotion/viz/notation`, are SVG-asset-free, expose the §6A two-driver `termStates` interface, and confine the LaTeX engine to that subpath. Build them driver-agnostic, test against `termTimeline` first (in the viz harness), then wire the `comic-episodes` `TermEventsDispatcher`. Do not embed the IR or TTS dependency in the shared primitive, and do not put notation in the `viz` barrel.
- The two test deliverables are not the same thing. **Fixture protocols** live in `content/episodes/` and test the grammar and compiler end-to-end (§8.4(a), §10.10, §11.3). **The viz harness** lives in `packages/render-remotion/src/viz/__harness__/` and tests the shared primitives storybook-style (§8.4(b)). They have different homes for a reason — protocols are content, harness cases are package-internal API tests. The render-identical bar (§9.3) is verified against real pre-existing compositions in all three products, not fixtures.
- `@sa/motion` and `@sa/render-cli` must stay React/Remotion-free and tsx-importable. New compiler logic goes in `@sa/render-cli` or `comic-episodes`'s IR pipeline (`packages/comic-episodes/src/render/`) — never Remotion-rendering code in `render-cli`.
- New `viz` / `viz/notation` primitives must be SVG-asset-free. KaTeX's `woff2` fonts are a distinct accepted asset class scoped to `viz/notation`; the webpack config edits are already shipped (verified in `comic-episodes/remotion.config.ts`).
- **`worldProps.tsx` is NOT a viz primitive.** It lives at `@sa/render-remotion/src/worldProps.tsx` (the root of `@sa/render-remotion`, not under `viz/`) and is consumed by `NarrativeStage` in `@sa/comic-primitives`. It is the procedural-scene prop catalog (`AtomicTree`, `RetroHouse`, `OperatorDesk`, etc. — a large set, verified in source) that powers the L2/L6 layers in `NarrativeStage`. Out of scope for this SOW. If a Phase C furniture primitive (§4.2) feels overlapping with a world prop, the furniture primitive's event-driven state model wins — world props are static-per-scene.
- **Build artifacts and content fixtures must NOT land inside `packages/*/`.** `.render-cache/` and `.episode-cache/` live at the repo root, with a `make hygiene-check` target wired into the pre-push hook that fails if any `packages/*/.render-cache/` directory appears. The Motion Canvas diagram cache (§5.3) goes under `.render-cache/comic-episodes/diagrams/` at the repo root, not inside the package. Per §10.10's Rev-9 upgrade, the same principle extends to fixture content — protocols live in `content/episodes/`, not in a `packages/*/test-corpus/` directory, and `make hygiene-check` grows the rule to enforce this in the same slice as the §10.10 cleanup.
- **The first thing to verify before writing any Phase B/D/E code:** the three Rev-8-asserted-but-Rev-9-unverified items in §0.5.3 — the R4 verify-gate automation mechanism, the R5 eslint redirect, and the `viz-discovery` CLI. None block substantive work, but they're the kind of thing where a Phase B/D/E author would inadvertently lean on them being automated and get a surprise. Spend the 15 minutes to confirm each is real before relying on it.
- §10.2 (Motion Canvas), §10.4 (sticker policy — the Rev-8 question, NOT the Rev-9 refactor specification), §10.6 (cadence), and §10.7 (furniture/diagram placement) are the open items requiring Rod's input. §10.6 and §10.7 should be resolved before Phase D starts.

### 11.1 Delivery conventions to reuse

Unchanged from Rev 8. The Shared Package Extraction deliverable, the Comic Package Split deliverable, and the Cross-Package Sharing Cleanup deliverable established conventions this SOW's deliverables should match:

- **Single-directory tarball** — everything inside `payload/`; extracting at the repo root adds exactly one untracked entry.
- **`install.sh`** — phase-structured, idempotent, reversible (`<file>.bak` on first run only), fail-loud, network-free, deletes its own tarball on success. The Cleanup SOW added `sa_install_file`'s `cmp -s` short-circuit — re-running `--all` is a true no-op when files match.
- **`verify.sh` — always shipped**, even with supplements.
- **macOS-bash-3.2-safety.** Any `set -u` script that conditionally builds an array must use the `${arr[@]+"${arr[@]}"}` idiom for empty-array expansion.
- **Pre-flight scans must include string literals, not just imports.** Path constants like `COMIC_PACKAGE_REL` and `__dirname`-relative lookups don't appear in `import` statements; any new patcher that moves files must `grep` for string literals containing the moved names too.
- **`git rm -rf` leaves empty directory shells on disk.** A patcher that deletes a directory must follow `git rm -rf` with an `fs.rmSync` sweep, or idempotency checks will misfire on re-runs.
- **Two-strategy idempotency.** Patches where the replacement contains the anchor need `anchor.includes(replacement)`; patches where the anchor disappears need the inverse.
- **Lockfiles must be excluded from external-consumer scans.** `package-lock.json`, `yarn.lock`, `pnpm-lock.yaml` mention every workspace but aren't consumers.
- **For tsconfig path-entry patches, ship two trailing-comma variants.** JSONC tolerates trailing commas; one of two soft variants always matches.
- **Config edits are surgical and anchored.** Hand-tuned config files (`eslint.config.mjs`, the two products' webpack configs for the KaTeX font assets, `remotion.config.ts` files) are flagged for manual application.
- **New shared packages / subpaths** ship a `package.json` `exports`/`types` map entry — `viz/notation` has its explicit entries per Decision 0001 §4.2 (verified).
- **Acceptance bar:** every pre-existing composition across all three products renders identically before and after.

### 11.2 Implementation pointers for `viz/notation`

For the Claude assigned to implement the notation primitives, read in this order:

1. **Decision 0001 (r2) — the LaTeX engine memo.** Specifically §3 (macro + per-frame mechanics), §4 (subpath layout + `package.json` `exports` diff), §5 (webpack diffs for both consuming products), §6 (bundle isolation verification), §8 (Phase A acceptance checklist). This memo is normative; if it conflicts with anything in the SOW body, the memo wins on viz/notation matters.
2. **Decision 0002 — the house-style tokens memo.** `NOTATION_COLORS`, `TIMINGS_MS`, `LAYER_OPACITY`, `BOX_STYLE`. Every notation primitive's colours, motion timings, opacity transitions, and box geometry resolve through this module. Do not hard-code; do not duplicate.
3. **SOW §6A — the two-driver interface.** The `equation` primitive must accept either `termStates` (driver-supplied, per-frame) or `termTimeline` (self-contained). Build and test against `termTimeline` first — in the viz harness (§8.4), with no `comic-episodes` dependency — then build the `comic-episodes` `TermEventsDispatcher` adapter and wire the speech driver.
4. **SOW §4.3 — the notation primitive catalog.** Seven shared primitives go in `viz/notation` (Equation, TheoremBox, DefinitionBox, Algorithm, ProofStep, NotationGlossary, CitationPop) plus the one `comic-episodes`-only exception (`paper-spine`). Each ships a `.discovery.md` per §8.3 and ≥2 harness cases (plus, for notation primitives, one case per §6A driver) per §8.4(b).
5. **Verified `katexOptions.ts` exports.** The current `KATEX_OPTIONS` exports the `\term` macro (verified). Use this options object on every `katex.renderToString(latex, KATEX_OPTIONS)` call. Do not re-define the macro; do not narrow the trust predicate further than its current value (`({ command }) => command === "\\htmlClass"`).

Three loose ends specific to viz/notation that don't merit promotion into the body:

- **Hash length is `[hash:8]`.** Both consuming products' existing SVG file-loader rules use that hash length. The new woff2 rules adopt the same. Do not normalize the existing SVG rules while you are in the file; just match.
- **Webpack 5 `asset/resource` vs file-loader template syntax differ.** The existing SVG rules use file-loader and write `[name].[hash:8].[ext]` (a dot before `[ext]`). The new font rules use webpack 5's `asset/resource` type and write `[name].[hash:8][ext]` (no dot — `[ext]` already includes the leading dot in webpack 5's asset-module conventions). Verified in `comic-episodes/remotion.config.ts` — the file-loader SVG block uses `static/media/[name].[hash:8].[ext]`, the new font block uses `static/fonts/[name].[hash:8][ext]`. Both correct, the difference is not a typo.
- **`viz/index.ts` must never re-export from `viz/notation`.** Verified: the current barrel does not. **Rev-9 Phase-A action item:** add a one-line comment at the top of `viz/index.ts`:

  ```ts
  // DO NOT add `export * from "./notation"` here. Notation lives behind its own
  // subpath (@sa/render-remotion/viz/notation) precisely so KaTeX stays opt-in.
  // See SOW §4.3, §11.2; long-term enforcement via @sa/render-diagnostics.
  ```

  This is the §11.2 guard comment from §0.6 and §9.1 Phase A. Lands with the §10.4 work.

  A casual `export * from "./notation"` in the `viz` barrel would silently break the bundle-weight isolation invariant by promoting KaTeX into every bundle that imports any `viz` primitive — including dialogue-only episodes and notation-free hud posts. The `@sa/render-diagnostics` check is the long-term enforcement; code review on `viz/index.ts` is the short-term. The guard comment is the make-the-discipline-visible step.

### 11.3 Fixture conventions (per §10.10)

Conventions for fixture protocols, as introduced by the §10.4 frameCaption refactor and used by every subsequent grammar-feature slice:

- **Filename pattern:** `content/episodes/fixture-<descriptive-slug>.md`. The `fixture-` prefix is the load-bearing marker — content-collections filters on it, `@sa/render-diagnostics` ignores it for production rendering routines, and a human can grep for it. The descriptive slug names the feature being exercised (`fixture-captions-coverage`, `fixture-music-switch`, `fixture-term-binding-three-terms`, etc.).
- **Frontmatter `id`:** numeric string in the reserved `900`–`999` range. Production episode IDs occupy `001`–`099`. The numeric prefix is visible in `content/episodes/` directory listings sorted alphabetically, making fixtures easy to find and easy to leave alone.
- **Content-collections exclusion:** filter by filename prefix in the content-collections config so the marketing site never picks up a fixture. (The frontmatter `id` distinction is a sort-order convenience; the *exclusion* is on the filename so a missing-id fixture still gets filtered out correctly.)
- **Materialization deliberateness:** fixtures are usually hold-only audio so the materialization stages (translate, synth, align) are no-ops and the fixture is deterministic with zero API keys. Fixtures that *need* to exercise materialized speech (e.g. a term-binding fixture) explicitly opt in and document why.
- **`mood` deliberately absent.** Stage 05.9 (music-bed) auto-picks a track when `mood` is set; fixtures omit `mood` so no music event lands in the audioTimeline. Fixtures specifically testing the music-bed flow set `mood` and document the expected pick.
- **No baselines committed.** Fixture renders go to `$SA_MEDIA_ROOT/render-diagnostics/` and live for the duration of a PR's review. PR-internal before-vs-after comparison via `render-diagnostics diff` is the standing pattern. If a future slice needs a long-lived committed baseline (because the regression check should span multiple PRs), that's a separate slice with its own decision memo.
- **Fixture renders use ratio `1x1` by convention.** `@sa/render-diagnostics`' determinism probe uses `1x1` as the representative ratio to bound render cost; fixtures follow suit unless they're specifically testing a ratio-dependent feature.

Everything else — primitive catalog, two-driver interface, term-binding compiler passes, the corpus/harness split, the SVG-asset-free rule, the hash length, the version pin — is already specified in the SOW body, in the three Decisions, or in the prior extraction / split / cleanup SOWs. If something looks unspecified, search all five before assuming a gap; if it is genuinely unspecified, raise it as a question rather than inventing the answer.

---

**End of Revision 9.**

# SOW: Visual Grammar Extension for arXiv-Grade Episodes

**Revision 10 — Phase A is closed.** The five Rev 9 §9.1 Phase A residuals all shipped via the "SOW Visual Grammar Extension Rev 9 Phase A residuals" payload (the auto-applied installer ran clean; the manual hand-tuned configs were applied by Rod). The verify-in-tree items from Rev 9 §0.5.3 remain verify-in-tree — they did not block Phase A and do not block Phase B; they are flagged for the next implementing Claude to confirm in passing. **The four Rod-decision items (§10.2, §10.4 sticker policy, §10.6, §10.7) are now the substantive blocker** for any phase beyond a parallel start on Phase B. Rev 10 reframes them with explicit options and asks the next Claude to facilitate the conversation rather than guess Rod's answers.

**Sovereign Agents monorepo · `packages/comic-episodes` + `packages/comic-slides` + `packages/render-remotion` · Post-v1 §12–§14 consolidated**

---

## Revision history

- **Revisions 1–9** — see Revision 9 for the running summary. The short version: R1 extracted shared packages, R2 split the animated-comic monolith into the comic-* quartet, R3–R6 reconciled the SOW with the actual landed state and resolved Decisions 0001 (KaTeX in `viz/notation`), 0002 (house-style tokens + `easeOutQuint`), and 0003 (discovery doc format + viz harness + audit CLI). Rev 8 folded the Cross-Package Sharing Cleanup into Phase A status. Rev 9 verified Rev 8's foundation claims against rendered source, flagged three claims as verify-in-tree (R4 automation, R5 eslint redirect, viz-discovery CLI), and named the five remaining substantive Phase A residuals.
- **Revision 10 (this document)** — Phase A residuals all shipped via the Rev-9 Phase-A payload tarball. The five items closed:
  - **§10.4 `CaptionsDispatcher.tsx` imports refactor.** Pre-refactor imports (`fonts` from `@sa/brand/fonts` + `colors` from `@sa/brand/colors`) replaced with a single import from `@sa/render-remotion/tokens`. Dispatcher body unchanged. ✅ Auto-applied + verified.
  - **§11.2 `viz/index.ts` guard comment.** A multi-line comment block prepended to the top of `packages/render-remotion/src/viz/index.ts` warning against `export * from "./notation"`, citing SOW §4.3, §11.2, and the long-term enforcement plan via `@sa/render-diagnostics`. ✅ Auto-applied + verified.
  - **§10.10 test-corpus deletion.** `packages/comic-episodes/test-corpus/` removed from disk and from git (uses `git rm` when tracked, then `rm -rf` regardless). ✅ Auto-applied + verified.
  - **§10.10 Makefile additions + hygiene-check extension.** Existing `hygiene-check` rule extended to also forbid `packages/*/test-corpus/` and `packages/*/.episode-cache/` (in addition to the pre-existing `.render-cache` ban). New `fixture-capture` and `fixture-diff` targets pinned, calling `npx render-diagnostics capture --episode --ratio 1x1` and `npx render-diagnostics diff` respectively. The now-broken `render-corpus` target removed. ✅ Manual; applied by Rod.
  - **§10.8 lint follow-up.** STRICT `parserOptions.project` entries added for `@sa/render-cli` (the `@sa/motion` entry was confirmed present in tree before the patch). Node-globals block added for `@sa/render-cli`'s `.mjs` files. ✅ Manual; applied by Rod.
  - **§8.4(a) first fixture protocol.** `content/episodes/fixture-captions-coverage.md` installed as a template — id `900` (reserved 900-999 range per §11.3), 1x1 ratio, `audio.kind: hold` everywhere, no `mood` set, `fixture: true` flag. Exercises all three caption fields. ✅ Auto-applied; **the exact moment-format body schema is still TEMPLATE-status** — the next Claude should validate it parses against the live `@sa/episode-compiler` via `make episode-compile episode=fixture-captions-coverage` before treating it as a stable fixture.
- **Pre-refactor baseline NOT captured.** The §10.4 refactor was already applied when the §8.4(a) fixture landed; no pre-refactor frame hash exists. The post-refactor baseline (`make fixture-capture episode=fixture-captions-coverage`) is the *first* baseline; the next change to `CaptionsDispatcher.tsx` or the tokens barrel is the first opportunity to use the diff workflow. This is acceptable — the refactor was a single-source-of-truth rerouting through the tokens barrel; the barrel re-exports the same `colors` and `fonts` objects from `@sa/brand`, so byte-identical output is the structural prediction. If a diff materialises on the next change and the suspect is the §10.4 refactor, the rollback path is to read `packages/comic-episodes/src/dispatchers/CaptionsDispatcher.tsx.bak` (left in tree by the installer per the §11.1 reversibility convention).
- **Patch 05 (optional, deferred).** Explicit `./tokens` entry in `@sa/render-remotion`'s `package.json` exports map. Documented in the payload but not applied; the refactor works without it because the existing `./*` glob resolves `tokens` correctly. Apply when convenient. Status: still optional, not blocking anything.
- **Eslint stale globs noted.** When Rod shared `eslint.config.mjs` during Phase A close-out, two stale `packages/animated-comic/**` glob blocks were still present (Remotion-browser-globals block at one site, render-scripts-node-globals block at another), plus a stale `packages/animated-comic/src/compositions/helpers/characterKinematics.ts` reference in the barrel-consumers unsafe-rules block. The lint follow-up patch tailored for Rod redirected these to the post-split successors (`packages/comic-slides`, `packages/comic-episodes`, `packages/render-remotion`). This partially closes Rev 9's R5 verify-in-tree flag — the source-header migration (`// packages/comic-primitives/...`) is fully done in `@sa/comic-primitives`; the eslint glob redirect is now done. Whether *all* documentation references to `animated-comic` have been updated (READMEs, comment blocks elsewhere, docs/ folder) is still untested.
- **§10.2, §10.4 sticker policy, §10.6, §10.7 reframed with explicit options.** Rev 9 stated these as one-line decisions. Rev 10 names each decision's consequences and lays out 2-4 sensible options per item. The next Claude is asked to facilitate the discussion with Rod, not to pick.

Everything from Revision 9 not contradicted below is preserved. Where Rev 10 condenses Rev 9's text (notably §1–§9), the next Claude should read Rev 9 for the philosophical depth and Rev 10 for the operational picture.

---

## 0. Context (condensed — see Rev 9 §0 for full text)

The v1 animated-comic pipeline produces episodes with three characters talking in front of an atmospheric background. The grammar is sponsor-grade for dialogue but not yet sufficient to convert dense technical source material (arXiv papers, framework docs, code repositories) into episodes at the visual density needed for daily Kurzgesagt-tier output.

This SOW extends the moment-format grammar (Pipeline B, `@sa/comic-episodes`) with primitives for animated text/overlays, notation (LaTeX), ambient frame furniture, and diagrams, plus a term-binding mechanism that synchronises on-screen visual emphasis to specific words in spoken dialogue. The design constraint is the arXiv paper: if the grammar handles equations, theorems, algorithms, results tables, architecture diagrams, and citations as first-class primitives, it handles everything below that ceiling for free.

This is post-v1. Three prior SOWs are hard prerequisites (Shared Package Extraction, Comic Package Split, Cross-Package Sharing — Cleanup and Catch-Up R1–R6); all three are landed. Three Decisions are normative for implementation (Decision 0001 KaTeX-in-`viz/notation`, Decision 0002 house-style tokens + `easeOutQuint`, Decision 0003 discovery doc format + viz harness + audit CLI); all three are shipped.

### 0.5 Foundation already in place — verified status as of Rev 10

The three foundation pieces below were verified in source during Rev 9. Rev 10 adds the post-Phase-A residuals close-out.

**Shared Package Extraction (R1)** — `@sa/motion`, `@sa/render-cli`, `@sa/render-remotion/viz` all confirmed in source. `easeOutQuint` shipped. `comic-episodes` render scripts consume `@sa/render-cli`'s `arg`/`flag` (verified at the import line). The `viz/notation` subpath is stubbed with `KATEX_OPTIONS` exporting the `\term` macro per Decision 0001 (verified).

**Comic Package Split** — `@sa/comic-ids`, `@sa/comic-primitives`, `@sa/comic-slides`, `@sa/comic-episodes` all confirmed. The asymmetric DAG holds: `@sa/comic-episodes → @sa/comic-slides → @sa/comic-primitives → @sa/comic-ids`, with all four packages also depending on `@sa/render-remotion/viz`, `@sa/motion`, and `@sa/render-cli`. Two Remotion roots, two webpack bundles, two `remotion.config.ts` files. KaTeX woff2 font asset rule verified in `comic-episodes/remotion.config.ts`.

**Cross-Package Sharing — Cleanup and Catch-Up (R1–R6)** — R1 easings consolidation, R2 render-cli adoption, R6 decoration consolidation all verified in source. R3 (static SVG decoration audit) verified by R6's effect.

**Phase A residuals (Rev 9 §9.1 → Rev 10 close-out)** — all five shipped per the payload tarball and Rev 10 revision history above. The `CaptionsDispatcher.tsx` refactor, the `viz/index.ts` guard comment, the test-corpus deletion + Makefile additions + hygiene-check extension, the eslint follow-up STRICT-project entries, and the first fixture protocol (template-status pending schema validation) are all in tree.

### 0.5.3 Verify-in-tree items — unchanged from Rev 9

Three Rev 8 claims remain verify-in-tree as of Rev 10. None blocked Phase A. The next Claude should confirm each in passing before relying on it:

1. **R4 — the `@sa/comic-primitives` ↔ `@sa/render-remotion/viz` typecheck-gate automation mechanism.** Rev 8 said the gate "now runs on every install." Whether it runs from `install.sh`, `verify.sh`, or a CI step is unverified. The boundary works (a manual `Hairline`-import-then-typecheck succeeds); the automation surface is the question. Fastest verification: grep `install.sh` and `verify.sh` for the gate name; check CI yaml for a typecheck step that runs at the boundary.

2. **R5 — eslint redirect (partially verified by Rev 10).** Stale `packages/animated-comic/**` globs in `eslint.config.mjs` were redirected to post-split successors during Phase A close-out (per the Rev 10 revision history "Eslint stale globs noted" entry). Whether *all* documentation references in READMEs, comment blocks outside source files, and the `docs/` folder have been updated is still untested. The next Claude can run `grep -r "animated-comic" packages/ apps/ docs/ --include="*.md"` to scope the cleanup if needed.

3. **viz-discovery CLI.** The Makefile (verified during Phase A close-out) references `node packages/render-cli/src/bin/viz-discovery.mjs --audit` and `--list` in the `viz-discovery-audit` and `viz-discovery-list` targets. The CLI's *source* was not in the Rev 9 revision set and was not read during Phase A close-out. The next Claude should run `make viz-discovery-audit` once and read the source if any output is unexpected. The audit gate enforces `.discovery.md` presence and ≥1 harness case per manifest-listed primitive; if it fires green today, treat it as verified.

### 0.6 Phase A status as of Revision 10

All rows previously marked "Open" or "⏳" or "❌ Not done" in Rev 9 are now ✅. Rows previously marked "⚠ Verify-in-tree" remain so. The full Rev 9 table is preserved for traceability:

| § | Phase A deliverable | Rev 10 status |
|---|---|---|
| §0.5.1 | `easeOutQuint` added to `@sa/motion` | ✅ |
| §0.5.1 | Remaining easings actually-moved to `@sa/motion` | ✅ |
| §0.5.1 | `@sa/comic-episodes` render scripts use `@sa/render-cli` | ✅ |
| §0.5.1 | `@sa/comic-primitives` ↔ `@sa/render-remotion/viz` standing typecheck gate | ⚠ Verify-in-tree (unchanged) |
| §0.5.1 | `katex@^0.17.0` in `@sa/render-remotion`'s `dependencies` | ✅ |
| §4.3 / §10.9 | `viz/notation` subpath stubbed | ✅ |
| §4.3 / §10.9 | `render-remotion/package.json` `exports` map updated | ✅ |
| §10.9 | `comic-episodes/remotion.config.ts` woff2 rule | ✅ |
| §10.9 | `hud-sm-shorts/remotion.config.ts` woff2 rule | Assumed (per Rev 8) |
| §10.9 | `verify.sh` smoke test resolving `KATEX_OPTIONS` | Assumed (per Rev 8) |
| §8.1 / §10.3 | `NOTATION_COLORS` (8 semantic aliases) | ✅ |
| §8.1 / §10.5 | `TIMINGS_MS` + `msToFrames` | ✅ |
| §8.1 | `LAYER_OPACITY` | ✅ |
| §8.1 | `BOX_STYLE` | ✅ |
| §8.1 | `colors` + `fonts` re-exported from tokens barrel | ✅ |
| §8.3 | `--discovery` doc format pinned (four required H2s) | ✅ |
| §8.3 | `discovery.manifest.json` | ✅ |
| §8.3 | `viz-discovery` CLI with `--list` and `--audit` | ⚠ Verify-in-tree (unchanged) |
| §8.3 | `viz-discovery-audit` wired into verify gate | ⚠ Verify-in-tree (unchanged) |
| §8.4 | Viz primitive harness with 8 cases | ✅ |
| §8.4 | `.discovery.md` per existing primitive — 4/4 | ✅ |
| §10.8 | `eslint.config.mjs` glob redirects (R5) | ✅ (closed in Phase A close-out) |
| §10.8 | `@sa/motion` + `@sa/render-cli` STRICT-project eslint entries | ✅ (closed in Phase A close-out) |
| §10.10 | Empty `packages/comic-episodes/test-corpus/` removed | ✅ |
| §10.10 | `make hygiene-check` extended for test-corpus + episode-cache | ✅ |
| §10.10 | `make fixture-capture` + `make fixture-diff` Makefile entries | ✅ |
| §8.4 | First fixture protocol installed | ✅ (template status; see Rev 10 history note) |
| §9.1 Phase A | `CaptionsDispatcher.tsx` refactor with no render regression | ✅ (pre-refactor baseline not captured; see Rev 10 history) |
| §11.2 | Guard comment on `viz/index.ts` | ✅ |
| §10.6 | Cadence resolution | ⏳ Rod (see Rev 10 §10.6 reframe) |
| §10.7 | Furniture/diagram placement | ⏳ Rod (see Rev 10 §10.7 reframe) |
| §10.2 | Motion Canvas confirmation | ⏳ Rod (see Rev 10 §10.2 reframe) |
| §10.4 | Sticker policy | ⏳ Rod (see Rev 10 §10.4 reframe) |
| §10.8 | `TerminalCard` / `CodeSnippet` consolidation | Tracked for Phase B |

**Net Phase A status (Rev 10):** all engineering residuals shipped. The four Rod-decisions are the substantive blocker for Phase D start and partially for Phase B start (the §10.7 placement question affects whether furniture and diagrams build in shared `viz` or in `comic-episodes`). The three Rev-9 verify-in-tree items remain verify-in-tree but do not block work; the next Claude should confirm them in passing.

### 0.7 Next session entry point

The next implementing Claude has three legitimate starting points and should choose based on Rod's bandwidth and the Rod-decision answers:

**Path A — Facilitate the four Rod-decisions (§10).** The fastest unblock. Doing the conversation well — laying out the consequences of each option, asking the questions in §10 that will give Rod the data he needs to choose — opens Phase B, Phase D, *and* Phase E paths in one session. Recommended if Rod has 60-90 minutes of focused conversation bandwidth.

**Path B — Start Phase B (text/overlay primitives) in parallel.** Phase B extends four existing `viz` primitives (`BulletReveal`, `ValueCounter`, `QuotePull`, `CodeSnippet`) and adds six new ones, all in `@sa/render-remotion/viz`. None of the Rod-decisions block Phase B — text/overlay primitives are unambiguously shared, the token surface is stable, the additive-prop pattern (Cleanup R6) is the template, and the §9.3 render-identical bar is well-understood. Recommended if Rod wants to keep visible build velocity while the Rod-decisions percolate.

**Path C — Catch the three verify-in-tree items first.** R4 automation, R5 documentation cleanup, viz-discovery CLI source read. Probably 1-2 hours of work. Recommended if the next Claude wants to start from a fully-verified ground state before any new code lands. Not strictly necessary; the verify-in-tree items have been "working at the boundary level" since Rev 9 and didn't block Phase A.

**Recommendation:** Path A first if Rod is available; Path B if not. Don't start Phase D (notation) until §10.2 and §10.7 are resolved.

---

## 1. Scope (condensed — see Rev 9 §1 for full text)

### 1.1 In scope
- Extension of the moment-format grammar (`@sa/comic-episodes`) with new fields, new IR tracks, and term-binding syntax.
- A primitive catalog: animated text/overlays in shared `@sa/render-remotion/viz`; notation primitives in shared `@sa/render-remotion/viz/notation`; furniture and diagrams in `@sa/comic-episodes` (placement subject to §10.7).
- Compiler extensions in `@sa/comic-episodes/src/render/` and `@sa/episode-compiler`.
- The house-style spec — shipped via Decisions 0002/0003 (verified).
- Two test deliverables with deliberately different homes: fixture protocols in `content/episodes/` (test the grammar and compiler end-to-end), the viz harness in `packages/render-remotion/src/viz/__harness__/` (storybook-style API tests).
- The `PaperToEpisode` manager agent and its limbs.
- A `hud-sm-shorts` integration path for shared notation primitives.

### 1.2 Out of scope
- Character rendering, pose system, expression mechanics (§11 territory).
- Live-action / non-Remotion pipelines.
- Real-time interactive playback.
- Multilingual rendering.
- Audio mixing beyond what the existing pipeline produces.
- Re-architecting `@sa/motion` / `@sa/render-cli` / `@sa/render-remotion/viz` / the comic-* packages.
- New `hud-sm-shorts` formats.
- Notation in Pipeline A protocols.
- `worldProps.tsx` (the procedural-scene prop catalog at `@sa/render-remotion/src/worldProps.tsx`, separate vocabulary from furniture).
- Long-lived committed corpus baselines (PR-internal diff is sufficient for the foreseeable future).

---

## 2. Phasing (Rev 10 update)

**Phase A — CLOSED.** All engineering residuals shipped via the Rev-9 payload tarball. Four Rod-decisions remain (§10.2, §10.4 sticker, §10.6, §10.7); see §10 below.

**Phase B — Text/overlay primitive set (~2 weeks).** Ten core animated-text primitives in `@sa/render-remotion/viz`. Four exist (`BulletReveal`, `ValueCounter`, `QuotePull`, `CodeSnippet`) and are extended additively per the R6 pattern; six are new. Pure Remotion-native. **Not blocked by any Rod-decision.** This is the safest parallel start.

**Phase C — Ambient frame furniture (~2 weeks).** Whiteboard, terminal, dashboard, sticky-notes, framed-posters, plant. **Blocked by §10.7** for placement decision (default: `@sa/comic-episodes`).

**Phase D — Notation primitives + term-binding (~3.5 weeks).** Equation, theorem-box, definition-box, lemma-box, algorithm, proof-step, notation-glossary, citation-pop, paper-spine. Notation primitives shared at `@sa/render-remotion/viz/notation` (except `paper-spine` which stays `comic-episodes`). The KaTeX foundation is shipped (Decision 0001). **Blocked by §10.6** (cadence — Phase D is the longest phase, and Rod's other commitments determine whether it can run uninterrupted).

**Phase E — Diagram primitives via Motion Canvas (~3 weeks).** Axes/plots, architecture-diagram, neuron/network, data-table, comparison-bars, flowchart, stickered-figure. **Blocked by §10.2** (Motion Canvas vs Remotion-native) and §10.4 (sticker policy — affects `stickered-figure`).

**Phase F — `PaperToEpisode` agent (~3 weeks).** Manager agent with the §7 limb set. The narrative transformation step is where most of the value lives.

**Total: roughly 13–14 weeks** of focused work remaining (Phase A is now closed; the headline figure shifts down by the Phase A residuals time). §10.6 cadence reframe (§10 below) lays out the trade-off between elapsed weeks and weekly Office Hours cadence.

---

## 3. Grammar extension (unchanged from Rev 9 — see Rev 9 §3 for full text)

Summary: the moment-format gains `overlays[]`, `furnitureEvents[]`, `visual.layers`, and term-binding `{id:displayForm}` inline in speech. The IR gains `overlays`, `furniture`, `termEvents`, `diagrams` tracks. Each new track gets a new dispatcher under `packages/comic-episodes/src/dispatchers/` following the existing dispatcher-per-IR-track pattern (11 dispatchers already in tree). The new dispatchers: `OverlayDispatcher` (Phase B/D), `FurnitureDispatcher` (Phase C), `TermEventsDispatcher` (Phase D), `DiagramDispatcher` (Phase E).

## 4. Primitive catalog (unchanged from Rev 9 — see Rev 9 §4 for full text)

Summary by home:
- **`@sa/render-remotion/viz`** (shared): 10 text/overlay primitives (4 extended, 6 new) — Phase B.
- **`@sa/render-remotion/viz/notation`** (shared, behind subpath, KaTeX-scoped): 7 notation primitives — Phase D.
- **`@sa/comic-episodes`** (episode-specific): 6 furniture primitives + 1 notation primitive (`paper-spine`) + 6 diagram primitives — Phase C and Phase E.

The "behind own subpath" decision for notation primitives is load-bearing: it confines the KaTeX dependency (~280 KB minified / ~85 KB gzipped, plus woff2 fonts) to bundles that explicitly import from `viz/notation`. Verified discipline: `viz/index.ts` does not re-export from `viz/notation`, and the §11.2 guard comment (shipped in Phase A close-out) is the short-term enforcement; the long-term enforcement is the bundle-isolation gate in `@sa/render-diagnostics` (Phase D).

## 5. Compiler extensions (unchanged from Rev 9 — see Rev 9 §5 for full text)

Summary: the compiler gains `parse-speech-terms` (extracts `{id:display}` bindings from speech), `parse-latex-terms` (validates `\term{id}{glyphs}` macros), speech-event synchronization (TTS word timestamps from stage 05.7), Motion Canvas compositing orchestration (extends `@sa/render-cli` as a new job type), and layer management for the 6-layer compositor stack (ambient/furniture/characters/overlays/diagrams/frame-chrome).

## 6. Term-binding to speech (unchanged from Rev 9 — see Rev 9 §6 + §6A for full text)

Summary: speech text supports `{semanticId:displayForm}` bindings. LaTeX supports `\term{id}{glyphs}` macros that KaTeX expands to `<span class="sa-term sa-term-id">glyphs</span>`. The shared `equation` primitive exposes `termStates: Record<termId, "dim"|"rest"|"highlight">` (driven externally) OR `termTimeline: TermTimelineEntry[]` (self-contained). Two drivers: `comic-episodes` uses the IR's `termEvents` track via the new `TermEventsDispatcher`; `hud-sm-shorts` uses a fixed schedule via `termTimeline`. Same primitive, same house style, two drivers.

The `\term` macro is defined in `packages/render-remotion/src/viz/notation/katexOptions.ts` (verified). The `parse-latex-terms` compiler pass validates that every `\term` macro id has a matching `terms` map entry and vice versa.

## 7. The `PaperToEpisode` manager agent (unchanged from Rev 9 — see Rev 9 §7 + Rev 8 §7 for full text)

Summary: manager agent invoking limbs (`QuackPaperFetch`, `LatexParser`, `PaperStructurizer`, `NarrativeMapper`, `DialogueGenerator`, `EquationExtractor` — which inserts `\term` macros, `FigureTranslator`, `MomentComposer`, `EpisodeValidator`). Each limb parses CLI args via `@sa/render-cli`. Narrative transformation produces the Mator-Rod-Quackster six-beat skeleton (Hook → Pivot → Build → Edge → Payoff → Resolution).

## 8. House-style spec (shipped via Decisions 0002/0003 — see Rev 9 §8 for full text)

Summary of the token surface (all verified in source):

**`NOTATION_COLORS`** — 8 semantic aliases over `@sa/brand` (`equationRest`, `equationDim`, `equationHighlight`, `theoremBorder`, `definitionFill`, `algorithmLineCurrent`, `terminalCursor`, `dashboardAlert`).

**`TIMINGS_MS`** — `entryConfident` (200ms / `easeOutQuint`), `dwell` (400ms), `exitSoft` (150ms / `easeInOutCubic`), `termRestDelay` (80ms).

**`LAYER_OPACITY`** — `background` 1.0, `equationInactive` 0.4, `equationActive` 1.0, `annotation` 0.9.

**`BOX_STYLE`** — numeric stroke widths and radii; color references are by NAME against `NOTATION_COLORS` so re-skins don't touch the box primitives.

`colors` and `fonts` re-exported from the `tokens` barrel. After the Phase A §10.4 refactor, the canonical import path for both is `@sa/render-remotion/tokens` (verified in `CaptionsDispatcher.tsx`).

**`--discovery` doc format** — every primitive ships a `<primitive>.discovery.md` with four required H2s in order: `## What it is`, `## When to use`, `## Params`, `## Composes with`. `discovery.manifest.json` is the authoritative list of primitives that must have a doc and ≥1 harness case. `viz-discovery --audit` enforces.

**Viz harness** — `packages/render-remotion/src/viz/__harness__/` ships 8 cases (2 per existing primitive). Each primitive's harness cases live at `__harness__/cases/<primitive>/<case>.tsx`.

**Fixture protocols** — under `content/episodes/fixture-*.md`, frontmatter `id` in the 900-999 range, `fixture: true` flag, `audio.kind: hold` by default (deterministic, no API keys), `mood` deliberately absent (no music event), ratio `1x1` by convention. The first fixture (`fixture-captions-coverage`) is shipped as a template; the next Claude should validate its moment-format body against the live `@sa/episode-compiler` before treating it as a stable baseline.

## 9. Acceptance criteria (Rev 10 update — Phase A acceptance is now ✅)

### 9.1 Per-phase

- **Phase A — ✅ CLOSED.** All five Rev 9 residuals shipped. The pre-refactor baseline for the §10.4 refactor was not captured (refactor was applied during Phase A close-out); the post-refactor baseline is the first available capture point. The first fixture is template-status pending live-compiler validation.
- **Phase B / C / D / E / F** — unchanged from Rev 9 §9.1, see Rev 9 for the full acceptance criteria for each.

### 9.2 End-to-end acceptance
Unchanged from Rev 9. Complete when Rod can hand `PaperToEpisode` an arXiv ID and a Commander's Intent prompt, receive a draft episode YAML, make ~30 minutes of dialogue edits, and ship a 5-minute episode visually polished enough to show an Anthropic dev-rel contact without apology.

### 9.3 Cross-cutting acceptance
Unchanged from Rev 9. The §9.3 render-identical bar covers three pre-existing render surfaces (`comic-slides`, `comic-episodes`, `hud-sm-shorts`) and is byte-identical where achievable, visually-identical with justified diff as fallback. `viz` stays SVG-asset-free. Bundle-weight isolation verified by `@sa/render-diagnostics`. `make hygiene-check` passes (now extended for test-corpus per Phase A close-out). `viz/index.ts` does not re-export from `viz/notation` (guard comment shipped in Phase A close-out).

---

## 10. Rod-decisions — explicit options + facilitation notes for the next Claude

**To the next Claude:** the four items below are the substantive blocker for any meaningful progress beyond Phase B (and Phase B itself is unblocked, but starting Phase B without these decisions in flight means Phase B finishes and the project stalls). Your job in §10 is **not to pick** for Rod; it is to facilitate the conversation. Each item below has:

- **What's actually being decided** — the question stated in plain language, with the consequences of each direction.
- **Options** — 2-4 sensible directions with their trade-offs.
- **Questions to ask Rod** — what data you need from Rod to help him pick.
- **What you should NOT do** — common failure modes for this kind of conversation.

Run §10.2 and §10.7 together if possible (they couple — diagram placement depends on the Motion Canvas vs Remotion-native answer). Run §10.4 sticker policy independently (it's a brand/policy question, not a technical one). Run §10.6 last (it depends on knowing how much code the other three answers commit to).

### §10.2 — Motion Canvas vs Remotion-native for diagrams (Phase E)

**What's actually being decided.** Phase E builds six diagram primitives — axes/plots, architecture-diagrams, neuron-networks, data-tables, comparison-bars, flowcharts. The SOW currently commits to **Motion Canvas**: a separate animation library that renders each diagram instance to its own MP4 file, cached by param-hash, then embedded as a `<Video>` layer inside the Remotion render. The alternative is **Remotion-native**: build the diagram primitives in Remotion TS, same render pipeline as everything else.

This is NOT a question about `@sa/motion` (which is the easing/interpolation package, shipped, unchanged). The §10.2 question is specifically about the diagram rendering pipeline for Phase E. (My apologies for the confusion in a previous session — I conflated the two.)

**Options.**

- **(a) Motion Canvas (status quo SOW commitment).** Motion Canvas has mature primitives for plotting, force-directed layouts, mathematical illustrations. Headless render to MP4, cache by param-hash, embed as `<Video>`.
  - **Pro:** faster to build (you're consuming Motion Canvas's existing primitives, not re-implementing axes/scales/network layout). Probably saves 1-2 weeks of Phase E.
  - **Pro:** Motion Canvas has its own ecosystem and learning materials; if Rod ever wants someone else to author diagrams, the on-ramp exists.
  - **Con:** introduces a compositing seam. Each diagram is an opaque MP4 chunk to Remotion. It has its own clock, its own renderer, its own cache. You can't share frame-level state between the diagram and the rest of the scene.
  - **Con: critical for term-binding.** A diagram CANNOT participate in §6A term-binding under this model. If Rod says "the loss function L sits at the *origin* here" while pointing at an axes-plot, the origin label cannot light up at the word "origin" — because the diagram is an MP4, frozen at render time. Term-binding inside diagrams would require pre-baking every possible highlight state at cache time, which defeats the cache.

- **(b) Remotion-native.** Build the six diagram primitives in Remotion TS. Reuse `@sa/motion` for easings, reuse the existing viz `motionHooks` (`useStagger`, `useSceneFrame`), reuse the tokens module for styling.
  - **Pro:** seamless. Diagrams participate in term-binding. The §6A `termStates` interface applies to diagrams too (e.g. axes-plot points addressable by id, network nodes addressable by id).
  - **Pro:** single render pipeline. No cache layer to invalidate. No `<Video>` seam visible at render boundaries (e.g. no chance of a one-frame black flash at the MP4 boundary).
  - **Con:** slower to build. You're re-implementing scales, axes, force-directed layout, table layout. Probably adds 1-2 weeks to Phase E.
  - **Con:** more visual code in the Remotion bundle. (Probably modest — most of these primitives are HTML/SVG-via-React with simple math; not heavy.)

- **(c) Hybrid — promote the most-used 2-3 to Remotion-native, defer the rest.** Build `axes-plot` and `architecture-diagram` (the two that *most* benefit from term-binding) in Remotion. Use Motion Canvas for `neuron-network`, `data-table`, `comparison-bars`, `flowchart` (where term-binding matters less).
  - **Pro:** captures the biggest term-binding wins without paying full Remotion-native cost.
  - **Pro:** Phase E ships in the SOW's planned ~3 weeks rather than ~4-5.
  - **Con:** two pipelines in one phase, more glue code, more places for bugs to hide.
  - **Con:** the "most-used" judgment is a guess until you actually author episodes.

- **(d) Defer the decision. Build Phase C and Phase D first; pick Phase E's path based on what term-binding patterns actually emerge during Phase D.**
  - **Pro:** the answer becomes obvious after Phase D — you'll see whether term-binding inside dense visualisations is a constant authoring pattern or a rare flourish.
  - **Con:** you can't plan Phase E timeline confidently. Could stretch the project by 1-3 weeks.

**Questions to ask Rod.**

- *"In the arXiv-paper episodes you're imagining — when you're talking about, say, the attention mechanism, would you ever point at a specific neuron in a network diagram and want it to light up when you say its role-name? Or are diagrams 'context that sits in the corner' while the equation does the work?"* — this is the term-binding question, plain language.
- *"How much would it bother you if a diagram's clock and the scene's clock drift by, say, half a frame at edit boundaries?"* — gets at the compositing-seam aesthetic.
- *"For Phase E's six primitives, can you rank them by 'I will reach for this most often'?"* — opens path (c).

**What you should NOT do.**

- Don't push Rod toward Motion Canvas because it's faster. The SOW already does that; Rod has read it; Rod has paused on this. The pause is the data.
- Don't tell Rod "this is just an aesthetic decision." It is, but it's a *load-bearing* aesthetic — term-binding-in-diagrams is the kind of detail Anthropic dev-rel folks would notice and silently move on from if it's missing.
- Don't pick option (d) just because it's safest. Deferring has real cost — it stretches the project.

---

### §10.4 — Sticker policy for paper screenshots

**What's actually being decided.** Some Phase E primitives include `stickered-figure` — a paper screenshot rendered with the platform's "StickerWrapper" treatment (rotation, drop shadow, brass-glow on highlight, sticker-tape edges). The question is whether stickered screenshots are ever acceptable in episodes, OR whether all paper content must be redrawn natively (using the §4.4 diagram primitives — `axes-plot`, `architecture-diagram`, etc.).

This is NOT a question about the §10.4 captions refactor (which shipped in Phase A close-out). The two share a SOW section number for historical-continuity reasons; the captions refactor is `§10.4 — Rev 9 addition`; the sticker policy is `§10.4 — original Rev 8 question`. (Sorry for the awkwardness; we kept the numbering to avoid breaking cross-references in older docs.)

**Options.**

- **(a) Allow stickered screenshots. Use sparingly.** Paper screenshots show up as printed-paper artifacts glued to the frame. Drop-shadow, slight rotation, optional brass-glow highlight.
  - **Pro:** lets you reference real figures from real papers. "Here's Figure 3 from the original paper" is sometimes the right beat — when the figure itself is iconic and redrawing it would lose recognition.
  - **Pro:** cheaper authoring. Take a screenshot, drop it in.
  - **Con:** brand mismatch risk. The Nuclear Retro-Futurist 3D aesthetic vs a printed-paper screenshot is a tension; whether that tension feels deliberate (a sticker BREAKING the frame) or sloppy depends on execution.
  - **Con:** visual-density risk. A paper screenshot is a *lot* of information at once. The eye can't follow if the screenshot is on screen for less than ~3 seconds. Long-form screenshot use clashes with daily-cadence pacing.
  - **Con:** copyright surface. Showing someone else's figures literally is closer to "use" than redrawing.

- **(b) No screenshots, ever. All paper content gets redrawn native.** The Phase E diagram primitives carry the full visual load. Paper screenshots only appear as the corner-of-frame `paper-spine` breadcrumb (which shows §3.2 Experiments-style headers, not the figure content).
  - **Pro:** cleanest brand. Every visual is yours.
  - **Pro:** no copyright surface. No "is this fair use" question ever comes up.
  - **Pro:** forces the diagram primitives to be excellent — you can't fall back to a screenshot.
  - **Con:** more authoring work per episode. Every iconic figure has to be redrawn.
  - **Con:** loses iconic-recognition. "The original Transformer attention diagram" is a thing people *recognize* — redrawing it loses that.

- **(c) Stickers for context only — never as the focus.** Stickered screenshots may appear as part of the frame furniture (e.g. a paper on a desk in the background) but never as a focus primitive. The Phase E `stickered-figure` primitive is built but is gated to "background context" use; the foreground is always native.
  - **Pro:** keeps the recognition benefit (you can show the paper EXISTS without making it the visual).
  - **Pro:** copyright surface is smaller (background context use is closer to fair use than focus use).
  - **Con:** still has some copyright surface.
  - **Con:** more nuanced policy to enforce; the `PaperToEpisode` agent (Phase F) would need explicit "is this background or foreground?" reasoning.

- **(d) Decide based on the paper.** Some papers are iconic-figure-driven (Transformers, U-Net, ImageNet); some aren't (most theory papers). Allow stickers when the paper IS iconic; require redraw otherwise. Editorial judgment per-episode.
  - **Pro:** matches actual use case.
  - **Con:** policy is "Rod decides per episode," which means inconsistent output and no clear rule the agent can encode.

**Questions to ask Rod.**

- *"Imagine you've made an episode about Attention is All You Need. Show me, in your head, the moment where the attention equation appears. Is there a screenshot of the paper visible anywhere on screen? Where?"* — gets at the actual aesthetic intent.
- *"Would an Anthropic dev-rel contact see a stickered arXiv screenshot in one of your episodes and think 'this is sponsor-grade' or 'this feels like a YouTube reference video'?"* — gets at the brand-tier judgment.
- *"How important is iconic-figure recognition vs. brand purity?"* — gets at the trade-off.

**What you should NOT do.**

- Don't assume the answer is "no screenshots" just because that's cleaner. The pipeline exists; Rod paused on this; he's open.
- Don't assume the answer is "yes screenshots" just because Phase E will be cheaper. The brand-tier judgment is Rod's, not the SOW's.
- Don't conflate this with the §10.4 captions refactor (different question, same section number).

---

### §10.6 — Cadence

**What's actually being decided.** The SOW assumes ~13-14 weeks of focused execution remaining. Rod has Why Your Agents Fail Office Hours running weekly (a daily-cadence editorial commitment). Rod also has the Sovereign Agent Architectures v1 timeline. The question: can all three run in parallel, and if not, which compresses?

The reason this matters: a SOW that assumes ~14 weeks of focused execution and gets ~6 hours/week of actual time becomes a ~50-week project. That's not viable for the daily-cadence outcome the SOW is designed to enable. Better to know now whether the schedule needs to compress or stretch.

**Options.**

- **(a) Sequential. Pause Office Hours during SOW execution.** Office Hours goes dormant for 14 weeks. Resume after Phase F ships.
  - **Pro:** focused. SOW finishes in ~14 weeks.
  - **Con:** kills the weekly cadence. The audience either disperses or expects the new cadence; rebuilding momentum costs months.

- **(b) Parallel, context-switching. Office Hours = ~1 day/week. SOW = 4 days/week.** Probably stretches to 17-18 weeks.
  - **Pro:** keeps cadence.
  - **Con:** context-switching cost is real. Phase D in particular is deep work; one Office Hours week probably loses 1.5-2 days, not 1.
  - **Con:** Rod is doing both; can he context-switch without exhausting himself?

- **(c) Compress phases.** Drop Phase E from 6 diagram primitives to 4. Drop Phase F test paper count from 5 to 3. Maybe drop one furniture primitive (sticky-notes or dashboard). Saves ~2-3 weeks. Combined with (b) → ~15 weeks elapsed.
  - **Pro:** compromise option. Keeps cadence, doesn't stretch the timeline as much.
  - **Con:** the compressed phases ship with less coverage. May come back as Phase G work.

- **(d) Run Phase B and Phase D in parallel.** Both extend `viz`. If you can context-switch between text primitives and notation primitives, you save ~1-1.5 weeks elapsed.
  - **Pro:** captures real parallelism.
  - **Con:** only safe if Rod has bandwidth to context-switch between two phases AND also run Office Hours. Possibly too many threads.

- **(e) Accept the stretch.** 14 weeks focused = ~18-20 weeks actual with Office Hours. Plan accordingly.
  - **Pro:** honest.
  - **Con:** longest elapsed timeline.

**Questions to ask Rod.**

- *"For the Office Hours weeks during execution — is that ~1 day or ~2 days of your time per week?"* — sizes the parallel cost.
- *"How tight is the Sovereign Agent Architectures v1 timeline? Is there room for it to slip 4-6 weeks, or is it a fixed external commitment?"* — sizes the constraint.
- *"Which phase ships the most visible value — Phase B (better text), Phase C (lab environment), Phase D (real notation), or Phase F (the agent)?"* — informs which phase to protect from compression.
- *"If you had to pick: lose Phase E entirely (no diagrams), or stretch the whole timeline by 4 weeks. Which?"* — forcing question that surfaces priorities.

**What you should NOT do.**

- Don't propose pausing Office Hours unless Rod brings it up. The weekly editorial cadence is part of the company's positioning; pausing it isn't a project-management decision, it's a strategy decision.
- Don't over-engineer a Gantt chart. The granularity that matters is "which phases happen in what order, and what gets cut if it doesn't all fit."

---

### §10.7 — Furniture and diagram placement (Phase C, Phase E)

**What's actually being decided.** Furniture (whiteboard, terminal, dashboard, plant, sticky-notes, framed-poster) and diagrams (axes-plot, architecture-diagram, neuron-network, etc.) currently default to `@sa/comic-episodes`. The question: should they stay episode-only, or be promoted to shared `@sa/render-remotion/viz`?

The "shared" option means future `hud-sm-shorts` formats could use them. If `hud-sm-shorts` ever adds a "paper-summary" format (a 60-second post summarizing a paper, with diagram overlays), shared furniture and diagrams would already be there.

The cost of "shared": shared primitives must be SVG-asset-free (per §0.5.1's inherited constraint). That means furniture art is rendered procedurally / via inline SVG, not loaded as `.svg` asset files. Diagrams are mostly SVG-free already (charts and networks are typically procedural).

**Options.**

- **(a) Status quo. Both stay in `@sa/comic-episodes`.** Hud cannot use them.
  - **Pro:** cheapest. Furniture in particular has bespoke art that's easier to load as `.svg` files than to write inline.
  - **Pro:** matches actual current use case. Hud has no paper-summary format planned.
  - **Con:** if hud ever needs them, you pay the promotion cost later (and possibly under deadline pressure).

- **(b) Promote diagrams only. Furniture stays in `@sa/comic-episodes`.**
  - **Pro:** diagrams are mostly SVG-free anyway. Small extra cost.
  - **Pro:** if hud ever adds paper-summary, diagrams are ready.
  - **Pro:** furniture is genuinely format-specific (a hud short has no "lab room"), so leaving it episode-only is principled.
  - **Con:** still requires building diagrams to the shared bar (no SVG asset imports), which is mildly more constraining than episode-only.

- **(c) Promote both furniture AND diagrams.**
  - **Pro:** hud has full access if it ever wants them.
  - **Con:** furniture art constraint (no SVG assets) is expensive. Whiteboard, dashboard, sticky-notes are all bespoke art surfaces — building them procedurally is several days more work than loading SVG files.
  - **Con:** most hud shorts will never use furniture, so the work is speculative.

- **(d) Defer. Build furniture and diagrams in `comic-episodes` for Phase C/E. Promote later if a hud need actually materialises.**
  - **Pro:** avoids speculative work.
  - **Pro:** by the time hud needs them, you'll know which 2-3 primitives are actually useful (not all 6 furniture pieces will be).
  - **Con:** the promotion later is more expensive than building shared from the start, because you have to refactor away from SVG asset imports and re-test against the shared bar.

**Questions to ask Rod.**

- *"In the next 6 months — not the next 5 years, the next 6 months — do you see `hud-sm-shorts` doing a paper-summary format?"* — settles the diagram question.
- *"Forget format. Imagine a 60-second hud-sm-shorts post about a paper. Would you reach for a whiteboard background, or would it feel out of place?"* — settles the furniture question (likely "out of place").
- *"If diagrams cost 1 week more in Phase E to build SVG-asset-free, but in 6 months hud needs them, is that worth it?"* — sizes the trade-off.

**What you should NOT do.**

- Don't promote both speculatively just because "shared is better." Shared has real cost.
- Don't leave both in episodes just because "that's the default." The diagram-sharing decision in particular has real upside if hud-sm-shorts ever does paper coverage.

---

## 11. Out-of-band notes for the implementing Claude (Rev 10 update)

Sections §11, §11.1, §11.2 unchanged from Rev 9. Two additions:

### §11.4 — How to facilitate the Rod-decision discussions

The four Rod-decisions in §10 are not technical questions. They're product-direction questions where the SOW gives you the technical context. Your job is to surface that context and ask the questions that will give Rod the data he needs to choose.

**Order of operations.**

1. Run §10.4 sticker policy first. It's the most stand-alone (pure brand/policy, no technical dependencies). Getting one decision closed early builds momentum.
2. Run §10.2 (Motion Canvas vs Remotion-native) and §10.7 (furniture/diagram placement) together. They couple: if §10.2 lands on "Remotion-native," §10.7's "promote diagrams" option becomes cheap (you're already building them in Remotion). If §10.2 lands on "Motion Canvas," §10.7's "promote diagrams" option becomes more expensive (you'd be wrapping Motion Canvas output into a shared subpath, which is awkward).
3. Run §10.6 last. It depends on the answers to the first three (different answers commit to different amounts of code).

**Time budget.** §10.4 sticker policy: 15-20 minutes. §10.2 + §10.7 together: 30-40 minutes. §10.6 cadence: 15-25 minutes. Total: ~60-90 minutes if Rod is decisive; ~2 hours if Rod wants to think out loud.

**What to do when Rod hedges.** Some of these have legitimate "I want to defer" answers (especially §10.2 option (d)). Hedging is fine *as long as the consequence is named*. "Let's defer the Motion Canvas decision until after Phase D" is a real answer; "I'm not sure" is not. If Rod hedges, ask: "What would have to be true for you to be sure?" That surfaces the actual missing data.

**What to do when Rod has a strong opinion you find weak.** Push back once, on technical grounds, then drop it. Rod has context you don't have (audience reception, brand direction, what Anthropic dev-rel folks have said offline). If his answer is "no screenshots, ever" and you think (b) is over-restrictive — say so, give your reasoning, then defer to him. This is his project.

**What to do when Rod asks for your opinion.** Give it. The "don't influence me" framing in evenhanded-political-questions doesn't apply here; this is operational. If you have a view ("I'd pick Remotion-native because term-binding inside diagrams will be a constant authoring pattern"), state it. But mark it clearly as your opinion, not as a SOW recommendation.

### §11.5 — First moves for the next implementing Claude

If Rod chooses Path A (facilitate decisions): see §11.4.

If Rod chooses Path B (start Phase B): read Rev 9 §4.1, §8 (full text, since Rev 10 condensed it), §9.1 Phase B. Look at the four existing primitives' source (`packages/render-remotion/src/viz/primitives.tsx`) and their harness cases (`packages/render-remotion/src/viz/__harness__/cases/<primitive>/`). The R6 additive-prop pattern is the template — see `packages/render-remotion/src/adapters.tsx` for the `StaticStarburst` / `StaticAtomicOrbital` shape with `Omit<...Props, "animate">`. Pick one of the six new Phase B primitives to build first; `location-card` is a strong starter (already used by the now-refactored `CaptionsDispatcher`, so it's easy to test integration).

If Rod chooses Path C (verify the three verify-in-tree items first):
1. `grep -nr "viz-discovery" packages/ scripts/ Makefile` to find R4 automation.
2. `make viz-discovery-audit` to confirm the CLI works.
3. `grep -rn "animated-comic" packages/ apps/ docs/ --include="*.md" --include="*.ts" --include="*.tsx"` for stale references.

Whatever path: confirm Phase A close-out by running:
```
make hygiene-check       # should pass (with new test-corpus + episode-cache bans)
make fixture-capture episode=fixture-captions-coverage   # exercises the new Makefile target
```
If either fails, the Phase A close-out has a regression and that's the first thing to fix.

---

**End of Revision 10.**

**Carry-forward note.** Where Rev 10 condensed Rev 9's text (notably §1, §3-§8, §11.1-§11.3), Rev 9 remains the authoritative source for the philosophical depth. Rev 10 is the operational picture as of Phase A close-out.

# SOW: Visual Grammar Extension for arXiv-Grade Episodes

**Revision 11 — All four §10 Rod-decisions are now resolved.** §10.4 sticker policy locked as "anchor stickers allowed, native everywhere else"; §10.7 placement locked as a new `@sa/episode-visuals` package; §10.2 Motion Canvas locked as "typed Remotion-native primitives with Motion Canvas MP4 escape valve"; §10.6 cadence locked as "stretched calendar with parallel work where seams permit." Phase E is heavily restructured to absorb the new video-overlay and paper-anchor primitives, an expanded typed-diagram batch focused on GenAI/LLM/agents/embeddings, and the term-binding scope split (Things 1+3 in Phase E, Thing 2 in Phase F). The source audit performed during Rev 11 prep closes two of three Rev-9 verify-in-tree items, reframes the third, and acknowledges three shipped packages (`@sa/render-diagnostics`, `@sa/voice`, `@sa/office-hours-scenes`) that Rev 10 was silent on.

**Sovereign Agents monorepo · `packages/comic-episodes` + `packages/comic-slides` + `packages/render-remotion` + (new) `packages/episode-visuals` · Post-v1 §12–§14 consolidated**

---

## Revision history

- **Revisions 1–9** — see Revision 9 for the running summary. R1 extracted shared packages, R2 split the animated-comic monolith, R3–R6 reconciled with landed state and resolved Decisions 0001 (KaTeX in `viz/notation`), 0002 (house-style tokens + `easeOutQuint`), and 0003 (discovery doc format + viz harness + audit CLI).
- **Revision 10** — Phase A residuals closed via the Rev-9 payload tarball (CaptionsDispatcher refactor, viz/index.ts guard comment, test-corpus deletion, hygiene-check Makefile target, eslint STRICT entries, first fixture protocol). Open Rod-decisions §10.2, §10.4-sticker, §10.6, §10.7 reframed with explicit options.
- **Revision 11 (this document)** — Substantive changes:
  1. **§10 decisions all closed.** Decision rationale preserved in §10 as a traceability log (resolved decisions stay documented so a future Claude understands the why).
  2. **New package: `@sa/episode-visuals`.** Hosts paper-anchor primitives, video-overlay primitives, and typed diagram primitives. Mirrors the `@sa/comic-primitives` discipline (manifest-driven enforcement, harness corpus, viz-discovery audit).
  3. **Phase E restructured** into nine sub-phases (E.1 video-overlay, E.2 paper-anchor, E.3 diagram framework, E.4–E.9 six typed diagram primitives + compiler integration). The original "Phase E delivers a Motion Canvas adoption" framing is gone — Motion Canvas remains available as an escape valve for one-off animations, not as the primary diagram engine.
  4. **Term-binding scope split.** Phase E delivers Thing 1 (shared color tokens for `\term{...}`) and Thing 3 (caption-side highlighting via ASR word timing). Thing 2 (synchronous diagram-element animation tied to spoken terms) moves to Phase F.
  5. **§0.5 Foundation expanded.** Adds `@sa/render-diagnostics` (already shipped — the engine behind `fixture-capture` / `fixture-diff`), `@sa/voice` (already shipped — owns TTS, Speechmatics ASR adapter, episode manifest schema, voice loader), `@sa/office-hours-scenes` (already shipped — Friday show, real cadence data point).
  6. **Verify-in-tree triage.** Item #2 (R5 eslint redirect) and Item #3 (viz-discovery CLI presence) closed by source audit. Item #1 (R4 typecheck-gate automation) reframed: gate exists via `make verify` and pre-push hook; Rev 8's "runs on every install" claim was overstated.
  7. **Cadence framing concrete.** Stretched calendar ~16–18 weeks, with Phase B (text/overlay primitives) safe to run in parallel with the ongoing `@sa/office-hours-scenes` weekly show. Phase E.6 (code-with-annotation) flagged as a premium primitive requiring focused design time.
  8. **Recordings convention.** Live in `$SA_MEDIA_ROOT/recordings/{episode-slug}/*.mp4` per the existing media-vault pattern (`make link-media`). YAML never specifies paths — only semantic recording IDs that resolve by convention.
  9. **Code-with-annotation deferred to next session.** Rev 11 commits to building it as a premium Phase E.6 primitive but does not spec the detailed design (annotation arrow vocabulary, syntax highlighting library, language coverage, etc.). A separate focused session will spec it before E.6 implementation begins.

Everything from Rev 10 not contradicted below is preserved.

---

## 0. Context (condensed — see Rev 9 §0 for full text)

The v1 animated-comic pipeline produces episodes with three vector characters talking in front of an atmospheric background. The grammar is sponsor-grade for dialogue but not yet sufficient to convert dense technical source material (arXiv papers, framework docs, code repositories) into episodes at the visual density needed for daily Kurzgesagt-tier output at 70–80% of Kurzgesagt quality.

This SOW extends the moment-format grammar (Pipeline B, `@sa/comic-episodes`) with primitives for animated text/overlays, notation (LaTeX), ambient frame furniture, **paper-anchors (real screenshots used as recognition anchors only)**, **typed Remotion-native diagrams for GenAI/LLM/agent explainers**, **video overlays (Rod-the-human and Motion Canvas escape-valve MP4s, treated as sticker-cutout characters)**, and a term-binding mechanism that synchronises on-screen visual emphasis to specific words in spoken dialogue. The design constraint remains the arXiv paper: if the grammar handles equations, theorems, algorithms, results tables, architecture diagrams, and citations as first-class primitives, it handles everything below that ceiling for free.

This is post-v1. Three prior SOWs are hard prerequisites (Shared Package Extraction, Comic Package Split, Cross-Package Sharing — Cleanup and Catch-Up R1–R6); all three are landed. Three Decisions are normative for implementation (Decision 0001 KaTeX-in-`viz/notation`, Decision 0002 house-style tokens + `easeOutQuint`, Decision 0003 discovery doc format + viz harness + audit CLI); all three are shipped.

### 0.5 Foundation already in place — verified status as of Rev 11

**Shared Package Extraction (R1)** — `@sa/motion`, `@sa/render-cli`, `@sa/render-remotion/viz` all confirmed in source. `easeOutQuint` shipped. `comic-episodes` render scripts consume `@sa/render-cli`'s `arg`/`flag`. The `viz/notation` subpath is stubbed with `KATEX_OPTIONS` exporting the `\term` macro per Decision 0001.

**Comic Package Split** — `@sa/comic-ids`, `@sa/comic-primitives`, `@sa/comic-slides`, `@sa/comic-episodes` all confirmed. Asymmetric DAG holds. Two Remotion roots, two webpack bundles. KaTeX woff2 font asset rule verified in both `comic-episodes/remotion.config.ts` and `hud-sm-shorts/remotion.config.ts`.

**Cross-Package Sharing — Cleanup and Catch-Up (R1–R6)** — R1 easings consolidation, R2 render-cli adoption, R6 decoration consolidation all verified in source.

**Phase A residuals (Rev 9 §9.1 → Rev 10 close-out)** — all five shipped per the Rev-9 payload tarball.

**`@sa/render-diagnostics` (acknowledged in Rev 11)** — Shipped package with `capture` and `diff` subcommands. Powers the `fixture-capture` / `fixture-diff` Makefile targets. `sharp` dep for image diffing, dedicated CLI entry. Rev 11 keeps the SOW's treatment of this package as the future Phase D enforcer of the `viz` ↔ `viz/notation` bundle-isolation gate accurate; the package exists today, the gate-wiring is the not-yet-shipped Phase D work.

**`@sa/voice` (acknowledged in Rev 11)** — Shipped package, more complete than Rev 10 assumed. Owns: TTS adapters (Rime Arcana for narrative, ElevenLabs for character voice, mistv3 for hud-sm-shorts formats); ASR adapters (`LocalWhisperASR`, `SpeechmaticsASR`, `DeepgramASR` stub); the `EpisodeManifest` schema (audio nodes keyed by `slide{n}-p{i}-d{j}`, `audioTimeline` with `voice`/`bgm`/`ambient`/`sfx`/`typewriter` event types, `stageTimeline` with entrance/exit/variantSwitch/camera/ambientConfig tracks); the `useAudioSync` hook (returns `totalFrames` so scene duration is voice-driven, not vice versa); the `DialectTranslator` service (Nebius-backed conversion of human scripts into `rimeDialect` for TTS and `cleanDialect` for ASR/captions, with prompt-injection defenses and post-hoc validation); the voice loader that resolves character voice configs from `content/definitions/characters/<id>/voice.yaml`. **This is the home for the Phase E.1 video-overlay ASR integration** — see §4.

**`@sa/office-hours-scenes` (acknowledged in Rev 11)** — Shipped package powering the Friday Office Hours show. Real production cadence data point: the show is a weekly commitment, not aspiration. Material for the §10.6 cadence framing (parallel work is feasible because Office Hours and visual-grammar Phase B touch different packages — they don't compete for the same dispatchers, primitives, or render configs).

### 0.5.3 Verify-in-tree items — Rev 11 triage

Three Rev-8 claims were flagged as verify-in-tree in Rev 9. The Rev 11 source audit closes two and reframes the third:

1. **R4 — typecheck-gate automation between `@sa/comic-primitives` and `@sa/render-remotion/viz`. REFRAMED.** The gate exists: `make verify` runs `npm run typecheck -ws` across every workspace, which catches any boundary break. Rev 8's "runs on every install" was overstated. **The correct claim is: "runs on every `make verify` invocation and on every pre-push hook fire."** That's still a real gate; it just doesn't run on `npm install`. Rev 11 codifies this wording.

2. **R5 — eslint glob redirect from `animated-comic/**` to post-split packages. CLOSED (source-config level).** `eslint.config.mjs` references `packages/comic-slides`, `packages/comic-episodes`, `packages/render-remotion`, and `packages/comic-primitives` everywhere the audit could see. `@sa/motion` and `@sa/render-cli` are correctly in the STRICT project array. The source-header migration (`// packages/comic-primitives/...`) is done. **Remaining work, deferred as low-risk hygiene:** grep READMEs, `docs/`, and inline comments outside `eslint.config.mjs` for stale `animated-comic` references. Cheap to do during any future patch.

3. **`viz-discovery` CLI presence. CLOSED.** Fully present at `packages/render-cli/src/bin/viz-discovery.mjs`. Implements `--list` and `--audit` with manifest-driven enforcement (four required H2s per primitive, ≥1 harness case per listed primitive, orphan check for stray `.discovery.md` files). Production-grade.

---

## 1. Scope

### 1.1 In scope

- **Existing packages:** Compiler extensions in `@sa/comic-episodes/src/render/` and `@sa/episode-compiler`; primitive additions to `@sa/render-remotion/viz` (text-overlay primitives, Phase B); furniture additions stay TBD per the §10.7 decision below.
- **New package: `@sa/episode-visuals`.** Hosts (i) paper-anchor primitives, (ii) video-overlay primitives, (iii) typed Remotion-native diagram primitives. Follows the `@sa/comic-primitives` discipline: `discovery.manifest.json`, `__harness__/` with cases per listed primitive, viz-discovery audit integration.
- **House-style spec** — shipped via Decisions 0002/0003.
- **Test deliverables with deliberately different homes:** fixture protocols in `content/episodes/` (test grammar + compiler end-to-end via `@sa/render-diagnostics` capture/diff); the viz harness in `packages/render-remotion/src/viz/__harness__/` (storybook-style API tests).
- **The `PaperToEpisode` manager agent and its limbs.**
- **A `hud-sm-shorts` integration path for shared notation primitives** (KaTeX foundation shipped).
- **Recordings convention** under `$SA_MEDIA_ROOT/recordings/{episode-slug}/*.mp4` (see §11.5).

### 1.2 Out of scope

- Character rendering, pose system, expression mechanics (§11 territory).
- Live-action / non-Remotion pipelines.
- Real-time interactive playback.
- Multilingual rendering.
- Audio mixing beyond what `@sa/voice` already produces.
- Re-architecting `@sa/motion` / `@sa/render-cli` / `@sa/render-remotion/viz` / the comic-* packages / `@sa/voice`.
- New `hud-sm-shorts` formats.
- Notation in Pipeline A protocols.
- `worldProps.tsx` (procedural-scene prop catalog).
- Long-lived committed corpus baselines.
- **A custom diagram-DSL compiler** (TikZ-to-Motion-Canvas was considered and rejected as months of work; revisit only if the typed-primitive library becomes unmaintainable).

---

## 2. Phasing (Rev 11)

**Phase A — CLOSED.** All engineering residuals shipped via the Rev-9 payload tarball. Four Rod-decisions resolved in Rev 11 §10.

**Phase B — Text/overlay primitive set (~2 weeks). UNBLOCKED.** Ten core animated-text primitives in `@sa/render-remotion/viz`. Four exist (`BulletReveal`, `ValueCounter`, `QuotePull`, `CodeSnippet`) and are extended additively per the R6 pattern; six are new. Pure Remotion-native. **Safe to run in parallel with ongoing Office Hours work.**

**Phase C — Ambient frame furniture (~2 weeks). UNBLOCKED via §10.7.** Whiteboard, terminal, dashboard, sticky-notes, framed-posters, plant. Lives in **`@sa/episode-visuals/furniture/`** (per §10.7 decision — see §10).

**Phase D — Notation primitives + term-binding scaffolding (~3.5 weeks). UNBLOCKED via §10.6.** Equation, theorem-box, definition-box, lemma-box, algorithm, proof-step, notation-glossary, citation-pop, paper-spine. Notation primitives shared at `@sa/render-remotion/viz/notation` (except `paper-spine` which stays in `@sa/comic-episodes`). KaTeX foundation shipped (Decision 0001). **Term-binding Thing 1 (shared color tokens) and Thing 3 (caption-side highlighting via ASR word timing) ship here.** Thing 2 (synchronous diagram-element animation tied to spoken terms) moves to Phase F.

**Phase E — Visuals package: anchors, video overlays, typed diagrams (~6 weeks). UNBLOCKED via §10.2, §10.4-sticker, §10.7.** Heavily restructured from Rev 10's flat "diagrams via Motion Canvas" framing. See §4 below for the full sub-phase breakdown (E.1–E.9).

**Phase F — `PaperToEpisode` agent + term-binding Thing 2 (~4 weeks).** Manager agent with the §7 limb set, *plus* the synchronous diagram-element animation work moved from Phase D. Adds ~1 week to the original Phase F scope.

**Total: roughly 16–18 weeks of focused calendar time**, accepting that Office Hours runs in parallel throughout. Phase B and Phase C can interleave (different file trees). Phases D, E, F are sequential — Phase E depends on Phase D's term-binding scaffolding being in place for the eventual Thing 2 work, and Phase F depends on E for the diagram corpus it animates against.

---

## 3. The new package: `@sa/episode-visuals`

### 3.1 Why a new package

`@sa/comic-primitives` is already character-focused (`StickerWrapper` applied to vector characters, motion primitives for character kinematics). Furniture, paper-anchors, video overlays, and diagrams are a structurally distinct visual category with their own discovery manifest, harness corpus, and Phase F authoring discipline. Mixing them into `@sa/comic-primitives` would mean one package's `discovery.manifest.json` lists two unrelated vocabularies and one README has to explain both. The new package keeps the boundaries clean.

`@sa/render-remotion` was the other candidate; it was rejected because the package is already large and these primitives are unrelated to its current responsibilities (atmospherics, brand tokens, KaTeX/notation foundation, render-side living backgrounds).

### 3.2 Contents

```
packages/episode-visuals/
  src/
    anchors/           paper-anchor primitive (consumes @sa/image branded-screenshot)
    overlays/          video-overlay primitive (sticker-cutout MP4s — Rod-human + Motion Canvas escape-valve)
    diagrams/          typed Remotion-native diagram primitives (GenAI/LLM focus)
    furniture/         ambient frame furniture (Phase C)
    __harness__/       discovery cases per listed primitive
    index.ts           public surface, with the same "no `export * from './notation'`" discipline as viz/index.ts
  discovery.manifest.json
  package.json
  tsconfig.json
  README.md
```

### 3.3 Dependency contract

- **May depend on:** `@sa/motion`, `@sa/comic-ids`, `@sa/render-remotion/viz`, `@sa/render-remotion/tokens`, `@sa/voice` (for the video-overlay → ASR integration via `EpisodeManifest`/`AudioEvent`), `@sa/image` (for paper-anchor — `branded-screenshot` produces the static PNG that gets sticker-wrapped at render time), `katex`.
- **May NOT depend on:** `@sa/comic-slides`, `@sa/comic-episodes`, `@sa/comic-primitives`. The DAG keeps `@sa/episode-visuals` upstream of consumers, parallel to `@sa/comic-primitives`. Both packages are composed *into* `@sa/comic-episodes` slide/moment dispatchers, not into each other.

### 3.4 Discovery and harness discipline

Same rules as `@sa/render-remotion/viz`:
- Every primitive listed in `discovery.manifest.json` has a `.discovery.md` with the four required H2 sections.
- Every primitive has at least one harness case under `__harness__/`.
- `viz-discovery --audit` is extended to read this manifest in addition to the existing one (or the CLI is generalized to take a `--package=` flag; either is acceptable as long as `make hygiene-check` covers both).

---

## 4. Phase E sub-phasing

### E.1 — `videoOverlay` primitive (~1 week)

A new top-level moment field `videoOverlays: VideoOverlay[]`, structurally parallel to `characters: Character[]`. Shares the grid-position and size vocabulary. Adds `shape` (sticker-treatment cutout: rectangle / rounded-rect / circle / hexagon / sticker-card-tilted, all inheriting the brass-glow + drop-shadow vocabulary from `StickerWrapper`).

Audio routing: a new `audio.kind: video-passthrough` references the overlay by ID and carries the script text for caption + duration estimation. The compiler validates exactly one of `audio.text` / `audio.video-passthrough` / `audio.voiceOnly` / `audio.hold` is set per moment.

Speechmatics integration goes through `@sa/voice`'s existing `SpeechmaticsASR` adapter (already shipped). The compiler stage that today calls `LocalWhisperASR` / `SpeechmaticsASR` for TTS-generated character audio is extended to accept MP4 input — the adapter already takes raw audio buffer; the new path extracts the audio track from the MP4 (via ffmpeg) and feeds it through unchanged. **No new ASR infrastructure.** The `EpisodeManifest` schema grows a new `AudioEvent` event type (`type: "video"`) parallel to `voice`/`bgm`/etc.

Dev-loop fallback: when the MP4 doesn't exist yet, the compiler estimates duration from the script text (~350ms/word + punctuation pauses), emits a compiler warning (`L`-level — render proceeds, captions will be wrong until the MP4 lands), and writes a `.placeholder` marker next to the expected MP4 path so the author sees a clear "drop your MP4 here" affordance.

Caching: ASR results cached to `{recording-name}.asr.json` co-located with the MP4. Cache mtime check vs MP4 mtime; mismatch triggers re-ASR.

**Acceptance:** a fixture episode with a single `videoOverlay` (round-cutout Rod-human, sticker-styled, at `bottom-right` size `md`, audio-passthrough) compiles, runs ASR via Speechmatics, produces correct captions, and renders byte-deterministically.

### E.2 — `paper-anchor` primitive (~3 days)

Wraps `@sa/image`'s existing `branded-screenshot` capability for arXiv URLs specifically. Good defaults: target the paper title block via element selector, padding, sticker-treatment drop-shadow. The compiler resolves `paper-anchor: { source: "arxiv-url-or-pdf" }` at content-gen time (not render time — these are static assets stored under `$SA_MEDIA_ROOT/anchors/`), then drops the PNG into a `StickerWrapper` at the requested grid position.

**Acceptance:** a fixture episode references the *Attention is All You Need* paper via arXiv URL; the compiler captures the title block once, caches it, drops it at `top-right size sm` as an anchor sticker, never appears in any explanatory moment. **The sticker policy from §10.4 is enforced:** the primitive accepts `source:` (URL or PDF) but its discovery doc names — explicitly and prescriptively — the two valid use cases (cover/thumbnail; recognition anchor introducing a paper). Use of `paper-anchor` outside those contexts is a manual-review item for the Phase F agent.

### E.3 — Typed-diagram framework (~4 days)

Before building the six diagram primitives, ship the shared infrastructure they all use:

- **Base interface** `DiagramPrimitive<TProps>` extending the existing primitive contract (frame-clock subscription, manifest registration, harness convention).
- **Term-binding scaffolding** consuming `@sa/render-remotion/viz/notation/katexOptions.ts`'s `\term` macro and `tokens/colors.ts`'s `NOTATION_COLORS`. Any diagram label written as `\term{query}` resolves to `NOTATION_COLORS.query` styling and gets a `data-term="query"` attribute on its rendered DOM node. (This is Term-Binding Thing 1: shared visual identity. It costs nothing at runtime and unlocks Thing 2 in Phase F by giving the synchronous animation work concrete DOM hooks to target.)
- **Animation tokens** in `tokens/diagramTimings.ts`: standardised `build`, `reveal`, `hold`, `unbuild` durations so the six primitives don't each invent their own.
- **Harness pattern** for diagrams specifically — diagrams are visually complex, so the harness convention includes a "neutral-state" capture (no animation, t=hold) alongside any in-motion captures.

### E.4–E.9 — Six typed diagram primitives, one per sub-phase (~3.5 weeks total)

Built sequentially. Each ships independently; the agent gets new vocabulary as we go. Order is by leverage:

- **E.4 attention-pattern (~5 days).** Token grid with attention heatmap, animated head/layer reveal, multi-head visualization mode. The transformer-explainer foundation. Term-binding to `\term{query}`, `\term{key}`, `\term{value}` so when the narration mentions any of these the matching grid axis lights up.
- **E.5 vector-embedding-space (~4 days).** 2D/3D dots with colored clusters, labels, animated cluster-formation, optional cosine-similarity overlay between two named points. RAG, embeddings, semantic-search foundation.
- **E.6 code-with-annotation (~7 days, premium).** Marked as premium per Rod's emphasis. The detailed design — annotation arrow vocabulary, syntax highlighting library choice (Shiki vs Prism vs Highlight.js; bundle size; theme integration), language coverage priority (TypeScript / Python / bash / JSON; then Rust / Go), line-by-line reveal vs all-at-once vs diff mode, term-binding integration (`\term{await}` in narration highlights the matching `await` keyword in code), terminal-output simulation mode, prompt+response display mode for API showcases, font choice — **deferred to a focused next-session design conversation.** Rev 11 commits to building this with extra care; the next SOW revision will spec the design before E.6 implementation begins.
- **E.7 sequence-flow (~4 days).** Step-through with state highlighting. Use cases: LLM inference walkthroughs, agent decision loops, beam search, tool-calling traces.
- **E.8 concept-map (~3 days).** Boxes-and-arrows for architecture diagrams. Memory layers, RAG pipelines, agent topology, function-calling chains.
- **E.9 probability-distribution (~3 days).** Animated bar chart for next-token logits. Sampling, temperature, top-k visualisation. Companion piece to E.7.

The six are deliberately chosen for GenAI/LLM/agents/embeddings — Rod's explicit focus. Generic primitives like `neural-network` or `bar/line-chart` were dropped because (i) "transformer-shaped" subsumes "neural network" for our content and is better-served by attention-pattern + concept-map together, (ii) recharts is already available and one-off chart needs don't justify a typed primitive.

### E-compile — Compiler integration (~1 week, runs in parallel with E.4–E.9)

IR schema additions: `videoOverlays` field, `paper-anchor` primitive type, six diagram primitive types each with their own typed props schema, the new `audio.kind: video-passthrough` discriminator. Moment validator extensions. Fixture corpus additions (one episode per major primitive — paper-anchor, video-overlay, each diagram). `@sa/render-diagnostics` capture/diff baselines for each.

---

## 5. Term-binding model (concrete, not abstract)

Three distinct things have been conflated as "term-binding" in prior revisions. Rev 11 separates them:

**Thing 1 — Shared visual identity for the same concept across captions and diagrams.** When "query vector" appears in a caption, it's typeset in `NOTATION_COLORS.query` and bold-italic. The same term as a diagram node label is typeset the same way. Pure styling tokens, no timing, no events. **Already mostly done** — `tokens/colors.ts` has the 8 notation aliases verified in Phase A. Phase D wires the caption renderer to consume them; Phase E.3 wires the diagram framework to consume them. Both Motion Canvas MP4s and Remotion-native diagrams can participate (Motion Canvas projects import the tokens from `@sa/render-remotion/tokens` at build time; their TypeScript still gets the right hex values).

**Thing 2 — Synchronous diagram-element animation tied to spoken terms.** When Rod says "the **query** vector," the corresponding node in the on-screen diagram pulses or fades in at the exact frame the word is spoken. Requires: (a) the script to tag terms with `\term{query}`, (b) the audio timeline to know *when* each term is spoken (word-level ASR alignment — already available via `@sa/voice`'s Speechmatics adapter and the `EpisodeManifest.audioTimeline`), (c) diagram primitives that subscribe to "term spoken at frame N" events. **Moves to Phase F.** It's the kind of polish that's better as a second pass after we know which diagrams actually ship and which terms recur often enough to deserve binding.

**Thing 3 — Caption-side highlighting only.** Same as Thing 2 but only the caption highlights, the diagram is static. This is what most explainer channels actually do. **Ships in Phase D** because it needs the same ASR word-timing that Phase E.1 needs anyway, but doesn't need the diagram-side event subscription. Captions consume the existing `EpisodeManifest.nodes[*].wordTimings` and apply `NOTATION_COLORS` styling on the matching word.

**Constraint:** Motion Canvas MP4s are constrained from Thing 3 because their captions are baked into the video. They can still participate in Thing 1 (shared color tokens, no timing needed). Anything in an episode that does pedagogical work via word-level synchronization must be a typed Remotion-native primitive, not a Motion Canvas MP4. The author rule is: "If the visual participates in term-binding, build it native. If it's a one-off animation that doesn't bind to spoken terms, Motion Canvas → MP4 → videoOverlay is fine."

---

## 6. The Phase E author loop

Codifying the rule from the §10.2 decision as visible discipline:

1. Author needs a visual for the next moment.
2. Author checks `@sa/episode-visuals/diagrams/` (and `furniture/`, `anchors/`, `overlays/`) for an existing primitive that fits.
3. **If a primitive exists and fits** — use it. Author fills the typed YAML schema; agent in Phase F also operates at this level.
4. **If no primitive fits but the visual is recurring (used or likely-to-be-used in ≥2 episodes)** — author builds a new typed primitive, adds it to the manifest + harness, ships it, *then* generates the episode.
5. **If the visual is genuinely one-off and bespoke** — author builds it in Motion Canvas, renders to MP4, drops it in via `videoOverlay`. No term-binding allowed (Thing 2/3 ineligible). If the same Motion Canvas MP4 ends up reused twice across episodes, *that* is the signal to promote it to a typed primitive.

The discipline keeps the typed-primitive vocabulary growing in a useful direction — primitives only graduate from "Motion Canvas one-off" to "typed `@sa/episode-visuals` primitive" when there's evidence the pattern is recurring.

---

## 7. PaperToEpisode agent (Phase F)

Largely preserved from Rev 10's §7 framing. Manager agent + limbs:

- **Paper-ingestion limb** — parse arXiv PDF, extract structure (sections, equations, theorems, figures, references).
- **Narrative-transformation limb** — apply the Rod=theory / Mator=implementation / Quackster=edge-case role mapping. This is where most of the agent's value lives. Output: a sequence of moments, characters, and explicit primitive selections from `@sa/episode-visuals/` + `@sa/render-remotion/viz`.
- **Visual-selection limb** — given the narrative beats, pick typed primitives from the available vocabulary. Enforces the §10.4 sticker policy: `paper-anchor` allowed for recognition/anchor moments, native diagrams everywhere else. Enforces the Phase E author loop: missing primitives surface as "needs new typed primitive" tickets rather than silently fall back to Motion Canvas.
- **Term-binding limb (new in Rev 11)** — implements term-binding Thing 2. Given the narrative + the selected diagram primitives, identifies which `\term{...}` macros in captions correspond to which named elements in which diagrams, emits the synchronous-animation timeline that the Phase E.3 framework subscribes to.
- **Validation limb** — runs the existing compiler diagnostics, ASR alignment, and fixture-diff against a baseline render. Failures surface as concrete action items, not silent regressions.

---

## 8. Acceptance criteria (Rev 11 deltas only — see Rev 9 §8 for the rest)

- **Phase E.1 (videoOverlay).** A fixture episode with a single round-cutout Rod-human overlay (`@sa/voice` Speechmatics path) renders byte-deterministically; ASR cache hit on re-render; placeholder warning fires when MP4 is missing.
- **Phase E.2 (paper-anchor).** A fixture episode anchoring *Attention is All You Need* via arXiv URL captures, caches under `$SA_MEDIA_ROOT/anchors/`, renders byte-deterministically; second render reuses the cached PNG (no network).
- **Phase E.3 (diagram framework).** Three primitives from the E.4–E.9 batch each pass viz-discovery audit against `@sa/episode-visuals/discovery.manifest.json`. Harness cases include neutral-state and animated-state captures.
- **Phase E.6 (code-with-annotation).** Premium acceptance: at least three sample episodes (one TypeScript, one Python, one Anthropic-API-call walkthrough) render at sponsor-grade quality. Detailed design + acceptance criteria deferred to the next focused session — Rev 12 will harden these.
- **Phase D — Term-binding Thing 1 + Thing 3.** A fixture episode with `\term{query}` in three captions renders the matching caption words in `NOTATION_COLORS.query`. Word-timing is honoured: the term colour appears precisely at the frame Speechmatics says the word starts and ends.
- **Phase F — Term-binding Thing 2.** The same fixture, extended with a diagram containing a node labelled `\term{query}`, has that node animate (configurable: pulse / fade-in / glow) at the same word-timing the caption highlights.

---

## 9. Risks and mitigations (Rev 11 additions only)

- **Speechmatics cost.** ~$0.30/hour of audio. Mitigated by aggressive caching (`{recording-name}.asr.json` sidecar; only re-run when the MP4 mtime is newer than the cache). At the daily-episode cadence, expected monthly cost is small (single-digit dollars). Operational note, not a Rev 11 blocker.
- **Motion Canvas escape-valve grows uncapped.** If authors lean too heavily on Motion Canvas instead of building typed primitives, the typed vocabulary stagnates and we end up with a YouTube-reference-video aesthetic rather than a polished native one. Mitigation: track ratio of typed-primitive episodes vs. Motion-Canvas-heavy episodes; if Motion Canvas exceeds ~20% of any single episode's visual content, flag for review.
- **`code-with-annotation` design debt.** Deferring the detailed design means E.6 implementation starts after Rev 12, not after Rev 11. This is intentional — the alternative is to write speculative design under context pressure. Mitigation: schedule the focused design session before Phase E reaches E.6 in calendar terms (~3 weeks into Phase E).
- **Cross-package term-binding fragility.** Thing 1 lives in `@sa/render-remotion/tokens`. Things 2 + 3 cross `@sa/voice` (ASR timing) + `@sa/episode-visuals` (diagram primitives) + `@sa/comic-episodes` (caption renderer). Boundary tests via `make verify` typecheck across all four. The Phase D acceptance criteria explicitly include a regression test that breaks the boundary and confirms `make verify` fails loudly.

---

## 10. Decision log

All four Rod-decisions from Rev 10 §10 are resolved. Decisions stay documented here for traceability; a future Claude reading this should understand both the *what* and the *why*.

### §10.2 Motion Canvas — RESOLVED

**Decision:** Typed Remotion-native primitives are the primary diagram engine. Motion Canvas is available as an escape valve for genuine one-offs that don't participate in term-binding. The §10.2 framing in Rev 10 ("Motion Canvas vs Remotion-native") is replaced with "typed Remotion-native + Motion Canvas escape valve, with explicit author discipline."

**Why:** A custom TikZ-to-Motion-Canvas DSL was considered and rejected as months of compiler work. The typed-primitives approach is daily-cadence-friendly, agent-authorable, and integrates cleanly with term-binding. Motion Canvas pre-rendered MP4s ride the same `videoOverlay` mechanism as Rod-human video, so there's no separate integration surface.

**Implementation seam:** Phase E ships the typed-primitive batch (six diagrams + paper-anchor + videoOverlay) and the `@sa/episode-visuals` package. Motion Canvas is *not* added to the monorepo as a dependency — authors install it locally when they need to produce a bespoke MP4, render to file, drop the file in via videoOverlay. The project stays clean of Motion Canvas configuration except for the videoOverlay primitive consumption.

### §10.4 Sticker policy — RESOLVED

**Decision:** Screenshots anchor recognition; native primitives carry meaning. Paper screenshots are allowed as **recognition anchors** (title-header of an arXiv PDF that introduces the subject; cover/thumbnail uses) and **only** as recognition anchors. The moment a visual does pedagogical work — explaining attention mechanisms, multi-head layouts, results tables — it must be rendered natively. No exceptions.

**Why:** Screenshots buy iconic recognition cheaply, which matters when an episode opens by introducing "Attention is All You Need" — the paper itself is iconic and redrawing the title block loses the anchor signal. But screenshots cost brand purity, copyright surface, and visual density when used pedagogically. The two-tier rule preserves the upside (recognition) and bounds the downside (explanation always native).

**Implementation seam:** Phase E.2 ships `paper-anchor` as a real primitive but its discovery doc names the two valid contexts explicitly. The Phase F agent's visual-selection limb enforces the rule: paper-anchor allowed for "introducing the paper" moments; native diagrams elsewhere. The rule is bright enough for an agent to hold.

**Cover/thumbnail use:** `@sa/image`'s existing cover/video-cover renderers already composite screenshots onto branded backgrounds via the overlay-strategy system. No new infrastructure needed; the policy just clarifies that this use is endorsed.

### §10.6 Cadence — RESOLVED

**Decision:** Stretched calendar, ~16–18 weeks of focused after-work time, accepting parallel work where seams permit. The flagship-product framing is acknowledged: this is the daily-output magnet, all available time goes here.

**Why:** Rod confirmed full commitment to the visual-grammar SOW as the flagship product. The 70–80% of Kurzgesagt quality target with daily output is the explicit success metric. Office Hours runs in parallel (already shipped, weekly cadence — see `@sa/office-hours-scenes` foundation) — it doesn't compete because it lives in a different package and doesn't touch the same dispatchers or primitives. Phases B and C touch different file trees (text/overlay primitives in `viz/`, furniture in `episode-visuals/furniture/`) and can also interleave.

**Implementation seam:** No phase blocks on cadence anymore. Sub-phase scheduling within Phase E (E.4–E.9) is the only place explicit sequencing matters, and that's set by primitive-leverage order, not calendar pressure.

### §10.7 Furniture and diagram placement — RESOLVED

**Decision:** New package `@sa/episode-visuals`. Hosts furniture (formerly Phase C target for `@sa/comic-episodes`), paper-anchors, video overlays, and typed diagrams. Mirrors `@sa/comic-primitives` discipline.

**Why:** `@sa/comic-primitives` is character-focused; mixing furniture+anchors+diagrams into it would muddy two unrelated vocabularies. `@sa/render-remotion` is already large. A new package keeps the dependency graph honest and gives the Phase F agent a clean import target.

**Implementation seam:** §3 above. The package follows existing conventions exactly — no new patterns required.

---

## 11. Delivery conventions

### 11.1 Package shape

Tarball with `payload/` root, `install.sh` + `verify.sh`. Idempotent. Fail-loud. Network-free at install time. `.bak` on first touch only. Anchored patches (line-context matchers, never line-number). New packages get `exports` maps in `package.json`.

### 11.2 Manual vs auto-applied patches

Configs that Rod hand-tunes (eslint, Makefile, tsconfig paths) ship as *advisory* patches the installer prints to stdout for manual review. Source-code refactors (TypeScript file edits, schema additions) auto-apply when the line-context matches; abort cleanly if it doesn't.

### 11.3 Test-corpus discipline

No long-lived committed render baselines. Fixture protocols live in `content/episodes/`. `@sa/render-diagnostics` runs `fixture-capture` before a refactor, `fixture-diff` after, surfaces deltas in the PR. Once the PR merges, the baseline is gone — every PR re-establishes its own baseline.

### 11.4 Rod-collaboration pattern

Decisions live in the SOW's §10 with explicit options and consequences. The Claude implementing a phase **facilitates** the decision conversation, doesn't pick. After resolution, the decision moves from "open" to "resolved" in §10 with the rationale preserved. Decisions are taken one at a time (or paired when they genuinely couple), not batched.

### 11.5 Recordings convention (new in Rev 11)

Recordings live at `$SA_MEDIA_ROOT/recordings/{episode-slug}/*.mp4`. The `link-media` Makefile target is extended to scaffold the `recordings/` directory alongside `generated/` and `renders/`. The IR compiler, when parsing a moment with `audio.kind: video-passthrough`, scaffolds an empty `recordings/{slug}/` directory (idempotent) and writes a `.placeholder` marker for each named recording, so authors get a clear "drop your MP4 here" affordance.

The YAML **never specifies paths**. It uses semantic recording IDs (`recording: rod-codebase-walkthrough`) that the compiler resolves to `$SA_MEDIA_ROOT/recordings/{slug}/{recording-id}.mp4` by convention. This mirrors the existing media-vault discipline: media never lives in the monorepo; paths are fixed by convention; YAML stays clean.

ASR sidecar files (`{recording-id}.asr.json`) live alongside the MP4 under `$SA_MEDIA_ROOT/recordings/{slug}/`. They are *generated artifacts* (regenerated when the MP4 mtime changes) and are part of the same media-vault discipline — never committed to the repo.

---

## 12. Open items for the next Claude

1. **Code-with-annotation deep design.** Scheduled as a focused next-session conversation before Phase E.6 implementation. Topics: annotation arrow vocabulary; syntax highlighting library (Shiki vs Prism vs Highlight.js, bundle size, theme integration); language coverage priority (TypeScript / Python / bash / JSON first batch; Rust / Go second); reveal modes (line-by-line / all-at-once / diff); term-binding integration (`\term{await}` in narration highlights matching keyword); terminal-output simulation mode; prompt+response display mode for Anthropic-API showcases; font choice. Output: Rev 12 with the detailed E.6 design.

2. **Eslint stale-reference grep.** Low-priority hygiene. Grep READMEs, `docs/`, and inline comments outside `eslint.config.mjs` for stale `packages/animated-comic` references. Replace with post-split package names. Closes the remaining "untested" tail of the Rev-9 R5 verify-in-tree flag.

3. **Optional: explicit `./tokens` export in `@sa/render-remotion`'s exports map.** Documented in Rev 9 but still optional and not blocking. Apply when convenient.

4. **viz-discovery CLI generalization.** When `@sa/episode-visuals` ships, the audit CLI needs to read its `discovery.manifest.json` too. Either generalize to `--package=<dir>` flag, or run the CLI twice (one per package) from `make hygiene-check`. Either is acceptable; pick during Phase E.3.

---

*End of Rev 11.*

# SOW: Visual Grammar Extension for arXiv-Grade Episodes

**Revision 12 — Phase E.6 (`code-with-annotation`) detailed design.** Rev 11 §12.1 promised a focused next-session conversation before E.6 implementation began. This is that conversation, codified. Rev 12 ships the detailed design for the code primitive and resolves the supporting decisions (grid mode, theme/font, language coverage, scope of related-but-distinct shell/chat primitives). Everything in Rev 11 not contradicted below is preserved.

**Sovereign Agents monorepo · `packages/comic-episodes` + `packages/comic-slides` + `packages/render-remotion` + `@sa/episode-visuals` · Post-v1 §12–§14 consolidated**

---

## Revision history (delta only)

- **Revisions 1–10** — see Revision 10 for the running summary.
- **Revision 11** — `@sa/episode-visuals` introduced; Phase E restructured into nine sub-phases (E.1–E.9); term-binding split into three things; §10 decisions all closed; recordings convention locked; E.6 detailed design explicitly deferred.
- **Revision 12 (this document)** — Substantive changes:
  1. **E.6 detailed design specified.** Closes Rev 11 §12.1. One primitive (`codeBlock`) with two modes (`annotated`, `diff`). Shiki tokenization at compile time. Audio-bound reveal as default. Side-card sticker + arrow as the annotation vocabulary. Language coverage and acceptance criteria locked.
  2. **Scope sharpened.** Terminal-output and prompt+response are *not* in E.6. They're carved out as future primitives (`terminal` and `chatTurn`) to be scoped separately. Rev 11 lumped them under "code-with-annotation" speculatively; Rev 12 separates them because they're shell-chrome and chat-chrome respectively, not code-with-annotation.
  3. **New grid mode: `3x2`.** Code-heavy moments switch the moment grid from `3x3` (9 slots) to `3x2` (6 slots, 3 rows × 2 columns). Code primitives default to occupying one full-height column; same-moment characters auto-flow to the opposite column. Vertical space is preserved for the code, character keeps the side panel for talking-head explanation.
  4. **Shiki theme + font locked.** `vitesse-dark` default, `vitesse-light` variant. JetBrains Mono. Stock theme close to the brand's warm/muted palette, not a custom theme. Reasoning: a custom theme generated from `tokens/colors.ts` was considered and rejected — palette mapping to syntax categories is a tar pit, and a stock theme that *feels* brand-consistent costs nothing.
  5. **Shiki tokenization utility location.** `@sa/episode-visuals/utils/shiki.ts`, exported via the package's exports map. Webapp and compiler both consume the same utility, so a code block in an article and a code block in an episode tokenize identically. The webapp's `ScrollyCoding` / `Steps` / `Callout` etc. (under `apps/web/src/components/content/blocks`) are not reused — they're scroll-and-click-driven DOM, no analog in a frame-clock renderer.
  6. **§12 item #1 closed** by this document. New §12 items added for Rev 13 (`terminal` and `chatTurn` primitives, plus the `narrations` schema settling once we have one or two real episodes to learn from).

Everything from Rev 11 not contradicted above is preserved.

---

## Phase E.6 — `codeBlock` primitive: detailed design

### E.6.1 Scope

E.6 ships **one primitive**, `codeBlock`, with **two modes**:

- `annotated` (default) — syntax-highlighted code, audio-bound line reveal, side-card sticker + arrow that points at the lines being narrated.
- `diff` — same as annotated, with +/− gutter and red/green line-background decoration. Same reveal, same annotation vocabulary, additional `diff: { added: [...], removed: [...] }` schema field.

Both modes share tokenization, reveal, annotation, grid behaviour, and term-binding. They differ only in line decoration and a small chrome detail (gutter symbol). Treating them as modes rather than separate primitives keeps the agent's vocabulary tight (one tool, one prop) and the compiler's responsibility singular (one stage handles both).

Three related-but-distinct primitives are explicitly *out* of E.6 and tracked separately in §12 for a future revision:

- **`terminal`** — shell simulation with cursor blink, command-typing effect, streaming stdout. Different framing (shell window chrome), different reveal model (typing cadence rather than line-set narration), partial overlap on tokenization (bash highlighting only). Goes under a future sub-phase after E.9.
- **`chatTurn`** — prompt + response display for Anthropic-API showcases and agent traces. Two-panel framing, streaming response text, partial overlap on tokenization (the response panel may contain code). Future sub-phase.
- **Streaming-stdout / live-output mode of `terminal`** — also future, scoped under `terminal`.

If the daily-output cadence forces the issue earlier than the calendar predicts, `terminal` is the more likely candidate to fast-track; `chatTurn` is genuinely heavier because of the two-panel layout interaction with the moment grid.

### E.6.2 Primitive shape

The primitive is consumed via a typed YAML schema on the moment. Minimal valid usage:

```yaml
codeBlock:
  language: typescript
  mode: annotated
  source: |
    function compileEpisode(protocol: Protocol): Episode {
      const moments = protocol.moments.map(compileMoment);
      const audio = buildAudioTimeline(moments);
      return { moments, audio };
    }
  narrations:
    - lines: [1]
      anchor: "compileEpisode"
    - lines: [2]
      anchor: "compileMoment"
    - lines: [3, 4]
      anchor: "buildAudioTimeline"
```

The `narrations` array is the core author-facing concept. Each entry binds a line range in the source to a token in the spoken narration: when the narrator says `anchor`, the matching lines become active, the arrow points at them, and earlier lines either dim or stay highlighted depending on the `dimPrevious` prop (default: `true`). Lines not referenced in any narration chunk stay dim throughout — that's how the author skips irrelevant lines without having to delete them from the source.

Full prop schema (TypeScript-style):

```ts
type CodeBlock = {
  mode: "annotated" | "diff";              // default: "annotated"
  language: string;                         // shiki grammar id
  source: string;                           // multi-line, untokenized
  narrations?: NarrationChunk[];
  diff?: { added?: number[]; removed?: number[] };  // only for mode: "diff"
  panel?: "left" | "right" | "full";        // default: "right" in 3x2 grid; "full" in 3x3
  theme?: "vitesse-dark" | "vitesse-light"; // default: "vitesse-dark"
  showLineNumbers?: boolean;                 // default: true
  dimPrevious?: boolean;                     // default: true
  reveal?: "audio-bound" | "all-at-once" | { mode: "fixed"; interval: string };
                                             // default: "audio-bound" if narrations is set, else "all-at-once"
};

type NarrationChunk = {
  lines: number[] | [number, number];   // explicit list, or inclusive [start, end] range
  anchor: string;                       // first occurrence of this token in the moment's narration
  anchorOccurrence?: number;            // 1-indexed override; default 1 (first occurrence)
  anchorLine?: number;                  // disambiguate by source line of the anchor token
};
```

`anchorOccurrence` and `anchorLine` are the disambiguation knobs Rev 11 §6 described. The default is "first occurrence in the narration's word-timing array." If the author needs a different occurrence (the word `await` appears five times, we want the third), `anchorOccurrence: 3` resolves it. If two different code blocks in a single moment both contain `await`, `anchorLine` resolves which one. Rev 11 was right that we won't know how often this matters until real episodes ship; the syntax is in place, expect the defaults to handle the bulk of cases.

### E.6.3 Compile-time tokenization

Shiki runs **in the compiler**, not in Remotion. A new compiler stage (`05.8-shiki-tokenize`, slotted before `05.9-music-bed`) walks the IR for any `codeBlock` node, calls `highlightCode(source, language, theme)`, and emits the tokenized result as a structured array of styled spans into the IR. The Remotion primitive then renders pre-tokenized spans against the frame clock — no Shiki at runtime, no grammar-bundle weight in the webpack output, byte-deterministic across renders.

The shared utility:

```ts
// packages/episode-visuals/src/utils/shiki.ts
export type ShikiToken = { text: string; color: string; bold?: boolean; italic?: boolean };
export type ShikiLine = ShikiToken[];

export async function highlightCode(
  source: string,
  language: string,
  theme: "vitesse-dark" | "vitesse-light",
): Promise<ShikiLine[]>;
```

The webapp consumes the same utility from `@sa/episode-visuals/utils/shiki` via the package's exports map. Article code blocks and episode code blocks therefore tokenize identically — a real consistency win, and the only piece of `apps/web/src/components/content/blocks` that ports over (none of the scroll/click components do).

Shiki's grammar loading is lazy and cached per (language, theme) tuple. The compiler stage runs in roughly O(unique-grammars) cold + O(codeBlock-nodes) warm — negligible compared to TTS.

### E.6.4 Reveal model

Default reveal is **audio-bound**. The compiler stage that aligns narration audio (Speechmatics ASR via `@sa/voice`) emits per-word frame timestamps into the IR's `audioTimeline`. For each `narrations[]` entry, the compiler resolves `anchor` against the word-timing array (using `anchorOccurrence` / `anchorLine` if present), records the start frame, and attaches it to the IR `codeBlock` node as `narrations[i].startFrame`.

At render time the Remotion primitive subscribes to the frame clock. Before any narration chunk's `startFrame`: only lines in the *first* chunk are shown, dimmed. As each chunk's `startFrame` passes: that chunk's lines become active (full opacity, arrow points at the line range), previous chunks dim back per `dimPrevious`, lines outside any chunk stay dim throughout.

The fallback reveal modes exist for completeness:

- `reveal: "all-at-once"` — every line visible from frame 0, no progression, no arrow. Useful when the code is short enough that you don't need to walk through it.
- `reveal: { mode: "fixed"; interval: "1.2s" }` — chunks advance on a fixed timer regardless of narration. Useful for episodes where the narration is sparse or where the author wants a deliberate pacing decoupled from speech.

I expect 95%+ of real usage to be `audio-bound`. The other modes are escape valves.

### E.6.5 Annotation vocabulary

When a narration chunk is active in `annotated` mode, the primitive renders:

1. **Active-line highlight** — a soft horizontal stripe (8% opacity of the brand's accent token) behind the active lines, with the inactive lines at 40% text opacity. The contrast cue is the *brightness* of the active lines, not just a coloured stripe.
2. **Arrow** — a single brass-glow arrow originating from the side-card sticker (see below), terminating at the visual center of the active line range. The arrow uses the same line vocabulary as `StickerWrapper`'s connector treatment (drop-shadow, brass glow, easeOutQuint on the head's position).
3. **Side-card sticker** — a small sticker-styled card sitting in the column opposite the code, vertically centered on the active lines. The card carries an optional short label (`label: "step 2"`, `label: "the bottleneck"`, etc., specified per narration chunk). When no label is set, the card is omitted and the arrow originates from the column edge.

The arrow + sticker together is the "annotation vocabulary." It's a single visual idiom, not a family — keeping it singular makes the agent's job easy. If a future episode reveals a need for a second idiom (e.g. inline marginalia for short callouts, or a highlighted token rather than a highlighted line), that's a Rev-13 addition, not E.6 scope.

`diff` mode adds a +/− symbol in the gutter (red for removed, green for added) and a faint red/green line-background tint. Otherwise identical to `annotated`.

### E.6.6 Grid: 3×2 mode

Code-heavy moments need vertical space. The existing 3×3 grid (9 slots) gives each slot ~360px on a 1920px-wide composition, which is too narrow for 60–80 characters of code at JetBrains Mono 22pt. The fix is a new grid mode on the moment:

```yaml
gridMode: "3x2"   # default: "3x3"
```

In `3x2`, the moment composes 3 rows × 2 columns = 6 slots, each slot roughly 960×360. The code primitive defaults to occupying one full-height column (`panel: "right"`), giving 960px wide × 1080px tall — enough for ~70 characters wide and ~30 lines tall at the chosen font/size. Same-moment characters auto-flow to the opposite column (`panel: "left"`).

The 3×2 grid is opted into per moment, not per episode. A moment with no code block stays in 3×3; a moment with a code block switches to 3×2 automatically (the compiler infers it unless explicitly set). The author can also force 3×2 for non-code moments if they want a calmer, less-busy layout — but the primary motivation is code.

The compiler validates: in `3x2`, the `panel` field is `"left" | "right"` (no `"full"`); in `3x3`, `panel: "full"` is permitted for the rare case where a moment is code-only and characters are absent.

### E.6.7 Theme + font

**Theme:** `vitesse-dark` (default) and `vitesse-light` (alternate for light-toned episodes). Stock Shiki themes, no custom theme generation. The reasoning: the brand palettes (atomic, solar_radiance, blueprint, midcentury, lounge) are scene/atmosphere tokens, not syntax tokens. Mapping them to Shiki's ~30 token categories produces a custom theme that's neither stock-familiar nor genuinely on-brand. Vitesse is warm, slightly muted, and reads well against any of the five scene palettes without fighting them.

**Font:** JetBrains Mono. Specifically the non-ligature variant — ligatures (`=>` → `⇒`) look fine in IDE screenshots but get visually noisy when characters appear and disappear under audio-bound reveal. Default size 22pt at 1920×1080; the primitive auto-scales down by 2pt increments if the source has lines wider than 70 characters, with a floor of 16pt.

Both choices ship as the primitive's defaults. The `theme` prop and a future `font` prop are escape valves; in practice, no episode should override these without a specific reason.

### E.6.8 Term-binding integration

The primitive participates fully in the Rev 11 §5 model:

- **Thing 1** (shared visual identity) — applies to inline mentions of code identifiers in the *narration*, not to the code itself. The code's own colours come from Shiki; mixing `NOTATION_COLORS` styling into syntax-highlighted code would be visually chaotic. So Thing 1 is a no-op inside the `codeBlock` primitive proper; it still works in the *narration captions* above/below the code panel.
- **Thing 3** (caption-side highlighting via ASR word timing) — same as Thing 1, applies to captions, not to the code panel.
- **Thing 2** (synchronous diagram-element animation tied to spoken terms) — Phase F territory per Rev 11. For `codeBlock` specifically, the equivalent is already partly built: the audio-bound reveal *is* synchronous-element animation tied to spoken anchors. Thing 2 as a Phase F deliverable adds the cross-primitive case (the same `\term{query}` lights up both a node in a diagram and a token in a code block at the same word boundary).

### E.6.9 Language coverage

**First batch (E.6 ships with):**

- TypeScript / TSX
- Python
- bash
- JSON
- YAML (essential because protocols *are* YAML — meta-episodes about the pipeline itself need it)

**Second batch (added under a Rev-13 hygiene patch if real episodes demand them):**

- Rust
- Go
- SQL

The cost of adding a language is small (Shiki ships the grammar, the compiler stage loads it on demand) — the choice is really about which languages we commit to *testing* at sponsor quality. The first batch is what episodes are most likely to need given the GenAI/LLM/agents focus.

### E.6.10 Schema additions

The compiler's IR schema grows:

- A new IR node type `codeBlock` with the prop schema from §E.6.2 plus the resolved `shikiLines: ShikiLine[]` and per-narration `startFrame: number` fields populated by the compiler stages.
- A new moment-level field `gridMode: "3x3" | "3x2"` (optional, defaults inferred).
- A new compiler stage `05.8-shiki-tokenize` between `05-asr-align` and `05.9-music-bed`.

The content-collections moment validator (in `content-collections.ts`) grows the `codeBlock` validation as a new optional field on `MomentSchema`. Validation is structural only — does the YAML shape parse? Semantic validation (does the language exist in Shiki's grammar list? Do narration line numbers fit within the source's actual line count? Do `anchor` tokens exist somewhere in the moment's narration text?) runs in the compiler with E2xx-level errors per `COMPILER_ERRORS.md` conventions.

### E.6.11 Discovery doc and harness

Per the `@sa/episode-visuals` discipline (Rev 11 §3.4):

- `discovery.manifest.json` lists `codeBlock` as a primitive with the four required H2 sections in its `.discovery.md`: **What it is**, **When to use it**, **When not to use it**, **YAML schema**.
- `__harness__/codeBlock/` contains at least four cases:
  1. `annotated-typescript-3-narrations.tsx` — three-chunk audio-bound reveal, full annotation idiom (arrow + side-card with label).
  2. `annotated-python-skip-lines.tsx` — source with 12 lines, only 4 referenced in narrations, the other 8 dim throughout. Validates the "skip irrelevant lines" pattern.
  3. `diff-typescript.tsx` — diff mode with added + removed lines, plus narrations referencing both.
  4. `all-at-once-yaml.tsx` — fallback reveal mode, neutral-state capture per Rev 11 §E.3 harness convention.

Each harness case ships a neutral-state PNG capture (no animation, t = mid-hold) so `@sa/render-diagnostics` `fixture-diff` has a stable baseline.

### E.6.12 Acceptance criteria (replaces Rev 11 §8 E.6 entry)

The Rev 11 §8 entry — *"at least three sample episodes (one TypeScript, one Python, one Anthropic-API-call walkthrough) render at sponsor-grade quality"* — stands as the *episode-level* acceptance. Rev 12 adds the *primitive-level* acceptance:

- All four harness cases listed in §E.6.11 pass `viz-discovery --audit` against `@sa/episode-visuals/discovery.manifest.json`.
- A fixture episode with a single 3-narration `codeBlock` renders byte-deterministically across two consecutive renders (`fixture-capture` + `fixture-diff`, zero pixel delta).
- Audio-bound reveal honours word timing: the active-line transition happens within ±1 frame of the Speechmatics-reported word start for the anchor token. (One-frame tolerance because the reveal animation lasts longer than 1/30s anyway; sub-frame accuracy isn't perceptible.)
- Boundary-test regression: a deliberately malformed `narrations` entry (`lines: [99]` on a 5-line source) produces a clear compiler error (E-level, not L-level) with the file, line, and `narrations` index pinpointed.
- The Anthropic-API-call walkthrough episode (the third of the three sample episodes) explicitly exercises `mode: "diff"` to validate the diff path end-to-end.

### E.6.13 Calendar

The Rev 11 estimate was 7 days, and that holds. Rough breakdown:

- Day 1 — Shiki utility, theme/font choice, language grammar wiring, webapp consumer port.
- Day 2 — IR schema, content-collections validator, compiler stage `05.8-shiki-tokenize`.
- Day 3 — `codeBlock` primitive skeleton, 3×2 grid mode, panel allocation.
- Day 4 — Audio-bound reveal, line dim/active states, ASR-anchor resolution.
- Day 5 — Annotation vocabulary (arrow + side-card sticker), `diff` mode decoration.
- Day 6 — Harness cases, discovery doc, `viz-discovery --audit` integration.
- Day 7 — Three sample episodes, fixture-diff baseline, acceptance pass.

Schedule it for ~3 weeks into Phase E so the framework (E.3) and a couple of diagram primitives (E.4–E.5) are already in tree — the agent and the compiler stages will both be smoother for it.

---

## Carved-out future primitives (for Rev 13+)

These are noted here so a future Claude reading Rev 12 understands they were *consciously deferred*, not forgotten:

### `terminal` (future)

Shell-window chrome (header bar, tab title, prompt `$`), typing-cadence reveal for the command, then static or streaming stdout. Tokenization shares the Shiki utility (bash grammar). Reveal model differs from `codeBlock`: cursor blink, per-character typing at ~30–60ms intervals, optional pause+resume on the command, then output drops in either instantly or line-by-line. No annotation idiom — terminals don't need arrows; the cursor *is* the focus indicator.

Likely Rev-13 sub-phase if real episodes need it before then. Schedule estimate: ~4 days.

### `chatTurn` (future)

Two-panel display: user prompt (left or top) + model response (right or bottom). Streaming-text reveal for the response panel, instant for the prompt panel. The response panel can embed a nested `codeBlock` when the model's response contains code. Heaviest of the three because of the two-panel grid interaction and the embedded-primitive case.

Likely a full sub-phase of its own (call it E.10) when scheduled. Estimate: ~6 days.

---

## §12 Open items (updated)

1. ~~**Code-with-annotation deep design.**~~ **CLOSED by Rev 12.**

2. **Eslint stale-reference grep.** Unchanged from Rev 11. Low-priority hygiene. Grep READMEs, `docs/`, and inline comments outside `eslint.config.mjs` for stale `packages/animated-comic` references.

3. **Optional: explicit `./tokens` export in `@sa/render-remotion`'s exports map.** Unchanged from Rev 11.

4. **viz-discovery CLI generalization.** Unchanged from Rev 11. Pick the approach during Phase E.3.

5. **(New) `terminal` primitive design.** Scope per §"Carved-out future primitives" above. Decide before any episode needs shell simulation; otherwise the author will reach for Motion Canvas and the typed vocabulary stagnates per Rev 11 §9's risk note.

6. **(New) `chatTurn` primitive design.** Scope per §"Carved-out future primitives" above. Decide before any Anthropic-API showcase episode is scheduled. The first one is likely to land within ~6–8 weeks of E.6 finishing, so Rev 13 should have this on the docket.

7. **(New) `narrations` schema settling.** The `anchor` / `anchorOccurrence` / `anchorLine` design is plausible but unvalidated. After the first 3–5 episodes ship with `codeBlock`, audit which disambiguation knobs got used, which never did, and which we wished we had. Likely outcome: simplify (drop a knob), but the unknown is which one. This is a deliberate "ship it, watch it, settle it" call, not an open design question to resolve now.

---

*End of Rev 12.* 

# SOW: Visual Grammar Extension for arXiv-Grade Episodes

**Revision 13 — Implementation work plan. Tarball decomposition, installer conventions codified, cross-session handoff discipline.** Rev 12 closed the Phase E.6 design conversation (Rev 11 §12.1). Rev 13 takes the design Revs 11+12 left in place and turns it into an executable plan: fifteen tarballs mapping one-for-one to the Phase B–F sub-phase boundaries, an installer/verify convention codified from the Phase A residuals deliverable, and the handoff discipline a future Claude needs to pick up mid-stream without losing context.

**Sovereign Agents monorepo · `packages/comic-episodes` + `packages/comic-slides` + `packages/render-remotion` + (new) `packages/episode-visuals` · Post-v1 §12–§14 consolidated**

---

## Revision history (delta only)

- **Revisions 1–10** — see Rev 10 for the running summary.
- **Revision 11** — `@sa/episode-visuals` introduced; Phase E restructured into nine sub-phases (E.1–E.9); term-binding split into three things; §10 decisions all closed; recordings convention locked.
- **Revision 12** — Phase E.6 (`codeBlock`) detailed design; 3×2 grid mode; Shiki+JetBrains Mono; audio-bound reveal; annotation vocabulary locked.
- **Revision 13 (this document)** — Substantive changes:
  1. **Work plan: 15 tarballs.** Each tarball maps to one phase or sub-phase boundary from Rev 11/12. Indexed in §14.1 with calendar estimates and prerequisite ordering. Each tarball gets a full subsection (§14.3) with scope-in / scope-out, files touched, manual vs auto-applied split, and acceptance criteria.
  2. **Installer convention codified.** §13 turns the Phase A residuals deliverable's `install.sh` + `verify.sh` shape into a normative template every future tarball must follow. Two-strategy idempotency, `.bak` on first touch, perl-based anchored patches, `--check` dry-run, fail-loud, self-deletes source tarball. These are not new conventions — they were established by the Phase A deliverable — but they were never written down as a contract; Rev 13 does that.
  3. **Cross-session handoff discipline.** §15 lays out how a future Claude opening Rev 13 mid-stream determines what's been applied. Three independent signals (manifest array, file-system markers, fixture corpus) so no single source of truth can drift unnoticed.
  4. **Status snapshot (§12).** What's verified in tree as of Rev 13, what's not. The §12 from Rev 11 (open items) is renumbered §16 to avoid collision.
  5. **No design changes.** Rev 13 does not amend Rev 11 phasing or Rev 12's E.6 design. Where Rev 13 condenses prior text, those revisions remain authoritative.

Everything from Rev 12 not contradicted below is preserved.

---

## 12. Status snapshot — what's in tree as of Rev 13

This section exists so a future Claude opening Rev 13 cold can verify their starting state in ≤2 minutes. Anything marked ✅ has been verified by reading the source on Rev 13's authoring date; anything marked ⚠ is verify-in-tree (claimed by an earlier rev but not re-confirmed); anything marked ❌ has not shipped yet.

### 12.1 Foundation (Rev 11 §0.5)

| Component | Status | Verification |
|---|---|---|
| `@sa/motion` package present, easings consolidated | ✅ | `packages/motion/src/` |
| `@sa/render-cli` Node-only orchestration | ✅ | `packages/render-cli/src/{args,levenshtein,paths,render-loop}.mjs` |
| `@sa/render-remotion/viz` subpath shipped | ✅ | `packages/render-remotion/src/viz/{primitives.tsx,motionHooks.ts,index.ts}` |
| `viz/notation` subpath stub + KaTeX options | ✅ | `packages/render-remotion/src/viz/notation/{index.ts,katexOptions.ts,README.md}` |
| Decision 0002 tokens barrel | ✅ | `packages/render-remotion/src/tokens/{colors,timings,layers,boxes,index}.ts` |
| Decision 0003 viz-discovery CLI | ✅ | `packages/render-cli/src/bin/viz-discovery.mjs` |
| 4 primitives + 8 harness cases | ✅ | `packages/render-remotion/src/viz/__harness__/index.ts` lists 8 entries; `discovery.manifest.json` lists 4 |
| KaTeX woff2 webpack rule in both Remotion configs | ✅ | `packages/comic-episodes/remotion.config.ts` lines ~115–140; `packages/hud-sm-shorts/remotion.config.ts` analogous |
| `make hygiene-check` + `make fixture-capture` + `make fixture-diff` | ✅ | `Makefile` |

### 12.2 Phase A residuals (Rev 10 close-out)

All five items shipped per the Phase A residuals deliverable. The `CaptionsDispatcher.tsx` refactor, the `viz/index.ts` guard comment, the `test-corpus/` deletion, the first fixture (template status), and the eslint follow-up are in tree.

### 12.3 Rev 11 §10 Rod-decisions

All four resolved. Rev 13 inherits these unchanged:
- §10.2 — typed Remotion-native primitives + Motion Canvas escape valve via `videoOverlay`.
- §10.4 sticker — `paper-anchor` for recognition only; native for pedagogy.
- §10.6 — stretched 16–18 weeks; Office Hours runs in parallel.
- §10.7 — new `@sa/episode-visuals` package for furniture + anchors + diagrams.

### 12.4 What's NOT yet in tree

- `@sa/episode-visuals` package — ❌ does not exist yet. T1 ships it.
- Phase B text/overlay extensions + six new primitives — ❌ (T2).
- Furniture, paper-anchor, videoOverlay, the six diagrams — ❌ (T3, T5–T13).
- Notation primitives beyond the KaTeX stub — ❌ (T4).
- Term-binding wiring (any of Things 1/2/3) at the consumer side — ❌ (T4 ships Things 1+3, T15 ships Thing 2).
- `PaperToEpisode` agent — ❌ (T15).
- IR schema additions for codeBlock, videoOverlay, paper-anchor, etc. — ❌ (T14 ships the consolidated schema work; per-tarball stubs land earlier).

### 12.5 Verify-in-tree items still flagged from prior revs

- **R4** — `@sa/comic-primitives` ↔ `@sa/render-remotion/viz` typecheck gate automation. Rev 11 §0.5.3 reframed this as "runs on `make verify` and pre-push, not on `npm install`." Should be re-confirmed by any future Claude touching the boundary; not a tarball.
- **R5 documentation grep** — stale `animated-comic` references outside `eslint.config.mjs`. Low-priority hygiene; Rev 13 keeps it tracked in §16.
- **Patch 05** (explicit `./tokens` exports entry) — still optional per Rev 11 §12.3. Rev 13 folds this into T1 as an opportunistic include (T1 already touches package conventions and the cost is one line).

---

## 13. Installer & verify conventions (normative)

This section codifies the conventions established by the Phase A residuals deliverable. Every Rev 13 tarball MUST follow this shape. The Phase A deliverable's `install.sh` is the reference implementation; anything below is "do what Phase A did unless a specific tarball needs a documented exception."

### 13.1 Tarball layout

```
<tarball-name>/
└── payload/
    ├── README.md             # delta table, items still open, apply/verify/reverse
    ├── install.sh            # main installer
    ├── verify.sh             # post-install assertions
    ├── files/                # source-of-truth files installed by the installer
    │   └── *.tsx | *.ts | *.md | *.txt | *.json
    └── patches/              # numbered markdown patch docs
        ├── 01-...md          # AUTO-APPLIED (documented for the record)
        ├── 02-...md          # AUTO-APPLIED
        ├── 03-...md          # MANUAL (e.g. Makefile, eslint.config.mjs)
        ├── 04-...md          # MANUAL
        └── 05-...md          # MANUAL / OPTIONAL
```

The tarball ships as a single-directory `payload/` archive. The tarball file itself sits next to `payload/`; `install.sh` self-deletes it on success per §13.6.

### 13.2 install.sh contract

1. **Shebang + safety preamble.**
   ```bash
   #!/usr/bin/env bash
   set -euo pipefail
   IFS=$' \t\n'
   ```
2. **Color helpers** with no-color fallback for non-TTY. Use Phase A's `log` / `phase` / `ok` / `skip` / `warn` / `info` / `fail` helpers verbatim.
3. **Modes:** `--check` (dry-run, write nothing), `--help`, no flag = apply. The `--check` mode runs through every phase printing what *would* be done.
4. **Locate repo root** by resolving `BASH_SOURCE` to `payload/`'s parent and asserting `packages/` exists at that root. Don't assume cwd.
5. **Pre-flight phase (`Phase 0`)** asserts every required source file exists. Fail loud if the repo is in an unexpected pre-tarball shape — this is the canary that catches tarball-applied-out-of-order bugs.
6. **Tool checks.** `perl` is the workhorse (slurp with `-0777` for multi-line anchors). Don't use `python3` (not always on PATH on Linux), don't use `sed` for cross-OS work (escaping pain).
7. **One phase per substantive change.** Each phase has both forward AND idempotent branches:
   - If the post-state marker is present → `skip "(already done)"`.
   - If the pre-state marker is present → apply.
   - If neither → `fail "shape is neither pre- nor post-refactor"`.
   This is two-strategy idempotency. The Phase A `install.sh` Phase 1 (CaptionsDispatcher) is the canonical example.
8. **Backups.** `.bak` on first touch only. Test `[ ! -f "$F.bak" ]` before `cp -p`. Never overwrite an existing `.bak`.
9. **Atomic writes.** Either use `perl -i -0777 -pe '...'` (perl handles atomic temp-file + rename) or write through `mv -f "$F.install.tmp" "$F"`. A Ctrl-C mid-write must never corrupt the target.
10. **Post-edit verification** inside each phase: grep for the new content + grep that the old content is gone. Fail loud if either check loses.
11. **Manual-application phase (`Phase 5`)** prints the path of each `payload/patches/NN-*.md` flagged as MANUAL. Always print absolute paths — Rod may run the installer from anywhere.
12. **Verify phase (`Phase 6`)** calls `verify.sh` automatically before `--check`-mode exit doesn't reach it; install-mode does.
13. **Cleanup phase (`Phase 7`)** self-deletes the source tarball if found alongside `payload/`. Don't fail if not found.
14. **macOS bash-3.2 safe.** No `${arr[@]+...}` patterns, no associative arrays, no `read -r -d`. The Phase A installer ran clean on Rod's macOS box; preserve that property.

### 13.3 verify.sh contract

1. Same shebang + color helpers. Defines `ok`, `bad` (sets `FAILED=1`), `warn` (non-failing), no `fail`.
2. Each automated check is a separate block. Asserts the post-state marker exists AND the pre-state marker is gone.
3. Manual-patch reminders go in a "Manual patches (not auto-checked)" section using `warn` only — they never fail the script.
4. Exits 0 if `FAILED=0`, exits 1 otherwise.
5. Re-runnable any time. Tarballs that supersede prior tarballs should preserve prior verify checks as long as they remain valid — verify.sh accumulates assertions across the project lifetime.

### 13.4 patches/ contract

- Numbered `NN-name.md`, ascending. Auto-applied patches get the lowest numbers; manual patches get the higher ones.
- Every patch starts with a `**Status:**` header — `APPLIED automatically by install.sh (Phase N)`, `MANUAL`, or `MANUAL / OPTIONAL`.
- Manual patches include exact diff bodies a human can apply without thinking.
- The auto-applied patch docs exist so a future Claude can understand WHY the installer touched a file without reverse-engineering the installer.

### 13.5 README.md contract

- One-line description matching the SOW section / phase being closed.
- Delta table: `| § | What | How |` with `auto` or `**manual**` in the third column.
- "Items still open" list — items NOT closed by this tarball.
- `## Apply` / `## Verify` / `## Reversal` sections.
- `## Layout` showing the tarball tree.
- `## Convention notes` confirming §13 compliance.

### 13.6 Self-delete on success

The installer's `Phase 7` looks for `<payload-parent>/<payload-dirname>.{tar.gz,tgz,tar}` and `rm -f`s it. This is the convention's anti-clutter discipline — applied tarballs don't linger.

### 13.7 What constitutes a tarball boundary

A tarball ships one phase or one sub-phase. Tarball boundaries match SOW sub-phase boundaries because that gives the cleanest per-tarball acceptance criteria. Where Rev 11/12 split a phase into sub-phases (E.1–E.9), Rev 13 ships one tarball per sub-phase.

The exceptions:
- **T1 chassis** is not a sub-phase; it's the package scaffold + CLI generalization that unblocks every later tarball.
- **T14 E-compile** is the consolidated IR + validator + fixture corpus work that Rev 11 §E-compile parallel-tracks across E.4–E.9.

---

## 14. Tarball decomposition

### 14.1 Tarball index

| #  | Phase / Sub-phase | Tarball name (working) | Days | Prereqs |
|----|---|---|------|---------|
| T1 | Chassis | `episode-visuals-chassis` | 1–2 | none |
| T2 | Phase B | `phase-b-text-overlays` | 10 | T1 |
| T3 | Phase C | `phase-c-furniture` | 10 | T1 |
| T4 | Phase D | `phase-d-notation-termbinding` | 17 | T1 |
| T5 | E.1 | `phase-e1-video-overlay` | 5 | T1, T4 (for `EpisodeManifest` audio shape) |
| T6 | E.2 | `phase-e2-paper-anchor` | 3 | T1 |
| T7 | E.3 | `phase-e3-diagram-framework` | 4 | T1, T4 (term-binding scaffolding) |
| T8 | E.4 | `phase-e4-attention-pattern` | 5 | T7 |
| T9 | E.5 | `phase-e5-vector-embedding-space` | 4 | T7 |
| T10 | E.6 | `phase-e6-code-block` | 7 | T7 |
| T11 | E.7 | `phase-e7-sequence-flow` | 4 | T7 |
| T12 | E.8 | `phase-e8-concept-map` | 3 | T7 |
| T13 | E.9 | `phase-e9-probability-distribution` | 3 | T7 |
| T14 | E-compile | `phase-e-compile-integration` | 5 | T5–T13 (can run partially in parallel) |
| T15 | Phase F | `phase-f-paper-to-episode` | 20 | T14 |

Total: ~100 focused days, matching Rev 11 §10.6's ~16–18 calendar weeks (Office Hours runs in parallel; cadence stretched accordingly).

### 14.2 Ordering and parallelism

- **T1 ships first, full stop.** T2–T15 all import from `@sa/episode-visuals` and need its discovery audit wiring to validate against.
- **T2 and T3 are safe in parallel.** Phase B touches `viz/`; Phase C touches `episode-visuals/furniture/`. Different file trees, no overlap.
- **T4 is sequential.** It introduces term-binding scaffolding that T7 and downstream diagram tarballs depend on.
- **T5 is sequential after T4** because the `videoOverlay` primitive's `audio.kind: video-passthrough` discriminator is added to the same `AudioBlockSchema` that T4 touches for term-binding caption wiring. Concurrent edits to the schema risk merge pain.
- **T6 (paper-anchor) is independent.** It can run in parallel with T4 or T5; it depends only on T1.
- **T7 is sequential after T4** for term-binding hooks.
- **T8–T13** are six independent diagram primitives. Each depends only on T7. They can ship in any order; Rev 11 §E.4–E.9 ordered them by leverage (attention-pattern first because it's the transformer-explainer foundation). Rev 13 inherits that order but doesn't lock it.
- **T14 (E-compile)** consolidates IR schema additions. It can land any time after T5 (the first IR-touching tarball) but is most efficient after T13 when all the schema changes are known. Each of T5–T13 may add its own narrow IR field along the way; T14 normalizes them.
- **T15 (PaperToEpisode agent)** depends on T14 because the agent picks primitives from a known typed catalog and emits IR conforming to the consolidated schema.

If calendar pressure forces a tarball to ship before its prereq, the right move is to widen scope on the earlier tarball rather than skip the prereq. T14 can ship in chunks (one per E.* sub-phase it follows) if waiting for full consolidation creates a backlog.

### 14.3 Tarball details

Each tarball below has a consistent shape:

- **Maps to:** SOW section(s) it closes.
- **Ships (auto):** what the installer applies.
- **Ships (manual):** flagged patches the human applies.
- **Files added / touched:** the concrete file list.
- **Acceptance criteria:** what `verify.sh` plus the fixture-diff workflow must pass.
- **Estimated calendar:** Rev 11 §10.6 estimate.

---

#### T1 — Chassis: `@sa/episode-visuals` package + viz-discovery generalization

- **Maps to:** Rev 11 §3 (package shape), §12.4 (viz-discovery CLI generalization), §12.3 (optional `./tokens` exports entry — folded in opportunistically).
- **Ships (auto):**
  - `packages/episode-visuals/package.json` with the standard `@sa/` workspace shape.
  - `packages/episode-visuals/tsconfig.json` extending `tsconfig.base.json`, paths pointing at `@sa/motion`, `@sa/comic-ids`, `@sa/render-remotion`, `@sa/voice`, `@sa/image`, `katex` per Rev 11 §3.3.
  - `packages/episode-visuals/src/index.ts` — empty barrel.
  - `packages/episode-visuals/src/{anchors,overlays,diagrams,furniture}/` — empty subdirectories with placeholder README in each explaining what lands there in T2–T13.
  - `packages/episode-visuals/discovery.manifest.json` — `{ "primitives": [] }`.
  - `packages/episode-visuals/src/__harness__/{index.ts,root.tsx,README.md}` — empty harness scaffold mirroring `viz/__harness__/` shape exactly.
  - `packages/episode-visuals/README.md` — package surface doc.
  - **Generalized `viz-discovery` CLI.** Rewrites `packages/render-cli/src/bin/viz-discovery.mjs` to take an optional `--package=<dir>` flag (defaulting to the existing `packages/render-remotion/src/viz` path for back-compat). The CLI's internals (manifest read, harness scan, section-header check, orphan check) stay byte-identical; only the path resolution changes.
- **Ships (manual):**
  - **patch 03 (Makefile):** `make viz-discovery-audit` runs the CLI twice — once for `@sa/render-remotion/viz`, once for `@sa/episode-visuals`. Add a corresponding `viz-discovery-list-episode-visuals` variant.
  - **patch 04 (eslint.config.mjs):** add `./packages/episode-visuals/tsconfig.json` to the `parserOptions.project` STRICT array, alongside the existing `packages/render-remotion/tsconfig.json` entry.
  - **patch 05 (render-remotion package.json exports):** the long-deferred `./tokens` entry. Adds three lines to the exports map. Rev 11 §12.3 left this optional; Rev 13 folds it in here because T2 will start consuming the tokens barrel heavily and the explicit entry kills future ambiguity.
- **Files added / touched:** ~10 new files; 1 rewritten (`viz-discovery.mjs`); 3 manual config edits.
- **Acceptance criteria:**
  - `make viz-discovery-audit` exits 0 against both packages (the new package has zero primitives, which is valid — the audit checks coverage of *listed* primitives, not that the list is non-empty).
  - `npm run typecheck -w @sa/episode-visuals` exits 0.
  - `npm run lint:ci -w @sa/episode-visuals` exits 0.
  - `make verify` passes end-to-end.
- **Estimated calendar:** 1–2 focused days.

---

#### T2 — Phase B: text/overlay primitive set

- **Maps to:** Rev 11 §2 Phase B, §4.4 (the §4 primitive catalog text/overlay rows).
- **Ships (auto):**
  - Extends the four existing `viz` primitives (`BulletReveal`, `ValueCounter`, `QuotePull`, `CodeSnippet`) additively per the R6 pattern. New optional props go on the existing components; defaults preserve byte-identical rendering for existing call sites.
  - Adds six new primitives in `packages/render-remotion/src/viz/`:
    - `LocationCard` (already partially consumed by `CaptionsDispatcher`)
    - `NumberedList`
    - `KeyValueGrid`
    - `Tagline`
    - `BadgeRow`
    - `Sidebar` (a side-panel container; not the diagram primitive, this is a layout box for captions/talking-head splits)
  - Each primitive gets a `<Name>.discovery.md` with the four required H2s (Rev 11 §8.3) and at least one harness case under `__harness__/cases/<primitive>/`.
  - Updates `discovery.manifest.json` to include all 10 primitive names.
  - Adds the new primitive's exports to `viz/index.ts` — preserving the §11.2 guard comment block at the top.
- **Ships (manual):** none expected; this is a pure additive extension. If a primitive's hook signature surprises Rod, a manual patch may flag it.
- **Files added / touched:** ~12 new files (6 primitives × ~2 files each — component + discovery doc, plus harness cases); 4 modified (existing primitives extended); 1 modified (`discovery.manifest.json`); 1 modified (`viz/index.ts`).
- **Acceptance criteria:**
  - `viz-discovery --audit` exits 0 with all 10 primitives covered.
  - Pre/post `fixture-capture` against `fixture-captions-coverage` gives zero pixel delta (the additive extensions must not regress existing dispatcher consumers).
  - Each new primitive has at least one harness case rendering cleanly via `make studio-harness`.
- **Estimated calendar:** 10 days (Rev 11 §2 Phase B).

---

#### T3 — Phase C: ambient frame furniture

- **Maps to:** Rev 11 §2 Phase C, §4 furniture rows, §10.7 placement decision (furniture lives in `@sa/episode-visuals/furniture/`).
- **Ships (auto):**
  - Six furniture primitives under `packages/episode-visuals/src/furniture/`:
    - `Whiteboard`
    - `Terminal`
    - `Dashboard`
    - `StickyNotes`
    - `FramedPosters`
    - `Plant`
  - Each ships SVG-asset-free (procedural / inline SVG per Rev 11 §1.2). The §10.7 decision left furniture episode-only-shaped, but per Rev 11 §3 it lives in `@sa/episode-visuals` rather than `@sa/comic-episodes`. The constraint is the same — no `.svg` asset imports — because shared-bar primitives must work with both `svgo: true` and `svgo: false` webpack configs (Rev 11 §1.2).
  - Each primitive gets `.discovery.md` + ≥1 harness case.
  - Updates `packages/episode-visuals/discovery.manifest.json`.
  - Adds new `FurnitureDispatcher.tsx` in `packages/comic-episodes/src/dispatchers/` per Rev 11 §3 dispatcher-per-IR-track pattern. The dispatcher reads a new IR track `furniture` that T14 will formalize; for now it's stubbed with a permissive schema.
- **Ships (manual):**
  - **patch 03 (IR placeholder):** the dispatcher reads from `IR.furniture` which T14 will formalize. Manual patch documents the temporary shape so T14 doesn't surprise the renderer.
- **Files added / touched:** ~14 new files; 1 new dispatcher; manifest + index updates.
- **Acceptance criteria:**
  - `viz-discovery --audit --package=packages/episode-visuals` passes.
  - A fixture episode `fixture-furniture-coverage` mounts one of each furniture primitive in a `gridMode: 3x3` layout and renders byte-deterministically.
- **Estimated calendar:** 10 days (Rev 11 §2 Phase C).

---

#### T4 — Phase D: notation primitives + term-binding Things 1 + 3

- **Maps to:** Rev 11 §2 Phase D, §5 (term-binding model), §6 (term-binding semantics), §4.3 (notation subpath).
- **Ships (auto):**
  - Seven notation primitives in `packages/render-remotion/src/viz/notation/`: `Equation`, `TheoremBox`, `DefinitionBox`, `LemmaBox`, `Algorithm`, `ProofStep`, `NotationGlossary`, `CitationPop`. (`paper-spine` stays in `@sa/comic-episodes`.)
  - Each consumes `KATEX_OPTIONS` from the existing `katexOptions.ts` (Phase A foundation).
  - **Term-binding Thing 1 (shared visual identity).** Wires the `\term{id}{glyphs}` macro's output (`<span class="sa-term sa-term-<id>">`) to `NOTATION_COLORS.equationHighlight` styling, sourced from `@sa/render-remotion/tokens` per Decision 0002. The wiring is a `useLayoutEffect` that runs `querySelectorAll('.sa-term')` and assigns `el.style.color` — never re-renders KaTeX per frame.
  - **Term-binding Thing 3 (caption-side highlighting via ASR word timing).** New `TermEventsDispatcher.tsx` in `packages/comic-episodes/src/dispatchers/`. Reads `audioTimeline.wordTimings` (already produced by `@sa/voice`'s Speechmatics/Whisper adapters) and applies `NOTATION_COLORS` styling to matching caption words at the exact frame the word starts.
  - Each notation primitive gets `.discovery.md` + ≥1 harness case.
  - Updates `viz/notation/index.ts` (currently empty per the Phase A stub) and `viz/discovery.manifest.json`.
  - Adds `parse-latex-terms` compiler pass to `@sa/episode-compiler/src/stages/` that validates every `\term` macro has a matching `terms` map entry.
- **Ships (manual):**
  - **patch 03 (IR schema):** `audioTimeline.wordTimings` shape addition. T4 needs the timing data; the field already exists in `EpisodeManifest` (Rev 11 §0.5 acknowledged this) but the *typed* surface in `@sa/episode-ir` needs the entry.
  - **patch 04 (compiler stage registration):** new stage `05.85-parse-latex-terms` in the compiler stage list, between `05.8-shiki-tokenize` (T10) and `05.9-music-bed`.
- **Files added / touched:** ~16 new files; 2 new dispatchers; compiler stage additions.
- **Acceptance criteria:**
  - A fixture episode with `\term{query}` in three captions renders the matching caption words in `NOTATION_COLORS.equationHighlight`, with timing within ±1 frame of the Speechmatics word-start (Rev 11 §8 acceptance, ported from E.6 acceptance).
  - `viz-discovery --audit` passes against `@sa/render-remotion/viz` (now 17 primitives) and `viz/notation` (now 7 primitives).
  - Bundle-isolation check: a notation-free fixture episode's webpack output contains zero `katex` references. This is the long-promised `@sa/render-diagnostics` bundle-isolation gate; T4 wires it through.
- **Estimated calendar:** 17 days (Rev 11 §2 Phase D estimate of ~3.5 weeks).

---

#### T5 — Phase E.1: `videoOverlay` primitive

- **Maps to:** Rev 11 §4 (Phase E.1 sub-phase).
- **Ships (auto):**
  - `packages/episode-visuals/src/overlays/VideoOverlay.tsx` with shape-cutout vocabulary (rect / rounded-rect / circle / hexagon / sticker-card-tilted) inheriting from `StickerWrapper` (Rev 11 §4).
  - New IR field `videoOverlays: VideoOverlay[]` on the moment, structurally parallel to `characters[]`.
  - New `OverlayDispatcher.tsx` in `packages/comic-episodes/src/dispatchers/`.
  - Compiler stage extension: `05-asr-align` is extended to accept MP4 input via ffmpeg audio-track extraction, then through the existing `SpeechmaticsASR` adapter from `@sa/voice` (already shipped). No new ASR infrastructure.
  - Dev-loop placeholder: when MP4 is missing, the compiler emits a `L`-level warning and writes a `.placeholder` marker.
  - Recordings convention enforcement: paths resolve via the Rev 11 §11.5 `$SA_MEDIA_ROOT/recordings/{episode-slug}/{recording-id}.mp4` convention. YAML uses semantic IDs only; the compiler resolves them.
  - `.discovery.md` + ≥1 harness case.
  - Updates `discovery.manifest.json`.
- **Ships (manual):**
  - **patch 03 (Makefile):** extend the `link-media` target to also scaffold `recordings/` alongside `generated/` and `renders/`.
  - **patch 04 (IR schema):** new `videoOverlays` field on the moment schema in `@sa/episode-ir` + `content-collections.ts` validation.
- **Acceptance criteria:**
  - A fixture episode `fixture-video-overlay-rod` with a single round-cutout Rod-human overlay renders byte-deterministically.
  - Speechmatics ASR path produces captions matching the spoken audio.
  - ASR cache hit confirmed on re-render (no re-API-call).
  - Placeholder warning fires when MP4 is missing, render proceeds.
- **Estimated calendar:** 5 days (Rev 11 §4 E.1 ~1 week).

---

#### T6 — Phase E.2: `paper-anchor` primitive

- **Maps to:** Rev 11 §4 (Phase E.2 sub-phase), §10.4-sticker (policy).
- **Ships (auto):**
  - `packages/episode-visuals/src/anchors/PaperAnchor.tsx`.
  - Wraps `@sa/image`'s existing `branded-screenshot` for arXiv URLs.
  - Compiler resolves `paper-anchor: { source: "arxiv-url-or-pdf" }` at content-gen time. Caches under `$SA_MEDIA_ROOT/anchors/`.
  - `.discovery.md` (with explicit naming of the two valid contexts per Rev 11 §10.4-sticker: cover/thumbnail and recognition anchor — uses outside these contexts are manual-review items for the Phase F agent).
  - One harness case + one fixture episode that anchors "Attention is All You Need."
- **Ships (manual):**
  - **patch 03 (IR + validator):** add `paperAnchor` field on moment schema.
- **Acceptance criteria:**
  - Fixture renders with the anchor sticker positioned at `top-right size sm` (matching Rev 11 §E.2 acceptance).
  - Second render is byte-deterministic (cached PNG hit, no network).
- **Estimated calendar:** 3 days.

---

#### T7 — Phase E.3: typed-diagram framework

- **Maps to:** Rev 11 §4 (Phase E.3 sub-phase).
- **Ships (auto):**
  - `packages/episode-visuals/src/diagrams/DiagramPrimitive.ts` — base interface + frame-clock subscription contract.
  - `packages/episode-visuals/src/diagrams/termBindingHooks.ts` — diagram-side term-binding hooks. Any diagram label written as `\term{query}` gets `data-term="query"` attribute on its rendered DOM node and resolves to `NOTATION_COLORS.equationHighlight`. This is the Thing 1 hookup at the diagram side (T4 did it at the caption side).
  - `packages/render-remotion/src/tokens/diagramTimings.ts` — standardized `build`/`reveal`/`hold`/`unbuild` durations.
  - Harness pattern extension: every diagram primitive's harness includes a "neutral-state" capture (no animation, t = hold).
  - No diagram primitives ship in T7; they ship in T8–T13.
- **Ships (manual):** none expected.
- **Acceptance criteria:**
  - The framework's types compile clean against a no-op stub diagram primitive.
  - `tokens/diagramTimings.ts` is importable from both `@sa/episode-visuals/diagrams` and the future Phase F term-binding work.
- **Estimated calendar:** 4 days.

---

#### T8–T13 — Six typed diagram primitives

Each follows the same shape: one primitive added under `packages/episode-visuals/src/diagrams/`, one `.discovery.md`, ≥2 harness cases (neutral + animated), manifest update.

| # | Name | Days | Notes |
|---|---|------|-------|
| T8 | `attention-pattern` | 5 | Token grid + multi-head heatmap. Transformer-explainer foundation. Term-binds to `\term{query}` / `\term{key}` / `\term{value}`. |
| T9 | `vector-embedding-space` | 4 | 2D/3D dots, colored clusters, optional cosine-similarity overlay. RAG/embeddings foundation. |
| T10 | `code-block` | 7 | **The Rev 12 detailed design.** See §14.4 below. |
| T11 | `sequence-flow` | 4 | Step-through with state highlighting. LLM inference walkthroughs, agent decision loops, beam search. |
| T12 | `concept-map` | 3 | Boxes-and-arrows for architecture diagrams. Memory layers, RAG pipelines. |
| T13 | `probability-distribution` | 3 | Animated bar chart for next-token logits. Companion to T11. |

Each tarball:
- **Maps to:** Rev 11 §4 (sub-phase E.4–E.9).
- **Ships (auto):** the primitive, harness cases, manifest update.
- **Ships (manual):** typically none; if a primitive needs new IR fields, those go in T14.
- **Acceptance criteria:** primitive passes viz-discovery audit; ≥2 harness cases render; fixture episode using the primitive renders byte-deterministically.

### 14.4 T10 — `code-block` (Phase E.6) detailed notes

Rev 12 is the design spec. T10's installer ships:

- `packages/episode-visuals/src/diagrams/CodeBlock.tsx` with `annotated` and `diff` modes.
- `packages/render-remotion/src/viz/notation/shiki.ts` — Shiki tokenization utility per Rev 12 §E.6.3. Lives in `viz/notation` because Shiki, like KaTeX, is a heavy opt-in dependency. Exported via the package's exports map so the webapp consumes the same utility.
- Compiler stage `05.8-shiki-tokenize` between `05-asr-align` and `05.9-music-bed`. Pre-tokenizes all `codeBlock` source at compile time so Remotion ships zero grammar bundles.
- Theme: `vitesse-dark` (default) + `vitesse-light`. Font: JetBrains Mono, non-ligature variant. Per Rev 12 §E.6.7.
- Grid mode: `3x2` opt-in per moment, auto-inferred when a `codeBlock` is present. Per Rev 12 §E.6.6.
- Annotation vocabulary: active-line highlight + arrow + side-card sticker per Rev 12 §E.6.5.
- Language coverage: TypeScript, Python, bash, JSON, YAML in the first batch. Per Rev 12 §E.6.9.
- Four harness cases per Rev 12 §E.6.11.
- Three sample episodes (TypeScript, Python, Anthropic-API-call walkthrough) per Rev 12 §E.6.12.

**Manual patches T10 likely needs:**
- **patch 03:** webpack rules in both `comic-episodes/remotion.config.ts` and `hud-sm-shorts/remotion.config.ts` for any Shiki assets (Shiki ships TextMate grammars as JSON, not as font assets, so this may turn out to be a no-op — verified during T10 dev).
- **patch 04:** `gridMode` field addition to moment schema in `content-collections.ts`.

**Acceptance criteria (Rev 12 §E.6.12):**
- All four harness cases pass `viz-discovery --audit`.
- Fixture episode renders byte-deterministically across two consecutive renders.
- Audio-bound reveal honours word timing within ±1 frame.
- Boundary-test regression: malformed `narrations` produces clear E-level compiler error.
- Anthropic-API-call walkthrough exercises `mode: "diff"` end-to-end.

---

#### T14 — E-compile: IR + validator + fixture corpus consolidation

- **Maps to:** Rev 11 §4 (E-compile parallel-track).
- **Ships (auto):**
  - Consolidated IR schema additions in `@sa/episode-ir`: `videoOverlays`, `paperAnchor`, six diagram primitive types each with typed props, `gridMode`, `audio.kind: video-passthrough`, term-binding event types.
  - Moment validator extensions in `content-collections.ts`.
  - Fixture corpus expansion: one fixture episode per major primitive added in T5–T13. Each fixture is small (1–3 moments) and exercises one primitive's IR shape.
  - `@sa/render-diagnostics` capture/diff baselines for each fixture.
- **Ships (manual):**
  - **patch 03:** documents the consolidated schema for the Phase F agent's `MomentComposer` limb (Rev 11 §7).
- **Acceptance criteria:**
  - `make verify` passes across all workspaces with the new schema.
  - Every fixture episode from T5–T13 still renders byte-deterministically against its T14-validated schema.
- **Estimated calendar:** 5 days. Can ship in chunks (one per upstream tarball) if calendar pressure demands; full consolidation is the cleanest exit.

---

#### T15 — Phase F: `PaperToEpisode` agent + term-binding Thing 2

- **Maps to:** Rev 11 §7 (agent + limb set), §5 (Thing 2 deferral to Phase F).
- **Ships (auto):**
  - Manager agent + eight limbs per Rev 11 §7: `QuackPaperFetch`, `LatexParser`, `PaperStructurizer`, `NarrativeMapper`, `DialogueGenerator`, `EquationExtractor` (inserts `\term` macros), `FigureTranslator`, `MomentComposer`, `EpisodeValidator`, and the new `TermBindingLimb` (Rev 11 §7 — implements Thing 2).
  - Thing 2 wiring: given a narration with `\term{query}` and a diagram primitive with a node labelled `\term{query}`, the limb emits the synchronous animation timeline that the T7 diagram framework subscribes to. The node pulses / fades-in / glows at the same word-timing the caption highlights.
  - Three sample papers driven end-to-end per Rev 11 §9.2.
- **Ships (manual):**
  - Several. Agent configuration touches multiple hand-tuned files (system prompts, retry policies, model selection). Each gets a dedicated patch doc.
- **Acceptance criteria (Rev 11 §9.1 Phase F + §9.2 end-to-end):**
  - Rod hands the agent an arXiv ID + Commander's Intent prompt, receives a draft episode YAML, makes ~30 minutes of dialogue edits, ships a 5-minute episode visually polished enough for an Anthropic dev-rel contact.
  - The fixture from T4's Thing 3 acceptance, extended with a diagram containing a node labelled `\term{query}`, has that node animate at the same word-timing the caption highlights. Within ±1 frame.
- **Estimated calendar:** 20 days (Rev 11 §2 Phase F ~4 weeks; +1 week for Thing 2 work moved here from Phase D).

---

## 15. Cross-session handoff discipline

The 15-tarball plan will span multiple Claude sessions. Each session needs to determine three things without trusting prior session memory: what's been applied, what the current SOW revision is, and what the next tarball should be.

### 15.1 Three independent signals for "what's been applied"

- **Signal 1 — `discovery.manifest.json` arrays.** `packages/render-remotion/src/viz/discovery.manifest.json` and `packages/episode-visuals/discovery.manifest.json` are the authoritative lists of primitives that have shipped. Reading them gives a primitive count; cross-referencing against the T2–T13 tarball list tells you which sub-phases are done.
- **Signal 2 — fixture corpus.** Every tarball that ships a substantive primitive also ships a fixture episode under `content/episodes/fixture-*.md`. `ls content/episodes/fixture-*.md` is a fast inventory of which primitive paths have shipped end-to-end.
- **Signal 3 — applied tarball READMEs.** Phase A deliverable left no in-tree breadcrumb after self-deleting the source tarball. Rev 13 amends this convention: every tarball's `install.sh` Phase 7 ALSO writes a one-line breadcrumb to `.sa-applied-tarballs.log` (gitignored) recording the tarball name + apply timestamp + git SHA. A future Claude greps this log to get the apply history.

These three signals are deliberately independent. If `discovery.manifest.json` says a primitive shipped but the fixture is missing, the install was partial. If the breadcrumb log lists a tarball but the manifest doesn't reflect it, the installer hit a failure mode that didn't fully apply. Three sources of truth means no single corruption mode can hide.

### 15.2 Reading the SOW state

A future Claude opening any Rev 13+ SOW should:

1. Read the §12 status snapshot to understand the rev-author's intended starting state.
2. Run `make verify` to confirm the repo is in a state the SOW recognizes.
3. Read `.sa-applied-tarballs.log` to see what tarballs have shipped since the SOW revision was authored.
4. Read both `discovery.manifest.json` files for primitive coverage.
5. `ls content/episodes/fixture-*.md` for fixture coverage.

If all four signals agree, proceed with the next tarball in the index. If they disagree, stop and ask Rod.

### 15.3 When a tarball's installer fails

The `install.sh` "expected pre-refactor shape" fail is the canary. Causes, in order of likelihood:
1. **Tarballs applied out of order.** A later tarball touched the same file in a way that invalidated this tarball's anchor. The fix is to either apply the missing prereq first, or escalate to Rod to manually patch the anchor.
2. **Prior tarball was applied but not committed.** Working tree has prior changes; this tarball's pre-flight expected them to be different. Check `git status`.
3. **Hand-edits in the target file.** Rod made a local edit between tarballs. Read the diff, manually splice, re-run.

In any case: never bypass the pre-flight by editing the installer. The pre-flight exists precisely to catch states the installer can't safely apply against.

### 15.4 SOW revision discipline

Rev 13 is the implementation plan. Subsequent revisions either:
- **Rev N+1 close-out**, modelled on Rev 11's close-out of Rev 10 — documents tarballs applied since Rev N, updates §12 status snapshot, re-evaluates §16 open items. Authored when ≥3 tarballs have shipped and the §12 snapshot is materially stale.
- **Rev N+1 design amendment**, modelled on Rev 12's E.6 detailed design — adds detailed design for a tarball that was scoped speculatively in Rev N. Authored before the corresponding tarball ships (E.6 design landed Rev 12 *before* T10 ships under Rev 13 plan).
- **Rev N+1 hygiene patch** — small reframes, item additions to §16, no substantive changes.

A future Claude should not author a new revision casually. The right cadence is roughly one revision per 3–5 tarballs, plus one per major scope question.

### 15.5 If Rev 13's tarball numbering becomes outdated

If a future Claude reorders, splits, or merges tarballs (e.g. T6 gets folded into T5 because they share the same IR field addition), the right move is:
1. Author a Rev 14 amendment to §14.1 documenting the new tarball index.
2. Preserve T# numbers for tarballs that have already shipped.
3. Use letter suffixes (T5a, T5b) for splits; use a new number (T16) for newly-discovered work.

The tarball number is a stable handle. Don't recycle.

---

## 16. Open items (Rev 13)

Carried forward from Rev 12 §12 with status updates:

1. ~~**Code-with-annotation deep design.**~~ **CLOSED by Rev 12.**

2. **Eslint stale-reference grep.** Unchanged. Low-priority hygiene. Track via §16; not a tarball.

3. ~~**Optional: explicit `./tokens` export in `@sa/render-remotion`'s exports map.**~~ **FOLDED INTO T1.** Rev 13 ships this as a manual patch alongside the chassis tarball.

4. ~~**viz-discovery CLI generalization.**~~ **FOLDED INTO T1.** Rev 13 ships the `--package=<dir>` flag as part of the chassis. The Makefile patch in T1 wires the audit to run against both packages.

5. **`terminal` primitive design.** Unchanged from Rev 12 §12. Scope per Rev 12 "Carved-out future primitives." Decide before any episode needs shell simulation. Not in the Rev 13 plan — will be a future T16+ if scheduled.

6. **`chatTurn` primitive design.** Unchanged from Rev 12 §12. Decide before any Anthropic-API showcase episode is scheduled. Not in the Rev 13 plan.

7. **`narrations` schema settling.** Unchanged from Rev 12 §12. After 3–5 episodes ship with `codeBlock` (T10 deliverable), audit which disambiguation knobs got used. Likely outcome: simplify. Schedule the audit ~6 weeks after T10 ships.

8. **(New in Rev 13) Tarball breadcrumb log convention.** §15.1 introduces `.sa-applied-tarballs.log`. T1's installer is responsible for creating it on first apply and adding the first entry. Subsequent tarballs append. The format: one line per apply, `<tarball-name>\t<ISO-timestamp>\t<git-sha-at-apply>`. Gitignored.

9. **(New in Rev 13) `make verify` extension.** After T1 ships, `make verify` should also run `viz-discovery --audit` against both packages. The Phase A deliverable's `make verify` already runs lint + typecheck + test; adding the audit step is the right place for the bundle-isolation gate to grow over time as T4 and downstream tarballs add bundle checks.

---

## 17. Recommended starting point for next session

T1 (chassis) is the natural first tarball. It's small (1–2 days), has no Rod-decision dependencies, and unblocks every subsequent tarball mechanically. T1's installer is also the simplest case for shaking out any installer-convention bugs before the larger tarballs land — better to find a `perl` quoting issue on a 10-file chassis than on a 30-file Phase B.

If the next session can fit it, T2 (Phase B) and T3 (Phase C) can also ship — they're parallel-safe per §14.2 and each is a ~10-day commitment that can be broken into 2-3 tarballs if needed. Realistic next-session deliverable: T1 alone, or T1 + a Phase B partial (the four additive extensions, leaving the six new primitives for the session after).

Whatever ships from this Rev 13 plan, the next Claude opening it should:
1. Run `make verify` to confirm starting state.
2. Read this section and `.sa-applied-tarballs.log` to confirm prior state.
3. Pick the next un-shipped tarball from §14.1.
4. Author the tarball following §13.
5. Ship + update §12 status if a Rev N+1 close-out is due.

---

*End of Rev 13.*

**Carry-forward note.** Rev 12 remains authoritative for the E.6 detailed design. Rev 11 remains authoritative for the §10 decisions, the package shape, and the term-binding scope split. Rev 10 remains authoritative for the Phase A close-out details. Rev 13 is the operational layer on top — work plan, conventions, handoff. Where Rev 13 condenses prior text, the prior revisions are the source of truth for depth.

# SOW Rev 14 — Lint OOM debt acknowledgment + T16 promotion

**Revision date:** 2026-05-27
**Supersedes:** Rev 13 (roster expansion only; all Rev 13 §§ remain in force except as amended below)
**Authoring context:** post-T7 (`phase-e3-diagram-framework`) shipping. Verification surfaced a latent eager-Program-loading OOM in `@sa/render-diagnostics`' `lint:ci` that was triaged and patched tactically. This revision documents that debt and adds a new tarball that pays it down properly.

---

## §0 Why this revision

SOW Rev 13 was authored when the typed-linter strategy was working comfortably within Node's default 4GB heap. After T7 landed on 2026-05-27, `make verify-full` began OOMing in `@sa/render-diagnostics`' `lint:ci`. Investigation showed T7 was not the cause — the lint config has been one straw away from OOM for several tarballs already. T7 was simply the increment where cumulative heap arithmetic crossed the threshold.

A tactical heap bump was applied to unblock verification. The fix works but addresses the symptom, not the cause. Rev 14 names that debt explicitly and adds a new tarball (T16 `phase-z-lint-modernize`) to the roadmap with promotion triggers that pull it forward if the workaround stops being sufficient.

## §1 Findings recap — what surfaced after T7

Diagnostic ladder against `packages/render-diagnostics`:

| Test | T7 applied | Cache | Heap | Result |
|---|---|---|---|---|
| 1 — isolated | yes | warm | 8GB | pass |
| 2 — T7 stashed | no | cold | 4GB | pass |
| 3 — T7 present | yes | cold | 4GB | **OOM** |

`TIMING=1 DEBUG=typescript-eslint:*` was decisive. The parser detected single-run mode and eagerly created 32 TypeScript Programs from the 25-entry `parserOptions.project` array before parsing any of render-diagnostics' own files. Roughly 14 seconds of pre-work happened before render-diagnostics' turn arrived; because it is alphabetically the last workspace linted, V8's heap was at peak occupancy when its turn came.

`render-diagnostics` itself does not import from any `@sa/*` package — only `node:*` and relative imports (verified by grep). The OOM is therefore structural rather than dependency-driven: eager Program loading scales with the project array; each new workspace adds another Program; each tarball that enlarges an existing workspace's type surface enlarges that workspace's Program. T7 enlarged `episode-visuals` (the `diagrams/` subtree pulls `render-remotion/tokens` + `render-remotion/viz/notation` transitively), and that was the increment that pushed the cumulative load past 4GB.

If T5 or T6 had shipped first, one of them would likely have been the straw instead. The mechanism is independent of T7's content.

## §2 Tactical workaround (applied 2026-05-27)

Single-line change in `packages/render-diagnostics/package.json`:

```json
"lint:ci": "NODE_OPTIONS='--max-old-space-size=6144' ESLINT_STRICT=1 eslint src test vitest.config.ts --max-warnings=0 --cache --cache-location ../../node_modules/.cache/eslint"

```

6GB chosen because Test 1's 8GB run passed with margin and 6GB gives several additional tarballs of headroom before the next straw breaks. `make verify-full` is green again.

**This is explicitly debt.** Specifically:

* It assumes developer machines have the memory to spare. They mostly do today; this is not a permanent assumption.
* It does not solve the underlying problem. Each new tarball that grows a workspace's type surface eats into the new 2GB of headroom.
* It will recur. The next OOM will require raising 6GB to 8GB, then to a number that is no longer credible on a laptop.
* The 6GB number was a pragmatic guess. It is not load-bearing and no analysis backs the specific value beyond "Test 1's 8GB passed, so 6GB likely has margin."

## §3 Long-term solution — migrate to `projectService: true`

The structural fix is to move off eager `parserOptions.project: [array]` configuration onto typescript-eslint v8's lazy `projectService: true`. The service builds Programs on demand per file rather than eagerly per workspace, which is exactly the right tradeoff for a 25-workspace monorepo. Reference: [https://typescript-eslint.io/packages/parser/#projectservice](https://typescript-eslint.io/packages/parser/#projectservice).

The migration shape in `eslint.config.mjs`:

```js
parserOptions: {
  projectService: true,
  tsconfigRootDir: import.meta.dirname,
  // remove the whole project: [...] array
}

```

The change in lines is small. The validation cost across 25 workspaces is the real expense.

### Known migration risks (must be addressed in T16's scope)

**Files outside any tsconfig.** `eslint.config.mjs` itself, root `scripts/`, `content-collections.ts`, and likely some app-level config files (`postcss.config.*`, etc.) will fail with "Parsing error: file was not found by the project service" until they are added to an `allowDefaultProject` allowlist. The migration recipe is iterative: enable `projectService`, run lint, observe failures, add to the allowlist, repeat until clean.

**`apps/web/tsconfig.eslint.json` ambiguity.** This tsconfig is currently the only one that includes `.content-collections/generated/`. `projectService` picks the closest tsconfig per file, which means apps/web files may default to `tsconfig.app.json` and the generated content-collections code may stop being typecheckable by the linter. Resolution paths: either consolidate `tsconfig.eslint.json`'s `include` list into `tsconfig.app.json` (preferred — fewer tsconfigs to reason about) or verify empirically that the service picks correctly per file and document the rationale for keeping both. Either path needs explicit validation, not just config inspection.

**Latent type errors becoming visible.** Some files currently lint clean because the eager array's first matching Program covers them. With `projectService`, each file resolves to the tsconfig that actually owns it, which is more correct but may surface previously-hidden errors. Files in `packages/studio/`, `apps/preview/`, `packages/sa-agents/`, and the existing barrel-hop boundary blocks are the most likely candidates. The five existing unsafe-rule disable blocks may need adjustment, addition, or (in the best case) removal.

**Branch-only validation.** The migration must be developed on a branch and confirmed to leave `make verify-full` green before promoting to main. Unlike most tarballs in the Rev 13 sequence, T16 is not "ships and gets verified in the same session" — the verification surface is the entire monorepo's lint output.

## §4 New roster entry — T16 `phase-z-lint-modernize`

Inserted after T15 in the §14.1 roster. Effort estimate 2–3 days: config change small, per-workspace validation real.

### Scope

1. Migrate `eslint.config.mjs` STRICT block from `parserOptions.project: [array]` to `projectService: true` with `tsconfigRootDir: import.meta.dirname`.
2. Audit and populate `allowDefaultProject` for files outside any workspace tsconfig.
3. Resolve the `apps/web/tsconfig.eslint.json` question — either consolidate into `tsconfig.app.json` or document the rationale for keeping it separate.
4. Revert the render-diagnostics heap bump in its `package.json` `lint:ci` script (back to the un-prefixed form).
5. Add a `verify-full` CI guard: any workspace's `lint:ci` containing `NODE_OPTIONS=--max-old-space-size` is treated as a regression signal and fails the verification.
6. Audit the five existing unsafe-rule boundary blocks for whether the new per-file Program resolution changes their necessity. Some may become unneeded; others may need to be tightened or relocated.

### Position in the roadmap

End-of-roadmap by default, sequenced after T15 (Phase F TermBindingLimb). It ships last because (a) it is purely infrastructural — it ships no product capability — and (b) the migration is easier to verify after all the diagram primitives (T8–T13) are in tree and the type surfaces have stabilized. Validating against a moving target is wasted work.

### Promotion triggers — pull T16 forward if any of these fire

* **Trigger A:** A subsequent tarball OOMs `make verify-full` even with the render-diagnostics heap raised from 6GB to 8GB.
* **Trigger B:** A new workspace addition requires growing the `parserOptions.project` array further. Each entry contributes to the eager load; we should not be making the problem worse.
* **Trigger C:** A `typescript-eslint` major version bump alters eager-load behavior or deprecates the `project: [array]` syntax.

Treat trigger A as the hard one. If we hit 8GB and OOM, the next bump would be 12GB or 16GB — no longer credible as a stopgap on a developer laptop. At that point we are past the patching window and T16 must be promoted immediately, regardless of where in the T5–T15 sequence we are.

## §5 Install discipline — amendment to Rev 13 §13

Until T16 lands, the install discipline for any tarball that adds a new `tsconfig.json` to a workspace is to also add the path to the `eslint.config.mjs` STRICT block's `parserOptions.project: []` array. This is the current Rev 13 practice and remains the rule for T5–T15.

After T16 lands, the rule inverts: new tsconfigs must be reachable by `projectService` (which they generally will be, since the service searches upward from each linted file). The install-script preflight in any post-T16 tarball that adds a tsconfig should grep `eslint.config.mjs` for `projectService` versus `project: [` to detect which regime is in effect and apply the appropriate check.

The Rev 13 §13.5 README contract for each tarball is extended with one line: any tarball authored before T16 ships must include in its "Items still open" section the note *"adds N tsconfig(s) to parserOptions.project; T16 will migrate the array away."*

## §6 Lesson

Eager Program loading via `parserOptions.project: [array]` was always going to bite once the monorepo grew past a certain size. The 25-entry array was a path-of-least-resistance configuration choice that accumulated debt invisibly — each tarball added a tiny amount of heap pressure, none of them visible in isolation, none of them attributable to any single piece of work. T7 was simply the increment where cumulative pressure crossed Node's default 4GB threshold.

The proper architecture was always `projectService`. The lazy approach trades a small amount of per-file overhead for not holding every workspace's type graph in memory at once, which is exactly the tradeoff a 25-workspace monorepo should be making.

The 6GB heap bump is a deliberate decision to defer the architectural fix until a more opportune moment — specifically, until after T15 when the type surfaces stop moving. It is not a fix and should not be treated as one. The `verify-full` CI guard added in T16 (§4 item 5) is the mechanism that prevents the workaround from quietly outliving its welcome.

The general lesson, beyond the specific lint config: configurations that scale linearly with the size of the monorepo are debt the moment they are written, even if they are not yet biting. Worth scanning the rest of Rev 13's infrastructure assumptions with that lens at some point.

## §7 Updated tarball roster

The Rev 13 §14.1 roster is amended as follows:

```
T1  chassis                              ✓ shipped
T2  text-overlays                        ✓ shipped
T3  furniture                            ✓ shipped
T4  notation                             ✓ shipped
T5  phase-e1-video-overlay               pending
T6  phase-e2-paper-anchor                pending
T7  phase-e3-diagram-framework           ✓ shipped (2026-05-27 — surfaced the lint OOM)
T8  phase-e4-matrix-diagram              ✓ shipped (2026-05-27)
T9  phase-e5-point-cloud-diagram         pending
T10 code-block (Rev 12 detailed design)  pending
T11 phase-e6-sequence-diagram            pending
T12 phase-e7-graph-diagram               pending
T13 probability-distribution             pending
T14 phase-e-compile-integration          pending
T15 Phase F TermBindingLimb              pending
T16 phase-z-lint-modernize               pending  (NEW — added by Rev 14)

```

The 16-tarball plan supersedes Rev 13's 15-tarball plan. No other tarball numbering changes; T5–T15 retain their Rev 13 scope and dependency relationships.

## §8 Status snapshot for the next session

For continuity, the live state as of this revision:

* **Shipped:** T1, T2, T3, T4, T7 (plus maintenance: tokens-consolidate-fix, notation-eslint-fix).
* **Tactical workaround in force:** `packages/render-diagnostics/package.json` `lint:ci` runs with `NODE_OPTIONS='--max-old-space-size=6144'`. Documented here in §2; to be reverted in T16 (§4 item 4).
* **Next natural tarball:** T8 `phase-e4-attention-pattern` — the first diagram primitive on the T7 framework. T5 and T6 remain independent and viable, but T8 is the most strongly motivated by what just shipped.
* **Watch for:** any `verify-full` OOM on subsequent tarballs. If it happens at 6GB and a bump to 8GB silences it, accept that as a yellow flag; if it happens at 8GB, promote T16 immediately per §4 trigger A.

## §9 Standing convention — primitive + helper pattern for `@sa/episode-visuals/diagrams`

Established by T8 (`phase-e4-matrix-diagram`). The convention applies to every typed diagram primitive in `packages/episode-visuals/src/diagrams/`:

1. **Each primitive is generic.** It carries no domain vocabulary. `MatrixDiagram` knows about labeled 2D matrices, not about attention. Future `PointCloudDiagram` will know about scatter plots, not about embeddings. The primitive renders rendering; nothing else.
2. **Application-specific vocabularies live in helpers.** Pure functions in `diagrams/helpers/` translate domain inputs (`tokens`, `pattern`, `heads` for attention; `points`, `clusters` for embedding space; etc.) into the primitive's Props. The TypeScript return type names the target primitive. Helpers carry the keywords the Phase F authoring agent searches on.
3. **Helpers ship discovery docs.** `helpers/<name>.discovery.md` with the four required H2 sections, same as primitives. The `viz-discovery --audit` CLI enforces this (extended in T8 to walk helpers).
4. **Helpers do not render.** Pure functions only — no React, no Remotion, no hooks, no side effects. If a helper feels like it needs to render, the primitive needs extending instead.
5. **The bar for adding a helper is "appears in three or more episodes."** Single-episode applications use the primitive directly. The helper library accretes only what recurs.
6. **The manifest carries two lists.** `discovery.manifest.json` schema (T8+):

```json
{
  "primitives": ["MatrixDiagram"],
  "helpers": ["attention"]
}

```

Pre-T8 manifests (`primitives` only) remain valid; `helpers` defaults to empty.

Full reference: `packages/episode-visuals/src/diagrams/helpers/README.md` (installed by T8).

This convention applies to `@sa/episode-visuals/diagrams` only. Other typed-primitive surfaces (`render-remotion/viz/`, `render-remotion/viz/notation/`) are not retroactively re-organized; their existing direct-rendering pattern stays as-is. New typed-primitive subtrees in future packages SHOULD adopt the primitive + helper pattern by default, but this is a recommendation not a hard rule — only the diagrams subtree is mandated.

# SOW Rev 15 — Payload-runtime reconciliation discipline + T8 hardening lessons

**Revision date:** 2026-05-28
**Supersedes:** Rev 14 (adds new discipline §§ and corrects the status snapshot; all Rev 14 §§ remain in force except §8, which is replaced by §15 below)
**Authoring context:** post-T8 (`phase-e4-matrix-diagram`) live install. T8's installer mechanics were correct on first delivery, but five payload bugs surfaced one at a time during the user's real `install` / `remotion studio` runs — each one a case of the payload assuming a shape of the real `@sa/*` runtime that the build sandbox could not observe. This revision codifies the discipline that prevents that failure mode, captures the architectural lesson that structurally eliminated one whole bug class, and records the corrected conventions T9–T13 must copy.

---

## §0 Why this revision

T8 was the first tarball to ship a primitive that actually *renders against the real brand and token runtime* rather than just registering framework scaffolding. Its installer was idempotent and mechanically correct on the first try — every sentinel, perl edit, `.bak`, and verify check held. But once the user ran it on their machine and opened Remotion studio, five distinct bugs surfaced in sequence, every one of them invisible from the build sandbox because the sandbox has no copy of `@sa/brand` or `@sa/render-remotion` to compile or render against.

This is not a T8-specific accident. It is a structural gap between what the sandbox can verify (installer mechanics) and what only the live repo can verify (TypeScript correctness and render output against the real runtime). Rev 15 names that gap, defines the discipline that closes most of it, and records the lessons so T9–T13 — which copy T8 as their reference implementation — inherit the corrected patterns rather than the buggy ones.

## §1 The five T8 bugs and their single root cause

Every bug below shares one root cause: **the payload assumed a shape of the real codebase that the sandbox could not observe.** They are listed not to dwell on them but because each one teaches a specific reconciliation check that §2 turns into a rule.

1. **§11.2 grep false positive.** The installer's bundle-isolation guard grepped for `export * from "./diagrams"` to detect a forbidden re-export. The real `episode-visuals/src/index.ts` quotes that exact pattern *inside a guard comment* as an example of what not to do. The grep matched the comment. Root cause: pattern-matching a source file without accounting for the file containing examples of the pattern in comments.

2. **`AbsoluteFill` unused import.** `MatrixDiagram.tsx` imported `AbsoluteFill` out of habit (every harness case uses it) but the primitive renders into a plain `<div ref>` for the term-binding DOM walk. The typed linter flagged it as an unused-import error. Root cause: the sandbox never ran the real eslint config against the real file, so the lint error was invisible.

3. **`@sa/render-remotion/tokens` broken exports map.** Studio's webpack could not resolve `@sa/render-remotion/tokens` — the package.json `exports` field pointed `./tokens` at `./src/tokens/index.ts`, a path retired by the earlier tokens-consolidate-fix (which moved everything to `./src/tokens.ts` but updated only the tsconfig `paths` alias, not the `exports` field). tsc resolves via `paths`; webpack honors `exports` strictly. Latent since the consolidate-fix; T8 was merely the first diagram bundled through webpack. Root cause: two independent module-resolution mechanisms (tsc `paths` vs. package `exports`) silently disagreed, and nothing exercised the webpack path until now.

4. **`neutral-hold` rendered empty.** The harness neutral-hold case used `startFrame: -3000` intending to land deep in the hold phase. A large negative startFrame makes `localFrame` large and *positive*, which lands past `unbuildEnd` — the phase resolved to `unbuild` with progress 1, driving `overallOpacity` to 0. (T7's no-op case used `-60`, which lands in hold by luck of a smaller magic number.) Root cause: phase math reasoned about in the abstract rather than against the real `DIAGRAM_TIMINGS` constants.

5. **All cells rendered black.** `MatrixDiagram` parsed brand color tokens with a 6-digit-hex `hexToRgb` and interpolated in RGB. The real brand tokens are `hsl(...)` strings (`colors.primary = "hsl(24, 85%, 55%)"`). `parseInt("hsl...", 16)` returns `NaN`, every cell resolved to `#000000`. The notation primitives never hit this because they pass tokens straight to CSS, which accepts any color format; `MatrixDiagram` was the first consumer to *parse* a token. Root cause: the payload assumed token color *format* (hex) without observing the real tokens (hsl).

The through-line is unambiguous. None of these are logic errors in isolation — they are all the same epistemic error: writing code against an assumed runtime surface instead of the observed one.

## §2 New discipline — payload-runtime symbol reconciliation (binding for all future tarballs)

Before any tarball that ships renderable or compilable payload is packaged, the author MUST reconcile every external symbol the payload references against the real source. This is a hard preflight, not a nicety. It is the single highest-leverage check available because it closes four of the five §1 bug classes at authoring time rather than at studio-run time.

The reconciliation procedure:

1. **Enumerate every external import the payload makes.** Grep the payload for every `@sa/*` import and every member access on an imported symbol — `NOTATION_COLORS.equationHighlight`, `colors.primary`, `diagramPhaseFromFrame`, `@sa/render-remotion/tokens`, `@sa/brand` member names, every subpath import. Produce a flat list.

2. **For each symbol, confirm against the real source with the operator.** For each entry, the operator runs a `grep` (or paste) against the real package source confirming: (a) the symbol exists, (b) its export name is exactly as referenced, (c) for values that will be *parsed or transformed* rather than passed through, its runtime *shape and format* (a color's string format, an object's key names, a function's return type).

3. **Confirm every non-wildcard `exports` subpath the payload imports resolves to a real file on disk.** This is the bug-3 check. Any `@sa/foo/bar` import must have a matching `exports["./bar"]` entry whose target file exists. tsc passing is not sufficient evidence — webpack and tsc use different resolvers.

4. **For any token or design value the payload transforms, confirm format before writing the transform.** This is the bug-5 check. Never assume hex, never assume any particular CSS color format, never assume an object's key set. Observe it first.

5. **Run the real typed linter against the payload's new source files if at all possible.** If the operator can run `eslint` against the new files in the real repo before the tarball is finalized, that catches bug-2 (unused imports) and any other lint-config-specific error the sandbox cannot see.

The reconciliation output is recorded in the tarball's README under a new required heading **"Runtime reconciliation"** listing each external symbol checked and the source location that confirmed it. This makes the check auditable and gives the next tarball a starting inventory.

The principle stated plainly: **the sandbox verifies installer mechanics; only the live repo verifies runtime correctness. Do not ship payload that depends on an unobserved runtime shape.** When the shape cannot be observed from the sandbox, it must be confirmed with the operator before packaging — not discovered one studio-run at a time.

## §3 Architectural lesson — depend on contracts, not formats

Bug 5 was not merely a parsing error; it was an architectural coupling. `MatrixDiagram` coupled itself to the *format* of the brand color token (6-digit hex) when all it needed was the token's *value* as an opaque CSS color string. The fix was not "write a better color parser" — it was to stop parsing entirely.

The corrected design interpolates **opacity over a single resolved color** rather than interpolating between two parsed colors. Each cell renders the brand color (in whatever format the token happens to be — hex, hsl, `var()`, named) at an opacity proportional to its value, over a faint constant-opacity track. The primitive never inspects the color string's internals. This:

- Works with any CSS color format the tokens use, now or later.
- Survives a future migration of the tokens to CSS variables (`hsl(var(--primary))`) with zero changes.
- Reads better visually — intensity-as-opacity is the standard heatmap idiom.
- Eliminates the entire bug *class*, not just the instance: the diverging and categorical ramps were rewritten the same way, so no ramp parses a color.

The general rule this codifies, binding on all future primitives: **a primitive may consume a design token only as an opaque value passed through to a rendering API that accepts it. A primitive must not parse, decompose, or interpolate the internals of a design token.** If a visual effect seems to require interpolating between two token colors, express it as opacity, lightness via CSS, or layered marks instead. The moment a primitive does `parseInt` or string-slicing on a token, it has coupled itself to a format that is not its to own.

This rule is the structural reason bug 5 will not recur in T9–T13: the reference implementation they copy no longer contains any color parsing.

## §4 Convention correction — `staticHold` replaces the negative-startFrame neutral-hold idiom

The T7 harness convention instructed every diagram primitive to ship a `neutral-hold` case using a "large negative `startFrame`" to render the primitive statically in its hold phase. Rev 15 retires that instruction. It was fragile (it depended on the exact `DIAGRAM_TIMINGS` constants — a large negative number overshoots into the unbuild phase, as bug 4 demonstrated) and it documented frame arithmetic that the next five primitives would have copied verbatim.

The corrected convention: every diagram primitive carries a **`staticHold?: boolean`** prop that short-circuits the lifecycle phase math to a fully-built, non-animating frame — axes up, cells/marks revealed, no entrance, no exit — regardless of the composition's current frame. The neutral-hold harness case sets `staticHold` on the primitive element (not inside any author helper — helpers take domain inputs, not primitive lifecycle flags). This removes the dependency on frame arithmetic entirely and gives the pixel-diff pipeline a deterministic capture.

Binding requirements for T9–T13:

1. Every diagram primitive MUST implement `staticHold?: boolean` with the documented semantics (force `buildT=1, revealT=1, unbuildT=0`, phase = hold).
2. The `neutral-hold` harness case MUST use `staticHold` on the primitive, never a negative `startFrame`.
3. The `staticHold` flag is a primitive prop, never a helper input. If a harness case constructs props via a helper, it spreads the helper result and adds `staticHold` as a separate JSX prop: `<Primitive {...helperProps} staticHold />`.

The T7 `NoOpDiagram` and its neutral-hold case still use the old `-60` idiom. They work today by luck of the smaller constant, but they model the wrong pattern. They are scheduled for correction in the maintenance tarball named in §6 — attributed to T7, not T8, since they are T7's files.

## §5 Smoke-test scope — what the sandbox can and cannot prove

To prevent the §1 gap from being mistaken for a testing failure, this section states plainly what the build-sandbox smoke test does and does not establish, so future sessions calibrate trust correctly.

The sandbox smoke test (synthetic monorepo + dry-run + real install + verify + audit) **proves**: installer idempotency, sentinel detection, `.bak`-on-first-touch, atomic temp-and-move, perl/sed edit correctness against representative file shapes, phase skip logic, repo-root detection, the `--check`/`--help`/`--apply` modes, and the verify-check accumulation. These are mechanical properties and they have held reliably across T7 and T8.

The sandbox smoke test **cannot prove**: that the payload TypeScript compiles against the real `@sa/*` packages, that it passes the real typed-lint config, that imported symbols exist with the referenced names, that `exports` subpaths resolve under webpack, that design tokens have the assumed format, or that the rendered output is visually correct. These require the real runtime and are the operator's verification surface.

The discipline in §2 is what bridges most of that second list at authoring time. The residual — visual correctness of the render — remains a live-repo check by nature and is expected to be confirmed in studio. That is acceptable; what is not acceptable is shipping compile/resolve/format errors that §2 would have caught.

## §6 Maintenance tarballs spawned by the T8 session

Two maintenance concerns surfaced during the T8 live debugging that are not T8's to own and are tracked as separate tarballs with their own breadcrumbs:

**`render-remotion-exports-fix`** (render-remotion concern, predates T8). Repoints the `./tokens` entry in `packages/render-remotion/package.json` `exports` from the dead `./src/tokens/index.ts` to `./src/tokens.ts`; removes the leftover `src/tokens/index.ts.bak` and the now-empty `src/tokens/` directory (the consolidate-fix renamed the live subdir to `tokens.dead/` but left this stale `.bak`). Verify step MUST check that every non-wildcard `exports` target resolves to a file on disk — this generalizes the §2 item-3 check into a permanent guard so this class is caught on drift rather than at studio time. Sentinel: a marker in the package.json `$comment` or a breadcrumb entry.

**`diagram-neutral-hold-fix`** (T7 concern). Adds `staticHold` to `NoOpDiagram` and converts T7's no-op neutral-hold harness case to use it, per §4. Attributed to T7 because they are T7's files; bundling them into T8 would misattribute the fix and muddy the breadcrumb log — same discipline applied to tokens-consolidate-fix and notation-eslint-fix.

Both follow the Rev 13 §13 installer contract and ship independently of the T8 re-cut.

## §7 T8 re-cut — corrected artifact of record

The originally delivered `phase-e4-matrix-diagram.tar.gz` was patched live on the operator's machine via a sequence of python/sed edits. The artifact of record must match the applied state so a clean re-clone or a second operator does not replay the five bugs. The re-cut folds in, in the payload itself:

1. §11.2 comment-aware grep (`grep -v '^[[:space:]]*//'` before the pattern grep) in both `install.sh` and `verify.sh`. Known limit: strips only full-line `//` comments, not inline or block comments. Acceptable because the real enforcement is the `@sa/render-diagnostics` bundle check, not this tripwire.
2. `AbsoluteFill` import removed from `MatrixDiagram.tsx`.
3. `staticHold` prop on `MatrixDiagram` + neutral-hold case using it as a JSX prop + corrected case-header comment (no "large negative startFrame" guidance).
4. The opacity-over-color `cellStyle` rewrite — no color parsing, brand colors imported by name, all three ramps format-agnostic.
5. README harness-convention section corrected to document `staticHold`, and a new "Runtime reconciliation" section per §2.

The re-cut carries the same sentinels and remains idempotent against an already-patched live repo (all phases skip).

## §8 The deeper pattern across Rev 14 and Rev 15

Rev 14 §6 observed that configurations scaling linearly with monorepo size are debt the moment they are written. Rev 15 adds a sibling observation about a different axis:

**Code that depends on an unobserved property of another part of the system is latent breakage, regardless of whether it currently works.** The tokens `exports` map (bug 3) "worked" for every consumer until the first webpack-bundled one. The `-60` neutral-hold (bug 4 in T7's case) "works" until `DIAGRAM_TIMINGS` shifts. The hex parser (bug 5) "would have worked" if the tokens had been hex. Each was a dependency on an assumed property — a resolution mechanism, a timing constant, a color format — that no test exercised until a new consumer arrived.

The two revisions together suggest a periodic audit lens worth a dedicated pass at some point: walk the monorepo's cross-module dependencies and flag every place where one module depends on a *property* of another (its config shape, its token format, its resolution behavior, its timing constants) rather than on a stable contract. Those are the latent bug sites. The §2 discipline handles this for tarball payloads going forward; the existing tree has not been swept with this lens.

## §9–§13

(Rev 14 §9 — the primitive + helper standing convention — remains in force unchanged and is renumbered nowhere; it continues to be cited as "Rev 14 §9.") No new sections in this range; reserved to avoid renumbering churn against Rev 14 cross-references already embedded in shipped tarball patch docs.

## §14 Roster — unchanged from Rev 14 §7, with status corrections

The 16-tarball roster from Rev 14 §7 stands. Status corrections only:

```
T1  chassis                              ✓ shipped
T2  text-overlays                        ✓ shipped
T3  furniture                            ✓ shipped
T4  notation                             ✓ shipped
T5  phase-e1-video-overlay               pending (next in operator's order)
T6  phase-e2-paper-anchor                pending
T7  phase-e3-diagram-framework           ✓ shipped (2026-05-27)
T8  phase-e4-matrix-diagram              ✓ shipped (2026-05-28; re-cut pending per §7)
T9  phase-e5-point-cloud-diagram         pending
T10 code-block (Rev 12 detailed design)  pending
T11 phase-e6-sequence-diagram            pending
T12 phase-e7-graph-diagram               pending
T13 probability-distribution             pending (distinct-vs-fold decision deferred to its own session)
T16 phase-z-lint-modernize               pending (Rev 14)
```

Plus two maintenance tarballs per §6: `render-remotion-exports-fix` and `diagram-neutral-hold-fix`. Both are unscheduled-but-ready; they can ship whenever convenient and do not block T5/T6.

## §15 Status snapshot for the next session (replaces Rev 14 §8)

Live state as of 2026-05-28:

- **Shipped and verified on the live repo:** T1, T2, T3, T4, T7, T8 (T8 functionally complete on the operator's machine after five live patches; the artifact-of-record re-cut per §7 is pending).
- **Maintenance applied live:** the `./tokens` exports repoint and dead-dir cleanup were applied live during the T8 session; they need to be captured as the `render-remotion-exports-fix` tarball for the record (§6).
- **Maintenance still pending:** `diagram-neutral-hold-fix` (T7's NoOpDiagram + its neutral-hold case → `staticHold`).
- **Tactical workaround still in force:** `packages/render-diagnostics/package.json` `lint:ci` runs with `NODE_OPTIONS='--max-old-space-size=6144'` (Rev 14 §2). To be reverted in T16.
- **Lockfile hygiene outstanding:** both `package-lock.json` and `bun.lockb` are present. The operator was advised to delete one; not yet done. Worth resolving before T5 to remove resolution ambiguity.
- **Next tarball:** T5 `phase-e1-video-overlay`, per the operator's stated order (T5 → T6 → T9). T5 is the first tarball that will be authored under the §2 reconciliation discipline from the start — its `overlays/` payload should have every `@sa/*` symbol reconciled and a "Runtime reconciliation" README section before packaging.
- **Watch for:** any `verify-full` OOM on T5/T6 — Rev 14 §4 trigger A still governs (8GB OOM = promote T16 immediately).

# SOW Rev 16 — T5 architectural reframing + convention-enforcement discipline

**Revision date:** 2026-05-29
**Supersedes:** Rev 13 §14.3 T5 spec (the video overlay design). All other Rev 13 §§ remain in force.
**Inherits unchanged:** Rev 14 (lint OOM debt + T16), Rev 15 (reconciliation discipline, opacity-not-color rule, staticHold convention).
**Audience:** A fresh Claude session that has read no prior SOW revision and no prior session transcript. Everything material is restated.

---

## §0 How to read this document

If you are the next Claude opening this without context, **read §1 through §3 in order before doing anything else.** §1 is the architectural reframing of T5, §2 is the registry pattern T5 instantiates, §3 is the staged-renderable contract that binds T5 and future dispatchers. Skipping ahead will cost you because §4–§9 assume those three sections.

After §1–§3, read §6 (convention enforcement — the meta-discipline that binds all future tarballs, not just T5) and §11 (reconciliation inventory — the grep outputs that let you write T5's payload without re-greping). Then §9 (the concrete T5 file list) is what you actually build.

§7, §8, §10, §12, §13, §14 are reference material; read as needed.

This SOW is the binding document for T5 and forward. Where it disagrees with prior revisions, this one wins.

---

## §0.1 Glossary — terms used throughout

A fresh Claude won't know these. They are defined once here.

- **Character.** A persistent identity in the show (Mator, Rod, Quackster, future guests). Defined by four files under `content/definitions/characters/<id>/`: `bible.md` (frontmatter + prose), `voice.yaml`, `relationships.yaml`, and a `memory/` directory of JSONL files. The bible's frontmatter includes an open-string `species` field that discriminates the character type at the dispatcher layer.
- **Variant.** A pose, action, or state of a character. For still-image characters, a variant resolves to one SVG (e.g. `mator/confused.svg`). For video characters introduced by T5, a variant resolves to one MP4 (e.g. `rod-human/explaining-attention.mp4`).
- **Clip.** A specific recorded MP4 belonging to a video character. **A clip is a variant, not a character.** This distinction is load-bearing — see §1.
- **Species.** The render type discriminator. Existing species used in shipped characters: `robot` (Mator), `bipedal-cartoon` (Rod-the-comic), etc. T5 introduces `video-human` for Rod-the-human and any video-recorded guest. Existing species are strings declared in each character's bible; no enum exists today, the field is intentionally open.
- **Episode IR.** The intermediate representation produced by the episode-compiler from a moment-format markdown file. Lives in `@sa/episode-ir`. Carries `moments`, `stageTimeline`, `audioTimeline`, and similar. Renderers consume the IR, never the raw markdown.
- **Moment.** A single beat in an episode (≈ a panel in comic terms). Has audio (one of `speech | voiceOnly | hold`), characters[], visual settings, optional music/sfx/effects. Defined in `content-collections.ts`.
- **Stage timeline.** The event stream that drives staging — `characterEntrance`, `characterExit`, `characterVariant`, `characterPosition`, `characterAction`. Produced by the compiler from the moment list. Consumed by the character dispatcher (and by T5's new video overlay dispatcher).
- **Dispatcher.** A Remotion-side React component that subscribes to one IR track and renders the corresponding visuals. Examples: `CharacterDispatcher` (image characters), `BubbleDispatcher` (speech bubbles), `CaptionsDispatcher` (subtitles). T5 adds `VideoOverlayDispatcher`.
- **Kinematics.** The motion-state object `CharacterDispatcher` builds per character per frame: offset, scale, rotation, smear, idle modulation. Exported from `@sa/comic-primitives` as a type plus a chain of pure functions (`computeEntranceKinematics`, `applyExitKinematics`, `computeDestinationOffset`, `applyIdleAnimation`). T5 reuses the chain identically.
- **Registry.** A TypeScript file mapping a character's variant union to asset URLs. Example: `packages/assets/src/characters/MatorRegistry.ts`. T5 introduces the same pattern for video characters.
- **Sticker treatment.** The "Paper Mario sticker" visual chrome: white border + hard shadow + slight deterministic z-rotation. Implemented by `@sa/comic-primitives/StickerWrapper.tsx`. Wraps every character and prop in the show. T5 wraps `<OffthreadVideo>` in it too.
- **Sticker policy** (Rev 11 §10.4). The *content* rule about when to use a still-image sticker vs a typed pedagogical primitive — paper-anchors are recognition stickers (decorative); attention matrices are pedagogical primitives (meaning-bearing). T5 is a *render mechanism*, not a moment type, so it does not enforce sticker policy. See §1 for the full argument.
- **`$SA_MEDIA_ROOT`.** The operator's external media vault, symlinked into `packages/assets/public/media/` by the `make link-media` target. Holds all recorded video/audio that's too large to ship in the repo. Convention is binding (Rev 11 §11.5).
- **`staticFile()`.** Remotion's API for resolving a path under the publicDir (`packages/assets/public/`) to a URL the renderer can load. Used by `SafeAudio`, will be used by `SafeVideo` (T5 ships).

---

## §0.2 Where you are in the project — what's shipped, what's not

A fresh Claude should be able to read this section and orient in under five minutes.

**Shipped and verified on the live repo as of this SOW:**
- T1 — `@sa/episode-visuals` chassis package
- T2 — Phase B text/overlay primitives (six new + four extended)
- T3 — Phase C ambient furniture (six primitives)
- T4 — Phase D notation primitives + term-binding (Things 1 + 3)
- T7 — typed-diagram framework (the base for T8–T13)
- T8 — `MatrixDiagram` primitive + `attention` helper (first diagram primitive on T7's framework)

**Maintenance tarballs shipped:**
- `tokens-consolidate-fix` (pre-T8)
- `notation-eslint-fix` (pre-T8)
- `render-remotion-exports-fix` (post-T8 — fixed a webpack `./tokens` resolution bug)
- `diagram-neutral-hold-fix` (post-T8 — added `staticHold` to T7's NoOpDiagram)
- `diagram-startframe-optional` (post-T8 — made T7's base type `startFrame` optional + T8's MatrixDiagram lint cleanup)

**Tactical workaround still in force** (Rev 14 §2): `packages/render-diagnostics/package.json` `lint:ci` runs with `NODE_OPTIONS='--max-old-space-size=6144'` to dodge the typescript-eslint eager-Program-loading OOM. To be reverted in T16 (`phase-z-lint-modernize`).

**Lockfile hygiene:** `package-lock.json` is authoritative. `bun.lockb` is stale (last touched February, npm is what every command uses, no `packageManager` field declares anything). Operator was advised to delete `bun.lockb`; may or may not be done yet — check `ls bun.lockb` and resolve before proceeding with T5 if still present.

**The next tarball to ship is T5** (`phase-e1-video-overlay`), the subject of this SOW.

**Remaining roster:**
- T5  `phase-e1-video-overlay`              — this SOW
- T6  `phase-e2-paper-anchor`               — independent of T5
- T9  `phase-e5-point-cloud-diagram`        — depends on T7
- T10 `code-block` (Rev 12 detailed design) — depends on T7
- T11 `phase-e6-sequence-diagram`           — depends on T7
- T12 `phase-e7-graph-diagram`              — depends on T7
- T13 `probability-distribution`            — depends on T7
- T14 `phase-e-compile-integration`         — IR + validator consolidation
- T15 `phase-f-paper-to-episode`            — the manager agent + Thing 2 term-binding
- T16 `phase-z-lint-modernize`              — `projectService: true` migration

Plus follow-up tarballs spawned by this SOW (§6): `convention-scaffolding-generator` and `convention-variant-coverage-invariant`. Both are post-T5, both are small.

---

## §1 Video overlays as characters — the architectural reframing

This section supersedes Rev 13 §14.3 T5. Read it carefully because it inverts what Rev 13 said.

### §1.1 What Rev 13 §T5 proposed (and why it was wrong)

Rev 13 proposed a new IR field `videoOverlays: VideoOverlay[]` on the moment, structurally parallel to the existing `characters[]` array, with its own `OverlayDispatcher`. The reasoning was reasonable on its face: video overlays are visually distinct from still-image characters, so give them their own track in the IR.

This is wrong. Once you ask "how does an author position a video overlay, give it an entrance, walk it from one position to another, exit it" — every answer is *identical to the still-image character vocabulary*. Position (`bottom-left`, `mid-center`, etc.), size (`sm | md | lg`), entrance (auto-derived from position), exit, walk-between-positions — same fields, same semantics, same dispatcher patterns. Duplicating that vocabulary into a parallel `videoOverlays[]` track means:

- Two ways to express "thing entering from the left and sitting at bottom-right." The Phase F authoring agent (T15) has to choose between them every time.
- Two dispatchers re-implementing the same kinematics chain — every fix to one needs porting to the other.
- The IR schema has two near-identical character-shaped types.

### §1.2 The correct framing

**Video overlays are characters.** They use the existing `characters[]` array, the existing per-moment ref shape, the existing stage timeline events, the existing staging vocabulary. They differ from still-image characters only in what gets rendered at the leaf — `<OffthreadVideo>` instead of `<img>`.

The discriminator is the existing `species` field on the character bible (already an open string, no schema change required). New species:

- `video-human` — a real human recorded on camera (Rod-the-human, future guest humans).
- Future species when needed: `motion-graphics`, `screen-recording`, etc. Not in T5.

A character with `species: "video-human"` is rendered by `VideoOverlayDispatcher` (new in T5). A character with any other species (`robot`, `bipedal-cartoon`, etc.) is rendered by the existing `CharacterDispatcher`. Both dispatchers read from the same `characterStatesAt()` resolver, both produce the same `Kinematics` per character per frame, both mount inside `CameraDispatcher`. The dispatcher split is at the *render leaf*, not at the IR.

### §1.3 A clip is a variant, not a character

This is the second piece of the reframing and it is crucial.

In Rev 13's framing (and in an earlier draft of this conversation), one might be tempted to give each video clip its own character id — `rod-explaining-attention`, `rod-intro-greeting`, `rod-outro-subscribe`. This is wrong.

A character is a persistent identity. Rod-the-human is one character whether he records one clip or fifty. A clip is *one variant of that character* — the same way `mator/confused` is a variant of Mator (a particular pose) and `mator/celebrating` is another. The variant is a kind-of-pose; a video character's variant is a kind-of-clip.

This dissolves three otherwise-thorny problems:

1. **Rod-the-comic vs Rod-the-human namespace collision.** They are different characters with different ids (`rod-comic` species `bipedal-cartoon`, `rod-human` species `video-human`) and different registries. No collision.
2. **Guest appearances.** A guest recording one clip for one episode gets their own character bible (`guest-alice-video-human`) with one variant in their registry. Adding a guest is the same as adding any other character. If they come back, you add more variants to their existing registry.
3. **Clip reusability.** If Rod records "outro-subscribe" once and uses it across many episodes, that's one variant referenced from many moments. Just like Mator-celebrating is reused across many episodes.

In an episode YAML, a video character is referenced exactly the same way a still-image character is:

```yaml
characters:
  - id: rod-human                       # the character
    variant: explaining-attention       # the clip (= a variant)
    position: bottom-right
    size: md
    action: speaking
```

The `variant` field, which today carries pose names for image characters, carries clip names for video characters. Open-string field, no schema change.

### §1.4 What this means for IR work

T5's IR work is therefore much smaller than Rev 13 §T5 proposed:

- **No `videoOverlays[]` field.** Drop it from any future thought.
- **No new IR character schema.** `MomentCharacterRefSchema` already handles everything; `variant: z.string()` is already open.
- **One small base-type edit** (see §4): `ResolvedCharacterState.species` and `CharacterEntranceEvent.species`, populated at IR-build time. This is the only IR change T5 ships.

### §1.5 Sticker policy is NOT a primitive concern

Rev 11 §10.4 defines a sticker policy: paper-anchors (recognition) get the sticker treatment; typed pedagogical primitives (attention matrices, code blocks) do not. T5's video overlay is a render mechanism, not a moment type. Whether a given video clip is recognition (Rod-talking-head: viewers see Rod, remember the show is about him) or pedagogy (Motion-Canvas explainer: showing viewers how something works) depends on the clip's content — same primitive, different load.

So the primitive does not enforce sticker policy. The episode IR (and ultimately the Phase F manager agent in T15) decides which content gets which moment. T5 just renders whatever it's given.

This is called out explicitly because a Claude reading Rev 11 §10.4 might otherwise try to bake a policy prop into the primitive. There is none. The right answer to "does my video overlay get the sticker treatment" is the same as "does my character get the sticker treatment": yes, because every character does (it's how the show looks). Whether the *content* is recognition or pedagogy is an authoring concern, not a render concern.

---

## §2 The registry pattern (binding convention for video characters)

This section codifies the convention for declaring which video clips exist and where they live.

### §2.1 The existing pattern for still-image characters

`packages/assets/src/characters/MatorRegistry.ts` is the template. Read its source to internalize the shape (it's small). The essentials:

```typescript
// packages/assets/src/characters/MatorRegistry.ts
import matorDefault from "../assets/mator/default.svg";
import matorConfused from "../assets/mator/mator-confused-1024x1024.svg";
// ... 25 more imports

import type { MatorVariant } from "./MatorTypes";

export const MATOR_ASSETS: { [K in MatorVariant]: string } = {
  default: matorDefault,
  confused: matorConfused,
  // ... 25 more entries
};
```

And the variant type:

```typescript
// packages/assets/src/characters/MatorTypes.ts
export type MatorVariant =
  | "default"
  | "confused"
  | "celebrating"
  // ... 25 more
  ;
```

Three properties matter:

1. **The variant union is the single source of truth for what exists.** Adding a new variant is one line in `*Types.ts`.
2. **The `Record<Variant, string>` shape forces every variant to have a registry entry.** TypeScript refuses to compile if you add `"jumping"` to the union but forget the registry entry.
3. **`resolveAsset(id, variant)` in `@sa/comic-primitives` dispatches to the right registry** based on `id`. The dispatcher is where new characters get wired in.

### §2.2 The same pattern for video characters

T5 instantiates this pattern for the first video character (`rod-human`), and the pattern becomes the convention for every future video character.

```typescript
// packages/assets/src/characters/RodHumanTypes.ts
export type RodHumanVariant =
  | "default"
  | "explaining-attention"
  | "intro-greeting"
  | "outro-subscribe";
```

```typescript
// packages/assets/src/characters/RodHumanRegistry.ts
import type { RodHumanVariant } from "./RodHumanTypes";

// Paths relative to Remotion's publicDir (packages/assets/public/).
// At render time: staticFile(ROD_HUMAN_ASSETS[variant])
export const ROD_HUMAN_ASSETS: { [K in RodHumanVariant]: string } = {
  default:                "media/recordings/rod-human/default.mp4",
  "explaining-attention": "media/recordings/rod-human/explaining-attention.mp4",
  "intro-greeting":       "media/recordings/rod-human/intro-greeting.mp4",
  "outro-subscribe":      "media/recordings/rod-human/outro-subscribe.mp4",
};
```

Two material differences from the still-image registry:

1. **No `import` statements for the assets.** Still-image SVGs are imported (webpack bundles them); MP4s are too large for that and live in `$SA_MEDIA_ROOT` via the `link-media` symlink. The registry stores a *path string* that's passable to `staticFile()` at render time.
2. **The paths follow the binding Rev 11 §11.5 convention:** `media/recordings/<character-id>/<variant>.mp4`. The character id is the directory; the variant id is the filename. This is enforced (see §6 for how).

### §2.3 The `resolveAsset` dispatcher and how T5 extends it

`resolveAsset` is at `packages/comic-primitives/src/assetRegistry.ts:18`. I haven't asked to see its implementation in this SOW, and the next Claude should grep it before drafting T5:

```bash
sed -n '1,80p' packages/comic-primitives/src/assetRegistry.ts
```

Two possibilities, both fine:

- **If `resolveAsset(id, variant)` already dispatches by `id` to multiple registries**, T5 adds `if (id === "rod-human") return resolveVideoAsset(id, variant)` (or however the existing dispatch is structured).
- **If `resolveAsset` is single-character-aware**, T5 ships a sibling `resolveVideoAsset(id, variant)` and the dispatcher imports both.

The next Claude makes this call after seeing the file. Either way, **the registry is the gate** — the dispatcher can only resolve what the registry declares.

### §2.4 The authoring flow this enables

Once §2.1–§2.3 are in place, adding a new video clip is four steps:

1. Edit `RodHumanTypes.ts` to add the variant string (one line).
2. Edit `RodHumanRegistry.ts` to add the path (one line).
3. Drop the MP4 at `$SA_MEDIA_ROOT/recordings/rod-human/<variant>.mp4` (or scaffold the path and record later).
4. Reference it in the episode YAML.

That's it. Per the convention-enforcement discipline (§6), if you skip step 1 you can't reference the variant in the episode (typecheck error); if you skip step 2 the registry is incomplete (typecheck error); if you skip step 3 the compiler refuses to compile *unless* `--allow-placeholders` is passed (E-level error otherwise). The system tells you the next step at every gate.

---

## §3 The StagedRenderable contract (binding for all future staging dispatchers)

This section formalizes the contract that lets `CharacterDispatcher` and `VideoOverlayDispatcher` co-exist cleanly.

### §3.1 The existing shape

`CharacterDispatcher.tsx` (in `packages/comic-episodes/src/dispatchers/`) has an inner `ResolvedCharacter` component that takes a stable shape of props per character per frame:

```typescript
interface ResolvedCharacterProps {
  state: ResolvedCharacterState;
  tMs: number;
  fps: number;
  canvasWidth: number;
  canvasHeight: number;
  aspectRatio: AspectRatio;
  isActiveSpeaker: boolean;
  hasActiveSpeaker: boolean;
  wordTimings: WordTimingEntry[];
  charIndex: number;
}
```

Everything `ResolvedCharacter` needs to render — staging state, time, canvas geometry, speaker context, lip-sync data — is in those nine props. The kinematics chain is built from them and applied to the leaf `<CharacterRenderer>`.

### §3.2 The shared interface T5 introduces

T5 hoists this shape into a shared interface, exported from `@sa/comic-primitives` next to `Kinematics`:

```typescript
// packages/comic-primitives/src/stagedRenderable.ts
import type { ResolvedCharacterState } from "@sa/comic-episodes";
import type { WordTimingEntry } from "./rendering-types";
import type { AspectRatio } from "@sa/comic-episodes";

/**
 * The contract every dispatcher that participates in character staging
 * implements. CharacterDispatcher and VideoOverlayDispatcher both consume
 * this. Future dispatchers (picture-in-picture, motion-graphics-as-
 * character, b-roll silent video) implement it too.
 *
 * The interface owns the staging vocabulary; the leaf JSX is each
 * dispatcher's own affair.
 */
export interface ResolvedStagedRenderableProps {
  state: ResolvedCharacterState;
  tMs: number;
  fps: number;
  canvasWidth: number;
  canvasHeight: number;
  aspectRatio: AspectRatio;
  isActiveSpeaker: boolean;
  hasActiveSpeaker: boolean;
  wordTimings: WordTimingEntry[];
  charIndex: number;
}
```

The exact import paths depend on where `ResolvedCharacterState`, `WordTimingEntry`, and `AspectRatio` are exported. The next Claude greps them out — the §11 reconciliation inventory has the seeds:
- `ResolvedCharacterState` — `packages/comic-episodes/src/timeline/characterStates.ts:27`
- `WordTimingEntry` — imported in `CharacterDispatcher.tsx` from `@sa/comic-primitives`
- `AspectRatio` — `packages/comic-episodes/src/helpers/ratioToDimensions.ts`

If any cross-package import would create a cycle (`@sa/comic-primitives` shouldn't depend on `@sa/comic-episodes` if comic-episodes already depends on comic-primitives), the interface lives instead in `@sa/comic-episodes` and `@sa/episode-visuals` imports from there. The next Claude resolves the cycle question by inspecting `package.json` dependency directions.

### §3.3 Why a shared interface, not a shared dispatcher

The previous version of this conversation considered two options:

- **Option A:** One dispatcher (`CharacterDispatcher`) with a branch inside `<CharacterRenderer>` that renders `<OffthreadVideo>` when the resolved asset is an MP4.
- **Option B (chosen):** Two dispatchers sharing the kinematics chain via a contract.

Option B is correct because:

1. **The leaf rendering models are different.** Still-image characters swap variants (a series of static assets, one selected per frame). Video characters play through one asset (its own internal timeline). The variant-swap-with-smear effect is meaningful for images; it's incoherent for video.
2. **`@sa/comic-primitives/CharacterRenderer.tsx` is shared across the renderer.** Touching it for video has wider blast radius than touching only `@sa/episode-visuals/overlays/`. T5 stays scoped to the right packages.
3. **Future dispatchers will need to diverge further.** B-roll silent video (a video stream with no audio playing concurrently with a separate speaker) doesn't fit the character model at all — it's a *moment-scoped* visual, not a character-scoped one. Picture-in-picture has its own positioning vocabulary. Motion-graphics-as-character has its own lifecycle. The contract lets each evolve to its own ceiling.

The general rule this codifies, binding on all future staging work: **shared contracts, not shared implementations.** When a new render leaf needs to participate in character staging, it implements `ResolvedStagedRenderableProps` and mounts as its own dispatcher. The kinematics chain (the helpers exported from `@sa/comic-primitives`: `computeEntranceKinematics`, `applyExitKinematics`, `computeDestinationOffset`, `applyIdleAnimation`, etc.) is reused identically — those are pure functions of `Kinematics`, format-agnostic.

### §3.4 What "the kinematics chain" actually means

For the fresh Claude: read `packages/comic-episodes/src/dispatchers/CharacterDispatcher.tsx` and look at the body of the inner `ResolvedCharacter` component. The sequence is:

1. Compute `inProgress`, `outProgress`, `settleTimeSec` from the IR event timestamps.
2. Resolve the active variant (lip-sync, blink, variant-switch progress) via `resolveActiveVariantForFrame`.
3. Build the base `Kinematics` via `computeEntranceKinematics(entranceForPosition(state.position), ...)`.
4. Apply exit kinematics via `applyExitKinematics(...)`.
5. Apply destination motion (walk-between-positions) via `computeDestinationOffset(...)` and accumulate into `k.offsetX/Y/rotation`.
6. Apply idle modulation (breathing, lip-sync-aware) via `applyIdleAnimation(...)`.
7. Apply smear scale during variant switches.
8. Resolve `assetSrc`, `posStyle`, `yAnchor`.
9. Render `<CharacterRenderer kinematics={k} assetSrc={assetSrc} ... />`.

`VideoOverlayDispatcher`'s inner `ResolvedVideoOverlay` does steps 1–8 identically (calling the same exported pure functions), then at step 9 renders `<VideoOverlay kinematics={k} src={...} shape={state.variant} ... />` instead. The lip-sync / variant-swap path (step 2's `resolveActiveVariantForFrame`) is **not** applicable to video — videos don't swap variants frame-to-frame, they play through. The video overlay either skips that call entirely or calls it but ignores the lip-sync and switch-window outputs.

### §3.5 The shape vocabulary for video characters

For still-image characters, the `variant` field carries pose names (`confused`, `celebrating`). For video characters, the `variant` field carries the *clip name* (`explaining-attention`, `intro-greeting`).

This means there is no `variant`-encoded shape vocabulary like Rev 13 §T5 suggested ("`rect | rounded-rect | circle | hexagon | sticker-card-tilted`"). Earlier in the design conversation we considered making `variant` carry the shape; that was wrong, because then a single clip couldn't appear in different shapes in different episodes (and we lose the clip identity).

Instead: **the shape is a separate optional field on the moment character ref**, defaulting to `circle` (the most common video-cutout shape in the show's visual vocabulary). Naming: `videoShape` or `overlayShape`. The next Claude picks; my lean is `videoShape: "rect" | "rounded-rect" | "circle" | "hexagon" | "sticker-card-tilted"`, validated by Zod in `content-collections.ts` only when `species: "video-human"`.

This is a small addition to `MomentCharacterRefSchema`. It's optional (default `circle`), so it doesn't affect existing still-image character usage. Still-image refs ignore the field.

Note: T5 owns the CSS clip-path implementations of these shapes inside `VideoOverlay.tsx`. `StickerWrapper` does *not* have a shape prop; it does the sticker-treatment chrome (border + shadow + rotation) only. See §11 for `StickerWrapper`'s real shape, which I confirmed in the previous session.

---

## §4 Species enrichment — the small base-type edit T5 ships

Both dispatchers need to filter the character states by species — `CharacterDispatcher` renders `species !== "video-human"`, `VideoOverlayDispatcher` renders `species === "video-human"`. For this filter to be O(1) per character per frame, `species` must live on `ResolvedCharacterState`.

It does not today. As of this SOW, `ResolvedCharacterState` (defined in `packages/comic-episodes/src/timeline/characterStates.ts:27`) carries `characterId`, `variant`, `position`, `size`, `flip`, `action`, plus timing fields. No `species`.

The natural place to populate `species` is when the character is added to the resolved-state map — in `applyEntrance` (defined later in the same file, around line 108 per the previous session's grep). But `applyEntrance` only sees the event payload (`ev.characterId`, `ev.variant`, etc.); it does *not* read the character bible at this layer.

So `species` must flow through the event. T5's IR work is:

1. **Add `species: string` to `ResolvedCharacterState`** (the consumer type).
2. **Add `species: z.string()` to `CharacterEntranceEventSchema`** in `packages/episode-ir/src/schema.ts:456`. The Zod-inferred type propagates.
3. **Have `applyEntrance` populate `species: ev.species`** in the resolved state.
4. **Have the producer populate `species` when constructing entrance events.** The producer is in `packages/episode-compiler/src/stages/05-emit.ts` (confirmed by previous-session grep). That stage already loads character definitions to resolve other per-character fields; reading `species` from the loaded definition is a no-cost addition.

This is called "load-bearing" in the same way Rev 15's `startFrame` required→optional change was. It's a small edit to a base type that unlocks every downstream change in T5 and onward. It is binding regardless of whether T5 ships a tarball or hand-applies — the change must exist before either dispatcher can do its species filter cleanly.

**This is the ONLY IR-schema change T5 ships.** No new character ref fields (the shape vocabulary in §3.5 is optional and additive, not a schema-breaking change), no new tracks, no new event kinds.

---

## §5 Audio handling for T5 (deliberately scoped down)

### §5.1 The shape that T5 commits to

Every video character has its own audio bed: the MP4's own audio track. When `VideoOverlayDispatcher` renders `<OffthreadVideo>`, Remotion plays the video and its audio. No separate audio synthesis runs for a video character.

For subtitles, term-binding, and bubble lip-sync against the video's spoken content, T5 extends the existing `05-asr-align` compiler stage (per Rev 13 §T5):

1. Walk all moments' `characters[]`.
2. For each `species: "video-human"` character, resolve the variant through the registry to a path.
3. Run ffmpeg to extract the audio track from the MP4 to a temporary WAV.
4. Hand the WAV to the existing Speechmatics adapter (already shipped, already used for synthesized voice).
5. Write `wordTimings[]` into the manifest at the same node key the still-image speaker would use.
6. Cache by content hash, identical to the existing cache pattern.

By the time Remotion renders, the manifest has the data already. **Render-time has zero ffmpeg, zero ASR.** This is important: it preserves the existing render-time invariant that no expensive subprocess work happens during render.

### §5.2 What T5 explicitly does not handle

**Silent video b-roll concurrent with another speaker's audio.** Example: Rod is speaking in his cutout, and a Motion-Canvas explainer plays silently alongside, showing what Rod is describing. This is a real future case, but it requires:

- Multiple `species: "video-human"` (or future `species: "broll-video"`) characters in one moment.
- One designated as the "audio bed" (its MP4 audio plays); others muted (`<OffthreadVideo muted />`).
- A field on the character ref like `audioBed: true` to designate which video provides the audio.

T5 ships none of this. **For T5, treat b-roll as a static image with `audio.kind: "hold"`** — model it as a still-image character holding for the moment's duration. This is good enough for several quarters of episode authoring and avoids inventing complexity we don't yet need.

See §10 for the future SOW design conversation around the parallel-stream case.

### §5.3 The placeholder warning convention

Per Rev 13 §T5, if a video variant is referenced in an episode YAML but the MP4 file isn't yet at the convention path, the compiler emits a warning and writes a `.placeholder` marker. The render proceeds with `<SafeVideo src={null} />` — which returns nothing per the SafeAudio pattern.

**But:** Rev 13 §T5 specified W-level (warning). T5 makes this *E-level* (error) by default, with an explicit `--allow-placeholders` CLI flag for in-progress authoring. The reasoning is in §6 — convention enforcement requires that missing files fail CI loudly. Local dev gets the placeholder escape via the flag.

When the placeholder marker is in effect, the IR manifest carries a structured `placeholders` entry: `{ characterId, variant, expectedPath, howToCreate: "ffmpeg ..." }`. This is read by tooling that surfaces "what's missing" to the author. The minimal version is the warning text printed to stderr; the richer "studio CLI banner" version is deferred to Rev 17.

---

## §6 Convention enforcement — the meta-discipline

This is the most important section of this SOW for sessions beyond T5. It binds T6 and every future tarball.

### §6.1 The general principle

**Conventions encoded in documentation rot; conventions encoded in types and compile errors do not.**

The session that produced this SOW saw multiple failures of convention-by-documentation:
- The webpack `./tokens` exports map (Rev 15 §1 bug 3) "worked" for every consumer until the first webpack-bundled one — there was no automated check that exports targets resolved on disk until we added one in `render-remotion-exports-fix`.
- The neutral-hold `-60` magic number (Rev 15 §1 bug 4) "worked" until `DIAGRAM_TIMINGS` shifted, because the convention "use a large negative startFrame" was documented in a comment, not encoded as a typed prop.
- The `startFrame: number` required base type (the `diagram-startframe-optional` fix) "worked" until staticHold cases legitimately wanted to omit it — the convention "startFrame is irrelevant in staticHold" was implicit in code, not in the type.

Every one of those bugs was a convention that *should have been* a typecheck or compile-time error and instead was a comment.

The discipline this SOW codifies:

> **Where a convention exists, it must be enforceable at the earliest possible boundary. The order of preference, strongest to weakest: TypeScript types > Zod parse > compile-stage check > runtime assertion > documentation. A tarball that introduces a convention without an enforcement seam at one of the top four levels is incomplete.**

Reading "incomplete" strictly: a tarball that establishes a convention but only documents it is not a finished tarball. It should ship the enforcement seam in the same tarball or have a follow-up explicitly scheduled.

### §6.2 The four enforcement seams T5 demonstrates

T5 is the first tarball authored under this discipline and demonstrates all four levels.

**Seam 1 — TypeScript variant union (TypeScript level).**
The `RodHumanVariant` union type is the gate. Adding `"new-clip"` to the union without adding `"new-clip"` to `ROD_HUMAN_ASSETS` is a typecheck error (the `{ [K in RodHumanVariant]: string }` shape forbids it). Referencing `"new-clip"` in episode YAML without adding it to the union should also be a typecheck error — *if* the YAML schema is typed against the variant union, which today's `content-collections.ts` is not (it uses `z.string()` for variant). **T5 makes the schema stricter for video characters specifically:** when `species: "video-human"` is in scope, the `variant` field is validated against the character's registered variant union at content-collections build time.

This requires content-collections to *know about* the character registries at build time. The cleanest path: T5 ships a small generated-types step that walks `packages/assets/src/characters/*Types.ts`, extracts the variant unions, and emits a Zod refinement function that content-collections imports. If the walking-and-emitting is too heavy for T5, the fallback is a Zod `.refine(...)` callback that imports the registries at runtime — slower but functionally equivalent.

The next Claude makes the implementation call. The requirement is binding: by T5's end, an episode YAML referencing a non-existent video variant fails the content-collections build.

**Seam 2 — E-level missing-file enforcement (compile-stage level).**
The `05-asr-align` stage walks all video characters, resolves variants through registries to file paths, checks the file exists on disk. Missing file = E-level error = compile fails = CI fails. The escape is `--allow-placeholders` for development.

This is strictly stronger than Rev 13 §T5's W-level. The reasoning: a forgotten MP4 in a shipped episode is a worse failure mode than a noisy local-dev workflow, and the flag explicitly opts into the development workflow.

**Seam 3 — Scaffolding generator (deferred to follow-up tarball).**
A `make new-video-variant CHARACTER=<id> VARIANT=<id>` target that:
- Adds the variant string to the appropriate `*Types.ts` union.
- Adds the registry entry pointing to the conventional path.
- Creates the directory `$SA_MEDIA_ROOT/recordings/<character-id>/` if missing.
- Writes a `.placeholder` marker.
- Prints the exact `ffmpeg` command (or recording-app command) the author needs to run next.

This is *not* in T5. It is a follow-up tarball, deliberately scoped small, named `convention-scaffolding-generator`. Reasoning: T5 is already substantial, and the generator benefits from being designed once the registry pattern has shipped and we've authored ≥1 real video character (so we have a concrete shape to scaffold from). Adding it to T5 would either bloat T5 or rush the generator. Better to ship T5 clean and the generator focused.

**Seam 4 — Variant coverage invariant (deferred to follow-up tarball).**
A `make verify-variant-coverage` check that:
- Walks every episode's YAML.
- Collects every `(characterId, variant)` reference.
- Asserts each one has a registry entry.
- Asserts each registry entry's path resolves to a file on disk.

Run as part of `make verify`. This is the static equivalent of Rails' migration-pending check.

Also a follow-up tarball, named `convention-variant-coverage-invariant`. Reasoning: same as above, plus this is "rails-ish" tooling that gets more leverage once you have many video characters; in T5 we have one.

### §6.3 What this SOW commits to (binding)

For T5:
- **Seam 1 and Seam 2 ship in T5.** Non-negotiable.

After T5:
- **A follow-up tarball `convention-scaffolding-generator`** ships within the next ~3 tarballs.
- **A follow-up tarball `convention-variant-coverage-invariant`** ships within the next ~5 tarballs.

For T6 onward (general):
- **Every tarball that introduces a convention is responsible for its own enforcement seam.** Tarballs that only document a convention without enforcement are incomplete and must schedule the follow-up before shipping. The author of the tarball owns the follow-up scheduling — they cannot pass it to the next session implicitly.

### §6.4 The IR-level `nextStep[]` field — deferred to Rev 17

A future enhancement: the IR manifest carries a structured `nextSteps[]` array surfacing what's missing or pending. Tooling reads it (studio CLI, dev banner) and tells the author what to do next. This is the strongest form of convention enforcement — the system not only refuses incorrect states but actively guides the author.

This affects how the Phase F manager agent (T15) consumes manifests, so it is a real design conversation, not a T5 hack. Deferred to Rev 17. T5 ships a minimal version: the placeholder warning text printed to stderr names the next step ("run `ffmpeg ...` to create the missing fixture"). The rich version comes later.

---

## §7 The test-fixture convention

### §7.1 Where test fixtures live

**Binding:** test fixtures (video, audio, etc.) live at `$SA_MEDIA_ROOT/test-fixtures/`. Accessed at render time via `staticFile("media/test-fixtures/<name>.<ext>")` — same path shape as production assets. This is enforced by the `make link-media` target which scaffolds the directory.

Rationale: putting test fixtures in `packages/assets/src/assets/` (the static-import directory) mixes binary blobs into webpack's bundle. Putting them in `$SA_MEDIA_ROOT/test-fixtures/` keeps the convention honest — if `staticFile()` works for the fixture, it works for real recordings. Same code path, same potential failure modes, same debug visibility.

### §7.2 What test fixture T5 ships

`$SA_MEDIA_ROOT/test-fixtures/test-video-1s.mp4` — a 1-second 320x240 H.264 video with a recognizable test pattern (ffmpeg's `testsrc` — the cycling color-bar standard test pattern) and a 440Hz sine wave on the audio track. The visual pattern includes a frame counter, so a single rendered frame tells you the timestamp.

The fixture is created with:

```bash
mkdir -p "$SA_MEDIA_ROOT/test-fixtures"
ffmpeg -f lavfi -i "testsrc=duration=1:size=320x240:rate=30" \
       -f lavfi -i "sine=frequency=440:duration=1" \
       -c:v libx264 -pix_fmt yuv420p -c:a aac \
       "$SA_MEDIA_ROOT/test-fixtures/test-video-1s.mp4"
```

**T5's installer pre-flight checks for this file and emits the ffmpeg command if absent.** The fixture is operator-generated, not committed (it's binary, it lives in the vault, the vault is external by design).

### §7.3 Why a real MP4 matters

The T8 bug tail (Rev 15 §1) demonstrated that typecheck-clean and lint-clean code can still render incorrectly — the hsl-tokens bug, the negative-startFrame overshoot, the AbsoluteFill issue all passed `tsc`. The only reliable smoke test for a rendering primitive is *rendering it*. T5's harness case using a real MP4 is the gate that catches the analogous class of bugs for video — codec issues, audio routing, sticker-wrapping over a video element, kinematics CSS transforms applied to `<OffthreadVideo>`, the lot.

The next Claude must run the harness case in Remotion studio and visually verify before declaring T5 done. The "visual confirmation is the gate" rule from Rev 15 §5 applies in full.

---

## §8 Makefile additions T5 ships

### §8.1 `link-media` extension

The existing `link-media` target (in the repo's root `Makefile`) scaffolds `$SA_MEDIA_ROOT/generated/...` and `$SA_MEDIA_ROOT/renders/...` subdirectories. T5 extends it to also scaffold:

- `$SA_MEDIA_ROOT/recordings/` — for the production video files per Rev 11 §11.5.
- `$SA_MEDIA_ROOT/test-fixtures/` — for the test fixtures per §7.

After the extension, the target's `mkdir -p` block lists all four root subdirectories. The symlink step is unchanged.

### §8.2 No new top-level targets in T5

The `make new-video-variant` generator and `make verify-variant-coverage` invariant are deferred to follow-up tarballs (§6.2). T5 ships only the `link-media` extension at the Makefile level.

The next Claude does not need to invent new top-level targets for T5. If something feels like it wants one, that's a signal it belongs in one of the follow-ups, not in T5.

---

## §9 The concrete T5 file list (the payload)

This is what the next Claude actually builds. Treat it as the spec.

### §9.1 New files

**Under `packages/episode-visuals/src/overlays/`** (the directory T1 scaffolded; check for the existing `README.md` first):
- `VideoOverlay.tsx` — the primitive. Renders `<OffthreadVideo>` inside a CSS clip-path container inside `<StickerWrapper>`. Kinematics applied via CSS transform on the outermost element. Takes `ResolvedStagedRenderableProps`-derived props plus `src` and `shape`.
- `SafeVideo.tsx` — the `SafeAudio` sibling. Null-safe `<OffthreadVideo>`. Returns null when `src` is falsy. Used internally by `VideoOverlay` for the placeholder path.
- `VideoOverlay.discovery.md` — the four required H2 sections per Rev 11 §8.3 (What it is / When to use / Params / Composes with). The viz-discovery audit (the CLI in `packages/render-cli`) checks for this; missing doc fails the audit.
- `__harness__/cases/video-overlay/default.tsx` — animated case, references `staticFile("media/test-fixtures/test-video-1s.mp4")`. Shows entrance + hold + exit kinematics with a `circle` cutout.
- `__harness__/cases/video-overlay/neutral-hold.tsx` — static first frame, uses the `staticHold` short-circuit pattern from Rev 15 §4 if applicable. (If `VideoOverlay` doesn't have a multi-phase lifecycle, the neutral-hold case just renders the first frame of the video with no animation.)

Update `packages/episode-visuals/discovery.manifest.json` to add `VideoOverlay` to the `primitives` array. (T5 does not add a helper — per Rev 14 §9, the primitive+helper pattern applies to `diagrams/`, not `overlays/`. Video overlays are domain-specific to begin with; there's nothing to translate.)

Update `packages/episode-visuals/src/index.ts` only if needed. The §11.2 bundle-isolation guard at the top of that file forbids `export * from "./overlays"` if overlays grow heavy opt-in dependencies. For T5, the overlays subtree depends only on Remotion (already a peer dep) so a re-export is structurally safe. Whether to re-export at all is a separate question (matching the existing pattern for other subtrees). Default: do not re-export from the barrel; consumers import from the subpath. This matches the `viz/notation` pattern (heavy dep, kept behind its own subpath).

**Under `packages/comic-primitives/src/`:**
- `stagedRenderable.ts` — exports `ResolvedStagedRenderableProps`. See §3.2 for the shape.

Update `packages/comic-primitives/src/index.ts` to re-export `ResolvedStagedRenderableProps`.

**Under `packages/assets/src/characters/`:**
- `RodHumanTypes.ts` — exports `RodHumanVariant` union. Initial variants: `"default"`. (Real clips get added one at a time as Rod records them.)
- `RodHumanRegistry.ts` — exports `ROD_HUMAN_ASSETS: Record<RodHumanVariant, string>`. Initial entry: `default: "media/recordings/rod-human/default.mp4"`.

**Under `packages/comic-episodes/src/dispatchers/`:**
- `VideoOverlayDispatcher.tsx` — mirrors `CharacterDispatcher.tsx` structurally. The two are siblings, not parent/child. Inner `ResolvedVideoOverlay` component implements `ResolvedStagedRenderableProps`, runs the kinematics chain (steps 1, 3, 4, 5, 6 from §3.4 — steps 2 and 7 are image-specific and not applicable), renders `<VideoOverlay>` at the leaf. The outer dispatcher filters `characterStatesAt()` output by `state.species === "video-human"`.

### §9.2 New character bible

**Under `content/definitions/characters/rod-human/`:**
- `bible.md` — frontmatter (`species: "video-human"`, `role: teacher`, `voicePalette: per-character`) + prose. The prose section names the character explicitly: "Rod-the-human, recorded on camera, the human counterpart to rod-comic. Each clip is a variant."
- `voice.yaml` — minimal config. The `vendor`/`voiceId`/`modelId` fields are required by schema (`VoiceConfigSchema` in `packages/studio/src/character/schemas.ts`), but for a video character the voice is the recorded audio, not synthesized. Use `vendor: "rime"` (or whichever the existing convention prefers) with a placeholder voiceId and a comment explaining the field is structural-only for video characters. **This is a small ergonomic issue worth noting in §10.** A future revision should make `voice.yaml` optional for video species, but T5 doesn't ship that — it works around it with a structural-only config.
- `relationships.yaml` — empty `relationships: {}` is fine; rod-human's relationships are with the in-show characters as the on-camera person, not the in-show identities. The schema allows this.
- `memory/` — initial empty directory. (Mator's memory README is in `content/definitions/characters/mator/memory/README.md` — match that pattern, just empty.)

### §9.3 Files T5 edits

**`packages/comic-episodes/src/timeline/characterStates.ts`:**
- Line 27ish (`interface ResolvedCharacterState`): add `species: string;`.
- Line 108ish (`applyEntrance`): add `species: ev.species` to the state object.

**`packages/episode-ir/src/schema.ts`:**
- Line 456 area (`CharacterEntranceEventSchema`): add `species: z.string()` to the Zod schema.

**`packages/episode-compiler/src/stages/05-emit.ts`:**
- Wherever `CharacterEntranceEvent` instances are constructed from the IR moments: populate `species` from the resolved character definition. The character definition is already loaded at this stage (per the previous-session grep evidence — `05-emit.ts` references `CharacterEntranceEvent`), so this is a no-cost addition.

**`packages/episode-compiler/src/stages/05-asr-align.ts`** (or wherever the ASR alignment stage lives — confirm path before editing):
- Extend to walk video-species characters per §5.1. ffmpeg extraction, route through existing Speechmatics adapter, write `wordTimings[]` to manifest. Cache by content hash matching the existing pattern.
- Implement the E-level missing-file enforcement per §6.2 Seam 2. Add `--allow-placeholders` CLI flag plumbing if not already present.

**`packages/comic-episodes/src/EpisodeComposition.tsx`:**
- Inside `<CameraDispatcher>`, after `<CharacterDispatcher />` and before `<SfxTextDispatcher />`, mount `<VideoOverlayDispatcher>` with the same prop set as `<CharacterDispatcher>`. One line of imports plus ~10 lines of JSX.

**`content-collections.ts`** (root):
- For the `MomentCharacterRefSchema`: add optional `videoShape: z.enum(["rect", "rounded-rect", "circle", "hexagon", "sticker-card-tilted"]).optional()`. Default applied at render-time, not schema-time (so an absent value reads as "use the primitive default").
- Implement Seam 1 per §6.2: when a moment's `character.id` resolves to a `species: "video-human"` character, validate `character.variant` against the registry's union. The cleanest implementation is a Zod `.superRefine(...)` on the moment schema that imports the registries and checks membership. The next Claude decides whether to introspect registries directly or generate a union type from them.

**`packages/comic-primitives/src/assetRegistry.ts`** (or wherever `resolveAsset` lives — see §2.3):
- Either extend `resolveAsset` to dispatch video registries, or ship a sibling `resolveVideoAsset`. Decision deferred to the next Claude after seeing the file.

**`Makefile`:**
- Extend `link-media` per §8.1.

### §9.4 Operator-side prerequisites

**Before the harness case can render, the operator must:**

1. Generate the test fixture per §7.2 (ffmpeg command).
2. Optionally record a real `default.mp4` for rod-human, or accept the placeholder warning during T5 development. The harness uses the test fixture, not the real recording.

The installer's Phase 0 pre-flight checks both and prints clear instructions if either is missing. It does not block on absence (the harness can still typecheck and lint without the fixture); it does block subsequent visual verification.

### §9.5 Acceptance criteria for T5

T5 is done when:

1. `npm run typecheck -w @sa/episode-visuals` exits 0.
2. `npm run typecheck -w @sa/comic-episodes` exits 0.
3. `npm run typecheck -w @sa/comic-primitives` exits 0.
4. `npm run typecheck -w @sa/episode-ir` exits 0.
5. `npm run typecheck -w @sa/episode-compiler` exits 0.
6. `npm run lint:ci -w @sa/episode-visuals` exits 0.
7. `make viz-discovery-audit` exits 0 with VideoOverlay listed.
8. `make verify` exits 0.
9. The harness case `video-overlay/default` renders in Remotion studio with: the test fixture visible inside a circle cutout, sticker treatment (border + shadow) applied, entrance kinematics (walk-in from bottom-right or similar) running cleanly, audio playable.
10. A fixture episode (small, 1–2 moments) referencing `rod-human` with a real or fake recording renders end-to-end. ASR placeholder warning fires correctly when the recording is absent and `--allow-placeholders` is set.
11. Adding a new variant to `RodHumanTypes.ts` without adding the registry entry produces a typecheck error (Seam 1 verification).
12. Referencing a non-existent variant in episode YAML produces a content-collections build error (Seam 1 verification).
13. Compiling an episode referencing a registered variant with no MP4 file produces an E-level error (Seam 2 verification), and `--allow-placeholders` downgrades it to a W-level warning.
14. The T5 README contains a "Runtime reconciliation" section per Rev 15 §2, listing every `@sa/*` symbol the payload imports and the source location that confirmed each.

Numbers 9, 10, 11, 12, 13 are *visual or behavioral* checks — they cannot be proven by sandbox smoke testing. The next Claude runs them on the live machine and reports back before declaring T5 done. This is binding per Rev 15 §5.

---

## §10 Future work explicitly named (so it doesn't surprise us)

In rough priority order. Each is a real consideration that came up during T5's design but is deliberately deferred to keep T5 focused.

### §10.1 Silent video b-roll concurrent with audio (Rev 17 design conversation)

The case: Rod is speaking in his cutout, and a Motion-Canvas explainer plays silently alongside, illustrating what Rod is describing. We hear Rod's voice; we see Rod + the b-roll. Both are video. One has audio, the other is muted.

This needs:
- Multiple video-species characters in one moment (already supported in principle — `characters[]` is an array).
- A field designating which video provides the audio bed.
- Render-side muting of the non-audio-bed videos.

The natural shape (sketched, not designed):

```yaml
characters:
  - id: rod-human
    variant: explaining-attention
    position: bottom-right
    audioBed: true                      # this MP4's audio plays
  - id: motion-graphics-attention-flow  # a future species: "motion-graphics" character
    variant: attention-flow-explainer
    position: top-left
    # audioBed defaults false; this video is muted
```

When no character has `audioBed: true`, default to the first video-species character. When multiple do, error.

This is a Rev 17 design conversation because (a) it introduces a new field that affects the IR shape, (b) it interacts with the audio-mixing graph (`VoiceDispatcher`, `MusicDispatcher`, etc.), (c) we want at least one real production use case before designing the schema. Estimated: ships as part of a future tarball after T5+T6.

### §10.2 Picture-in-picture as a separate dispatcher

A future case: a small inset video appearing inside the main composition (think DVD commentary). Probably its own species (`picture-in-picture`), its own dispatcher, implementing `ResolvedStagedRenderableProps`. Mount in `EpisodeComposition` alongside the other dispatchers.

The contract from §3 explicitly enables this. When the need is real, ships as its own tarball.

### §10.3 Motion-graphics-as-character

The Motion Canvas escape valve mentioned in Rev 11 §10.2. Motion Canvas (or similar) animations exported as MP4s and treated as video-species characters. Same primitive as T5's video overlay — different content. No new dispatcher needed if the contract from §3 holds; the species discriminator handles routing.

### §10.4 Convention scaffolding generator (deferred — own tarball)

Per §6.2 Seam 3. A `make new-video-variant CHARACTER=<id> VARIANT=<id>` target. Schedule: within 3 tarballs of T5.

### §10.5 Convention variant coverage invariant (deferred — own tarball)

Per §6.2 Seam 4. `make verify-variant-coverage`. Schedule: within 5 tarballs of T5.

### §10.6 IR-level `nextStep[]` field (Rev 17 design conversation)

Per §6.4. The manifest carries structured "what's missing" data. Tooling (studio CLI, dev banner) surfaces it. Strongest form of convention enforcement.

Affects T15's manager agent consumption, so deferred.

### §10.7 `voice.yaml` optionality for video species

T5 works around the requirement by writing a structural-only `voice.yaml` for `rod-human`. Cleaner: make `voice.yaml` optional in `CharacterDefinitionSchema` when species is in a video-rendering category. Not blocking; small ergonomic improvement. Ships when convenient.

### §10.8 Generated variant-union Zod refinement

T5's content-collections refinement (Seam 1) imports registries at runtime or generates them. Either path works. The cleaner long-term path is a build-time codegen step that emits a single `VideoCharacterVariants` discriminated type from the union of all registries; content-collections imports that one type. Defer until we have ≥3 video characters and the generation cost is amortized.

---

## §11 Reconciliation inventory (the grep outputs from prior sessions)

This section records every external symbol T5's payload depends on, with its source location. Recorded here so the next Claude does not re-grep. **However:** Rev 15 §2 is binding — the next Claude *also* re-confirms each before packaging, because the live repo may have drifted since this SOW was authored.

### §11.1 Confirmed locations (from previous session greps)

- **`StickerWrapper`** — `packages/comic-primitives/src/StickerWrapper.tsx`. Props: `children, rotation?, strength?, style?, className?`. **No `shape` prop** — T5 owns the geometric clip-path implementations. The component does sticker chrome (border + shadow + rotation), not shape.
- **`resolveAsset`** — `packages/comic-primitives/src/assetRegistry.ts:18`. The next Claude reads the file before deciding how to extend it (§2.3).
- **`ResolvedCharacterState`** — `packages/comic-episodes/src/timeline/characterStates.ts:27`. Does NOT carry `species` today. T5 adds it (§4).
- **`applyEntrance`** — same file, around line 108. Reads only the event payload, not the character definition. T5's species addition flows through the event.
- **`CharacterEntranceEvent`** — defined in `packages/episode-ir/src/schema.ts:456`. Zod-inferred. Referenced in `packages/comic-episodes/src/timeline/characterStates.ts`, `packages/episode-compiler/src/stages/05-emit.ts` (the producer), and the bak files (ignore).
- **`MatorRegistry.ts`** — `packages/assets/src/characters/MatorRegistry.ts`. The template for video registries.
- **`MatorVariant`** — `packages/assets/src/characters/MatorTypes.ts`. The variant union template.
- **`SafeAudio`** — `packages/render-remotion/src/SafeAudio.tsx`. The template for `SafeVideo`.
- **`@sa/voice` surface** — `packages/voice/src/index.ts`. Exports `BgmBundle`, `BgmTrackKey`, `SfxTrackKey`, `BGM_LIBRARY`, `SFX_LIBRARY`, `AMBIENT_LIBRARY`, plus manifest types `AnimationTrack`, `StageTimeline`, `WordTiming`. The `WordTiming` type is what `05-asr-align` writes into the manifest for video characters.
- **`@sa/voice/core/manifest`** — also defines `WordTiming` (Zod-inferred). The barrel re-exports the manifest one. Whichever entry point is imported, the same field names (`word: string; startSec: number; endSec: number`) — seconds, not ms, not frames. There is a unit mismatch between this and the ms-based `AudioTimeline.events` — handle carefully.
- **`useAudioSync`** — `@sa/voice/hooks/useAudioSync`. Does seconds→frames internally via `useVideoConfig().fps`. Hands back `{ totalFrames, currentWord, isSpeaking, audioProgress }`. T5 likely uses this for the lip-sync downstream of ASR.
- **`OffthreadVideo`** — `remotion`. Used like `<OffthreadVideo src={staticFile(...)} muted={...} />`. Inside `<StickerWrapper>`, inside the kinematics-transformed wrapper.
- **`staticFile`** — `remotion`. Resolves paths under `packages/assets/public/`.
- **Tokens that T5 might touch** (`packages/render-remotion/src/tokens.ts`): `formatAccents`, `formatLabels`, `gradients`, `shadows`, `NOTATION_COLORS`, `TIMINGS_MS`, `msToFrames`, `LAYER_OPACITY`, `BOX_STYLE`, `DIAGRAM_TIMINGS`, `diagramPhaseFromFrame`. None of these are likely needed by `VideoOverlay` directly — it's not a diagram primitive — but the sticker chrome and entrance timings might pull from `TIMINGS_MS` or similar. Confirm what's actually needed during drafting.

### §11.2 Existing scaffolding from T1

- `packages/episode-visuals/src/overlays/README.md` exists (T1 scaffolded it). The next Claude reads it before drafting `VideoOverlay.tsx` to see if T1 left guidance.
- `packages/episode-visuals/src/__harness__/{index.ts,root.tsx,README.md}` exists (T1 scaffolded the harness frame). T5 adds cases under `__harness__/cases/video-overlay/` matching the existing structure.
- `packages/episode-visuals/discovery.manifest.json` exists with `{ "primitives": [] }` plus whatever T2/T3/T8 added. T5 adds `VideoOverlay` to the primitives array.

### §11.3 Existing dispatcher to mirror

`packages/comic-episodes/src/dispatchers/CharacterDispatcher.tsx`. Read it in full before drafting `VideoOverlayDispatcher.tsx`. The structural pattern (outer dispatcher that filters states + iterates, inner `ResolvedCharacter` that runs the kinematics chain) is what T5's new dispatcher mirrors.

### §11.4 Things to grep before drafting (re-confirmation per Rev 15 §2)

```bash
# Confirm StickerWrapper still at expected path with expected shape
cat packages/comic-primitives/src/StickerWrapper.tsx

# Confirm resolveAsset internals before deciding how to extend
cat packages/comic-primitives/src/assetRegistry.ts

# Confirm CharacterEntranceEvent shape
sed -n '440,490p' packages/episode-ir/src/schema.ts

# Confirm CharacterDispatcher current shape (the model to mirror)
cat packages/comic-episodes/src/dispatchers/CharacterDispatcher.tsx

# Confirm where 05-emit.ts builds entrance events
grep -n "characterEntrance\|CharacterEntranceEvent" \
  packages/episode-compiler/src/stages/05-emit.ts

# Confirm 05-asr-align.ts current shape
ls packages/episode-compiler/src/stages/05-asr-align*

# Confirm where Speechmatics adapter is invoked
grep -rn "Speechmatics\|speechmatics" packages/voice/src/ packages/episode-compiler/src/ \
  2>/dev/null | head -20

# Confirm whether resolveAsset already handles multiple registries
grep -B2 -A20 "export function resolveAsset" \
  packages/comic-primitives/src/assetRegistry.ts

# Confirm SafeAudio shape (template for SafeVideo)
cat packages/render-remotion/src/SafeAudio.tsx

# Confirm EpisodeComposition's CameraDispatcher mount point
grep -n "CameraDispatcher\|CharacterDispatcher" \
  packages/comic-episodes/src/EpisodeComposition.tsx
```

The next Claude pastes the outputs into context before drafting. Don't skip — the T8 tail (Rev 15 §1) was largely caused by skipping this step.

---

## §12 Cross-references to prior revisions

What's still binding from earlier SOW revisions:

- **Rev 10** — Phase A close-out details. Not directly relevant to T5.
- **Rev 11**:
  - §1.2 — SVG-asset-free (not directly relevant; T5 uses MP4, not SVG).
  - §3 — `@sa/episode-visuals` package shape. T5's `overlays/` subtree is part of this package.
  - §10.2 — Motion Canvas escape valve via videoOverlay. T5 ships the primitive; the Motion Canvas integration is later.
  - §10.4 — sticker policy. T5 does *not* enforce this on the primitive (see §1.5).
  - §10.7 — furniture lives in `@sa/episode-visuals/furniture/`. T5's overlays live in `@sa/episode-visuals/overlays/` (parallel sibling).
  - §11.5 — recordings convention. **Binding.** Video files live at `$SA_MEDIA_ROOT/recordings/<character-id>/<variant>.mp4`. T5 follows this exactly.
  - §11.2 — bundle-isolation guard at `episode-visuals/src/index.ts`. T5 must not introduce a re-export that breaks tree-shaking. See §9.1.
- **Rev 12** — E.6 detailed design (code-block). Not directly relevant to T5.
- **Rev 13**:
  - §13 — installer contract. T5 follows this exactly. Single payload/ root, set -euo pipefail, color helpers, `--check`/`--help`, repo-root auto-detect, two-strategy idempotency (POST sentinel skip + PRE apply + fail loud), .bak on first touch, atomic temp+mv, post-edit verify per phase, **bash 3.2 safe**, self-delete, `.sa-applied-tarballs.log` breadcrumb.
  - §14.3 T5 — **SUPERSEDED by this SOW Rev 16.** The Rev 13 spec's `videoOverlays[]` parallel-track design is retracted. Inherits from Rev 13: the compiler-stage extension for MP4 ASR input, the Makefile `link-media` extension, the placeholder-warning dev loop, the recordings convention.
- **Rev 14**:
  - §2 — lint OOM tactical workaround in `packages/render-diagnostics/package.json`. Still in force. T5 does not revert.
  - §7 — 16-tarball roster. T5 is item 5, slot unchanged.
  - §9 — primitive+helper convention. **Does NOT apply to T5.** That convention is for `@sa/episode-visuals/diagrams/`. T5 is in `overlays/`. Single primitive, no helper.
- **Rev 15**:
  - §2 — payload-runtime symbol reconciliation. **Binding for T5.** Every external symbol enumerated and re-confirmed before packaging. README has "Runtime reconciliation" section.
  - §3 — opacity-not-color rule. Not directly relevant (T5 doesn't transform tokens) but the general principle ("a primitive may consume a design token only as an opaque value") applies. T5 doesn't parse anything.
  - §4 — `staticHold` convention. Applicable if T5's neutral-hold harness case needs a static-frame short-circuit. For video, "static frame" = "first frame, no playback" — the implementation might just be `<OffthreadVideo>` with a frozen frame prop, depending on Remotion's API. The next Claude figures out the cleanest implementation; the *intent* (deterministic non-animating capture) matches §4.
  - §5 — sandbox vs live verification split. T5 visual checks happen on the live machine. Binding.
  - §6 — maintenance tarballs (`render-remotion-exports-fix`, `diagram-neutral-hold-fix`, `diagram-startframe-optional`) — already shipped, recorded in the breadcrumb log.

---

## §13 Installer convention recap (Rev 13 §13 codified)

T5's installer follows the Rev 13 §13 contract in full. A fresh Claude not familiar with this should also read Rev 13 §13. Highlights, restated:

1. `#!/usr/bin/env bash` + `set -euo pipefail` + `IFS=$' \t\n'`.
2. Color helpers with non-TTY fallback.
3. `--check` (dry-run), `--help`, no flag = apply.
4. Repo root via `BASH_SOURCE` resolution + `packages/` assertion.
5. Phase 0 pre-flight checks every expected file present; fails loud if the repo is in an unexpected state.
6. Tool checks (perl, python3 if used — but see Rev 15 §6 / the `render-remotion-exports-fix` installer for the **no-heredocs-in-command-substitutions** discipline that emerged from bash 3.2 issues; T5 follows the same pattern, shipping python helpers as `payload/lib/*.py` files invoked positionally).
7. One phase per substantive change. Each phase: POST sentinel → skip; PRE marker → apply; neither → fail loud.
8. `.bak` on first touch only. Test `[ ! -f "$F.bak" ]` before `cp -p`. Never overwrite existing `.bak`.
9. Atomic writes via perl `-i -0777 -pe` or temp+mv.
10. Post-edit verification in each phase.
11. Manual-application phase prints absolute paths to any `payload/patches/NN-*.md` flagged MANUAL.
12. verify phase runs `payload/verify.sh`.
13. Cleanup phase writes the `.sa-applied-tarballs.log` breadcrumb (per Rev 13 §15.1 / Rev 13 §16 item 8) and self-deletes the source tarball.
14. macOS bash-3.2 safe. **No heredocs inside command substitutions** (Rev 15 enforcement). No associative arrays, no `${arr[@]+...}`, no `read -r -d`.

T5's installer touches multiple packages, so it has several phases. The next Claude lays out phases per file edited, not per package, so a single phase can be reviewed independently.

---

## §14 What T5 does NOT touch (rule-of-thumb)

A fresh Claude facing T5 might be tempted to touch these. Don't.

- **`@sa/comic-primitives/StickerWrapper.tsx`** — consumed, not modified. T5 wraps `<OffthreadVideo>` inside it; doesn't change its internals.
- **`@sa/comic-primitives/CharacterRenderer.tsx`** — untouched. T5 ships a separate `VideoOverlay` leaf for video species; `CharacterRenderer` continues to handle still-image species exclusively.
- **The MatorRegistry / RodComicRegistry / QuacksterRegistry** (or whatever the still-image registries are named) — untouched. T5 only adds `RodHumanRegistry` and `RodHumanTypes`.
- **`VoiceDispatcher`** — untouched. Video characters carry their own recorded audio via `<OffthreadVideo>`; they do not route through the voice-synthesis dispatcher. (The ASR alignment of the MP4's audio for caption/bubble timing is a compile-time step, not a render-time `VoiceDispatcher` concern.)
- **`BubbleDispatcher`** / **`CaptionsDispatcher`** — untouched. These read `audioTimeline.wordTimings` from the manifest. T5 populates that manifest field for video characters via the extended `05-asr-align`. The dispatchers then work identically — they don't care whether the speaker is video or still.
- **Sticker policy enforcement** — there is none on the primitive. See §1.5.
- **The `videoOverlays[]` parallel track from Rev 13 §T5** — abandoned, do not implement.

---

## §15 Session-handoff instructions (for the next Claude)

When you open this SOW with no prior context, do this in order:

1. Read §0.1 (glossary) and §0.2 (project state). Five minutes.
2. Read §1, §2, §3, §6, §11. The architectural reframing + registry pattern + dispatcher contract + convention discipline + reconciliation inventory. Twenty minutes.
3. Run `cat .sa-applied-tarballs.log` to confirm what's actually been applied in the live repo. Cross-reference against §0.2's "shipped" list. If they disagree, stop and ask the operator before proceeding.
4. Run `make verify` to confirm the repo is green. If it isn't, fix that first — don't add to a broken state.
5. Run every grep in §11.4. Paste the outputs back into the session. Confirm each external symbol T5 will use against the grep evidence. This is Rev 15 §2 in action; it is binding.
6. Confirm the test fixture exists: `ls "$SA_MEDIA_ROOT/test-fixtures/test-video-1s.mp4"`. If absent, run the ffmpeg command from §7.2 *before* starting any code work — the harness depends on it.
7. Confirm the operator has decided on the lockfile (§0.2). If `bun.lockb` still exists, ask about it; it should have been deleted by now.
8. Start drafting T5 per §9. **File set first, no tarball.** Hand the file set to the operator. They run `tsc`, `lint:ci`, and `make viz-discovery-audit` against the files. They visually verify the harness case in Remotion studio. Iterate until clean. Then and only then, package as a tarball per §13.
9. The tarball's README has a "Runtime reconciliation" section per Rev 15 §2 listing every `@sa/*` symbol and its source location.
10. After the tarball ships and `verify` is green, schedule the follow-up tarballs per §6.3 (`convention-scaffolding-generator` within 3 tarballs, `convention-variant-coverage-invariant` within 5). Do not let them slip.

If any step in §9 produces ambiguity that this SOW doesn't resolve, **ask the operator before guessing.** The session that produced this SOW was dense; nuance was lost in earlier sessions before discipline was tightened. The discipline is now: when in doubt, ask. The cost of asking is one round-trip; the cost of guessing is another T8 bug tail.

---

## §16 Open items carried forward

From Rev 13 §16 (renumbered Rev 14 §… still tracked):

- **Eslint stale-reference grep** (Rev 13 §16 item 2). Low-priority hygiene. Still tracked. Not a tarball.
- **`terminal` primitive design** (Rev 13 §16 item 5). Future T16+. Not in current roadmap.
- **`chatTurn` primitive design** (Rev 13 §16 item 6). Future. Not in current roadmap.
- **`narrations` schema settling** (Rev 13 §16 item 7). Audit ~6 weeks after T10 ships.
- **Tarball breadcrumb log** (Rev 13 §16 item 8). Convention in force; every tarball appends to `.sa-applied-tarballs.log`.
- **`make verify` extension** (Rev 13 §16 item 9). The audit step landed; the bundle-isolation gate is the next addition (still pending).

New in Rev 16:

- **`convention-scaffolding-generator` follow-up tarball.** Scheduled within 3 tarballs of T5. §6.2 Seam 3.
- **`convention-variant-coverage-invariant` follow-up tarball.** Scheduled within 5 tarballs of T5. §6.2 Seam 4.
- **Rev 17 design conversation: silent video b-roll parallel-stream case.** §10.1.
- **Rev 17 design conversation: IR-level `nextStep[]` field.** §10.6.
- **Voice.yaml optionality for video species** (§10.7). Small ergonomic cleanup. Schedule when convenient.
- **Generated variant-union Zod refinement** (§10.8). Defer until ≥3 video characters.

---

## §17 Roster as of this revision

```
T1  chassis                              ✓ shipped
T2  text-overlays                        ✓ shipped
T3  furniture                            ✓ shipped
T4  notation                             ✓ shipped
T5  phase-e1-video-overlay               next (this SOW)
T6  phase-e2-paper-anchor                pending (independent of T5)
T7  phase-e3-diagram-framework           ✓ shipped
T8  phase-e4-matrix-diagram              ✓ shipped
T9  phase-e5-point-cloud-diagram         pending
T10 code-block (Rev 12 detailed design)  pending
T11 phase-e6-sequence-diagram            pending
T12 phase-e7-graph-diagram               pending
T13 probability-distribution             pending
T14 phase-e-compile-integration          pending
T15 Phase F TermBindingLimb              pending
T16 phase-z-lint-modernize               pending (Rev 14)

Maintenance shipped:
- tokens-consolidate-fix
- notation-eslint-fix
- render-remotion-exports-fix
- diagram-neutral-hold-fix
- diagram-startframe-optional

Maintenance follow-ups scheduled by Rev 16:
- convention-scaffolding-generator        (within 3 tarballs of T5)
- convention-variant-coverage-invariant   (within 5 tarballs of T5)
```

---

*End of Rev 16.*

**Authorship note.** Rev 16 was authored after an extended T5 design conversation that explored several wrong turns (videoOverlays-as-parallel-track from Rev 13 §T5, characters-equal-clips, sticker-policy-in-primitive). The final design is in §1–§3. If a future revision needs to revisit T5's architecture, this revision is the explicit "what we considered and rejected, and why" record. Do not regress to Rev 13 §T5 without reading §1.1 first.

**Carry-forward note.** Rev 15 remains authoritative for the reconciliation discipline (§2), the opacity-not-color rule (§3), and the staticHold convention (§4). Rev 14 remains authoritative for the lint OOM debt (§2) and T16 (§4). Rev 13 §13 remains authoritative for the installer contract. Rev 11 §11.5 remains authoritative for the recordings convention. Where this revision condenses prior text, the prior revisions are the source of truth for depth.

# SOW Rev 17 — T5 architectural corrections from live-repo reconciliation

**Revision date:** 2026-05-28
**Supersedes:** Rev 16 (T5 architecture only — all other Rev 16 §§ and Revs 13–15 remain in force)
**Authoring context:** Pre-T5 grep reconciliation per Rev 15 §2. Confirming Rev 16 against the live repo surfaced several factual errors in Rev 16's payload spec — wrong stage filenames, missing files, schema fields described that don't exist, and one architectural fork (where video ASR timings live) Rev 16 didn't address. Rev 17 corrects each and locks the final shape before T5's file set ships.

**This revision is the binding document for T5.** Where it disagrees with Rev 16, this one wins.

---

## §0 What this revision is and isn't

Rev 17 is not a redesign. The Rev 16 architecture — characters-not-parallel-track, clip-is-variant, shared dispatcher contract, registry pattern, convention-enforcement discipline — all stands. What changed is the payload spec: Rev 16 wrote against an assumed repo shape that diverges from reality in five places, each of which would have surfaced as a "Rev 15 §1-style" bug during install if shipped as written.

The §1.1–§1.3 architectural arguments in Rev 16 are still authoritative. Re-read them before reading Rev 17.

---

## §1 Corrections to Rev 16's payload spec

### §1.1 The ASR compile stage is `05.7-align.ts`, not `05-asr-align.ts`

Rev 16 §5.1, §9.3, and §11.1 reference a stage called `05-asr-align.ts` to extend for video ASR. **No such file exists.** The compiler's actual ASR stage is `packages/episode-compiler/src/stages/05.7-align.ts`. It is wired into the materialization pipeline via `runMaterializationStages` in `05-materialize.ts` (sequence: 05.5-translate → 05.6-synth → 05.7-align → 05.8-retime).

### §1.2 `discovery.manifest.json` does not exist for `@sa/episode-visuals`

Rev 16 §9.1 says to update `packages/episode-visuals/discovery.manifest.json`. The file does not exist. The viz-discovery audit walks `*.discovery.md` files directly in the package source tree (confirmed via the `viz-discovery-audit` Makefile target, which invokes `node packages/render-cli/src/bin/viz-discovery.mjs --audit --package=packages/episode-visuals/src`).

T5 ships `VideoOverlay.discovery.md` in the source tree; that *is* the registration. No manifest update needed.

### §1.3 `ResolvedStagedRenderableProps` must live in `@sa/comic-episodes`, not `@sa/comic-primitives`

Rev 16 §3.2 and §9.1 hedged on cycle direction. Confirmed: `comic-episodes` depends on `comic-primitives`, not the reverse (per package.json). `ResolvedCharacterState` lives in `comic-episodes/src/timeline/characterStates.ts`. Putting `ResolvedStagedRenderableProps` in `comic-primitives` would create a cycle.

**Final location:** `packages/comic-episodes/src/dispatchers/types.ts` (new file). Both `CharacterDispatcher` and `VideoOverlayDispatcher` live in `comic-episodes/src/dispatchers/`; the type co-locates with them.

### §1.4 Rod's existing species is `"human"`, not `"bipedal-cartoon"`

Rev 16 §1.3 prose says "rod-comic" has `species: "bipedal-cartoon"`. Wrong — the live `content/definitions/characters/rod/bible.md` declares `species: "human"`. The existing character id is `rod` (not `rod-comic`), and its bible is unchanged by T5.

**Locked terminology for the rest of this SOW:**
- Existing character: id `rod`, species `human`, rendered by `CharacterDispatcher` (image-based, SVG sprites in `RodRegistry`).
- New character: id `rod-human`, species `video-human`, rendered by `VideoOverlayDispatcher` (MP4-based, paths in new `RodHumanRegistry`).

The `video-human` species is what `VideoOverlayDispatcher` filters on. The existing `human` species value is incidental and untouched — the dispatcher routes on `species === "video-human"`, not on the absence of any other value.

### §1.5 Where video-character word timings live (not addressed by Rev 16)

This is the architectural fork Rev 16 didn't resolve. Image-character speech produces a `VoiceEvent` in `audioTimeline` carrying `wordTimings`. Captions, bubbles, and the T4 term-binding caption-side dispatcher all consume `wordTimings` from those events.

Video characters don't synthesize audio (it's the MP4's track). But the consumers of `wordTimings` shouldn't care where the audio came from. **Decision: video characters emit a `VoiceEvent` like any other speaker, with `audioFile` pointing at the MP4 instead of an MP3.** A new compile stage (§2.3) extracts the MP4's audio track to a WAV ahead of `05.7-align`; ASR then runs unmodified.

This is the convention-over-configuration call. Every other path was a two-track IR — one for image speakers' timings, one for video speakers' — and every downstream consumer would have grown a second code path. By routing video through the existing `VoiceEvent` shape, captions/bubbles/term-binding work without changes.

The disambiguation token is a new `event.passthrough: "video" | undefined` field on `VoiceEvent`. The convention:
- `passthrough` absent → standard synthesis path (Rime in `05.6-synth`, audio bytes from disk in `05.7-align`).
- `passthrough: "video"` → skip Rime in `05.6-synth`, extract MP4 audio to WAV in new stage `05.65-extract-video-audio`, then `05.7-align` runs against the WAV.

Future passthroughs (motion-graphics, screen-recording, etc.) reuse the same field with a different discriminant value.

---

## §2 The corrected T5 payload spec

This section replaces Rev 16 §9 in full. Read it as the spec for what T5 ships; cross-references back to Rev 16 §§1–8 still hold (those sections describe *why*; this section describes *what*).

### §2.1 New files

**Under `packages/episode-visuals/src/overlays/`:**
- `VideoOverlay.tsx` — primitive. Renders `<OffthreadVideo>` inside a CSS clip-path container inside `<StickerWrapper>`. Kinematics applied via CSS transform on the outermost element. Takes props derived from `ResolvedStagedRenderableProps` plus `src` and `shape`. Implements `staticHold` short-circuit per §3.4 below.
- `SafeVideo.tsx` — null-safe `<OffthreadVideo>` per the `SafeAudio` template. Returns null on falsy src. Used by `VideoOverlay` for the placeholder path.
- `VideoOverlay.discovery.md` — four required H2 sections (What it is / When to use / Params / Composes with). This is the audit's registration.
- `__harness__/cases/video-overlay/default.tsx` — animated case referencing `staticFile("media/test-fixtures/test-video-1s.mp4")`. Entrance + hold + exit kinematics with a `circle` cutout.
- `__harness__/cases/video-overlay/neutral-hold.tsx` — uses `staticHold` prop on the primitive (not negative startFrame). Renders the first frame with no animation.

No manifest update (§1.2). No barrel re-export (per §11.2 isolation guard; consumers import from subpath).

**Under `packages/comic-episodes/src/dispatchers/`:**
- `types.ts` — exports `ResolvedStagedRenderableProps`. Shape per Rev 16 §3.2, location corrected per §1.3.
- `VideoOverlayDispatcher.tsx` — mirrors `CharacterDispatcher.tsx` structurally. Filters `characterStatesAt()` output by `state.species === "video-human"`. Inner `ResolvedVideoOverlay` runs the kinematics chain (steps 1, 3, 4, 5, 6 from Rev 16 §3.4 — skips variant-swap step 2 and smear step 7), renders `<VideoOverlay>` at the leaf.

**Under `packages/comic-primitives/src/`:**
- Extends `assetRegistry.ts` with sibling `resolveVideoAsset(id: string, variant: string): string` returning a publicDir-relative path string (no `staticFile()` wrapping at this layer — caller wraps). Imports `ROD_HUMAN_ASSETS` alongside the existing image registries.

**Under `packages/assets/src/characters/`:**
- `RodHumanTypes.ts` — exports `RodHumanVariant` union. Initial value: `"default"`.
- `RodHumanRegistry.ts` — exports `ROD_HUMAN_ASSETS: Record<RodHumanVariant, string>`. Initial entry: `default: "media/recordings/rod-human/default.mp4"`.

**Under `packages/episode-compiler/src/stages/`:**
- `05.65-extract-video-audio.ts` — new stage. Walks `audioTimeline` for `VoiceEvent` with `passthrough: "video"`. Resolves `event.audioFile` (the MP4 path) under `$SA_MEDIA_ROOT`. Hashes the MP4 bytes (sha256). Cache path: `$SA_MEDIA_ROOT/.narrative-cache/video-audio/<sha>.wav`. On miss: invokes `ffmpeg -i <mp4> -ac 1 -ar 16000 -f wav <sha>.wav` (mono 16kHz — match Speechmatics input expectations). On success: rewrites `event.audioFile` to the WAV path (still under `$SA_MEDIA_ROOT`, so `05.7-align`'s existing path resolution keeps working). Records `event.debug.extractVideoAudio = { provider: "ffmpeg", ms, cacheHit, sourcePath, extractedPath }`. Errors fail the stage (E-level) unless `--allow-placeholders` is set, in which case the event is dropped from further processing with a W-level warning.
- Modify `05-materialize.ts` — insert `runExtractVideoAudioStage` between synth (05.6) and align (05.7) in `runMaterializationStages`. Add `extractVideoAudio` to the `MaterializeResult` stats. Add `skipExtractVideoAudio?: boolean` to `MaterializeOptions`.
- Modify `05.6-synth.ts` — at the top of `processOneEvent`, check `event.passthrough === "video"` and return early with outcome `"skip"`. This is the convention token enforcement: synth never runs against passthrough events.

**Under `content/definitions/characters/rod-human/`:**
- `bible.md` — frontmatter (`characterId: rod-human`, `species: video-human`, `role: teacher`, `voicePalette: per-character`) + prose naming the character as the on-camera counterpart to `rod`.
- `voice.yaml` — minimal structural-only config. `vendor: rime`, `voiceId: "video-passthrough"`, `modelId: "video-passthrough"`, `speedAlpha: 1.0`, `registers: {}`, `referenceLines: []`. Comment in file: "Video-passthrough character. voice.yaml is structurally required by schema but never consumed — audio comes from the MP4 recordings, not synthesis."
- `relationships.yaml` — `characterId: rod-human`, `relationships: {}`.
- `memory/README.md` — empty, mirrors `mator/memory/README.md`.

### §2.2 IR schema additions

**Under `packages/episode-ir/src/schema.ts`:**

Two changes, both small.

**Change 1 — `passthrough` on `VoiceEventSchema` (line ~660-ish, the existing voice event with all its debug nesting):**



```typescript
export const VoiceEventSchema = z
  .object({
    ...audioEventBase,
    kind: z.literal("voice"),
    type: z.enum(["speech", "voiceOnly"]),
    speaker: z.string(),
    register: z.string(),
    text: z.string(),
    audioFile: z.string(),
    endMs: z.number().int().nonnegative(),
    durationMs: z.number().int().nonnegative(),
    wordTimings: z.array(WordTimingSchema),
    voiceVersion: z.number().int().nonnegative(),
    debug: VoiceEventDebugSchema.optional(),
/**
 * Discriminator: when set, the event's audio comes from passthrough
 * media (e.g. an MP4 recording for video-human characters) rather
 * than synthesis. Synth (05.6) skips passthrough events; the
 * video-audio extraction stage (05.65) extracts the MP4 audio track
 * before align (05.7) runs, which then populates wordTimings AND
 * the event's text field from Speechmatics' transcript. Absent =
 * standard synthesis path (text is authored, wordTimings are derived
 * via forced alignment against the synthesized audio).
 */
passthrough: z.enum(["video"]).optional(),
  })
  .strict();
```

**Change 2 — `species: string` on `CharacterEntranceEventSchema`** (line 456 area):

```typescript
export const CharacterEntranceEventSchema = z
  .object({
    ...stageEventBase,
    kind: z.literal("characterEntrance"),
    characterId: z.string(),
    variant: z.string(),
    species: z.string(),                          // ← NEW
    position: PositionSchema,
    size: SizeSchema,
    flip: z.boolean(),
    durationMs: z.number().int().nonnegative(),
    panelSlot: z.enum(["left", "right"]).optional(),
  })
  .strict();
```

**Change 3 — extend `VoiceEventDebugSchema`** with the new `extractVideoAudio` block:

```typescript
extractVideoAudio: z
  .object({
    provider: z.string(),                         // always "ffmpeg" for now
    ms: z.number().int().nonnegative(),
    cacheHit: z.boolean(),
    sourcePath: z.string(),
    extractedPath: z.string(),
  })
  .strict()
  .optional(),
```

No new top-level fields on `CompiledEpisode`. No `videoCharacterTimings` map. Video word timings ride on `VoiceEvent.wordTimings` like every other speaker's.

### §2.3 ResolvedCharacterState + applyEntrance changes

**Under `packages/comic-episodes/src/timeline/characterStates.ts`:**

Add `species: string` to `ResolvedCharacterState` (around line 27). Populate it in `applyEntrance` (around line 108) from `ev.species`.

### §2.4 05-emit.ts changes (revised)

**Under `packages/episode-compiler/src/stages/05-emit.ts`:**

1. **`emitCharacterEntrance`** — populate `species: c.species`. The
   `ResolvedCharacter` shape gets a `species: string` field (added to
   `ResolvedCharacterSchema` in `episode-ir` and to the resolver in
   `04-resolve.ts`). Source: character bible frontmatter, loaded by
   `content-collections.ts`, threaded through validation → resolution → emission.

2. **Emit `VoiceEvent` for video-human characters.** When a moment has a
   character with `species: "video-human"` and the moment's audio block is
   `kind: hold`, emit a synthetic `VoiceEvent` with:
   - `speaker = character.id` (e.g. `"rod-human"`)
   - `type = "speech"` (video characters are visibly on-screen speakers; their
     bubbles are speech bubbles, same as image speakers).
   - `audioFile = resolveVideoAsset(character.id, character.variant)` — the MP4 path
   - `passthrough = "video"`
   - `text = ""` initially (populated downstream — see step 3)
   - `durationMs = 0` initially (populated by `05.7-align` from real audio duration)
   - `wordTimings = []` initially (populated by `05.7-align`)
   - `register = "default"` (video characters don't route through register-driven
     synthesis; the field is structurally required by schema but unused).
   - All other fields per existing VoiceEvent shape.

3. **`event.text` is populated by ASR at the 05.7-align stage.** Speechmatics
   returns both per-word timings AND a full transcript. The transcript becomes
   the `event.text` value. Captions and bubbles then render this transcript
   exactly like any other speech moment — viewers see Rod-human's words as
   subtitles/bubbles synchronized to his on-camera speech, with the same
   word-level highlighting (T4 term-binding) that applies to synthesized speech.

   This is the accessibility-by-default choice: video speakers are first-class
   captioned characters. Writers can suppress per-moment via the existing
   `frameCaption: null` mechanism if a specific moment shouldn't display the
   transcript (e.g. a fully silent acting beat where the recorded audio is
   ambient noise, not speech).

**Emission rule for video-human VoiceEvents** (open item §6.1 — flagged for
the other Claude). Current rule: emit when video-human character is on stage
AND moment's audio.kind is `hold`. Other Claude has more episode-authoring
context and may know a case this doesn't cover (multiple video characters in
one moment, video character on stage during another character's speech moment,
etc.). Ship the simple rule for T5; refine in a follow-up if real episodes
hit the gap.

### §2.5 Content-collections changes

**Under `content-collections.ts`:**

Add optional `videoShape` to `MomentCharacterRefSchema` (line 637 area):

```typescript
videoShape: z
  .enum(["rect", "rounded-rect", "circle", "hexagon", "sticker-card-tilted"])
  .optional(),
```

Add a `.superRefine(...)` to validate variant against the registry when the character is a video-human:

```typescript
.superRefine(async (ref, ctx) => {
  // Look up the character's bible (already loaded by content-collections).
  const bible = /* read from the characters collection */;
  if (bible?.frontmatter.species !== "video-human") return;
  
  // Runtime import per Rev 16 §10.8 (defer codegen until ≥3 video characters).
  const { ROD_HUMAN_ASSETS } = await import("@sa/assets/characters/RodHumanRegistry");
  if (ref.id === "rod-human" && !(ref.variant in ROD_HUMAN_ASSETS)) {
    ctx.addIssue({
      code: z.ZodIssueCode.custom,
      message: `Unknown rod-human variant "${ref.variant}". Available: ${Object.keys(ROD_HUMAN_ASSETS).join(", ")}`,
      path: ["variant"],
    });
  }
  // Future video characters: add their registry imports + checks here.
  // When the list grows to ≥3, switch to codegen per Rev 16 §10.8.
})
```

This is Seam 1 from Rev 16 §6.2. Cross-collection lookup is handled via content-collections' standard mechanism for resolving references (the characters collection is already loaded before moments validate).

### §2.6 Compiler CLI flag

**Under `packages/episode-compiler/src/cli.ts`:**

Add `--allow-placeholders` to `processBooleanArg`:

```typescript
case "--allow-placeholders":
  out.options.allowPlaceholders = true;
  return true;
```

And to `CompilerOptions` in `util/options.ts`:

```typescript
allowPlaceholders: boolean;  // default false
```

Threaded into `MaterializeOptions` so `05.65-extract-video-audio` reads it. When set: missing MP4 = W-level warning, event dropped from further processing. Default (unset): missing MP4 = E-level error, compile fails.

### §2.7 EpisodeComposition mount

**Under `packages/comic-episodes/src/EpisodeComposition.tsx`:**

Add `<VideoOverlayDispatcher>` inside `<CameraDispatcher>`, after `<CharacterDispatcher>` and before `<SfxTextDispatcher>`. Same prop set as `<CharacterDispatcher>` (stageTimeline, audioTimeline, tMs, fps, canvasWidth, canvasHeight, aspectRatio).

### §2.8 Makefile

Extend `link-media` to scaffold `$SA_MEDIA_ROOT/recordings/` and `$SA_MEDIA_ROOT/test-fixtures/`. Add `$SA_MEDIA_ROOT/.narrative-cache/video-audio/` to the cache directories created on first run.

### §2.9 What T5 explicitly does NOT touch

(Carried forward from Rev 16 §14, refined.)

- `StickerWrapper`, `CharacterRenderer`, image character registries (Mator/Rod/Quackster) — consumed, never modified.
- `VoiceDispatcher` — untouched; video audio plays via `<OffthreadVideo>`, not voice synthesis.
- `BubbleDispatcher`, `CaptionsDispatcher` — untouched; they read `audioTimeline.wordTimings` which is now populated by 05.7-align for video characters too.
- `05.5-translate.ts` — untouched. Video characters have no source text to translate.
- `05.8-retime.ts` — untouched. It already walks all voice events including those whose duration was set by 05.7-align.

---

## §3 Locked technical decisions

For the record, so the next Claude (or this Claude in a future session) doesn't re-litigate.

### §3.1 Why VoiceEvent instead of a parallel timeline (§1.5)

Convention over configuration. Captions, bubbles, term-binding all consume `wordTimings` from `audioTimeline`. A parallel timeline would double every consumer's code path. The `passthrough` discriminator routes synthesis-vs-extraction without splitting the IR shape.

### §3.2 Why a separate 05.65 extraction stage instead of inline in 05.7-align

Single-responsibility. `05.7-align` already does one thing well: take bytes-on-disk, produce timings. Asking it to also know about ffmpeg and video tracks couples format concerns with alignment concerns. The 05.65 stage's contract is narrow ("rewrite audioFile to a WAV for any passthrough-video event"), cache-friendly (sha of MP4 bytes), and easy to extend (future passthroughs add a stage if their extraction differs, or extend this one).

### §3.3 Why `staticHold` + `playbackRate={0}` for VideoOverlay neutral-hold

`<OffthreadVideo playbackRate={0}>` is the simplest mechanism. If Remotion's behavior with `playbackRate=0` is degenerate (untested), fallback is wrapping the leaf in `<Sequence from={0} durationInFrames={1}>`. Will validate in the harness; if neither works, the implementation note becomes "extract a still frame at build time and render `<img>` instead" — but I expect `playbackRate={0}` to just work.

### §3.4 Why `resolveVideoAsset` returns a path, not a `staticFile()`-wrapped URL

`resolveAsset` (image path) returns webpack-bundled URLs because SVGs are bundled. MP4s live in the external vault and are served by Remotion's `staticFile()` server. Returning a path string forces the caller to wrap; the wrapping happens at the render leaf (`VideoOverlay`) where the dependency on `remotion` is natural. Keeping `resolveVideoAsset` framework-agnostic preserves its tsx-importable property.

### §3.5 Why species is open string, not enum

Rev 16 §0.1 already established this — bibles declare species as open strings. T5 introduces `video-human` but doesn't add an enum. The dispatcher routes on `species === "video-human"` specifically; future species (`motion-graphics`, `screen-recording`, etc.) add new dispatcher branches as they ship.

### §3.6 Why no rename of existing Rod's species

§1.4 covers this. Touching shipped character bibles is out of T5's scope. The dispatcher's routing rule (`species === "video-human"`) doesn't care what other species values exist.

### §3.7 Why ASR-generated text drives video-character captions

Video characters are first-class speakers in the show's vocabulary —
visually on-screen, audibly speaking, semantically equivalent to image
characters whose speech happens to come from Rime instead of a camera.
Treating them as captioned-by-default matches that semantic equivalence
and avoids a second authoring burden (transcribing Rod-human's recorded
lines into the episode YAML by hand). Speechmatics returns the
transcript for free as part of the alignment pass; populating
`event.text` from it costs nothing.

The mechanical consequence: every downstream consumer of `event.text`
and `event.wordTimings` — bubbles, captions, term-binding — works for
video characters without modification. The only authoring difference
is that the writer doesn't know exactly which words will appear (Rod
might paraphrase his script on camera), so `frameCaption: null`
overrides are available per-moment for moments where caption
suppression matters.

---

## §4 Acceptance criteria (replaces Rev 16 §9.5)

T5 is done when:

1. `npm run typecheck` exits 0 for every workspace T5 touches.
2. `npm run lint:ci` exits 0 for every workspace T5 touches.
3. `make viz-discovery-audit` exits 0 with `VideoOverlay` discovered via its `.discovery.md`.
4. `make verify` exits 0.
5. The harness case `video-overlay/default` renders in Remotion studio: test fixture visible inside circle cutout, sticker treatment applied, entrance kinematics running, audio playing.
6. The harness case `video-overlay/neutral-hold` renders the test fixture's first frame statically (no animation).
7. A fixture episode `fixture-rod-human-overlay.md` referencing `rod-human`
   renders end-to-end with:
   - rod-human visible as a circle-cutout video overlay
   - The ASR-derived transcript appearing as speech-bubble + caption text
     synchronized to his speech (word-level timing within ±1 frame per
     Rev 11 §8 / Rev 13 §T4 standard).
   - If the MP4 is absent and `--allow-placeholders` is set: W-level
     warning, event dropped, render proceeds.
   - If absent without the flag: E-level error.
8. Adding a variant to `RodHumanTypes.ts` without adding the registry entry produces a typecheck error.
9. Referencing a non-existent rod-human variant in episode YAML produces a content-collections build error citing the registry's known variants (Seam 1 verification).
10. Compiling an episode with a rod-human reference but missing MP4 fails E-level by default, downgrades to W-level with `--allow-placeholders` (Seam 2 verification).
11. The T5 README contains a "Runtime reconciliation" section per Rev 15 §2 listing every `@sa/*` and external symbol the payload imports plus its confirmed source location.
12. `.sa-applied-tarballs.log` has T5's apply breadcrumb per Rev 13 §15.1.

Items 5–10 are live-machine checks per Rev 15 §5.

---

## §5 Carry-forward from Rev 16

Everything in Rev 16 not contradicted by Rev 17 stands:

- §1–§3 (architectural reframing, registry pattern, dispatcher contract) — fully authoritative.
- §4 (species enrichment) — authoritative; payload corrections in §2.3 above.
- §5 (audio handling scope) — authoritative; *implementation* corrections in §1.1 and §1.5 above.
- §6 (convention enforcement, four seams) — authoritative; Seam 1 implementation in §2.5.
- §7 (test-fixture convention) — authoritative.
- §8 (Makefile additions) — authoritative; covered in §2.8.
- §10 (future work) — authoritative; nothing pulled into T5.
- §11 (reconciliation inventory) — partially obsolete (§11.4 greps have now been run; outputs informed Rev 17). Re-run before packaging per Rev 15 §2.
- §12 (cross-references to prior revisions) — authoritative.
- §13 (installer convention) — authoritative; T5 installer follows Rev 13 §13 verbatim.
- §14 (what T5 doesn't touch) — authoritative; reinforced in §2.9 above.
- §15 (session-handoff instructions) — authoritative. The file-set-first / tarball-second discipline binds T5.
- §16 (open items) — authoritative; follow-up tarball schedule unchanged.
- §17 (roster) — authoritative.

---

## §6 Open items new in Rev 17

1. **The voice-event-emission rule for video characters** (§2.4 step 2). Current rule: emit a `VoiceEvent` when a video-human character is on stage and the moment's `audio.kind` is `hold`. This needs a writer's-eye sanity check — is there a case where a video character is on stage but isn't the audio source for the moment? If yes, the rule needs refining. For T5 I'll ship the simple rule and flag the question for the first real episode using rod-human.

2. **`05.65-extract-video-audio` cache invalidation if MP4 is regenerated.** Current design hashes MP4 bytes — a regenerated MP4 with identical content hits cache (correct), a regenerated MP4 with different content misses (correct). The only edge case is MP4 metadata that changes without content changing (timestamps, encoder version) — those would invalidate the cache unnecessarily. Tolerable for now; the WAV regenerates in seconds. Worth revisiting if cache misses become a workflow problem.

3. **Multiple video characters per moment** (Rev 16 §10.1 silent-video-b-roll). Still deferred. T5's emission rule (one voice event per video-human character per moment where audio.kind is hold) doesn't directly handle "two video characters, one provides audio bed, one is muted." This is the Rev 17 design conversation Rev 16 §10.1 named; remains a Rev 17 design conversation. Renamed to Rev 18 design conversation (since this revision *is* Rev 17).

---

*End of Rev 17.*

**Authorship note.** Rev 17 was authored after a §11.4 grep pass against the live repo surfaced five factual errors in Rev 16's payload spec. The architectural reasoning in Rev 16 §§1–8 held up under reconciliation; only the file-list-and-paths layer needed correction. Rev 16 remains the canonical "why" for T5's architecture; Rev 17 is the canonical "what to write." If a future revision needs to revisit T5, read Rev 16 first for the conceptual model, then Rev 17 for the corrected payload.

**Carry-forward note.** Revs 13–16 conventions all stand. Where Rev 17 condenses, prior revisions are the source of truth for depth.

# SOW Rev 18 — T5 final corrections: rod→profrod rename, CharacterIdEnum extension, voice-event-emission rule, naming polish

**Revision date:** 2026-05-29
**Supersedes:** Rev 17 (all T5-relevant parts). Where Rev 18 disagrees with Rev 17 or Rev 16, this revision wins for T5.
**Inherits unchanged:** All Rev 13–16 conventions not contradicted below. Rev 17's architectural decisions (passthrough discriminator, 05.65 stage, ResolvedStagedRenderableProps location in `comic-episodes/src/dispatchers/types.ts`, ASR-driven captions) all stand except where Rev 18 refines them.
**Authoring context:** Rev 17 surfaced an open question about voice-event emission for video characters (§6.1) and proposed an `<id>-human` naming convention (§1.4). The operator pointed out the convention is contrived — Rod is the only character with this double identity, and the cleanest fix is to rename the cartoon, not the human. A grep also confirmed `CharacterIdEnum` is too strict to accept video character ids without extension. Rev 18 codifies both.
**Audience:** A Claude session resuming T5 work. **Read Rev 16 §§1–14 for architectural reasoning, Rev 17 §§1–6 for payload corrections, then this revision for the final lock-in.** All three are required reading. Rev 17 §0 was right that Rev 16 is the canonical "why" and Rev 17 is the corrected "what"; Rev 18 is the "what we caught last" tightening.

---

## §0 What this revision changes (concise summary)

Five concrete amendments to Rev 17, plus one new top-level concern. In rough priority:

1. **Rename the existing image character `rod` → `profrod`** as a dedicated pre-T5 maintenance tarball. Rev 17's `<id>-human` naming convention is retracted; the cartoon is renamed instead. The new video character then takes the natural id `rod` and species `video-human`. (§1)
2. **Extend `CharacterIdEnum` to accept video character ids** as a strict part of the rename tarball's work. Without this, T5 cannot reference `rod` in any moment field. (§2)
3. **Rename the `passthrough` discriminator to `audioSource`.** Naming improvement per Rev 18 review; before the field hardens in shipped IR. (§3)
4. **Lock the voice-event-emission rule** to Case A only (moment's `audio.kind === "hold"`) for T5. Case C (moment's `audio.kind === "speech"` with `speaker === <video-id>`) is documented as expressible-via-Case-A; the schema accepts it after the rename per §2, but T5's emitter stays simple. (§4)
4.5. **Document the video-character naming convention** for the file-id and registry layer. Even with the cartoon renamed, future video characters need a consistent pattern. (§5)
5. **Add three pre-T5 verification greps** to Rev 17's §11.4 list, covering issues Rev 18 review found. (§6)

Items 1 and 2 are a single deliverable: a small maintenance tarball, `rename-rod-to-profrod`, shipping before T5. The other items are inline corrections to T5's spec.

---

## §1 The `rod` → `profrod` rename (pre-T5 maintenance tarball)

### §1.1 Why rename the cartoon, not the new video character

Rev 17 §1.4 used `rod` (cartoon, species `human`) and `rod-human` (new video, species `video-human`). The naming is awkward because it suggests Rod-the-cartoon is human, which he is (per his bible's species field) but also isn't (he's an illustrated character). Rev 18 review proposed using `-human` as a general convention; the operator correctly pointed out this only works for Rod — Mator is a robot, Quackster is a duck, and future video characters (Jens, guest appearances) don't have this double-identity problem.

The cleanest fix is to rename the cartoon to `profrod` (Prof Rod, the in-show name everyone already calls him), freeing the id `rod` for the human creator. This:

- **Matches the show's existing vocabulary.** Mator and Quackster already call him "Prof Rod" or just "Rod" — both work in-show, but for character ids, `profrod` is the unambiguous one for the cartoon and `rod` becomes the human.
- **Eliminates the awkward species field.** `profrod` is now a `cartoon-human` species (or `cartoon`, or just keeps `human` — see §1.5 below), and `rod` is `video-human`. The species values describe what the character *is*, not their relationship to another character.
- **Avoids inventing a convention that doesn't generalize.** There's no need for an `<id>-human` rule because no other character has this collision.
- **Reads naturally in episode YAML.** A moment with both characters reads `characters: [profrod, rod]` — the cartoon and the human, on screen together. Authors don't need to learn what `rod-human` means.

### §1.2 What the rename tarball does

The maintenance tarball is named `rename-rod-to-profrod`. It ships before T5 because every T5 file would have to be aware of `rod-human` vs `rod` ambiguity otherwise; doing the rename first lets T5 reference `rod` cleanly.

**Files the tarball touches** (this list is comprehensive — exhaustive grep recommended in §1.4):

1. **Character bible:** `content/definitions/characters/rod/` → `content/definitions/characters/profrod/`. Rename the directory; inside `bible.md`, change `characterId: rod` → `characterId: profrod` and update `displayName` to "Prof Rod" if not already.
2. **Voice config:** Inside `voice.yaml`, change `characterId: rod` → `characterId: profrod`.
3. **Relationships:** Inside `relationships.yaml`, change `characterId: rod` → `characterId: profrod`. Also update other characters' `relationships.yaml` files (`mator/relationships.yaml`, `quackster/relationships.yaml`) — their references to `rod` become `profrod`.
4. **Memory directory:** `content/definitions/characters/rod/memory/` moves with the rename; references to `rod` inside JSONL records' `characterId` or relationship fields get rewritten.
5. **Asset registry:** `packages/assets/src/characters/RodRegistry.ts` → `packages/assets/src/characters/ProfRodRegistry.ts` (and `RodTypes.ts` → `ProfRodTypes.ts`). The exported constant `ROD_ASSETS` → `PROFROD_ASSETS`, and the type `RodVariant` → `ProfRodVariant`. The asset SVG filenames (`rod-default.svg`, `rod-confused.svg`, etc.) can be left alone or renamed — leaving them alone reduces blast radius; renaming them increases consistency. Recommend leaving the SVG filenames untouched and only renaming the TypeScript surface, to minimize git churn on binary assets.
6. **resolveAsset dispatch:** `packages/comic-primitives/src/assetRegistry.ts` — wherever the dispatcher switches on character id to look up the right registry, change `case "rod"` → `case "profrod"`.
7. **`CharacterIdEnum` in content-collections.ts (line 407):** `z.enum(["mator", "rod", "quackster"])` → `z.enum(["mator", "profrod", "quackster"])`. (T5 will add `"rod"` back in this same tarball or in T5 itself per §2.)
8. **Every episode YAML referencing `rod`:** all references in `content/protocols/*.md` and `content/episodes/*.md` (or wherever moments live — confirm with `grep -rln "\\brod\\b" content/`). This is the bulk of the user-visible change.
9. **Any TypeScript code referencing `"rod"` as a string literal:** dispatchers, character-config lookups, hardcoded test fixtures, harness cases. Confirm with `grep -rn "\"rod\"\\|'rod'" packages/*/src/ 2>/dev/null | grep -v node_modules`.
10. **Memory cross-references:** Mator's and Quackster's `memory/ep-NNN.jsonl` files contain records about their interactions with Rod. Records with `relationshipId` linking to Rod or `characterId: "rod"` need rewriting.

### §1.3 Why this is its own tarball, not folded into T5

Three reasons:

- **Blast radius.** Items 1–10 above span ten distinct file types across four packages and the content directory. Bundling this with T5's video-overlay work means a single tarball mixing semantic-rename mechanics with new-feature mechanics. If the rename has a problem, it's hard to roll back without losing T5's work; if T5 has a problem, the rename should still ship.
- **Single responsibility.** The rename has nothing to do with video overlays mechanically — it's a contract-stability fix. The fact that T5 motivated noticing it is incidental. Keeping it separate makes the tarball reviewable.
- **Pre-T5 sequencing.** T5 needs the rename done first to reference `rod` (the video character) cleanly. Doing the rename inside T5 means T5's installer has to handle the rename plus the new feature, and the post-edit verification for both lives in one verify.sh. Splitting them lets each tarball verify its own concerns independently.

The rename tarball is **small in design** (single semantic change, no new architecture) but **broad in mechanical scope** (touches many files). That's exactly the shape that benefits from being its own focused deliverable.

### §1.4 The exhaustive grep before drafting the rename tarball

Before the next Claude drafts the `rename-rod-to-profrod` installer, they must run this grep set and confirm the inventory:

```bash
# Every reference to "rod" as a character id in source code
grep -rln '"rod"\|'\''rod'\''' packages/*/src/ 2>/dev/null | grep -v node_modules | grep -v '.bak'

# Every reference in content files
grep -rln '\brod\b' content/ 2>/dev/null

# Every reference in config files (Makefile, content-collections, package.json files)
grep -rln '\brod\b' Makefile content-collections.ts packages/*/package.json 2>/dev/null

# References in TypeScript files specifically
grep -rn '\brod\b' packages/*/src/**/*.{ts,tsx} 2>/dev/null | grep -v node_modules | grep -v '.bak'

# The asset registry files specifically
ls -la packages/assets/src/characters/Rod*.ts 2>/dev/null

# Bible directory
ls -la content/definitions/characters/rod/ 2>/dev/null

# Episode markdown that uses "rod" anywhere (likely many hits)
grep -rln '\brod\b' content/protocols/ content/episodes/ 2>/dev/null
```

The next Claude pastes the outputs and works through the inventory before writing a single line of the installer. This is Rev 15 §2 reconciliation applied to a rename. Skipping it means missing a reference and breaking compilation in a way that's annoying to debug.

**One real risk worth naming:** false positives. The string "rod" appears in many English words (`broad`, `productive`, `rod` as in fishing rod in some natural language comment, etc.). The greps above use `\brod\b` (word boundaries) but the next Claude should still eyeball the results before bulk-rewriting. Some references are likely to be incidental and need to stay as-is.

### §1.5 The species field for the renamed character

Rev 17 §1.4 said the existing character has `species: human`. After the rename:

- `profrod`'s species can stay `human` (he's a cartoon human teacher).
- `rod` (the new video character) gets `species: video-human`.

The decision is **don't change profrod's species**. The species field is open string; whatever's in the bible is what shipped. Touching it requires re-greping every place species is read or compared, and the only place T5 actually cares about species is the `video-human` vs `!== video-human` dispatcher split. `profrod`'s species value is irrelevant to dispatcher routing — the dispatcher routes on `species === "video-human"`, and `profrod`'s `species: human` correctly falls through to the image dispatcher.

If a future cleanup pass wants to rename `profrod`'s species from `human` to `cartoon-human` for semantic clarity, that's a follow-up. Not in this rename tarball, not in T5.

### §1.6 Rename tarball acceptance criteria

The rename tarball is done when:

1. `npm run typecheck` exits 0 across all workspaces.
2. `npm run lint:ci` exits 0 across all workspaces.
3. `make verify` exits 0.
4. **No grep hit for `\brod\b` exists in any content file or TypeScript source** except in (a) the new `rod-human` video character's bible (which doesn't exist yet — that's T5's concern), or (b) comments/docstrings where "rod" is an English word, not a character id.
5. The renamed character is still rendered correctly in a fixture episode that previously used the id `rod` (now updated to `profrod`). Visual confirmation in Remotion studio.
6. The `.sa-applied-tarballs.log` records the rename apply.

This must be green before T5 starts.

---

## §2 Extending `CharacterIdEnum` (part of the rename tarball)

### §2.1 Why this matters

`CharacterIdEnum` is `z.enum(["mator", "rod", "quackster"])`. After the rename in §1, it becomes `z.enum(["mator", "profrod", "quackster"])`. T5 needs to add `"rod"` (now the video character) — but the schema's strict enum refuses any new value.

This is the schema change Rev 17 missed. The grep the operator ran shows `CharacterIdEnum` is used in 8 places in content-collections.ts:

- Line 407: definition
- Line 444: `characters: z.array(CharacterIdEnum).min(1)` on protocol frontmatter
- Line 488: `character: CharacterIdEnum` in dialogue anchor schema
- Line 497: `id: CharacterIdEnum` in legacy character ref
- Line 508: `character: z.union([CharacterIdEnum, z.enum(["caption", "narrator"])])` in legacy dialogue
- Line 596: `speaker: CharacterIdEnum` in `AudioSpeechSchema`
- Line 603: `speaker: z.union([CharacterIdEnum, z.literal("narrator")])` in `AudioVoiceOnlySchema`
- Line 638: `id: CharacterIdEnum` in `MomentCharacterRefSchema`

The change is one line at the definition. The rest cascade through Zod inference.

### §2.2 What the change looks like

After the rename and the addition:

```typescript
// content-collections.ts line 407
const CharacterIdEnum = z.enum(["mator", "profrod", "quackster", "rod"]);
```

That's it. Every downstream use updates by inference.

**Important:** this change is part of the `rename-rod-to-profrod` tarball, not T5. The reasoning: the rename and the addition are *coupled* — without the addition, T5 cannot reference `rod` at all and the rename leaves a hole. Doing both in one tarball means the schema is contractually consistent at every commit. Doing the rename alone would leave the schema valid (just `["mator", "profrod", "quackster"]`); adding `rod` only makes sense once the rename has freed the id. So: rename + enum extension ship together as one focused tarball.

T5 then assumes `CharacterIdEnum` already accepts `rod` and writes against that.

### §2.3 What about future video characters (Jens, guests)?

When a video character Jens or a guest is added, `CharacterIdEnum` gets extended again with their ids. This is a real ongoing cost but it's the price of the strict enum, which catches typo'd references. The cost-vs-benefit trade is the same one §6 of Rev 16 names: strict typed validation is better than loose strings, even though each new character adds a one-line maintenance burden.

The convention-scaffolding generator from Rev 16 §6.2 Seam 3 should, when it ships, also offer to extend `CharacterIdEnum` when generating a new character. That makes the maintenance one less manual step.

### §2.4 The cross-collection refinement seam from Rev 17 §2.5

Rev 17 §2.5 introduced a `.superRefine(...)` on `MomentCharacterRefSchema` to validate the `variant` field against the appropriate registry when `species === "video-human"`. That refinement still belongs in T5 (not in the rename tarball) because it requires the `RodHumanRegistry` (T5's deliverable) to exist. After the rename, the refinement looks up `id: "rod"` and validates against `ROD_HUMAN_ASSETS` from the registry — the *file* is still named `RodHumanRegistry.ts` because it holds the human-counterpart variants of the *cartoon* Rod. See §5 for naming convention.

---

## §3 Renaming the `passthrough` discriminator to `audioSource`

### §3.1 Why rename

Rev 17 §1.5 introduces `passthrough: "video" | undefined` on `VoiceEventSchema`. The name describes the *plumbing* (audio bypasses synthesis) but not the *intent* (this speaker is a real recorded human). A future reader sees `passthrough: "video"` and has to learn what it means — the type is in their face but the concept isn't.

Rev 18 calls this out before the field hardens in shipped IR. Renames are essentially free now (the field doesn't exist yet) and prohibitive later (every consumer of the IR has to migrate).

### §3.2 The new shape

```typescript
// packages/episode-ir/src/schema.ts (VoiceEventSchema, line ~660 area)
export const VoiceEventSchema = z
  .object({
    ...audioEventBase,
    kind: z.literal("voice"),
    type: z.enum(["speech", "voiceOnly"]),
    speaker: z.string(),
    register: z.string(),
    text: z.string(),
    audioFile: z.string(),
    endMs: z.number().int().nonnegative(),
    durationMs: z.number().int().nonnegative(),
    wordTimings: z.array(WordTimingSchema),
    voiceVersion: z.number().int().nonnegative(),
    debug: VoiceEventDebugSchema.optional(),
    /**
     * The audio's provenance. `synth` (default, absent) means the audio
     * was synthesized by `05.6-synth` and aligned against the
     * synthesized output in `05.7-align`. `video` means the audio comes
     * from a video character's MP4 recording; `05.65-extract-video-
     * audio` extracts the audio track to a WAV before `05.7-align`
     * runs. Future provenances (motion-graphics, screen-recording)
     * extend this enum.
     */
    audioSource: z.enum(["video"]).optional(),
  })
  .strict();
```

Default behavior preserved: events without `audioSource` are synthesized. Events with `audioSource: "video"` route through the extraction stage and skip synth.

Note: `audioSource: "synth"` is *not* explicitly defaultable because Zod treats absence as the default in the existing IR. Adding `audioSource: "synth" | "video"` with `"synth"` as default would force every existing event to gain the field — a migration cost for no behavioral benefit. Keeping `audioSource` optional with `"video"` as the only meaningful value matches Rev 17's intent and the existing IR's optionality conventions.

### §3.3 Cascade

The rename cascades through:

- `05.6-synth.ts`: check `event.audioSource === "video"` (was `event.passthrough === "video"`) and return early.
- `05.65-extract-video-audio.ts`: filter for `event.audioSource === "video"` to find events needing extraction.
- `05-emit.ts`: when emitting a video character's VoiceEvent, set `audioSource: "video"` (was `passthrough: "video"`).
- T5's compiler stage extension docs and the `extractVideoAudio` debug block — the debug block stays named `extractVideoAudio` because that names the *operation* (extraction), not the *discriminator* (audioSource). The two are independent.

### §3.4 If the rename is contested

If the next Claude or the operator prefers a different name (`voiceSource`, `provenance`, `audioOrigin`, `mediaSource`), the rename is still the right move; just pick the name. The point is to lock the name *before* the field is in shipped IR. Once it's shipped, the migration cost dominates the naming bikeshed.

Rev 18's preference is `audioSource` because it pairs cleanly with the existing `audioFile` field and reads naturally as a noun phrase ("the audio's source is video"). Decide and proceed.

---

## §4 The voice-event-emission rule: Case A only for T5

### §4.1 The cases reviewed

Rev 17 §6.1 left the voice-event-emission rule as an open question. The cases are:

- **Case A:** Video character on stage, moment's `audio.kind === "hold"`. Standard case — the video character is the source of audio for the moment. ✓ Emit VoiceEvent with `audioSource: "video"`.
- **Case B:** Video character on stage, moment's `audio.kind === "speech"` with a *different* speaker. Other character is talking; video character is muted background presence. ✗ Don't emit a VoiceEvent for the video character; their MP4 still renders (with muted audio per §4.5 below).
- **Case C:** Video character on stage, moment's `audio.kind === "speech"` with `speaker === <this video character's id>`. The writer is explicitly declaring "this moment is the video character speaking, with the MP4 as the audio source." ✓ Emit VoiceEvent with `audioSource: "video"`, replacing the synthesized event the speech block would normally produce.
- **Case D:** Two video characters on stage, both have audio. Parallel-stream case. Deferred to Rev 19 design conversation.

### §4.2 The rule for T5

**T5 ships Case A only.** Specifically:

> Emit a `VoiceEvent` with `audioSource: "video"` for a video-species character on stage when the moment's `audio.kind === "hold"`.

Case B is handled by the absence of the rule firing — no VoiceEvent emitted, but the dispatcher still renders the video. The dispatcher must mute the `<OffthreadVideo>` in this case to prevent audio collision. See §4.5.

Case C is *expressible* — after the §2 rename and enum extension, the schema accepts `speaker: "rod"` in a speech block — but the T5 emitter doesn't implement it. Authors who want a moment where the video character is speaking write the moment as `audio.kind: hold` with the video character on stage. The visible effect is identical to Case C (the video plays, its audio is the soundtrack, captions appear), with one authoring difference: no explicit "speaker" declaration in the YAML.

### §4.3 Why Case A only

Three reasons:

- **Smaller surface to verify.** Case A's emitter rule is one branch in `05-emit.ts`. Case C requires reasoning about whether the speech block's `text` field gets discarded, whether the writer's explicit speaker declaration overrides the implicit one from the character's presence on stage, and what happens if `audio.text` is set but ASR returns different text. Each is a real authoring concern. Better to defer until real episodes need it.
- **Same authoring power.** Anything Case C expresses, Case A can express (write the moment as `audio.kind: hold`). The only loss is "explicit speaker declaration" — a small loss for the simplification gained.
- **Lower risk of `text`-field confusion.** Rev 17 §3.7's accessibility argument (ASR-derived text drives captions) needs Case A to be the canonical path. Case C would let a writer set `audio.text` to something, ASR to return something different, and the conflict resolution is ambiguous. With Case A only, there's no `audio.text` to conflict with — the moment is `hold`, no synthesized text was authored, ASR's transcript wins unambiguously.

### §4.4 Documenting Case A-only in T5's authoring docs

The constraint is invisible to authors unless documented. T5's README must include an "Authoring video characters" section explaining:

> To author a moment where a video character speaks, set the moment's `audio.kind` to `hold` and include the video character in `characters[]`. The video's audio plays as the moment's soundtrack; captions and bubbles are populated from automated speech recognition of the recorded audio.
>
> Multiple video characters in the same moment is not yet supported; pick one whose recording carries the audio for the moment.

That's the authoring contract for T5. Anything beyond it is Rev 19+ work.

### §4.5 The mute-when-not-speaking rule (Case B)

`<OffthreadVideo>` defaults to playing audio. For Case B (video character visible during another character's speech), the video must render muted. The dispatcher applies this:

```typescript
// VideoOverlayDispatcher inner ResolvedVideoOverlay
const isAudioSource = activeSpeaker === state.characterId;
return <VideoOverlay
  src={...}
  shape={...}
  kinematics={...}
  muted={!isAudioSource}
/>;
```

Where `activeSpeaker` comes from the same `getActiveSpeakerId(audioTimeline, tMs)` helper `CharacterDispatcher` uses (visible in the existing `CharacterDispatcher.tsx`). When the active speaker's id matches the video character, audio plays; otherwise, the video plays silently.

This handles Case B cleanly without requiring it to be a "case" in the emitter — the dispatcher just routes audio based on speaker identity.

---

## §5 Naming convention for video-character file IDs

### §5.1 The convention

With `profrod` (cartoon) and `rod` (video human) settled, future video characters follow the natural pattern: **the character id is just the person's name**. No suffix.

- `rod` — Rod (human, video)
- `jens` — Jens (human, video) when Jens is added
- `guest-alice` — Alice as a one-episode guest (still her name; the `guest-` prefix is optional but reasonable for short-term guests)

The species discriminator is `video-human` (or future `video-<type>` for non-human recorded subjects). The species and the id are independent: id is the character's identity, species is the renderer's discriminator.

### §5.2 The registry/file naming convention

Asset registries follow the existing convention (one file per character, named for the character):

- `packages/assets/src/characters/RodRegistry.ts` exporting `ROD_ASSETS: Record<RodVariant, string>` — for video character Rod.
- `packages/assets/src/characters/RodTypes.ts` exporting `RodVariant`.

**Wait — this collides with the renamed cartoon's registry.** After the rename in §1.2 item 5, the cartoon's registry is `ProfRodRegistry.ts` exporting `PROFROD_ASSETS`. The video character's registry is `RodRegistry.ts` exporting `ROD_ASSETS`. No name collision (Rod≠ProfRod), so this works.

But the *content* of the two registries differs structurally: `ProfRodRegistry.ts` maps to imported SVG URLs (webpack-bundled); `RodRegistry.ts` maps to publicDir-relative path strings (not imported, resolved at render time via `staticFile()`). The next Claude must not accidentally apply the wrong template — image registries import their assets; video registries store paths.

To reduce this risk, T5's `RodRegistry.ts` file should have a header comment that explicitly contrasts with the image-registry pattern:

```typescript
// packages/assets/src/characters/RodRegistry.ts
//
// VIDEO CHARACTER REGISTRY — paths only, no imports.
//
// Unlike image-character registries (e.g. ProfRodRegistry.ts), this
// registry's values are publicDir-relative path strings (passable to
// staticFile() at render time), NOT webpack-bundled imports. MP4
// recordings live at $SA_MEDIA_ROOT/recordings/rod/<variant>.mp4 via
// the link-media symlink and are too large to bundle.
//
// Adding a new variant: add the string to RodVariant union in
// RodTypes.ts, add the entry here. Drop the MP4 at the conventional
// path. See SOW Rev 18 §5.
//
// ============================================================================

import type { RodVariant } from "./RodTypes";

export const ROD_ASSETS: { [K in RodVariant]: string } = {
  default: "media/recordings/rod/default.mp4",
};
```

This header documents the structural difference inline and points back to the SOW for context.

### §5.3 Registry dispatcher extension

`packages/comic-primitives/src/assetRegistry.ts` already has `resolveAsset(id, variant)` dispatching to image registries. T5 adds `resolveVideoAsset(id, variant)` dispatching to video registries:

```typescript
import { ROD_ASSETS } from "@sa/assets/characters/RodRegistry";
import type { RodVariant } from "@sa/assets/characters/RodTypes";

// Returns a publicDir-relative path string. Caller wraps with
// staticFile() at the render boundary. Not framework-coupled — this
// function is importable from compiler stages that have no remotion
// dependency.
export function resolveVideoAsset(id: string, variant: string): string {
  switch (id) {
    case "rod":
      return ROD_ASSETS[variant as RodVariant];
    // Future video characters add cases here.
    default:
      throw new Error(`Unknown video character id: "${id}"`);
  }
}
```

The dispatcher is intentionally explicit (switch on id) rather than generic. The cost of one case per character is acceptable; the benefit is that adding a new character forces a deliberate edit here. The convention-scaffolding generator (Rev 16 §6.2 Seam 3) will add cases automatically when it ships.

---

## §6 Three additional verification greps before T5 ships

Rev 17 §11.4 listed eight greps to run before drafting T5. Rev 18 adds three more covering issues this review surfaced.

```bash
# 9. Confirm the rename tarball touched every reference. Run AFTER the rename
# applies, BEFORE T5 starts. Should return zero hits.
grep -rn '\brod\b' content/ packages/*/src/ 2>/dev/null | \
  grep -v node_modules | grep -v '.bak' | grep -v 'rod-' | \
  grep -v 'profrod'

# 10. Confirm CharacterIdEnum now includes "rod". After rename + extension,
# this should return the updated enum line.
grep -n 'CharacterIdEnum\s*=' content-collections.ts

# 11. Confirm Speechmatics adapter returns punctuated transcript text, not
# just word-array. Inspect the adapter's return shape to know whether
# event.text gets clean transcripts or just word.map(w=>w.word).join(" ").
grep -rn 'transcript\|fullText\|cleanText' packages/voice/src/ 2>/dev/null | \
  grep -v node_modules | head -20
cat packages/voice/src/adapters/*.ts 2>/dev/null | head -200
```

The third grep tests a real concern: if the Speechmatics adapter only exposes words (not a full punctuated transcript), then captions for video characters will be unpunctuated and casing-stripped. That's tolerable but worth knowing before T5 ships. If the adapter has a separate `transcript` field, use it for `event.text`; if not, the joined-words fallback applies and the limitation is documented.

---

## §7 Other Rev 17 review items (smaller polish)

### §7.1 The neutral-hold mechanism for VideoOverlay

Rev 17 §3.3 proposes `<OffthreadVideo playbackRate={0}>` as the simplest mechanism for the neutral-hold harness case, with `<Sequence from={0} durationInFrames={1}>` as fallback.

Rev 18 adds a third option that's worth trying first: **extract a still frame from the test fixture at build time and render `<Img src={...} />` for the neutral-hold case.** Reasoning:

- Pixel-deterministic. The neutral-hold case's purpose is regression detection via pixel-diff. A still PNG is byte-deterministic in a way a paused video is not (codec rendering can differ across machines or Remotion versions).
- Decouples neutral-hold testing from `<OffthreadVideo>` behavior. If we ever upgrade Remotion and the playback semantics change, the still-frame case is unaffected.
- Easy to generate. ffmpeg can extract the first frame: `ffmpeg -i test-video-1s.mp4 -vframes 1 test-video-1s-frame0.png`.

The cost: one more build step. The benefit: cleaner test isolation.

For T5: try `playbackRate={0}` first as Rev 17 said. If it works visually in studio, ship it. If it has any flakiness (frame timing, audio cutoff, render-vs-preview difference), fall back to the still-frame approach. Either is acceptable; record which one shipped in the T5 README.

### §7.2 The `frameCaption: null` suppression mechanism

Rev 17 §2.4 step 3 mentions `frameCaption: null` as the mechanism to suppress per-moment caption display for video characters. Rev 18 verification: `frameCaption` in the existing moment schema is the *frame chrome caption* (the title bar at the bottom of the panel), not the speech bubble or speech caption derived from the voice event.

The actual suppression mechanism for speech-derived captions is **not directly exposed** in the current moment schema. Authors who want a video character's recorded audio to play silently (e.g. ambient noise, not speech) without showing captions would have to set the moment's `audio.kind: hold` (which T5's Case A rule emits a VoiceEvent for) and... that's where it gets ambiguous.

For T5, the honest answer is: **caption suppression for video-character speech is not separately controllable.** If a video character is on stage and the moment is `hold`, ASR runs on the MP4 audio and captions display. Authors who want silent ambient video either:
- Author the moment with the video character not as a speaking presence (but as some future b-roll species, which Rev 19 will design), or
- Live with the captions for now.

This is a real authoring constraint that should be documented in T5's authoring section. It's not blocking T5 — most production use cases for video characters will be speaking presences, where captions are wanted.

The cleaner fix is a moment-level flag like `audio: { kind: hold, suppressCaptions: true }` or a character-ref-level flag like `characters: [{ id: "rod", silent: true }]`. Either is a small future enhancement. Not in T5.

### §7.3 Memory cross-reference rewriting in the rename tarball

The rename tarball (§1.2 item 10) needs to rewrite memory JSONL records referencing the old `rod` id. This is mechanical (sed or jq through every line of every JSONL file) but error-prone for files that mix character-id references with cross-character relationship ids.

For safety: the rename installer's verify.sh must include a check that no JSONL file under `content/definitions/characters/*/memory/` contains a literal `"rod"` string in any field — only `"profrod"`. If the verify finds a stale reference, fail loud; do not auto-fix.

---

## §8 The updated tarball sequence for T5

Rev 17 had T5 as the next tarball. Rev 18 inserts the rename ahead:

```
[next] rename-rod-to-profrod                pending (this SOW, §1 + §2)
T5     phase-e1-video-overlay               pending (after rename)
[follow-up] convention-scaffolding-generator     pending (within 3 of T5)
[follow-up] convention-variant-coverage-invariant pending (within 5 of T5)
T6     phase-e2-paper-anchor                pending
...
```

The rename tarball is small but binding — T5 cannot start until it ships.

---

## §9 Acceptance criteria for the rename tarball + T5

### §9.1 `rename-rod-to-profrod` acceptance

Per §1.6 above.

### §9.2 T5 acceptance (revised from Rev 17 §4)

T5 is done when, **after the rename tarball is applied:**

1. `npm run typecheck` exits 0 for every workspace T5 touches.
2. `npm run lint:ci` exits 0 for every workspace T5 touches.
3. `make viz-discovery-audit` exits 0 with `VideoOverlay` discovered via its `.discovery.md`.
4. `make verify` exits 0.
5. The harness case `video-overlay/default` renders in Remotion studio: test fixture visible inside circle cutout, sticker treatment applied, entrance kinematics running, audio playing.
6. The harness case `video-overlay/neutral-hold` renders the test fixture's first frame statically (no animation). (Mechanism per §7.1: `playbackRate={0}` if it works, else still-frame fallback.)
7. A fixture episode `fixture-rod-video.md` referencing `rod` (the video character, post-rename) renders end-to-end with:
   - Rod visible as a circle-cutout video overlay
   - ASR-derived transcript appearing as speech-bubble + caption text synchronized to his speech (word-level timing within ±1 frame).
   - If MP4 is absent and `--allow-placeholders` is set: W-level warning, event dropped, render proceeds.
   - If MP4 is absent without the flag: E-level error, compile fails.
8. Adding a variant to `RodTypes.ts` without adding the registry entry produces a typecheck error.
9. Referencing a non-existent rod variant in episode YAML produces a content-collections build error citing the registry's known variants (Seam 1 verification).
10. Compiling an episode with a rod reference but missing MP4 fails E-level by default; `--allow-placeholders` downgrades it to W-level (Seam 2 verification).
11. T5 README contains "Runtime reconciliation" section per Rev 15 §2.
12. `.sa-applied-tarballs.log` has T5's apply breadcrumb.
13. **Authoring documentation in T5 README explains the Case A-only rule** for video character speech moments. Multi-video-character authoring is documented as not-yet-supported.

Items 5–10 and 13 are live-machine checks per Rev 15 §5.

---

## §10 Open items (carry-forward from Rev 17 + new)

From Rev 17:
1. **Multiple video characters per moment** (Case D from §4.1) — still deferred to Rev 19 design conversation. Schema technically accepts multiple video characters in `characters[]` after the rename + enum extension; emitter only handles one at a time.
2. **05.65-extract-video-audio cache invalidation** when MP4 metadata changes — same status as Rev 17 §6.2.

New in Rev 18:
3. **Voice.yaml optionality for video species** (carried from Rev 16 §10.7) — T5 still ships the structural-only voice.yaml workaround for the new `rod` video character. A future cleanup makes `voice` optional in `CharacterDefinitionSchema` when species is in a video category. Schedule: convenience-driven, no hard deadline.
4. **`frameCaption` for caption suppression** (§7.2) — not the right mechanism for video-character caption suppression. Future enhancement: explicit `suppressCaptions` flag on audio block or character ref. Not in T5.
5. **Speechmatics transcript shape** (§6 grep 11) — to be confirmed by next-Claude grep before T5 finalizes the `event.text` population logic.
6. **The `audioSource` name itself** (§3) — confirmed before T5 packages. If the next Claude or operator prefers a different name, lock it in writing here before code is written.

---

## §11 Summary for the next Claude

The state of things, after Rev 18:

**Pre-T5 deliverable: `rename-rod-to-profrod` maintenance tarball.**
- Rename existing `rod` (cartoon) → `profrod`.
- Extend `CharacterIdEnum` to add `rod` (the new video character id).
- All references across content, source, registries, memory updated.
- Acceptance per §1.6.

**T5 deliverable: `phase-e1-video-overlay`**
- All architecture per Rev 16 §§1–8 (read first).
- All payload corrections per Rev 17 §§1–6 (read second).
- All Rev 18 amendments (read third):
  - `audioSource` is the discriminator name (not `passthrough`).
  - Voice-event-emission rule is Case A only.
  - Mute-when-not-speaking handled at dispatcher level (§4.5).
  - Naming convention per §5.
  - Still-frame fallback for neutral-hold per §7.1.
  - Authoring documentation in README per §9.2 item 13.

**Order of operations:**
1. Read Revs 16, 17, 18 in that order. ~45 minutes total.
2. Run the §6 greps (plus the original Rev 17 §11.4 list).
3. Draft `rename-rod-to-profrod` installer.
4. Apply rename tarball, verify per §1.6.
5. Draft T5 file set (no tarball yet) per Rev 17 §2 corrected by Rev 18.
6. Operator runs tsc/lint/studio on draft. Iterate.
7. Once clean, package T5 as tarball per Rev 13 §13.
8. After T5 ships, schedule follow-ups per Rev 16 §6.3.

---

*End of Rev 18.*

**Authorship note.** Rev 18 was authored after Rev 17 surfaced both a clean technical fix (the rename) and an open question (voice-event-emission rule) that needed final lock-in. The rename idea originated with the operator — "rename the cartoon to profrod, the human is just rod" — and is the right call because no other character has this double-identity problem. The discriminator rename to `audioSource` is a smaller polish but worth locking before shipped IR hardens.

**Carry-forward note.** Revs 13–17 conventions all stand except where Rev 18 amends them. Rev 16 is the canonical "why" for T5's architecture; Rev 17 is the corrected "what to write"; Rev 18 is the final tightening before any code is written. If a future revision needs to revisit T5, all three are required reading.

# SOW Rev 19 — T5 final spec, post-rename state lock, lessons codified

**Revision date:** 2026-05-30
**Supersedes:** Revs 13–18 in full for T5 and forward. This revision is self-contained.
**Audience:** A fresh Claude session opening this with no prior context. Everything material is here.

---

## §0 How to read this revision

If you are the next Claude opening this with no prior context, this is the only SOW you need to read. Prior revisions (13–18) are archived; their content is incorporated here where still authoritative, dropped where superseded, and corrected where wrong.

Read §1 through §5 in order before doing anything else (~30 minutes). §1 orients you; §2 records project state; §3 is the lessons learned from recent maintenance; §4 locks in architectural facts; §5 is T5's architectural reasoning. After those, read §9 (verification greps) and §10 (acceptance criteria), then §6 (T5 payload spec) is what you actually build.

§7, §8, §11–§14 are reference material. Consult as needed.

When in doubt, ask the operator. The cost of asking is one round-trip; the cost of guessing is another regression tarball.

---

## §1 Glossary

These terms recur throughout. Defined once here.

- **Character.** A persistent identity in the show. Defined by four files under `content/definitions/characters/<id>/`: `bible.md`, `voice.yaml`, `relationships.yaml`, and a `memory/` directory of JSONL records. The bible's frontmatter includes an open-string `species` field that discriminates render type.
- **Variant.** A pose, action, or state of a character. For image characters, a variant resolves to one SVG (e.g. `mator/confused.svg`). For video characters, a variant resolves to one MP4 (e.g. `rod/explaining-attention.mp4`). A clip is one variant of a video character.
- **Species.** The render-type discriminator. Open string. Existing species in shipped characters: `robot` (Mator), `human` (Prof Rod), and a duck-species for Quackster. T5 introduces `video-human` for the new video character Rod. The dispatcher routes on `species === "video-human"` specifically; other values fall through to the image dispatcher.
- **Episode IR.** The intermediate representation produced by the episode-compiler from a moment-format markdown file. Lives in `@sa/episode-ir`. Carries `moments`, `stageTimeline`, `audioTimeline`. Renderers consume the IR, never the raw markdown.
- **Moment.** A single beat in an episode. Has audio (`speech | voiceOnly | hold`), characters[], visual settings, optional music/sfx/effects. Schema in `content-collections.ts`.
- **Stage timeline.** Event stream that drives staging: `characterEntrance`, `characterExit`, `characterVariant`, `characterPosition`, `characterAction`. Produced by the compiler. Consumed by the character dispatcher and T5's new video overlay dispatcher.
- **Dispatcher.** A Remotion-side React component that subscribes to one IR track and renders the corresponding visuals. `CharacterDispatcher` (image characters), `BubbleDispatcher` (speech bubbles), `CaptionsDispatcher` (subtitles), and after T5, `VideoOverlayDispatcher`.
- **Kinematics.** The motion-state object built per character per frame: offset, scale, rotation, smear, idle modulation. Exported from `@sa/comic-primitives` as a type plus a chain of pure functions. T5 reuses the chain identically for video characters.
- **Registry.** A TypeScript file mapping a character's variant union to asset URLs (image) or paths (video). Example: `packages/assets/src/characters/MatorRegistry.ts`. T5 introduces the same pattern for video characters.
- **Sticker treatment.** The Paper-Mario-style chrome: white border + hard shadow + slight deterministic z-rotation. Implemented by `@sa/comic-primitives/StickerWrapper.tsx`. Wraps every character and prop. T5 wraps `<OffthreadVideo>` in it too.
- **`$SA_MEDIA_ROOT`.** The operator's external media vault, symlinked into `packages/assets/public/media/` by `make link-media`. Holds recorded video/audio too large to ship in-repo.
- **`staticFile()`.** Remotion's API for resolving a path under the publicDir (`packages/assets/public/`) to a URL the renderer can load.
- **Brand-component layer.** The React-component family `RemotionMator`, `RemotionRod`, `RemotionQuackster` in `@sa/render-remotion`. Naming is parallel and stable — `RemotionRod` stays `RemotionRod` even though the cartoon character is `profrod`. See §4 for why.

---

## §2 Project state — what's shipped, what's next

**Phase A through E completed tarballs (chronological):**

```
T1   chassis                              ✓ shipped
T2   text-overlays                        ✓ shipped
T3   furniture                            ✓ shipped
T4   notation                             ✓ shipped
T7   phase-e3-diagram-framework           ✓ shipped
T8   phase-e4-matrix-diagram              ✓ shipped
```

**Pre-T5 maintenance (chronological per `.sa-applied-tarballs.log`):**

```
tokens-consolidate-fix                                    (pre-T8)
notation-eslint-fix                                       (pre-T8)
render-remotion-exports-fix                               (post-T8)
diagram-neutral-hold-fix                                  (post-T8)
diagram-startframe-optional                               (post-T8)
rename-rod-to-profrod-and-consolidate-character-ids       (Rev 18 §1)
rename-rod-to-profrod-brand-and-consumers                 (follow-up)
episode-ir-subpath-import-fix                             (follow-up)
remove-dead-render-remotion-character-renderer            (follow-up)
episode-ir-type-binding-fix                               (follow-up)
comic-cover-character-id-and-ensemble-stage-fix           (follow-up)
ensemble-stage-cast-restore-and-disable                   (follow-up)
remotion-rod-and-assets-barrel-fix                        (follow-up)
profrod-final-data-and-comment-sweep                      (follow-up)
```

The cartoon character previously known as `rod` is now `profrod`. The id `rod` is now reserved for T5's new video character. `CharacterId` is single-sourced from `@sa/episode-ir/constants` as `CHARACTER_IDS = ["mator", "profrod", "quackster", "rod"] as const`, with `rendering-types.ts` and `core/types.ts` re-exporting via `import type + export type`.

**Tactical workaround still in force:** `packages/render-diagnostics/package.json` `lint:ci` runs with `NODE_OPTIONS='--max-old-space-size=6144'` to dodge the typescript-eslint eager-Program-loading OOM. To be reverted in T16.

**Next tarball: T5** (`phase-e1-video-overlay`), the subject of this SOW.

**Remaining roster:**

```
T5    phase-e1-video-overlay                    next (this SOW)
T6    phase-e2-paper-anchor                     pending (independent of T5)
T9    phase-e5-point-cloud-diagram              pending
T10   code-block                                pending (Rev 12 detailed design)
T11   phase-e6-sequence-diagram                 pending
T12   phase-e7-graph-diagram                    pending
T13   probability-distribution                  pending
T14   phase-e-compile-integration               pending
T15   Phase F TermBindingLimb                   pending
T16   phase-z-lint-modernize                    pending

Follow-up tarballs scheduled by T5:
- convention-scaffolding-generator         (within 3 tarballs of T5)
- convention-variant-coverage-invariant    (within 5 tarballs of T5)
```

---

## §3 Lessons codified from the rename saga

The cartoon rename was specified as one maintenance tarball in Rev 18. It shipped as eight. The reasons are concrete and the lessons generalize. Read this section before drafting any future tarball that touches multiple files.

### §3.1 Grep-first discipline is binding

**Before drafting any tarball that renames a symbol or touches a convention across multiple files, run a root-level exhaustive grep and inventory every hit by hand.**

The original rename tarball used a manifest of 6 episode files and a regex set that handled inline-bracket YAML (`characters: [rod]`). Production files used at least eight other shapes that didn't match:

- Block-list YAML (`characters:\n  - rod`)
- Double-quoted inline arrays (`characters: ["mator", "rod", "quackster"]`)
- Scalar fields with optional list-item prefix (`speaker: rod`, `  - character: "rod"`)
- `coverPoses` map keys (`  rod: "default"`)
- `afterDialogue` inline objects (`afterDialogue: { character: "rod", index: 0 }`)
- Body prose (`Rod walks the timeout pattern`)
- Stale comments (`# rod is declared so we satisfy E104`)
- Character-id strings in TypeScript code comments

Each of these surfaced as a separate follow-up tarball when the build broke. The cost of running a 30-second grep up front would have surfaced all eight before drafting.

**The required grep set for any rename of an identifier `<id>` is:**

```bash
# Every reference as a word-boundary-anchored identifier
grep -rln "\b<id>\b" content/ packages/*/src/ Makefile content-collections.ts 2>/dev/null \
  | grep -v node_modules | grep -v '\.bak'

# Every reference as a quoted string literal (case-sensitive)
grep -rn "\"<id>\"\\|'<id>'" packages/*/src/ 2>/dev/null \
  | grep -v node_modules | grep -v '\.bak'

# Every reference in markdown content
grep -rn "\b<id>\b" content/ 2>/dev/null

# Asset registries and bibles
ls -la packages/assets/src/characters/*<Id>*.ts 2>/dev/null
ls -la content/definitions/characters/<id>/ 2>/dev/null
```

Paste outputs into the session before writing a single line of the installer. Each hit gets categorized:

- **In scope** — symbol is the thing being renamed, must change.
- **Naming-coincident** — string appears but isn't the target (real emails, archetype rule names, English prose). Leave alone.
- **Intentionally preserved** — historical comments, generated `dist/` artifacts. Leave alone.

If the categorization is wrong, surface it before drafting. **A SOW based on incomplete grep is a SOW that will spawn 3-8 follow-up tarballs.**

### §3.2 When ESLint and TypeScript disagree, trust TypeScript

ESLint's `@typescript-eslint/no-unnecessary-type-assertion` rule uses a heuristic that doesn't fully model TypeScript's function-component prop variance. The rule will flag casts as unnecessary that TypeScript actually requires for type-safety.

**Pattern:** TypeScript reports TS2322 when a cast is removed. Add the cast back, then add `// eslint-disable-next-line @typescript-eslint/no-unnecessary-type-assertion -- TS2322: <reason>`.

The `--` syntax is ESLint's standard for inline justifications. Always include the TypeScript error code and a one-sentence reason; future maintainers thank you.

**Concrete example seen during maintenance:**

```typescript
const CHARACTER_COMPONENTS: Record<string, CharacterRenderer> = {
  // eslint-disable-next-line @typescript-eslint/no-unnecessary-type-assertion -- TS2322: FC variance — FC<MatorVariant> cannot be stored as FC<string> without the cast; ESLint's heuristic gives a false positive here.
  mator: RemotionMator as unknown as CharacterRenderer,
  // ... same for each
};
```

### §3.3 Function-component prop types are contravariant on inputs

`FC<MatorVariant>` is **not** assignable to `FC<string>`. The caller of an `FC<string>` could pass any string; the actual `FC<MatorVariant>` would reject most of them. This is correct strict TypeScript behavior; it's also a common source of cast confusion in dispatcher-pattern code.

The runtime-safe pattern when storing differently-typed components in a registry: cast through `unknown` at the registry boundary, then re-narrow at the render boundary with a guard (`toMatorVariant`, `toProfRodVariant`, etc.). The cast is the type-system bridge; the guard is the runtime safety net.

### §3.4 `export type { X } from "..."` does not bind X locally

If a file uses `export type { CharacterId } from "@sa/episode-ir/constants"` but also references `CharacterId` *within the file* (e.g. as a field type on a local interface), TypeScript reports TS2552 "Cannot find name 'CharacterId'". The re-export passes the type through; it does not bring the name into local scope.

The correct pattern when a file both re-exports and uses a type:

```typescript
import type { CharacterId } from "@sa/episode-ir/constants";
export type { CharacterId };

// Now CharacterId is bound locally:
interface MyInterface {
  characterId: CharacterId;
}
```

### §3.5 Bare-specifier ESM imports in content-collections.ts go through native Node ESM

`content-collections.ts` is loaded by Node's native ESM resolver, not by TypeScript's bundler resolver. Bare-specifier imports without explicit subpaths can fail at runtime even when tsc passes.

The fix: use subpath imports for cross-package references. `@sa/episode-ir/constants` works; `@sa/episode-ir` may not. The `exports` map in the target package's `package.json` must declare the subpath.

### §3.6 Regex `\b` after `"` doesn't match — use `(?!\w)` lookahead

`\b` is a word/non-word boundary. The character `"` is non-word; the character after it (the start of the captured content) may or may not be a word character. Trying to match `\b"rod"\b` in regex won't work because there's no boundary between `"` (non-word) and the inside of the string. Use `(?!\w|-)` lookahead negatives instead when you need to anchor.

Concretely, for matching the string `rod` inside a quoted YAML value:

```python
# WRONG — won't match
re.sub(r'"\brod\b"', '"profrod"', text)

# RIGHT — use lookaheads
re.sub(r'"rod"(?!\w)', '"profrod"', text)
```

### §3.7 Idempotency requires negative lookbehind for repeating substitutions

If a tarball must be safe to re-run (and per Rev 13 §13 it must), substitutions that look like `Rod → Prof Rod` need protection against running twice and producing `Prof Prof Rod`. Use negative lookbehind:

```python
re.sub(r'(?<!Prof )\bRod\b', 'Prof Rod', text)
```

Same principle applies to other prefix-prepending substitutions. The general rule: **for any substitution `A → B` where `B` contains `A` as a suffix, use negative lookbehind matching B's prefix**.

### §3.8 Fixtures must mirror production shapes

The original rename's regex was tested against a slim synthetic fixture that used only inline-bracket YAML. The production files used eight other shapes. Lesson: **when testing a regex-driven tarball, build the fixture from a verbatim extract of the production file, not from a mental model.**

The discipline this codifies for any future tarball that uses regex against real files:

1. Pick the most complex real file you'll touch.
2. Copy its content verbatim into the test fixture.
3. Run the regex set against it.
4. Confirm POST state has zero residual matches via a clean negative-space check (e.g. `grep -c '\bold-id\b' file` should return 0).

This applies to renames, refactors, and any tarball whose POST sentinel can be expressed as "no remaining references to X."

---

## §4 Architectural facts now locked

These were settled during the rename saga. Document them so future Claudes don't re-litigate.

### §4.1 CharacterId source-of-truth

`@sa/episode-ir/constants` exports the canonical list:

```typescript
// packages/episode-ir/src/constants.ts
export const CHARACTER_IDS = ["mator", "profrod", "quackster", "rod"] as const;
export type CharacterId = (typeof CHARACTER_IDS)[number];
```

Files that need to use the type locally re-export via the `import type + export type` two-step:

```typescript
// packages/comic-primitives/src/rendering-types.ts
import type { CharacterId } from "@sa/episode-ir/constants";
export type { CharacterId };
```

Files that only forward the type without local use can use a single-line re-export:

```typescript
export type { CharacterId } from "@sa/episode-ir/constants";
```

Adding a new character id requires only editing `CHARACTER_IDS`. Every downstream `CharacterId` resolves automatically.

`CharacterIdEnum` in `content-collections.ts` mirrors the same list as a Zod enum — that's the validation-layer source-of-truth. The two lists must stay in sync; the convention-scaffolding generator (Seam 3) will enforce this when it ships.

### §4.2 Naming layers are independent

The codebase has three layers of "Rod-related" naming, each with its own conventions and lifecycle. Mixing them is the most common confusion.

**Character-id-noun layer.** The character's id in the IR and bibles. Renamed: `rod` (was the cartoon) → `profrod`. The id `rod` is now reserved for T5's video character. Asset registries follow this layer: `ProfRodRegistry.ts` (cartoon), `RodRegistry.ts` (video, T5 ships). Symbol names follow this layer: `PROFROD_ASSETS`, `ROD_ASSETS`, `ProfRodVariant`, `RodVariant`.

**Brand-component layer.** The React-component family in `@sa/render-remotion`: `RemotionMator`, `RemotionRod`, `RemotionQuackster`. Naming is parallel and stable — **`RemotionRod` (the component) stays named `RemotionRod` even though the character it renders is `profrod`.** Reason: the naming pattern is "Remotion<RoleNoun>", which is independent of any specific character's id. Renaming `RemotionRod → RemotionProfRod` would ripple to four consumer files for zero functional gain.

**Webcam-scene layer.** Files under `packages/office-hours-scenes/`: `scene-02-rod-full.tsx`, `scene-03-rod-question.tsx`, etc. These are Ecamm webcam scenes featuring Rod-the-human — the producer of the show, not a character in it. **Out of scope for any character-rename work.** Separate from T5's video-character work (which uses video clips of Rod as a character, not webcam tiles for production).

**Implication for T5:** when creating files for the new video character, the character-id layer uses `rod` (id, registry exports). The brand-component layer is unaffected (no `RemotionRod` change needed; T5 doesn't add a Remotion component for the video character — it uses `<OffthreadVideo>` inside `VideoOverlay` instead). The webcam-scene layer is completely separate.

### §4.3 Archetype rule names use unrenamed ids

Linting archetypes have flavor names that look like character references but aren't:

- W008 `sage-rod` — "the sage character's rod" archetype rule
- L011 `suggest-rod-three-things` — a lint rule about a three-things suggestion pattern

These are rule names, not character ids. They were intentionally not renamed during the cartoon rename. If you find a similar pattern in the future (a rule name that mentions a character id), default to leaving it unchanged unless the rule itself genuinely no longer applies.

### §4.4 SVG filenames under `packages/assets/src/assets/rod/` deliberately kept

The cartoon's SVG asset files were not renamed during the rename saga because the binary churn was prohibitive and the filenames are referenced only by the registry, which now imports them under `ProfRodRegistry.ts` exports. The path-strings inside the registry still say `rod-default.svg`, `rod-confused.svg`, etc. This is fine and intentional. Don't "fix" it unless there's a concrete reason.

### §4.5 ProfRodRegistry.ts and ProfRodTypes.ts comments referencing the rename are intentional

Both files have header comments noting that the cartoon character was renamed from `rod` to `profrod` and that the SVG filenames were deliberately kept. These are historical-trail comments for future grep-archaeology. Don't remove them.

### §4.6 Real email addresses are not character references

Several emails in `apps/web/` reference `rod@dreamhuggers.com` and `rod@profrod.ai`. These are real email addresses for Rod-the-human. Out of scope for any character-rename work.

---

## §5 T5 architecture (the "why")

T5 introduces video-character support to the episode rendering pipeline. The new character id `rod` — freed by the cartoon rename — represents Rod-the-human as a *character* in the show: real-actor video footage composited as an overlay layer, audio extracted from the MP4 and aligned to the same dialogue timing the rest of the pipeline uses.

This section is the architectural reasoning. §6 is the concrete file list to build.

### §5.1 Video overlays are characters

The natural temptation is to add a parallel `videoOverlays[]` IR track. This is wrong. Once you ask "how does an author position a video overlay, give it an entrance, walk it from one position to another, exit it" — every answer is identical to the still-image character vocabulary. Position, size, entrance, exit, walk-between-positions — same fields, same semantics, same dispatcher patterns.

Duplicating the vocabulary into a parallel track means two ways to express the same thing, two dispatchers re-implementing the same kinematics chain, and an authoring agent (T15) that has to choose between them.

**Correct framing:** video overlays are characters. They use the existing `characters[]` array, the existing per-moment ref shape, the existing stage timeline events. They differ from still-image characters only in what gets rendered at the render leaf — `<OffthreadVideo>` instead of `<img>`.

The discriminator is the existing `species` field on the character bible. New species `video-human` for recorded humans (Rod, future guests). The dispatcher routes on `species === "video-human"` specifically; characters with any other species fall through to the existing `CharacterDispatcher`.

### §5.2 A clip is a variant, not a character

Rod-the-human is one character whether he records one clip or fifty. Each clip is one variant of that character — the same way `mator/confused` is a variant of Mator. The variant field, which today carries pose names for image characters, carries clip names for video characters. Open-string field, no schema change.

In an episode YAML, a video character is referenced exactly the same way a still-image character is:

```yaml
characters:
  - id: rod
    variant: explaining-attention
    position: bottom-right
    size: md
    action: speaking
```

The `variant` field name didn't change semantics; it's still "which version of this character." The implementation just dispatches to MP4 lookup instead of SVG lookup based on species.

### §5.3 The StagedRenderable contract

Both dispatchers (`CharacterDispatcher` and the new `VideoOverlayDispatcher`) need the same per-character per-frame staging vocabulary: resolved character state, frame timing, canvas geometry, active-speaker context, lip-sync data. T5 lifts this into a shared interface:

```typescript
// packages/comic-episodes/src/dispatchers/types.ts (NEW FILE)
export interface ResolvedStagedRenderableProps {
  state: ResolvedCharacterState;
  tMs: number;
  fps: number;
  canvasWidth: number;
  canvasHeight: number;
  aspectRatio: AspectRatio;
  isActiveSpeaker: boolean;
  hasActiveSpeaker: boolean;
  wordTimings: WordTimingEntry[];
  charIndex: number;
}
```

Location matters: the file lives in `comic-episodes/src/dispatchers/` because `comic-episodes` depends on `comic-primitives` (not the reverse), and the type imports `ResolvedCharacterState` from `comic-episodes/src/timeline/characterStates.ts`. Putting it in `comic-primitives` would create a dependency cycle.

The contract codifies a general rule binding on all future staging work: **shared contracts, not shared implementations.** When a new render leaf needs to participate in character staging, it implements `ResolvedStagedRenderableProps` and mounts as its own dispatcher. The kinematics chain — pure functions exported from `@sa/comic-primitives` (`computeEntranceKinematics`, `applyExitKinematics`, etc.) — is reused identically.

### §5.4 The kinematics chain

`CharacterDispatcher`'s inner `ResolvedCharacter` runs a fixed sequence per character per frame:

1. Compute `inProgress`, `outProgress`, `settleTimeSec` from IR event timestamps.
2. Resolve active variant (lip-sync, blink, switch progress) — **image-only**.
3. Build base `Kinematics` via `computeEntranceKinematics(...)`.
4. Apply exit kinematics via `applyExitKinematics(...)`.
5. Apply destination motion (walk-between-positions).
6. Apply idle modulation (breathing, lip-sync-aware).
7. Apply smear scale during variant switches — **image-only**.
8. Resolve `assetSrc`, `posStyle`, `yAnchor`.
9. Render `<CharacterRenderer>`.

`VideoOverlayDispatcher`'s inner `ResolvedVideoOverlay` does steps 1, 3, 4, 5, 6, 8 identically (calling the same exported pure functions), skips 2 and 7 (variant-switch is meaningless for video — videos play through, they don't swap frames), then at step 9 renders `<VideoOverlay>` instead.

### §5.5 The audioSource discriminator

Video characters' audio comes from their MP4 recording, not from synthesis. But captions, bubbles, and term-binding all consume `wordTimings` from the IR's `audioTimeline`. We want them to keep working unchanged.

**Decision:** video characters emit a `VoiceEvent` like any other speaker, with `audioFile` pointing at the MP4. A new compile stage extracts the MP4's audio track to a WAV ahead of the existing alignment stage; ASR then runs unmodified.

The disambiguation field is `audioSource` on `VoiceEventSchema`:

```typescript
audioSource: z.enum(["video"]).optional()
```

Convention:
- `audioSource` absent → standard synthesis path (Rime in `05.6-synth`, audio bytes from disk in `05.7-align`).
- `audioSource: "video"` → skip Rime in `05.6-synth`, extract MP4 audio to WAV in new stage `05.65-extract-video-audio`, then `05.7-align` runs against the WAV.

The name `audioSource` (not `passthrough`, considered earlier) was locked because it pairs cleanly with the existing `audioFile` field and reads naturally as a noun phrase. Future audio provenances (motion-graphics, screen-recording) extend the enum.

The separation of stages (extraction at 05.65, alignment at 05.7) keeps single-responsibility: alignment takes bytes-on-disk and produces timings; extraction takes MP4 paths and produces WAV bytes-on-disk. Coupling them into one stage would mix concerns.

### §5.6 ASR-derived text drives video-character captions

Speechmatics returns both per-word timings AND a full transcript. After alignment, the transcript becomes `event.text`. Captions and bubbles render this transcript exactly like any other speech moment — viewers see Rod's words as subtitles/bubbles synchronized to his on-camera speech, with the same word-level highlighting (T4 term-binding) that applies to synthesized speech.

This is accessibility-by-default. Video speakers are first-class captioned characters. Writers can suppress per-moment via `frameCaption: null` if a specific moment shouldn't display the transcript.

### §5.7 The voice-event-emission rule (Case A only for T5)

The natural cases for when to emit a `VoiceEvent` for a video character on stage:

- **Case A:** Moment's `audio.kind === "hold"`. Video character is the source of audio. ✓ Emit `VoiceEvent` with `audioSource: "video"`.
- **Case B:** Moment's `audio.kind === "speech"` with a *different* speaker. ✗ Don't emit. Video plays muted.
- **Case C:** Moment's `audio.kind === "speech"` with `speaker === <this video character's id>`. Explicit declaration that this video character is speaking. Not implemented in T5.
- **Case D:** Two video characters on stage with audio. Parallel-stream. Deferred.

**T5 ships Case A only.** Authors who want a moment where the video character speaks set `audio.kind: hold` and include the video character in `characters[]`. The visible effect is identical to Case C; the only authoring difference is no explicit speaker declaration.

Reasons for Case A only:
- Smaller surface to verify.
- Same authoring power (Case A expresses everything Case C would).
- Lower risk of `audio.text`/ASR transcript conflict.

Case B is handled by absence of the rule firing — no VoiceEvent emitted, but the dispatcher still renders the video. The dispatcher mutes the `<OffthreadVideo>` when the character is not the active speaker (see §6 for the mute logic).

### §5.8 Sticker policy is not a primitive concern

T5's video overlay is a render mechanism, not a moment type. Whether a clip is recognition (Rod-talking-head) or pedagogy (Motion-Canvas explainer) is the *content's* role, not the *primitive's*. The primitive does not enforce sticker policy. Every video overlay gets the sticker treatment because every character in the show does — it's how the show looks.

### §5.9 Registry pattern for video characters

Image registries import their SVGs (webpack bundles them at build time):

```typescript
import matorDefault from "../assets/mator/default.svg";
export const MATOR_ASSETS: Record<MatorVariant, string> = {
  default: matorDefault,
  // ...
};
```

Video registries store path strings (MP4s live in `$SA_MEDIA_ROOT`, too large to bundle, served by Remotion's `staticFile()` at render time):

```typescript
import type { RodVariant } from "./RodTypes";
export const ROD_ASSETS: { [K in RodVariant]: string } = {
  default: "media/recordings/rod/default.mp4",
  // future variants...
};
```

T5 ships `resolveVideoAsset(id, variant)` sibling to the existing `resolveAsset` in `comic-primitives/src/assetRegistry.ts`. Explicit switch on character id; one case per character. The convention-scaffolding generator (follow-up tarball) will add cases automatically.

The header comment of `RodRegistry.ts` must contrast explicitly with image-registry conventions, so a future maintainer doesn't accidentally apply the wrong template:

```typescript
// packages/assets/src/characters/RodRegistry.ts
//
// VIDEO CHARACTER REGISTRY — paths only, no imports.
//
// Unlike image-character registries (e.g. ProfRodRegistry.ts), values
// here are publicDir-relative path strings (passable to staticFile()
// at render time), NOT webpack-bundled imports. MP4s live at
// $SA_MEDIA_ROOT/recordings/rod/<variant>.mp4 via link-media.
```

### §5.10 Species enrichment on ResolvedCharacterState

For dispatcher routing to be O(1), `species` must live on `ResolvedCharacterState`. It does not today. The change flows:

1. Add `species: string` to `ResolvedCharacterState` in `characterStates.ts`.
2. Add `species: z.string()` to `CharacterEntranceEventSchema` in `episode-ir/src/schema.ts`.
3. Populate `species` in `applyEntrance` from `ev.species`.
4. Populate `species` in `05-emit.ts` when constructing entrance events, reading from the resolved character definition (which `05-emit` already loads).

This is the only IR-schema change T5 ships at the schema level besides `audioSource` and the `extractVideoAudio` debug block.

---

## §6 T5 payload spec (the "what to write")

This section is the concrete deliverables list. Build against it.

### §6.1 New files

**Under `packages/episode-visuals/src/overlays/`:**

- `VideoOverlay.tsx` — Renders `<OffthreadVideo>` inside a CSS clip-path container inside `<StickerWrapper>`. Kinematics applied via CSS transform on the outermost element. Props derived from `ResolvedStagedRenderableProps` plus `src`, `shape`, `muted`. Implements `staticHold` short-circuit (see §6.7).
- `SafeVideo.tsx` — Null-safe `<OffthreadVideo>` per the `SafeAudio` template. Returns null on falsy `src`. Used by `VideoOverlay` for placeholder path.
- `VideoOverlay.discovery.md` — Four required H2 sections (What it is / When to use / Params / Composes with). This is the audit's registration; no manifest update needed.
- `__harness__/cases/video-overlay/default.tsx` — Animated case referencing `staticFile("media/test-fixtures/test-video-1s.mp4")`. Entrance + hold + exit kinematics with a `circle` cutout.
- `__harness__/cases/video-overlay/neutral-hold.tsx` — Static first frame. See §6.7.

No barrel re-export (per §11.2 isolation guard). Consumers import from subpath.

**Under `packages/comic-episodes/src/dispatchers/`:**

- `types.ts` — Exports `ResolvedStagedRenderableProps`. Shape per §5.3.
- `VideoOverlayDispatcher.tsx` — Mirrors `CharacterDispatcher.tsx` structurally. Filters `characterStatesAt()` output by `state.species === "video-human"`. Inner `ResolvedVideoOverlay` runs the kinematics chain (steps 1, 3, 4, 5, 6, 8 from §5.4), renders `<VideoOverlay>` at the leaf. Computes `isAudioSource = activeSpeaker === state.characterId`, passes `muted={!isAudioSource}` to `<VideoOverlay>`.

**Under `packages/comic-primitives/src/`:**

- Extend `assetRegistry.ts` with sibling `resolveVideoAsset(id: string, variant: string): string`. Returns a publicDir-relative path string; caller wraps with `staticFile()`. Imports `ROD_ASSETS` from `@sa/assets/characters/RodRegistry`.

**Under `packages/assets/src/characters/`:**

- `RodTypes.ts` — Exports `RodVariant` union. Initial value: `"default"`.
- `RodRegistry.ts` — Exports `ROD_ASSETS: Record<RodVariant, string>`. Initial entry: `default: "media/recordings/rod/default.mp4"`. Header comment per §5.9.

**Under `packages/episode-compiler/src/stages/`:**

- `05.65-extract-video-audio.ts` — New compile stage. Walks `audioTimeline` for `VoiceEvent` with `audioSource: "video"`. Resolves `event.audioFile` (MP4 path) under `$SA_MEDIA_ROOT`. Hashes MP4 bytes (sha256). Cache path: `$SA_MEDIA_ROOT/.narrative-cache/video-audio/<sha>.wav`. On miss: `ffmpeg -i <mp4> -ac 1 -ar 16000 -f wav <sha>.wav` (mono 16kHz for Speechmatics). On success: rewrites `event.audioFile` to the WAV path. Records `event.debug.extractVideoAudio = { provider: "ffmpeg", ms, cacheHit, sourcePath, extractedPath }`. Errors fail E-level unless `--allow-placeholders` is set (then W-level + event dropped).

**Under `content/definitions/characters/rod/`:**

- `bible.md` — Frontmatter (`characterId: rod`, `species: video-human`, `role: teacher`, `voicePalette: per-character`) + prose introducing Rod-the-human as the on-camera counterpart character.
- `voice.yaml` — Structural-only config. `vendor: rime`, `voiceId: "video-passthrough"`, `modelId: "video-passthrough"`, `speedAlpha: 1.0`, `registers: {}`, `referenceLines: []`. Comment: "Video-passthrough character. voice.yaml is structurally required by schema but never consumed — audio comes from the MP4 recordings, not synthesis."
- `relationships.yaml` — `characterId: rod`, `relationships: {}`.
- `memory/README.md` — Empty placeholder, mirrors `mator/memory/README.md`.

### §6.2 IR schema additions

**Under `packages/episode-ir/src/schema.ts`:**

**Change 1 — `audioSource` on `VoiceEventSchema`** (around line 660):

```typescript
export const VoiceEventSchema = z
  .object({
    ...audioEventBase,
    kind: z.literal("voice"),
    type: z.enum(["speech", "voiceOnly"]),
    speaker: z.string(),
    register: z.string(),
    text: z.string(),
    audioFile: z.string(),
    endMs: z.number().int().nonnegative(),
    durationMs: z.number().int().nonnegative(),
    wordTimings: z.array(WordTimingSchema),
    voiceVersion: z.number().int().nonnegative(),
    debug: VoiceEventDebugSchema.optional(),
    /**
     * The audio's provenance. Absent (default) means synthesized by
     * 05.6-synth and aligned against the synthesized output in 05.7-
     * align. `"video"` means the audio comes from a video character's
     * MP4 recording; 05.65-extract-video-audio extracts the audio
     * track to a WAV before 05.7-align runs. Future provenances
     * (motion-graphics, screen-recording) extend this enum.
     */
    audioSource: z.enum(["video"]).optional(),
  })
  .strict();
```

**Change 2 — `species` on `CharacterEntranceEventSchema`** (around line 456):

```typescript
export const CharacterEntranceEventSchema = z
  .object({
    ...stageEventBase,
    kind: z.literal("characterEntrance"),
    characterId: z.string(),
    variant: z.string(),
    species: z.string(),                          // ← NEW
    position: PositionSchema,
    size: SizeSchema,
    flip: z.boolean(),
    durationMs: z.number().int().nonnegative(),
    panelSlot: z.enum(["left", "right"]).optional(),
  })
  .strict();
```

**Change 3 — `extractVideoAudio` block in `VoiceEventDebugSchema`:**

```typescript
extractVideoAudio: z
  .object({
    provider: z.string(),                         // always "ffmpeg" for now
    ms: z.number().int().nonnegative(),
    cacheHit: z.boolean(),
    sourcePath: z.string(),
    extractedPath: z.string(),
  })
  .strict()
  .optional(),
```

No new top-level fields on `CompiledEpisode`. No `videoCharacterTimings` map. Video word timings ride on `VoiceEvent.wordTimings` like any other speaker's.

### §6.3 ResolvedCharacterState + applyEntrance changes

**Under `packages/comic-episodes/src/timeline/characterStates.ts`:**

Add `species: string` to `ResolvedCharacterState` (around line 27). Populate in `applyEntrance` (around line 108) from `ev.species`.

### §6.4 05-emit.ts changes

**Under `packages/episode-compiler/src/stages/05-emit.ts`:**

1. **`emitCharacterEntrance`** — populate `species: c.species`. The `ResolvedCharacter` shape gets a `species: string` field (added to `ResolvedCharacterSchema` in `episode-ir` and to the resolver in `04-resolve.ts`). Source: character bible frontmatter, loaded by content-collections, threaded through validation → resolution → emission.

2. **Emit `VoiceEvent` for video-human characters.** When a moment has a character with `species: "video-human"` and the moment's audio block is `kind: hold`, emit a synthetic `VoiceEvent` with:
   - `speaker = character.id` (e.g. `"rod"`)
   - `type = "speech"`
   - `audioFile = resolveVideoAsset(character.id, character.variant)` — the MP4 path
   - `audioSource = "video"`
   - `text = ""` initially (populated by 05.7-align from ASR transcript)
   - `durationMs = 0` initially (populated by 05.7-align)
   - `wordTimings = []` initially (populated by 05.7-align)
   - `register = "default"` (structurally required, unused for video)
   - All other fields per existing VoiceEvent shape.

### §6.5 05.6-synth.ts changes

At the top of `processOneEvent`, check `event.audioSource === "video"` and return early with outcome `"skip"`. Synth never runs against video-source events.

### §6.6 05-materialize.ts changes

Insert `runExtractVideoAudioStage` between synth (05.6) and align (05.7) in `runMaterializationStages`. Add `extractVideoAudio` to `MaterializeResult` stats. Add `skipExtractVideoAudio?: boolean` to `MaterializeOptions`.

### §6.7 Content-collections changes

**Under `content-collections.ts`:**

Add optional `videoShape` to `MomentCharacterRefSchema`:

```typescript
videoShape: z
  .enum(["rect", "rounded-rect", "circle", "hexagon", "sticker-card-tilted"])
  .optional(),
```

Add a `.superRefine(...)` to validate variant against the registry when the character is video-human:

```typescript
.superRefine(async (ref, ctx) => {
  const bible = /* read from the characters collection */;
  if (bible?.frontmatter.species !== "video-human") return;

  // Runtime import. Switch to codegen when ≥3 video characters exist.
  const { ROD_ASSETS } = await import("@sa/assets/characters/RodRegistry");
  if (ref.id === "rod" && !(ref.variant in ROD_ASSETS)) {
    ctx.addIssue({
      code: z.ZodIssueCode.custom,
      message: `Unknown rod variant "${ref.variant}". Available: ${Object.keys(ROD_ASSETS).join(", ")}`,
      path: ["variant"],
    });
  }
  // Future video characters: add their registry imports + checks here.
});
```

This is Seam 1 (TypeScript-variant-union enforcement). Cross-collection lookup uses content-collections' standard reference resolution.

### §6.8 Compiler CLI flag

**Under `packages/episode-compiler/src/cli.ts`:**

Add `--allow-placeholders` to `processBooleanArg`. In `util/options.ts`, add `allowPlaceholders: boolean` (default false) to `CompilerOptions`. Thread into `MaterializeOptions` so `05.65-extract-video-audio` reads it.

Behavior:
- Default (unset): missing MP4 = E-level error, compile fails.
- `--allow-placeholders`: missing MP4 = W-level warning, event dropped from further processing.

### §6.9 EpisodeComposition mount

**Under `packages/comic-episodes/src/EpisodeComposition.tsx`:**

Add `<VideoOverlayDispatcher>` inside `<CameraDispatcher>`, after `<CharacterDispatcher>` and before `<SfxTextDispatcher>`. Same prop set as `<CharacterDispatcher>` (stageTimeline, audioTimeline, tMs, fps, canvasWidth, canvasHeight, aspectRatio).

### §6.10 Makefile

Extend `link-media` to scaffold `$SA_MEDIA_ROOT/recordings/` and `$SA_MEDIA_ROOT/test-fixtures/`. Add `$SA_MEDIA_ROOT/.narrative-cache/video-audio/` to cache directories created on first run.

### §6.11 Test fixture

Operator generates ahead of T5 development:

```bash
mkdir -p "$SA_MEDIA_ROOT/test-fixtures"
ffmpeg -f lavfi -i "testsrc=duration=1:size=320x240:rate=30" \
       -f lavfi -i "sine=frequency=440:duration=1" \
       -c:v libx264 -pix_fmt yuv420p -c:a aac \
       "$SA_MEDIA_ROOT/test-fixtures/test-video-1s.mp4"
```

T5's installer pre-flight checks for this file and emits the ffmpeg command if absent. The fixture is operator-generated, not committed.

### §6.12 Neutral-hold mechanism

For `__harness__/cases/video-overlay/neutral-hold.tsx`, try options in order:

1. **`<OffthreadVideo playbackRate={0}>`** — simplest. Try first.
2. **`<Sequence from={0} durationInFrames={1}>` wrapping the video** — fallback if `playbackRate={0}` has flakiness.
3. **Build-time first-frame PNG extraction** — pixel-deterministic ultimate fallback. `ffmpeg -i test-video-1s.mp4 -vframes 1 test-video-1s-frame0.png`, render via `<Img>`.

Record which mechanism shipped in the T5 README.

### §6.13 The mute-when-not-speaking rule

`<OffthreadVideo>` plays audio by default. In `VideoOverlayDispatcher`, compute and pass:

```typescript
const isAudioSource = activeSpeaker === state.characterId;
return <VideoOverlay
  src={...}
  shape={...}
  kinematics={...}
  muted={!isAudioSource}
/>;
```

Where `activeSpeaker` comes from `getActiveSpeakerId(audioTimeline, tMs)`. Same helper `CharacterDispatcher` uses for its own active-speaker handling. When a video character is on stage during another character's speech moment, the video plays silently.

---

## §7 Convention enforcement discipline

This is the meta-discipline binding T5 and every future tarball.

**General principle:** conventions encoded in documentation rot; conventions encoded in types and compile errors do not. Where a convention exists, it must be enforceable at the earliest possible boundary. The order of preference, strongest to weakest:

1. TypeScript types
2. Zod parse
3. Compile-stage check
4. Runtime assertion
5. Documentation

**A tarball that introduces a convention without an enforcement seam at one of the top four levels is incomplete.**

### §7.1 The four seams T5 demonstrates

**Seam 1 — TypeScript variant union** (T5 ships):
`RodVariant` union is the gate. Adding `"new-clip"` to the union without adding the registry entry is a typecheck error. Content-collections' `.superRefine` (§6.7) makes referencing a non-existent variant in episode YAML a build-time error.

**Seam 2 — E-level missing-file enforcement** (T5 ships):
`05.65-extract-video-audio` checks MP4 existence on disk. Missing = E-level error = compile fails = CI fails. Escape: `--allow-placeholders` for in-progress authoring.

**Seam 3 — Scaffolding generator** (follow-up tarball `convention-scaffolding-generator`, within 3 of T5):
A `make new-video-variant CHARACTER=<id> VARIANT=<id>` target that adds the variant to the union, adds the registry entry, creates the directory under `$SA_MEDIA_ROOT/recordings/`, writes a `.placeholder` marker, and prints the next-step command.

**Seam 4 — Variant coverage invariant** (follow-up tarball `convention-variant-coverage-invariant`, within 5 of T5):
A `make verify-variant-coverage` check that walks every episode, collects every `(characterId, variant)` reference, asserts each has a registry entry and each registry entry's path resolves to a file.

### §7.2 The rule for T6 onward

Every tarball that introduces a convention is responsible for its own enforcement seam. Tarballs that only document a convention without enforcement are incomplete and must schedule the follow-up before shipping. The author of the tarball owns the follow-up scheduling.

---

## §8 Installer convention

T5 ships as a **file set first**, not a tarball. The next Claude drafts files, hands them to the operator, operator runs `tsc`/`lint:ci`/`make viz-discovery-audit` and visually verifies the harness case in Remotion studio. Iterate until clean. Only then is the file set packaged as a tarball.

This is the discipline that emerged from the T8 bug tail and was reinforced by the rename saga. Fast iteration on file content; tarball as the stable artifact.

When the tarball is built, it follows the Rev 13 §13 contract verbatim:

1. `#!/usr/bin/env bash` + `set -euo pipefail` + `IFS=$' \t\n'`.
2. Color helpers with non-TTY fallback.
3. `--check` (dry-run), `--help`, no flag = apply.
4. Repo root via `BASH_SOURCE` resolution.
5. Phase 0 pre-flight checks every expected file present; fails loud if repo is in an unexpected state.
6. Tool checks (perl, python3 if used). Python helpers ship as `payload/lib/*.py` files invoked positionally — **no heredocs inside command substitutions** (bash 3.2 issue).
7. One phase per substantive change. Each phase: POST sentinel → SKIP; PRE marker → APPLY; neither → FAIL loud.
8. `.bak` on first touch only. Test `[ ! -f "$F.bak" ]` before `cp -p`.
9. Atomic writes via `perl -i -0777 -pe` or temp+mv.
10. Post-edit verification in each phase.
11. Manual-application phase prints absolute paths to any `payload/patches/NN-*.md` flagged MANUAL.
12. verify phase runs `payload/verify.sh`.
13. Cleanup phase writes `.sa-applied-tarballs.log` breadcrumb.
14. macOS bash-3.2 safe.

### §8.1 Conventions from the rename saga

**Idempotency check pattern:**

```python
# In edits.py:
at_post = bool(re.search(post_sentinel, text))
has_pre = bool(re.search(pre_marker, text))

if at_post and not has_pre:
    return PhaseResult(name, PhaseStatus.SKIP, [f"skip (already at POST): {rel}"])
if not has_pre:
    return PhaseResult(name, PhaseStatus.FAIL, [f"PRE marker not found"])
```

POST and PRE checks are independent. Re-running a tarball whose phases all reach SKIP is the proof of idempotency.

**Tarball file set under `payload/`:**

```
payload/
├── README.md                 # purpose, usage, rollback
├── install.sh                # bash shim that finds repo root + invokes apply.py
├── verify.sh                 # bash shim that invokes verify.py
└── lib/
    ├── apply.py              # phase driver; breadcrumb append on success
    ├── edits.py              # phase implementations
    └── verify.py             # POST sentinel checker
```

Both bash shims: `set -euo pipefail`, `find_repo_root()` walks parents looking for `content-collections.ts`, `exec python3 $PAYLOAD_DIR/lib/{apply,verify}.py --repo-root --payload-dir [--check]`.

Tarball-final form: `tar czf <name>.tar.gz <name>/ --exclude='__pycache__' --exclude='*.pyc' --exclude='*.bak'`.

---

## §9 Pre-T5 verification greps

Before drafting a single T5 file, run these greps and paste outputs into the session.

### §9.1 Confirm starting state

```bash
# Confirm the rename is complete — should return zero hits except known-OK
grep -rn '\brod\b' content/ packages/*/src/ 2>/dev/null \
  | grep -v node_modules | grep -v '\.bak' \
  | grep -v 'characters/rod/' \
  | grep -v 'rod-pointing\|rod-typing\|rod-poking\|rod-thumbs-up\|rod-mouth' \
  | grep -v 'sage-rod\|suggest-rod-three-things' \
  | grep -v 'office-hours-scenes' \
  | grep -v 'rod@'

# Confirm CHARACTER_IDS includes "rod"
grep -n 'CHARACTER_IDS' packages/episode-ir/src/constants.ts
```

The first should be empty or show only intentional naming-coincident hits. The second should show `["mator", "profrod", "quackster", "rod"]`.

### §9.2 Confirm scaffolding exists

```bash
# T1 scaffolding for overlays/
ls packages/episode-visuals/src/overlays/
cat packages/episode-visuals/src/overlays/README.md

# Harness frame
ls packages/episode-visuals/src/__harness__/
```

### §9.3 Confirm reference implementations

```bash
# CharacterDispatcher current shape — the model to mirror
cat packages/comic-episodes/src/dispatchers/CharacterDispatcher.tsx

# Where ResolvedCharacterState lives + how applyEntrance works
grep -n 'interface ResolvedCharacterState\|function applyEntrance' \
  packages/comic-episodes/src/timeline/characterStates.ts

# CharacterEntranceEventSchema shape
sed -n '440,490p' packages/episode-ir/src/schema.ts

# resolveAsset implementation — to decide how to extend
cat packages/comic-primitives/src/assetRegistry.ts

# SafeAudio template — to mirror for SafeVideo
cat packages/render-remotion/src/SafeAudio.tsx

# StickerWrapper props — to confirm shape
cat packages/comic-primitives/src/StickerWrapper.tsx

# EpisodeComposition mount point
grep -n 'CameraDispatcher\|CharacterDispatcher' \
  packages/comic-episodes/src/EpisodeComposition.tsx

# 05-emit.ts where CharacterEntranceEvent is constructed
grep -n 'CharacterEntranceEvent\|characterEntrance' \
  packages/episode-compiler/src/stages/05-emit.ts

# Speechmatics adapter — confirm transcript-vs-words shape
cat packages/voice/src/adapters/asr-speechmatics.ts
grep -rn 'transcript\|fullText\|cleanText' packages/voice/src/ 2>/dev/null | head -20
```

Paste outputs. Confirm each external symbol T5 will use. Do not skip — the T8 bug tail and the rename saga both demonstrated this is the cheapest way to avoid follow-up tarballs.

### §9.4 Confirm test fixture

```bash
ls "$SA_MEDIA_ROOT/test-fixtures/test-video-1s.mp4"
```

If absent, run the ffmpeg command from §6.11 *before* starting code work. The harness depends on this file.

---

## §10 Acceptance criteria

T5 is done when:

1. `npm run typecheck` exits 0 for every workspace T5 touches.
2. `npm run lint:ci` exits 0 for every workspace T5 touches.
3. `make viz-discovery-audit` exits 0 with `VideoOverlay` discovered via its `.discovery.md`.
4. `make verify` exits 0.
5. Harness case `video-overlay/default` renders in Remotion studio: test fixture visible inside circle cutout, sticker treatment applied, entrance kinematics running, audio playing.
6. Harness case `video-overlay/neutral-hold` renders the test fixture's first frame statically (no animation).
7. A fixture episode `fixture-rod-video.md` referencing `rod` renders end-to-end with:
   - Rod visible as a circle-cutout video overlay
   - ASR-derived transcript appears as speech-bubble + caption text synchronized to his speech (word-level timing within ±1 frame)
   - MP4 absent with `--allow-placeholders` → W-level warning, event dropped, render proceeds
   - MP4 absent without flag → E-level error
8. Adding a variant to `RodTypes.ts` without adding the registry entry produces a typecheck error.
9. Referencing a non-existent rod variant in episode YAML produces a content-collections build error citing registry's known variants (Seam 1 verification).
10. Compiling an episode with a rod reference but missing MP4 fails E-level by default; `--allow-placeholders` downgrades to W-level (Seam 2 verification).
11. T5 README contains a "Runtime reconciliation" section listing every `@sa/*` and external symbol the payload imports plus its confirmed source location.
12. T5 README contains an "Authoring video characters" section explaining the Case A-only rule for video character speech moments. Multi-video-character authoring documented as not-yet-supported.
13. `.sa-applied-tarballs.log` has T5's apply breadcrumb.

Items 5–10 and 12 are live-machine checks. The operator runs them on their workstation and reports back before T5 is declared done. Sandbox smoke tests cannot substitute.

---

## §11 What T5 explicitly does NOT touch

A Claude facing T5 might be tempted. Don't.

- **`@sa/comic-primitives/StickerWrapper.tsx`** — consumed, not modified. T5 wraps `<OffthreadVideo>` inside it; doesn't change its internals.
- **`@sa/comic-primitives/CharacterRenderer.tsx`** — untouched. T5 ships a separate `VideoOverlay` leaf for video species.
- **The image-character registries** (`MatorRegistry`, `ProfRodRegistry`, `QuacksterRegistry`) — untouched. T5 only adds `RodRegistry` and `RodTypes`.
- **`VoiceDispatcher`** — untouched. Video audio plays via `<OffthreadVideo>`, not synthesis.
- **`BubbleDispatcher`** / **`CaptionsDispatcher`** — untouched. They read `audioTimeline.wordTimings` which is now populated by `05.7-align` for video characters too.
- **`05.5-translate.ts`** — untouched. Video characters have no source text to translate.
- **`05.8-retime.ts`** — untouched. Already walks all voice events including those whose duration was set by 05.7-align.
- **The brand-component layer** (`RemotionMator`, `RemotionRod`, `RemotionQuackster`) — untouched. Video characters do not get a new `RemotionXxx` brand component; they use `<OffthreadVideo>` inside `VideoOverlay`.
- **`office-hours-scenes/*`** — untouched. Separate domain (webcam scenes for show production, not character video clips in episodes).
- **Archetype rule names** (W008 `sage-rod`, L011 `suggest-rod-three-things`) — untouched. Linting flavor names, not character references.
- **The `videoOverlays[]` parallel-track design** from older revisions — abandoned. Do not implement.

---

## §12 Open items and follow-ups

### §12.1 Follow-up tarballs scheduled by T5

- **`convention-scaffolding-generator`** — within 3 tarballs of T5. Per §7.1 Seam 3.
- **`convention-variant-coverage-invariant`** — within 5 tarballs of T5. Per §7.1 Seam 4.

### §12.2 Deferred design conversations

1. **Multiple video characters per moment** (Case D from §5.7) — parallel-stream design. Deferred to a future revision design conversation.
2. **`05.65-extract-video-audio` cache invalidation when MP4 metadata changes** — current design hashes MP4 bytes; metadata-only changes cause unnecessary cache misses. Tolerable for now.
3. **Voice.yaml optionality for video species** — T5 ships structural-only voice.yaml for `rod`. A future cleanup makes `voice.yaml` optional in `CharacterDefinitionSchema` when species is in a video category.
4. **`frameCaption` is not the right mechanism for caption suppression** — current schema lacks an explicit `suppressCaptions` flag on audio block or character ref. Future enhancement.
5. **Speechmatics transcript-vs-words shape** — confirmed by §9.3 grep before T5 finalizes `event.text` population logic.
6. **Generated variant-union Zod refinement** — switch from runtime-import in the `.superRefine` to build-time codegen when ≥3 video characters exist.
7. **IR-level `nextStep[]` field** — structured "what's missing" data the IR manifest carries, surfacing through tooling. Strongest form of convention enforcement. Affects T15's manager-agent consumption; deferred.

### §12.3 Tracked hygiene items

- **`@sa/render-diagnostics` lint OOM workaround** — `NODE_OPTIONS='--max-old-space-size=6144'` still in force. Reverted in T16.
- **`bun.lockb` deletion** — if still present after the rename saga, confirm with operator.
- **ESLint stale-reference grep** — low-priority hygiene.

---

## §13 Roster snapshot

```
T1   chassis                              ✓ shipped
T2   text-overlays                        ✓ shipped
T3   furniture                            ✓ shipped
T4   notation                             ✓ shipped
T5   phase-e1-video-overlay               next (this SOW)
T6   phase-e2-paper-anchor                pending (independent of T5)
T7   phase-e3-diagram-framework           ✓ shipped
T8   phase-e4-matrix-diagram              ✓ shipped
T9   phase-e5-point-cloud-diagram         pending
T10  code-block                           pending
T11  phase-e6-sequence-diagram            pending
T12  phase-e7-graph-diagram               pending
T13  probability-distribution             pending
T14  phase-e-compile-integration          pending
T15  Phase F TermBindingLimb              pending
T16  phase-z-lint-modernize               pending

Maintenance shipped (consolidated):
- tokens-consolidate-fix
- notation-eslint-fix
- render-remotion-exports-fix
- diagram-neutral-hold-fix
- diagram-startframe-optional
- rename-rod-to-profrod-and-consolidate-character-ids (+ 7 follow-ups)

Follow-ups scheduled by T5:
- convention-scaffolding-generator        (within 3 of T5)
- convention-variant-coverage-invariant   (within 5 of T5)
```

---

## §14 Session-handoff instructions

When you open this SOW with no prior context:

1. Read §1 (glossary) and §2 (project state). Five minutes.
2. Read §3 (lessons), §4 (architectural facts), §5 (T5 architecture). Twenty minutes.
3. Run `cat .sa-applied-tarballs.log` to confirm what's actually been applied. Cross-reference §2's "shipped" list. If they disagree, stop and ask the operator.
4. Run `make verify` to confirm the repo is green. If it isn't, fix that before adding to a broken state.
5. Run every grep in §9. Paste outputs into the session. Confirm each external symbol T5 will use against the grep evidence. **Binding.**
6. Confirm the test fixture exists per §9.4. If absent, run the ffmpeg command from §6.11 before starting code work.
7. Start drafting T5 per §6. **File set first, no tarball.** Hand the file set to the operator. They run `tsc`, `lint:ci`, `make viz-discovery-audit` against the files. They visually verify the harness case in Remotion studio. Iterate until clean. Then and only then, package as a tarball per §8.
8. The tarball's README has a "Runtime reconciliation" section listing every `@sa/*` symbol and its source location.
9. After the tarball ships and verify is green, schedule the follow-up tarballs per §12.1.

If any step produces ambiguity this SOW doesn't resolve, **ask the operator before guessing.** The session that produced this SOW followed years of "guess wrong, follow-up tarball" cycles. The discipline now is: when in doubt, ask. Cost of asking: one round-trip. Cost of guessing: 3-8 follow-up tarballs.

---

*End of Rev 19.*

**Authorship note.** Rev 19 is a self-contained consolidation written after the cartoon rename saga (8 follow-up tarballs) demonstrated that the layered-revisions pattern (Rev 16 + Rev 17 + Rev 18) had stretched past its usefulness. A future Claude reading Revs 13–18 in sequence had to load ~45 minutes of context across four overlapping documents. Rev 19 collapses everything still authoritative into one document; superseded content is dropped, contested decisions are locked, hard-won lessons are codified.

**Carry-forward note.** Revs 13–18 are archived. Their reasoning lives here where preserved, was dropped where superseded, and was corrected where wrong. If a future revision needs to revisit T5, Rev 19 is the canonical starting point. If a future revision needs to understand *why* a particular decision was made and the reasoning isn't in Rev 19, the archived revisions remain available as historical record — but they should not be required reading for ongoing work.

**Discipline note.** The grep-first principle in §3.1 is the most important paragraph in this document. The single hour spent running exhaustive root-level greps before drafting a rename SOW saves 3-8 follow-up tarballs in regression cleanup. This is not a suggestion. It is the lesson the rename saga proved.

# SOW Rev 20 — T5 `phase-e1-video-overlay`, corrected & executable

**Revision date:** 2026-05-30
**Supersedes:** Rev 19 in full for T5 and forward. Self-contained.
**Audience:** A fresh Claude session opening this with no prior context.

---

## §0 What changed from Rev 19, and why

Rev 19 was written before anyone read the surrounding code against the T5 plan. A
grep-and-read pass over the actual repo (`02-validate`, `04-resolve`, `05-emit`,
`05.6-synth`, `05.7-align`, `05.8-retime`, `orchestrator`, `content-collections.ts`,
the dispatchers, the studio character schemas, the harness, and the asset registries)
turned up **five places where Rev 19 asserted behaviour the code does not implement.**
Rev 20 corrects them and locks the resolution of each. The corrections are not cosmetic —
two of them blocked acceptance criterion 7 entirely.

The corrected items, each detailed in the body:

1. **`event.text` is never populated from ASR.** Rev 19 §5.6 said "the transcript becomes
   `event.text`." It does not. `ASRProvider.align()` returns `{ durationSec, wordTimings }`
   with **no transcript**, and `05.7-align.applyAlignment()` writes `durationMs`/`endMs`/
   `wordTimings` but never `text`. Resolution: §5.6 / §6.6.
2. **No bubble is emitted for a hold moment.** Rev 19 §11 said bubbles "just work" for video
   because they read `wordTimings`. But `05-emit.buildBubbleEvents()` only emits a `bubble`
   stage event when `m.audio.kind === "speech" | "voiceOnly"`, and `BubbleDispatcher` renders
   `event.text` (using `wordTimings` only for the *reveal fraction*). A Case-A moment is
   `hold`, so no bubble and no text. Resolution: §5.7 / §6.5 / §6.10.
3. **Species has no path into the compiler.** Rev 19 §6.4 said species is "loaded by
   content-collections, threaded through validation → resolution → emission." The compiler
   does **not** consume content-collections; it is a standalone CLI that loads bibles via
   `@sa/studio/character`. `02-validate`'s `CharacterRef` has no species and `validateProtocol`
   takes no `charactersDir`. Resolution: §5.10 / §6.7 — thread species through the **orchestrator**.
4. **Rod's `bible.md` and `voice.yaml` were under-specified.** The studio
   `CharacterBibleFrontmatterSchema` *requires* `displayName`, `introducedInEpisode`
   (`/^\d{3,}$/`), and `status`; `VoiceConfigSchema` *requires* `characterId` and
   `voiceVersion`. Rev 19 §6.1 omitted all five → content-collections build would throw.
   Resolution: §6.1.
5. **The async `.superRefine` (Seam 1) breaks synchronous parsing.** The protocol transform
   calls `z.array(MomentSchema).parse(...)` synchronously inside a synchronous `transform`.
   An async `.superRefine` with `await import(...)` requires `.parseAsync()` and an async
   transform. Resolution: §6.8.

Two pre-existing defects (out of T5 scope, surfaced per Rev 19 §9.1/§14.3) are tracked in
§12.4 and addressed by a **prerequisite fix tarball** (§0.1) that must ship green before T5.

The carry-forward design from Rev 19 is otherwise intact: video overlays are characters
(§5.1), a clip is a variant (§5.2), shared contract not shared implementation (§5.3), the
kinematics chain is reused identically (§5.4), `audioSource` discriminates (§5.5), Case A only
(§5.7), sticker policy is not a primitive concern (§5.8), the four enforcement seams (§7).

### §0.1 Prerequisite: ship the fix tarball first

Before any T5 work, ship `fix-comic-slides-rod-variant-guard` (separate tarball, scoped in
§12.4). T5 introduces the id `rod` for the video character; the legacy slide renderer still
references the old cartoon `rod` through a renamed module and a stale map key. Land the fix,
confirm `make verify` is green, then start T5. Do not stack T5 onto a red tree.

---

## §1 How to read this revision

Read §1–§5 in order (~25 min). §2 is project state. §3 is the binding lessons. §4 is locked
architecture. §5 is the corrected T5 design. Then read §6 (what to build), §9 (greps), §10
(acceptance). §7, §8, §11–§13 are reference.

**When in doubt, ask the operator.** Cost of asking: one round-trip. Cost of guessing: a
regression tarball. This revision exists because that rule was followed.

---

## §2 Project state — reconciled with `.sa-applied-tarballs.log`

The log contains maintenance tarballs Rev 19's §2 omitted, and uses delivery names that differ
from the roster labels. Reconciled mapping (log name → roster):

```
episode-visuals-chassis                 → T1 chassis                       ✓
phase-b-text-overlays                   → T2 text-overlays                 ✓
phase-c-furniture                       → T3 furniture                     ✓
phase-d-notation-termbinding            → T4 notation                      ✓
phase-e3-diagram-framework              → T7 diagram-framework             ✓
phase-e4-matrix-diagram                 → T8 matrix-diagram                ✓
```

Maintenance present in the log and NOT in any roster line (HUD + tokens + diagram hygiene;
all benign, all pre-T5):

```
hud-concept-of-the-day, hud-concept-cc-fix, notation-tokens-and-videoshell-fix,
tokens-consolidate-fix, notation-eslint-fix, render-remotion-exports-fix,
diagram-neutral-hold-fix, diagram-startframe-optional
```

The rename saga (cartoon `rod` → `profrod`, freeing `rod` for T5) shipped as nine tarballs:

```
rename-rod-to-profrod-and-consolidate-character-ids
rename-rod-to-profrod-brand-and-consumers
episode-ir-subpath-import-fix
remove-dead-render-remotion-character-renderer
episode-ir-type-binding-fix
comic-cover-character-id-and-ensemble-stage-fix
ensemble-stage-cast-restore-and-disable
remotion-rod-and-assets-barrel-fix
profrod-final-data-and-comment-sweep
```

`CHARACTER_IDS = ["mator", "profrod", "quackster", "rod"] as const` (confirmed in
`packages/episode-ir/src/constants.ts`), single-sourced from `@sa/episode-ir/constants`.
`CharacterIdEnum = z.enum(CHARACTER_IDS)` in `content-collections.ts`, so `rod` already
validates as both a character `id` and an audio `speaker`.

**Tactical workaround still in force:** `render-diagnostics` `lint:ci` runs with
`NODE_OPTIONS='--max-old-space-size=6144'`. Revert in T16.

**Next:** the prerequisite fix tarball (§0.1, §12.4), then **T5** (this SOW).

Roster after T5 unchanged from Rev 19: T6, T9–T16 pending; follow-ups
`convention-scaffolding-generator` (within 3 of T5) and
`convention-variant-coverage-invariant` (within 5 of T5).

---

## §3 Binding lessons (unchanged from Rev 19, still authoritative)

§3.1 **Grep-first is binding.** Before any tarball that renames a symbol or touches a
convention across files, run the exhaustive root-level grep set and inventory every hit by
hand, categorising each as in-scope / naming-coincident / intentionally-preserved. This SOW's
existence is the proof: the grep-and-read pass caught five build-breakers before drafting.
§3.2 When ESLint and TypeScript disagree, trust TypeScript; add the cast back with an
`// eslint-disable-next-line ... -- TS2322: <reason>`.
§3.3 FC prop types are contravariant on inputs: cast through `unknown` at the registry
boundary, re-narrow at the render boundary.
§3.4 `export type { X } from "..."` does not bind `X` locally; use `import type { X }; export
type { X };` when a file both re-exports and uses a type.
§3.5 Bare-specifier ESM imports in `content-collections.ts` go through native Node ESM; use
explicit subpaths (`@sa/episode-ir/constants`, not `@sa/episode-ir`).
§3.6 / §3.7 / §3.8 regex `\b` after `"` doesn't match; idempotent substitutions need negative
lookbehind; fixtures must mirror production shapes verbatim.

---

## §4 Architectural facts now locked (confirmed against code)

§4.1 **`CharacterId` source-of-truth** is `CHARACTER_IDS` in `@sa/episode-ir/constants`.
Adding a character requires editing only that list.

§4.2 **Three independent naming layers** (confirmed):
- **Character-id-noun:** `rod` (was cartoon) is now `profrod`; `rod` is the T5 video id.
  Asset registries follow this layer: `ProfRodRegistry.ts`/`ProfRodTypes.ts` (cartoon, exports
  `PROFROD_ASSETS`/`ProfRodVariant`), and T5 ships `RodRegistry.ts`/`RodTypes.ts`
  (`ROD_ASSETS`/`RodVariant`).
- **Brand-component:** `RemotionMator`/`RemotionRod`/`RemotionQuackster` in `@sa/render-remotion`.
  `RemotionRod` stays named `RemotionRod` even though it renders `profrod`. **T5 adds no brand
  component** — video uses `<OffthreadVideo>` inside `VideoOverlay`.
- **Webcam-scene:** `office-hours-scenes/*` (Ecamm tiles of the human producer). Out of scope.

§4.3 Archetype rule names (`W008 sage-rod`, `L011 suggest-rod-three-things`) are linting flavor
names, not character ids. Untouched.

§4.4 SVG filenames under `packages/assets/src/assets/rod/` are deliberately kept; only the
TypeScript surface was renamed (`ProfRodRegistry` imports `../assets/rod/*.svg`). Don't "fix".

§4.5 The historical-trail comments in `ProfRodRegistry.ts`/`ProfRodTypes.ts` are intentional.

§4.6 `rod@…` email addresses are the human producer's, not character refs. Out of scope.

§4.7 **Species lives on the loaded bible, not on the moment.** Confirmed: the studio
`CharacterBibleFrontmatterSchema.species` is the source of truth; the validated `CharacterRef`
(`02-validate`) has no species; `04-resolve.getBaseCharacters` builds `ResolvedCharacter`
purely from the moment ref. The compiler loads bibles via `@sa/studio/character`'s
`loadAllCharacters(dir)` (already used by `05.6-synth`). See §5.10 for the threading.

---

## §5 T5 design (corrected)

### §5.1 Video overlays are characters
Unchanged from Rev 19. Video overlays use the existing `characters[]` array, per-moment ref
shape, and stage timeline. They differ only at the render leaf: `<OffthreadVideo>` instead of
`<img>`. The discriminator is `species === "video-human"`; everything else falls through to
`CharacterDispatcher`.

### §5.2 A clip is a variant
Unchanged. The `variant` field carries clip names for video characters. Open-string, no schema
change. Authoring:
```yaml
characters:
  - id: rod
    variant: explaining-attention
    position: bottom-right
    size: md
    action: speaking
```

### §5.3 The `ResolvedStagedRenderableProps` contract
New file `packages/comic-episodes/src/dispatchers/types.ts` exporting the interface (shape per
Rev 19 §5.3 — `state`, `tMs`, `fps`, `canvasWidth`, `canvasHeight`, `aspectRatio`,
`isActiveSpeaker`, `hasActiveSpeaker`, `wordTimings`, `charIndex`). It lives in `comic-episodes`
(not `comic-primitives`) to avoid a dependency cycle: it imports `ResolvedCharacterState` from
`../timeline/characterStates`. Both `CharacterDispatcher` and `VideoOverlayDispatcher` consume
it. **Shared contracts, not shared implementations.**

### §5.4 The kinematics chain
`VideoOverlayDispatcher`'s inner `ResolvedVideoOverlay` mirrors `CharacterDispatcher`'s
`ResolvedCharacter` exactly, calling the same pure functions from `@sa/comic-primitives`
(`computeEntranceKinematics`, `applyExitKinematics`, `computeDestinationOffset`,
`applyIdleAnimation`, `entranceForPosition`, `exitForPosition`). It runs steps 1, 3, 4, 5, 6, 8
of the documented chain and **skips** step 2 (variant resolve / lip-sync) and step 7 (smear on
variant switch) — both meaningless for video, which plays through rather than swapping frames.
At step 9 it renders `<VideoOverlay>` instead of `<CharacterRenderer>`.

Active-speaker + mute: `VideoOverlayDispatcher` reuses `getActiveSpeakerId(audioTimeline, tMs)`
(the same helper `CharacterDispatcher` uses), computes
`isAudioSource = activeSpeaker === state.characterId`, and passes `muted={!isAudioSource}` to
`<VideoOverlay>` so an on-stage video plays silently during another character's speech.

### §5.5 The `audioSource` discriminator
New optional field `audioSource: z.enum(["video"]).optional()` on `VoiceEventSchema`.
- absent → standard synthesis (`05.6-synth` → `05.7-align` against synthesized bytes).
- `"video"` → `05.6-synth` skips it; new stage `05.65-extract-video-audio` extracts the MP4's
  audio to a WAV; `05.7-align` runs against the WAV.

Stage separation is single-responsibility: extraction takes MP4 paths → WAV bytes; alignment
takes bytes → timings.

### §5.6 ASR-derived text drives video captions/bubbles — **CORRECTED**
**The pipeline does not produce a transcript today.** `ASRProvider.align()` returns
`{ durationSec, wordTimings }` only (confirmed in `@sa/voice/core/interfaces.ts`), and
`05.7-align.applyAlignment()` overwrites `durationMs`/`endMs`/`wordTimings` but never `text`.
`BubbleDispatcher` displays `event.text` (it uses `wordTimings` only to compute the reveal
fraction). So a video event whose `text` started `""` (per §6.7) would render an **empty
bubble**.

**Resolution (locked):** in `05.7-align`, for events with `audioSource === "video"` whose
`text` is empty, **synthesize the transcript by joining the aligned `wordTimings[].word`** and
write it to `event.text`. Speechmatics returns word, entity, and punctuation tokens; join with
spaces and collapse the space before standalone punctuation tokens so the rendered string reads
naturally. This is the minimal change — no ASR-adapter or `@sa/voice` change required, and the
join runs only for video events (synthesized events keep their authored `text`).

`CaptionsDispatcher` is unaffected: it renders `frameCaption`/`locationCaption`/`overlayText`,
never dialogue. The video character's *words* surface as a **speech bubble** (§5.7), carrying
the same word-level reveal (T4 term-binding) as any speaker. Writers can suppress the bubble
per-moment via `frameCaption: null` semantics is **not** the mechanism (that's caption-only);
bubble suppression is deferred (§12.2).

### §5.7 Voice-event + bubble emission for video (Case A only) — **CORRECTED**
T5 ships **Case A only**: a moment with `audio.kind: hold` and a `video-human` character in
`characters[]`. For such a moment, `05-emit` must do **two** things (Rev 19 specified only the
first):

1. **Emit a synthetic `VoiceEvent`** (Rev 19 §6.4) with `speaker = <video char id>`,
   `type = "speech"`, `audioFile = resolveVideoAsset(id, variant)`, `audioSource = "video"`,
   `text = ""`, `durationMs = 0`, `wordTimings = []`, `register = "default"`. `05.65` rewrites
   `audioFile` to the WAV; `05.7-align` fills `durationMs`/`wordTimings`/`text`.

2. **Emit a `bubble` stage event** for the same moment (NEW — fixes Gap 2). Today
   `buildBubbleEvents` only fires for `speech`/`voiceOnly` moments, so a `hold` moment gets no
   bubble. T5 adds: when a `hold` moment has a `video-human` speaker, push a `bubble` event with
   `style: "speech"`, `speaker: <video char id>`, `tailTarget: <video char id>`, `text: ""`
   (placeholder; the displayed string comes from the matched VoiceEvent at render — see below),
   `startMs`/`endMs` = moment timing.

**Render-side fix (NEW, minimal, fixes Gap 2 display).** Because the transcript is unknown at
compile time (it is produced in `05.7-align`, a *materialize* stage that runs after *compile*),
the bubble event's `text` stays `""`. Rather than back-patch across timelines, `BubbleDispatcher`
resolves a single `displayText = event.text || voiceEvent?.text || ""` at the top of its bubble
node and uses `displayText` for **both** the reveal math and the rendered string. For all
existing (non-video) content `event.text` is non-empty, so behaviour is unchanged; for video the
fallback supplies the aligned transcript. This is the only change to a previously "untouched"
dispatcher and is explicitly sanctioned here (see §11 amendment).

Case B (video on stage, different speaker): no VoiceEvent, no bubble; the dispatcher still
renders the muted video. Cases C and D deferred (§12.2).

### §5.8 Sticker policy is not a primitive concern
Unchanged. Every video overlay gets the sticker treatment via `StickerWrapper` (confirmed
props: `children`, `rotation`, `strength: "full"|"soft"|"none"`, `style`, `className`).

### §5.9 Registry pattern for video characters
Image registries `import` SVGs (webpack-bundled). Video registries store publicDir-relative
**path strings** (MP4s live in `$SA_MEDIA_ROOT`, served by `staticFile()` at render). `RodRegistry.ts`
header comment must contrast with image registries (full text in §6.1). T5 ships
`resolveVideoAsset(id, variant)` sibling to `resolveAsset` in `comic-primitives/src/assetRegistry.ts`,
importing `ROD_ASSETS` from `@sa/assets/characters/RodRegistry`.

### §5.10 Species enrichment — **CORRECTED threading**
Rev 19's "threaded through content-collections" is wrong for the compiler. Confirmed path:
`orchestrator.compile()` runs `parse → validate → cross-validate → resolve → emit`, and passes
`charactersDir` only to `cross-validate`. To get species onto `ResolvedCharacterState`:

1. Add `species: string` to `ResolvedCharacterSchema` (`episode-ir`) and to
   `ResolvedCharacterState` (`comic-episodes/timeline/characterStates.ts`).
2. Add `species: z.string()` to `CharacterEntranceEventSchema` (`episode-ir`).
3. In the **orchestrator**, after validate, load character definitions via
   `@sa/studio/character` `loadAllCharacters(charactersDir ?? defaultCharactersDir(repoRoot))`,
   build `Map<characterId, species>` from each def's `frontmatter.species`, and pass it into
   `resolveProtocol(...)`.
4. `04-resolve.getBaseCharacters` stamps `species` onto each `ResolvedCharacter` from the map
   (fallback `"unknown"` if a bible is missing — and emit a W-level diagnostic so it's visible).
5. `05-emit.emitCharacterEntrance` populates `species: c.species`; `applyEntrance` populates it
   onto `ResolvedCharacterState`.
6. `VideoOverlayDispatcher` filters `characterStatesAt()` output by
   `state.species === "video-human"`; `CharacterDispatcher` filters it **out** (renders only
   non-video species) so each character renders exactly once.

> Draft-time confirmation: `loadAllCharacters`'s concrete return shape (array vs Map vs record)
> determines the exact lookup-builder in step 3. `CharacterDefinition.frontmatter.species` is the
> field regardless. Confirm the shape against `@sa/studio/character` before writing step 3.

---

## §6 T5 payload spec (what to build)

### §6.1 New files

**`packages/assets/src/characters/RodTypes.ts`**
```ts
export type RodVariant = "default";
```

**`packages/assets/src/characters/RodRegistry.ts`**
```ts
// packages/assets/src/characters/RodRegistry.ts
//
// VIDEO CHARACTER REGISTRY — paths only, no imports.
//
// Unlike image-character registries (e.g. ProfRodRegistry.ts), values here are
// publicDir-relative path strings (passable to staticFile() at render time), NOT
// webpack-bundled imports. MP4s live at $SA_MEDIA_ROOT/recordings/rod/<variant>.mp4
// via `make link-media`.
import type { RodVariant } from "./RodTypes";
export const ROD_ASSETS: { [K in RodVariant]: string } = {
  default: "media/recordings/rod/default.mp4",
};
```

**`packages/comic-primitives/src/assetRegistry.ts`** — extend (not new file): add a
`VIDEO_ASSETS` map keyed `{ rod: ROD_ASSETS }` and `resolveVideoAsset(id, variant): string`
returning `VIDEO_ASSETS[id]?.[variant] ?? VIDEO_ASSETS[id]?.["default"] ?? ""`. Caller wraps with
`staticFile()`. Leave `resolveAsset`/`ASSETS` (image) untouched.

**`packages/episode-visuals/src/overlays/VideoOverlay.tsx`** — renders `<OffthreadVideo>` (via
`SafeVideo`) inside a CSS clip-path container inside `<StickerWrapper strength="full">`.
Kinematics applied as a CSS transform on the outer element. Props: `ResolvedStagedRenderableProps`
+ `src`, `shape`, `muted`, `kinematics`. Implements the `staticHold` short-circuit (§6.11).

**`packages/episode-visuals/src/overlays/SafeVideo.tsx`** — null-safe `<OffthreadVideo>` mirroring
`SafeAudio` (returns `null` on falsy `src`; calls `staticFile(src)` internally; accepts `muted`,
`playbackRate`).

**`packages/episode-visuals/src/overlays/VideoOverlay.discovery.md`** — four H2 sections (What it
is / When to use / Params / Composes with). The viz-discovery audit registration.

**`packages/episode-visuals/src/__harness__/cases/video-overlay/default.tsx`** — exports
`VideoOverlayDefault`, an animated case referencing `staticFile("media/test-fixtures/test-video-1s.mp4")`,
entrance + hold + exit with a `circle` cutout. Mirrors `cases/matrix-diagram/default.tsx` shape.

**`packages/episode-visuals/src/__harness__/cases/video-overlay/neutral-hold.tsx`** — exports
`VideoOverlayNeutralHold`, static first frame via `staticHold` (§6.11). Mirrors
`cases/matrix-diagram/neutral-hold.tsx`.

**`packages/comic-episodes/src/dispatchers/types.ts`** — `ResolvedStagedRenderableProps` (§5.3).

**`packages/comic-episodes/src/dispatchers/VideoOverlayDispatcher.tsx`** — structural mirror of
`CharacterDispatcher.tsx` (§5.4). Filters by `state.species === "video-human"`.

**`packages/episode-compiler/src/stages/05.65-extract-video-audio.ts`** — new stage. Walks
`audioTimeline` for voice events with `audioSource === "video"`. Resolves `event.audioFile` (MP4)
under `$SA_MEDIA_ROOT`. sha256 the MP4 bytes; cache at
`$SA_MEDIA_ROOT/.narrative-cache/video-audio/<sha>.wav`. On miss:
`ffmpeg -i <mp4> -ac 1 -ar 16000 -f wav <sha>.wav`. On success: rewrite `event.audioFile` to the
WAV path; record `event.debug.extractVideoAudio = { provider:"ffmpeg", ms, cacheHit, sourcePath,
extractedPath }`. Missing MP4 → E-level (compile fails) unless `--allow-placeholders` (then
W-level + event dropped). Cache pattern mirrors `05.7-align` (sha256 of bytes → JSON sidecar in
`.narrative-cache/`).

**`content/definitions/characters/rod/bible.md`** — frontmatter (all studio-required fields):
```yaml
---
characterId: rod
displayName: Rod
species: video-human
role: teacher
introducedInEpisode: "002"
status: draft
voicePalette: per-character
---
```
Body: prose introducing Rod-the-human as the on-camera counterpart character (the real-actor
analogue of the `profrod` cartoon teacher).

**`content/definitions/characters/rod/voice.yaml`** — structural-only, satisfies `VoiceConfigSchema`
(note `characterId` + `voiceVersion` are required; Rev 19 omitted them):
```yaml
characterId: rod
voiceVersion: 1
vendor: rime
voiceId: "video-passthrough"
modelId: "video-passthrough"
speedAlpha: 1.0
registers: {}
referenceLines: []
# Video-passthrough character. This file is structurally required by the schema
# but never consumed for synthesis — audio comes from the MP4 recordings.
```

**`content/definitions/characters/rod/relationships.yaml`**
```yaml
characterId: rod
relationships: {}
```

**`content/definitions/characters/rod/memory/README.md`** — mirror `mator/memory/README.md`.

**`packages/episode-visuals/src/overlays/README.md`** — REWRITE (the existing file documents the
abandoned `audio.kind: video-passthrough` / co-located `.asr.json` / L-level design). Replacement
content in §6.12.

### §6.2 IR schema additions (`packages/episode-ir/src/schema.ts`)

- **`VoiceEventSchema`** (add): `audioSource: z.enum(["video"]).optional()` with the documenting
  comment from Rev 19 §6.2.
- **`CharacterEntranceEventSchema`** (add): `species: z.string()`.
- **`VoiceEventDebugSchema`** (add): `extractVideoAudio` block `{ provider, ms, cacheHit,
  sourcePath, extractedPath }.strict().optional()`.
- **`ResolvedCharacterSchema`** (add): `species: z.string()`.

No new top-level `CompiledEpisode` fields. No `videoCharacterTimings` map. Video word timings ride
on `VoiceEvent.wordTimings`.

### §6.3 `ResolvedCharacterState` + `applyEntrance` (`comic-episodes/timeline/characterStates.ts`)
Add `species: string` to the interface; populate in `applyEntrance` from `ev.species`.

### §6.4 Orchestrator species threading (`packages/episode-compiler/src/orchestrator.ts`)
Per §5.10 steps 3. After `validateProtocol`, load character defs via `@sa/studio/character`,
build `Map<id, species>`, pass into `resolveProtocol(frontmatter, moments, options, slug,
speciesById)`. Keep it tolerant: a missing bible → species `"unknown"` + W-level diagnostic, never
a throw (matches the compiler's collect-don't-halt posture).

### §6.5 `04-resolve` + `05-emit`
- **`04-resolve`**: `resolveProtocol`/`getBaseCharacters` accept `speciesById` and stamp
  `species` onto each `ResolvedCharacter`.
- **`05-emit.emitCharacterEntrance`**: populate `species: c.species`.
- **`05-emit` voice emission**: for a `hold` moment containing a `video-human` character, emit the
  synthetic `VoiceEvent` (§5.7 item 1).
- **`05-emit.buildBubbleEvents`**: also emit a `bubble` event for a `hold` moment with a
  `video-human` speaker (§5.7 item 2): `style:"speech"`, `speaker`/`tailTarget` = video id,
  `text:""`.

### §6.6 `05.7-align` text population (`packages/episode-compiler/src/stages/05.7-align.ts`)
In `applyAlignment` (or a small helper it calls), after writing `wordTimings`, if
`event.audioSource === "video"` and `event.text` is empty, set
`event.text = joinTranscript(alignment.wordTimings)` where `joinTranscript` joins `word` tokens
with spaces and removes the space before standalone punctuation tokens. Synthesized events are
untouched (their `text` is authored and non-empty).

### §6.7 `05.6-synth` (`packages/episode-compiler/src/stages/05.6-synth.ts`)
At the top of `processOneEvent`, if `event.audioSource === "video"`, return early with outcome
`"skip"`. Synthesis never runs against video-source events.

### §6.8 `05-materialize` (`packages/episode-compiler/src/stages/05-materialize.ts`)
Insert `runExtractVideoAudioStage` between synth (05.6) and align (05.7). Add `extractVideoAudio`
to `MaterializeResult` stats and a `skipExtractVideoAudio?: boolean` to `MaterializeOptions`. Wire
`allowPlaceholders` through to the new stage.

### §6.9 Content-collections (`content-collections.ts`)
- Add optional `videoShape: z.enum(["rect","rounded-rect","circle","hexagon",
  "sticker-card-tilted"]).optional()` to `MomentCharacterRefSchema`.
- Add the **Seam 1** `.superRefine(async (ref, ctx) => { ... })` that, when the referenced
  character's bible `species === "video-human"`, dynamically imports the character's registry and
  errors if `ref.variant` is not a key (message lists known variants).
- **Async consequence (corrected):** an async `.superRefine` forces `parseAsync`. The protocol
  transform's moment branch currently calls `z.array(MomentSchema).parse(...)` **synchronously**
  inside a **synchronous** `transform`. Convert that branch to `async` and call
  `await z.array(MomentSchema).min(1).parseAsync(momentsArray)`. The `characters` collection is
  already an async transform, so async transforms are supported.

### §6.10 `BubbleDispatcher` (`packages/comic-episodes/src/dispatchers/BubbleDispatcher.tsx`) — minimal
Resolve `const displayText = event.text || voiceEvent?.text || ""` once per bubble node; use
`displayText` for the reveal computation (`wordDrivenReveal(displayText, ...)`) and for the rendered
string. No other change. Behaviour for non-video bubbles is identical (their `event.text` is
non-empty). This is the §11 amendment.

### §6.11 `EpisodeComposition` mount + neutral-hold mechanism
- `EpisodeComposition.tsx`: add `<VideoOverlayDispatcher>` inside `<CameraDispatcher>`, after
  `<CharacterDispatcher>` and before `<SfxTextDispatcher>`, with the same prop set
  (`stageTimeline`, `audioTimeline`, `tMs`, `fps`, `canvasWidth`, `canvasHeight`, `aspectRatio`).
- Neutral-hold: try `<OffthreadVideo playbackRate={0}>` first; fallback
  `<Sequence from={0} durationInFrames={1}>`; ultimate fallback a build-time first-frame PNG via
  `<Img>`. Record which shipped in the T5 README.

### §6.12 Harness registration (`packages/episode-visuals/src/__harness__/index.ts`)
Import `VideoOverlayDefault` and `VideoOverlayNeutralHold`; add two `HARNESS_CASES` entries with
`primitive: "VideoOverlay",` (the trailing comma is what viz-discovery's regex counts):
```ts
{ id: "video-overlay-default",      primitive: "VideoOverlay", component: VideoOverlayDefault,    durationInFrames: 180 },
{ id: "video-overlay-neutral-hold", primitive: "VideoOverlay", component: VideoOverlayNeutralHold, durationInFrames: 30 },
```

### §6.13 Rewritten `overlays/README.md`
```md
# `overlays/` — video overlay primitives

Ships in **T5 — `phase-e1-video-overlay`** (SOW Rev 20).

Hosts `VideoOverlay` — the sticker-cutout MP4 overlay primitive. Video characters
(species `video-human`, e.g. Rod-the-human) render through this leaf instead of the
image `CharacterRenderer`. The primitive is render-only; it enforces no content policy
(recognition vs pedagogy is the content's role, not the primitive's).

## Video overlays are characters
A video overlay is NOT a parallel IR track. It uses the existing `characters[]` array,
the existing stage timeline, and the same kinematics chain as image characters. The only
difference is the render leaf. Routing is by the `species` field on the character bible:
`VideoOverlayDispatcher` renders `species === "video-human"`; everything else falls through
to `CharacterDispatcher`.

## A clip is a variant
Each recorded clip is one `variant` of the video character — the same field that carries
pose names for image characters. Paths resolve through `@sa/assets/characters/RodRegistry`
(publicDir-relative path strings, served by `staticFile()` — NOT webpack-bundled imports).

## Shape vocabulary
The cutout shape is a `videoShape` on the per-moment character ref:
`rect | rounded-rect | circle | hexagon | sticker-card-tilted`. Every shape is wrapped in
the brand sticker treatment (`StickerWrapper`, `strength="full"`).

## Audio routing (Case A)
A video character "speaks" when its moment is `audio.kind: hold` and the character is on
stage. The compiler emits a synthetic `VoiceEvent` with `audioSource: "video"` whose
`audioFile` points at the MP4. Stage `05.65-extract-video-audio` extracts the MP4's audio
track to a mono 16 kHz WAV (ffmpeg, sha-keyed cache under
`$SA_MEDIA_ROOT/.narrative-cache/video-audio/`). Stage `05.7-align` then runs Speechmatics
against the WAV, populating `wordTimings`/`durationMs`, and — for video events — synthesises
`event.text` by joining the aligned words. Speech bubbles render that transcript with the
same word-level reveal as synthesized speech. No new ASR infrastructure.

## Recordings convention
```
$SA_MEDIA_ROOT/recordings/rod/<variant>.mp4
$SA_MEDIA_ROOT/test-fixtures/test-video-1s.mp4   # harness fixture (operator-generated)
```
Missing MP4 → E-level compile error by default; `--allow-placeholders` downgrades to a
W-level warning and drops the event so the dev loop stays unblocked.
```

### §6.14 Compiler CLI flag, Makefile, test fixture
- `cli.ts` + `util/options.ts`: add `--allow-placeholders` → `allowPlaceholders: boolean`
  (default `false`), threaded into `MaterializeOptions`.
- `Makefile` `link-media`: scaffold `$SA_MEDIA_ROOT/recordings/` and `$SA_MEDIA_ROOT/test-fixtures/`;
  create `$SA_MEDIA_ROOT/.narrative-cache/video-audio/` on first run. Mirror the existing
  `link-media`/`link-compiled`/`link-music` style.
- Test fixture (operator-generated, not committed):
  ```bash
  mkdir -p "$SA_MEDIA_ROOT/test-fixtures"
  ffmpeg -f lavfi -i "testsrc=duration=1:size=320x240:rate=30" \
         -f lavfi -i "sine=frequency=440:duration=1" \
         -c:v libx264 -pix_fmt yuv420p -c:a aac \
         "$SA_MEDIA_ROOT/test-fixtures/test-video-1s.mp4"
  ```
  T5's installer pre-flight checks for the fixture and prints the command if absent.

---

## §7 Convention enforcement seams (unchanged)
Strongest-to-weakest: TypeScript types > Zod parse > compile-stage check > runtime assertion >
documentation. T5 demonstrates Seam 1 (`RodVariant` union + content-collections `.superRefine`)
and Seam 2 (E-level missing-MP4 in `05.65`). Seam 3 (`make new-video-variant`) and Seam 4
(`make verify-variant-coverage`) ship as scheduled follow-ups.

---

## §8 Installer convention (unchanged from Rev 19 §8)
File-set first, no tarball, until `tsc`/`lint:ci`/`make viz-discovery-audit` pass and the harness
verifies in studio. Then package per the Rev 13 §13 contract: `set -euo pipefail`, color helpers
with non-TTY fallback, `--check`/`--help`, repo-root via `BASH_SOURCE`, Phase 0 pre-flight,
one phase per change with POST→SKIP / PRE→APPLY / neither→FAIL, `.bak` on first touch, atomic
`perl -i -0777 -pe` writes, post-edit verification, `payload/verify.sh`, breadcrumb append,
macOS bash-3.2 safe, Python helpers as `payload/lib/*.py` (no heredocs in command substitutions).

---

## §9 Pre-T5 verification greps (binding)
Run before drafting a T5 file; paste outputs into the session.

```bash
# Rename complete — should show only intentional/naming-coincident hits
grep -rn '\brod\b' content/ packages/*/src/ 2>/dev/null \
  | grep -v node_modules | grep -v '\.bak' \
  | grep -v 'characters/rod/' \
  | grep -v 'rod-pointing\|rod-typing\|rod-poking\|rod-thumbs-up\|rod-mouth\|rod-jump' \
  | grep -v 'sage-rod\|suggest-rod-three-things' \
  | grep -v 'office-hours-scenes' | grep -v 'rod@'

# Confirms (already verified in Rev 20 prep — re-run to be safe):
grep -n 'CHARACTER_IDS' packages/episode-ir/src/constants.ts          # includes "rod"
ls packages/episode-visuals/src/overlays/                              # README only (pre-T5)
cat packages/comic-episodes/src/dispatchers/CharacterDispatcher.tsx    # mirror target
cat packages/comic-primitives/src/assetRegistry.ts                     # extend resolveVideoAsset
cat packages/render-remotion/src/SafeAudio.tsx                         # SafeVideo template
cat packages/studio/src/character/schemas.ts                           # VoiceConfig/Bible schemas
sed -n '1,80p' packages/episode-compiler/src/orchestrator.ts           # species threading site
ls "$SA_MEDIA_ROOT/test-fixtures/test-video-1s.mp4"                    # harness fixture
# Draft-time only — confirm loadAllCharacters return shape:
ls packages/studio/src/character/ && cat packages/studio/src/character/index.ts
```

**Note:** the §9 `\brod\b` grep MUST exclude `rod-jump` (the deliberately-kept SVG action
frames) in addition to Rev 19's exclusions. The prerequisite fix tarball (§0.1) clears the
`comic-slides` hits; after it ships this grep should be clean.

---

## §10 Acceptance criteria
T5 is done when:
1. `npm run typecheck` exits 0 for every workspace T5 touches.
2. `npm run lint:ci` exits 0 for every workspace T5 touches.
3. `make viz-discovery-audit` exits 0 with `VideoOverlay` discovered via its `.discovery.md`.
4. `make verify` exits 0.
5. Harness `video-overlay/default` renders in studio: fixture visible in a circle cutout, sticker
   treatment, entrance kinematics, audio playing.
6. Harness `video-overlay/neutral-hold` renders the fixture's first frame statically.
7. Fixture episode `fixture-rod-video.md` referencing `rod` renders end-to-end with:
   - Rod visible as a circle-cutout video overlay;
   - **the ASR-derived transcript visible as a speech bubble** with word-level reveal (±1 frame)
     — verifies Gap 1 (text join) **and** Gap 2 (bubble emitted for a hold moment);
   - MP4 absent + `--allow-placeholders` → W-level, event dropped, render proceeds;
   - MP4 absent without the flag → E-level.
8. Adding a variant to `RodTypes.ts` without a registry entry → typecheck error.
9. Referencing a non-existent `rod` variant in episode YAML → content-collections build error
   listing known variants (Seam 1).
10. Compiling with a `rod` ref but missing MP4 → E-level by default; `--allow-placeholders`
    downgrades to W-level (Seam 2).
11. T5 README has a "Runtime reconciliation" section listing every `@sa/*` + external symbol the
    payload imports and its confirmed source location.
12. T5 README has an "Authoring video characters" section: Case A-only rule; multi-video deferred.
13. `.sa-applied-tarballs.log` has T5's breadcrumb.

Items 5–10 and 12 are live-machine checks the operator runs and reports before T5 is declared
done. Item 7 specifically exercises the two corrected gaps; do not declare done on a green
typecheck alone.

---

## §11 What T5 does NOT touch — **AMENDED**
Unchanged from Rev 19 EXCEPT the two items below.

- **`BubbleDispatcher`** — **now minimally touched** (Rev 19 listed it untouched). One change:
  resolve `displayText = event.text || voiceEvent?.text || ""` and use it for reveal + render
  (§6.10). Rationale: a `hold`+video moment has no authored bubble text, and the transcript only
  exists post-align; the fallback is the least-invasive way to surface it. Behaviour for all
  existing content is identical.
- **`05.7-align`** — **now touched** (Rev 19's §11 implied bubbles/captions "just work" via
  `wordTimings`). One change: synthesise `event.text` for video events by joining `wordTimings`
  (§6.6).

Still untouched: `StickerWrapper`, `CharacterRenderer`, image registries (`Mator`/`ProfRod`/
`Quackster`), `VoiceDispatcher`, `CaptionsDispatcher`, `05.5-translate`, `05.8-retime` (it walks
voice events generically — the synthetic video event and the new bubble event ride through
unchanged), the brand-component layer, `office-hours-scenes/*`, archetype rule names, and the
abandoned `videoOverlays[]` parallel-track design.

---

## §12 Open items & follow-ups
§12.1 Scheduled by T5: `convention-scaffolding-generator` (within 3), `convention-variant-coverage-invariant`
(within 5).
§12.2 Deferred: Case C (explicit video speaker) / Case D (multi-video parallel-stream); explicit
`suppressCaptions`/`suppressBubble` flag; `voice.yaml` optionality for video species; cache
invalidation on MP4 metadata-only change; build-time codegen for the Seam-1 refine when ≥3 video
characters exist; IR-level `nextStep[]`.
§12.3 Hygiene: `render-diagnostics` lint OOM workaround (revert T16); `bun.lockb` deletion check;
ESLint stale-reference grep.
§12.4 **Pre-existing defect → prerequisite fix tarball `fix-comic-slides-rod-variant-guard`:**
`packages/comic-slides/src/render/{preflight,produce-report}.mjs` generate code that
`import { listRodVariants } from ".../packages/render-remotion/src/rodVariantGuard.ts"` and build
`{ rod: [...listRodVariants()] }`. The guard module was renamed to `profrodVariantGuard.ts` in the
rename saga; the cartoon is now `profrod`. These two `.mjs` were missed. The id `rod` now belongs
to T5's video character, so the stale key is also a future collision. Fix = update the import path,
the imported symbol, and the map key in both `.mjs`, confirmed against the actual export name in
`profrodVariantGuard.ts` (a rename fix MUST follow §3.1 grep-first — do not guess the symbol). Ship
green before T5.

---

## §13 Session-handoff
1. Read §0–§5. 2. `cat .sa-applied-tarballs.log`; reconcile with §2. 3. `make verify` green
(after the §0.1 prerequisite). 4. Run §9 greps; paste outputs. 5. Confirm the test fixture. 6.
Confirm `loadAllCharacters` return shape for §5.10 step 3. 7. Draft per §6 as a file set, no
tarball; operator runs `tsc`/`lint:ci`/`viz-discovery-audit` + studio verify; iterate; then package
per §8. 8. README "Runtime reconciliation" lists every imported symbol + source. 9. After green,
schedule §12.1 follow-ups.

If anything is ambiguous this SOW doesn't resolve — **ask the operator before guessing.**

---

*End of Rev 20.*

**Authorship note.** Rev 20 corrects Rev 19 after reading the implementation. Rev 19's T5 plan
contained five assertions the code did not support — two of them (`event.text` population and
bubble emission for hold moments) silently blocked the headline feature. The fixes are small and
contained, but only because they were found by reading the actual files before drafting, exactly
as §3.1 prescribes. The single hour of grep-and-read was the cheapest possible insurance.

# SOW — `phase-e1-video-overlay-videoshape-thread`

**Audience:** a Claude engineer with **no prior context** on this repo. Read this top
to bottom before touching anything. Everything you need is here.

**Repo:** `/Users/riverar/repos/profrodai/sovereignagents/sovereignagents-platform`
**Branch:** `feat/54-arxiv` · macOS, zsh, bash 3.2 · monorepo (npm workspaces)
**Deliverable:** one idempotent installer tarball at
`/mnt/user-data/outputs/phase-e1-video-overlay-videoshape-thread.tar.gz`
(conventions in §6). Do **not** edit the repo directly in your reasoning — you produce a
tarball the operator runs; you only read repo files if they're pasted to you, otherwise
write the installer against the spec below and **mock-test** it on reconstructed files.

---

## 1. Goal (one sentence)

Make the per-moment **`videoShape`** that authors already write in episode content
(e.g. Rod's intro = `rounded-rect`, closing = `sticker-card-tilted`) actually drive the
video-overlay cutout at render time, instead of the dispatcher's hardcoded `"circle"`.

## 2. Background — what `videoShape` is and why it's a no-op today

A `video-human` character (Rod, a recorded human host) renders as a **sticker-cutout MP4**
composited into the illustrated scene. The cutout's shape (`rect` / `rounded-rect` /
`circle` / `hexagon` / `sticker-card-tilted`) is authored per character-appearance in the
episode markdown under `characters[].videoShape`.

That value is **validated at authoring time** (the content-collections schema has the enum)
but then **silently dropped** — it never reaches the renderer. The render leaf
(`VideoOverlay` in `@sa/episode-visuals`) supports all five shapes via `clipFor(shape)`,
and the dispatcher currently feeds it a **hardcoded `"circle"`**. So every Rod clip renders
as a circle regardless of what was authored. This SOW threads the field through the 6 hops
between authoring and render.

**This is cosmetic** — nothing is broken today, the cutout is just always circular. The
risk in this change is the opposite: doing it half-way will either (a) crash the render at
IR load, or (b) silently keep the circle. §4 calls out exactly where each failure mode lives.

## 3. The pipeline (6 hops) — where the field lives and where it drops

```
[1] AUTHOR        content-collections.ts   characters[].videoShape (enum, optional)   ✓ EXISTS — no change
       │
[2] RESOLVE       compiler/04-resolve.ts    getBaseCharacters(): md ref → ResolvedCharacter   ✗ does not copy videoShape  → EDIT
       │
[3] IR TYPES      @sa/episode-ir schema.ts  ResolvedCharacterSchema + CharacterEntranceEventSchema   ✗ no videoShape field  → EDIT (both, .strict!)
       │
[4] EMIT          compiler/05-emit.ts       emitCharacterEntrance(): ResolvedCharacter → characterEntrance StageEvent   ✗ does not copy  → EDIT
       │
[5] STATE FOLD    comic-episodes/.../timeline/characterStates.ts   entrance event → ResolvedCharacterState   ✗ no videoShape  → EDIT
       │
[6] RENDER        comic-episodes/.../dispatchers/VideoOverlayDispatcher.tsx   ResolvedCharacterState → <VideoOverlay shape=…>   ✗ hardcoded "circle"  → EDIT
```

**Render path note:** the renderer reads character state from the **folded stage timeline**
(`characterStatesAt(stageTimeline)` walks `characterEntrance` events) — **not** from
`moments[].characters[]`. So for *rendering*, hop [4] (the entrance event) is the one that
matters. Hop [3]'s `ResolvedCharacterSchema` edit is still **required** because hop [2]
writes `videoShape` onto `moments[].characters[]` which is serialized into the IR and parsed
by a `.strict()` schema (see §4).

**Entrance-only is correct (do not also thread variant/position events).** `videoShape` is
an entrance-time property. In the reference fixture Rod enters **twice** (intro span, then
exits, then re-enters for the closing span); each `characterEntrance` carries its own shape.
`characterStates.applyEntrance()` sets it once and the other mutators leave it untouched, so
it persists for that appearance — exactly the desired behavior. The listener moments where
Rod is on-stage-but-silent author `videoShape: circle`, but he is speaker-gated (not rendered
as video there), so those values are inert and cause no conflict.

## 4. THE TWO FAILURE MODES — read this before writing any edit

Every IR schema in `@sa/episode-ir/schema.ts` is declared `.strict()` (rejects unknown keys).

- **If you edit resolve/emit (hops 2,4) but NOT the schema (hop 3):** the compiler writes
  `videoShape` into the IR, then `loader.ts` calls `CompiledEpisodeSchema.parse(rawIR)` which
  **throws** on the unknown key → the render dies at metadata time. **Hard crash.**
- **If you edit the schema (hop 3) but NOT the state-fold/dispatcher (hops 5,6):** no crash,
  but the dispatcher still feeds `"circle"` → **shape silently stays circular** (looks "done"
  but isn't).

Therefore **all six edits ship as one atomic tarball.** Partial application is unsafe. The
installer's `verify.sh` must assert all of hops 2–6 landed (§6).

## 5. Exact edits

> For every repo file you cannot see, the installer must **read it first** (the Python edit
> helper opens and inspects), match on a **unique anchor**, and **fail loud** if the anchor
> isn't found — never blind-append. All edits idempotent (gate on a sentinel; re-run = SKIP).

### Hop 3 — `packages/episode-ir/src/schema.ts` (do this hop FIRST; it's the gate)

**3a. Add a `VideoShape` enum** (self-contained; inline array — do NOT depend on `constants.ts`).
Place it in §A (primitive enums) or §B (shared sub-schemas), after the other primitive enums:

```ts
// T5 (videoShape thread): video-overlay cutout shape. The MEMBER LIST MUST
// EXACTLY MATCH the VideoShape union in @sa/episode-visuals VideoOverlay.tsx
// (rect | rounded-rect | circle | hexagon | sticker-card-tilted). Optional on
// the character / entrance event because only video-human characters use it;
// drawn characters ignore it. Kept as a parallel inline enum (not a cross-package
// import) to avoid coupling episode-ir → episode-visuals; the two unions are
// structurally identical so values assign cleanly in the dispatcher.
export const VideoShapeSchema = z.enum([
  "rect",
  "rounded-rect",
  "circle",
  "hexagon",
  "sticker-card-tilted",
]);
export type VideoShape = z.infer<typeof VideoShapeSchema>;
```

> Verify the member list against the real `VideoOverlay.tsx` `VideoShape` type before
> shipping. If they ever differ, assignment in hop 6 breaks or a shape silently drops.

**3b. Add the field to `ResolvedCharacterSchema`** — insert after the `species: z.string(),`
line, inside the `.object({…})`:

```ts
    // T5 (videoShape thread): cutout shape for video-human characters; copied
    // from the authored moment ref in 04-resolve. Optional — drawn chars omit it.
    videoShape: VideoShapeSchema.optional(),
```

**3c. Add the field to `CharacterEntranceEventSchema`** — insert after its `flip: z.boolean(),`
line (or alongside `panelSlot`), inside the `.object({…})`:

```ts
    // T5 (videoShape thread): carried onto the entrance event so the timeline
    // fold (characterStates) can hand it to the video dispatcher.
    videoShape: VideoShapeSchema.optional(),
```

The `.strict()` calls and the `z.infer` exported types update automatically — no other
schema edit needed. (Do **not** add it to `characterVariant`/`characterPosition` events.)

### Hop 2 — `04-resolve.ts` (`getBaseCharacters`)

Find the function that maps an authored moment character ref → `ResolvedCharacter`
(`getBaseCharacters`, returns objects with `id, variant, action, position, flip, size,
panelSlot, species`). **Read it first**, then add one field to the returned object literal,
copying straight from the source ref:

```ts
    videoShape: c.videoShape,   // T5 (videoShape thread): pass authored shape through
```

(The source field is the content-collections ref's `videoShape`; match the variable name
used for the ref in that function — likely `c` or `char`. It is already typed/optional
upstream, so no narrowing dance is needed.)

### Hop 4 — `05-emit.ts` (`emitCharacterEntrance`)

Find `emitCharacterEntrance` (builds the `characterEntrance` StageEvent from a
`ResolvedCharacter`; copies `characterId, species, variant, position, size, flip,
panelSlot`). **Read it first**, then add to the emitted event object:

```ts
    videoShape: c.videoShape,   // T5 (videoShape thread): carry onto entrance event
```

(Match the local variable name for the resolved character in that function.)

### Hop 5 — `packages/comic-episodes/src/timeline/characterStates.ts`

Two edits (this file IS reproduced below so you can edit it precisely):

**5a.** Add `VideoShape` to the type import from `@sa/episode-ir`:

```ts
import type {
  StageEvent,
  CharacterEntranceEvent,
  CharacterExitEvent,
  CharacterVariantEvent,
  CharacterPositionEvent,
  CharacterActionEvent,
  Position,
  Size,
  ActionName,
  VideoShape,            // ← add
} from "@sa/episode-ir";
```

**5b.** Add the field to the `ResolvedCharacterState` interface (near `species`):

```ts
  /** T5 (videoShape thread): cutout shape for video-human chars; entrance-time,
   *  persists for the appearance. undefined for drawn chars / unauthored. */
  videoShape?: VideoShape;
```

**5c.** In `applyEntrance(...)`, add to the `states.set(...)` object:

```ts
    videoShape: ev.videoShape,   // T5 (videoShape thread)
```

Do **not** touch `applyVariant`/`applyPosition`/`applyAction` — persistence is intended.

### Hop 6 — `packages/comic-episodes/src/dispatchers/VideoOverlayDispatcher.tsx`

> **You do not have this file's current text** — it was edited earlier in the project for
> speaker-gating and clip-time. **Read it first.** Inside it is a leaf component (named
> `ResolvedVideoOverlay`) that receives `state: ResolvedCharacterState` and renders
> `<VideoOverlay … />`. Locate where the `shape=` prop is set — currently a hardcoded
> `"circle"` (possibly via a `const DEFAULT_VIDEO_SHAPE = "circle"`). Replace the hardcoded
> value with the state-driven one:

```tsx
shape={state.videoShape ?? "circle"}
```

- Keep `"circle"` as the fallback (preserves today's behavior for unauthored video chars).
- If a now-unused `DEFAULT_VIDEO_SHAPE` constant remains, either delete it or use it as the
  fallback literal (`state.videoShape ?? DEFAULT_VIDEO_SHAPE`) — don't leave it dangling
  (no-unused-vars lint runs with `--max-warnings=0`).
- **Typing:** `state.videoShape` is `@sa/episode-ir`'s `VideoShape`; `<VideoOverlay>`'s
  `shape?` prop is `@sa/episode-visuals`'s `VideoShape`. The two unions are structurally
  identical, so this assigns with **no cast**. If (and only if) you discover the unions
  differ, fix the enum in hop 3a to match — do not paper over it with `as`.

### Hop 1 — `content-collections.ts` — NO CHANGE

Authoring already validates `characters[].videoShape`. Just confirm (read it) the ref field
is literally named `videoShape` so hops 2/4 copy the right key. If it's named differently,
adjust the copy source in hops 2 & 4 accordingly (and say so in the README).

## 6. Installer conventions (match the ~35 prior cuts in this project)

Tarball layout:

```
phase-e1-video-overlay-videoshape-thread/
  install.sh            # idempotent, set -euo pipefail, bash-3.2-safe
  verify.sh             # structural assertions, exit 0/1
  README.md             # what/why/how-to-apply
  payload/lib/apply_videoshape.py   # the edit helper(s)
```

Required installer behaviors (copy from any prior cut's template):

- **`detect_repo`**: walk up from `$PWD` for `content-collections.ts`; support `--repo DIR`.
- **`--check`** dry-run (prints PRE lines, writes nothing); **`--help`**.
- **Idempotent**: each edit gates on a unique sentinel already-present → SKIP. New files:
  `cmp` identical → SKIP, exists+differs → UPDATE + `.bak`.
- **`.bak`** on first touch of any edited file.
- **Read before edit**: the Python helper opens each target, matches a **unique anchor**,
  and **`fail()`s loudly** (exit 3) if the anchor is missing or ambiguous. Never blind-edit.
- **Color helpers** with non-TTY fallback; tab-free output.
- **Breadcrumb**: append `\t<NAME>\t` line to `$REPO/.sa-applied-tarballs.log` (gate on the
  tab-delimited name so re-runs SKIP).
- Python helpers must be `ast.parse`-clean and re-runnable.

`verify.sh` must assert **all** hops (so partial application is caught):

```
✓ episode-ir: VideoShapeSchema present                 grep 'VideoShapeSchema = z.enum'
✓ episode-ir: ResolvedCharacterSchema has videoShape   grep -A<n> ResolvedCharacterSchema … videoShape
✓ episode-ir: CharacterEntranceEventSchema has videoShape
✓ 04-resolve copies videoShape                         grep 'videoShape: c.videoShape' (resolve)
✓ 05-emit copies videoShape                            grep 'videoShape:' in emitCharacterEntrance
✓ characterStates: ResolvedCharacterState.videoShape + applyEntrance copy + VideoShape import
✓ dispatcher: shape={state.videoShape ?? "circle"} and NO leftover hardcoded shape="circle"
```

## 7. Mandatory mock-test before shipping (the project gate)

You will not have the real `04-resolve.ts` / `05-emit.ts` / `VideoOverlayDispatcher.tsx`
unless they're pasted. For each:

1. Reconstruct a **minimal but realistic** stand-in containing the exact anchor lines your
   helper matches (the object literal in `getBaseCharacters`, the emitted event literal, the
   `shape=` JSX).
2. Run the helper: **apply → re-apply (must SKIP) → balance check** (`(` vs `)`, `{` vs `}`
   counts unchanged) → confirm the sentinel is present.
3. For `schema.ts` and `characterStates.ts` (both reproduced in this project's context — the
   schema is in §8 below, characterStates inline in the SOW source), test against the real text.
4. **Zod smoke test (strongly recommended):** in a scratch dir, `npm i zod`, transpile or
   hand-port the three edited schema objects, and assert that a character object
   `{…, videoShape:"rounded-rect"}` **passes** and `{…, videoShape:"banana"}` **fails**
   (enum), and that omitting `videoShape` still passes (optional). This proves the `.strict()`
   gate is satisfied and the enum is wired.

Ship only after apply + idempotent re-apply + balance + verify all pass on the mocks.

## 8. Operator run instructions (put these in README.md)

```bash
tar xzf phase-e1-video-overlay-videoshape-thread.tar.gz
cd phase-e1-video-overlay-videoshape-thread
./install.sh --check && ./install.sh && ./verify.sh

# Typecheck + lint (the real gate):
npm run typecheck          # or: make verify-full   (tsc -b across workspaces)
npm run lint:ci            # eslint --max-warnings=0

# ⚠ THIS CUT TOUCHES THE COMPILER (04-resolve, 05-emit) — the IR must be REGENERATED.
# sourceHash caching may serve a stale .ir.json since the .md source didn't change,
# only the compiler output did. Force a fresh compile:
rm -f .episode-cache/fixture-attention-video-overlay.ir.json
make episode-render episode=fixture-attention-video-overlay ratio=1x1
```

**Expected result:** Rod's intro clip renders as a **rounded-rect** cutout and his closing
clip as a **tilted sticker card**; the three drawn characters are unaffected; everything else
(audio, captions, music, clip playback, outro timing) is unchanged from the last good render.
If shapes still look circular, the IR was served from cache — delete it and re-render.

## 9. Out of scope / do-not-touch

- Do not change the `VideoShape` union in `VideoOverlay.tsx` (keep episode-ir's enum parallel
  to it; only edit it if you find the lists already differ).
- Do not thread `videoShape` onto `characterVariant`/`characterPosition` events (entrance-only).
- Do not alter speaker-gating, clip-time `<Sequence>` offset, or outro timing — those are
  done and correct. This cut is additive.
- Do not change the fixture markdown (`videoShape` is already authored there).

## 10. Reference — confirmed facts (so you don't re-derive them)

- `@sa/episode-ir/schema.ts`: every schema is `.strict()`. `ResolvedCharacterSchema` ends with
  `species: z.string()`. `CharacterEntranceEventSchema` has `species, variant, position, size,
  flip, durationMs, panelSlot?`. Discriminated unions (`StageEventSchema`,
  `CompiledEpisodeSchema`) need no edit — they pick up the field via the member schemas.
- `characterStates.ts`: `ResolvedCharacterState` lacks `videoShape`; `applyEntrance` is the
  sole setter from the entrance event; other mutators don't clobber it.
- `VideoOverlay.tsx` (`@sa/episode-visuals`): `VideoShape = "rect" | "rounded-rect" | "circle"
  | "hexagon" | "sticker-card-tilted"`; `clipFor()` has a `default` branch (unknown shape →
  rounded-rect), and `SafeVideo` returns null on falsy src — so even a bad shape degrades, it
  doesn't crash.
- Reference fixture `fixture-attention-video-overlay`: Rod has two `characterEntrance` events
  (`variant: intro` → expect `rounded-rect`; `variant: closing` → expect `sticker-card-tilted`).
  Compiled IR currently shows those entrance events **without** `videoShape` — that absence is
  exactly what hops 2–4 fill in.
```

# T5 `phase-e1-video-overlay` — Current-State & Continuation Brief

**Status date:** 2026-06-01
**Companion to:** SOW Rev 20 (the *plan*) and `SOW-videoshape-thread.md` (the one remaining cut).
**Audience:** a fresh Claude session picking up T5 with no prior context.

> Read Rev 20 for the *why* and the original architecture. Read **this** for *where we actually
> are*, because the implementation diverged from Rev 20 in several places once real footage hit
> the renderer. Where they conflict, **this brief is authoritative for as-built behavior.**

---

## §0 Headline status

**T5 is functionally complete and renders end-to-end on real operator footage.** The headline
acceptance criterion (Rev 20 §10.7) is met and exceeded: instead of the synthetic 1-second test
fixture, the operator recorded two real clips on a DJI camera, and the full episode
`fixture-attention-video-overlay` renders correctly — Rod's video overlay composited into the
illustrated scene, audio extracted and transcribed, captions/bubbles synced, music, drawn
characters, and outro all landing.

**One cosmetic item remains:** the authored per-moment `videoShape` is not yet driving the cutout
(every Rod clip renders as a circle). That work is fully specified in `SOW-videoshape-thread.md` —
it is the next and likely last T5 cut. Nothing else is outstanding.

The repo is **green** (`make verify-full` / `tsc -b`, `make lint:ci` `--max-warnings=0`) as of the
last applied cut.

---

## §1 What shipped after Rev 20's core build

Rev 20's core payload (the registries, `VideoOverlay`/`SafeVideo` leaves, `VideoOverlayDispatcher`,
the `05.65-extract-video-audio` stage, schema fields, orchestrator species threading, harness cases,
content-collections seam) shipped across earlier sessions. This session (the 4th) drove that code
through a **real end-to-end render**, fixing each failure as it surfaced. These nine cuts are all
applied and green; they are **runtime-discovered** — Rev 20, written before any render, could not
have predicted them:

1. **`recording-normalize`** — `scripts/normalize-recordings.mjs`: camera-agnostic (ffprobe-detect →
   canonical MP4/H.264/AAC), sha-idempotent via `.normalized.json`, non-destructive, `--dry-run`/
   `--force`/`--dir`. Makefile `normalize-recordings` target. Lets the operator record on any device
   (DJI, phone, etc.) and get a canonical clip the pipeline accepts. **04-resolve** sets video
   `audioFile = recordings/<speaker>/<variant>.mp4` from the speaker's char-ref variant.
2. **`resolve-clippath-fix`** — TS2339: `m.audio.speaker` lost narrowing inside a `.find()` closure
   (widened to `AudioBlock`). Hoisted `const speaker = m.audio.speaker;` into the narrowed scope.
   *(Reusable lesson: in resolve, hoist `m.audio.<field>` to a const before using it inside
   `.map`/`.find`/`.filter` callbacks — TS narrowing is lost in closures.)*
3. **`fixture-variants`** — added `variant: intro` / `variant: closing` to the two Rod refs in the
   fixture. Fixed extract failing on a missing `default.mp4`.
4. **`link-recordings`** — added one symlink `public/recordings → $SA_MEDIA_ROOT/recordings` to the
   Makefile `link-media` target. Fixed render-preflight missing `public/recordings`.
5. **`resolve-video-convention`** — `resolveVideoAsset` now **derives** `media/recordings/<id>/
   <variant>.mp4` by convention (new `deriveVideoPath` helper) when the registry lacks the variant
   key; explicit registry entries still win. Fixed a render 404 on `default.mp4` for the intro/
   closing variants (which aren't in `ROD_ASSETS`). Image `resolveAsset` untouched.
6. **`disable-scene-ambient`** — `05-emit` no longer auto-injects a per-scene ambient loop
   (`ambientFileFor` returns `null` for all scenes; `emitAmbientEvent` early-returns). Fixed a 404 on
   `audio/ambient/lab-loop.mp3` (auto-injected, file absent). System-wide; re-enable by restoring the
   path in `ambientFileFor`. **Requires IR recompile** (it changes emit output).
7. **`speaker-only`** — `VideoOverlayDispatcher` filter is now
   `s.species === "video-human" && s.characterId === activeSpeaker`, so Rod's overlay renders **only
   while he is the active speaker**. Fixed a 404 on `default.mp4` at listener moments (where Rod had
   no variant). **This supersedes Rev 20 §5.7 Case B** ("render the muted video"): the as-built choice
   is to **hide** the non-speaking video character, per operator decision.
8. **`clip-time`** — wrapped each video leaf in `<Sequence from={msToFrames(s.enteredAtMs, fps)}
   layout="none">`. Fixed the *second* clip rendering **frozen**: `OffthreadVideo` derives its playhead
   from the composition frame, so a clip mounted at t=39s seeks past the end of an ~18s clip and holds
   the last frame. The `Sequence` offset rebases the clip's playhead to its own t=0. The leaf's
   kinematics are prop-driven (absolute `tMs`), so the `Sequence` only affects the video playhead — no
   kinematics regression. *(Reusable Remotion lesson: offset late clips with `<Sequence from=>`;
   `trimBefore`/`trimAfter` only trim content, they don't offset.)*
9. **`outro-timing`** — `loader.ts` now computes `durationInFrames = contentFrames + OUTRO_DURATION_F`
   (was content-only), and the constant moved to a new zero-import leaf module
   `comic-episodes/src/components/outroTiming.ts` (single source of truth, re-exported by
   `EpisodeOutro` for back-compat). Fixed the outro fading in *over* the final moment's still-playing
   audio — it now plays as its own tail after content ends.

---

## §2 As-built architecture (divergences from Rev 20 flagged)

The carry-forward design is intact: video overlays are characters (Rev 20 §5.1); a clip is a
`variant` (§5.2); shared contract not implementation (§5.3); the kinematics chain is reused (§5.4);
`audioSource` discriminates (§5.5); sticker policy lives in `StickerWrapper` (§5.8). What changed:

**DIVERGENCE 1 — video characters author normal `speech` moments, not `hold`.**
Rev 20 §5.7 designed "Case A = `audio.kind: hold` + a video character." The as-built path is cleaner:
the author writes a **normal `speech` moment** with the video character as `speaker`, and **04-resolve
tags `audioSource: "video"` by species** (it infers `isVideoSource` from `speciesById`) and rewrites
`audioFile` to the recording. *IR proof:* in `fixture-attention-video-overlay.ir.json`, `intro-rod-01`
is `{kind:"speech", speaker:"rod", audioSource:"video", audioFile:"recordings/rod/intro.mp4"}`. The
synthetic-VoiceEvent-for-a-hold-moment machinery in Rev 20 §5.7/§6.5 was therefore **not the shipped
path** — the standard speech emission path handles it because the moment *is* speech. Consequently the
bubble also emits via the **normal `buildBubbleEvents` speech branch** — no special hold-video bubble
case was needed.

**DIVERGENCE 2 — non-speaking video character is hidden, not muted.** (Cut 7, above.) Rev 20 §5.7
Case B said render the muted video; as-built hides it.

**DIVERGENCE 3 — the bubble shows authored text, not the ASR transcript.** Rev 20 §6.6 specified the
ASR-join fills `event.text` *only when it is empty*. The fixture authors a placeholder line for Rod
("expected/placeholder — the real caption is whatever Rod says on tape"), so `text` is non-empty and
the **join is skipped → the bubble shows the authored placeholder**, while `wordTimings` carry the
actual spoken words. *IR proof:* `observe-rod-02` voice `text` = authored "Ha — okay. So the trade
is…" but `wordTimings` spell the actual take "Huh? Okay, so the trick is… Good to know." The operator
reports the bubble as "correct," so **treat this as an open product decision, not a bug** (§6 below).

**Path/convention reality (two roots, same file):**
- `$SA_MEDIA_ROOT = /Users/riverar/Documents/SA_Media`.
- **Extract** (`05.65`) reads `path.join(SA_MEDIA_ROOT, event.audioFile)`, so the video event's
  `audioFile` is **SA_MEDIA_ROOT-relative**: `recordings/rod/<variant>.mp4`.
- **Render** (`ROD_ASSETS` / `resolveVideoAsset`) returns a **publicDir-relative** path:
  `media/recordings/rod/<variant>.mp4`, served via `staticFile()` through the `public/media →
  $SA_MEDIA_ROOT` symlink. Same file, two roots — by design.
- `resolveVideoAsset(id, variant)` **derives** `media/recordings/<id>/<variant>.mp4` by convention
  when `ROD_ASSETS` lacks the variant key; explicit registry entries win.
- Symlinks (Makefile): `public/media → $SA_MEDIA_ROOT`, `public/compiled → $SA_MEDIA_ROOT/compiled`,
  `public/recordings → $SA_MEDIA_ROOT/recordings`.
- Scene auto-ambient is **disabled system-wide** (cut 6).
- IR `schemaVersion: 3`. Species seen in the fixture: `video-human` (rod), `human` (profrod),
  `robot` (mator), `duck-mage` (quackster).
- Variants exercised: `intro`, `closing` (the seed `RodVariant` was only `"default"`; the others
  resolve via the convention helper).

---

## §3 The proven end-to-end pipeline

This chain is confirmed working on real footage:

```
record (any device)
  → make normalize-recordings          # ffprobe-detect → canonical MP4/H264/AAC, idempotent
  → content-gen / author .md           # video char authored as a normal `speech` moment
  → compile: 04-resolve                # infers audioSource=video by species; audioFile→recordings/<id>/<variant>.mp4
            05-emit                     # standard speech VoiceEvent + bubble; characterEntrance carries species
  → materialize: 05.5 translate
                 05.65 extract-video-audio   # ffmpeg MP4→WAV, sha-cached under .narrative-cache/video-audio/
                 05.6 synth              # SKIPS audioSource=video events
                 05.7 align              # Speechmatics on the WAV → wordTimings/durationMs (+text-join if empty)
                 05.8 retime             # walks voice events generically; video event rides through
  → link-media + link-compiled + link-recordings   # symlinks into $SA_MEDIA_ROOT
  → remotion render:
       resolveVideoAsset (registry or convention) → publicDir path
       VideoOverlayDispatcher: species===video-human AND characterId===activeSpeaker (speaker-gated)
       each leaf wrapped in <Sequence from={enteredAtMs}>  (clip-local playback)
       EpisodeOutro as its own tail (content + OUTRO_DURATION_F)
```

**To re-run the fixture:**
```bash
make episode-render episode=fixture-attention-video-overlay ratio=1x1
# Operator's two clips live at:
#   $SA_MEDIA_ROOT/recordings/rod/intro.mp4
#   $SA_MEDIA_ROOT/recordings/rod/closing.mp4
```
If you change anything in the **compiler** (04-resolve / 05-emit), the cached IR is stale — delete
`.episode-cache/fixture-attention-video-overlay.ir.json` before re-rendering (sourceHash caching keys
on the `.md`, not on compiler-logic changes). Render-only changes (dispatchers, leaves, loader) do not
need a recompile.

---

## §4 Remaining work — the `videoShape` thread

The only open item. Authors already write `characters[].videoShape` (validated at authoring); it is
dropped before render, so every Rod clip is a circle. The full, six-hop fix — content-collections →
04-resolve → `@sa/episode-ir` schema (both `ResolvedCharacterSchema` and `CharacterEntranceEventSchema`,
which are `.strict()`) → 05-emit → `characterStates` → `VideoOverlayDispatcher` — is specified in
**`SOW-videoshape-thread.md`**, including the strict-schema crash gotcha, the entrance-only rationale,
and the mandatory IR recompile. Ship it as one atomic tarball; partial application either crashes the
render (schema) or silently keeps the circle (state/dispatcher).

After it lands: intro → `rounded-rect`, closing → `sticker-card-tilted`, drawn characters unaffected.

---

## §5 Acceptance-criteria reconciliation (Rev 20 §10)

| # | Criterion | Status |
|---|-----------|--------|
| 1 | `typecheck` 0 | ✅ green |
| 2 | `lint:ci` 0 | ✅ green |
| 3 | `viz-discovery-audit` finds `VideoOverlay` | ✅ (earlier session) |
| 4 | `make verify` 0 | ✅ |
| 5 | harness `video-overlay/default` renders | ✅ (earlier session) |
| 6 | harness `video-overlay/neutral-hold` renders | ✅ (earlier session) |
| 7 | **fixture renders end-to-end** (overlay + transcript bubble + reveal; missing-MP4 E/W behavior) | ✅ **exceeded — real footage, both clips, audio+caption+music+outro correct** |
| 8 | variant w/o registry entry → typecheck error | ✅ Seam 1 (note: convention helper now also resolves unregistered variants at render; the *type* gate is unchanged) |
| 9 | non-existent variant in YAML → build error | ✅ Seam 1 |
| 10 | missing MP4 → E by default, W with `--allow-placeholders` | ✅ Seam 2 |
| 11–13 | README sections + breadcrumb | ✅ |

Caveat on #7's "transcript bubble": it currently displays the **authored** line, not the ASR join,
because the author supplied placeholder text (§2 Divergence 3). Functionally a bubble renders with
word-level reveal; whether it should show the *spoken* words is the open decision in §6.

---

## §6 Known divergences & open observations (for the operator to rule on)

1. **Bubble text source for video characters.** As-built, an authored non-empty line wins; the ASR
   transcript only fills an empty `text`. The fixture's own comment says the on-tape words should be
   the caption. If the operator wants the *spoken* words to always drive the video bubble, change
   `05.7-align` to overwrite `text` for `audioSource === "video"` events unconditionally (not just
   when empty) — but confirm with the operator first, since it changes authored-caption behavior for
   all video moments and could surprise writers who intentionally clean up disfluencies.
2. **Reveal drift when authored ≠ spoken.** Because the bubble reveal uses `wordTimings` (actual,
   e.g. 28 tokens) against the displayed authored string (fewer/different words), the word-reveal can
   desync when the take diverges from the script. Not observed as a problem at current clip lengths;
   worth a glance if a future clip's script and take diverge a lot.
3. **`RodVariant` seed is just `"default"`.** The real variants (`intro`, `closing`) resolve through
   the convention helper, not the registry. If you want the Seam-1 typecheck guard (criterion 8) to
   actually constrain real variants, add `intro`/`closing` to `RodTypes.ts` + `ROD_ASSETS`. Otherwise
   the convention path silently accepts any variant name.
4. **Rod's role.** Locked cast: **rod = video-human HOST** (opens, poses the framing question,
   observes — *not* a teacher). **profrod = the drawn teacher.** Do not "fix" Rod into a teacher or
   merge the two. (Rev 20 §6.1's draft bible said `role: teacher`; the as-built role is host/narrator.)

---

## §7 Established patterns (reuse for future video work)

- **Resolve closures:** hoist `m.audio.<field>` to a `const` before using inside `.map`/`.find`/
  `.filter` — TS narrowing is lost in closures (cut 2).
- **Remotion clip offset:** late clips need `<Sequence from={enterFrame}>`; `OffthreadVideo`'s
  playhead is composition-frame-derived, and `trimBefore`/`trimAfter` only trim, they don't offset
  (cut 8).
- **Single source of truth for shared constants** beats duplicated literals that must silently agree
  (`outroTiming.ts`, cut 9; the same reasoning drives the `videoShape` enum placement in the pending
  SOW).
- **Compiler changes ⇒ recompile the IR** (delete the cache); render-only changes don't (§3).
- **Two roots, same file:** SA_MEDIA_ROOT-relative for the extract stage, publicDir-relative for the
  renderer, bridged by the `public/media` symlink.
- **Tarball discipline:** idempotent installers, `.bak` on first touch, `--check`/`--repo`,
  `detect_repo` via `content-collections.ts`, breadcrumb to `.sa-applied-tarballs.log`, read-before-
  edit, Python edit helpers gated on sentinels, mock (apply + idempotent re-apply + paren/brace
  balance) before shipping. ~37 cuts have followed this; keep to it.

---

## §8 Handoff checklist for the next session

1. Read this brief, then `SOW-videoshape-thread.md`. Skim Rev 20 §0/§4/§5 for background only — this
   brief overrides it where they differ.
2. `cat .sa-applied-tarballs.log` — confirm the nine §1 cuts are present and the videoShape cut is not.
3. Confirm the tree is green (`make verify-full`, `make lint:ci`).
4. Implement `SOW-videoshape-thread.md` as one tarball (read the three repo files it names first; the
   IR schema and `characterStates.ts` are already captured in that SOW's context).
5. Operator applies, typechecks, **deletes the IR cache** (compiler change), re-renders the fixture at
   `ratio=1x1`, confirms intro=rounded-rect / closing=sticker-card-tilted.
6. If green and shapes correct, T5 is **done**. Then raise the §6 open decisions (bubble text source,
   `RodVariant` registry seeding) with the operator, and schedule the Rev 20 §12.1 follow-ups
   (`convention-scaffolding-generator`, `convention-variant-coverage-invariant`).

When anything is ambiguous that neither this brief nor the SOW resolves — **ask the operator before
guessing.** That rule is why this feature is green.

---

*End of current-state brief. Pairs with `SOW-videoshape-thread.md` (remaining work) and SOW Rev 20
(original plan).*

# SOW — T5 `phase-e1-video-overlay` — **CLOSEOUT / Current-State Brief**

**Status date:** 2026-06-01
**Status:** ✅ **DONE.** Renders end-to-end on real footage, with authored cutout shapes.
**Supersedes for ongoing work:** SOW Rev 20 (the plan), the 2026-06-01 Current-State brief
(pre-videoShape), and `SOW-videoshape-thread.md` (the final cut — now shipped). Revs 18/19 are
archived history. Where any of those conflict with this document, **this is authoritative for
as-built behavior.**
**Audience:** a fresh Claude session. You do **not** need to build anything in T5. Read this to
know what shipped, why it diverged from the plan, what's deliberately deferred, and where to go
next (T6+). Read the older docs only for archaeology.

> One-line orientation: T5 added *video-character* support — Rod, a recorded human host, composited
> as a sticker-cutout MP4 into the illustrated comic scene, with his audio extracted from the clip,
> transcribed, and synced to bubbles/captions like any other speaker. It is complete and green.

---

## §0 Headline status

**T5 is functionally and cosmetically complete.** The reference episode
`fixture-attention-video-overlay` renders end-to-end on **real operator footage** (two clips shot
on a DJI camera): Rod's video overlay composited into the scene, audio extracted + transcribed,
captions/bubbles synced, music, drawn characters, outro — all landing. As of the final cut, the
authored per-moment **`videoShape`** now drives the cutout: **Rod's intro renders as a
`rounded-rect`, his closing as a `sticker-card-tilted`**, drawn characters unaffected.

The tree is **green**: `make verify-full` / `tsc -b` and `make lint:ci` (`--max-warnings=0`) pass
as of the last applied cut (`phase-e1-video-overlay-videoshape-thread`, 2026-06-01T16:47Z).

**Nothing in T5 is outstanding.** What remains are (a) deferred *product decisions* for the
operator to rule on (§6), and (b) scheduled *follow-up tarballs* that are separate deliverables, not
T5 work (§7). The next build tarball is **T6 `phase-e2-paper-anchor`** (independent of T5).

---

## §1 What shipped, in order (the full tarball trail)

T5 did **not** ship as the single file-set the plan (Rev 20 §8) imagined. It shipped as **~30 small
cuts** across several sessions, because real footage surfaced failure modes no pre-render plan could
predict. This is the actual `.sa-applied-tarballs.log` order, grouped:

**Prerequisite (cleared the `rod` id collision before T5):**
```
fix-comic-slides-rod-variant-guard        2026-05-31T02:38Z
```
(plus the nine earlier `rename-rod-to-profrod*` + `episode-ir-*` + `profrod-*` cuts, 2026-05-29/30,
that renamed the cartoon `rod → profrod` and freed `rod` for the video character.)

**Core T5 build (foundation → first render attempt), session 3:**
```
phase-e1-video-overlay-foundation             (types.ts, RodTypes/RodRegistry, resolveVideoAsset)
phase-e1-video-overlay-species                (species on schema/state/entrance; orchestrator thread)
phase-e1-video-overlay-primitive              (VideoOverlay.tsx + SafeVideo.tsx)
phase-e1-video-overlay-primitive-fix
phase-e1-video-overlay-stickerwrapper-export
phase-e1-video-overlay-dispatcher             (VideoOverlayDispatcher.tsx)
phase-e1-video-overlay-voice-schema           (audioSource discriminator on VoiceEvent)
phase-e1-video-overlay-extract-stage          (05.65-extract-video-audio)
phase-e1-video-overlay-synth-complexity       (05.6-synth skips audioSource=video)
phase-e1-video-overlay-sow-audio-architecture
phase-e1-video-overlay-timing-util
phase-e1-video-overlay-audiosource-thread
phase-e1-video-overlay-transcribe             (05.7-align text-join for video events)
phase-e1-video-overlay-bubble-fallback        (BubbleDispatcher displayText fallback)
phase-e1-video-overlay-rod-character          (bible.md, voice.yaml, etc.)
phase-e1-video-overlay-videoshape             (content-collections videoShape enum — AUTHORING only)
phase-e1-video-overlay-link-media
phase-e1-video-overlay-acceptance
phase-e1-video-overlay-allow-placeholders
phase-e1-video-overlay-fixture
phase-e1-video-overlay-resolve-videosource
phase-e1-video-overlay-rod-character-rev2
phase-e1-video-overlay                        (the roll-up)
phase-e1-video-overlay-fixture-v2
```

**Runtime-discovered fixes (driving real footage through the renderer), session 4 — the nine the
Current-State brief documented:**
```
phase-e1-video-overlay-recording-normalize        (scripts/normalize-recordings.mjs; any camera → canonical MP4)
phase-e1-video-overlay-resolve-clippath-fix        (TS2339: hoist m.audio.speaker const before .find() closure)
phase-e1-video-overlay-fixture-variants            (variant: intro / closing on the two Rod refs)
phase-e1-video-overlay-link-recordings             (public/recordings symlink)
phase-e1-video-overlay-resolve-video-convention    (deriveVideoPath: media/recordings/<id>/<variant>.mp4 by convention)
phase-e1-video-overlay-disable-scene-ambient       (ambientFileFor → null; killed a 404 on lab-loop.mp3)
phase-e1-video-overlay-speaker-only                (dispatcher renders Rod ONLY while he is active speaker)
phase-e1-video-overlay-clip-time                   (<Sequence from={enteredAtMs}> rebases late clips' playhead)
phase-e1-video-overlay-outro-timing                (durationInFrames = content + OUTRO_DURATION_F)
```

**The final cosmetic cut (this session) — threads authored shape to the cutout:**
```
phase-e1-video-overlay-videoshape-thread           2026-06-01T16:47Z  ← LAST, closes T5
```

> The `-videoshape` cut (session 3) added the **authoring** field to `content-collections.ts`. The
> `-videoshape-thread` cut (this session) actually **threaded it through to render**. They are two
> different cuts; both are needed and both are present.

---

## §2 The videoShape thread — what the final cut did (and the SOW's one gap)

The authored `characters[].videoShape` (enum: `rect | rounded-rect | circle | hexagon |
sticker-card-tilted`) was validated at authoring time but **silently dropped** before render — the
dispatcher fed a hardcoded `"circle"`. The final cut threaded it through. **As-built, this was a
7-edit change, not the 6 the SOW specified.** The edits:

| Hop | File | Edit |
|----|------|------|
| 3 (gate, first) | `packages/episode-ir/src/schema.ts` | `VideoShapeSchema` enum (inline, parallel to `VideoOverlay.tsx`'s union — **no cross-package import**) + optional `videoShape` on **both** `ResolvedCharacterSchema` and `CharacterEntranceEventSchema`. Both are `.strict()`. |
| **2a (NOT in SOW)** | `packages/episode-compiler/src/stages/02-validate.ts` | added `videoShape?: VideoShape` to the `CharacterRef` interface + a `readVideoShape()` narrowing helper + populated it in `validateCharacterRef`. **Required:** without it, hop 2's `c.videoShape` read is `error`-typed → `tsc` TS2339 + `@typescript-eslint/no-unsafe-assignment`. The SOW assumed the field flowed cleanly; it does not — the intermediate validate-layer `CharacterRef` had no such field. |
| 2 | `04-resolve.ts` (`getBaseCharacters`) | `videoShape: c.videoShape` on the resolved character (explicit-map path; the inherit path spreads it for free). |
| 4 | `05-emit.ts` (`emitCharacterEntrance`) | `videoShape: c.videoShape` onto the `characterEntrance` stage event. |
| 5 | `comic-episodes/src/timeline/characterStates.ts` | `VideoShape` import + `videoShape?` on `ResolvedCharacterState` + copy in `applyEntrance`. |
| 6 | `comic-episodes/src/dispatchers/VideoOverlayDispatcher.tsx` | `shape={state.videoShape ?? DEFAULT_VIDEO_SHAPE}` (kept the existing `"circle"` constant as the fallback, so unauthored video chars are unchanged). |

**Why entrance-only is correct:** `videoShape` is an entrance-time property. Rod enters twice (intro
span, exits, re-enters for closing); each `characterEntrance` carries its own shape, `applyEntrance`
sets it once, and the other mutators (`applyVariant`/`applyPosition`/`applyAction`) leave it
untouched, so it persists for that appearance. The listener moments author `videoShape: circle` but
Rod is speaker-gated (not rendered as video there), so those values are inert.

**The two failure modes the SOW warned about (both avoided):** editing resolve/emit but not the
`.strict()` schema → hard crash at IR load on the unknown key; editing the schema but not the
state-fold/dispatcher → silently stays circular. All edits shipped atomically; `verify.sh` asserts
every hop.

> **Reusable lesson (now proven twice — cf. cut 2 `resolve-clippath-fix`):** the compiler's
> *validate layer* (`02-validate.ts` `CharacterRef`) is a distinct, deliberately-loose type from the
> IR's `ResolvedCharacterSchema`. Any new per-moment character field must be added to **both**, or
> the resolve-layer read is `error`-typed. The SOW's 6-hop count missed this because it only traced
> the IR types, not the validate-layer interface the resolver actually reads from.

---

## §3 As-built architecture (divergences from Rev 20, all intentional)

The carry-forward design is intact: video overlays are characters (Rev 20 §5.1); a clip is a
`variant` (§5.2); shared contract not implementation (§5.3); the kinematics chain is reused (§5.4);
`audioSource` discriminates (§5.5); sticker policy lives in `StickerWrapper` (§5.8). **Six
divergences** from the written plan, each a deliberate as-built choice:

**DIVERGENCE 1 — video characters author normal `speech` moments, not `hold`.** Rev 20 §5.7 designed
"Case A = `audio.kind: hold` + a video character." As-built is cleaner: the author writes a **normal
`speech` moment** with the video character as `speaker`, and **04-resolve tags `audioSource:
"video"` by species** (infers `isVideoSource` from `speciesById`) and rewrites `audioFile` to the
recording. The synthetic-VoiceEvent-for-a-hold-moment machinery in Rev 20 §5.7/§6.5 was **not the
shipped path** — standard speech emission handles it, and the bubble emits via the normal
`buildBubbleEvents` speech branch. No special hold-video bubble case exists.

**DIVERGENCE 2 — non-speaking video character is hidden, not muted.** (Cut `speaker-only`.) Rev 20
§5.7 Case B said render the muted video; as-built **hides** it. The dispatcher filter is
`s.species === "video-human" && s.characterId === activeSpeaker`. (Also avoids resolving a clip the
silent listener ref doesn't have — its variant defaults to `"default"`, and there's no `default.mp4`
for Rod.)

**DIVERGENCE 3 — the bubble shows authored text, not the ASR transcript.** Rev 20 §6.6 specified the
ASR-join fills `event.text` only when empty. The fixture authors a placeholder line for Rod, so
`text` is non-empty → the join is skipped → the bubble shows the authored placeholder, while
`wordTimings` carry the actual spoken words. The operator reports the bubble as "correct," so this is
an **open product decision (§6), not a bug.**

**DIVERGENCE 4 — videoShape threading needed a 7th edit (02-validate).** See §2.

**DIVERGENCE 5 — scene auto-ambient is disabled system-wide.** (Cut `disable-scene-ambient`.)
`ambientFileFor` returns `null` for all scenes; `emitAmbientEvent` early-returns. Re-enable by
restoring the path in `ambientFileFor`. **Changes emit output → requires IR recompile.**

**DIVERGENCE 6 — unregistered variants resolve by convention at render.** (Cut
`resolve-video-convention`.) `resolveVideoAsset` derives `media/recordings/<id>/<variant>.mp4` when
`ROD_ASSETS` lacks the key; explicit registry entries still win. The seed `RodVariant` is only
`"default"`; `intro`/`closing` resolve via the convention helper, **not** the registry — so the
Seam-1 typecheck guard (Rev 20 criterion 8) does not actually constrain the real variants (§6.3).

**Path/convention reality (two roots, same file):**
- `$SA_MEDIA_ROOT = /Users/riverar/Documents/SA_Media`.
- **Extract** (`05.65`) reads `path.join(SA_MEDIA_ROOT, event.audioFile)` → `audioFile` is
  **SA_MEDIA_ROOT-relative**: `recordings/rod/<variant>.mp4`.
- **Render** (`resolveVideoAsset`) returns **publicDir-relative**:
  `media/recordings/rod/<variant>.mp4`, served via `staticFile()` through `public/media →
  $SA_MEDIA_ROOT`.
- Symlinks (Makefile): `public/media`, `public/compiled`, `public/recordings` → into `$SA_MEDIA_ROOT`.
- IR `schemaVersion: 3`. Fixture species: `video-human` (rod), `human` (profrod), `robot` (mator),
  `duck-mage` (quackster).

---

## §4 The proven end-to-end pipeline

Confirmed working on real footage, with shapes:

```
record (any device)
  → make normalize-recordings          # ffprobe-detect → canonical MP4/H264/AAC, sha-idempotent
  → author .md                          # video char = normal `speech` moment; videoShape per appearance
  → compile: 02-validate                # CharacterRef carries videoShape (readVideoShape narrow)
            04-resolve                   # audioSource=video by species; audioFile→recordings/<id>/<variant>.mp4; videoShape copied
            05-emit                      # speech VoiceEvent + bubble; characterEntrance carries species + videoShape
  → materialize: 05.5 translate
                 05.65 extract-video-audio    # ffmpeg MP4→WAV, sha-cached
                 05.6 synth               # SKIPS audioSource=video
                 05.7 align               # Speechmatics on WAV → wordTimings/durationMs (+text-join if empty)
                 05.8 retime              # rides through generically
  → link-media + link-compiled + link-recordings
  → remotion render:
       resolveVideoAsset (registry or convention) → publicDir path
       VideoOverlayDispatcher: species===video-human AND characterId===activeSpeaker (speaker-gated)
       characterStatesAt fold → state.videoShape → <VideoOverlay shape=…>   ← the cut we shipped
       each leaf wrapped in <Sequence from={enteredAtMs}>  (clip-local playback)
       EpisodeOutro as its own tail (content + OUTRO_DURATION_F)
```

**Re-run the fixture:**
```bash
# ⚠ Any compiler change (02-validate / 04-resolve / 05-emit) ⇒ the cached IR is stale.
# sourceHash keys on the .md, not on compiler logic. Delete it first:
rm -f .episode-cache/fixture-attention-video-overlay.ir.json
make episode-render episode=fixture-attention-video-overlay ratio=1x1
# Operator's clips: $SA_MEDIA_ROOT/recordings/rod/{intro,closing}.mp4
```
Render-only changes (dispatchers, leaves, loader) do **not** need a recompile. If shapes ever look
circular again, the IR was served from cache — delete it and re-render.

---

## §5 Acceptance — final reconciliation (Rev 20 §10)

| # | Criterion | Status |
|---|-----------|--------|
| 1 | `typecheck` 0 | ✅ |
| 2 | `lint:ci` 0 | ✅ |
| 3 | `viz-discovery-audit` finds `VideoOverlay` | ✅ |
| 4 | `make verify` 0 | ✅ |
| 5 | harness `video-overlay/default` renders | ✅ |
| 6 | harness `video-overlay/neutral-hold` renders | ✅ |
| 7 | **fixture renders end-to-end** | ✅ **exceeded — real footage, both clips, audio+caption+music+outro correct, + authored shapes (intro=rounded-rect, closing=sticker-card-tilted)** |
| 8 | variant w/o registry entry → typecheck error | ⚠️ type gate intact, but the convention helper resolves unregistered variants at render (§3 Div 6, §6.3) |
| 9 | non-existent variant in YAML → build error | ✅ (Seam 1) |
| 10 | missing MP4 → E default, W with `--allow-placeholders` | ✅ (Seam 2) |
| 11–13 | README sections + breadcrumb | ✅ |

Caveat on #7's "transcript bubble": it shows the **authored** line, not the ASR join, because the
author supplied placeholder text (§3 Div 3) — the open decision in §6.1.

---

## §6 Deferred product decisions (operator rules; NOT bugs, NOT T5 work)

1. **Bubble text source for video characters.** As-built, an authored non-empty line wins; the ASR
   transcript only fills an empty `text`. The fixture's own comment says the on-tape words should be
   the caption. If the operator wants *spoken* words to always drive the video bubble, change
   `05.7-align` to overwrite `text` for `audioSource === "video"` unconditionally — but **confirm
   first**, since it changes authored-caption behavior for all video moments (writers may
   intentionally clean up disfluencies).
2. **Reveal drift when authored ≠ spoken.** The bubble reveal uses `wordTimings` (actual tokens)
   against the displayed authored string; word-reveal can desync when take diverges from script. Not
   a problem at current clip lengths; watch it if a future script/take diverge a lot.
3. **`RodVariant` seed is just `"default"`.** Real variants (`intro`, `closing`) resolve via the
   convention helper, not the registry. To make the Seam-1 typecheck guard (criterion 8) actually
   constrain real variants, add `intro`/`closing` to `RodTypes.ts` + `ROD_ASSETS`. Otherwise the
   convention path silently accepts any variant name.
4. **Rod's role.** Locked cast: **rod = video-human HOST** (opens, poses the framing question,
   observes — *not* a teacher). **profrod = the drawn teacher.** Do not merge them or "fix" Rod into a
   teacher. (Rev 20 §6.1's draft bible said `role: teacher`; as-built role is host/narrator.)

---

## §7 Scheduled follow-ups & next work (all separate deliverables)

- **`convention-scaffolding-generator`** (Rev 20 §12.1, within 3 tarballs of T5): `make
  new-video-variant CHARACTER=<id> VARIANT=<id>` — adds the variant to the union + registry entry,
  scaffolds the recording dir, prints next steps. Would also subsume §6.3.
- **`convention-variant-coverage-invariant`** (within 5 of T5): `make verify-variant-coverage` walks
  every episode, asserts each `(characterId, variant)` has a registry entry / resolvable path.
- **Hygiene:** revert the `render-diagnostics` lint OOM workaround
  (`NODE_OPTIONS=--max-old-space-size=6144`) in **T16**.
- **Deferred T5 design (Rev 20 §12.2):** Case C (explicit video speaker) / Case D (multi-video
  parallel-stream); explicit `suppressBubble`/`suppressCaptions` flag; `voice.yaml` optionality for
  video species; MP4 metadata-only cache invalidation; build-time codegen for the Seam-1 refine when
  ≥3 video characters exist.

**Roster after T5 (next build tarball is T6):**
```
T5  phase-e1-video-overlay        ✅ DONE (this brief)
T6  phase-e2-paper-anchor         ← NEXT (independent of T5)
T9  phase-e5-point-cloud-diagram  pending
T10 code-block                    pending
T11 phase-e6-sequence-diagram     pending
T12 phase-e7-graph-diagram        pending
T13 probability-distribution      pending
T14 phase-e-compile-integration   pending
T15 Phase F TermBindingLimb       pending
T16 phase-z-lint-modernize        pending
```

---

## §8 Established patterns (reuse for all future cuts)

- **Validate layer ≠ IR layer.** A new per-moment character field must be added to **both**
  `02-validate.ts` `CharacterRef` *and* `episode-ir` `ResolvedCharacterSchema`, or the resolver's
  read is `error`-typed (TS2339 + no-unsafe-assignment). *This is the lesson the videoShape cut added
  — the SOW's hop count missed it.*
- **Resolve closures:** hoist `m.audio.<field>` to a `const` before using inside `.map`/`.find`/
  `.filter` — TS narrowing is lost in closures (cut `resolve-clippath-fix`).
- **Remotion clip offset:** late clips need `<Sequence from={enterFrame}>`; `OffthreadVideo`'s
  playhead is composition-frame-derived, and `trimBefore`/`trimAfter` only trim, they don't offset
  (cut `clip-time`).
- **Single source of truth for shared constants** beats duplicated literals that must silently agree
  (`outroTiming.ts`; the parallel inline `VideoShapeSchema` kept structurally identical to
  `VideoOverlay.tsx`'s union — verified member-by-member, no cross-package import to avoid coupling).
- **Compiler changes ⇒ recompile the IR** (delete the cache); render-only changes don't (§4).
- **Two roots, same file:** SA_MEDIA_ROOT-relative for extract, publicDir-relative for render,
  bridged by the `public/media` symlink.
- **Strict-schema gotcha:** every `@sa/episode-ir` schema is `.strict()`. Writing an un-declared key
  into the IR throws at `CompiledEpisodeSchema.parse()` (loader). Schema edit must precede/accompany
  any new emitted field.
- **Tarball discipline (~50 cuts have followed it):** idempotent installers gated on sentinels,
  `.bak` on first touch, `--check`/`--repo`/`--help`, `detect_repo` via `content-collections.ts`,
  breadcrumb to `.sa-applied-tarballs.log`, read-before-edit Python helpers that match a **unique
  anchor** and `fail()` loud (exit 3), and mock-test (apply + idempotent re-apply + paren/brace
  balance + verify) before shipping. For schema cuts, add a zod smoke test (valid passes, bad-enum
  fails, omitted-optional passes, unknown-key still rejected) and — for type-flow cuts — a real
  `tsc --noEmit` + `eslint --max-warnings=0` reproduction.

---

## §9 Handoff checklist for the next session

1. **T5 needs nothing.** Confirm: `cat .sa-applied-tarballs.log | tail -1` shows
   `phase-e1-video-overlay-videoshape-thread … applied`. If the operator re-rendered and shapes are
   right (intro=rounded-rect, closing=sticker-card-tilted), T5 is closed.
2. Confirm the tree is green (`make verify-full`, `make lint:ci`).
3. If the operator wants to act on §6 (bubble text source, `RodVariant` registry seeding), those are
   small, well-scoped cuts — raise them, don't guess the decision.
4. Otherwise the next **build** is **T6 `phase-e2-paper-anchor`** (independent of T5) — start a fresh
   SOW for it; do not stack onto T5.
5. Schedule the §7 follow-ups (`convention-scaffolding-generator` within 3, coverage invariant
   within 5) per Rev 20 §12.1.

When anything is ambiguous that this brief and the archived SOWs don't resolve — **ask the operator
before guessing.** That rule is why this feature shipped green across ~30 cuts.

---

*End of T5 closeout. Pairs with the archived SOW Rev 20 (original plan) and `SOW-videoshape-thread.md`
(the final cut, now shipped). Revs 18/19 are superseded history.*