# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev B)

**Status:** 🟡 DRAFT FOR REVIEW — file-set not yet drafted. **LS-00 still gates everything and ships first**, but Rev B upgrades it from a blank-whiteboard exercise to a census of vocabulary that *already exists in the live tree* (§8). Several Rev A VERIFY items are now **RESOLVED with live bytes** (§11); the remaining ones are narrowed.

**Rev B changes (recon-driven — this revision was produced in coordination with the Phase HUD session, which read the live `content-collections.ts` v3.2 in full plus real moment-format protocols and fixtures):**
1. **The recon basis is upgraded.** Rev A was "NOT grounded in a direct read of the live authoring grammar." Rev B *is* grounded in: the full `content-collections.ts` v3.2 bytes; production moment-format protocols `001-memory-architecture` and `002-loops-forever`; fixtures 900/901/902/903/904; the live compiler stage-file census (via a repo-wide `.bak` listing). Claims sourced from these are marked **[LIVE]**. Claims still unread are marked VERIFY as before.
2. **Decision B is substantially re-scoped (§6).** The live authoring surface is **YAML moments inside a ` ```yaml moments ` fenced block** in a protocol `.md`, zod-validated **twice** (cc transform at build time; the compiler re-reads raw moments independently in `02-validate` **[LIVE]** — the codeBlock authoring comment says so explicitly). It is *not* ink-like dialogue lines. Rev A's `# key: value` trailing-tag proposal does not fit the live grammar; §6 replaces it with a YAML-native `intent:` block + a new `## Story` narration section as the LLMaLS *input*, on a strangler-fig path (O2 → O1).
3. **The Tier-1 `beat` vocabulary partially exists in production** as the moment-ID prefix convention (`hook-*`, `intro-*`, `explain-*`, `aside-*`, `realise-*`, `cta-*`, plus `teach-*`/`try-*`/`quip-*`/`observe-*` in fixture 902) — and the codebase *already treats prefixes as semantic beat classes*: `backgroundPlan` globs on `"explain-*"` **[LIVE]**. LS-00 starts from this census, not a guess.
4. **`register` is confirmed live** (`AudioSpeechSchema.register: NonEmptyString` **[LIVE]**) with a de-facto in-the-wild enum (`confused`, `explainer`, `deadpan`, `realising`, `reveal`, `urgent`, `warm-cta`, `intro`, `closing`, `default`). The `emotion`-vs-`register` reconciliation (Rev A risk) is now mandatory and data-driven (§3.1, §13). `mood: MusicMoodEnum` is a live protocol-level Tier-2 tone precedent **[LIVE]**.
5. **`SCHEMA_VERSION` expectation corrected: 8, not 7.** Per the Phase MS thread, MS-08 (audio flip) shipped at `SCHEMA_VERSION=8`, and the pending MS-09/OV cut is 8→9. Still re-VERIFY at cut time; Phase LS bumps nothing either way.
6. **Fractional-stage precedent confirmed:** `05.4-narrate-code.ts` exists **[LIVE]** — the Rev A `04.5-apply-legacy-lowerings` isolation fits the house style exactly. New collision watch: `05-materialize.ts` / `05-emit.ts` churn is visible in the tree (`.sa-ms09a.bak` twins) — **MS-09 (compiler purity) is mid-flight in the same package**; coordinate (§13).
7. **New §18 — Phase HUD as the first customer and a live coordination point.** Hud's format schemas are already a frozen Tier-1/2 vocabulary, its templates are already a cinematographer, and its shipped daily posts are a free (input → frozen structure) gold set. The plug-in seam is pinned by joint doctrine: **LLM → frozen source (frontmatter / moments YAML), never LLM → IR.** One shared file (`content-collections.ts`) requires cross-phase tarball discipline.
8. **Validation becomes explicitly three-tier (§7):** cc structural zod (build-gating, plugin-free) → compiler semantic E-codes (authoritative, lenient on extensions) → editor advisory (aggressive, instant squigglies). Rev A's two-tier split is preserved; cc's role is the addition the live bytes force.
9. Environment facts pinned from the HUD thread: zod **4.x**, Node **≥22**, npm workspaces, branch `feat/54-arxiv`, operator riverar; `lint:ci` = `ESLINT_STRICT=1 … --max-warnings=0` with sonarjs `cognitive-complexity: 15` and `no-duplicate-string: 3` confirmed thresholds. Fixture conventions confirmed: `fixture-` filename prefix filters from production; 900-range IDs (900–904 taken; **LS fixtures start at 905**).

