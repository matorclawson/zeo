# SOW Rev 4 — FX-905 / FX-906 · Notation + Text-Layout Episode Mount & Fixture Coverage

**Status:** 🟡 PLANNING → schema-design. Supersedes Rev 3. The wiring is now read from real bytes (`EpisodeComposition.tsx`, `CodeBlockDispatcher.tsx`, `content-collections.ts`). Two design decisions + one small recon remain before the Zod blocks are finalized.

## Changed since Rev 3 — verified against the source files

| Claim | Verdict | Byte evidence |
|---|---|---|
| Layer cake (stage = camera; stable overlay = HUD) | **CONFIRMED** | `EpisodeComposition.tsx`: `<CameraDispatcher>` wraps Furniture/Character/VideoOverlay/SfxText/Bubble; `<SplitScreenDispatcher>` wraps Overlay/CodeBlock/Captions |
| `NotationDispatcher` placement | **STABLE OVERLAY** (Gemma reversed; bytes + §V.3 resolve it) | §V.3 groups "code block / source-card / **equation** / text box" as anchored elements; term-binding is **colour-sync, not spatial** → no camera transform needed |
| `TextLayoutDispatcher` placement | **STABLE OVERLAY**, next to CodeBlock | structural HUD; camera-invariant by intent |
| `findVoiceForCodeBlock` + offset | **CONFIRMED — lift verbatim** | `CodeBlockDispatcher.tsx`: `e.kind==="voice" && e.momentId===ev.momentId`; `originDelta = voiceStartMs − blockStartMs` |
| No `SCHEMA_VERSION` bump | **CONFIRMED + correct reason** | `codeBlockVisual` is a StageEvent (bumped 5→6); `furniture` is a `CompiledMoment` field (no bump). Optional additive `CompiledMoment` fields are backward-compatible → goldens/warm-cache stay valid |
| `EpisodeComposition.tsx` header comment | **STALE — trust the code** | comment lists Bubble under "stable overlay"; the JSX has Bubble **inside** `<CameraDispatcher>` (§I.1 — code wins over its own doc) |

### New finding (neither SOW had it): furniture is already DOA at the authoring gate
`EpisodeComposition.tsx` reads `activeMoment.furniture` and its comment says furniture is "wired end-to-end," but `content-collections.ts` `MomentSchema` is `.strict()` **with no `furniture` field**. So **`fixture-furniture-coverage.md` (901) cannot currently build** — content-collections throws a Zod "unrecognized key" before the compiler runs. Furniture proves both halves: the render-side wiring landed, and the **content-collections authoring step is the one that gets skipped.** Our mount must make that step a first-class, `verify.sh`-tested deliverable, and should repair furniture's gate in the same cut (the boy-scout fix).

### New finding: notation authoring precedent covers only 5 of 7 primitives
The shorts `NotationBlockSchemaCC` authors **Equation, NotationGlossary, Algorithm, CitationPop** (+ term states via authored `termTimeline`). **`TheoremBox`, `DefinitionBox`, `ProofStep` are harness-only** — no authoring shape exists anywhere. 905's coverage of those three requires fresh authoring design from their `.tsx` props (recon P1) — the riskier sub-scope.

### New finding: Thing 3 is genuinely new work in episodes
Shorts drives term colour from an **authored** `termTimeline` (`{termId, state, atMs}`). Episodes must drive it from **ASR `wordTimings`** — the spoken-word → `\term{id}` mapping has no precedent in shorts *or* CodeBlock (which maps anchor words → line ranges, not term colours). This driver is the hardest novel piece of `phase-fx-notation-mount-*` (Decision D2).

---

## The four mount layers (the furniture lesson: none may be skipped)

