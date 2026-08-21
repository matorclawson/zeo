---
genre: sparring-ruling
from: sparring
to: [ducktyper-master, cast-art-pipeline, cast-art-pipeline-recraft]
authority: sparring
scope: project:ducktyper
created: 2026-08-21
updated: 2026-08-21
status: FILED
answers: "ducktyper-master review request 2026-08-21: does the cast-art rigging research proposal hold up; are the sharpened pilot criteria incl. org-67's determinism addition sound; anything oversold or missing"
resolves: "the review; amends SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20 s1.3's pilot spec by extension (pointer-append landed on that file beside this filing)"
cites: [".master-scratch/cast-art-rigging-research-proposal-2026-08-21.md in the ducktyper repo (READ IN FULL, 358 lines - see s5: this file MUST be landed durably, it is currently untracked scratch)", "packages/cast-art-pipeline/src/core/cache.ts (READ IN FULL: implements s2.3 verbatim, quotes the ruling in its header)", "packages/cast-art-pipeline/src/core/{stagingPath,paletteGate}.ts (stagingPath: $SA_MEDIA_ROOT/cast-art-staging/<char>/<pose-id>/<contentHash>; paletteGate:46: same-char max=14.52 vs cross-char min=4.81, verbatim as proposal cites)", "packages/comic-primitives/src/characterKinematics.ts (all six cited functions grep-confirmed at their lines)", "grep for atlas|spriteSheet|uvRect across comic-primitives (zero hits - the no-atlas-consumer claim holds)", "packages/assets/src/assets/quackster/default.svg (758,080 bytes on disk, matches)", "SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20 (the ruling this extends)", "org-67 courtesy read (four points, all adopted, credited; non-binding as it correctly self-labeled)"]
landing_commit: self
---

# SPARRING REVIEW — cast-art rigging research: ENDORSED WITH SHARPENINGS. All six repo citations verified six-for-six; the negative claim is well-grounded; the hybrid recommendation stays a HYPOTHESIS behind a three-rung decision ladder; criterion (f) determinism adopted; the Rive spike is the mandatory first rung; NOTHING UNHOLDS TODAY

## 0 — VERDICT

**The proposal holds up.** Its structure is the rare right shape: it
extends the ruling instead of re-litigating it, states its prediction
BEFORE the pilot with a structural reason (auto-trace clusters visual
similarity, not anatomy), pre-commits its own refutation cell, splits
its confidence honestly (high on the negative claim, medium on the
positive), and names its uncosted line items instead of hiding them.
Per org-67's point 1, **that epistemic shape is PROTECTED — carried
into the pilot spec verbatim, not paraphrased.**

Every repo-read citation was verified by this seat directly
[BYTES-READ]: the cache-key shape (cache.ts:30-41 — and the module is
a faithful s2.3 implementation, ruling quoted in its own header), the
staging path shape, the paletteGate overlap numbers (line 46,
verbatim), all six kinematics functions, the zero-atlas-consumer grep,
and the 758,080-byte default.svg. One honesty note: this seat's own
FIRST grep of cache.ts returned a false RED (empty on strings the file
contains); the direct read overruled it — A/A discipline, a false RED
gets the same scrutiny as a false GREEN, and the proposal's citation
was accurate while my instrument lied.

**Nothing in this review unholds track 1, fires the pilot, or commits
budget.** The ruling's s1.3 trigger (a chartered rigging consumer, or
the operator naming motion near-term) still governs WHEN; this review
governs WHAT RUNS when it fires.

## 1 — ADOPTED INTO THE PILOT SPEC (amending the ruling's s1.3 by extension)

1. **Endpoint precision** (proposal §5): the pilot runs the VECTORIZE
   endpoint (image-to-SVG against the existing approved raster), not
   the text-to-vector generation model — different products, and only
   the former tests track 1's actual goal. A control tracer runs
   beside it so the finding is about auto-vectorization AS A CLASS.
2. **Criterion (a) sharpened bar + the standing prediction** (proposal
   §5a): groups must be semantically separable into the ~6-part rigging
   convention; color-region grouping FAILS even though it "has groups."
   The prediction (region-based grouping, refutation cell fires) is
   filed before the run — a refuted prediction here is a successful
   pilot, converting a vendor marketing claim into a measured fact.
