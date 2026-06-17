# SOW Rev 2 — FX-905 / FX-906 · Notation + Text-Effects Episode Mount & Fixture Coverage

**Status:** 🟡 PLANNING — reframed by Phase-0 recon. Supersedes Rev 1.
**Parent:** Master SOW Rev 24 §V.7, §I.6, §IV; §IX (cross-program IR coordination).
**Headline:** This is **not** a fixture-only task. The recon proves there is no episode authoring seam and no dispatcher for notation or text effects; the fixtures must be preceded by a **mount program**. Tarballs: `phase-fx-notation-mount-*`, `phase-fx-text-effects-mount-*`, then the `.md` fixtures. (Non-prefixing with `phase-e2-/e6-/e7-/ms-/rt-`.)

---

## 0. What the recon proved (live bytes — these win over Rev 1, over Gemma's draft, and over the master SOW)

| Claim under test | Live-byte verdict | Evidence |
|---|---|---|
| `MomentSchema` can carry notation/text | **FALSE** — `.strict()`, no `notation`/`textLayout` field | `content-collections.ts` R1: every notation hit is in the **shorts** `NotationBlockSchemaCC`→`ConceptOfTheDayVideo` (L324–376) |
| A `NotationDispatcher` / `TextEffectsDispatcher` exists | **FALSE** — neither exists; **no `DiagramDispatcher` either** | full `find` of `comic-episodes/src/dispatchers/` lists 16 dispatchers, none of these three |
| KaTeX is "episode-native, live" (master SOW §III) | **Only via T8's `MatrixDiagram`**, which imports `NOTATION_COLORS` + `termBindingHooks` and renders term colours on its axes. No *standalone* notation path. | `MatrixDiagram.tsx` L37/171/232…; no notation dispatcher |
| `SCHEMA_VERSION` | **= 7** (freeze it; §IX) | `episode-ir/src/constants.ts:213` |
| `\term{}` shape | **`\term{id}{glyphs}`** → `\htmlClass{sa-term sa-term-#1}{#2}` | `viz/notation/katexOptions.ts:40` |
| `Equation` authoring prop | **`latex`** (+ `displayMode`, `fontSize`) — *not* `equation` | `Equation.discovery.md` L23–25; `Equation.tsx:84,93` |
| Notation primitive count | **7** (not the 5 the master doc lists) | `viz/notation/`: Equation, TheoremBox, Algorithm, NotationGlossary, CitationPop, DefinitionBox, ProofStep |
| T2 primitive set | **10**, canonical names below | `viz/discovery.manifest.json` |
| Captions do ASR word-highlight today | **No** — only `Bubble`, `Character`, `CodeBlock` read `wordTimings` | R4 grep: no `CaptionsDispatcher` hit |

