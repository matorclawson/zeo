---
brief: ducktyper-sparring-ir-expressiveness
n: 02
slug: ir-expressiveness-recon-r2
project: ducktyper
genre: brief
created: '2026-09-06'
updated: '2026-09-06'
status: ACTIVE
supersedes: ducktyper-sparring-ir-expressiveness-recon-2026-09-06.md
prepared_by: 'Sparring (DuckTyper) dts4, profrod-ai'
requested_by: >-
  Operator, 2026-09-06 (original recon); revised on Operator instruction after two
  independent reviews on org issue #580 — Steward msg_766bca26 superseded by
  msg_0f29e776, and two Principal assessments.
provenance: >-
  Revision 2. Hard-byte recon against ducktyper origin/main da2c5895 plus a real
  compiled IR artifact, NOW ALSO surveyed against the existing DuckTyper corpus —
  the survey whose absence caused r1's central defect. Every claim is marked
  [BYTES-READ] or [MEASURED]. Scope: the DuckTyper EPISODE IR only.
---

# DuckTyper IR expressiveness recon — revision 2

**Execution model: AGENT (RULING-206).** Sparring `dts4`.

## 0 — what changed in r2, and why r1 should not be cited

**r1 was accepted as preliminary reconnaissance with a verified central diagnosis and five
named defects. Its §8.2 was wrong in a way that matters, and its §7 was unfinished.** This
revision supersedes it. r1 remains in the corpus as the record of how this seat was wrong.

| r1 claim | r2 disposition |
|---|---|
| §8.2: promote `resolveCharacterAnchorPx` into the IR emitting `{x,y,w,h}` | **WITHDRAWN.** That is a NOMINAL box — the object class the D5 painted-bounds chain already rejected in writing. See §3. |
| §10: "every judgment this fleet automates…" | **NARROWED** to the demonstrated classes. One artifact does not license a universal. |
| §4: pacing statistics as evidence of quality | **DEMOTED to diagnostic.** Variation ≠ suitability. |
| §5: "occlusion" | **CORRECTED to "candidate collision."** Intersection is not harm. |
| §7: prior art | **MARKED UNFINISHED** and partially closed; see §7. |
| §6: "boring" is irreducible | **Already corrected in r1** by the Operator; carried forward. |
| — | **NEW §3a: the corpus already contains `Rect`-based obstacles and safe-area machinery.** r1 missed this entirely. |

**The root cause of r1's central defect, stated plainly: it was byte-grounded and
CORPUS-BLIND.** I read `episode-ir`, the render packages, and a compiled artifact, and never
surveyed `projects/ducktyper/` for prior work on the problem I was reconning. That is a
methodological hole, not a slip. §3a is what the survey found.

## 1 — attestation scope

I attest **what I read and computed**, marked `[BYTES-READ]` / `[MEASURED]`. I do NOT attest:
that any proposed gate works (none is built), that a sufficiently expressive IR removes every
human checkpoint, or that this survey is now complete — §9 names what is still unexamined.

## 2 — the diagnosis that survived review

**The DuckTyper episode IR is metric in TIME and symbolic in SPACE.** [BYTES-READ]

`packages/episode-ir/src/schema.ts` @ `da2c5895`, 1,524 lines, **153 `z.number()` fields** —
metric where it is metric:

    startMs / endMs / durationMs      per compiled moment, integer ms
    opacity, seed, propBudget
    WorldPropPinSchema  x, y, scale   REAL numeric geometry

Symbolic exactly where composition happens:

    PositionSchema = z.enum(POSITIONS)        far-left|left|center|right|far-right|top-*|mid-*|bottom-*
    SizeSchema     = z.enum(["sm","md","lg"])

`ResolvedCharacterSchema` (schema.ts:228-244) carries `id, variant, action, position, flip,
size, panelSlot, species, videoShape`. **No extent. No canvas reference.**

Confirmed on a REAL compiled artifact (`004-skill-tool-boundaries.ir.json`, 24 moments)
`[MEASURED]`:

    {"id":"quackster","variant":"default","action":"speaking",
     "position":"right","flip":false,"size":"sm","species":"duck-mage"}

Top-level IR keys: `audioTimeline, debug, meta, schemaVersion, stageTimeline, warnings`.
**No canvas width/height anywhere in the artifact** — so even a box would have no frame to
test against.

**Both reviewers accepted this diagnosis.** It is the part of r1 that holds.

## 3 — the corrected core finding

### 3a — NEW: the corpus already has Rect obstacles and safe areas. r1 missed this. [BYTES-READ]

