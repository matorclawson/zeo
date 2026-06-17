# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev A)

**Status:** 🟡 DRAFT FOR REVIEW — file-set not yet drafted; this is the plan and the architecture. One precondition (**LS-00**, the 10-script empirical test) gates everything and ships first. Several decisions are **DECIDED** by the long architecture dialogue this SOW distills; several remain **OPEN** for the operator (§16).

**Rev A changes (review-driven):** (1) the proof-of-seam lowering is isolated into a deliberately-deletable `04.5-apply-legacy-lowerings` stage instead of polluting the pure `04-resolve` core — §10 LS-04, §15. (2) Extension-payload validation is split: authoritative-but-lenient in `compile()`, advisory-but-aggressive in the editor (LS-11) for instant typo squigglies — §7, §10 LS-05/LS-11. (3) LS-00 gains a **firewalled** LLM side-experiment that is scored against the clean hand-labeled gold set and forbidden from contaminating it — §8. Open decisions A–F are given firm recommendations (§16); Decision D's bar is set as a *balanced* precision+recall floor anchored to inter-annotator agreement, NOT recall-only (rationale in §16-D).

**Supersedes:** nothing. This is a new foundational/authoring track. It is **upstream of** `compile()` and touches the materializer not at all.

**Pairs with / coordinates against (read these for house conventions and live collisions):** Phase MS (Materializer Split — the `@sa/episode-compiler → @sa/episode-materializer` split; **authoritative as-built doc is the "Phase MS Master Implementation Guide"**); the RT dual-renderer initiative; T6 (`phase-e2-paper-anchor`, overlays / `04-resolve`); E6 (`phase-e6-*`, `05.4-narrate-code` / `resolve-code-blocks`). **Phase LS edits `01-parse`/`02-validate` and adds a new `04.5` stage in the compiler, adjacent to T6/E6 hot zones. Coordinate (§13).**

