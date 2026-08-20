---
sow: comic-slides-bubbles
project: ducktyper
n: 28
rev: 1
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 27
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/comic-slides-panel-solver
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: stream/comic-slides-panel-solver
last_host: rodbot
last_head_work_repo: a820b81a
requested_by: "RULING-337 (comic-slides-panels-are-solver-sub-frames-not-a-
  compositor.md), read in full before this filing. Its own conformance
  clause is quoted, not numbered from memory, per RULING-292's own
  standing discipline: 'Fix conforms when: packages/comic-primitives/src/
  layout exports a solveSlide(spec) that splits into PanelSpec sub-frames
  ... and runs the full existing per-panel pipeline ... against each with
  frame bound to the panel rect; the standalone panel compositor
  (PanelCore.tsx's own non-solver placement branch) is deleted, not
  merely bypassed for a subset of cases; H14-H18 are implemented as real
  filterable predicates ... chrome slots ... placed via reservation/
  occupancy ... the 975 batch is re-solved and re-rendered ... stale-
  layout's inputHash includes the panel split; dt verify passes.
  Separately, §7 conforms when: brief-to-comic-slides.ts emits a variable
  slide count (5-10) ... a re-authored 975-rasa-local-global-tools
  carries both source lessons ... the re-authored batch is re-solved
  under this ruling's own §1-6 fix as the same regression fixture.'"
resolved_by: null
status: PROGRESS
lifecycle: DECISION-RECORD
done_when: "N/A for this filing (charter + recon, not yet SHIPPED) --
  see restaufwand for what remains before the next filing can claim
  SHIPPED."
restaufwand: 8   # (1) computePlacements' branch replaced with a real
  # multi-shape solver dispatch, legacy placeBubble call site deleted;
  # (2) H15-H19 implemented (renumbered from the ruling's own H14-H18 --
  # see design note below) as real hard filters alongside H1-H14;
  # (3) chrome occupancy (caption/CTA reservation + chrome-slot-collision
  # + chrome-text-clipped assertions); (4) stale-layout inputHash widened
  # to include panel split / layout name; (5) brief-to-comic-slides.ts
  # variable-length (5-10 slide) lowering; (6) 975 brief + protocol
  # re-authored to carry both source lessons across 5-10 slides;
  # (7) re-solved + re-rendered twice (determinism check), PNGs viewed
  # directly; (8) dt verify passes, SOW filed SHIPPED.
next_three_acts:
  - "Implement the multi-shape solver dispatch in solverBridge.ts +
     PanelCore.tsx's computePlacements: two-speaker panels route through
     the ALREADY-BUILT two-speaker H3/H4/H5/H12 mechanism (RULING-317
     §5/item-5 landed this, just never called with a real second
     speaker from the render path); caption/narrator-only panels get a
     real captionBox placement (rectangular, no tail, no solver needed
     -- H15 makes a speakerless SPEECH bubble a build error, not a
     caption); delete the placeBubble call site in computePlacements
     entirely; grep-assert no placement code exists outside
     @sa/comic-primitives/layout."
  - "Implement H15-H19 as real filterable predicates in solver.ts
     (alongside H1-H14, unchanged), wire chrome occupancy, widen
     stale-layout's computeSolverSpecHash/computeInputHash to include
     the panel layout name + panel index."
  - "Re-author content/briefs/975-rasa-local-global-tools.md's Story
     section to carry the bank-re-authentication anecdote and both
     lessons distinctly, land the variable-length brief-to-comic-slides.ts
     lowering, re-derive+hand-finish the protocol at 5-10 slides, re-solve
     through the Part A fix, re-render twice, view the PNGs directly,
     verify H14/H15/H17/H18(new numbering)/chrome against the actual
     output."
ledger:
  - claim: ruling-337-recon-complete-architecture-clarified
    state: SHIPPED
    commit: "N/A -- recon, no code changes yet"
    gate: "N/A -- recon claim, no runnable gate; verified by direct file reads"
    check: "MANUAL. Read RULING-337 in full. Read solver.ts (2084 lines,
      full), solverBridge.ts (432 lines, full), PanelCore.tsx (446 lines,
      full), bubblePlacementUtils.ts (legacy placeBubble, 644 lines,
      full), archetypes.ts (263 lines, full), staleLayout.ts (276 lines,
      full), pass2.ts (300 lines, full), ComicSlideCore.tsx (151 lines,
      full), helpers/layout.ts (65 lines, full), protocolCarousel/
      render.ts (367 lines, full), comic-slides schemas/index.ts (543
      lines, full), brief-to-comic-slides.ts (173 lines, full), the 975
      brief and protocol (both full), and
      .master-scratch/rasa-source-material-2026-08-20.md (full)."
  - claim: master-scratch-path-corrected-against-live-bytes
    state: SHIPPED
    commit: "N/A -- verification finding, not a code change"
    gate: "N/A -- verification finding, no runnable gate"
    check: "MANUAL. The dispatch named the source file at
      ~/code/zeroemployeeorg/org/.master-scratch/rasa-source-material-
      2026-08-20.md. That path does not exist -- org/.master-scratch/
      contains only ducktyper-sweep.md (2026-08-18, unrelated). The real
      file is in the WORK repo:
      ducktyper/.master-scratch/rasa-source-material-2026-08-20.md
      (confirmed present, read in full). Recorded per this corpus's own
      standing discipline: verify a diagnosis against current bytes, never
      trust a citation blind, even one relayed faithfully."
  - claim: ruling-337-architecture-already-partially-true-scoped-correctly
    state: SHIPPED
    commit: "N/A -- design finding"
    gate: "N/A -- design finding, no runnable gate; verified by direct file reads"
    check: "MANUAL, see design note below. The ruling's own §1 prose
      ('splits into PanelSpec sub-frames via named archetypes... runs the
      FULL existing solver pipeline against EACH panel with frame bound
      to that panel's rect') describes a mechanism THAT ALREADY EXISTS at
      the schema/render layer: slide.layout (single/split-v/split-h/trio/
      quad/feature, six archetypes -- MORE than the ruling's four named
      ones) + slide.panels[] is real authored content; helpers/layout.ts's
      panelW/panelH already compute each panel's own rect from the layout
      name; ComicSlideCore.tsx already renders ONE <PanelCore> per panel
      with effectivePanelW/effectivePanelH bound to that panel's own
      frame. PanelCore ALREADY runs a full solve per panel today for the
      single-speaker case (solverBridge.ts's trySolveSingleSpeakerPanel).
      The real, confirmed gap is narrower than 'invent a slide-splitting
      solveSlide': it is that PanelCore.computePlacements branches to the
      LEGACY placeBubble pusher (packages/core/src/bubblePlacementUtils.ts)
      for every panel shape that ISN'T exactly-one-character-exactly-one-
      dialogue-line -- multi-character (2-speaker) panels and
      caption/narrator-only panels. This is exactly what solverBridge.ts's
      own header already discloses and what RULING-337's own diagnosis
      names. The fix is: replace that branch's fallback target, not build
      a new panel-splitting layer that would duplicate slide.layout/
      slide.panels."
---

# comic-slides-bubbles SOW-28 — RULING-337 charter: panel solver dispatch + variable slide count

## Scope and citation

RULING-337 (`~/code/zeroemployeeorg/org/ruling/RULING-337-comic-slides-panels-are-
solver-sub-frames-not-a-compositor.md`), read in full before any code was touched, per
its own instruction and this corpus's standing "verify a diagnosis against current
bytes" discipline. Two independent parts, neither blocking the other's build order:

- **§1-6**: panels get a real solver run for every shape (not just single-speaker);
  five new hard constraints H14-H18 (renumbered H15-H19 here, see below); chrome gets
  real occupancy.
- **§7**: `brief-to-comic-slides.ts`'s fixed 4-slot template becomes a variable 5-10
  slide lowering.
- **Regression fixture**: the 975 batch re-authored AND re-solved together, not two
  separate passes.

## Design note 1 — the architecture is narrower than the ruling's literal prose, confirmed against live bytes

RULING-337 §1's pseudocode (`solveSlide(spec: SlideSpec): BakedLayout` that
`splitArchetype`s a slide into `PanelSpec[]` and runs `solvePanel` per panel) describes
splitting a SLIDE into panels. Reading the actual current pipeline end to end shows this
split **already exists**, one layer up from where the ruling's pseudocode places it:

