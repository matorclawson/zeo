# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev E)

**Status:** 🟢 **THE PRODUCT LOOP IS PROVEN THROUGH COMPILE.** LS-00 through **LS-08** are shipped, applied to the operator's repo (`feat/54-arxiv`), and green. The thesis — *the model proposes source; humans freeze it; everything downstream is deterministic* — now has a complete trace from a first-class **brief** (plain-narration markdown, schema-validated as *its own* source file) all the way to compiled IR: a writer committed `content/briefs/923-…md`, the suggester derived `content/episodes/923-…md`, and it **compiled clean — 0 diagnostics, all seven invariants true**. Rev D proved the *pipeline* (920: narration and frozen moments cohabiting one file). **Rev E proves the *product loop*** (923: a separate, schema-validated brief → a derived, frozen, compiling episode). The writer's actual experience — *commit a clean brief, get an episode back* — has now run end-to-end through compile; the only step left is the render/stills pixel, and it is mechanical (the IR is valid and complete).

Rev E carries Rev D's reconciliation forward verbatim (the divergence log §A, frozen vocabulary §B, lessons §E, architecture §F all stand) and records the LS-08 ship: **both halves built, applied green, and the loop closed through compile.** It also (1) promotes §J from *design* to *as-built*, (2) gives §J.2 its **final ruling** — the directory discrepancy is the **migration gap**, now labelled by `ls` — and (3) opens **§K**, the tracked follow-up cuts (chief among them the cc-directory-correction the gap implies).

**What Rev D established and Rev E confirms in production:** both halves of Phase LS are built; the pipeline is proven on real bytes (920, pinned by the `compile-920` byte-identity golden); the cast model is ruled **(a)** and was vindicated in 920's renderable IR (a silent observer standing in frame). **Rev E adds the complementary proof from 923's compiled IR** — the same model producing a `characterExit` for an observer who is *present then absent* — and the first end-to-end run with the **brief as a separate, schema-validated, first-class source**.

**Supersedes:** Rev D (which superseded Rev C/B). Carry forward verbatim everything not amended here: the doctrine (D-1…D-7), the determinism HARD invariant (§7), the firewalled LS-00 probe, Decision D's balanced precision+recall bar, and the §18 HUD seam doctrine.

**Governing doctrine:** unchanged. *The model proposes source; humans freeze it; everything downstream is deterministic.* Reality wins — re-grep before trusting.

---

## 0. Executive summary (Rev E)

The author should write **only the story**; a deterministic pipeline infers the staging. Phase LS builds the authoring intelligence: an LLM that **labels** beats with closed-vocabulary intent at authoring time, frozen into ordinary source, never running inside `compile()`. Rev E's status, in one paragraph:

**Both halves are built, the pipeline is proven, and the product loop now runs through compile on real bytes.** The compiler side (`@sa/intent` frozen vocabulary; the compiler reading/validating/linting authored `intent:` in LS-01/02/03; the `emphasis → size` lowering in LS-04) lowers frozen labels to deterministic staging with zero model involvement. The authoring side (`@sa/narrative-author`: cinematographer-v0 staging in LS-05, the suggester labeling engine in LS-06, the stage→freeze→emit chain in LS-07, and **the brief→episode loop in LS-08**) now takes a writer's plain-narration **brief** all the way to a committed, compiling episode. LS-07 closed the loop through *render* for a self-contained canary (920). **LS-08 closed the *product* loop: a brief is now a first-class, schema-validated source file (`content/briefs/`, applied green — `content:gen` builds 15 collections / 123 documents), and `briefToEpisode` derives a frozen episode from it that compiles clean.** The determinism invariant held throughout: same frozen `.md` → byte-identical IR; the emitted 923 episode is byte-identical across regeneration (`sha256:d9e16176…`), and that hash is consistent across `briefToEpisode`'s output, the committed file, the freeze round-trip golden, and the compiler's `meta.sourceHash`. **What remains is the render/stills acceptance pixel** (mechanical), then the eval harness and editor vehicle (LS-10/11), and one hygiene cut the gap surfaced (§K.1).

### 0.1 Load-bearing facts a resumer must internalize (Rev E)