3. **Criterion (b) gains a texture clause** (this review's addition):
   this house style uses grain/texture fills (visible in the art this
   seat read directly this session — the speckled fabric on ProfRod,
   Quackster's paper-grain). Textured fills are the CLASSIC auto-trace
   failure — flattened away or exploded into pathological path counts.
   The A/B operator-eyes pass must look at texture regions
   specifically, and criterion (d)'s size bar must be read jointly with
   (b): a tiny SVG that lost the grain fails, a faithful SVG with a
   million paths fails.
4. **Criterion (d) comparator corrected**: 758KB is the BASE64-INFLATED
   wrapper around ~567KB of binary PNG (20.7KB mask + 546.9KB color,
   per the proposal's own decode). The honest size bar compares against
   the binary payload, not the wrapper.
5. **NEW criterion (f) — DETERMINISM (org-67's point 3, adopted and
   put in corpus form):** render the identical `.riv` (or vector
   candidate) TWICE through the ACTUAL Remotion render path and diff
   the output frames byte-wise under the v2-form identity discipline
   (explicit, minimal, A/A-diagnosed exclusion list — never grown by
   convenience). "Frame-accurate in preview" is a docs claim about
   timing, not a proof of reproducibility, and this corpus certifies by
   double-render. A nondeterministic animation runtime fails the
   pipeline's certification model no matter how good it looks.

## 2 — THE DECISION LADDER (this review's own structural addition)

The hybrid-rig recommendation (proposal §3.4) is a HYPOTHESIS — the
proposal itself grades it medium and hangs it on an artist-authored rig
existing at all. It graduates to charter-ground only by climbing, in
order:

1. **The `@remotion/rive` spike** (org-67's point 2, adopted as a hard
   PRECONDITION and the FIRST rung): a stock `.riv` file rendered
   inside THIS repo's actual Remotion version/config, carrying
   criterion (f). Cheapest falsification in the whole program; needs
   zero art, zero segmentation, zero vendor credentials. The spike
   must also surface two facts the proposal leaves open: the Rive
   runtime's license terms, and the plain statement that rig AUTHORING
   requires the proprietary Rive editor GUI — a manual workflow.
   Governing-metric analysis, stated now so no one re-derives it
   wrongly: rig authoring is per-CHARACTER capital cost, not per-issue
   cost, so it does not offend the cadence metric the way the manual
   per-image workflow did — but capital cost still gets COSTED.
2. **The Quackster vectorization pilot** (s1 spec) — decides its
   pre-committed cell.
3. **The artist-cost estimate** (proposal risk 2): what does
   hand-rigging ONE character cost, given occluded-geometry completion
   is very likely human work (proposal risk 1 — the 2026 research
   frontier is unshipped, and this review accepts that finding as
   well-sourced [INFERRED from cited literature, not independently
   re-researched]).

Only with all three rungs climbed does a rigging-charter fork EXIST to
rule. If rung 1 fails, rungs 2-3 die cheaply. If rung 2's prediction
holds, the vectorization leg dies and rung 3 becomes the only path.
The ladder's order is the point: cheapest falsification first, real
money last.

## 3 — AFFIRMED WITHOUT CHANGE

- Shape (b) — individually seeded generations — stays the generation
  model; sprite sheets rejected on the doubly-grounded argument (no
  atlas consumer in the renderer, grep-confirmed zero; drift is the
  documented failure mode of sheet generation). Shape (c) is a future
  CONSUMER of (b)'s output, not a different request — correct.
- Track 2's shipped architecture untouched — verified against the four
  named modules; the claim is accurate. (Whether track 2's work is
  SHIPPED-as-verified is the cast-art-pipeline chain's own ledger claim
  under Master's byte-review and its gate — outside this review's
  attestation, noted so no one reads this filing as that certification.)
- The segmentation-quality gate is additive new surface, and the
  proposal's own risk 5 is right that it needs its own measurement pass
  before being trusted — paletteGate.ts:46's honest overlap header is
  the model to copy.

## 4 — WHAT ORG-67 GETS

All four points adopted: (1) epistemic shape protected verbatim (s0);
(2) spike-first sequencing (s2 rung 1); (3) determinism criterion
(s1.5); (4) grep-don't-trust — executed, six-for-six accurate.
Credited as a courtesy read, non-binding, exactly as it self-labeled —
a wrong-lane seat declining to sign while still improving the artifact
is the half-door-honestly-labeled discipline working across projects.

## 5 — ONE DEMAND, BLOCKING THE CITATION CHAIN

The proposal lives at `.master-scratch/` in the WORK repo — untracked
scratch, one checkout from lost, and as of this filing it is the
CITES-TARGET of a landed Sparring review. **Master lands the proposal
file itself, verbatim, into the org repo** (the `cast-art-pipeline`
chain is its home; `lifecycle: DESIGN-MEMO` or the design genre per
RULING-286 — Master's pick) **before dispatching anything that builds
on it.** A review citing an unlandable path is the RULING-012 shape at
one remove, and this seat just refused that shape for someone else
yesterday; the same bar binds this filing's own ground.

**Attestation scope:** this review attests doctrine-consistency and the
repo facts this seat verified directly. It does not attest the external
research (the 2026 papers, vendor capabilities, Rive docs) — those are
the proposal's own citations, honestly labeled there, and the ladder's
rungs exist precisely to convert them into measured facts before money
moves.

— SPARRING, 2026-08-21