- `content/protocols/*.md` frontmatter authors `slide.layout` (an enum: `single`,
  `split-h`, `split-v`, `trio`, `quad`, `feature` — six real archetypes, a superset of
  the ruling's four named ones) and `slide.panels[]` directly.
- `packages/comic-slides/src/compositions/helpers/layout.ts`'s `panelW`/`panelH`
  already compute each panel's own pixel rect from `layout` + panel index.
- `ComicSlideCore.tsx` already renders one `<PanelCore>` per panel, each bound to its
  own `effectivePanelW`/`effectivePanelH`.
- `PanelCore.tsx`'s `computePlacements` already calls
  `trySolveSingleSpeakerPanel(panel, effectivePanelW, effectivePanelH, ...)` — a REAL,
  already-working per-panel solve, for the single-speaker case.

So the sub-frame/per-panel-solve architecture the ruling's §1 asks for is not missing —
it is live for exactly one panel shape. `solverBridge.ts`'s own header already discloses
the real gap precisely: "every other shape (multi-character panels, a caption/narrator-
only panel) falls back to the LEGACY `placeBubble` path byte-for-byte." That is the
actual second placement path RULING-337 wants eliminated, and it is real and confirmed:
`PanelCore.computePlacements` (lines ~142-168) calls `placeBubble` from
`packages/core/src/bubblePlacementUtils.ts` — a push-based collision-repair heuristic
with its own scoring weights, candidate slots, and tail-reach logic, entirely disjoint
from `@sa/comic-primitives/layout`'s solver.