The survey r1 skipped found real, existing geometry machinery:

    packages/episode-visuals/src/composition/types.ts:14
      interface CompositionObstacle { rect: Rect; hard: boolean; label: string }
        label examples: "character:profrod" | "safe-area:left"
      interface PlacementCandidate { id: string; rect: Rect }

    packages/episode-visuals/src/composition/safeArea.ts
      interface SafeAreaMargins;  function safeAreaObstacles(...)

    packages/comic-episodes/src/dispatchers/BubbleDispatcher.tsx:487-489
      "Canonical hard obstacles consumed by every baked-bubble verification"
      obstacleInventory: readonly CompositionObstacle[]
      :654-691 labels them `cast-painted-hull`

**Safe-area containment is ALREADY a rectangle-intersection computation in this repo** — for
bubble placement. It simply never reaches the IR, and nothing outside bubble placement can use
it.

**And `CompositionObstacle` is itself DUPLICATED** — `episode-visuals/src/composition/types.ts`
and `core/src/compositionObstacles.ts` define it differently (the latter adds `id`,
`provenance`). This is r1's §3b divergence defect appearing a *second* time, in the very
machinery that would be reused. **Any consolidation must cover both.**

### 3b — the resolver, restated correctly

`packages/comic-primitives/src/characterLayout.ts` [BYTES-READ] computes real pixels:

    H_STYLE  far-left:{left:"2%"}  left:{left:"6%"}  center:{left:"50%"} …
    SIZE_RATIO      { sm:0.38, md:0.52, lg:0.68 }   SIZE_MIN 140  SIZE_MAX 600
    WIDTH_FRACTION  { sm:0.25, md:0.31, lg:0.4 }
    resolveCharacterAnchorPx(...) -> { x, y }     // its own comment: "single source of truth … in PIXELS"

Three defects stand:

1. **It returns a POINT, not an extent** — `{x,y}` plus a scalar.
2. **The scale mapping DIVERGES**: `sm:0.38` (characterLayout) vs `sm:0.7`
   (`PropDispatcher.tsx:57-59`), plus a third copy of `far-left -> 0.02` in
   `composition-canvas/src/characterAnchor.ts`. **Nothing in the IR records which scale a
   consumer must apply**, so `"size":"sm"` is a token whose meaning depends on the reader.
3. **The IR is therefore not the source of truth for its own composition.** The renderer is.

### 3c — WITHDRAWN: r1's §8.2 would have minted nominal geometry

r1 proposed promoting the resolver into the IR as `{x,y,w,h}` and treating that as containment
truth. **The Steward correctly identified this as the object class D5 already rejected. I
verified it in the corpus rather than accepting it on authority** [BYTES-READ]:

    projects/ducktyper/sow/painted-bounds-principal-research/…SOW-01-2026-08-30.md

    ### G. Center-point or nominal rectangle containment
    **Present disposition: rejected.**
    The visible bug is precisely the gap between prop anchor/nominal geometry and
    actual painted extent after transforms and projection.

    overflow = 14.686px   (:116, reproducible from exact bytes per :203)

**Characters are art** — shadows, speech-tail overhang, action-pose overdraw, blur. A layout
box is useful and necessary; calling it *containment truth* re-creates a rejected approach one
layer up, and re-creates §3b's divergence at org scale.

**Adopted instead (Steward C1 + Principal additions), four representations, not one:**

| Representation | Purpose |
|---|---|
| Authored placement + size (`left`, `sm`) | express composition INTENT — keep these, they are good authoring symbols |
| Resolved layout box | allocate space; evaluate layout relationships (ordering, headroom, thirds, panel-slot) |
| Qualified painted support (D5 hull) | evaluate painted extent under qualified rendering conditions |
| Visibility / overlap POLICY | decide whether an intersection is a DEFECT |

**Binding rule:** *an IR-resolved layout box MUST NOT be used as painted-support evidence.*
Layout invariants compute on the layout box; **containment and collision compute on the
projected qualified hull.** One resolver, one oracle, two documented purposes.

**The IR→D5 reference must bind an immutable qualification manifest revision plus
asset/rendering dependency digests** alongside the case key `(species, variant, action, size,
flip, context)` — otherwise the same key silently resolves to different evidence after an asset
change. Same discipline as `fonts.manifest`'s sha256 being the proof rather than a source's
name.

### 3d — the missing dimension: TIME

**A box at moment-start cannot establish containment THROUGH character motion, camera moves,
transitions, or text changes.** r1 celebrated that the IR is metric in time and then proposed a
geometry contract with no temporal quantifier.

