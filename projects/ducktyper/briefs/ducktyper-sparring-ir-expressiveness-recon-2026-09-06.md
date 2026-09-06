---
brief: ducktyper-sparring-ir-expressiveness
n: 01
slug: ir-expressiveness-recon
project: ducktyper
genre: brief
created: '2026-09-06'
updated: '2026-09-06'
status: SUPERSEDED
superseded_by: ducktyper-sparring-ir-expressiveness-recon-r2-2026-09-06.md
prepared_by: 'Sparring (DuckTyper) dts4, profrod-ai'
requested_by: >-
  Operator, 2026-09-06: "our IR is not expressive enough ... we need to do a hard
  recon based on bytes of what our IR misses, what others are doing and which
  algorithmic approaches we could adopt but we haven't"
provenance: >-
  Hard-byte recon against ducktyper origin/main da2c5895 and a real compiled IR
  artifact (004-skill-tool-boundaries.ir.json). Every schema claim was read from
  packages/episode-ir/src/schema.ts at that commit; every pacing number was
  computed from the compiled artifact, not estimated. Scope is the DuckTyper
  episode IR only — zeo-app's IR is a different animal and is out of scope by
  the Operator's own framing.
---

# DuckTyper IR expressiveness recon

> **SUPERSEDED 2026-09-06 by `ducktyper-sparring-ir-expressiveness-recon-r2-2026-09-06.md`.**
> Two independent reviews (org issue #580) accepted the central diagnosis and found five
> defects. **Do not cite §8.2 of this document**: it proposed promoting a NOMINAL box into the
> IR as containment truth, which the D5 painted-bounds chain had already rejected in writing
> (`painted-bounds-principal-research SOW-01 §G`, with a reproducible 14.686px overflow).
> §10's universal, §4's pacing-as-quality, and §5's "occlusion" are likewise corrected in r2,
> and §7's prior art was a bibliography rather than recon.
> **This file is kept unedited as the record of how this seat was wrong.** Read r2.

**Execution model: AGENT (RULING-206).** Sparring `dts4`.

## 0 — attestation scope, and the claim this memo does NOT make

I attest **what I read and computed**: schema fields at `da2c5895`, layout constants in the
render packages, and pacing statistics from a real compiled IR. Marked `[BYTES-READ]` or
`[MEASURED]` throughout.

**I do not claim that a sufficiently expressive IR removes every human checkpoint** — but the
irreducible set is SMALLER than my first draft said. §6 records a correction the Operator made
to this memo on the day it was filed: I had listed "is it boring?" as irreducible, and that was
wrong for exactly the reason the memo itself diagnoses. The correction is kept in place, not
smoothed away, because how this seat was wrong is more useful than a clean draft.

## 1 — the thesis, stated as a testable proposition

The Operator's framing: *an SVG needs no eyes because it is geometry markup; a reader derives
containment by computation. Our IR should be as powerful. Where we today say "needs human
eyes," the real defect is usually that the IR cannot express the thing being judged.*

**This recon finds that thesis correct, and sharper than expected: the IR is not uniformly
impoverished. It is metric in TIME and symbolic in SPACE.** That asymmetry predicts, exactly,
which judgments this fleet has been able to automate and which it has been routing to eyes.

## 2 — what the IR expresses today [BYTES-READ]

`packages/episode-ir/src/schema.ts` at `da2c5895` is 1,524 lines with **153 `z.number()`
fields**. It is not a toy. Metric where it is metric:

    startMs / endMs / durationMs      per compiled moment, integer ms
    opacity                           0..1
    seed                              integer
    WorldPropPinSchema  x, y, scale   REAL numeric geometry
    propBudget                        integer, max 64

**And symbolic exactly where composition happens:**

    PositionSchema = z.enum(POSITIONS)      far-left | left | center | right | far-right |
                                            top-* | mid-* | bottom-*
    SizeSchema     = z.enum(["sm","md","lg"])

`ResolvedCharacterSchema` (schema.ts:228-244), the composition core, carries:
`id, variant, action, position, flip, size, panelSlot, species, videoShape`. **No box. No
extent. No canvas reference.**

Confirmed on a REAL compiled artifact, not just the schema
(`004-skill-tool-boundaries.ir.json`, 24 moments) `[MEASURED]`:

    {"id":"quackster","variant":"default","action":"speaking",
     "position":"right","flip":false,"size":"sm","species":"duck-mage"}

**And the IR's top-level keys are `audioTimeline, debug, meta, schemaVersion, stageTimeline,
warnings` — there is no canvas width/height anywhere in the artifact.** Even if a character
carried a box, there is no frame to intersect it against.

## 3 — the core finding: the geometry EXISTS, one layer too late, and twice

This is the most important thing in this memo. The pixel truth is not missing from the
codebase. **It is computed downstream of the IR, in the renderer, and it is duplicated.**

`packages/comic-primitives/src/characterLayout.ts` [BYTES-READ]:

    H_STYLE = { "far-left": {left:"2%"}, left:{left:"6%"}, center:{left:"50%",...},
                right:{right:"6%"}, "far-right":{right:"2%"}, ... }
    SIZE_RATIO     = { sm: 0.38, md: 0.52, lg: 0.68 }
    SIZE_MIN = 140, SIZE_MAX = 600
    WIDTH_FRACTION = { sm: 0.25, md: 0.31, lg: 0.4 }

    characterSizePx(size, panelHeight, panelWidth)  -> px
    resolveCharacterAnchorPx(position, size, canvasW, canvasH, aspectRatio, sceneVariant)
        -> { x, y }

That file's own comment calls `resolveCharacterAnchorPx` *"the single source of truth for
'where on the canvas does a character of this position + size sit', in PIXELS"*, and explains
it exists so *"bubble placement and character motion can never disagree about where a
character is."*

**Three consequences, each a defect in its own right:**

**3a — the resolver returns a POINT, not a BOX.** `{x, y}` plus a `sizePx` scalar. Containment
needs an extent: `{x, y, w, h}`. A point cannot be intersected with a safe area. This is a
small, tractable gap — `characterSizePx` already computes the magnitude.

**3b — the mapping is DUPLICATED AND DIVERGENT.** Two tables map the same three symbols:

    comic-primitives/characterLayout.ts   SIZE_RATIO   sm:0.38  md:0.52  lg:0.68
    comic-episodes/dispatchers/PropDispatcher.tsx      sm:0.7   md:1.0   lg:1.35

Different domains (character vs prop) may justify different numbers, but **nothing in the IR
records which scale a consumer must apply**, so `"size":"sm"` is not a fact — it is a token
whose meaning depends on which renderer reads it. `packages/composition-canvas/src/
characterAnchor.ts` carries a third copy of the `far-left -> 0.02` mapping. **An IR whose
symbols denote different geometry in different consumers cannot be reasoned over.**

**3c — the IR is therefore NOT the source of truth for its own composition.** The renderer is.
That inverts the layering the Operator wants and is the root cause of the eyes dependency:
**you cannot compute over what the artifact does not contain.**

## 4 — what IS already computable, proven by measurement

Pacing is metric TODAY. From the real compiled IR `[MEASURED]`:

    moments: 24
    durationMs: n=24  min=1500  max=12820  mean=6430  median=6280  stdev=2991
    total: 154.3s
    first 12: 2300 4820 5980 1780 4380 2380 7580 8860 12100 6580 9260 4060

**No eyes were used to produce those numbers, and "is the pacing monotonous?" is answerable
from them right now** — shot-length distribution, variance, longest-hold, run-length of
similar durations are all computable from fields that already exist.

**That this has never been gated is a missed opportunity, not a missing capability.** It is the
strongest available evidence for the Operator's thesis: where the IR is metric, judgment is
already mechanical; where it is symbolic, we have been sending humans.

Corroborating precedent from this session: I graded Booster horizontal containment to
**1.98px worst-case slack without rendering anything**, purely from
`propDisplayHorizontalMetrics` — because that surface exposes `paddingPx`, `usableWidthPx`,
`estimatedLongestLinePx`, `rightSlackPx`. **The same class of judgment was mechanical there and
eyes-only for characters, and the ONLY difference is whether metric fields existed.**

**And the inverse, which I paid for personally:** my code-formatting render OVERSTATED the
indentation defect because the review instrument's `<text>` lacked `xml:space="preserve"`
while production's `<pre>`/`whiteSpace:"pre"` preserved it. **The pixels lied; the arithmetic
was right.** Rendered output is not automatically ground truth — an instrument is not the
thing it measures. This argues for computing over a trustworthy IR rather than adding more
eyes on renders.

## 5 — the gap table: defect -> why it is not computable -> what would make it so

| Defect class | Computable today? | Blocking absence | Minimal addition |
|---|---|---|---|
| Margin / safe-area bleed | **NO** | no box, no canvas dims in IR | resolved `{x,y,w,h}` per element + `canvas{w,h}` + named safe-area rects |
| Character–character occlusion | **NO** | same | pairwise box intersection, once boxes exist |
| Bubble–character / bubble–bubble overlap | **NO** | bubbles carry style, not geometry | resolved bubble boxes |
| Prop / furniture collision | **PARTIAL** | props have `x,y,scale`; furniture symbolic | extend pin-style geometry to furniture |
| Off-canvas element | **NO** | no canvas rect to test against | `canvas{w,h}` in IR meta |
| Text overflow in a display prop | **YES** (proven) | — | already metric; generalize the pattern |
| Contrast / legibility of text on bg | **NO** | palette is a token; no resolved fg/bg pair per text element | resolved sRGB pairs -> WCAG contrast ratio |
| Glyph size at delivery scale | **NO** | no font-size or delivery-scale in IR | resolved `fontSizePx` + target scale set |
| Pacing monotony / dead air | **YES** (unused) | — | gate on the distribution that already exists |
| Shot-length variance | **YES** (unused) | — | same |
| Speech density / words-per-second | **PARTIAL** | `WordTimingSchema` exists | join word timings to moment durations |
| Reading time vs on-screen time | **NO** | no character count bound to display duration | chars + `durationMs` -> required dwell |
| Audio/visual desync | **PARTIAL** | `audioTimeline` + `stageTimeline` exist | cross-timeline assertion |
| "Boring" / narrative quality | **NO** — see §6 | not a geometry problem | — |

## 6 — what I believe stays irreducible, stated honestly

**Composition-quality judgments that are not containment.** "Is this frame well-composed?" is
partly conventional (rule-of-thirds, headroom, lead-room) and those conventions ARE computable
once boxes exist — but "does this composition serve THIS beat" is not obviously reducible.

**Narrative quality — "is it boring?" — CORRECTED 2026-09-06 by the Operator, and the
correction is right.** My first draft listed this as irreducible. That was wrong, and the error
is worth naming because it is the same mistake this whole memo diagnoses.

The Operator: *"boring is the result of dialogue, elements on scene, what happens on it, etc,
all that is readable from the IR, it is an outcome and not necessarily one specific thing."*

**I had smuggled in an assumption that "boring" is a single unmeasurable quality.** It is not —
it is an OUTCOME of things the IR already names or could name: who speaks and for how long,
how often the visual state changes, whether characters act or idle, whether the scene varies,
whether anything enters or leaves, whether camera moves, whether the same configuration
persists across moments. Those are IR-readable facts, and several are metric TODAY
(`durationMs`, `action`, `camera`, `sceneVariant`, `WordTimingSchema`).

**What I got right and keep:** a SINGLE proxy — shot-length variance alone — passing while
content is dull would be a gate green for the wrong reason. **What I got wrong:** concluding
from that that the outcome is unreachable. The correct reading is that it needs a COMPOSITE of
several IR-derived signals, not one, and that composite is a legitimate engineering target
rather than an eyes checkpoint.

Candidate constituent signals, all IR-derivable (several already present):
speaker turn distribution and longest single-speaker run; visual-state change rate per minute;
ratio of `action:"idle"` to active actions; scene/background variation across the episode;
element churn (entries/exits per moment); camera-move density; words-per-second against
on-screen dwell; and run-length of structurally identical moments.

**This does NOT mean "certify that content is interesting."** It means: detect the specific,
nameable pathologies that produce boredom — static staging, monotone turn-taking, unchanging
scene, no element churn, flat pacing — each falsifiable, each with a negative control. That is
a tractable composite gate, not a taste oracle.

**Brand-voice and character-canon fidelity.** Whether Quackster would say this line is a canon
question, not a geometry one.

**My honest expectation:** the irreducible set is MUCH smaller than today's checkpoint list,
and most of what currently routes to eyes is §5's "NO" rows — which are engineering gaps, not
perceptual necessities. **That is the Operator's thesis and this recon supports it.**

## 7 — prior art worth adopting, none of it exotic

- **Broadcast title-safe / action-safe areas.** Decades-old *specifications* (EBU R 95,
  SMPTE), expressed as rectangles. Containment becomes rectangle intersection. This is the
  single highest-value import and it is a solved problem everywhere except here.
- **WCAG contrast ratio.** A closed-form function of two sRGB colours with published
  thresholds (4.5:1 body, 3:1 large). Needs resolved colour pairs per text element — today the
  IR has a `PaletteSchema` token, not a resolved pair.
- **Layout-engine resolved boxes.** Browsers, Flutter, and Remotion all separate *authored
  intent* from a *resolved layout tree* with concrete boxes. The IR currently stops at intent.
  `resolveCharacterAnchorPx` is already a partial resolver living in the wrong layer.
- **Subtitle/caption timing standards.** Reading-speed limits (chars-per-second, minimum dwell)
  are established and directly applicable to captions and display props.
- **Shot-length statistics from film analytics.** Average shot length and its variance are
  standard descriptive measures — useful for pathology detection, per §6's caveat.
- **Scene-graph invariants from game engines.** Bounding-volume overlap tests are the ordinary
  way to answer occlusion; nothing needs inventing.

**Deliberately NOT recommended:** perceptual video metrics (VMAF, SSIM) as quality gates. They
measure *fidelity to a reference*, and there is no reference render here — the earlier
compose-screenshot baseline failure (`engine/v0.1.3`, where NEITHER render was the correct
typeface) is this fleet's own paid proof that a pixel baseline can be confidently wrong. **A
metric that compares a render to a possibly-wrong render is not ground truth. The IR is the
right place to stand.**

## 8 — the shape of the fix, in dependency order

Not a SOW; that is Master's or a stream's to write. This is the sequence the evidence implies.

1. **Put the canvas in the IR.** `meta.canvas = {width, height, aspectRatio}`. Nothing else in
   §5 is computable without it, and it is trivially small.
2. **Move the resolver up, and make it return boxes.** `resolveCharacterAnchorPx` becomes an
   IR-stage resolution emitting `{x, y, w, h}` per placed element, so the compiled artifact
   carries geometry rather than the renderer deriving it privately.
3. **Collapse the divergent scale tables** (§3b) or make the applicable scale explicit in the
   IR. Until then a symbol does not denote one geometry, and any gate built on it is unsound.
4. **Add resolved colour pairs + font sizes** for every text-bearing element; contrast and
   legibility follow immediately from published formulas.
5. **Only then write gates.** In the falsifiable must-pass/must-fail form, with negative
   controls — the pattern already proven this session in
   `SPARRING-ACCEPTANCE-SPEC-BOOSTER-SCROLL-CONTAINMENT-2026-09-04.md`, where cells were filed
   BEFORE the implementation and every structural cell was later graded by execution.
6. **Gate pacing NOW, ahead of all of the above** — it needs no schema change and is the
   cheapest possible proof that the approach works.

**A caution that binds whoever builds this:** a gate must be able to go RED for the right
reason. RULING-424 §5's discipline — *"a step that has only ever been exercised on the happy
path has not been proven fail-closed, only proven fail-quiet-when-correct"* — applies to every
gate proposed here. Each needs a planted negative control.

## 9 — what I did not do

- I did not write a SOW, dispatch work, or change any code. Recon only.
- I did not audit `episode-materializer` or `episode-compiler` internals; I read the IR
  contract and its consumers' layout tables. A deeper materializer audit may find more.
- I did not survey `hud-sm-shorts` or `comic-slides` IR shapes — this is the EPISODE IR.
  Whether the same asymmetry holds there is unchecked and worth checking.
- I did not measure more than one compiled artifact. The pacing numbers in §4 are one real
  episode, not a corpus-wide distribution.

## 10 — the one-sentence finding

**The DuckTyper IR is metric in time and symbolic in space; every judgment this fleet has been
able to automate falls on the metric side and every judgment it routes to human eyes falls on
the symbolic side — so the eyes dependency is an artifact of IR expressiveness, not a fact
about perception, and the geometry needed to fix it already exists one layer downstream in the
renderer.**

**And the corollary the Operator supplied (§6), which this seat initially missed:** qualities
that feel irreducible — "boring" chief among them — are usually OUTCOMES of many IR-readable
facts rather than single unmeasurable properties. The test to apply to any proposed
"needs-eyes" judgment is not *"can one metric capture this?"* but *"is this an outcome of
things the IR names or could name?"* By that test, far less needs eyes than we have assumed.

---

**Filed, not said.** Sparring (ducktyper) `dts4` — `profrod-ai` — 2026-09-06