**Supersedes:** Rev A (carry forward everything not amended here — Rev A's architecture decisions D-1…D-7, the §7 determinism invariant, the 04.5 isolation, the firewalled LS-00 LLM probe, and Decision D's balanced precision+recall bar all stand verbatim).

**Pairs with / coordinates against:** Phase MS (MS-09 mid-flight — `05-materialize`/`05-emit` churn **[LIVE]**); RT; T6; E6; **and now Phase HUD (Rev E)** — see §18.

**Governing doctrine:** unchanged from Rev A (Deliverable & Collaboration Standard; SOW Rev 21 §I + §V; reality wins — re-grep before trusting).

---

## 0. Executive summary

Unchanged in substance from Rev A; restated in one paragraph for the resumer, with the Rev B surface correction folded in:

The author should write **only the story**; a deterministic pipeline should infer the staging. Phase LS builds the first half: an LLM that **labels** beats with intent (Tier-1/2, closed vocabulary), at authoring time, suggestion-only, Tab-to-accept, **frozen into ordinary source text** — never running inside `compile()`. The deterministic **lowering** of those labels to staging (the cinematographer) is downstream and out of scope, except one deliberately-deletable proof-of-seam (`emphasis → size` in a new `04.5-apply-legacy-lowerings` stage). **Rev B correction to the mental model:** the frozen source the labels land in is not an ink-like dialogue script — the live source of truth is the **YAML moments block**, and the north-star raw-narration surface (`## Story`) is a *new* section the LLMaLS reads as input, with the moments-YAML-plus-intent as its frozen *output* (§6). The determinism invariant is untouched by this correction: same frozen `.md` → byte-identical IR, forever.

### 0.1 Three load-bearing facts a resumer must internalize (Rev A, amended)

