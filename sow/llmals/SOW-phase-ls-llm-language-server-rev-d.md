# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev D)

**Status:** 🟢 **PIPELINE PROVEN END-TO-END. NOW BUILDING THE PRODUCT LOOP.** LS-00 through **LS-07** are shipped, applied to the operator's repo (`feat/54-arxiv`), and pass `make verify-full`. The thesis is no longer aspirational *or* half-built: *the model proposes source; humans freeze it; everything downstream is deterministic* now has a complete stack trace from plain narration to a rendered frame. In LS-07 a hand-written `## Story` section was labelled by the suggester (`@sa/llm`), staged by cinematographer-v0, emitted as a frozen `moments` block, **committed by a human**, and then travelled `compile` → `materialize` → `render` clean, **0 warnings** — and its compile output is now pinned by a byte-identity golden (`compile-920`, vitest snapshot, `compile-002` pattern). The cast model (ruled **(a)**, §D) is vindicated in renderable IR: Mator, a silent observer the narration only *mentions*, stands in frame for 10s — the exact frame the rejected option (b) would have left empty.

Rev D carries Rev C's as-built reconciliation forward verbatim (the divergence log §A, frozen vocabulary §B, lessons §E, architecture §F all stand) and adds two things: the **LS-07 ship record** (§C, the full fix chain), and the **LS-08 design** (§J) — the first LS cut to touch the shared `content-collections.ts`, now grounded in a live recon of that file. The distinction Rev D draws and the whole next cut turns on: **LS-07 proved the *pipeline*; LS-08 proves the *product loop*.** 920 is the round-trip canary — narration and frozen moments cohabiting one file, the reference implementation. The writer's actual experience — *commit a clean brief, get an episode back* — has never run with the brief as a separate, schema-validated, first-class source file. Until it does, the operator's "end to end" hasn't happened. That is LS-08.

**What Rev C established (all empirical — each forced by a live read, a gate failure, or an architect ruling during LS-00…LS-06):**

1. **`content-collections.ts` is NOT touched by Phase LS.** Rev B's largest coordination risk — the shared cc file with Phase HUD (§18.3) — *evaporated*. The live compiler surfaces moments to cc as a **raw structured array with no per-moment strict schema**; the `intent:` block rides through untouched. No cc edit was needed for LS-03, and none is planned. The HUD shared-file discipline for the intent block is **moot**.
2. **The proof-of-seam is a function in `04-resolve`, not a new `04.5` stage.** `applyEmphasisSeam` slots into `resolveCharacters` (after `applyCharacterActions`); there is no `04.5-apply-legacy-lowerings.ts`. Still deletable, still pure, still authored-wins — but inline, not a stage file. The orchestrator's stage list is unchanged.
3. **The extension slot was DROPPED (rule-of-three ruling).** Rev B's LS-05 (`phase-ls-05-extension-slot`, the `extensions:` YAML array) does not exist. The architect ruled that `emphasis` is a structural **category of one** — the only intent label whose meaning *is* a compiler field — so abstracting a registry/extension mechanism around a single member is premature (rule of three). A breadcrumb comment at the seam records the decision. **`extensions:` is deferred indefinitely**, to reappear only if a *second* field-meaning lowering ever does.
4. **LS-05 was reassigned to the `@sa/narrative-author` scaffold + cinematographer-v0.** With the extension slot dropped, LS-05 became the authoring-side package (`staging-defaults.ts`, the §5 idiom table as a total v0 lookup) instead.
5. **The vocabulary is FROZEN (final).** `beat` (6), `register` (13, promoted per Decision H1 — no `emotion` tag), `emphasis` (3). The 902-four (`observe`/`quip`/`teach`/`try`) are reserved candidates, not frozen. See §B.
6. **LS fixtures live at 920–929, not 905+.** The census (LS-00 §10) found 900–919 is multi-program coverage (FX at 905/906/913); 920–929 is the only clean LS-reserved block.
7. **LS-06 is labeling-only.** The suggester *engine* (`## Story` → `@sa/llm` → validated labels) shipped; the **staging wire + freeze-emit + the 920 round-trip canary are LS-07** — now ruled (§D) and shipped.
8. **Two gate-fidelity facts were learned the hard way** (both now standing fixtures): the repo's `tsconfig.base.json` is **`strict`-only** — no `noUncheckedIndexedAccess`, no `exactOptionalPropertyTypes`; and compiler tests live in **`tests/unit/` + `tests/integration/`**, not co-located. See §E.

**Supersedes:** Rev B. Carry forward verbatim everything not amended here: the doctrine (D-1…D-7), the determinism HARD invariant (§7), the firewalled LS-00 probe, Decision D's balanced precision+recall bar, and the §18 HUD seam doctrine.

**Governing doctrine:** unchanged. *The model proposes source; humans freeze it; everything downstream is deterministic.* Reality wins — re-grep before trusting.

---

## 0. Executive summary (Rev D)

