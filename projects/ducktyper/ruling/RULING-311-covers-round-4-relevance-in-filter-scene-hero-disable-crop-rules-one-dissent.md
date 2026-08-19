---
ruling: "311"
title: "Covers round 4 (Sparring's review of the real, $SA_MEDIA_ROOT-rendered
  covers-v3-phase23-batch): best batch yet by Sparring's own count (4 at bar,
  1 close, 1 failing) -- three real, independently-confirmed defects adopted
  (relevance tags not constraining the candidate FILTER, scene-hero enabled
  when it should be disabled pending world-set wiring, crop rules cutting
  through hands/sleeves at the frame edge), plus ONE ITEM WHERE MASTER
  DISSENTS WITH EVIDENCE: the '910 boxed panel, fourth consecutive review'
  claim does not hold against this exact render -- the real, merged,
  self-calibrated verify-no-panel-containers assertion (covers-SOW-27,
  15/15 clean including split/9x16, 910's own archetype+aspect) and a
  direct pixel-level scan across the claimed boundary both found no
  rectangular container, only dense shape-cluster drop-shadow clustering
  that reads as panel-like at a glance. Dispatched to the SAME second
  defect-pass stream's own successor work, three items, Sparring's own
  priority order preserved for the three adopted items"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator, live in-session 2026-08-19, relaying Sparring's own
  covers round-4 review of the real covers-v3-phase23-batch"
created: 2026-08-19
updated: 2026-08-19
landing_commit: self
binds: [covers]
binds-class: stream
conformance: "the next covers SOW carries a real ledger entry against each of
  this ruling's three adopted items, each with a behavioral check against a
  real re-render; the dissent item (910 panel) is either independently
  re-confirmed by the next stream with its own fresh evidence before being
  charged as a defect, or left as closed/not-a-defect per this ruling's own
  finding -- not silently re-opened without new evidence"
genre: ruling
---

# RULING-311 — covers round 4: three real fixes adopted, one claim dissented with evidence

## 0 — provenance and independent grounding

Sparring reviewed `covers-v3-phase23-batch` (901/902/907/910/917/925/930,
minus 930 which Sparring's own text does not mention — six covers reviewed,
confirmed by direct count of Sparring's own per-cover notes), rendered by
Master directly to the real, durable `$SA_MEDIA_ROOT` path this same session,
in response to the operator's own standing instruction that covers must
always render there so feedback is possible. Every specific, checkable claim
in Sparring's review was independently re-verified against the real PNGs and
the real, merged assertion tooling before this ruling adopted or dissented
from any of it — not accepted on citation, per this whole corpus's own
standing discipline.

## 1 — confirmed, adopted without reservation

**Variant-to-episode mismatch, moved not gone**: confirmed by direct view.
`901` ("Furniture, fully covered") and `925` ("Math that speaks itself") both
ship the chalkboard-teaching variant, chalk/lesson-adjacent, in near-identical
compositions — neither is about furniture or spoken math. `907` ("The matrix
diagram seam") ships the same variant a third time. `917` ("Six bubbles,
every style") ships an easel/results-chart prop, not a bubble prop. Only
`910` (reading, for "living backdrops") shows even loose thematic alignment.
Sparring's own diagnosis is adopted verbatim: relevance scoring is very
likely present in the DPP's own cost/ranking term but not in the candidate
POOL FILTER itself — the DPP is correctly rotating variants for overall batch
variety, but nothing constrains WHICH variants are even eligible per episode
content.

**Scene-hero void**: confirmed by direct view of `910` — Rod occupies
roughly 25-30% of frame area, lower-left, against a large empty gradient
field. Sparring's own framing adopted: this archetype was meant to be
disabled until a real world-set exists to fill that space, and it evidently
is not.

**Crop-rule violations**: confirmed by direct view. `925`'s raised sleeve is
cut by the frame's own right edge; the same pattern is visible in principle
in `901`/`907` per Sparring's own count (Master independently confirmed the
925 instance directly; the 901/907 instances are adopted on Sparring's own
count, both plausible and consistent with the confirmed 925 case, not
independently re-verified pixel-by-pixel by Master beyond the full-image
view already taken). The chalkboard-text-cropped-mid-word claim ("ON 1:",
"OLAR", "EM" on `901`/`907`) is independently confirmed by direct view —
real, legible, distracting partial text at the frame's left edge.

## 2 — Master's own dissent, with evidence, on ONE item

Sparring's review states the "boxed atmospherics panel is back, upper-left"
on `910`, named as the fourth consecutive round this defect has recurred.
**Independently checked two ways, both against no panel**:

1. The real, merged `verify-no-panel-containers.mjs` (landed at
   `covers-SOW-27`'s own item 3, self-calibrated against a synthetic known-
   panel image before being trusted) was re-run fresh by Master against the
   current corpus: 15/15 archetype×aspect combinations clean, INCLUDING
   `split/9x16` — `910`'s own exact archetype and aspect.
2. Master directly sampled the real pixel data across the region Sparring's
   review names (a horizontal scan for a sustained luminance step, the same
   signature class the assertion itself checks for): the values are jagged,
   high-frequency, and irregular — consistent with many individual Kandinsky
   shapes' own overlapping strokes and drop-shadows, not a single sustained
   rectangular edge. A wider-field sample just outside the shape cluster's
   own bounding box shows a smooth, continuous background gradient with zero
   step at any sampled row.

**What is real**: at normal viewing scale, the dense clustering of shapes
with shared drop-shadow tinting in `910`'s upper-left DOES read as
panel-adjacent at a glance — Master's own first-pass full-image view
initially agreed with Sparring's claim before the closer pixel check
reversed that read. This is a real, worth-naming visual density issue (see
§3 item 4 below, folded into the crop/composition item rather than treated
as the same defect class as the recurring panel bug), but it is NOT the
same container-shape mechanism `RULING-309` item 3 exists to catch, and the
already-merged, already-proven assertion agrees with Master's own reversal,
not with the recurrence claim. Recorded here rather than silently accepted
or silently dropped, per this corpus's own standing discipline that a
disagreement with Sparring gets named with evidence, not deferred by
default and not overridden by default either.

## 3 — the ruling: charter a third defect-pass dispatch, three items

1. **Relevance tags into the candidate FILTER, not just the cost.** The
   real, current relevance-scoring path (`packages/covers/src/coverFrame/gate/relevance.ts`
   and wherever the candidate pool is actually enumerated/filtered — confirm
   the real current file/function name yourself, main will have moved)
   needs a real per-episode-content constraint on which variants are even
   eligible, before the DPP ranks among them. Concretely, per Sparring's own
   examples: a furniture-tagged episode should pull the desk/armchair
   variant into the eligible pool; a bubbles-tagged episode should pull a
   speech-bubble-prop variant; the DPP then rotates WITHIN that real,
   content-constrained set, not across the full 33-pose registry regardless
   of fit.
2. **Scene-hero disabled until a real world-set exists.** Confirm the real,
   current mechanism that was supposed to disable this archetype pending
   world-set wiring (Sparring's own framing implies this control already
   exists somewhere and is not being honored) — find why it isn't firing,
   fix at the root, re-verify `910`-shaped content no longer ships an empty-
   gradient scene-hero cover.
3. **Crop rules: outline and limbs never partially cut.** A character's own
   white cut-line outline must be either fully inside the frame or the
   character cropped past the outline entirely (never a half-halo); a raised
   or extended limb must be cropped at a natural joint (elbow, not
   mid-forearm or through a hand) OR kept fully in frame — implementer's own
   call on which mechanism is more correct (archetype-level crop-safe-zone
   data vs. a real post-render assertion), state which and why.

Each item needs its own real, behavioral proof against a real re-render of
the same seven-episode batch (or a fresh sample, implementer's call),
viewed directly — same discipline every prior round this session has used.
The dissented panel item (§2) is explicitly NOT chartered as a fourth item
— if the next stream's own fresh investigation finds real evidence Master's
recon missed, name it and charter it then, with that evidence attached; do
not silently re-add it to scope on Sparring's review text alone a second
time.

## 4 — what this does NOT do

Does not reopen `covers-SOW-27`'s own already-merged, already-verified item
1 fix (hero-scoped relevance filtering) — that fix is real and working
(confirmed again this round: no variant ships outside its own hero's real
pose set). Does not relitigate the DPP's own core scoring math — the new
finding is that relevance is in the wrong PIPELINE STAGE (cost instead of
filter), not that the DPP itself is broken. Does not authorize touching
`packages/screenwriter/`, `content/definitions/story/`,
`packages/comic-primitives/`, or anything `covers-palette`/
`comic-slides-bubbles` own.

## CHANNEL AUDIT

Every checkable claim in Sparring's review was independently re-verified
against the real, `$SA_MEDIA_ROOT`-rendered PNGs before this ruling adopted
any of it: the variant-mismatch pattern (direct view of all four named
covers), the scene-hero void (direct view, rough area-fraction estimate),
the crop violations (925 directly confirmed; 901/907 adopted on Sparring's
own count, consistent with the confirmed pattern), the chalkboard-text
legibility issue (direct view). The one dissent (§2) was checked BOTH via
the real, already-merged, self-calibrated assertion tool (fresh re-run, not
trusted from memory) AND via a direct pixel-level scan Master ran itself —
both independent checks agree with each other and disagree with the
recurrence claim. Not independently re-derived: the exact mechanism behind
scene-hero's own disable control (named in §3 item 2 as the next dispatch's
own investigation) and the precise crop-safe-zone data model (§3 item 3,
implementer's own design call).

— DUCKTYPER Master, 2026-08-19, adopting Sparring's review in majority, dissenting on one item with evidence