1. **The LLM is NEVER in `compile()`** — and **never emits IR or render inputs directly** (Rev B sharpening, forced by the hud discussion in §18: "feed the materializer from the LLM" is the tempting shortcut that skips the frozen-source seam, kills the auditable diff and byte-identical re-render, and violates D-2/D-7. The LLM's output is always *source a human accepted*: tagged narration, a moments block, or — for hud — a frontmatter block).
2. **The vocabulary is a frozen, closed set the LLM classifies into** — and Rev B shows a third of it already exists in production (beat-prefixes, `register`, `mood`). LS-00 measures and ratifies; it does not invent from zero.
3. **Phase LS does not change the IR.** No `SCHEMA_VERSION` bump (**expect 8** [Rev B], pending OV's 8→9; re-VERIFY: `grep SCHEMA_VERSION packages/episode-ir/src/constants.ts`).

---

## 1. The unifying model — unchanged from Rev A

The pipeline diagram, the materializer-mirror quarantine argument, the sequential-as-data fact, and the single-coupling-via-`@sa/intent` analysis all stand verbatim. One addition: the diagram's leftmost box ("raw story.md") is the **new `## Story` section** of a protocol (§6), and a *second* leftmost lane now exists — hud daily posts, whose "raw story" is the post body and whose frozen structure is the `video:` frontmatter (§18).

---

## 2. Architecture decisions

**D-1 … D-7: unchanged and in force** (LLM labels / compiler lowers; suggestion-only Tab-accept frozen; three tiers; plugin-delegated extension slot; constrained classification; thin parser, no narrative VM; determinism above all).

**Open decisions:** A (vocabulary owner — choose A1), **B (re-scoped, §6 — now largely resolvable from the live grammar)**, C (delivery vehicle — C2 then C1), D (balanced precision+recall floors anchored to inter-annotator agreement — Rev A's reasoning stands verbatim), E (intent-into-IR — deferred), F (weave/gather — F1), G (provider — port makes it late and cheap; benchmark two in LS-10).

---

## 3. The intent vocabulary — Rev A structure, Rev B ground truth

Tiers, the membership test ("must the shared contract name a backend?"), Tier-3 never-authored, and the `extensions` escape hatch + 10–15% budget alarm all stand. What Rev B adds is **where the live tree already has vocabulary**, so LS-00 ratifies rather than invents:

### 3.1 Tier-1 candidates with live precedent **[LIVE]**

| Candidate tag | Live precedent | LS-00 action |
|---|---|---|
| `beat` | Moment-ID prefixes in production: `hook`, `intro`, `explain`, `aside`, `realise`, `cta` (001/002) + `teach`, `try`, `quip`, `observe` (fixture 902). `backgroundPlan` already globs `"explain-*"` — the prefix is *load-bearing semantics today*. | Census every protocol's prefixes; ratify the union as the starting `beat` enum. Decide whether `beat` *replaces* the prefix convention or formalizes it (recommend: formalize — the ID keeps the prefix, the tag makes it typed; a lint asserts they agree). |
| `emotion` | `audio.register: NonEmptyString` on every speech moment, with a de-facto enum in the wild (`confused`, `explainer`, `deadpan`, `realising`, `reveal`, `urgent`, `warm-cta`, `intro`, `closing`, `default`). | **Mandatory reconciliation before LS-01 freezes anything** (Rev A's risk, now with data). Recommendation: do NOT introduce a parallel `emotion` tag — *promote `register` itself* to a Tier-1 enum in `@sa/intent` (it is currently free-form `NonEmptyString`, i.e. an unfrozen vocabulary already in production). One axis, one name, now typed. The voice pipeline keys registers to Rime auditions, so the enum must be a superset of every register in `content/` + `voice.yaml` — census in LS-00. |
| `role` | `CHARACTER_ROLE_VALUES` (`agent-protagonist`, `teacher`, `foil`, `narrator`, `guest`) on character bibles **[LIVE]** — role is a property of the *character registry*, not authored per beat. | LS-00 decides whether per-beat `role` is needed at all, or derivable from speaker + registry (likely derivable → drop from the authored vocabulary; smaller is better). |
| `aside` | The `aside-*` prefix + `bubbleStyle: whisper` co-occur in production. | Candidate ratified by census. |

### 3.2 Tier-2 candidates with live precedent **[LIVE]**

`mood: MusicMoodEnum` (`calm-explainer`, `curious-exploring`, `playful`, `contemplative`, `triumphant`, `urgent`) already exists at protocol level — a live, typed, cross-medium tone vocabulary (lowered by music today; loweralbe by palette/VO-delivery tomorrow). `coverBackground`/`background` variants + `PaletteEnum` are Tier-2-adjacent. Rev A's `shape`/`glitch`/`compare` remain candidates with no live precedent — LS-00 tests whether the content wants them.

### 3.3 Tier-3 leakage — the "before" picture, now pinned **[LIVE]**

The live `MomentSchema` authors exactly the staging Phase LS exists to eventually infer: `characters[].position/size/flip/variant/action/panelSlot/videoShape`, `visual.camera/scene`, `effects.splitScreen`. This is not a defect to fix now (§15 defers the IR migration) — it is the measured baseline LS-00's idiom map lowers *to*, and the existence proof that Tier-3 is currently hand-paid on every beat. The 002 protocol hand-authors ~20 moments × ~6 staging decisions each; that is the labeling-burden number the cinematographer eventually deletes.

### 3.4 Extensions — surface adapted to YAML (semantics unchanged)

In the YAML-native surface (§6), the escape hatch is an `extensions:` array on the moment (`[{ backend: remotion, payload: {...} }]`) rather than a `#!` sigil line. The D-4 semantics are identical: structural validation unconditional and plugin-free; payload validation plugin-delegated (editor-aggressive, compiler-lenient); core never imports backend types; the deliberate ugliness survives as verbosity (a clean Tier-2 key is one line; an extension is a nested block). The 10–15% budget alarm stands. Note for the implementer: cc schemas are `.strict()` throughout **[LIVE]** — the extension payload must be an explicitly-permissive `z.record(...)` island inside an otherwise-strict schema, mirroring how `notes:` is already free-form.

---

## 4. The new abstractions — unchanged from Rev A

`@sa/intent` (TagDef/registry/parse/validate), `SuggestionProvider` port, `suggestTags`, `freezeAcceptedTags` — all signatures stand. Two Rev B notes: (a) house precedent for a shared constants/contract package imported by both cc and the compiler already exists — `@sa/episode-ir/constants` exports `CHARACTER_IDS`, `FURNITURE_KINDS`, etc. and `content-collections.ts` imports them **[LIVE]**; `@sa/intent` follows that exact pattern (cc will import the intent enums for its zod schemas, the compiler imports them for `02-validate`). (b) `serializeTags` becomes a YAML-emit concern under §6 — deterministic key order and formatting are still the requirement; reuse the repo's existing `yaml` dependency **[LIVE — cc imports `parse` from `yaml`]**, do not add a second YAML library.

---

## 5. Package layout & dependency direction — unchanged from Rev A

One amendment forced by the live bytes: **`content-collections.ts` joins the modified-files set** (Rev A had it "unchanged unless Decision B requires"). Decision B *does* require it under every option in §6 — the `intent:` block (and later the `## Story` section's pass-through) is schema-validated at cc build time like every other authoring field. The cc edit is small (one optional field referencing `@sa/intent` enums) but it makes cc a **shared file with Phase HUD** (§18.3) and keeps the repo-root-sentinel double-duty in mind: cc is also the installer sentinel — anchor with full-line `count==1` discipline.

---

## 6. The DSL surface syntax — Decision B, re-scoped by the live grammar **[Rev B — the largest change]**

**What Rev A assumed:** dialogue-script lines with trailing `# key: value` tags, parsed by a thin extension to `01-parse`.

**What the live tree actually does [LIVE]:** a protocol `.md` carries frontmatter (discriminated `format: legacy | moments`), prose body sections parsed by `parseSections` (`## LinkedIn`, `## Voiceover`), and — for moment-format — a single ` ```yaml moments ` fenced block extracted by `extractMomentsBlock`, YAML-parsed, and zod-validated against `MomentSchema` **in the cc transform** (schema errors fail the build). The compiler *additionally* re-reads raw moments independently in `02-validate` (stated in the codeBlock authoring comment). Moments accept either a top-level array or `{ moments: [...] }`. There is no dialogue-line grammar to hang trailing tags on; there is a YAML object per beat with a free-form `notes:` field as the only unstructured slot.

**Re-scoped proposal (strangler-fig, two stages):**

- **O2 — near-term frozen form (Phase LS ships this): intent as a typed optional `intent:` block on the moment.**

  ```yaml
  - id: explain-03
    intent:                      # ← NEW, optional, typed by @sa/intent — the frozen labels
      beat: explain              # must agree with the id prefix (lint)
      emphasis: high
    audio:
      kind: speech
      speaker: profrod
      register: explainer        # register IS the emotion axis (§3.1) — promoted to a typed enum
      text: "One — no termination condition. …"
    # characters/visual/camera still authored today (the Tier-3 baseline, §3.3);
    # the cinematographer SOW deletes them field-by-field as lowerings learn to infer them.
  ```

  This fits the live grammar with **zero parser invention**: cc gains one optional strict sub-schema; the compiler's `02-validate` gains the `E-LS-*` checks; `04.5` reads `intent.emphasis` for the proof-of-seam. The "tag-above vs tag-trailing association" ambiguity from Rev A evaporates — YAML scoping answers it structurally.

- **O1 — north star input surface: a `## Story` body section.** Plain narration/dialogue prose (the operator's stated goal: *"move away from authoring moments directly towards just composing markdown narrations"*). The LLMaLS **reads** `## Story` and **proposes** the moments-YAML-with-intent block (O2 form) as a suggestion the author Tab-accepts; the accepted block is the frozen source. `parseSections` already supports named body sections **[LIVE]** — `## Story` needs no parser work to *exist*; the work is entirely in the suggestion engine (LS-07) and the vehicle (LS-11). **O1 generates O2; O2 is what compiles.** The fixture-902 pair is the living proof this is the right shape: Rev A's §6 example dialogue (Rod/ProfRod/Mator on attention) exists in the tree *as hand-staged moments in fixture 902* — i.e., the raw-narration "before" and the staged "after" of the same content, a ready-made LS-00 exhibit.

- **What dies from Rev A's §6:** the `# key: value` trailing-tag syntax and the `#!backend` sigil line (replaced by the `intent:` block and the `extensions:` array). The thin-parser cut (LS-02/03) re-targets from "parse tag lines" to "parse/validate/serialize the `intent:` + `extensions:` YAML sub-trees, deterministically" — smaller than Rev A budgeted, because YAML parsing already exists.
- **What survives unchanged:** weave/gather stays F1 (surface later, runtime gated); no narrative VM; Tier-3 words as authored *intent* keys are `E-LS-03` (note carefully: Tier-3 words remain temporarily legal in their *existing* staging positions per §3.3 — the ban is on smuggling them into `intent:`).

**Residual VERIFY for Decision B:** read `01-parse`/`02-validate` source to confirm where the compiler's independent moments re-read lives and what `ValidatedMoment` is named/shaped — the §11 table still gates LS-03 on it.

---

## 7. The determinism HARD invariant — Rev A verbatim, plus the three-tier validation split

Everything in Rev A §7 stands (frozen-source seam; no silent-write; engine pure given a provider; `E-LS-04` as a lowering-time concern; the deletable `04.5` stage; no statistical gate on `compile()`). Rev B's amendment is forced by cc's live role:

**Three tiers of validation, each with a distinct job [Rev B]:**
1. **cc transform (build-gating, deterministic, plugin-free):** structural zod on `intent:`/`extensions:` shape — exactly as cc already gates every other authoring field. Must never consult plugins (build success stays a pure function of source + the frozen `@sa/intent` enums).
2. **Compiler `02-validate` (authoritative, lenient on extensions):** the `E-LS-*` semantic checks; unknown-backend extensions pass through opaque (Rev A's leniency argument verbatim).
3. **Editor (advisory, aggressive):** LS-11 loads every available `BackendExtensionPlugin` schema for instant payload squigglies; never gates the build.

The split preserves the invariant: tiers 1–2 depend only on frozen source + frozen vocabulary; tier 3 is authoring-time guidance.

---

## 8. LS-00 — the empirical test, upgraded from invention to census **[Rev B]**

Rev A's protocol, the two go/no-go signals (idiom coverage ~12–15/80%; inter-annotator agreement as the Decision-D ceiling), and the **firewalled** LLM probe (human-only gold set; probe scored against it, never merged) all stand verbatim. Rev B adjusts the inputs to reality:

- **Corpus reality:** moment-format production protocols number only a handful today (001, 002 confirmed; fixtures excluded — they are mechanism tests, not narrative). The 10-script set therefore draws from: all production moment protocols + a sample of **legacy slide-format** protocols (the `format: legacy` branch — same narrative content, older staging vocabulary) + the §18 hud corpus for the easy-mode lane. Include the code-heavy 904 *content* and a `video-human` script per Rev A.
- **Start from the census, not the whiteboard:** step 0 (new) — grep every moment ID prefix, every `register` value, every `mood`, every `bubbleStyle` across `content/`; the candidate Tier-1/2 vocabulary is the ratified union of what production already says, plus Rev A's untested candidates (`shape`, `compare`, `glitch`, `tone`) carried as hypotheses.
- **The fixture-902 exhibit:** the attention dialogue exists both as raw narration (Rev A §6's example) and as hand-staged moments (fixture 902) — use it as the worked before/after that anchors the idiom map.
- **The hud lane (§18):** score the same probe on 10 hud posts (body → frontmatter). Expect near-ceiling performance — if the LLM *can't* do hud's coarse classification, the per-beat episode task is certainly out of reach; a cheap early kill-signal.

Deliverable unchanged: memo + frozen candidate vocabulary + idiom map + coverage ratio + inter-annotator number + human-only gold set; the LLM probe reported separately.

---

## 9. File manifest — Rev A, with three amendments

- `@sa/intent` and `@sa/narrative-author` manifests unchanged.
- **Modified — `@sa/episode-compiler`:** as Rev A (01-parse*, 02-validate*, **new `04.5-apply-legacy-lowerings`**, errors.ts, package.json, tsconfig) — `04-resolve` untouched.
- **Modified — `content-collections.ts` [Rev B]:** the optional `intent:`/`extensions:` sub-schemas on `MomentSchema`, importing enums from `@sa/intent` (precedent: the existing `@sa/episode-ir/constants` imports). Shared file with Phase HUD — §18.3 discipline applies.
- **Modified — root `eslint.config.mjs`:** boundary block + STRICT project registration (unchanged; thresholds confirmed: sonarjs `cognitive-complexity: 15`, `no-duplicate-string: 3`, `--max-warnings=0` [Rev B]).
- **New fixtures:** LS-owned, **IDs 905+ with the `fixture-` filename prefix** [Rev B — convention confirmed live]; never edit the MS `002` golden (`tests/fixtures/expected-ir/002-loops-forever.json` confirmed in-tree **[LIVE]**).

---

## 10. Tarball sequencing — Rev A ledger, re-targeted where §6 changed the surface

| # | Tarball | Rev B delta to contents | Green-when (delta only) |
|---|---|---|---|
| **LS-00** | memo + fixtures | + the prefix/register/mood census (§8); + the hud easy-mode lane | unchanged |
| **LS-01** | `phase-ls-01-intent-package` | registry seeded from the **census**, incl. the promoted `register` enum (§3.1) | unchanged |
| **LS-02** | `phase-ls-02-tag-parse-validate` | parse/serialize/validate the **YAML `intent:`/`extensions:` sub-trees** (not `# key:` lines); deterministic YAML emit via the repo's existing `yaml` dep | round-trip + E-LS-* as Rev A, on YAML fixtures |
| **LS-03** | `phase-ls-03-compiler-read-tags` | `02-validate` wires `validateTags`; **cc gains the optional `intent:` schema in the same cut** (tier-1 validation, §7); boundary lint | `compile 002` byte-identical; cc build green on untagged content (field optional) |
| **LS-04** | `phase-ls-04-proof-of-seam` | unchanged (the deletable `04.5`; `intent.emphasis → size` iff unset) | unchanged |
| **LS-05** | `phase-ls-05-extension-slot` | `extensions:` as a YAML array field; permissive-payload island inside strict schemas (§3.4) | unchanged semantics |
| **LS-06…LS-09** | author pkg / engine / adapter / freeze | unchanged; freeze emits the O2 moments-YAML block under the `## Story` flow (§6 O1→O2); `freezeAcceptedTags` renamed in spirit to "freeze accepted structure" — same purity contract | unchanged |
| **LS-10** | `phase-ls-10-eval-harness` | + score the suggester on the **hud corpus** lane (§18.2) alongside the episode gold set; budget alarm unchanged | unchanged |
| **LS-11** | `phase-ls-11-editor-vehicle` | unchanged (C2 CLI first); the editor's aggressive advisory check covers `extensions:` payloads | unchanged |

Gating unchanged: LS-00 → LS-01; LS-04 gates LS-06+; LS-08 gates LS-10. **New sequencing note:** LS-03/LS-04 land in `@sa/episode-compiler` while **MS-09 is mid-flight there** (`05-materialize`/`05-emit` `.sa-ms09a.bak` churn visible **[LIVE]**) — do not cut LS-03/04 while an MS tarball is applied-but-unverified; re-`git status` the stage files and the orchestrator's stage list immediately before cutting.

---

## 11. Reconciliation table — Rev B status

| Symbol / fact | Rev A status | **Rev B status** |
|---|---|---|
| `SCHEMA_VERSION` | VERIFY, expect 7 | VERIFY, **expect 8** (MS-08 shipped; OV 8→9 pending) — LS bumps nothing |
| Live authoring grammar | VERIFY (Decision B blind) | **RESOLVED [LIVE]:** YAML moments in fenced block; cc transform validates; compiler re-reads in 02-validate; `parseSections` for body sections; array-or-`{moments:[]}` accepted |
| `register`/`emotion` overlap | VERIFY | **RESOLVED [LIVE]:** `register: NonEmptyString` on speech/voiceOnly/code-narrated; de-facto enum census in §3.1; recommendation: promote `register`, don't add `emotion` |
| Beat vocabulary | invented in LS-00 | **PARTIALLY LIVE:** moment-ID prefixes + `backgroundPlan` globs; LS-00 ratifies the census |
| `size` field (proof-of-seam target) | VERIFY | **CONFIRMED authored [LIVE]** on `MomentCharacterRefSchema` (`sm\|md\|lg`, default `md`); where it lands in the IR after resolve: still VERIFY |
| Fractional compiler stages | (assumed ok) | **CONFIRMED [LIVE]:** `05.4-narrate-code.ts` exists; `04.5` fits the convention |
| `002` golden | assumed | **CONFIRMED [LIVE]:** `tests/fixtures/expected-ir/002-loops-forever.json` |
| Fixture conventions | unknown | **CONFIRMED [LIVE]:** `fixture-` prefix filters; 900-range IDs; LS uses 905+ |
| `ValidatedMoment` name/shape; `01-parse`/`02-validate` internals; `errors.ts` E-code registry; root flat eslint + STRICT project array | VERIFY | still VERIFY (read before LS-02/03) |
| Model SDK + egress | VERIFY | still VERIFY (Decision C/G) |

---

## 12. Verification gates — Rev A verbatim

Mechanics (sandbox, pass/fail) vs LLM quality (live, statistical, never a pipeline gate) — unchanged, including the MS lesson on loose-fake-vs-strict-real fixtures. Rev B addendum to the sandbox-faithfulness list: the fake cc schema used in tests must be **`.strict()`** like the real one — the live schemas reject unknown keys, and a permissive fake would hide exactly the class of fixture rot MS documented.

---

## 13. Risks & watch-items — Rev A list stands; Rev B adds/amends

- **MS-09 collision [NEW]:** the compiler package has visible mid-flight churn (`.sa-ms09a.bak` twins on `05-materialize`/`05-emit`/`index.ts`/`materialize.ts`). LS-03/04 touch `01-parse`/`02-validate`/new-`04.5` — different files, same package, same orchestrator stage list. Sequence against MS-09; never overlap unverified tarballs.
- **`register` promotion blast radius [AMENDED]:** promoting `register` from free-form to a typed enum (§3.1) touches the voice pipeline's audition keying (`voice.yaml` registers, `E305`-style narrator gating per fixture 904's notes). The LS-01 enum must be a strict superset of every live register; the cut adds a census-derived enum, never renames live values.
- **Beat-prefix/`intent.beat` drift [NEW]:** two places now say what a beat is (the ID prefix and the tag). The agreement lint (§3.1) ships with LS-03, or the convention rots on day one.
- **cc is a shared file with Phase HUD [NEW]:** §18.3.
- All Rev A items remain: vocabulary-premature-without-LS-00; silent-write back-door; extensions budget; model output discipline (strict-JSON/constrained decoding); sandbox non-persistence; network allowlist.
- Dropped: the tag-association-ambiguity risk (structurally resolved by YAML scoping, §6).

---

## 14. Acceptance criteria — Rev A table stands, two line-item edits

Criterion 4 re-reads: *deterministic YAML round-trip of the `intent:`/`extensions:` sub-trees* (`parse∘serialize === id`; stable key order). Criterion 6 unchanged in force and now concretely anchored: **`compile 002-loops-forever` byte-identical against the in-tree golden**. New criterion 14: **the beat-prefix agreement lint is green across `content/`** (every moment's `intent.beat`, where present, matches its ID prefix).

---

## 15. Out of scope — Rev A verbatim

Cinematographer; IR intent migration + SCHEMA bump (Decision E — note the bump queue is now 8→9 for OV; LS waits behind it regardless); per-backend lowerings; weave/gather runtime; any model in `compile()`; materializer/renderers; auto-tag-on-save. **Rev B addition:** the **de-leaking of live Tier-3 fields** (§3.3 — `position`/`size`/`camera`/… leaving the authored surface) is cinematographer-SOW territory; Phase LS *reads* them as the baseline and authors none of its own.

---

## 16. Open decisions — Rev A's A–G stand with these updates

- **Decision B** is ~80% resolved by the live grammar (§6): the recommendation is now concrete — **O2 `intent:` YAML block as the frozen form; `## Story` as the O1 input surface; strangler-fig O2→O1**. Residual operator choice: whether `intent.beat` formalizes-alongside or eventually replaces the ID-prefix convention.
- **Decision D** — Rev A's balanced precision+recall floors, anchored to and capped by inter-annotator agreement, **stand verbatim** (the over-suggestion/trust-collapse argument is unchanged and remains the explicit disagreement to flag).
- **New Decision H — `register` promotion (§3.1):** (H1, recommended) promote `register` to the typed Tier-1 affect axis in `@sa/intent`, no new `emotion` tag; (H2) keep `register` free-form and add a parallel `emotion` tag. *Consequence of H2:* two names for one axis, drift guaranteed. *Choose H1; census first.*
- **New Decision I — hud lane in LS-10** (§18.2): score the suggester on hud's (body → frontmatter) pairs as a standing easy-mode benchmark? *Recommendation: yes — free data, early kill-signal, and it keeps the LS engine honest about being format-agnostic.*

---

## 17. Handoff — Rev A's seven points stand; read them. Rev B prepends one:

0. **Re-read §6 first.** The single biggest Rev A→Rev B correction is the authoring surface: it is YAML moments, validated twice, with body sections for prose — not a dialogue-line grammar. Every LS-02/03 design choice flows from that. Then Rev A's points 1–7 as written (LS-00 first; §0.1 + §7 are the safety case; build to as-built conventions; VERIFY before binding; coordinate compiler edits — now explicitly against **MS-09** as well as T6/E6; resolve §16; reality wins).

---

## 18. Phase HUD — the first customer, the seam doctrine, and the live coordination **[NEW in Rev B]**

The Phase HUD track (SOW Rev E, same repo) consolidated `hud-sm-shorts` and, in doing so, established facts Phase LS should exploit rather than rediscover:

**18.1 Hud is LS-shaped already.** Its `DailyVideoSchema` discriminated union *is* a frozen, closed, single-owner Tier-1/2 vocabulary (`format` = piece-level Tier-1; `tagline`/`bullets`/`whyItMatters` = labeled beats; `background`/`matorVariant`/`bgm` = Tier-2); its templates *are* the deterministic cinematographer (pure functions from labels to staging, Tier-3 fully computed — hud authors never write sizes/positions/durations); and the labeling burden never existed because the schema is the labels. Hud is the existence proof that the LS architecture works when the vocabulary is right-sized — if LS-00's idiom-coverage number ever looks shaky for episodes, that proof matters.

**18.2 Hud is the cheapest first customer of the LS engine.** The task is classify-1-of-9-formats + extract bounded fields (the `.max()` constraints even bound generation); the gold set already exists and grows daily (every shipped post is a body-narration → frozen-frontmatter pair); the eval is LS-10's harness pointed at those pairs (Decision I). The future "Phase HUD-LS" (sketched in HUD Rev E) consumes `@sa/narrative-author`'s `SuggestionProvider` engine as-is — **hud builds no LLM machinery of its own**, and nothing in Phase LS should special-case hud beyond accepting that a "beat" can be a frontmatter field.

**18.3 Joint seam doctrine (signed into both SOWs — HUD Rev E §VII.14):** for hud as for episodes, the LLM's output is **frozen, human-accepted source** — the `video:` frontmatter block (or, post-HUD-M, moment-macro props), never IR and never render/materializer inputs directly. "LLM emits IR fed to the materializer" is the tempting shortcut both documents explicitly forbid: it skips the frozen-source seam, makes output depend on a model run, and destroys the auditable diff and byte-identical re-render. One sentence to keep the two tracks consistent: *the model proposes source; humans freeze it; everything downstream is deterministic.*

**18.4 Live coordination points:** (a) **`content-collections.ts` is the one shared file** — LS edits the protocols/`MomentSchema` region (§9), HUD edits the `dailyPosts`/`VideoBase` region (HUD-5/8/9). Different regions; full-line `count==1` anchors; never overlap an applied-but-unverified tarball from the other phase; each cut README names the other phase. (b) **The quarantine is structural on both sides:** LS's boundary lint forbids `@sa/episode-compiler → @sa/narrative-author`; HUD-10's lint forbids `@sa/hud-sm-shorts → @sa/narrative-author`/any model SDK — hud's render path can never depend on a model even after HUD-LS lands. (c) Zero other file overlap: LS lives in compiler stages and two new packages hud never imports; HUD lives in hud/render-remotion/episode-visuals territory LS never touches.

---

*End of Phase LS Master Implementation Guide Rev B. The single most important line is unchanged from Rev A: the LLM is the imperative shell of authoring — it labels, the compiler lowers, and the moment a human accepts a label it becomes frozen source the model never touches again. Rev B's contribution is ground truth: the surface is YAML, the beat vocabulary half-exists, `register` is the affect axis, the schema version is 8, MS-09 is live in your hot package, and a first customer (hud) is already waiting with a free gold set. Build LS-00 first — now as a census, which is cheaper and more honest than invention.*