The author should write **only the story**; a deterministic pipeline infers the staging. Phase LS builds the authoring intelligence: an LLM that **labels** beats with closed-vocabulary intent at authoring time, frozen into ordinary source, never running inside `compile()`. Rev D's status, in one paragraph:

**Both halves are built and the full pipeline is proven on real bytes.** The compiler side (`@sa/intent` frozen vocabulary; the compiler reading/validating/linting authored `intent:` in LS-01/02/03; the `emphasis → size` lowering in LS-04) lowers frozen labels to deterministic staging with zero model involvement. The authoring side (`@sa/narrative-author` with cinematographer-v0 staging in LS-05, the suggester labeling engine in LS-06, and the stage→freeze→emit chain in LS-07) now takes a hand-written `## Story` all the way to a committed `moments` file. And LS-07 closed the loop through render: 920 travels `## Story` → labels → staging → emit → `compile`/`materialize`/`render` clean (0 warnings), with the compile output pinned by a byte-identity golden (`compile-920`, the `compile-002` snapshot pattern). The determinism invariant held through every cut: same frozen `.md` → byte-identical IR. **What remains is the product loop** — making the brief a first-class, schema-validated source file separate from the episode, so a writer commits clean markdown and gets a rendered episode back (LS-08, designed in §J), then the eval harness and editor vehicle (LS-10/11).

### 0.1 Load-bearing facts a resumer must internalize (Rev D)