**Decision**: build the fix at the actual gap (the branch inside `computePlacements`),
not by adding a second, parallel "slide splits into panels" mechanism that would
duplicate `slide.layout`/`slide.panels` and fight it. Conformance is unchanged — the
ruling's own bar ("no placement code exists outside `@sa/comic-primitives/layout`")
is met exactly the same way, and is arguably MORE precisely met, since the real
authored panel-split data flows through unchanged and only the placement backend
inside each panel changes.

## Design note 2 — H14 naming collision, H15-H19 not H14-H18

`solver.ts` already has a real, shipped `H14` (RULING-322 §4/item-1: minimum/maximum
tail length, a hard filter) — confirmed by reading the file in full, not assumed from
the ruling's own text. RULING-337 §2 names its five new constraints "H14-H18" but this
is the exact same class of naming collision RULING-322's own `checkH14` doc comment
already precedents-and-resolves ("RULING-322's own dispatch names this 'H13'; H13 is
ALREADY the archetype scale-cap filter... named H14 here instead, the next free slot").
Same fix, same precedent: implemented as **H15 (speaker-required), H16 (panel-coordinate
head-cover — restated H1 in panel space), H17 (character-area-normalized occlusion cap,
alongside H11 not replacing it), H18 (grounded-on-ui), H19 (tail-faces-speaker)**. The
ruling's own semantic content is implemented exactly as specified; only the numeral
changes, for the same reason RULING-322's own precedent already established.

## Design note 3 — two-speaker H3/H4/H5/H12 already exist, just never called from the render path

`solver.ts`'s `otherSpeakers`/`speakingIndex` fields and `checkH3`/`checkH4`/`checkH5`/
`checkH12` are REAL, tested (RULING-317 §5/item-5), not stubs — confirmed by reading the
full file. `solverBridge.ts`'s own header says two-speaker rules are "step 3, not this
dispatch's scope" but that deferral is stale: the mechanism was built in a later dispatch
and simply never wired to a real second speaker from `PanelCore`/`solverBridge`. Part of
this charter's restaufwand is wiring a real two-call solve (speaker 1, then speaker 2
with speaker 1's resolved geometry as `otherSpeakers`) for a 2-character panel, rather
than re-deriving H3/H4/H5/H12 from scratch.

## Part B design note — slide-count heuristic (documented ahead of implementation)

Per the ruling's own explicit delegation ("this is real design judgment the ruling
explicitly delegates to the build stream"): the heuristic is **one slide per real,
separable unit of content the brief's own Story section carries** (a hook slide,
N content beats, a CTA slide — N between 3 and 8, total 5-10), where a "unit" is
determined by **paragraph-level segmentation already used by the source
(`paragraphs()`, blank-line-delimited) refined by a claim-boundary heuristic**: a
paragraph that introduces a NEW named example/anecdote/rule (detected by the presence of
a second sentence that shifts subject — operationalized as: a paragraph longer than one
sentence gets split into up to 2 beats if it contains an explicit anecdote marker
transition, e.g. a new proper noun / concrete scenario after the first sentence) becomes
its own slide rather than being compressed. This mirrors how `paletteGate.ts`/
`F1_PRIME_THRESHOLDS` document a measured, reasoned threshold rather than a taste pick —
here the reasoning is: the 975 brief's own real failure was a rich paragraph (the
memory/bank-anecdote paragraph) being compressed to a single `beat()` call's `.slice(0,
140)` truncation. A heuristic keyed to "one paragraph gets at least one slide, a
paragraph carrying 2 distinguishable claims gets 2" directly targets that measured
failure without inventing an NLP dependency this pure, deterministic function cannot
carry (no LLM call — `briefToComicSlides` is documented "Pure").

Full implementation detail lands in the next filing once built; recorded here per the
ruling's own instruction to document the reasoning at charter time, not silently at
ship time.

## What's next

Implementation proceeds per `next_three_acts` above. This charter locks the plan so a
context-reset mid-session has something durable to resume from; the actual SHIPPED
claim (with commits, test output, and the re-rendered 975 PNGs viewed directly) lands
in the next filing(s) in this chain.