**Canonical T2 set (10):** `BulletReveal, ValueCounter, QuotePull, CodeSnippet, LocationCard, NumberedList, KeyValueGrid, Tagline, BadgeRow, Sidebar`. (Gemma's draft invented `SectionHeading` and dropped `ValueCounter`, `CodeSnippet`, `LocationCard`, `NumberedList` — do not use that list.)

**Net:** the primitives are real and harness-proven; the *episode plumbing* is absent. 905/906 are the regression nets for a feature that must first be **wired into comic-episodes**.

---

## 1. Where Rev 1, Gemma, and Rev 2 agree / differ

* **Agree (all three):** split into 905 (notation/term-binding) + 906 (T2). Keep 905 zero-API except one live Thing-3 beat; 906 fully `hold`.
* **Agree (Gemma + Rev 2, against Rev 1's "probably just an .md"):** schema + IR + dispatcher must land first. Gemma's Section I is correct and is the real spine.
* **Differ (Rev 2 corrects Gemma's draft):** her fixture YAML authors non-existent fields and wrong prop names against a schema that doesn't exist yet, and her T2 inventory is wrong. We **design** the authoring schema deliberately from the real primitive props, then author fixtures against it — we do not guess it.

---

## 2. The §IX decision that gates everything: does the mount bump `SCHEMA_VERSION`?

A `7→8` bump invalidates the materializer's warm cache **and** every `@sa/scene` golden at once (§IX) and collides with MS/RT/E6. So the mount design is chosen to **avoid** a bump if at all possible.

**Two mount shapes:**
* **(A) StageEvent member** — add `notationVisual` / `textEffectVisual` to `StageEventSchema`'s discriminated union. Clean, but a union change is precisely what bumped `5→6` (code-block) and `6→7` (audioSource) → **bumps to 8** → §IX collision. ❌ avoid.
* **(B) Per-moment field (the furniture precedent)** — add `notation` / `textLayout` to `CompiledMoment` (alongside `furniture[]`, `characters[]`, `gridMode`), read at render time by new `NotationDispatcher` / `TextEffectsDispatcher` that mount the *existing* `viz` components. Furniture shipped this way and is **not** in the StageEvent history of bumps — strong signal that a `CompiledMoment` field addition did **not** bump the version. ✅ **recommended.**

**Recommendation:** build (B), mirroring furniture end-to-end. **Hard gate G-IX:** confirm via recon C4 that furniture lives on `CompiledMoment` *without* a `SCHEMA_VERSION` bump and that the repo's convention treats an additive optional `CompiledMoment` field as version-neutral. **If their convention bumps on any IR field, STOP and escalate to MS/RT/E6 before building** (§I.5, §IX). Term-binding (Thing 3) only *reads* the existing `voice` event's `wordTimings` — no new event, no bump.

---

## 3. The mount program (must land before the fixtures render)

### 3a. `phase-fx-notation-mount-*` (T4 → comic-episodes)
1. **Authoring schema** — add a `notation` block to `MomentSchema` in `content-collections.ts`, sub-shaped per primitive (`equation`, `theoremBox`, `algorithm`, `notationGlossary`, `citationPop`, `definitionBox`, `proofStep`). Field shapes mirror the **real** primitive props (recon C5) — e.g. `Equation` exposes `latex` (with `\term{id}{glyphs}`), `displayMode`, `fontSize`. **Card interiors / colours resolve via `NOTATION_COLORS`, never literals.**
2. **Compiler passthrough** — `@sa/episode-compiler` carries `notation` onto `CompiledMoment` (validate kind + latex presence; emit a clear diagnostic on mismatch, the §V.7 convention).
3. **`NotationDispatcher.tsx`** — reads the active moment's `notation`, mounts the `@sa/render-remotion/viz/notation` component, and for term-binding builds a `TermStateDriver` from the active `voice` event's `wordTimings` (Thing 3) — recon C7 pins the driver interface. Thing 1 (shared colours) is already intrinsic to the primitive via `NOTATION_COLORS`.
4. **Compose** — `EpisodeComposition` mounts `NotationDispatcher` as a peer of the existing dispatchers (this is the 901 "step 3" — without it the IR carries data the renderer never shows).
5. **§II installer**, deterministic packaging, negative `verify.sh` assertions, marker-append for barrels (Prettier hook), `count==1` anchors.

### 3b. `phase-fx-text-effects-mount-*` (T2 → comic-episodes)
Same five steps for a `textLayout` block covering the 10 viz primitives, `TextEffectsDispatcher.tsx`, no term-binding (no live audio). Field shapes from recon C6.

> **If G-IX forces a bump**, this becomes an IR-schema change that T14 (the consolidator) and MS-08 must be told about *before* it lands — surface it, don't flip it silently.

---

## 4. FX-905 `fixture-notation-text-coverage` (ships after 3a renders)

Conventions inherited from 900–904: `fixture-` slug, id **905**, self-documenting header (becomes the canonical T4 reference), empty closer, `hold` everywhere except the one live beat.

| Beat id | Surface | Audio | Det. |
|---|---|---|---|
| `nt-equation-inline-01` | `Equation` `displayMode:false` — inline KaTeX | hold | zero-API |
| `nt-equation-display-02` | `Equation` `displayMode:true` — the canonical attention eq. (verbatim from live harness) with `\term{query/key/value}` | hold | zero-API |
| `nt-theorem-03` | `TheoremBox` (title + reference, e.g. "(Vaswani et al., 2017)") wrapping an equation | hold | zero-API |
| `nt-algorithm-04` | `Algorithm` (numbered lines, one "current" highlighted in `algorithmLineCurrent`) | hold | zero-API |
| `nt-glossary-05` | `NotationGlossary` (term / KaTeX glyph / meaning) | hold | zero-API |
| `nt-defbox-citation-06` | `DefinitionBox` + `CitationPop` | hold | zero-API |
| `nt-proofstep-07` | `ProofStep` (numbered marker + justification line) | hold | zero-API |
| `nt-term-colours-08` | Thing 1 — multiple `\term{}` proving shared `NOTATION_COLORS` (rest/dim/highlight) | hold | zero-API |
| `nt-asr-highlight-09` | **the only live beat** — `kind:speech`, `speaker:profrod`; `wordTimings`→`TermStateDriver` walk dim→highlight across the equation (Thing 3) | speech | live, cached |
| `nt-clear-10` | empty closer — `NotationDispatcher` renders nothing | hold | zero-API |

Canonical equation (paste verbatim — proven valid against their `KATEX_OPTIONS`):
`\text{Attention}(\term{query}{Q}, \term{key}{K}, \term{value}{V}) = \mathrm{softmax}\!\left(\frac{\term{query}{Q}\,\term{key}{K}^\top}{\sqrt{d_k}}\right) \term{value}{V}`

## 5. FX-906 `fixture-text-effects-coverage` (ships after 3b renders)

id **906**, all `hold` (fully deterministic, zero-API), empty closer. **One beat per primitive** across the 10: `te-tagline-01`, `te-value-counter-02`, `te-bullet-reveal-03`, `te-numbered-list-04`, `te-key-value-grid-05`, `te-quote-pull-06`, `te-code-snippet-07`, `te-location-card-08`, `te-badge-row-09`, `te-sidebar-10`, then `te-clear-11` (empty closer). Each beat's params come from the real prop tables (C6); do not assume container/child nesting (e.g. whether `BadgeRow` nests under `Sidebar`) until C6 confirms.

---

## 6. Acceptance (per §V.7 + the §I.3 bar)

1. Mount tarballs land **one at a time, each independently green**, proven red→green in the sandbox against a faithful `.strict()` fixture before the live render (§I.3 — beware the loose-fake/strict-schema trap).
2. Each fixture compiles through content-collections + episode-compiler with **zero diagnostics**; `make fixture-capture episode=<slug>` → commit the baseline; `make fixture-diff` is the standing net.
3. Empty closers render nothing (negative case, end-to-end).
4. `make verify-full` green **plus an actual render** (per-package green is not the bar).
5. 905: all beats except `nt-asr-highlight-09` are byte-deterministic / zero-API; the live beat pays Rime+Speechmatics once, then cache hits (904 model). 906: fully deterministic.
6. 905 becomes the standing proof KaTeX renders standalone in comic-episodes (the guard T4 never had) and hands RT (§V.5) its notation fold fixture; 906 proves all 10 T2 primitives mount in an episode.

---

## 7. Round-2 recon (the file request — run before designing the schema; separate pastes; `find`→`/usr/bin/find`)

```bash
RECON2=/tmp/fx905-recon2.txt; : > "$RECON2"
```
**C1 — airtight the "no inline-KaTeX in episodes" finding**
```bash
grep -rniE 'katex|Equation|notation|sa-term' packages/comic-episodes/src | head -80 | tee -a "$RECON2"
```
**C2 — how T8's diagram is mounted into an episode (closest precedent; no DiagramDispatcher exists)**
```bash
grep -rniE 'diagram|attention-pattern|MatrixDiagram' packages/comic-episodes/src packages/episode-compiler/src packages/episode-ir/src | head -100 | tee -a "$RECON2"
```
**C3 — the furniture mount template to copy (per-moment field → dispatcher)**
```bash
grep -rn 'furniture' packages/episode-ir/src | head -40 | tee -a "$RECON2"
sed -n '1,90p' packages/comic-episodes/src/dispatchers/FurnitureDispatcher.tsx | tee -a "$RECON2"
```
**C4 — G-IX: does a `CompiledMoment` field bump `SCHEMA_VERSION`? (StageEvent union vs moment field)**
```bash
grep -rnE 'StageEventSchema|discriminatedUnion|CompiledMoment|codeBlockVisual|overlayVisual|furniture' packages/episode-ir/src | head -80 | tee -a "$RECON2"
```
**C5 — prop signatures, 7 notation primitives** (paste the loop as one line)
```bash
for f in Equation TheoremBox Algorithm NotationGlossary CitationPop DefinitionBox ProofStep; do echo "=== $f ==="; sed -n '1,70p' packages/render-remotion/src/viz/notation/$f.tsx; done | tee -a "$RECON2"
```
**C6 — prop signatures, 10 viz primitives** (one line)
```bash
for f in BulletReveal ValueCounter QuotePull CodeSnippet LocationCard NumberedList KeyValueGrid Tagline BadgeRow Sidebar; do echo "=== $f ==="; grep -nE 'interface|Props|readonly|: (string|number|boolean)' packages/render-remotion/src/viz/$f.tsx | head -25; done | tee -a "$RECON2"
```
**C7 — `TermStateDriver` interface (Thing 3 wiring)**
```bash
sed -n '1,140p' packages/render-remotion/src/viz/notation/termStates.ts | tee -a "$RECON2"
```
**C8 — viz barrels (canonical import names + aliasing)**
```bash
sed -n '1,200p' packages/render-remotion/src/viz/index.ts | tee -a "$RECON2"
sed -n '1,120p' packages/render-remotion/src/viz/notation/index.ts | tee -a "$RECON2"
```

**Round-2 exit:** C1/C2 confirm whether any episode notation path exists beyond T8; C3/C4 fix the mount shape + the bump question (G-IX); C5/C6/C7/C8 give the exact prop shapes so the authoring schema and both fixtures are authored against real bytes, not guesses.

---

## 8. Sequencing

1. Round-2 recon → paste `/tmp/fx905-recon2.txt`. *(blocks schema design)*
2. Resolve **G-IX** (bump or no bump). If bump → escalate to MS/RT/E6/T14 before any build.
3. Ship `phase-fx-notation-mount-*` (sandbox red→green → one tarball → `verify-full` + render).
4. Author **905** against the landed schema → compile → capture → commit → render.
5. Ship `phase-fx-text-effects-mount-*`; author **906**; capture; commit; render.
6. `make verify-full` + render; update §V.7 matrix (905 ✅, 906 ✅) and §VII (split recorded).

*End — Rev 2. Two non-negotiables: the recon overturned "it's just an .md" — there is a mount program first; and confirm `SCHEMA_VERSION` stays 7 (furniture pattern) or escalate to §IX. The primitives are real; the episode plumbing is what's missing, and the fixtures are what finally guard it.*