1. **The LLM is NEVER in `compile()`** and never emits IR. Confirmed in force: the suggester (LS-06/07) lives in `@sa/narrative-author`, which the compiler's purity lint forbids importing. The one lowering inside `compile()` (LS-04) is rule-based, not a model. The model proposes source at *authoring* time; a human commit freezes it; compile is pure.
2. **The vocabulary is frozen and closed** (§B). LS-00 ratified it from a census of the live tree; it is no longer a guess. `register` was *promoted* from free-form `NonEmptyString` to a typed 13-value enum (Decision H1).
3. **Phase LS changed the IR by zero.** `SCHEMA_VERSION` stays 8; intent rides in authored source and is validated, but is **not flowed into the IR** (deferred, Decision E). The `compile-002`/`determinism` goldens never moved; the new `compile-920` golden joins them as the first pin on suggester-emitted source.
4. **`content-collections.ts` is still untouched** — and LS-08 will be its *first* LS edit, **additive only** (a new `briefs` collection; every existing collection byte-untouched). The intended diff is pre-designed and architect-gated in §J before any installer exists (§A.1, §J.2).
5. **The cast model is ruled (a) and proven (§D).** Presence is extraction (the model's job), not staging: the LLM emits a per-beat `cast`; the validator asserts `speaker ∈ cast`. 920's render shows a silent observer standing in frame — the frame the rejected speaker-fold (b) would have left empty.

---

## A. Divergence log — Rev B plan vs as-built **[the centerpiece of Rev C]**

Each row is a place the implementation departed from Rev B, with the cause. None weakened the doctrine; most *simplified* the build.

### A.1 `content-collections.ts` never needed editing — **the biggest simplification**
- **Rev B planned (§5, §9, §10 LS-03):** cc gains an optional strict `intent:` sub-schema importing `@sa/intent` enums, in the LS-03 cut; this makes cc a shared file with Phase HUD requiring §18.3 cross-phase discipline.
- **As-built:** the live compiler reads the ` ```yaml moments ` block and surfaces it to cc as a **raw structured array** — there is no per-moment strict cc schema to extend. The authored `intent:` block passes through cc opaque and is validated only by the compiler's `02-validate` (the authoritative tier). LS-03 added zero cc lines.
- **Consequence:** Rev B's §18.3 "cc is a shared file with HUD" risk is **closed** for the intent work. The only shared anchor Phase LS touched is the root `eslint.config.mjs` boundary group (additive — see A.6). HUD and LS no longer contend on cc for this phase.

### A.2 The seam is inline in `04-resolve`, not a `04.5` stage
- **Rev B planned:** a new deletable `04.5-apply-legacy-lowerings.ts` stage (mirroring `05.4-narrate-code.ts`), reading `intent.emphasis`.
- **As-built:** `emphasisToSize` + `applyEmphasisSeam` are **functions inside `04-resolve.ts`**, called from `resolveCharacters` immediately after `applyCharacterActions`. The seam reads `m.intent?.emphasis`, no-ops if unset or on `hold` moments, and sets the speaker's `size` only when the author left it unset (authored-wins). No new stage; the orchestrator's stage list is unchanged.
- **Why:** the lowering is a per-character size assignment that belongs where characters are resolved; a whole stage was heavier than the work. Still deletable (three patched inserts, fully reversible), still pure, still proven by unit + integration tests.
- **Note:** the operator **refined the seam after LS-04 applied** (signature `emphasisToSize(emphasis: Emphasis | undefined): Size`, a `target`-find form). It stayed green on the golden. This produced lesson §E.2.

### A.3 The extension slot was dropped — rule of three
- **Rev B planned:** LS-05 = `phase-ls-05-extension-slot` (the `extensions:` YAML array, permissive-payload island inside strict schemas, D-4 semantics).
- **As-built:** **dropped.** The architect ruled that `emphasis` is the *only* intent label whose meaning is a compiler field; `beat` stages on the authoring side, `register` routes voice, `bubbleStyle`/`variant` are already first-class authored fields. A registry/extension abstraction around a single member is speculative generality on the most locked-down package in the repo. The decision is recorded as a breadcrumb comment at the LS-04 seam: *"the second field-meaning label copies this shape; the third justifies a registry — not before."*
- **Consequence:** Decision B's `extensions:` half is **shelved**, not cancelled — it returns if a genuine second compiler-side lowering appears. Nothing downstream depends on it.

### A.4 Tarball numbering re-mapped from LS-05 on
| Rev B slot | Rev B contents | As-built |
|---|---|---|
| LS-05 | extension-slot | **`phase-ls-05-narrative-author-scaffold`** (pkg + cinematographer-v0 `staging-defaults.ts`) |
| LS-06 | author pkg | **`phase-ls-06-suggester-engine`** (labeling: `## Story` → `@sa/llm` → labels) |
| LS-07 | engine | **`phase-ls-07-stage-and-freeze`** — staging wire + freeze-emit + 920 canary (shipped; pending apply) |
| LS-08/09 | adapter / freeze | TBD — folded/renamed once LS-07 lands |
- The Rev B "LS-06…09 = pkg/engine/adapter/freeze" block compressed: LS-05 carried pkg+staging, LS-06 carried the labeling engine.

### A.5 `emphasis` entered the vocabulary at LS-04, not LS-01
- **Rev B:** LS-01 seeds the full registry from the census.
- **As-built:** LS-01 froze `beat` + `register`; `emphasis` (Tier-2, the proof-of-seam's payload) was deliberately deferred and added to `@sa/intent` *in LS-04*, alongside the seam that consumes it (enum + guard + tag + `parseIntent` support + the `E238 unknown-emphasis` validator code). Keeping the vocabulary addition in the same cut as its first consumer kept each tarball self-justifying.

### A.6 Fixture IDs are 920–929, not 905+
- **Rev B:** "LS fixtures start at 905."
- **As-built (LS-00 §10 census):** 900–919 is a multi-program coverage block (FX at 905/906/913; others at 907–912) plus an un-numbered `fixture-anchor-group.md`. **920–929 was verified empty and is LS-reserved.** Canonical registry line: `900–919: coverage (multiple programs) · 920–929: LS`. The three LS fixtures: `fixture-narration-to-moments-920` (round-trip canary, LS-07), `fixture-staging-defaults-921` (shipped as the LS-05 vitest golden), `fixture-register-enum-922` (superset guard, LS-07+).

### A.7 The only shared-surface edit was the boundary lint (additive)
- LS-03 added four patterns to the compiler purity block in root `eslint.config.mjs`: `@sa/llm`, `@sa/llm/*`, `@sa/narrative-author`, `@sa/narrative-author/*`. This **pre-paid** the dependency quarantine for LS-05/06 (the packages were forbidden in the compiler before they existed). Additive, `count==1` full-line anchored. If HUD/FX also extend the boundary group, that one block is the rebase point.

---

## B. The frozen vocabulary (final, in `@sa/intent`)

All enums **alphabetical** (LS-01 freeze convention — the round-trip determinism gate needs stable order; a future superset addition lands deterministically). **Never rename** a value (the voice pipeline keys Rime auditions on `register`).

- **BEATS (6, FROZEN):** `aside`, `cta`, `explain`, `hook`, `intro`, `realise`.
- **RESERVED_BEAT_CANDIDATES (4, NOT frozen):** `observe`, `quip`, `teach`, `try` (the fixture-902 four). The human gold set decides if they are real beats or aliases. Validated as `E235 reserved-beat` today — recognized, not accepted.
- **REGISTERS (13, FROZEN, strict superset of all live values):** `challenge`, `closing`, `confused`, `deadpan`, `default`, `excited`, `explainer`, `intro`, `realising`, `reveal`, `urgent`, `warm-cta`, `whisper`. `intro` is a deliberate **homonym** (both a beat and a register). Decision H1 executed: `register` promoted; no `emotion` tag.
- **EMPHASIS (3, FROZEN):** `high`, `low`, `normal`. `emphasisToSize`: `high→lg`, `low→sm`, `normal→md`.
- **Excluded from `@sa/intent`:** `variant` (per-character, asset-registry-driven), `role` (derivable from speaker + character registry).
- **ID convention:** `beat[-speaker]-NN`; the `L015` lint asserts `intent.beat` equals the first hyphen segment of the moment id. Beats must stay single-segment forever.
- **Error codes owned by Phase LS:** `E234` unknown-beat, `E235` reserved-beat, `E236` missing-beat, `E237` unknown-intent-key, `E238` unknown-emphasis; lint `L015` beat-id-mismatch. (`E239` free; the `// E238–E239 reserved` comment is LS-03's and is correct to keep.)

---

## C. As-built tarball ledger (LS-00 → LS-07, all applied & `make verify-full`-green)

| # | Tarball (as shipped) | What it did | State |
|---|---|---|---|
| **LS-00** | `LS-00-census-and-v0-staging-v3.md` (memo, not a tarball) | Census of live prefixes/registers/moods; the §5 idiom map (9 `(beat,cast)` rows); v0 staging presets; 920-block reservation. | Done |
| **LS-llm-port** | `phase-ls-llm-port-fix-1` | The shared `@sa/llm` provider port (`LlmClient.completeStructured`, nonce fence, throwing validator, `FakeLlmClient`). | Applied |
| **LS-01** | `phase-ls-01-intent-package` | `@sa/intent`: frozen BEATS/REGISTERS, TagDef registry, guards, conventions. | Applied |
| **LS-02** | `phase-ls-02-tag-parse-validate-fix-1` | `parseIntent`/`validateRegister`/`validateBeatIdAgreement`/`serializeIntent`; neutral `IntentIssue`. | Applied |
| **LS-03** | `phase-ls-03-compiler-reads-intent-fix-1` | Wires `@sa/intent` into `02-validate`; `E234–E237`+`L015`; boundary lint (incl. `@sa/llm`/`@sa/narrative-author`). **No cc edit.** | Applied, green |
| **LS-04** | `phase-ls-04-emphasis-seam` | The proof-of-seam: `emphasis` added to `@sa/intent`; `E238`; `applyEmphasisSeam` in `04-resolve`; relocated the intent test to `tests/unit/`. | Applied, green |
| **LS-05** | `phase-ls-05-narrative-author-scaffold-fix-2` | `@sa/narrative-author` scaffold + cinematographer-v0 `staging-defaults.ts` (total §5 lookup, authored-wins merge); rule-of-three breadcrumb. | Applied, green |
| **LS-06** | `phase-ls-06-suggester-engine` | The labeling engine: `## Story` → `@sa/llm` structured labels validated by the frozen guards → `LabelledBeat[]`. Adds `@sa/narrative-author → @sa/llm` dep. | Applied, green |

**Doctrine/installer conventions in force (all cuts):** grep-first; uniquely-named idempotent `.tar.gz` installers logged in `.sa-applied-tarballs.log`; reproducible build-twice-identical-hash; `verify.sh` run **before** `make verify-full`; patches are fail-loud, regex-line-anchored, reversible; payloads carry a clean canonical manifest (no toolchain pollution). Gate every sandbox build against the repo's real `tsconfig.base.json` (§E.1).

### Remaining ledger (LS-07 → LS-11)
| # | Tarball | Contents | Blocked on |
|---|---|---|---|
| **LS-07** | `phase-ls-07-stage-and-freeze` + `fix-1` + `fix-2` + `fix-3` | Wire `LabelledBeat[]` → `stagingDefault` (cast model **ruled (a)**, §D); serialize to the frozen ` ```yaml moments ` block; the `920` canary. **Shipped end-to-end:** narration → labels → staging → emit → `compile` (clean, 0 warnings) → `materialize` → `render`. fix-1 landed 920 in `content/episodes/`; fix-2 fixed the emitter's first-moment `scene:inherit`→`auto` (cleared compiler E233); fix-3 pinned the compile-only IR (`compile-920.test.ts`, vitest snapshot, verbatim `compile-002` mirror — `now:MOCK_NOW` pins `generatedAt`, only `sourcePath` normalized). Snapshot generated + committed; `make verify-full` green. | **Done, green** |
| **LS-08** | `phase-ls-08-briefs-collection` | The **product loop**: `content/briefs/` envelope collection (cc recon complete, additive diff designed — **§J**); suggester CLI reads a brief, emits an episode with provenance frontmatter (`generatedFrom`/`sourceHash`/`suggesterVersion`); dedicated `923-fixture-brief-to-episode` pair; goldens. **First LS cut to touch `content-collections.ts`.** Acceptance = brief→episode→render. | LS-07 stills; architect sign-off on §J diff |
| **LS-09** | TBD | `fixture-register-enum-922` superset guard — and the natural carrier for the **hold-pad-boundary** coverage (§I.3, unexercised on suggester source since 920 is all-speech). | LS-08 |
| **LS-10** | `phase-ls-10-eval-harness` | Score the suggester against the **human** gold set; the HUD easy-mode lane (Decision I). | Human gold set (parallel) |
| **LS-11** | `phase-ls-11-editor-vehicle` | C2 CLI first, then editor advisory (Tab-accept). | LS-10 |

---

## D. The cast model — **RULED (a)** [was: the open decision LS-07 needed]

The suggester engine (LS-06) emits `LabelledBeat[]` (`speaker`/`text`/`register`/`beat`/`emphasis?`). To call `stagingDefault(beat, castSize, speakerSlot, runIndex?)`, LS-07 must derive **`castSize`** (how many characters are on stage for the beat) and **`speakerSlot`** (the speaker's index among them). The narration does not state this directly. The fork:

- **(D-a) LLM extracts cast — RULED.** A per-beat `cast` field (character ids present, speaker among them) on the labeling schema; the engine computes `castSize = cast.length`, `speakerSlot = cast.indexOf(speaker)`. The doctrine decides it: which characters are present is *semantic content of the narration* ("Quackster wanders in", "Mator watches silently") — extraction's job, the speaker's sibling, not a staging judgment. (D-b)'s speaker-fold can't recover silent observers (the `explain`/2 shadow), and a presence convention in prose is a deterministic parser for non-deterministic text. Hardening: `cast` is registry-constrained at the compile/freeze gate (same pattern as `variant`), the throwing validator asserts `speaker ∈ cast`, and `speakerSlot` derives by the documented cast-order rule. Misextractions surface at human-accept — the freeze gate doing its job. **Implemented in LS-07.**
- **(D-b) Engine infers cast deterministically** from a running stage-state (characters seen/entered/exited across the act). Keeps `cast` out of the LLM schema; needs a presence/exit convention the narration must express.

**fixture-902 resolved:** `content/episodes/902-fixture-attention-video-overlay.md` — a `format: moments` fixture, *not* a narration contract. Its multi-character ids (`teach-profrod`, `try-mator`, `quip-quackster`, `observe-rod`) confirm cast varies 3–4 per beat with silent observers, ratifying that presence is narration-borne and the multi-character case is real. The consequence: **LS-07 *defines* the `## Story` contract rather than discovering it** — a minimal markdown section of prose/dialogue, format-tolerant, raw to the model — and `fixture-narration-to-moments-920` is its first authored artifact (hand-written `## Story` + the suggester-proposed, human-frozen moments block; the inversion is written into the fixture's header).

Other open items (none block LS-07 code):
- **Decision E (intent → IR):** still deferred. Promoting `register` from `z.string()` to `z.enum(REGISTERS)` in `episode-ir`, and flowing `intent` into the IR, carries version-semantics risk; out of scope until a consumer needs it.
- **Decision D (precision/recall bar):** the inter-annotator-agreement ceiling is set by the human gold set (firewall §8 forbids an LLM-drafted gold set). Parallel human/designer track; blocks only LS-10's scoring, nothing in LS-07/08/09.
- **RESERVED_BEAT_CANDIDATES:** are `observe`/`quip`/`teach`/`try` real beats or aliases? Gold-set decision; affects only whether they migrate from reserved to frozen.

---

## E. Lessons learned (now standing fixtures) **[carry to every future cut]**

1. **Gate against the repo's real `tsconfig.base.json`.** It is **`strict: true` only** — no `noUncheckedIndexedAccess`, no `exactOptionalPropertyTypes`. These two flags flip whether index-access and optional-property `??`/conditional guards are "necessary"; a sandbox base stricter than the repo passes locally and fails the repo's `lint:ci` (`@typescript-eslint/no-unnecessary-condition`). Cost: the LS-05 fix-2 cycle. The aligned base is the reusable gate fixture.
2. **Anchor patches on signatures and test-backed symbols, never on prose comments.** `04-resolve.ts` was hand-refined after LS-04 (the seam comment was rewritten); a breadcrumb anchored on that prose failed loud. Re-anchored on `export function emphasisToSize` (a passing test imports it, so it provably exists and can't be reflowed). Cost: the LS-05 fix-1 cycle. Also: documentation patches should be **best-effort (warn, not fatal)** so a cosmetic miss never blocks a package drop.
3. **Compiler tests live in `tests/unit/` + `tests/integration/`**, not co-located in `src/`. A co-located `*.test.ts` may silently never run under the vitest include. LS-04 relocated LS-03's intent test into `tests/unit/`; `make verify-full`'s `error-catalog-coverage` test (51 cases) independently confirms every error code (incl. `E238`) has a matching META + `COMPILER_ERRORS.md` row.
4. **Reality wins, repeatedly.** The two biggest Rev B assumptions that fell — cc needing an edit, and a `04.5` stage — were both resolved by reading the live bytes before cutting. Re-grep before binding; a recon round-trip is cheaper than a fix cycle.

---

## F. Architecture as-built (the parts that held from Rev B)

Unchanged and confirmed in force: the LLM-labels / compiler-lowers split (D-1); suggestion-only, frozen-source seam (D-2/D-7); `@sa/intent` as the single shared contract imported by the compiler (and now by `@sa/narrative-author`); the determinism HARD invariant (same frozen `.md` → byte-identical IR — `compile-002`/`determinism` goldens green through all six cuts); the three-tier validation philosophy (cc structural / compiler semantic / editor advisory), **minus** tier-1's cc role, which the raw-array surface made unnecessary (§A.1).

**Package layout (as-built):**
- `@sa/intent` — frozen vocabulary + parse/validate/serialize. Imported by the compiler and by `@sa/narrative-author`.
- `@sa/llm` — shared provider port (one `LlmClient`, three adapters incl. `FakeLlmClient`).
- `@sa/narrative-author` — authoring-side: `staging-defaults.ts` (cinematographer-v0) + `suggest.ts` (labeling engine). Depends on `@sa/intent` + `@sa/llm`. **Forbidden in the compiler / `episode-ir` / any render path** by the purity lint.
- `@sa/episode-compiler` — reads/validates/lints `intent:`; the `emphasis→size` seam in `04-resolve`. **Pure** — imports neither authoring package nor `@sa/llm`.

---

## G. Coordination (HUD / FX / MS)

- **Phase HUD** is paused. Because Phase LS never touched `content-collections.ts` (§A.1), the Rev B §18.3 cc shared-file discipline for the intent block is **moot**. The only shared anchor LS touched is the root `eslint.config.mjs` boundary group (additive). HUD remains the cheapest first customer of the LS engine (Decision I, the easy-mode lane in LS-10) — unchanged.
- **Phase FX** owns `E270–E274` + `phase-fx-*` markers in `04-resolve.ts`. LS-04 **patched around** those markers (never overwrote) and took `E238`; no collision. If FX/HUD also extend the boundary group, rebase on that one block.
- **Phase MS** (the Rev B `05-materialize`/`05-emit` churn) never collided — LS lives in `02-validate`/`04-resolve`/two new packages.
- **Repo hygiene:** the staged deletion of `.sa-wvr5-manifest` (FX's banned marker file, now log-only post the false-supersession incident) **should be committed, not restored** — every program agreed marker files die. It rides in the next commit. Same family, surfaced by the LS-07 golden recon: `packages/episode-compiler/tests/fixtures/expected-ir/002-loops-forever.json.bak` is an abandoned approach (002 is pinned by a vitest **snapshot**, not an expected-IR JSON; the `.bak` was never wired) — `git rm` it.

---

## H. Acceptance criteria status

- **Determinism round-trip** (`parse∘serialize === id`, stable key order): green (LS-02).
- **`compile 002-loops-forever` byte-identical** against the in-tree golden: green through LS-03/04 (intent not flowed to IR; seam no-ops on 002's explicit sizes).
- **Beat-prefix agreement lint (`L015`) green across `content/`:** enforced by LS-03; `make verify-full` green.
- **The proof-of-seam:** `emphasis → size` live, unit + integration tested (LS-04).
- **The suggester labels:** `## Story` → validated `LabelledBeat[]`, `FakeLlmClient`-gated, 24 tests (LS-05/06).
- **Pending:** the narration→moments round-trip canary (920, LS-07); the eval harness number vs the human gold set (LS-10).

---

## I. Enhancement ledger (named, evidence-gated) **[Rev C — filed from the 920 render]**

The first end-to-end render of 920 (narration → labels → staging → emit → `compile` clean, 0 warnings → `materialize` → `render`) validated the thesis and the cast model: **option (a) is vindicated in renderable IR** — `mator`, the silent observer the narration mentions ("Mator watching"), stands in frame for the whole intro/explain span (onscreen 5,280ms compile / 10,020ms materialized, speaking only in the hook). That is the exact frame option (b)'s speaker-fold would have left empty. The render also surfaced staging the v0 cinematographer gets *legal but not yet good*; per the step-4 discipline these are **named future enhancements with the stills as their evidence exhibit, not reactive tuning**:

- **I.1 — Scene-variety heuristic.** The v0 cinematographer has no scene opinion, so every preset emits `inherit`; with the first-moment `auto` (fix-2) resolving to the pillar default, 920 rides one `diamond-wave-lattice` backdrop for four of five beats (until `cta`'s `void`). The future fix gives `stagingDefault` a scene opinion (pillar-default rotation, or beat-class-keyed variants). **Sequencing: after WP-04's per-variant art pass** — that program is enriching each backdrop, so "monotonous" may partly dissolve; tuning the variety heuristic now would be against a moving baseline. Evidence: 920 stills.
- **I.2 — Run-aware staging (the continuity supervisor).** The v0 lookup stages each beat independently (`runIndex` accepted-and-ignored, by §5 design), so a character can jump `bottom-center/lg → right/sm → top-center/sm` across consecutive beats — legal, but without continuity. The future fix is the `runIndex`-reserved run-aware pass: consecutive same-speaker beats hold position; cast members move ≤1 slot/beat. Evidence: 920 stills.
- **I.3 — Hold-pad-boundary coverage.** 920 is all-speech, so the speech-vs-hold retime boundary (holds keep authored durations through the pad) has **never been exercised on suggester-emitted source**. Per the fixture doctrine it gets its own fixture, not a 920 edit — folded onto the next LS fixture that naturally carries holds (likely `922` register-enum with a hold-closer; one fixture serving its own feature while incidentally exercising the boundary is allowed, leaning on another feature's fixture is not).

## J. LS-08 design — `phase-ls-08-briefs-collection` **[Rev D — pending architect sign-off before any installer]**

LS-08 is the first LS cut to touch the shared `content-collections.ts`. Per the standing discipline (and the architect's explicit instruction), this section **is** the diff-shape review: recon first, design here, build only after sign-off.

### J.1 — cc recon (live read of `content-collections.ts` v3.2)

The pattern is clean and the briefs collection slots into it with zero structural novelty:

- **Collection shape:** `defineCollection({ name, directory, include, schema, transform })`, all registered in one `defineConfig({ content: [...] })` array at the foot of the file.
- **Markdown helper:** `markdownSchema(shape) = z.object({ ...shape, content: z.string() }).strict()`. Every md collection uses it; the transform peels `content` off and reshapes.
- **Section parsing:** `parseSections(body)` already exists and is shared (dailyPosts + protocols). It splits on `## Heading`, **lowercases** the heading to the key (`## Story` → `"story"`), and is exactly the primitive a brief envelope needs.
- **Cast vocabulary:** `CharacterIdEnum = z.enum(CHARACTER_IDS)` (from `@sa/episode-ir/constants`) — the registry constraint the architect specified for `cast` is already imported and in use.
- **Frontmatter template:** `BaseProtocolFields` (id `^\d{3,}`, slug, title, description, series, pillar, characters, tags, publishedAt, cta…) is the shape an emitted episode mirrors — and 920's committed frontmatter is the working instance of it.

### J.2 — ⚠ The one discrepancy to resolve BEFORE the installer (architect input requested)

The cc `protocols` collection declares **`directory: "content/protocols"`**, and **there is no `episodes` collection** in the `defineConfig` content array. But episodes compile from **`content/episodes/`** (`make episode-compile episode=920` read `content/episodes/920-…md`; git status tracks `content/episodes/`). So as the live file reads, the directory the suggester would **emit into** (`content/episodes/`) is **not** the directory cc validates (`content/protocols/`) — meaning emitted episodes are gated by the **compiler** (`02-validate`) but *not* by content-collections. Three possibilities, and LS-08's emit target + whether a cc `episodes` collection is in-scope depend on which is true:

1. **Rename in flight** — `content/protocols/` → `content/episodes/` happened in the repo and the pasted v3.2 is one line stale. (Most likely; everything else points at `episodes`.) → LS-08 is purely additive (briefs only); episodes already cc-covered under the renamed dir.
2. **Genuine split** — `content/protocols/` (cc-validated, web-facing) and `content/episodes/` (compiler input) are distinct trees. → emitted episodes are compiler-validated only; fine for LS-08, but worth a note.
3. **Gap** — episodes *should* be cc-validated and currently aren't. → out of LS-08 scope, but flag for a separate cut.

**This does not block the briefs design** (briefs get their own new `content/briefs/` dir regardless) — but it decides the CLI's emit path and whether "register an `episodes` collection" is a rider. One `grep -n 'directory:' content-collections.ts` against the live repo + a one-line ruling settles it.

> **RESOLVED (Rev D, grep landed):** `ls content/` shows **both** `episodes/` (12 Jun — the live tree, 920's home) and `protocols/` (6 Jun, older); `grep -n 'directory:'` shows cc's `protocols` collection at line 1208 points at `content/protocols`, and **no collection points at `content/episodes`**. So the live episode tree the compiler renders is **cc-unvalidated**; cc validates the older `protocols/` dir. This is branch **2-or-3** (a genuine split vs a gap — a `ls content/protocols content/episodes` disambiguates: legacy slide-protocols intentionally kept ⇒ split; empty/stale ⇒ gap, likely a migration-leftover where the `protocols→episodes` rename left the cc line and the old dir behind). **Consequences are fixed in every branch:** (1) the CLI emits to **`content/episodes/`** — the consumer the compiler reads, not the cc registry; (2) LS-08 stays **purely additive** (briefs only); (3) the cc directory correction is a **separate cut** (riverar one-liner or a named micro-cut), never riding LS-08, since it edits an existing collection. The `ls content/protocols content/episodes` to label branch 2 vs 3 is a **non-blocking follow-up**.

### J.3 — The additive diff (proposed)

Purely additive: one new collection definition + one line in the content array. **Every existing collection byte-untouched** — no edit to `protocols`, the `Moment*` schemas, or any shared helper.

```ts
// ── Briefs (LS-08 phase-ls-08-briefs-collection) ──────────────────────────────
// The upstream, human-authored source. One md per idea; the suggester derives an
// EPISODE from its `## Story` section (HUD will derive daily-posts from its own
// sections later). Envelope-only: minimal frontmatter + "at least one known
// section present". The known-section registry is a NAMED CONSTANT so it grows
// as formats define sections — `## Story` is v0's sole member.
const BRIEF_SECTIONS = ["story"] as const;          // lowercase (parseSections lowercases); grows with HUD
const BriefTargetEnum = z.enum(["episode", "daily-post"]);  // advisory routing only

const briefs = defineCollection({
  name: "briefs",
  directory: "content/briefs",
  include: "**/*.md",
  schema: markdownSchema({
    id:      z.string().regex(/^\d{3,}/),
    slug:    NonEmptyString.max(80),           // must match filename (compiler/CLI cross-check)
    title:   NonEmptyString.max(120),
    format:  z.literal("brief"),               // discriminant; keeps briefs un-confusable with protocols
    cast:    z.array(CharacterIdEnum).optional(),       // registry-constrained, like protocols.characters
    targets: z.array(BriefTargetEnum).optional(),
  }),
  transform: (doc) => {
    const { content, ...frontmatter } = doc;
    const sections = parseSections(content);
    const known = BRIEF_SECTIONS.filter((s) => s in sections);
    if (known.length === 0) {
      throw new Error(
        `brief ${frontmatter.slug}: body must contain at least one known section ` +
          `(${BRIEF_SECTIONS.map((s) => `## ${s}`).join(", ")}). See docs/BRIEF_FORMAT.md.`,
      );
    }
    return { ...frontmatter, sections };
  },
});

// …and in defineConfig.content, append one entry:
//   protocols, characters, characterShared,
//   briefs,   // ← LS-08
```

Design notes: `format: z.literal("brief")` mirrors the cc's discriminant idiom and keeps a brief from ever being mistaken for a protocol; `cast` reuses `CharacterIdEnum` (no new vocabulary); the known-section check is a named-constant gate (not a hardcoded string) so HUD adds `"hook"`/`"key points"`/etc. by extending `BRIEF_SECTIONS`, not by editing logic. The brief is **pure markdown** — frontmatter + `## Story` prose, *no* moments block (that's the derived artifact).

### J.4 — The suggester CLI (the thin new layer; the LS-06/07 engine is unchanged)

`suggestLabels` already extracts `## Story` format-tolerantly from arbitrary markdown — so the new code is only the CLI glue: resolve `content/briefs/<slug>.md` → labels → `stagingDefault` → `emitMoments` → **write `content/episodes/<slug>.md` as a new file**. Hard rules: never mutate the brief; never overwrite an existing episode without explicit `--force` (the git diff is the freeze gate — silently clobbering a frozen episode punches through it). Emitted frontmatter carries the provenance trio — `generatedFrom: briefs/<slug>.md`, `sourceHash` (of the brief's bytes), `suggesterVersion` — and otherwise mirrors 920's head (the template). git-diff-is-review; commit-is-freeze.

### J.5 — Fixture pair + goldens (fixture-doctrine-complete from birth)

- **`923-fixture-brief-to-episode`** (921/922 reserved): `content/briefs/923-…md` — a clean, writer's-eye brief (frontmatter + `## Story`, nothing else) — plus the emitted `content/episodes/923-…md`, FakeLlmClient-generated, human-frozen by commit. Its narration is **deliberately different from 920's** (different cast mix, different beat shapes): it tests the *collection plumbing and CLI*, not re-tests labeling.
- **Acceptance = the product loop runs:** brief validates under the new collection schema → CLI emits → emitted episode **compiles and renders** (`compile → materialize → render → episode-midpoints`), stills to riverar. That render is the operator's actual "end to end."
- **Goldens:** brief-schema cases (good passes; missing-section / bad-slug / unregistered-cast each fail with named errors); a CLI test with FakeLlmClient pinning the emitted file's deterministic parts (`sourceHash` is deterministic from fixture bytes → pinnable; `generatedAt`-class fields follow the fix-3 normalization lesson); and the `--force`-refusal negative.

### J.6 — Explicitly out of scope (restated so it can't creep)

HUD's daily-post generation from briefs (a HUD-program cut against the same collection, later); back-filling briefs for 001/002 (grandfathered, self-documenting by absent provenance); the stale-derivation WARN lint (named enhancement, post-split). LS-08 ships the episode loop only.

---

*End of Phase LS Master Implementation Guide Rev D. The single most important line is unchanged from Rev A/B: the LLM labels, the compiler lowers, and the moment a human accepts a label it becomes frozen source the model never touches again. Rev D's contribution is the proof that the line holds across the *whole* pipeline: narration travels `## Story` → labels → staging → emit → a clean `compile`/`materialize`/`render`, the cast model ruled (a) is vindicated in renderable IR (the silent observer stands in frame), and the compile output is pinned by a byte-identity golden so "frozen" can never silently drift. What remains is the product loop — LS-08 makes the brief a first-class, schema-validated source file so a writer commits clean markdown and gets a rendered episode back. The pipeline is proven; the loop is designed (§J) and waiting on one directory ruling and riverar's 920 stills.*