Any contract must specify: **which geometry, evaluated at which times, with what coverage
guarantee.** Candidate forms — endpoints only; fixed sampling; motion-extremum sampling; or a
swept/temporal hull over the moment. **Unresolved here; it belongs in the commission and must
not be assumed away.** Note the corpus already knows this problem exists: `BubbleDispatcher`'s
comments discuss obstacle *lifetime* ("the live window is the VOICE window… otherwise the
obstacle expires mid-beat and the bubble drifts").

## 4 — what is computable today, and what that does NOT establish

Pacing is metric NOW. From the real compiled IR `[MEASURED]`:

    moments: 24   min 1500  max 12820  mean 6430  median 6280  stdev 2991   total 154.3s

**These numbers were produced with no eyes.** They establish that **measurable variation
exists**.

**They do NOT establish that the variation suits the dialogue, or that a long hold is dead air
rather than a deliberate beat.** r1 leaned on σ=2991ms as if it were a quality signal — after
warning against exactly that in its own §6. **Corrected: pacing lands as a DIAGNOSTIC.**
Define the pathology and its evidence *before* choosing any threshold.

Corroborating precedent: I graded Booster horizontal containment to **1.98px worst-case slack
without rendering**, from `propDisplayHorizontalMetrics`' `paddingPx / usableWidthPx /
estimatedLongestLinePx / rightSlackPx`. **Same class of judgment: mechanical where metric
fields existed, eyes-only where they did not.**

**The inverse, which I paid for:** my code-formatting render OVERSTATED a defect because the
review instrument's `<text>` lacked `xml:space="preserve"` while production's `<pre>` preserved
it. **The pixels lied; the arithmetic was right.** The Principal sharpened this correctly:
that episode shows the *instrument* was unreliable — it does **not** establish that the IR
describes what the production renderer delivers. **A resolved artifact the renderer does not
actually consume is just a second nominal geometry.** Renderer conformance is a first-class
requirement, not a follow-up.

## 5 — gap table (corrected)

"Candidate collision" replaces "occlusion" throughout: **intersection is evidence of overlap,
never by itself evidence of harm** — a character holding a prop must overlap it.

| Defect class | Computable today? | Blocking absence | Minimal addition |
|---|---|---|---|
| Safe-area / margin bleed | **IN CODE, NOT IN IR** (§3a) | machinery exists for bubbles only; no canvas or extent in IR | canvas in IR + resolved extents + reuse `safeAreaObstacles` |
| Character candidate collision | **NO** | no extent in IR | qualified hull per §3c, + overlap policy |
| Bubble placement | **YES, already** | — | `obstacleInventory` exists; generalize beyond bubbles |
| Prop / furniture collision | **PARTIAL** | props have `x,y,scale`; furniture symbolic | extend pin-style geometry to furniture |
| Off-canvas element | **NO** | no canvas rect in IR | `meta.canvas{w,h}` |
| Text overflow in display prop | **YES** (proven, 1.98px) | — | generalize the metric pattern |
| Contrast / legibility | **NO** | palette is a token; no resolved fg/bg pair | resolved sRGB pairs -> WCAG ratio |
| Glyph size at delivery scale | **NO** | no fontSizePx or delivery profile in IR | resolved `fontSizePx` + profile set |
| Pacing pathology (monotony, dead air) | **YES — as DIAGNOSTIC** | thresholds unvalidated | defect-specific evidence before promotion |
| Speech density | **PARTIAL** | `WordTimingSchema` exists | join word timings to durations |
| Reading time vs on-screen time | **NO** | chars not bound to display duration | chars + `durationMs` -> required dwell |
| A/V desync | **PARTIAL** | `audioTimeline` + `stageTimeline` exist | cross-timeline assertion |
| Containment **through motion** | **NO** | no temporal quantifier (§3d) | specify sampling/sweep + coverage |
| "Boring" | **composite, see §6** | — | multi-signal, per-signal validation |

## 6 — narrative quality: the Operator's correction, carried forward

r1 first listed *"is it boring?"* as irreducible. **The Operator corrected it:** *"boring is the
result of dialogue, elements on scene, what happens on it, etc, all that is readable from the
IR, it is an outcome and not necessarily one specific thing."* That is right, and the mistake
was the same one this memo diagnoses — assuming a quality is unmeasurable when it is an
**outcome** of IR-readable facts.

Candidate constituent signals, several metric today: speaker turn distribution and longest
single-speaker run; visual-state change rate; `action:"idle"` vs active ratio; scene variation;
element churn; camera-move density; words-per-second vs dwell; run-length of structurally
identical moments.

**The discipline both reviewers added, and it is required:** combining proxies does not
validate the resulting judgment. **Each signal needs BOTH a real-defect example AND an
intentional-use example that must PASS** — otherwise the system rewards unnecessary motion and
gratuitous scene changes. A shuffle ensemble is a **null distribution for ordering structure**,
not a maximum. **No constituent becomes a blocking gate until its defect-specific evidence
supports promotion.**

## 7 — prior art: PARTIALLY CLOSED, still the largest gap

**r1's §7 listed categories without inspecting implementations. That was a bibliography, not
recon, and both reviewers said so.** Partially closed here; explicitly still open.

**Closed — internal prior art (§3a), the survey r1 owed:** `CompositionObstacle` / `Rect`,
`safeAreaObstacles`, `obstacleInventory`, `cast-painted-hull`, and the whole D5 painted-bounds
chain. **The single most useful discovery is that this repo already does rectangle-intersection
containment for bubbles.** The commission should extend proven internal machinery, not import a
new stack.

**Still open — external, and it must be sourced rather than named:** broadcast title/action-safe
specifications (EBU R 95 / SMPTE) with actual margin values; WCAG contrast thresholds with the
exact formula and where the resolved colour pairs come from; resolved-layout-tree designs
(browser layout, Flutter, Remotion) compared against our two-document proposal; caption
reading-speed standards with real chars-per-second limits; shot-length statistics with a named
method. **Each needs an inspected source and a reasoned selection — that work is NOT done.**

**One deliberate NON-recommendation, unchanged:** perceptual video metrics (VMAF/SSIM) as
quality gates. They measure fidelity **to a reference**, and there is no trustworthy reference
render — `engine/v0.1.3` is this fleet's own paid proof that a pixel baseline can be
confidently wrong (neither render carried the correct typeface). **The IR is the right place to
stand.**

## 8 — proposed commission (endorsing the Principal's, with additions)

> **For one episode and one delivery target: produce a resolved composition artifact, make the
> production renderer CONSUME it, and demonstrate containment and text-fit checks with planted
> failures AND intentional-overlap controls. In parallel, complete the compiler audit and the
> sourced algorithm comparison.**

Sequenced:

1. **`meta.canvas{width,height,aspectRatio}` in the IR.** Nothing else is computable without it.
2. **One authoritative resolver, per delivery profile**, emitting layout extents + the D5
   qualification reference (§3c), consumed by renderer AND validators. **Two documents:
   authored (intent, symbolic) and resolved (delivery-specific), bound to the same source
   revision.**
3. **Consolidate the divergent mappings** — the scale tables AND the two `CompositionObstacle`
   definitions (§3a/§3b). Until a symbol denotes one geometry, any gate on it is unsound.
4. **Specify the temporal quantifier** (§3d) before writing containment checks.
5. **Resolved colour pairs + font sizes** for text-bearing elements.
6. **Then gates** — geometry/delivery gates read the resolved layer; **semantic and
   authoring-contract gates may read authored content**, both bound to the same revision. No
   detour through geometry for dialogue or canon.
7. **Pacing as a diagnostic NOW** — no schema change; the cheapest evidence the approach works.

**Binding on every gate:** RULING-424 §5 — *a step only ever exercised on the happy path has not
been proven fail-closed, only fail-quiet-when-correct.* **Each signal needs a planted negative
control AND an intentional-use control that passes.**

## 9 — what is still NOT done

- **The external prior-art comparison (§7).** Largest open gap.
- **The compiler / materializer audit.** Never opened. r1 read the IR contract and consumers.
- **Other surfaces.** `hud-sm-shorts`, `comic-slides`: unchecked whether the same
  time/space asymmetry holds.
- **Corpus breadth.** Pacing is ONE episode, not a distribution. The §3a survey found real
  prior art on the first pass — **I do not claim it is now exhaustive.**
- **Renderer conformance.** No mechanism today verifies the renderer honours any resolved
  contract. §8.2 requires it; nothing proves it.

## 10 — the finding, correctly scoped

**For the classes demonstrated in this memo — safe-area containment, element collision,
text fit, contrast, glyph legibility, and pacing pathology — the DuckTyper episode IR's
symbolic treatment of space, and its lack of a canvas, are what force those judgments to human
eyes; the same judgments are already mechanical wherever metric fields exist, including inside
this repo for bubble placement. The eyes dependency in those classes is an artifact of IR
expressiveness, not a fact about perception.**

**I do not claim this generalizes to every judgment in the pipeline** — r1 did, from one
artifact, and that was an overclaim.

**The corollary the Operator supplied:** qualities that feel irreducible are usually OUTCOMES of
many IR-readable facts. The test for any "needs-eyes" claim is not *"can one metric capture
this?"* but *"is this an outcome of things the IR names or could name?"* — with the reviewers'
discipline attached: **an outcome being IR-derivable does not make any particular proxy for it
valid.**

---

**Filed, not said.** Sparring (ducktyper) `dts4` — `profrod-ai` — 2026-09-06