For both `notation` and `textLayout`, **all four must land and be tested**, in order:
1. **Authoring schema** — add the key to the `.strict()` `MomentSchema` in `content-collections.ts`. *(This is the step furniture skipped. `verify.sh`: positive parse + negative "unknown sibling still rejects.")*
2. **Compiler passthrough** — carry onto `CompiledMoment` as an **optional** field (no `SCHEMA_VERSION` bump; confirm via recon P5).
3. **Dispatcher** — `NotationDispatcher` / `TextLayoutDispatcher` reading `activeMoment.notation` / `.textLayout` (furniture's `activeMoment` lookup pattern), mounting the real `@sa/render-remotion/viz(/notation)` components.
4. **Compose** — mount both in the **stable overlay layer** inside `<SplitScreenDispatcher>`, peers of `CodeBlockDispatcher`/`CaptionsDispatcher`.

For Thing 3 the `NotationDispatcher` reuses `findVoiceForCodeBlock` (matched on `activeMoment.id`) and the `voiceStartMs − blockStartMs` offset to feed the `TermStateDriver` from `voice.wordTimings`.

---

## Provisional authoring schema — CONFIRMED FIELDS ONLY (finalize after recon P1/P2)

Design principle (Decision D1): **mirror the proven shorts vocabulary**, don't invent one. Below, only fields I can defend from bytes are concrete; the rest are marked `‹P1›`.

```ts
// Episode notation authoring — discriminated union per element kind.
// (Recommend one notation element per moment for clean diffs, like codeBlock.)
const EquationAuthoringSchema = z.object({
  kind: z.literal("equation"),
  latex: NonEmptyString,                 // CONFIRMED: Equation prop `latex`, supports \term{id}{glyphs}
  displayMode: z.boolean().default(false), // CONFIRMED: Equation prop, default false
  fontSize: z.number().int().optional(),   // CONFIRMED: default 36 in primitive
  // Thing 3 (Decision D2) — ASR term binding:
  termBindings: z.array(z.object({         // PROPOSED: anchor word in spoken text → term id
    anchor: NonEmptyString, termId: NonEmptyString,
  })).optional(),
}).strict();

const NotationGlossaryAuthoringSchema = z.object({
  kind: z.literal("notationGlossary"),
  entries: z.array(z.object({              // CONFIRMED shape via NotationGlossaryEntrySchemaCC + discovery
    term: NonEmptyString, latex: NonEmptyString, meaning: NonEmptyString,
  }).strict()).min(1),
}).strict();

const CitationPopAuthoringSchema = z.object({  // shape mirrors NotationCitationSchemaCC
  kind: z.literal("citationPop"),
  mode: z.enum(["compact", "expanded"]).default("expanded"),
  id: z.string().optional(), author: z.string().optional(),
  year: z.union([z.string(), z.number().int()]).optional(),
  subtitle: z.string().optional(),
}).strict();

// Algorithm: shorts authors {title, lines[], lineTimeline}. Episode current-line
// may be ASR-driven instead of authored atMs — DECIDE after P1/P2.
// const AlgorithmAuthoringSchema = ‹P1: confirm props in Algorithm.tsx›

// TheoremBox / DefinitionBox / ProofStep: HARNESS-ONLY, no precedent.
// ‹P1: derive props from each .tsx before writing these›

// textLayout: ALL 10 viz primitives pending P3 prop interfaces.
// const TextLayoutAuthoringSchema = ‹P3›
```

**Two decisions to lock before finalizing:**
* **D1 — notation block shape:** discriminated-union-per-element (one notation primitive per moment, mirrors `codeBlock`/`overlays` single-purpose authoring) **vs** shorts-style multi-field block (`equation` + optional `algorithm` + `citation` + `glossary` together). *Recommend the discriminated union* for clean per-beat diffs in the fixture.
* **D2 — Thing 3 ASR→term mapping:** (a) term id == spoken word (zero authoring, fragile) **vs** (b) explicit `termBindings: [{anchor, termId}]` mirroring CodeBlock `narrations` (robust, tiny authoring cost). *Recommend (b).*

---

## Final recon (the last files before the Zod blocks are final)

Separate pastes; loops one line.

```bash
RECON3=/tmp/fx905-recon3.txt; : > "$RECON3"
```
**P1 — the 7 notation primitive prop interfaces** (esp. the 3 harness-only ones)
```bash
for f in Equation TheoremBox Algorithm NotationGlossary CitationPop DefinitionBox ProofStep; do echo "=== $f ==="; sed -n '1,90p' packages/render-remotion/src/viz/notation/$f.tsx; done | tee -a "$RECON3"
```
**P2 — `TermStateDriver` surface (Thing 3 driver to build against)**
```bash
sed -n '1,160p' packages/render-remotion/src/viz/notation/termStates.ts | tee -a "$RECON3"
```
**P3 — the 10 viz primitive prop interfaces (textLayout schema)**
```bash
for f in BulletReveal ValueCounter QuotePull CodeSnippet LocationCard NumberedList KeyValueGrid Tagline BadgeRow Sidebar; do echo "=== $f ==="; grep -nE 'export (interface|const|function)|Props|readonly [a-zA-Z]+\??:|: (string|number|boolean|ReadonlyArray|Array)' packages/render-remotion/src/viz/$f.tsx | head -30; done | tee -a "$RECON3"
```
**P4 — canonical export names (barrels)**
```bash
sed -n '1,200p' packages/render-remotion/src/viz/index.ts | tee -a "$RECON3"
sed -n '1,140p' packages/render-remotion/src/viz/notation/index.ts | tee -a "$RECON3"
```
**P5 — LOCK the no-bump claim: `CompiledMoment` shape + furniture field + version convention**
```bash
grep -rnE 'CompiledMoment|furniture|gridMode|SCHEMA_VERSION|\.optional\(' packages/episode-ir/src/*.ts | head -80 | tee -a "$RECON3"
```
**P6 — the shorts NotationBlock→primitive mapping (the authoring precedent we mirror)**
```bash
sed -n '300,360p' packages/hud-sm-shorts/src/registry.ts | tee -a "$RECON3"
sed -n '100,180p' packages/hud-sm-shorts/src/schemas/index.ts | tee -a "$RECON3"
```

**Exit:** P1/P3 give every prop interface → the `notation` + `textLayout` Zod blocks finalize in one pass; P2 settles the Thing-3 driver (D2); P5 closes the no-bump claim with bytes; P6 confirms the shorts vocabulary we're mirroring (D1).

---

## Unchanged from Rev 2/3
Split 905 (notation, one live Thing-3 beat) / 906 (10 viz, all `hold`); beat plans; empty closers; `make fixture-capture` baselines; the §I.3 "verify-full + actual render" bar; §II installer discipline for the mount tarballs; §VII slug reconciliation for `fixture-text-effects-coverage` vs a `text-layout` rename.

## Sequencing
1. Recon P1–P6 → paste `/tmp/fx905-recon3.txt`. 2. Lock D1 + D2. 3. **Finalize the `notation` + `textLayout` Zod blocks** (one pass, real props). 4. Draft `phase-fx-notation-mount-*` (4 layers + furniture-gate fix) → sandbox red→green → tarball → verify-full + render. 5. Author **905** → capture → commit → render. 6. `phase-fx-text-layout-mount-*` → author **906** → capture → render. 7. Update §V.7 matrix + §VII.

*End — Rev 4. The wiring is now byte-confirmed: stable-overlay placement, `findVoiceForCodeBlock`, optional-additive `CompiledMoment` field = no bump. The furniture authoring gate is already broken — that's the lesson the mount must not repeat. Schemas finalize the moment P1/P3 land; until then, no invented props.*