1. **The LLM is NEVER in `compile()`** and never emits IR. Confirmed in force across LS-08: `briefToEpisode` and the suggester live in `@sa/narrative-author`, which the compiler's purity lint forbids importing. The one lowering inside `compile()` (LS-04) is rule-based. The model proposes source at *authoring* time; a human commit freezes it; compile is pure. 923 proves it end to end: the model labelled the brief's `## Story`; a human committed the derived episode; the compiler — importing none of it — produced clean IR.
2. **The vocabulary is frozen and closed** (§B). LS-00 ratified it from a census; `register` was promoted to a typed 13-value enum (Decision H1). 923 exercises a *different* slice than 920 (beats `hook`/`aside`/`explain`/`cta`; registers `explainer`/`deadpan`/`warm-cta`) — all frozen, all validated.
3. **Phase LS changed the IR by zero.** `SCHEMA_VERSION` stays 8; intent rides in authored source, validated but **not flowed into the IR** (deferred, Decision E). The `compile-002`/`determinism` goldens never moved; `compile-920` pins the suggester-emitted canary; 923 adds a second emit-level pin (the freeze round-trip golden — see §J.5).
4. **`content-collections.ts` is now touched — additively, and applied green.** LS-08 part 1 added a `briefs` collection (the 15th; `content:gen` builds **15 collections / 123 documents**; the 923 brief validates through the real cc). **Every pre-existing collection is byte-untouched.** The §J.2 finding stands and is now fully labelled (**the migration gap**, §J.2/§K.1): the live episode tree (`content/episodes/`) is **compiler-gated only — not a cc collection** — so emitted episodes are validated by the compiler's `02-validate`, not by cc. Closing that gap is a tracked, separate cut (§K.1), never part of a feature cut.
5. **The cast model is ruled (a) and TWICE-proven.** Presence is extraction (the model's job), not staging: the LLM emits a per-beat `cast`; the validator asserts `speaker ∈ cast`. **920** showed a silent observer *standing in frame* (Mator, mentioned-not-speaking, onscreen for the intro/explain span). **923** shows the complementary motion in compiled IR: Quackster is present-but-silent through `hook`/`aside`/`explain` (onscreen 6,820ms) and **`characterExit`s at `cta-01`** because that beat's extracted cast is `[profrod]` alone — an exit the rejected speaker-fold (b) could never produce. The freeze gate and the compiler both honor the extraction.

---

## A. Divergence log — Rev B plan vs as-built **[carried verbatim from Rev C/D]**

Each row is a place the implementation departed from Rev B, with the cause. None weakened the doctrine; most *simplified* the build.

### A.1 `content-collections.ts` never needed editing for the intent work — **the biggest simplification**
- **Rev B planned:** cc gains an optional strict `intent:` sub-schema importing `@sa/intent` enums in LS-03; cc becomes a shared file with Phase HUD requiring §18.3 discipline.
- **As-built:** the live compiler reads the ` ```yaml moments ` block and surfaces it to cc as a **raw structured array** — no per-moment strict cc schema to extend. The authored `intent:` passes through cc opaque and is validated by the compiler's `02-validate` (the authoritative tier). LS-03 added zero cc lines.
- **Consequence:** Rev B's §18.3 "cc is a shared file with HUD" risk is **closed** for the intent block. *(Rev E footnote: LS-08 later made the FIRST LS cc edit — additively, a new `briefs` collection — see §J. The intent block remains untouched; the two facts coexist.)*

### A.2 The seam is inline in `04-resolve`, not a `04.5` stage
- `emphasisToSize` + `applyEmphasisSeam` are **functions inside `04-resolve.ts`**, called from `resolveCharacters` after `applyCharacterActions`; they read `m.intent?.emphasis`, no-op if unset or on `hold` moments, set the speaker's `size` only when the author left it unset (authored-wins). No new stage. The operator refined the seam after LS-04 applied; it stayed green (lesson §E.2).

### A.3 The extension slot was dropped — rule of three
- **Dropped.** `emphasis` is the only intent label whose meaning is a compiler field; a registry/extension abstraction around a single member is speculative generality. Breadcrumb at the LS-04 seam: *"the second field-meaning label copies this shape; the third justifies a registry — not before."* `extensions:` returns only if a genuine second compiler-side lowering appears.

### A.4 Tarball numbering re-mapped from LS-05 on
| Rev B slot | Rev B contents | As-built |
|---|---|---|
| LS-05 | extension-slot | **`phase-ls-05-narrative-author-scaffold`** (pkg + cinematographer-v0 `staging-defaults.ts`) |
| LS-06 | author pkg | **`phase-ls-06-suggester-engine`** (labeling: `## Story` → `@sa/llm` → labels) |
| LS-07 | engine | **`phase-ls-07-stage-and-freeze`** (+fix-1/2/3) — staging wire + freeze-emit + 920 canary + `compile-920` golden |
| LS-08 | adapter / freeze | **`phase-ls-08-briefs-collection`** + **`phase-ls-08-brief-to-episode`** — the product loop (two-part cut) |

### A.5 `emphasis` entered the vocabulary at LS-04, not LS-01
- LS-01 froze `beat` + `register`; `emphasis` was deferred and added to `@sa/intent` *in LS-04* alongside the seam that consumes it (enum + guard + tag + `parseIntent` support + `E238`). Keeping the addition in the same cut as its first consumer kept each tarball self-justifying.

### A.6 Fixture IDs are 920–929, not 905+
- 900–919 is a multi-program coverage block (FX at 905/906/913); **920–929 is LS-reserved.** LS fixtures: `920` (round-trip canary, LS-07), `921` staging-defaults (LS-05 golden), `922` register-enum (LS-09), **`923` brief-to-episode (LS-08)**.

### A.7 The only shared-surface edit (pre-LS-08) was the boundary lint (additive)
- LS-03 added four patterns to the compiler purity block in root `eslint.config.mjs` (`@sa/llm`, `@sa/llm/*`, `@sa/narrative-author`, `@sa/narrative-author/*`), pre-paying the dependency quarantine. Additive, full-line anchored. *(LS-08's cc edit is the second additive shared-surface touch; see §J.3.)*

---

## B. The frozen vocabulary (final, in `@sa/intent`) **[carried verbatim]**

All enums **alphabetical** (LS-01 freeze convention). **Never rename** a value (the voice pipeline keys Rime auditions on `register`).

- **BEATS (6, FROZEN):** `aside`, `cta`, `explain`, `hook`, `intro`, `realise`.
- **RESERVED_BEAT_CANDIDATES (4, NOT frozen):** `observe`, `quip`, `teach`, `try`. Validated as `E235 reserved-beat` today. The human gold set decides if they are real beats or aliases.
- **REGISTERS (13, FROZEN):** `challenge`, `closing`, `confused`, `deadpan`, `default`, `excited`, `explainer`, `intro`, `realising`, `reveal`, `urgent`, `warm-cta`, `whisper`. `intro` is a deliberate homonym (beat + register).
- **EMPHASIS (3, FROZEN):** `high`, `low`, `normal`. `emphasisToSize`: `high→lg`, `low→sm`, `normal→md`.
- **ID convention:** `beat[-speaker]-NN`; the `L015` lint asserts `intent.beat` equals the first hyphen segment of the moment id.
- **Error codes owned by Phase LS:** `E234` unknown-beat, `E235` reserved-beat, `E236` missing-beat, `E237` unknown-intent-key, `E238` unknown-emphasis; lint `L015` beat-id-mismatch.

---

## C. As-built tarball ledger (LS-00 → LS-08, all applied & green)

| # | Tarball (as shipped) | What it did | State |
|---|---|---|---|
| **LS-00** | `LS-00-census…` (memo) | Census; the §5 idiom map; v0 staging presets; 920-block reservation. | Done |
| **LS-llm-port** | `phase-ls-llm-port-fix-1` | The shared `@sa/llm` port (`completeStructured`, nonce fence, throwing validator, `FakeLlmClient`). | Applied |
| **LS-01** | `phase-ls-01-intent-package` | `@sa/intent`: frozen BEATS/REGISTERS, TagDef registry, guards, conventions. | Applied |
| **LS-02** | `phase-ls-02-tag-parse-validate-fix-1` | `parseIntent`/`validateRegister`/`validateBeatIdAgreement`/`serializeIntent`. | Applied |
| **LS-03** | `phase-ls-03-compiler-reads-intent-fix-1` | Wires `@sa/intent` into `02-validate`; `E234–E237`+`L015`; boundary lint. **No cc edit.** | Applied, green |
| **LS-04** | `phase-ls-04-emphasis-seam` | The proof-of-seam: `emphasis` + `E238` + `applyEmphasisSeam` in `04-resolve`. | Applied, green |
| **LS-05** | `phase-ls-05-narrative-author-scaffold-fix-2` | `@sa/narrative-author` scaffold + cinematographer-v0 `staging-defaults.ts`. | Applied, green |
| **LS-06** | `phase-ls-06-suggester-engine` | The labeling engine: `## Story` → `@sa/llm` → validated `LabelledBeat[]`. | Applied, green |
| **LS-07** | `phase-ls-07-stage-and-freeze` (+fix-1/2/3) | `LabelledBeat[]` → staging → frozen `moments` block; the 920 canary; `compile-920` byte-identity golden. Narration → render clean (0 warnings). | Applied, green |
| **LS-08 ①** | `phase-ls-08-briefs-collection` | **The brief as first-class source.** Additive `briefs` cc collection (`content/briefs/`, envelope schema + `## Story` section gate + slug↔filename check); the 923 brief. `content:gen` → **15 collections / 123 documents**; 923 brief validates; `make verify-full` green. **First LS cc edit (additive).** | Applied, green |
| **LS-08 ②** | `phase-ls-08-brief-to-episode` | **The loop.** `briefToEpisode` (pure: brief + labels + now → episode `.md`) + `writeEpisodeFile` (the `--force` freeze gate); provenance comment block; the derived 923 episode; goldens (45 narrative-author tests incl. 10 new + the **freeze round-trip**). 923 **compiles clean — 0 diagnostics, 7/7 invariants.** | Applied, green |

**Doctrine/installer conventions in force (all cuts):** grep-first; uniquely-named idempotent `.tar.gz` installers logged in `.sa-applied-tarballs.log`; reproducible build-twice-identical-hash; `verify.sh` before `make verify-full`; patches fail-loud, line-anchored, reversible; clean payload manifests. **Installer doctrine refined at LS-08 (operator complaint):** installers **run from the repo root with no required arg** (auto-detect the repo by walking up for the `content-collections.ts` sentinel), and are **macOS/BSD-portable** (`shasum -a 256` fallback for `sha256sum`; literal-tab handling). Gate every sandbox build against the repo's real `tsconfig.base.json` (§E.1).

### Remaining ledger (LS-09 → LS-11)
| # | Tarball | Contents | Blocked on |
|---|---|---|---|
| **LS-09** | TBD | `fixture-register-enum-922` superset guard — and the natural carrier for the **hold-pad-boundary** coverage (§I.3, unexercised on suggester source — 920 and 923 are both all-speech). | — |
| **LS-10** | `phase-ls-10-eval-harness` | Score the suggester against the **human** gold set; the HUD easy-mode lane (Decision I). | Human gold set (parallel) |
| **LS-11** | `phase-ls-11-editor-vehicle` | The **polished C2 CLI** (real-llm wiring around the LS-08 core), then editor advisory (Tab-accept). LS-08 shipped the generation *core*; LS-11 is the interactive vehicle. | LS-10 |

---

## D. The cast model — **RULED (a), TWICE-PROVEN**

The suggester emits `LabelledBeat[]` (`speaker`/`text`/`register`/`beat`/`cast`/`emphasis?`). `castSize = cast.length`, `speakerSlot = cast.indexOf(speaker)`. The doctrine decides it: which characters are present is *semantic content of the narration* — extraction's job, the speaker's sibling, not a staging judgment. `cast` is registry-constrained at the compile/freeze gate; the throwing validator asserts `speaker ∈ cast`. **Implemented in LS-07, vindicated twice:**

- **920 (LS-07, the standing-observer proof):** Mator, a silent observer the narration only *mentions*, stands in frame across the intro/explain span — the exact frame option (b)'s speaker-fold would have left empty.
- **923 (LS-08, the exit proof, from compiled IR):** Quackster is extracted into the cast of `hook`/`aside`/`explain` (present, silent except `aside`), then **dropped from `cta`** whose cast is `[profrod]`. The compiler emits a `characterExit` for Quackster at `cta-01` (onscreen 6,820ms of 8,800ms total). Presence *and absence* are both narration-borne; (b) can encode neither. The two fixtures together exercise both directions of the cast motion.

Other open items (none block shipped work): **Decision E (intent → IR)** still deferred; **Decision D (precision/recall bar)** set by the human gold set (blocks only LS-10); **RESERVED_BEAT_CANDIDATES** a gold-set decision.

---

## E. Lessons learned (now standing fixtures) **[carry to every future cut]**

1. **Gate against the repo's real `tsconfig.base.json`** — `strict: true` only (no `noUncheckedIndexedAccess`, no `exactOptionalPropertyTypes`). A stricter sandbox base passes locally and fails the repo's `lint:ci`. The aligned base is the reusable gate fixture.
2. **Anchor patches on signatures and test-backed symbols, never on prose comments.** Re-anchored the LS-05 breadcrumb on `export function emphasisToSize` (a passing test imports it). Documentation patches are best-effort (warn, not fatal).
3. **Compiler tests live in `tests/unit/` + `tests/integration/`**, not co-located. `narrative-author` tests live in `test/`. A co-located `*.test.ts` may silently never run.
4. **Reality wins, repeatedly.** The biggest Rev B assumptions that fell — cc needing an intent edit, a `04.5` stage — were resolved by reading live bytes first. Re-grep before binding. *(Rev E exhibit: the §J.2 directory discrepancy was caught the same way — a `grep -n 'directory:'` then an `ls`, before any installer; it would have silently mis-targeted the CLI otherwise.)*
5. **Authored frontmatter into a compiler-gated, cc-unvalidated tree is unverifiable in-sandbox — so provenance ships as a YAML COMMENT block, not typed fields.** `content/episodes/` is gated only by the compiler (§J.2), which *produces* `meta.sourceHash`/`generatedAt` itself; authored provenance *fields* could collide or trip a strict parse and cannot be checked without the compiler. A delimited comment block (`generatedFrom`/`briefSourceHash`/`suggesterVersion`) is greppable, machine-readable, and **schema-invisible** — it passes whether or not the cc correction (§K.1) later makes episodes strict-validated. Confirmed: 923 compiled clean with provenance in comments. Promotion to typed fields is a recon-gated cut (§K.2).

---

## F. Architecture as-built (the parts that held from Rev B)

Unchanged and confirmed in force: the LLM-labels / compiler-lowers split (D-1); suggestion-only, frozen-source seam (D-2/D-7); `@sa/intent` as the single shared contract; the determinism HARD invariant (`compile-002`/`determinism`/`compile-920` goldens green through all cuts); the three-tier validation philosophy (cc structural / compiler semantic / editor advisory). **Rev E refinement to tier-1:** cc *does* now validate one Phase-LS surface — the **upstream brief** (`briefs` collection) — but **not** the derived episode (the §J.2 gap leaves `content/episodes/` compiler-gated only). So the as-built tiers read: **cc validates the brief envelope; the compiler validates the derived episode; the editor advises.** Closing §K.1 would extend tier-1 to the episode too.

**Package layout (as-built):**
- `@sa/intent` — frozen vocabulary + parse/validate/serialize. Imported by the compiler and by `@sa/narrative-author`.
- `@sa/llm` — shared provider port (`LlmClient`, three adapters incl. `FakeLlmClient`).
- `@sa/narrative-author` — authoring-side: `staging-defaults.ts` (cinematographer-v0) + `suggest.ts` (labeling) + **`brief-to-episode.ts` (the loop core)** + **`write-episode.ts` (the `--force` gate)**. Depends on `@sa/intent` + `@sa/llm`. **Forbidden in the compiler / `episode-ir` / any render path** by the purity lint.
- `@sa/episode-compiler` — reads/validates/lints `intent:`; the `emphasis→size` seam in `04-resolve`. **Pure.**

---

## G. Coordination (HUD / FX / MS)

- **Phase HUD** is paused. The Rev B §18.3 cc shared-file discipline for the *intent block* is moot (§A.1). **New shared surface (LS-08):** the `briefs` collection in `content-collections.ts` is now a Phase-LS-owned, additive collection; HUD's future daily-post-from-briefs generation (§J.6) is a *separate HUD cut against the same collection* — the `BRIEF_SECTIONS` named constant is the extension point (HUD adds `"hook"`/etc. by growing the constant, not editing logic). HUD remains the cheapest first customer of the engine (LS-10 easy-mode lane).
- **Phase FX** owns `E270–E274` + `phase-fx-*` markers in `04-resolve.ts`. LS-04 patched around them; no collision. If FX/HUD also extend the boundary group, rebase on that one block.
- **Phase MS** never collided — LS lives in `02-validate`/`04-resolve`/two packages/an additive cc collection.
- **Repo hygiene:** the `.sa-wvr5-manifest` deletion should be committed, not restored. The abandoned `expected-ir/002-loops-forever.json.bak` (002 is pinned by a vitest *snapshot*, not an expected-IR JSON) should be `git rm`'d — it rides the LS-07 labeled commit (still queued, §H/§K.3).

---

## H. Acceptance criteria status

- **Determinism round-trip** (`parse∘serialize === id`, stable key order): green (LS-02).
- **`compile 002-loops-forever` byte-identical**: green through LS-08.
- **Beat-prefix agreement lint (`L015`) green across `content/`:** enforced (LS-03); `make verify-full` green.
- **The proof-of-seam** (`emphasis → size`): live, unit + integration tested (LS-04). 923 exercises it: `explain-01` carries `emphasis: high` → `size: md`.
- **The suggester labels:** `## Story` → validated `LabelledBeat[]`, `FakeLlmClient`-gated.
- **The narration→render canary (920):** green, 0 warnings, compile pinned by `compile-920` (LS-07).
- **✅ NEW — The product loop (923, the Rev E acceptance):** the 923 brief validates under the `briefs` collection (`content:gen` → 15 collections / 123 documents); `briefToEpisode` derives the episode; **the emitted episode compiles clean — `Compiled successfully — no diagnostics`, 4 moments, 8,800ms, all seven invariants true, 0 warnings.** Hash-consistency holds end to end: `briefToEpisode`'s output === the committed file === the freeze round-trip golden === the compiler's `meta.sourceHash` = `sha256:d9e16176…`. **Species resolve for real** against the live `charactersDir` (`profrod: human`, `quackster: duck-mage`) — unlike 920's compile-only `unknown`, confirming the loop runs against the real registry. The cast-(a) exit (Quackster at `cta-01`) is visible in the IR's `characterLifelines`/`stageTimeline`.
- **Pending:** the 923 **render/midpoint stills** (mechanical — the IR is valid and complete; the same `make episode-midpoints` acceptance bar as 920); the **920 stills review**; the LS-07 labeled commit; the eval number vs the human gold set (LS-10).

---

## I. Enhancement ledger (named, evidence-gated)

Both 920 and 923 are now stills exhibits for the v0 cinematographer's *legal-but-not-yet-good* staging. Per the step-4 discipline these stay **named future enhancements with the stills as their evidence, not reactive tuning**:

- **I.1 — Scene-variety heuristic.** The v0 cinematographer has no scene opinion (every preset emits `inherit`; first-moment resolves to the pillar default). 923's IR confirms it: four of four beats ride `diamond-wave-lattice` until `cta`'s `void`. Fix: give `stagingDefault` a scene opinion. **Sequencing: after WP-04's per-variant art pass.** Evidence: 920 + 923 stills.
- **I.2 — Run-aware staging (the continuity supervisor).** The v0 lookup stages each beat independently (`runIndex` accepted-and-ignored). 923 shows Profrod move `right/sm → center/md → mid-center/md → center/lg` across consecutive beats — legal, no continuity. Fix: the `runIndex`-reserved run-aware pass (consecutive same-speaker beats hold position; cast members move ≤1 slot/beat). Evidence: 920 + 923 stills.
- **I.3 — Hold-pad-boundary coverage.** Both 920 and 923 are all-speech (`holdMoments: 0`), so the speech-vs-hold retime boundary has **never been exercised on suggester-emitted source**. Per fixture doctrine it gets its own fixture (likely `922` with a hold-closer), not a 920/923 edit.

---

## J. LS-08 — **AS-BUILT (shipped + applied green)** [was: design, pending sign-off]

LS-08 was the first LS cut to touch the shared `content-collections.ts`. This section was the diff-shape review; it is retained as the as-built record. Both parts are applied; the loop is proven through compile.

### J.1 — cc recon (the basis, confirmed correct)
The pattern held exactly as recon'd: `defineCollection({ name, directory, include, schema, transform })` registered in one `defineConfig({ content: [...] })`; `markdownSchema(shape) = z.object({…shape, content}).strict()`; the shared `parseSections(body)` (splits on `## Heading`, lowercases the key — `## Story` → `"story"`); `CharacterIdEnum = z.enum(CHARACTER_IDS)` already imported; `BaseProtocolFields` the frontmatter template (920/923 are working instances). The `characters` transform proved cc passes `_meta` (directory/filePath) to transforms — used for the slug↔filename check.

### J.2 — The directory discrepancy — **RESOLVED, FINAL (Rev E)**
**The `ls` landed and labels it.** `ls content/protocols` = `{001-memory-architecture.md, 999-phase0-test.md}` (two files). `ls content/episodes` = the whole live tree (`002`, `900`–`915`, `920`, **`923`**), with `001-memory-architecture.md` **DUPLICATED in both** dirs. cc's `protocols` collection declares `directory: "content/protocols"` (line ~1208); **no collection points at `content/episodes`**.

This is **branch 3 — the MIGRATION GAP, not a deliberate split.** The `protocols → episodes` rename left the cc `directory:` line and the old `content/protocols/` dir behind, stranding a duplicate `001` and a phase-0 test file. So the cc `protocols` collection validates a **two-file vestige**, while the live episode tree the compiler renders (920, 923, every fixture) is **cc-UNVALIDATED** — compiler-gated only.

**Consequences (already executed across LS-08, true in every branch):** (1) the CLI emits to **`content/episodes/`** — the consumer the compiler reads, not the cc registry; (2) LS-08 stayed **purely additive** (briefs only — it never touched `protocols`); (3) the cc directory correction is a **separate, tracked cut** (§K.1), never riding a feature cut, since it edits an existing collection and moves files. **NON-BLOCKING** for LS-08 (done) and for rendering 923 (compiler-gated, and it compiled clean).

### J.3 — The additive diff (as-built)
Purely additive: one new `briefs` collection definition + one entry in the `content` array; **every existing collection byte-untouched** (the installer's reverse is byte-identical, proving it). Final shape includes the two architect amendments: `description`/`tags` optional envelope extras; the **slug↔filename check in the transform** via `_meta.filePath` (`basename(filePath, ".md") === \`${id}-${slug}\``, fail-loud at gen time). `format: z.literal("brief")` discriminant; `cast` reuses `CharacterIdEnum`; the known-section gate is the named constant `BRIEF_SECTIONS = ["story"]` (HUD grows it). id regex mirrors the cc idiom exactly (`/^\d{3,}/`, no `$`). The brief is **pure markdown** — frontmatter + `## Story`, no moments block (that is the derived artifact).

### J.4 — The brief→episode core (as-built; the polished CLI is LS-11)
`briefToEpisode({ briefMarkdown, briefRepoPath, labels, now, suggesterVersion? }) → episodeMd` is **pure** (deterministic given inputs), so the goldens pin it byte-for-byte. It parses the brief frontmatter, derives `characters` as the **first-appearance cast union** of the labels, copies the brief's `## Story` verbatim, and appends `emitMoments(stageBeats(labels))`, under a 920-mirrored frontmatter head. `writeEpisodeFile({ episodeMarkdown, outPath, force? })` refuses to clobber a committed episode without `--force` (the git diff is the freeze gate) and **never opens the brief** (never-mutate-brief holds by construction). Character ids stay plain `string` here — registry-constrained at the compile/freeze gate, not in authoring.

**Provenance is a YAML COMMENT block, deliberately** (lesson §E.5): a delimited `# >>> phase-ls provenance … generatedFrom / briefSourceHash / suggesterVersion … # <<<` block at the top of the frontmatter — greppable, machine-readable, schema-invisible, compile-safe. The compiler *produces* `meta.sourceHash`/`generatedAt` itself; the brief hash is recorded distinctly as `briefSourceHash`. Promotion to typed fields is **gated** (§K.2). 923 compiled clean with provenance in comments — the decision is validated in production.

**Roadmap clarification:** LS-08 ships the generation **core** + the 923 fixture + goldens. The polished interactive CLI (real-llm wiring, `--force`/`--out` ergonomics) and the editor Tab-accept vehicle are **LS-11**.

### J.5 — Fixture pair + goldens (fixture-doctrine-complete; shipped)
- **`923-fixture-brief-to-episode`**: `content/briefs/923-…md` (a clean writer's-eye brief — frontmatter + `## Story`, agent-frameworks/shipping theme) → the emitted `content/episodes/923-…md` (FakeLlmClient-derived with canned 923 labels, human-frozen by commit). Its narration is **deliberately different from 920's** (cast `profrod`+`quackster`; beats `hook`/`aside`/`explain`/`cta`; `explain` carries `emphasis: high`) — it tests collection plumbing + the loop, not re-tests labeling.
- **Goldens (45 narrative-author tests, incl. 10 new; tsc-clean strict; eslint-clean):** brief→episode determinism; characters = cast union; provenance comment-block presence; beat-first ids; never-mutate-brief; the `writeEpisodeFile` `--force` refusal/overwrite/mkdir cases; **and the emit-level FREEZE ROUND-TRIP** — regenerating from the real brief + canned labels reproduces the committed episode byte-for-byte (the analog of `compile-920`, run against the real `content/` tree).
- **Acceptance:** brief validates → core derives → episode **compiles clean** (✅ done, §H) → render/midpoint stills (pending, mechanical).

### J.6 — Explicitly out of scope (restated)
HUD's daily-post generation from briefs (a HUD cut against the same collection, later); back-filling briefs for 001/002 (grandfathered, self-documenting by absent provenance); the stale-derivation WARN lint (§K, post-correction); the polished CLI/editor (LS-11). LS-08 shipped the episode loop only.

---

## K. Tracked follow-up cuts (post-LS-08) **[Rev E — new]**

The product loop is done; these are the named, non-blocking items it surfaced. None ride a feature cut.

### K.1 — cc-directory-correction (the §J.2 migration-gap fix)
The gap is now fully labelled, so the cut has a concrete shape:
1. **Repoint** the `protocols` collection's `directory` from `content/protocols` → `content/episodes` (likely renaming the collection `episodes`), **or** register a new `episodes` collection — whichever the architect prefers for the web-facing surface.
2. **Resolve the duplicated `001`** — delete `content/protocols/001-memory-architecture.md`, keep `content/episodes/001-…`.
3. **Decide `999-phase0-test.md`** — relocate to `content/episodes/` or `git rm` if a stale phase-0 artifact.
4. **Schema consideration (load-bearing):** once episodes are cc-validated, *every* episode (`002`, `900`–`915`, `920`, `923`) must pass the moment-protocol `markdownSchema` (strict). **923's provenance is a YAML comment block → already schema-invisible, so it passes regardless** — this is precisely why the comment-block decision (§J.4/§E.5) is doubly correct. The cut must confirm the *other* episodes' frontmatter conforms (or widen the schema deliberately).
- **Owner/size:** a riverar one-liner for the repoint + dedup, or a named micro-cut if the schema needs widening. **Never rides a feature cut** (it edits an existing collection and moves files). Non-blocking for everything shipped.

### K.2 — Provenance-fields promotion
Promote the `generatedFrom`/`briefSourceHash`/`suggesterVersion` comment block to typed frontmatter fields **only after** reconning (a) the compiler's episode frontmatter schema admits them without collision (it owns `meta.sourceHash`/`generatedAt`), and (b) — if K.1 lands — the cc episodes schema admits them. Until both are confirmed, provenance stays a comment block (compile-safe, greppable). A `stale-derivation WARN lint` (compare an episode's `briefSourceHash` against the current brief's hash) becomes cheap once the field is typed — file it then.

### K.3 — Carried queue (unchanged)
- **The LS-07 labeled commit** (operator): stage `compile-920.test.ts` + its `.snap` + the `920` fixture + the already-staged `content/episodes/920-…`; `git rm` the abandoned `expected-ir/002-loops-forever.json.bak`; pre-commit `.snap` eyeball (mock `generatedAt`, pre-pad durations).
- **The 920 stills review** — the LS-07 acceptance pixel (parallel to 923's).
- **LS-09** (`922` register-enum + hold-pad §I.3 coverage); **LS-10** (eval harness + HUD easy-mode, needs the human gold set); **LS-11** (polished CLI + editor Tab-accept).
- **HUD daily-post generation** from briefs (separate HUD cut, same collection, §J.6).
- **`phase-infra-cache-layout-1`** and the §I enhancement items (gated on 920/923 stills).

---

*End of Phase LS Master Implementation Guide Rev E. The single most important line is unchanged from Rev A: the LLM labels, the compiler lowers, and the moment a human accepts a label it becomes frozen source the model never touches again. Rev D proved the line holds across the whole pipeline; **Rev E proves it holds across the whole product** — a writer commits a clean, schema-validated brief, the suggester derives a frozen episode, and it compiles with zero diagnostics, the cast model ruled (a) vindicated a second time (a silent observer who enters and then exits), and every hash from the brief's bytes to the compiler's `meta.sourceHash` is consistent end to end. What remains is the render pixel (mechanical), the eval number (LS-10), the editor vehicle (LS-11), and one hygiene cut the migration gap surfaced (§K.1). The pipeline is proven; the loop is proven; the product is real.*