**Governing doctrine (unchanged, in force):** Deliverable & Collaboration Standard (Ask-over-guess; File-set-first; one-unit-per-deliverable; grep-first; reconcile against source; convention-as-error; state-what-you-don't-touch) + SOW Rev 21 §I (Grep First / File Set First / Sandbox proves mechanics / When in doubt, ASK) and §V (idempotent `.tar.gz` installer contract). **Reality (the live tree) wins over every claim here — re-grep before trusting.**

**Recon basis:** this SOW is grounded in the architecture dialogue and in the *secondary* recon already captured by the Phase MS / RT docs (IR shapes, `SCHEMA_VERSION`, compiler stage list, `content-collections.ts` as the repo-root sentinel). It has **NOT** been grounded in a direct read of the live authoring grammar (`01-parse`, `content-collections.ts` body, the current tag/frontmatter syntax). **Every claim about the current authoring surface is marked VERIFY and must be grepped before the relevant cut.**

---

## 0. Executive summary

Today an author writing an episode hand-writes both the *story* (dialogue, pedagogy, emotional beats) **and**, implicitly or explicitly, the *staging* — which character is where, what the camera does, how long a beat runs. The north-star is the inverse: the author writes **only** the story, and a deterministic compiler infers all imperative presentation (placement, camera, shot length, pacing, layout) per render target.

That north-star has two halves, and **this SOW is only the first half**:

1. **Labeling** — annotate each beat with *intent* (semantic + presentational), the input a deterministic cinematographer needs. This is the documented thing that historically killed rule-based staging systems: hand-labeling every beat does not scale (RoughCut, DCCL, Virtual Cinematographer all paid this cost). **Phase LS makes an LLM do the labeling — at authoring time, as suggestions a human approves, frozen into source — so the labeling burden disappears without putting a non-deterministic model anywhere near `compile()`.**
2. **Lowering** — turn frozen intent labels into per-backend staging (the "cinematographer" / RoughCut-style label→idiom mapping). **This is downstream, deterministic, and OUT OF SCOPE here** (§15); Phase LS ships exactly *one* proof-of-seam lowering (`emphasis → size`) to prove the labels flow end-to-end, and stops.

The mechanism, stated once: **the LLM does the labeling; the compiler does the lowering. The LLM produces Tier-1/Tier-2 intent tags; it never touches Tier-3 (backend lowering), never touches timing, never touches the IR. It runs at authoring time, behind a human "Tab-to-accept", and its accepted output is frozen as ordinary source text. From the frozen source onward, the pipeline is byte-identical-deterministic, exactly as it is today.** This is the Functional-Core / Imperative-Shell discipline you already apply to the materializer (effectful TTS/ASR quarantined, measured values fed back into the pure compiler) — applied to *suggestion* instead of *synthesis*. The LLM is the imperative shell of authoring; the frozen `.md` is the seam; `compile()` stays pure.

This is the **state-of-the-art-2026** move *specifically because* the field abandoned deterministic staging for generative ML around 2020 — for a real reason (labeling burden, rule-authoring burden, rigidity). Phase LS uses an LLM to neutralize exactly that reason while keeping the determinism, caching, and golden-testability that generative pipelines structurally cannot offer. The successful commercial doc-to-video tools (e.g. Knowlify) validate the shape: an LLM that *structures/labels* feeding a *pipeline*, not a single generative model that *renders*.

Ships as ~12 small, independently-green tarballs (`phase-ls-NN-*`), spine-first / strangler-fig: prove the pure foundation (vocabulary → parser → one lowering) *before* spending a line on the LLM, then build the effectful LLM shell behind a port (fake-provider-testable), then the quality eval, then the editor integration.

### 0.1 Three load-bearing facts a resumer must internalize

1. **The LLM is NEVER in `compile()`.** It runs at authoring time, suggestion-only, and its accepted output becomes frozen source text. The determinism invariant (§7) — *same frozen `.md` → byte-identical IR* — is the entire safety case, the exact analog of the materializer's cache-key-preservation invariant. A boundary lint (§5, §10 LS-03) forbids `@sa/episode-compiler` from importing the LLM package, the same way the compiler may not import the materializer.

2. **The vocabulary is a frozen, closed set the LLM classifies *into* — not free-form generation.** The LLM proposes tags drawn *only* from a registered Tier-1/Tier-2 vocabulary. This is what makes it (a) evaluable (precision/recall against a gold set), (b) bounded in scope, and (c) safe to lower deterministically. The size of that vocabulary is an empirical fact about *your* content, measured by **LS-00** before any code is written.

3. **Phase LS does not change the IR.** No `SCHEMA_VERSION` bump (currently **7** per the MS master guide — VERIFY by `grep SCHEMA_VERSION packages/episode-ir/src/constants.ts`). Intent tags are an *authoring-surface* concern; the one proof-of-seam lowering (`emphasis → size`) writes an IR field that already exists. Whether intent should later *survive into* the IR for per-backend lowering is a separate, IR-touching coordination event, explicitly deferred (§15, §16 Decision E).

---

## 1. The unifying model (where Phase LS sits)

One pipeline; Phase LS adds the leftmost arrow and nothing else:

```
 raw story.md ──LLMaLS (effectful, AUTHORING-TIME, THIS WORK)──► tagged story.md ──compile()──► IR ──materialize()──► IR′ ──► renderers
   (author writes        suggest intent tags → human Tab-accepts →     (frozen source)   (pure)        (effectful, MS)         (Remotion; Pixi via RT)
    dialogue+pedagogy)    tags frozen as ordinary source text

                          └──────── Phase LS adds THIS arrow ────────┘   └─ unchanged: compile() stays pure, IR unchanged ─┘
```

Three structural facts, and they are the whole relationship to the rest of the monorepo:

- **Quarantined like the materializer.** The materializer is the effectful shell *after* `compile()` (TTS/ASR/ffmpeg); the LLMaLS is the effectful shell *before* `compile()` (LLM suggestion). Both keep `compile()` pure. The LLM's non-determinism is quarantined to authoring time and *frozen out* the moment the author accepts a tag — precisely as the materializer's measured durations are quarantined and fed back as data. Same Functional-Core/Imperative-Shell move, mirror image of the materializer.

- **Sequential as data, not as code.** `compile()` consumes the *output* of the LLMaLS — a `.md` file with frozen tag lines. `compile()` does not *run* the LLM; it parses static text. So the LLMaLS is strictly upstream of `compile()`, and `compile()` has no dependency on the LLM package (enforced, §5).

- **One shared resource, therefore one coupling: the intent vocabulary.** The vocabulary (`@sa/intent`) is imported by *both* the LLM suggestion engine (to constrain what it proposes) and the compiler's parser (to validate what it reads). That shared registry is the single place the two halves can hurt each other; it gets a single owner and a freeze (§3, §16 Decision A), the way `SCHEMA_VERSION` does.

The pleasing symmetry with MS: MS isolated heavy effects behind **ports** (`TTSProvider`/`ASRProvider`); LS isolates the LLM behind a **`SuggestionProvider` port**. Same instinct, same payoff — the real model is wired only at runtime; tests run against a fake.

---

## 2. Architecture decisions

### 2.1 DECIDED (by the architecture dialogue this SOW distills; flag for veto)

- **D-1 — LLM does labeling, compiler does lowering.** The LLM emits intent tags only. The deterministic compiler (out of scope here, except the proof-of-seam) lowers them. No optimizer/solver/learned-model anywhere in `compile()`.
- **D-2 — Authoring-time, suggestion-only, Tab-to-accept, frozen-into-source.** The LLM proposes; the human approves; the accepted tag becomes ordinary source text in the `.md`. The LLM **never silent-writes** (an auto-applied tag the author never saw would reintroduce non-determinism through the back door). Tab-to-accept is load-bearing, not UX polish.
- **D-3 — Three-tier intent vocabulary.** Tier 1 (semantic), Tier 2 (presentation/cross-medium), authorable + shared; Tier 3 (backend lowering) **computed, never authored**. The LLM proposes Tier 1/2 only (§3).
- **D-4 — The escape hatch is a plugin-delegated typed extension slot, not a backend namespace and not an opaque blob.** Genuine single-backend garnish is written inline via an ugly `#!backend` sigil and routed to a backend-registered validation plugin; the shared contract names no backend (§3.4). (Settles the long Tier-2-vs-namespace debate: cross-medium → Tier 2, typed/shared; single-backend-only → `extensions`, typed-by-plugin, contract-agnostic.)
- **D-5 — Constrained classification, not free generation.** The LLM picks from the frozen vocabulary; it cannot invent tag names. Out-of-vocabulary suggestions are a validation error, not a new tag (§4.4).
- **D-6 — Custom thin parser; do NOT embed an interactive-narrative runtime.** Tags + (later) weave/gather are parsed by a thin text→AST extension to `01-parse`, lowering to the existing `ValidatedMoment[]`. Do not embed a stateful narrative VM.
- **D-7 — Determinism is the non-negotiable invariant (§7).** Everything else yields to it.

### 2.2 OPEN (owed to the operator — §16)

- **Decision A — vocabulary owner & freeze policy.** Who owns `@sa/intent`'s registry; is it frozen-with-sign-off like `SCHEMA_VERSION`?
- **Decision B — tag surface syntax.** The exact on-`.md` syntax for tags (`# key: value` line vs frontmatter block vs inline) — must reconcile with the live `01-parse` grammar (VERIFY).
- **Decision C — LLM provider & where the call runs** (in-editor LSP vs a CLI pass vs a pre-commit author tool). Affects LS-11 shape only.
- **Decision D — eval gold-set ownership & accuracy bar** (what precision/recall on the 10-script gold set counts as "good enough" to ship the suggester).
- **Decision E — does intent survive into the IR?** (the IR-touching, SCHEMA-bumping question; deferred — §15). Phase LS lowers at compile-time for the proof-of-seam and does not answer this.
- **Decision F — weave/gather scope** (surface syntax now vs full conditionally-skipped-run runtime later).

---

## 3. The intent vocabulary (three tiers) — the contract the LLM classifies into

The vocabulary is the heart of Phase LS. It is a **frozen, typed, closed registry**. The discipline that keeps it from rotting (the documented failure of CSS vendor prefixes) is a hard test: **to type a tag, must the shared contract name a backend?** If no → Tier 1/2 (shared, authorable, LLM-suggestable). If yes → it is not a tag; it is a backend extension (§3.4).

### 3.1 Tier 1 — Semantic intent (the structural spine)

What the beat *is*, narratively/pedagogically. Every backend lowers it. **The LLM's primary job is Tier-1 classification.** Indicative members (the real set is sized by LS-00; do not hardcode this list before the test):

| Tag | Value domain (illustrative) | Meaning |
|---|---|---|
| `role` | `host \| student \| expert \| narrator \| …` | who is speaking, functionally |
| `beat` | `concept-intro \| question \| answer \| realization \| recap \| pushback \| tangent \| worked-example \| concept-check` | the pedagogical/narrative function of the beat |
| `emphasis` | `low \| normal \| high` | rhetorical weight |
| `emotion` | `neutral \| curious \| confused \| confident \| deadpan \| …` | affect (already partially present as `register` — VERIFY overlap) |
| `aside` | `true \| false` | is this a side-note off the main spine |

### 3.2 Tier 2 — Presentation intent (cross-medium aesthetic vocabulary)

Aesthetic choices that are **not derivable from structure** but are **not tied to one backend** — every visual backend lowers them; audio ignores them; *nobody is namespaced out*. This is the tier the long debate established absorbs "honeycomb hexagon" and "glitch synced to a screech": both have cross-medium meaning. Indicative:

| Tag | Value domain (illustrative) | Lowered by Remotion → / carousel → / podcast → |
|---|---|---|
| `shape` | `hexagon \| circle \| card \| …` | frame cutout / hex panel / (ignored) |
| `glitch` | `<ms>` (e.g. `400ms`) | judder/datamosh / corrupted panel / the synced SFX itself |
| `compare` | `[a, b, c]` | grid / multi-panel / sequential contrast cues |
| `tone` | `stark \| warm \| playful \| …` | palette/lighting / color treatment / VO delivery hint |

Test for membership: you can type `glitch: 400ms` ("400ms of disruption") **without** the shared contract knowing what Remotion is. That is what makes it Tier 2, not the count of backends that happen to use it.

### 3.3 Tier 3 — Backend lowering (computed, NEVER authored, NOT in this vocabulary)

`videoShape`, `gridMode`, `panelSlot`, `size`, `camera`, etc. These are *outputs* of lowering Tier 1/2 through a specific backend. **They are not tags, the LLM never proposes them, and authors never write them.** (Note: the current IR carries some of these — `gridMode`, `videoShape` per the MS recon — as authored/leaked fields. Reclassifying them as lowering outputs is the IR-migration deferred in §15. Phase LS does not touch them except to *read* `emphasis` and infer the existing `size` field in the proof-of-seam, with authored `size` still winning.)

### 3.4 The escape hatch — genuine single-backend garnish

For an effect with **no cross-medium meaning** (e.g. a Remotion-only WebGL shader whose params mean nothing on any other backend), the author writes it inline with a deliberately-ugly sigil, and the parser routes it to a backend-registered validation plugin:

```
# beat: realization
# glitch: 400ms                 ← Tier-2 (cross-medium) — typed in the shared @sa/intent vocabulary
#!remotion shader="crt_collapse" seed=7   ← single-backend garnish — routed to the Remotion plugin's schema
System: [CRITICAL FAILURE]
```

The shared parse result carries `extensions?: Extension[]`, where each `Extension` is `{ backend: string; payload: <validated-by-that-backend's-plugin> }`. **The shared contract knows there is an extension slot; it does NOT know what "remotion" means.** Validation of the payload is *delegated* to a plugin the backend registers (the LLVM-intrinsic model: typed, named, first-class — but the *core* never imports the backend's types). Dependency arrow: **backends → core, never core → backend.** Determinism test + cross-backend invariants run over a contract that does not know Remotion exists. The sigil is ugly on purpose, so authors reach for clean Tier-2 tags first; `glitch` is clean to write, `#!remotion …` requires the sigil — and that asymmetry *is* the tier system teaching the author which is which.

**Governance budget (anti-rot):** if `extensions` entries exceed ~10–15% of tagged beats, that is the vendor-prefix smell — the fix is *richer Tier-2 vocabulary* for whatever turned out to be secretly cross-medium, **not** more plugins. Wire this alarm into the eval harness (LS-10).

---

## 4. The new abstractions (concrete signatures)

Mirror the MS as-built rhythm: pure contract package + an effectful shell behind a port, fake-testable. Names are proposals — reconcile with the operator and the live workspace before LS-01.

### 4.1 `@sa/intent` — the pure vocabulary + tag contract (imported by both halves)

```ts
// @sa/intent/src/tiers.ts
export type Tier = "semantic" | "presentation";   // Tier 1 | Tier 2; Tier 3 is NOT representable here

// A single registered tag definition. The registry is a frozen array of these.
export interface TagDef {
  readonly key: string;                 // e.g. "beat", "emphasis", "glitch"
  readonly tier: Tier;
  readonly values: "enum" | "freeform" | "list" | "duration";
  readonly enum?: readonly string[];    // present iff values === "enum"
  readonly description: string;         // human + LLM-facing
  readonly whenToApply: string;         // LLM-facing guidance (the "label rubric")
}

// @sa/intent/src/registry.ts — THE frozen vocabulary (sized by LS-00; single-owner, §16-A)
export const INTENT_VOCABULARY: readonly TagDef[] = [ /* … */ ];

// A parsed tag attached to a beat.
export interface Tag {
  readonly key: string;
  readonly value: string | readonly string[];
  readonly sourceLine: number;          // provenance, for the author + diagnostics
}

// A backend-extension entry (the #!backend escape hatch).
export interface Extension {
  readonly backend: string;             // "remotion", "pixijs", … — opaque to the core
  readonly payload: Record<string, unknown>;  // validated by the backend's plugin, NOT here
  readonly sourceLine: number;
}
```

### 4.2 The tag parser / serializer (pure)

```ts
// @sa/intent/src/parse.ts — markdown tag lines ↔ structured tags. NO LLM.
export function parseTags(block: string): { tags: Tag[]; extensions: Extension[]; rest: string };
// Deterministic serialization (used by the freeze step, LS-09) — stable key order, stable formatting.
export function serializeTags(tags: readonly Tag[], extensions: readonly Extension[]): string;
```

### 4.3 Validation (pure; the error surface)

```ts
// @sa/intent/src/validate.ts
export interface BackendExtensionPlugin {        // a backend REGISTERS one of these
  readonly backend: string;
  validate(payload: Record<string, unknown>): { ok: true } | { ok: false; message: string };
}

export function validateTags(
  tags: readonly Tag[],
  extensions: readonly Extension[],
  plugins: readonly BackendExtensionPlugin[],    // structural check is unconditional; payload check is plugin-delegated
): IntentDiagnostic[];                            // [] === valid; uses the compiler's E-code convention (§ below)
```

**E-codes (new; reconcile numbering against the live `errors.ts` registry — VERIFY):** `E-LS-01` unknown tag key (not in vocabulary), `E-LS-02` bad value for key (not in enum / wrong shape), `E-LS-03` Tier-3 word used as a tag (e.g. author wrote `gridMode:` — banned from the surface), `E-LS-04` extension references a backend with no registered plugin (**structural** — see §7 on why this is a *lowering*-time concern, not a parse-time hard fail), `E-LS-05` extension payload rejected by its plugin. Follow the existing `MomentNotationSchema.safeParse → E270`-style pattern the compiler already uses (VERIFY the exact mechanism in `02-validate`).

### 4.4 `@sa/narrative-author` — the effectful LLM shell (port + engine + freeze)

```ts
// SuggestionProvider — the LLM port. Mirror of TTSProvider/ASRProvider.
export interface SuggestionProvider {
  readonly name: string;
  suggest(req: SuggestionRequest): Promise<TagSuggestion[]>;
}
export interface SuggestionRequest {
  readonly beat: { id: string; speaker?: string; text: string; sourceLine: number };
  readonly context: readonly { speaker?: string; text: string }[];  // a few neighbouring beats
  readonly vocabulary: readonly TagDef[];          // the LLM is CONSTRAINED to this
  readonly existingTags: readonly Tag[];           // tags already on the beat (don't re-propose)
}
export interface TagSuggestion {
  readonly tag: Tag;
  readonly confidence: number;                     // 0..1, for ordering / a confidence floor
  readonly rationale: string;                      // shown to the author at accept time
}

// The engine: a script (parsed beats) + a provider → per-beat suggestions, constrained + validated.
export async function suggestTags(
  beats: readonly Beat[],
  provider: SuggestionProvider,
  vocabulary: readonly TagDef[],
): Promise<Map<string /*beatId*/, TagSuggestion[]>>;  // out-of-vocabulary proposals are DROPPED (D-5), not surfaced

// The freeze: accepted suggestions → rewritten .md (deterministic serialization, §4.2).
export function freezeAcceptedTags(
  sourceMd: string,
  accepted: Map<string /*beatId*/, Tag[]>,
): string;                                          // pure given the accepted set; the LLM is gone by here
```

The engine is **pure given a fixed provider** — so a fake provider returning fixed suggestions makes the whole thing deterministic in tests (the MS fake-port pattern). The real LLM adapter (LS-08) is lazily constructed and wired only at runtime; it is never imported by `@sa/episode-compiler`.

---

## 5. Package layout & dependency direction

```
@sa/intent                    (PURE — no LLM, no network, no disk in the hot path)
  src/tiers.ts                TagDef, Tier
  src/registry.ts             INTENT_VOCABULARY (frozen; sized by LS-00)
  src/parse.ts                parseTags / serializeTags
  src/validate.ts             validateTags, BackendExtensionPlugin, IntentDiagnostic
  src/index.ts
  → depends on: (ideally) nothing, or @sa/episode-ir only for shared diagnostic types
  → imported by BOTH @sa/episode-compiler (parser) AND @sa/narrative-author (LLM engine)

@sa/narrative-author          (EFFECTFUL — the imperative shell of authoring; the LLM lives here)
  src/ports.ts                SuggestionProvider (the LLM port)
  src/engine.ts               suggestTags (pure given a provider)
  src/freeze.ts               freezeAcceptedTags (pure; runs after the LLM is done)
  src/adapters/anthropic.ts   the real LLM adapter (lazy; the ONLY file that talks to a model API)
  src/eval/                   the gold-set precision/recall harness (LS-10)
  src/lsp/  or  src/cli/      the delivery vehicle (LS-11; shape per Decision C)
  → depends on: @sa/intent  (and a model SDK in the adapter only)
  → NOTHING in @sa/episode-compiler may import this package (boundary lint, below)

@sa/episode-compiler          (PURE — unchanged contract; gains tag-reading in 01-parse + a new 04.5 lowering stage)
  src/stages/01-parse         reads tag lines via @sa/intent.parseTags → attaches Tag[]/Extension[] to ValidatedMoment
  src/stages/02-validate      runs @sa/intent.validateTags (E-LS-* codes)
  src/stages/04-resolve       UNCHANGED — stays pure / medium-agnostic
  src/stages/04.5-apply-legacy-lowerings   the proof-of-seam: emphasis → size (authored wins); DELETABLE  [LS-04]
  → gains a dependency on @sa/intent; gains NO dependency on @sa/narrative-author

@sa/episode-ir                UNCHANGED — no SCHEMA_VERSION bump in Phase LS (§15, §16-E)
content/…                     authoring .md files — gain frozen tag lines (the LLMaLS output)
```

**Enforced boundary (mirrors MS Decision C):** `@sa/episode-compiler` must not import `@sa/narrative-author` or any model SDK. Add a `no-restricted-imports` block scoped to `packages/episode-compiler/src/**` in the **root** `eslint.config.mjs` (the repo uses one flat config — VERIFY), plus a `verify.sh` negative grep. This is the structural guarantee that the LLM cannot leak into the compile path. **Also register `@sa/intent` and `@sa/narrative-author` tsconfigs in the root STRICT `parserOptions.project` array** (every package is enumerated there — MS hit this; without it `lint:ci` errors before any rule runs).

---

## 6. The DSL surface syntax (VERIFY against live `01-parse` before LS-02/03)

The author writes dialogue and pedagogy; tags ride alongside. **The exact syntax is Decision B — reconcile with the current grammar before committing.** Proposed (ink-like, matching the dialogue from the architecture thread):

```
=== attention_intro ===

Rod: Okay — why do we even need a whole new mechanism?      # role: student   # beat: question

ProfRod: The old approach forced every earlier word through one fixed-size summary.   # beat: answer  # emphasis: high

Mator: Wait — so every word looks at every other word?      # emotion: confused  # beat: pushback
```

Rules (proposed):
- A tag is `# key: value` (or `# key: [a, b, c]` for lists). One or more per beat, trailing the line or on their own line *above* the beat they annotate (resolve the "tag-above vs tag-trailing" association rule explicitly — ink associates a lone-tag-line with the line *below*; pick one and document it).
- A backend extension is `#!backend key=value …` (the ugly sigil; §3.4).
- Tags are **intent-only**. Tier-3 words (`gridMode`, `camera`, `position`, `videoShape`, `size`) on the surface are an error (`E-LS-03`). Audit the vocabulary on a whiteboard *before* authoring (LS-00 produces this list).
- **weave/gather (Decision F):** adopt ink's *gather philosophy* (forward-flow, guaranteed-rejoin, stateless unlabeled detours) for "check-for-understanding" branches, modeled as conditionally-skipped linear runs (`skipUnless: <predicate>`), NOT ink's arbitrary divert graph. Phase LS may define the *surface syntax* but should **gate the runtime** (the linear-IR-preserving skip-run semantics) behind a later cut — it interacts with relayout/cache/invariants (the RT/MS concerns) and must not detonate the single-cursor timeline assumption. Unlabeled gathers must cost zero persistent state (the ink property that keeps the common case free).

**Do NOT embed a narrative-engine runtime (ink/Yarn VM).** Build a thin text→AST extension (~200 lines) that lowers tags (and later gathers) to the existing `ValidatedMoment[]`. A stateful interpreter does not belong where a pure function lives.

---

## 7. The determinism HARD invariant (the entire safety case)

The materializer's safety rests on cache-key preservation; **Phase LS's safety rests on this:**

> **The frozen `.md` is the only input to `compile()`. The LLM is never invoked by `compile()`. Given the same frozen `.md`, `compile()` produces byte-identical IR — forever, regardless of model, model version, temperature, or weather.**

Consequences, each a gate:

- **The LLM runs once, at authoring time, before the seam, and its accepted output is frozen as source text.** Re-running the LLM on the same input may yield different tags (it is non-deterministic) — which is *fine*, because the author approves once and the result is checked-in source. The LLM's non-determinism is quarantined to authoring exactly as TTS's effects are quarantined to the materializer.
- **Suggestion-only, never silent-write (D-2).** An auto-applied tag the author never saw is a determinism leak (the source now depends on a model run, not on a human decision). Every tag in a committed `.md` was Tab-accepted by a human.
- **The engine is pure given a fixed provider.** Tests inject a fake `SuggestionProvider`; the engine + freeze are then deterministic and sandbox-provable. The real model is wired only at the editor/CLI edge (LS-08/LS-11).
- **`E-LS-04` (extension → no plugin) is a *lowering-time* concern in `compile()`, not a parse-time hard fail.** The shared parser validates *structure* (well-formed `#!backend key=value`) unconditionally; whether a given backend can honor an extension is decided when a backend lowers the IR (the per-backend `requires`/manifest gate from the architecture thread). This is what keeps "valid `.md`" a function of the source alone and not of which backend plugins happen to be installed — the determinism leak we must not reintroduce. (Cross-reference the RT/manifest discussion: a missing plugin fails at the backend's gate, loudly, not silently into placeholder.)
- **Two-tier extension validation — authoritative-but-lenient in `compile()`, advisory-but-aggressive in the editor.** Deferring *payload* validation (e.g. `shader="crt_collaps"` typo) to lowering would be a slow typo-trap for authors. So the validation is split, and the split is itself a determinism guarantee: **`compile()` is lenient** (a missing plugin is ignored, an unrecognized payload key is passed through opaque) so that build success never depends on which plugins a given environment installed; **the editor (LS-11, in the effectful `@sa/narrative-author`) is aggressive** — it loads every available `BackendExtensionPlugin` schema and validates `#!backend` payloads in real time, surfacing red squigglies the instant the author mistypes. The editor's check is *advisory* (authoring-time guidance, never gates the build); the compiler's is *authoritative* (decides the build) and deliberately lenient. The author gets the typo caught immediately; source validity stays a pure function of the source. The plugin schemas are the single source of truth, consumed by both — the editor for squigglies, the backend for its lowering gate.
- **The proof-of-seam (LS-04) must keep the existing determinism test green — and must NOT live in `04-resolve`.** `emphasis → size` is a Tier-2-intent → Tier-3-legacy-field lowering; putting it in the pure, medium-agnostic `04-resolve` would bake a backend concept (`size`) into the compiler spine — the exact leak this SOW forbids elsewhere. It is therefore isolated in a **deliberately-temporary `04.5-apply-legacy-lowerings` stage** whose sole job is mapping Tier-2 intent to the legacy Tier-3 IR fields (`size`, later `gridMode`, …) that the IR carries today. The lowering is a *total function* (`emphasis === "high" && size unset ? "lg" : size`), authored `size` wins, and `compile 002-loops-forever` stays byte-identical (the existing snapshot/golden guard — coordinate with the MS `002` golden, which is MS's artifact; do not edit it, add LS fixtures). When Decision E lands (intent survives into the IR; per-backend lowering), **stage `04.5` is deleted wholesale** — its temporariness is structural, not a comment, so it cannot quietly ossify into a permanent leak in the core.

There is **no statistical gate on `compile()`**. The statistical question — *is the LLM proposing good tags?* — is a separate quality eval (§12, LS-10), measured against the LS-00 gold set, never a pass/fail on the pipeline.

---

## 8. LS-00 — the 10-script empirical test (the gating precondition; ships first; NO code)

Everything downstream is sized by one number, and you can get it this week, by hand, before writing a line of vocabulary or engine. This is the analog of MS's "grep the real bytes before cutting": measure the real content before designing the contract.

**Why it gates:** the deterministic-staging tradition died on rigidity — idiom systems break "outside their scene types," and the manual rule-authoring burden is the documented cost. Your bet is that *educational* content is low-novelty enough that a small idiom set covers it. **If a dozen idioms cover 80% of beats, the whole architecture is tractable and the LLM's classification target is small and learnable. If every script needs bespoke staging, you have inherited the exact failure that emptied this niche — and you want to know that now, for the cost of an afternoon, not after building forty idioms and an LLM to feed them.**

**Protocol:**
1. Take 10 representative existing scripts (mix of current ML-teaching episodes; include at least one with a `video-human` speaker and one code-heavy one, mirroring the MS fixture-coverage lesson).
2. Strip all imperative layout/camera commands, leaving dialogue + pedagogy.
3. Your best narrative designer hand-labels every beat using *only* candidate Tier-1/Tier-2 intent tags (`beat`, `role`, `emphasis`, `emotion`, `aside`, `shape`, `compare`, `tone`, `glitch`, …). **This human-only hand-labeling is the LLM's gold set** (§12); the LLM is kept out of it (see the firewall below).
4. Map each distinct intent pattern to the cinematic idiom you would *want* (`concept-intro → wide two-shot`, `realization → close-up push-in`, `compare → side-by-side`, …). Count the distinct idioms.

**Two go/no-go signals:**
- **Idiom coverage ratio:** do ~12–15 idioms cover ~80% of beats? → the deterministic cinematographer (downstream) is tractable. (If it takes ~80 idioms → structural problem; escalate before building the engine.)
- **Label vocabulary:** is the tag set small, consistent, and inter-annotator-agreeable? → the LLM classification target is learnable, and the §3 vocabulary can be frozen from it. **Measure inter-annotator agreement** (have a second person independently label at least a subset) — this number is the *ceiling* on what any LLM can achieve and it sets the realistic bar for Decision D. The LLM cannot beat human-human disagreement.

**Firewalled LLM side-experiment (early de-risk; must NOT contaminate the gold set):** to learn whether the classification task is LLM-tractable *before* building any engine, run a throwaway probe — few-shot the LLM on the hand-labeled examples and have it label held-out beats, then *score its output against the clean hand-labeled gold set*. **Hard rule: all 10 scripts are hand-labeled independently by humans; the LLM's trial labels are scored against that gold set and are forbidden from entering it.** Do NOT "have the LLM label scripts 6–10 and let a designer correct them" — a designer editing a model's draft anchors the gold set to the model (the reviewer produces something systematically closer to the draft than an independent pass), which inflates the later eval and destroys the honesty of Decision D's bar; and it skips the inter-annotator measurement entirely. The probe is read-only against ground truth: if the LLM is wildly off the clean gold set, you've learned the task is too abstract for the cost of a prompt, with no infrastructure and no contaminated measurement.

**Deliverable:** a short memo — the frozen candidate vocabulary (input to LS-01's `registry.ts`), the idiom map (input to the *future* cinematographer SOW), the coverage ratio, the inter-annotator agreement number (the Decision-D ceiling), and the **human-only** hand-labeled 10-script gold set (input to LS-10's eval). The firewalled LLM probe's output is reported *separately* as a de-risk signal and is never merged into the gold set. No tarball; a document + the labeled fixtures.

---

## 9. File manifest

**New — `@sa/intent` (pure):** `src/tiers.ts`, `src/registry.ts`, `src/parse.ts`, `src/validate.ts`, `src/index.ts`, `package.json`, `tsconfig.json`, `tests/*`.

**New — `@sa/narrative-author` (effectful):** `src/ports.ts`, `src/engine.ts`, `src/freeze.ts`, `src/adapters/<model>.ts`, `src/eval/{gold-set,score}.ts`, `src/lsp/` or `src/cli/` (Decision C), `src/index.ts`, `package.json`, `tsconfig.json`, `tests/*`.

**Modified — `@sa/episode-compiler`:** `src/stages/01-parse*` (read tags via `@sa/intent`), `src/stages/02-validate*` (run `validateTags`, register `E-LS-*`), a **new `src/stages/04.5-apply-legacy-lowerings*` stage** (the `emphasis → size` proof-of-seam — kept OUT of the pure `04-resolve`; deleted when Decision E lands), `src/errors.ts` (E-LS-* registry — VERIFY the convention), `package.json` (add `@sa/intent` dep), `tsconfig.json` (path mapping). **`04-resolve` itself is NOT modified** — keeping it medium-agnostic is the point.

**Modified — root:** `eslint.config.mjs` (boundary block forbidding `@sa/episode-compiler → @sa/narrative-author`; register both new tsconfigs in the STRICT `parserOptions.project` array).

**New fixtures:** LS test fixtures (a tagged `.md` + its expected parse; the 10-script gold set from LS-00). **Do NOT reuse or edit the MS `002`/`minimal-ir.json` goldens — add LS-owned fixtures** (the MS `002` golden is MS's artifact and is mid-reconciliation).

**Unchanged / untouched:** `@sa/episode-ir` (no SCHEMA bump), `@sa/episode-materializer`, the renderers, `content-collections.ts` schema (unless Decision B requires a frontmatter addition — VERIFY), `@sa/scene`/RT.

---

## 10. Tarball sequencing (spine-first / strangler-fig; each independently green)

Pure foundation first; prove tags flow end-to-end *before* spending anything on the LLM; build the LLM behind a fake-testable port; eval; then the editor vehicle. Codes `LS-NN`; tarballs `phase-ls-NN-<name>.tar.gz` (`phase-ls-` is non-prefixing with `phase-ms-`/`phase-rt-`/`phase-e2-`/`phase-e6-` — the substring-sentinel trap MS documented is avoided).

| # | Tarball | Contents | Green-when |
|---|---|---|---|
| **LS-00** | (memo + fixtures, no installer) | The 10-script empirical test (§8): frozen candidate vocabulary, idiom map, coverage ratio, inter-annotator agreement, **human-only** hand-labeled gold set, + a separate firewalled LLM-probe result | operator sign-off on the vocabulary + a coverage ratio that clears the bar; the gold set is human-only (LLM probe scored against it, never merged in) |
| **LS-01** | `phase-ls-01-intent-package` | `@sa/intent` skeleton: `package.json`, `tsconfig`, `tiers.ts`, **frozen `registry.ts` from LS-00**; register tsconfig in root STRICT project list | `tsc -b` resolves it; `lint:ci` runs; unit: every `TagDef` well-formed; registry frozen (`as const`) |
| **LS-02** | `phase-ls-02-tag-parse-validate` | `parse.ts` (`parseTags`/`serializeTags`) + `validate.ts` (`validateTags`, `BackendExtensionPlugin`, `E-LS-*`) | unit: round-trip `parse∘serialize === id` on fixtures; `validateTags` flags unknown key / bad value / Tier-3 word; `#!backend` parses structurally |
| **LS-03** | `phase-ls-03-compiler-read-tags` | `01-parse` reads tag lines via `@sa/intent`, attaches `Tag[]`/`Extension[]` to `ValidatedMoment`; `02-validate` runs `validateTags`; **boundary lint added** (compiler ↛ narrative-author) | `compile` of a tagged fixture carries the tags into the AST; `compile 002` byte-identical (tags absent → no change); boundary lint red if compiler imports the LLM pkg |
| **LS-04** | `phase-ls-04-proof-of-seam` | a **new, deliberately-deletable `04.5-apply-legacy-lowerings` stage** (NOT `04-resolve`, which stays pure): `emphasis: high` → `size: lg` **iff `size` unset** (authored wins); total function, no search; deleted wholesale when Decision E lands | unit: emphasis lowers in `04.5`; `04-resolve` unchanged/pure; authored `size` overrides; **the existing determinism test stays green**; a tagged fixture lowers as expected |
| **LS-05** | `phase-ls-05-extension-slot` | `Extension`/`#!backend` plumbing end-to-end: structural validation unconditional; payload validation plugin-delegated; `extensions` carried opaque through the AST; backend `requires`/manifest gate cross-ref (RT) | unit: a `#!remotion` extension parses, structural-validates, survives to the AST opaque; a fake plugin accepts/rejects payload; no-plugin is NOT a parse fail (§7) |
| **LS-06** | `phase-ls-06-author-package` | `@sa/narrative-author` skeleton + `SuggestionProvider` port + a **fake provider**; register tsconfig in root STRICT list | `tsc -b`; `lint:ci`; the fake provider satisfies the port; nothing in the compiler imports this |
| **LS-07** | `phase-ls-07-suggest-engine` | `engine.ts` `suggestTags` (constrained to vocabulary; out-of-vocab dropped) + `freeze.ts` `freezeAcceptedTags` | unit with the **fake provider**: engine is deterministic; out-of-vocab proposals dropped (D-5); freeze rewrites `.md` deterministically; freeze∘parse round-trips |
| **LS-08** | `phase-ls-08-model-adapter` | `adapters/<model>.ts`: the real LLM behind the port (lazy construct; prompt = vocabulary rubric; **constrained decoding / strict-JSON output**); never imported by the compiler | live-only: adapter returns vocabulary-valid suggestions on a sample beat; sandbox: unit with a recorded/stubbed transcript |
| **LS-09** | `phase-ls-09-freeze-flow` | the accept→freeze authoring flow wired (Tab-accept semantics; deterministic serialization; idempotent re-freeze) | unit: accepting a subset writes exactly those tags; re-freezing is a no-op; never silent-writes (only accepted tags land) |
| **LS-10** | `phase-ls-10-eval-harness` | precision/recall of the suggester vs the **LS-00 gold set**; the `extensions`-budget alarm (§3.4) | the harness scores the real adapter against the gold set; reports per-tag precision/recall + the extension-ratio; **a quality metric, not a pipeline gate** (§12) |
| **LS-11** | `phase-ls-11-editor-vehicle` | the delivery vehicle per Decision C (LSP server / CLI pass / pre-commit author tool) wrapping the engine; **also loads `BackendExtensionPlugin` schemas to aggressively validate `#!backend` payloads in real time (advisory squigglies)** — §7's editor-side check | live-only: in the chosen surface, a beat gets a Tab-acceptable suggestion that lands as frozen source; a mistyped `#!remotion shader=…` is flagged at authoring time without affecting build success |

**Gating:** LS-00 gates LS-01 (no vocabulary without the measurement). LS-04 (proof-of-seam) gates investment in LS-06+ (prove tags flow to the IR before building the LLM). LS-08 (real model) gates LS-10 (eval needs the real model). LS-03's compiler edits **coordinate with E6/T6** (§13).

---

## 11. Reconciliation (external symbols — confirm against source before binding; ALL VERIFY)

| Symbol / fact | Expected source | Status |
|---|---|---|
| `SCHEMA_VERSION` | `@sa/episode-ir/src/constants.ts` | **VERIFY — expect 7** (MS master guide); Phase LS does not bump it |
| `ValidatedMoment` (the AST tags attach to) | `@sa/episode-compiler/src/stages/*` (post-`01-parse`/`02-validate`, pre-`04-resolve`) | **VERIFY** the exact type name + where tags should hang |
| `01-parse` grammar + current tag/frontmatter syntax | `@sa/episode-compiler/src/stages/01-parse*` + `content-collections.ts` | **VERIFY — this is Decision B**; do not design the surface syntax without reading it |
| `size` field (the proof-of-seam target) | the IR `ResolvedVisual`/`CompiledMoment` (MS recon mentions `size` sm/md/lg + `gridMode`) | **VERIFY** the field name + where authored size enters resolve |
| `register`/`emotion` overlap | the `voice` event's `register` field (MS recon) | **VERIFY** — `emotion` tag may overlap `register`; decide if they merge |
| E-code registry + the `safeParse → E270` validation pattern | `@sa/episode-compiler/src/errors.ts` + `02-validate` | **VERIFY** the convention before adding `E-LS-*` |
| root flat `eslint.config.mjs` + STRICT `parserOptions.project` array | repo root (MS confirms one flat config) | **VERIFY** the exact file + the project array shape |
| `content-collections.ts` repo-root sentinel | repo root | confirmed by MS/RT docs as the installer sentinel |
| the model SDK to use in the adapter | (operator's choice — Decision C) | **VERIFY** availability + that the network allowlist permits it from the build env |

---

## 12. Verification gates (sandbox vs live; mechanics vs LLM quality)

Two distinct kinds of "test", and conflating them is the trap:

**(A) Mechanics — sandbox-provable, the pipeline gates.** Vocabulary well-formed; `parse∘serialize` round-trips; `validateTags` flags the right errors; tags flow into the AST; the proof-of-seam lowers and `compile 002` stays byte-identical; the engine is deterministic *given a fake provider*; freeze is deterministic and idempotent; the boundary lint forbids compiler→LLM imports. **These pass/fail.** Build a faithful sandbox the way MS did: a fake `@sa/intent` consumer, a **fake `SuggestionProvider`** (mirror the fake-TTS/ASR pattern), faithful eslint config mirroring `lint:ci` (sonarjs exactly-three rules, `no-unsafe-*`, `consistent-type-imports`, `--max-warnings=0`), `tsc --noEmit`, `vitest run`.

**(B) LLM quality — live-only, statistical, NOT a pipeline gate.** Does the real model propose tags that match the LS-00 hand-labeled gold set? Measured as per-tag precision/recall + inter-annotator-style agreement, plus the `extensions`-budget alarm. This is the "label learnability" signal. It informs *whether the suggester is good enough to ship to authors* (Decision D's bar), and it never blocks `compile()`. The model's non-determinism means this is a distribution, not a fixed value — report ranges, not a single pass/fail.

**Critical discipline (from MS):** the #1 failure mode there was fixtures that satisfied a loose fake but not the real strict schema. Here the analog is a tagged-`.md` fixture that the loose fake parser accepts but the real `01-parse` rejects (or vice versa) — so **tighten the sandbox fake `01-parse`/`ValidatedMoment` to the real shapes for the fields tags touch**, and prove red→green against them. And never claim the cross-repo `make verify-full` gate is green when the log shows `Error 2` (MS §9's persistent unrelated reds are out of scope here too).

---

## 13. Risks & watch-items

- **Compiler-stage collision with E6 and T6 — now reduced by the `04.5` isolation.** LS-03 edits `01-parse`/`02-validate`; LS-04 adds a *new* `04.5-apply-legacy-lowerings` stage rather than editing `04-resolve`. E6 is mid-flight in `05.4-narrate-code`/`resolve-code-blocks`; T6 owns `resolve-overlays`/`04-resolve`. Because LS-04 is a *new file* (not an edit to the shared `04-resolve`), the worst collision is reduced to *stage-ordering* in the orchestrator, not concurrent edits to one hot file. Still: sequence after T6 settles (mirror MS Decision D), and re-`git status`/`git log` the parse/resolve files and the orchestrator's stage list immediately before cutting LS-03/LS-04. Confirm where `04.5` slots into the live stage sequence (it must run after whatever resolves authored `size`).
- **The vocabulary is premature if LS-00 is skipped.** Freezing a guessed vocabulary before the 10-script measurement risks a `registry.ts` that the LLM can't hit and the cinematographer can't lower. LS-00 is not optional ceremony; it is the cheapest possible place to discover the architecture is unsound.
- **Silent-write is the determinism back-door.** Any "auto-tag on save" convenience feature reintroduces model-dependence into source. Guard it: every committed tag was human-accepted. Build the eval (LS-10) and the freeze flow (LS-09) to make this auditable.
- **`extensions` proliferation = vendor-prefix rot.** Without the 10–15% budget alarm, authors will reach for `#!remotion` instead of proposing a Tier-2 tag, and the shared vocabulary ossifies while per-backend cruft grows. Wire the alarm in LS-10; treat a high ratio as a signal to enrich Tier 2, not to add plugins.
- **Tag-association ambiguity** (tag-above vs tag-trailing a beat). Pick one rule, document it, and make `parseTags` total over both or reject the unsupported form loudly. ink's lone-tag-line-binds-below convention is a reasonable default but must be a *decision*, not an accident.
- **`emotion` vs the existing `register`.** If the IR already carries `register` on voice events, an `emotion` tag may be the same axis. Decide (merge / distinct / `emotion` lowers to `register`) before LS-01 freezes the vocabulary. VERIFY.
- **Model output discipline.** The adapter (LS-08) must use constrained/strict-JSON decoding and validate every suggestion against the vocabulary *before* it reaches the author; an unconstrained model will invent tag keys (which D-5 drops, but better to never surface them). The prompt is the vocabulary's `whenToApply` rubric — keep prompt and registry in one source of truth.
- **Sandbox non-persistence** (MS lesson): the sandbox is not a reliable store across turns; shipped tarballs + the LS-00 fixtures are the source of truth; rebuild sandbox state from payloads.
- **Network allowlist** for the model SDK: the build env's egress allowlist (per the environment config) may not permit the chosen model endpoint. The adapter's live tests are operator-machine-only; the sandbox uses a stubbed/recorded transcript. VERIFY the operator's machine has the key + egress.

---

## 14. Acceptance criteria

| # | Criterion | Provable in sandbox? |
|---|---|---|
| 1 | LS-00 memo delivered: frozen vocabulary, idiom map, coverage ratio meeting the bar, hand-labeled gold set | ✅ (review) |
| 2 | `tsc -b` clean across `@sa/intent` + `@sa/narrative-author` + `@sa/episode-compiler`; both new pkgs in the root STRICT project list | ✅ |
| 3 | `lint:ci` 0 warnings all packages; boundary lint forbids `@sa/episode-compiler → @sa/narrative-author` (and any model SDK) | ✅ |
| 4 | `parseTags ∘ serializeTags === id` on fixtures; `serializeTags` is deterministic (stable order/formatting) | ✅ |
| 5 | `validateTags` flags unknown key (`E-LS-01`), bad value (`E-LS-02`), Tier-3-word-as-tag (`E-LS-03`); `#!backend` structural parse + plugin-delegated payload validation (`E-LS-05`); no-plugin is NOT a parse fail (§7) | ✅ |
| 6 | A tagged fixture compiles with tags attached to the AST; **`compile 002-loops-forever` byte-identical** (LS adds no IR change) | ✅ |
| 7 | Proof-of-seam: `emphasis: high → size: lg` iff size unset; authored size wins; existing determinism test green | ✅ |
| 8 | `suggestTags` deterministic given the **fake provider**; out-of-vocabulary proposals dropped; `freezeAcceptedTags` deterministic + idempotent + never silent-writes | ✅ |
| 9 | `@sa/episode-ir` `SCHEMA_VERSION` unchanged; materializer + renderers untouched | ✅ (grep/diff) |
| 10 | Real model adapter returns vocabulary-valid suggestions on sample beats (constrained decoding) | ❌ live-only |
| 11 | Eval harness scores the real suggester vs the LS-00 gold set (precision/recall per tag) + reports the `extensions` ratio | ❌ live-only |
| 12 | The chosen editor vehicle (Decision C) surfaces a Tab-acceptable suggestion that lands as frozen source | ❌ live-only |
| 13 | README per deliverable: delta table, items-open, apply/verify/reverse, reconciliation, scope-out | ✅ |

Per Deliverable Standard §6.2: do not declare Phase LS done on green typecheck alone — criteria 10–12 require the live machine and the real model.

---

## 15. Out of scope / what we deliberately do not touch

Per Deliverable Standard §5.4 — explicit, to stop a well-meaning implementer "fixing" these in passing:

- **The cinematographer (label → idiom → staging lowering).** The deterministic, per-backend lowering of intent to camera/layout/pacing (the RoughCut-style label→idiom engine) is a **separate downstream SOW**. Phase LS ships exactly one proof-of-seam lowering (`emphasis → size`), isolated in the deletable `04.5-apply-legacy-lowerings` stage, and stops. Do not build idioms here.
- **The IR intent migration + `SCHEMA_VERSION` bump.** Reclassifying `videoShape`/`gridMode`/`panelSlot` as lowering *outputs*, and adding an intent block to the IR so backends can lower it (Decision E), is an IR-touching coordination event (the OV 7→8 bump in MS shows the cost: golden/cache invalidation, E6 gating). **Deferred.** Phase LS lowers at compile-time (in `04.5`) for the proof-of-seam and changes no IR field. When Decision E is funded, the cinematographer SOW deletes `04.5` and moves lowering into the per-backend layer.
- **Per-backend lowering implementations** (Remotion/Pixi/carousel/podcast cinematographers). Downstream; consumes the future IR-intent or compile-time lowering.
- **weave/gather runtime** (conditionally-skipped-run semantics, `skipUnless`, the PixiJS pause-and-choose). Surface syntax may be *defined* (Decision F); the runtime that touches relayout/cache/invariants is gated to a later cut (it is an RT/MS-adjacent concern — do not detonate the single-cursor timeline assumption).
- **Any optimizer / solver / learned model in `compile()`.** The cinematographer (when built) is frozen guard-rules with a total priority order, not a constraint solver and not an LLM. The LLM lives only in authoring (D-1, D-7).
- **The materializer, the renderers, `content-collections.ts`'s rendering schema** (unless Decision B requires a frontmatter field — VERIFY first), `@sa/scene`/RT.
- **Auto-tag-on-save / silent-write.** Explicitly forbidden (§7, §13).

---

## 16. Open decisions for the operator

Presented per Deliverable Standard §1.4 (question, options, consequence, what would let you choose). Recommendation given; not chosen on your behalf.

**Decision A — vocabulary owner & freeze policy.** *Options:* (A1, recommended) `@sa/intent`'s `registry.ts` is single-owner and frozen-with-sign-off like `SCHEMA_VERSION` — additions are a deliberate, reviewed event; (A2) loosely editable. *Consequence of A2:* the LLM's target and the cinematographer's input drift independently → labeling rot. *Choose A1.*

**Decision B — tag surface syntax.** *Options:* `# key: value` trailing lines (ink-like, recommended), a per-beat frontmatter block, or inline `{key:value}`. *Consequence:* must reconcile with the live `01-parse` grammar; the wrong choice forces a parser rewrite. *What lets you choose:* grep `01-parse` + `content-collections.ts` (do this before LS-02).

**Decision C — LLM delivery vehicle & where the call runs.** *Options:* (C1) a real LSP server (Copilot-style in-editor Tab-accept — best ergonomics, biggest lift); (C2) a CLI pass (`author suggest <file>` writing accept-markers the author resolves — cheapest, proves the loop); (C3) a pre-commit author tool. *Consequence:* affects LS-11 only; the engine (LS-07) is identical underneath. *Recommendation:* C2 first (prove the loop), C1 later.

**Decision D — eval gold-set ownership & the "ship it" bar.** *The question:* what per-tag precision/recall on the LS-00 human-only gold set is good enough to put the suggester in front of authors? *Recommendation: a BALANCED floor — a meaningful precision floor AND a recall floor — both anchored to (and capped by) the LS-00 inter-annotator agreement; NOT recall-only.* **Explicit disagreement to flag for the operator:** a reviewer of this SOW proposed "~80% recall, precision matters less, because the author is the final editor and deleting a bad tag is cheap." That reasoning is half-right and the failure mode it ignores is the one that actually kills authoring tools. A high-recall/low-precision suggester floods every beat with plausible-but-wrong tags; the author's job becomes *triage on every line*, which is precisely the "fighting the tool" failure the research documents (Powtoon/Vyond) — and once an author learns the suggestions are mostly noise, they reflex-dismiss *all* of them, at which point recall is moot because nothing is accepted. Over-suggestion destroys trust faster than under-suggestion. So precision is **not** the lesser metric; an over-eager labeler is worse than a quiet one. Set both floors, capped at the human agreement ceiling (the LLM cannot beat what two humans disagree on), and let LS-10 report the full precision/recall curve so the operator picks the operating point deliberately. *What lets you choose:* the LS-00 inter-annotator number + the LS-10 curve on the real adapter.

**Decision E — does intent survive into the IR?** *Options:* (E1, Phase-LS default) lower at compile-time to existing IR fields (no IR change); (E2, deferred) carry an intent block in the IR for per-backend lowering (SCHEMA bump, coordination event). *Consequence:* E2 is what makes true output-agnosticism real (each backend lowers the same intent differently) but it is the IR-touching event MS warns is expensive. *Recommendation:* ship E1's proof-of-seam now; decide E2 when the cinematographer SOW is on the table.

**Decision F — weave/gather scope.** *Options:* (F1) define surface syntax now, gate runtime later (recommended); (F2) full conditionally-skipped-run runtime now. *Consequence:* F2 touches relayout/cache/invariants (RT/MS territory) and risks the timeline assumptions. *Choose F1.*

**Decision G — LLM provider for the LS-08 adapter.** *The question (raised in review): Anthropic vs OpenAI vs other, given strict-JSON/constrained-decoding strengths?* *Recommendation: this is a deliberately late, reversible, low-stakes choice and the SOW should not hard-pick.* The entire purpose of the `SuggestionProvider` port (LS-06) is that the model is swappable behind one adapter; the task is **constrained classification into a closed vocabulary with strict-JSON output**, which every current frontier provider does well via structured/constrained-decoding modes. So: pick whichever the operator already has (a) API keys for, (b) an egress allowlist entry for from the build/author environment, and (c) a first-class structured-output mode in — then **benchmark two candidates against the LS-00 gold set in LS-10 and let the eval decide**, rather than choosing on reputation. Build the adapter so a second provider is a new file implementing `SuggestionProvider`, not a rewrite. *What lets you choose:* keys + egress on hand now; the LS-10 score later. *Consequence of over-investing here:* none architecturally — the port makes it cheap to change; do not let provider choice block LS-00 or the pure foundation.

---

## 17. Handoff (for the next session / reviewing Claude)

1. **Nothing is built yet.** The next action is **LS-00** (the 10-script empirical test, §8) — a memo + hand-labeled fixtures, no installer. It is the cheapest possible place to learn whether the whole architecture is sound (idiom coverage) and the LLM's job is learnable (label vocabulary). Do not skip it; everything downstream is sized by it.
2. **Read §0.1 (the three load-bearing facts) and §7 (the determinism invariant) first.** The entire safety case is "the LLM is never in `compile()`; its accepted output is frozen source; same frozen `.md` → byte-identical IR." If a proposed feature breaks that, it is wrong.
3. **Build to the as-built monorepo conventions, not to this doc's idealizations.** Mirror the MS as-built patterns: pure-contract-package + effectful-shell-behind-a-port; fake provider for tests; faithful sandbox eslint/tsc/vitest; idempotent `.tar.gz` installers with `content-collections.ts` repo-root sentinel; hash-gate-with-FROM-set or marker-append for shared-file edits (the repo reformats applied files via Prettier — MS §6.1).
4. **VERIFY before binding (all of §11).** In particular: `SCHEMA_VERSION` (expect 7, don't bump it), the live `01-parse` tag/frontmatter grammar (Decision B), the `ValidatedMoment` shape and where tags hang, the `size`/`register` IR fields the proof-of-seam touches, the `E270`-style validation convention, and the root flat `eslint.config.mjs` + STRICT project array.
5. **Coordinate the compiler-stage edits (LS-03/LS-04) with E6 and T6 (§13).** LS-04 adds a *new* `04.5` stage rather than editing the shared `04-resolve`, which reduces the collision to stage-ordering; still sequence after T6 settles and re-`git status` (and check the orchestrator's stage list) before cutting.
6. **Resolve §16 before the gated cuts.** Decision A/B gate LS-01/LS-02; Decision C shapes LS-11; Decision D sets the LS-10 bar. A, B, and E are the load-bearing near-term ones; ask the operator, don't guess.
7. **Where this SOW and reality disagree, reality wins** — re-grep before trusting any claim, and ask the operator when ambiguous.

*End of Phase LS Master Implementation Guide. The single most important line: the LLM is the imperative shell of authoring — it labels, the compiler lowers, and the moment a human accepts a tag it becomes frozen source the model never touches again. That quarantine is the whole reason a non-deterministic model can sit in front of a byte-identical-deterministic compiler without poisoning it. Build LS-00 first; it tells you whether any of this is worth building.*
