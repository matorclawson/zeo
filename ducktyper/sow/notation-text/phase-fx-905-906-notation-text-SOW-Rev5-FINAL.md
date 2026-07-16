# SOW Rev 5 — FINAL / EXECUTION-READY · Notation (905) + Text-Layout (906) Episode Mount & Fixtures

**Status:** 🟢 READY TO EXECUTE. Supersedes Rev 1–4 and both Gemma drafts. Self-contained: a fresh Claude can start from §0.
**Parent:** Master SOW Rev 24 §V.7, §I, §II, §IX.
**Branch:** `feat/54-arxiv` (confirm with `git`). **`SCHEMA_VERSION` = 7 — frozen (§IX).**

---

## §0 — How a Claude starts (the on-ramp)

This work is a **mount program**: the notation and text-layout primitives are real and harness-proven in `@sa/render-remotion/viz(/notation)`, but they have **no episode authoring seam and no dispatcher** (verified: `EpisodeComposition.tsx` has 16 dispatchers, none for notation/text/diagram; `MomentSchema` is `.strict()` with no `notation`/`textLayout`/`furniture` key). Fixtures 905/906 are the regression nets for that mount.

**Minute 1:** run the confirm-or-correct recon in **§2**. It returns the primitive prop interfaces. Reconcile every field tagged `‹PENDING›` in **§4** against that output (delete props the primitive doesn't accept; rename mismatches). **Do not ship a `‹PENDING›` field unconfirmed** — that is the green-in-sandbox/red-at-the-strict-component trap (§I.3).
**Then:** execute §3 tarballs in order → §5 fixtures → §6 acceptance.

**What is byte-confirmed vs assumed (honesty ledger):**
* CONFIRMED: layer placement (stable overlay), `findVoiceForCodeBlock` reuse, no-`SCHEMA_VERSION`-bump path, `Equation` props, glossary-entry shape, citation shape, the furniture registries, `SCHEMA_VERSION=7`.
* ASSUMED (`‹PENDING›`, confirm in §2): `TheoremBox`/`DefinitionBox`/`ProofStep`/`Algorithm` prop names; **all 10** text-layout prop sets; `Sidebar` being a container.

**Two deviations from the prior "final" draft (kept the discipline that already caught the furniture-DOA and the dispatcher flip-flop):**
1. **No `furniture: z.array(z.any())`.** It validates nothing, risks the strict `no-unsafe-*` gate, and bundles unrelated scope. Furniture is rescued *properly* in its own tarball (§3a) with a typed schema from the real registries.
2. **Prop shapes are tagged, not asserted.** The previous draft's schemas were inferred from plausible APIs, not the `.tsx` interfaces (which were never grepped). §2 closes that gap before they ship.

---

## §1 — Locked decisions

* **Split:** 905 `fixture-notation-text-coverage` (notation + term-binding; one live Thing-3 beat) and 906 `fixture-text-effects-coverage` (10 text-layout primitives; all `hold`). *(If renaming 906 to `…-text-layout-…`, update the §V.7 matrix in the same cut — don't split the difference.)*
* **D1 — notation block shape:** **discriminated-union-per-element**, one notation primitive per moment (`notation: { kind: "equation", … }`), mirroring `codeBlock`/`overlays`. Two primitives in one moment → use separate moments.
* **D2 — Thing 3 term binding:** explicit **`termBindings: [{ anchor, termId, state }]`** (mirrors `codeBlock.narrations`). Highlight **persists until changed** (state machine via `resolveTermStates`: most-recent entry with `atMs ≤ currentMs`), not a pulse; a pulse is authored as two bindings (`…highlight` then `…rest`). `state` defaults to `"highlight"`.
* **Placement (byte-confirmed):** `NotationDispatcher` **and** `TextLayoutDispatcher` mount in the **STABLE OVERLAY layer** inside `<SplitScreenDispatcher>`, peers of `CodeBlockDispatcher`/`CaptionsDispatcher` — NOT inside `<CameraDispatcher>`. (§V.3 groups "equation" with code/source-card as frame-anchored elements; term-binding is colour-sync, not spatial, so no camera transform is needed.)
* **No `SCHEMA_VERSION` bump:** add `notation`/`textLayout`/`furniture` as **optional additive `CompiledMoment` fields** (the furniture pattern — `EpisodeComposition` already reads `activeMoment.furniture`). StageEvent-union additions bump (code-block did, 5→6); optional `CompiledMoment` fields are backward-compatible → materializer warm cache + `@sa/scene` goldens stay valid. (Confirm in §2/P5.)
* **Voice matching (reuse, don't reinvent):** lift `findVoiceForCodeBlock` (matched on `activeMoment.id`) and the `voiceStartMs − blockStartMs` offset from `CodeBlockDispatcher.tsx`.

---

## §2 — Confirm-or-correct recon (run first; separate pastes; loops one line; `find`→`/usr/bin/find`)

```bash
RECON=/tmp/fx905-final-recon.txt; : > "$RECON"
```
**P1 — the 7 notation primitive Props (confirms `‹PENDING›` notation fields)**
```bash
for f in Equation TheoremBox Algorithm NotationGlossary CitationPop DefinitionBox ProofStep; do echo "=== $f ==="; sed -n '1,90p' packages/render-remotion/src/viz/notation/$f.tsx; done | tee -a "$RECON"
```
**P2 — `resolveTermStates` / `TermStateDriver` (confirms D2 driver shape)**
```bash
sed -n '1,160p' packages/render-remotion/src/viz/notation/termStates.ts | tee -a "$RECON"
```
**P3 — the 10 text-layout primitive Props (confirms ALL `‹PENDING›` textLayout fields)**
```bash
for f in BulletReveal ValueCounter QuotePull CodeSnippet LocationCard NumberedList KeyValueGrid Tagline BadgeRow Sidebar; do echo "=== $f ==="; sed -n '1,70p' packages/render-remotion/src/viz/$f.tsx; done | tee -a "$RECON"
```
**P4 — canonical export names (barrels)**
```bash
sed -n '1,200p' packages/render-remotion/src/viz/index.ts | tee -a "$RECON"
sed -n '1,140p' packages/render-remotion/src/viz/notation/index.ts | tee -a "$RECON"
```
**P5 — lock no-bump + furniture registries**
```bash
grep -rnE 'CompiledMoment|furniture|gridMode|SCHEMA_VERSION|\.optional\(' packages/episode-ir/src/*.ts | head -80 | tee -a "$RECON"
grep -nE 'FURNITURE_KINDS|FURNITURE_POSITIONS|SIZES' packages/episode-ir/src/constants.ts | tee -a "$RECON"
```

**Reconcile rule:** for each `‹PENDING›` field in §4 — if P1/P3 shows the prop, keep it (fix the name/type to match); if not, delete it. The dispatcher maps authoring → primitive props 1:1, so an authored field the primitive doesn't accept is dead weight at best, a type error at worst.

---

## §3 — The mount tarballs (§II installer discipline; one concern each; independently green)

Every tarball: root `README/install.sh/verify.sh` + `payload/files/**` + `payload/lib/apply_*.py` (stdlib, exact-string `count==1` anchors, marker-append for the `content-collections.ts` strict-schema add since the Prettier hook reformats it); deterministic `tar`; `verify.sh` with **positive parse + negative "unknown sibling still rejects"** assertions; prove red→green in the sandbox against a faithful `.strict()` fixture before the live render.

### §3a — `phase-fx-furniture-authoring-*` (FIRST — smallest, unblocks 901, proves the mechanic)
The furniture render path is wired (`FurnitureDispatcher` + `activeMoment.furniture`) but the **authoring gate was never added** — so 901 currently fails `content:gen`. Add a typed `furniture` to `MomentSchema`:
```ts
const FurnitureItemSchema = z.object({
  kind:     z.enum(FURNITURE_KINDS),        // import from @sa/episode-ir/constants (P5)
  position: z.enum(FURNITURE_POSITIONS),    // 3×3 grid — distinct from character POSITIONS
  size:     z.enum(["sm","md","lg"]).default("md"),
  variant:  NonEmptyString.optional(),
  seed:     z.number().int().nonnegative().optional(),
}).strict();
// MomentSchema: furniture: z.array(FurnitureItemSchema).optional(),
```
Acceptance: 901 compiles + `make fixture-capture episode=fixture-furniture-coverage` records a baseline. (Coordinate with T14, which will later consolidate furniture into the unified IR — this additive field is forward-compatible.)

### §3b — `phase-fx-notation-mount-*` (the four layers — none may be skipped)
1. **Authoring schema:** add `notation: NotationBlockSchema.optional()` to the `.strict()` `MomentSchema` (§4).
2. **Compiler passthrough:** carry `notation` onto `CompiledMoment` (optional; no bump). Validate `kind` + `latex` presence; clear diagnostic on mismatch.
3. **`NotationDispatcher.tsx`** (stable overlay): reads `activeMoment.notation`, mounts the `viz/notation` component. For term binding, a new pure resolver mirroring `resolveCodeBlockReveal`:
   `resolveTermBindings({ termBindings, wordTimings, voiceStartMs }) → TermTimelineEntry[]` — converts each `{anchor, termId, state}` to `{termId, state, atMs}` by finding the anchor word in the matched voice event's `wordTimings` (absolute = `voiceStartMs + wt.startMs`), then feeds the existing `resolveTermStates` state machine. Reuses CodeBlock's anchor→ms matching **and** the shorts term-timeline driver — both proven.
4. **Compose:** mount `<NotationDispatcher>` in `<SplitScreenDispatcher>` next to `<CodeBlockDispatcher>`.

### §3c — `phase-fx-text-layout-mount-*`
Same four layers for `textLayout: TextLayoutBlockSchema.optional()` (§4) + `TextLayoutDispatcher.tsx` in the stable overlay. No term binding.

---

## §4 — The schemas (drop into `content-collections.ts` after §2 reconcile)

`CONFIRMED` = backed by bytes (cited). `‹PENDING›` = confirm/correct via §2 before shipping. Adapted from Gemma's draft, minus the `z.any()` furniture and with every unverified prop tagged.

```ts
// ── Thing 3 term binding (D2) ────────────────────────────────────────────────
const TermBindingSchema = z.object({
  anchor: NonEmptyString,                       // CONFIRMED pattern (mirrors codeBlock.narrations.anchor)
  termId: NonEmptyString,                        // CONFIRMED (\term{id}{glyphs} → sa-term-<id>)
  state:  z.enum(["dim","rest","highlight"]).default("highlight"), // CONFIRMED (termTimeline states)
}).strict();

// ── NOTATION (D1: discriminated-union-per-element) ───────────────────────────
const EquationSchema = z.object({
  kind: z.literal("equation"),
  latex: NonEmptyString,                         // CONFIRMED (Equation prop `latex`, supports \term)
  displayMode: z.boolean().default(false),       // CONFIRMED
  fontSize: z.number().int().optional(),         // CONFIRMED (default 36 in primitive)
  termBindings: z.array(TermBindingSchema).optional(),
}).strict();

const NotationGlossarySchema = z.object({
  kind: z.literal("notationGlossary"),
  title: NonEmptyString.optional(),              // ‹PENDING P1›
  entries: z.array(z.object({                    // CONFIRMED entry shape (NotationGlossaryEntrySchemaCC + discovery)
    term: NonEmptyString, latex: NonEmptyString, meaning: NonEmptyString,
  }).strict()).min(1),
}).strict();

const CitationPopSchema = z.object({
  kind: z.literal("citationPop"),
  mode: z.enum(["compact","expanded"]).default("expanded"), // CONFIRMED shape (NotationCitationSchemaCC); default kept = "expanded" per precedent
  id: NonEmptyString.optional(), author: NonEmptyString.optional(),
  year: z.union([NonEmptyString, z.number().int()]).optional(),
  subtitle: NonEmptyString.optional(),
}).strict();

const AlgorithmSchema = z.object({
  kind: z.literal("algorithm"),
  title: NonEmptyString.optional(),              // CONFIRMED (NotationAlgorithmSchemaCC)
  lines: z.array(NonEmptyString).min(1),         // CONFIRMED
  lineBindings: z.array(z.object({               // ‹PENDING P1/P2› — confirm Algorithm accepts an ASR current-line driver;
    anchor: NonEmptyString, lineIndex: z.number().int().nonnegative(),
  })).optional(),                                // resolved like termBindings → a current-line timeline
}).strict();

const TheoremBoxSchema = z.object({
  kind: z.literal("theoremBox"),
  title: NonEmptyString.optional(),              // ‹PENDING P1›
  reference: NonEmptyString.optional(),          // ‹PENDING P1› (discovery shows a reference line)
  latex: NonEmptyString,                          // ‹PENDING P1› — confirm prop name (latex vs children/equation)
  termBindings: z.array(TermBindingSchema).optional(),
}).strict();

const DefinitionBoxSchema = z.object({
  kind: z.literal("definitionBox"),
  title: NonEmptyString.optional(),              // ‹PENDING P1›
  term: NonEmptyString.optional(),               // ‹PENDING P1›
  body: NonEmptyString,                          // ‹PENDING P1›
}).strict();

const ProofStepSchema = z.object({
  kind: z.literal("proofStep"),
  step: z.number().int(),                        // ‹PENDING P1› (discovery: numbered marker)
  body: NonEmptyString,                          // ‹PENDING P1› (the statement)
  justification: NonEmptyString.optional(),      // ‹PENDING P1›
}).strict();

const NotationBlockSchema = z.discriminatedUnion("kind", [
  EquationSchema, NotationGlossarySchema, CitationPopSchema, AlgorithmSchema,
  TheoremBoxSchema, DefinitionBoxSchema, ProofStepSchema,
]);

// ── TEXT LAYOUT (D1) — ALL prop sets ‹PENDING P3›; keep only props the .tsx accepts ──
// Gemma's proposed extended props (weight/textCase/density/numberStyle/labelAlign/
// prompt/showSuccess/decimals/badgeStyle/side/content-nesting) are PLAUSIBLE BUT
// UNVERIFIED. Confirm each against the primitive Props interface; the dispatcher
// maps 1:1, so an unaccepted field is silently dropped or type-errors.
const TaglineSchema       = z.object({ kind: z.literal("tagline"),       text: NonEmptyString /* +‹P3› */ }).strict();
const KeyValueGridSchema  = z.object({ kind: z.literal("keyValueGrid"),  pairs: z.array(z.object({ label: NonEmptyString, value: NonEmptyString }).strict()).min(1) /* +‹P3› */ }).strict();
const BulletRevealSchema  = z.object({ kind: z.literal("bulletReveal"),  items: z.array(NonEmptyString).min(1) /* +‹P3› */ }).strict();
const NumberedListSchema  = z.object({ kind: z.literal("numberedList"),  items: z.array(NonEmptyString).min(1) /* +‹P3› */ }).strict();
const QuotePullSchema     = z.object({ kind: z.literal("quotePull"),     text: NonEmptyString, attribution: NonEmptyString.optional() /* +‹P3› */ }).strict();
const CodeSnippetSchema   = z.object({ kind: z.literal("codeSnippet"),   code: NonEmptyString /* +‹P3› */ }).strict();
const LocationCardSchema  = z.object({ kind: z.literal("locationCard"),  location: NonEmptyString, subtitle: NonEmptyString.optional() /* +‹P3› */ }).strict();
const ValueCounterSchema  = z.object({ kind: z.literal("valueCounter"),  value: z.number() /* +‹P3›: confirm value vs from/to */ }).strict();
const BadgeRowSchema      = z.object({ kind: z.literal("badgeRow"),      badges: z.array(z.object({ label: NonEmptyString }).strict()).min(1) /* +‹P3› */ }).strict();
const SidebarSchema       = z.object({ kind: z.literal("sidebar"),       title: NonEmptyString.optional() /* ‹P3›: confirm Sidebar is a CONTAINER before adding a nested `content` union */ }).strict();

const TextLayoutBlockSchema = z.discriminatedUnion("kind", [
  TaglineSchema, KeyValueGridSchema, BulletRevealSchema, NumberedListSchema, QuotePullSchema,
  CodeSnippetSchema, LocationCardSchema, ValueCounterSchema, BadgeRowSchema, SidebarSchema,
]);

// MomentSchema additions (optional → no SCHEMA_VERSION bump):
//   notation:   NotationBlockSchema.optional(),
//   textLayout: TextLayoutBlockSchema.optional(),
//   furniture:  z.array(FurnitureItemSchema).optional(),   // §3a
```

---

## §5 — Fixture beat plans

Conventions (from 900–904): `fixture-` slug, 900-range id, self-documenting header (canonical reference), empty closer, `hold` everywhere except 905's one live beat; baseline via `make fixture-capture`, regression via `make fixture-diff`.

**905 `fixture-notation-text-coverage` (id 905), `characters: [profrod]`** — one notation element per beat (D1):
`nt-equation-inline-01` (`displayMode:false`) · `nt-equation-display-02` (`displayMode:true`, the canonical attention eq.) · `nt-theorem-03` · `nt-algorithm-04` · `nt-glossary-05` · `nt-defbox-citation-06` (two beats if D1 forbids two-in-one) · `nt-proofstep-07` · `nt-term-colours-08` (Thing 1, multiple `\term{}`) · **`nt-asr-highlight-09`** (the only live beat: `kind:speech`, `speaker:profrod`, `termBindings` walk dim→highlight on `wordTimings`) · `nt-clear-10` (empty closer).
Canonical equation (verbatim — proven valid against `KATEX_OPTIONS`):
`\text{Attention}(\term{query}{Q}, \term{key}{K}, \term{value}{V}) = \mathrm{softmax}\!\left(\frac{\term{query}{Q}\,\term{key}{K}^\top}{\sqrt{d_k}}\right) \term{value}{V}`

**906 `fixture-text-effects-coverage` (id 906)** — all `hold`, one primitive per beat across the 10: `te-tagline-01` … `te-sidebar-10` (order per the manifest), then `te-clear-11` (empty closer). Params from §2/P3.

---

## §6 — Acceptance & sequencing

**Acceptance (per §V.7 + the §I.3 bar):** each tarball lands independently green (sandbox red→green, then live); each fixture compiles through `content:gen` + episode-compiler with **zero diagnostics**; empty closers render nothing; `make verify-full` green **plus an actual render**. 905: all beats except `nt-asr-highlight-09` byte-deterministic / zero-API (live beat paid once, cached — the 904 model). 906: fully deterministic. 905 becomes the standing proof KaTeX renders standalone in comic-episodes (the guard T4 never had) + RT's notation fold fixture (§V.5); 906 proves all 10 text-layout primitives mount.

**Sequence:**
1. **§2 recon** → reconcile every `‹PENDING›` field in §4.
2. **§3a** furniture-authoring → 901 green (proves the strict-add + capture mechanic).
3. **§3b** notation-mount → author **905** → capture → commit baseline → render.
4. **§3c** text-layout-mount → author **906** → capture → commit baseline → render.
5. `make verify-full` + render across workspaces; update §V.7 matrix (901 ✅, 905 ✅, 906 ✅) and §VII (split + any slug reconciliation recorded).

---

## §7 — Residual gates
* **G-IX (low risk, confirm P5):** if the IR convention bumps `SCHEMA_VERSION` on *any* `CompiledMoment` field (it didn't for furniture), STOP and coordinate with MS/RT/E6/T14 before flipping.
* **T14 coordination:** T14 consolidates the IR and "formalizes the furniture-track dispatcher schema" — these additive fields are forward-compatible; note them for the T14 freeze.
* **Harness-only notation primitives:** `TheoremBox`/`DefinitionBox`/`ProofStep` have no authoring precedent — their §4 shapes are the highest-uncertainty `‹PENDING›`; confirm carefully in P1 or scope them to a follow-up if the props are richer than expected.

*End — Rev 5, execution-ready. The wiring is byte-confirmed; the schema is drafted with every unverified prop tagged and a minute-1 recon to close it; furniture is rescued properly, not with `z.any()`. Run §2, reconcile §4, then cut §3 in order.*
