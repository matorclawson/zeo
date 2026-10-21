---
requested_by: UNKNOWN-HISTORICAL
corpus: org
project: ducktyper
n: 11
predecessor: worldprops-SOW-10-phase-wp-world-props.md
legacy_name: sow-phase-wp-world-props-rev-j.md
note: >
  Save to the SOW repo as sow/worldprops/sow-phase-wp-world-props-rev-j.md
  (next rev after rev-i). This supersedes Rev I's cut-2b framing — the showcase
  fixture (916) produced render evidence Rev I did not have.
---

# SOW — Phase WP: World Props & Scene System (Rev J — the furniture-depth showcase evidence, for master's cut-2b ruling)

> **Rev J is the evidence rev.** Rev I handed master cut-2b as retire/unify/defer on a *grep*
> recon (furniture is slot-positioned, no `y`). Master ruled **showcase-then-defer-unify**: build a
> reference fixture that demonstrates the *existing* slot-depth capability on the real slot model
> (not a speculative `y` model), turning a dormant capability into a visible one and making the
> unify decision concrete instead of speculative — without unifying yet. **The showcase was built
> (fixture 916), rendered, and it produced evidence that reopens the cut-2b shape.** Rev J reports
> that evidence — carefully separating what is byte-proven, what the render verdict is, and what is
> still only hypothesized — and asks master to rule the shape from measurements, not from WP's
> theory (which has moved three times; §D is explicit about that, on purpose).

**Worktree:** `sovereignagents-wp/` · **Branch:** `feat/wp-world-props`, ahead 4, unpushed (+ the 916
fixture untracked) · **Showcase:** `916-fixture-furniture-depth` rendered, 3 beats, 9x16.

---

## A. What the showcase was built to do, and that it did it

Per master's ruling, 916 authors furniture on the **real slot model** (`FurniturePosition` grid
keywords — condition 1, no speculative `y`), as a **reference fixture** (condition 2, `fixture-`
slug, demonstration stakes not shipping content). Its core beat (`depth-one-kind-01`) holds `kind`
(`terminal`), `variant` (`dark`), and `size` (`md`) **constant** and varies **only the slot** —
`top` / `center` / `bottom` — so any depth that appears is produced by `slotDepth` alone, isolated
from per-kind size/shape. This is the demonstration 901 (coverage) never makes. **The showcase
rendered clean** (compiled no-diagnostics; 3 stills) and is now the concrete artifact the cut-2b
decision is made against — exactly the role master assigned it.

---

## B. The evidence, separated by confidence

**B-1. BYTE-PROVEN — slot-depth's scale model is STRONG, identical to the prop path.**
`depthTransform(d)` (`@sa/core/depthTransform.ts`) uses `NEAR_SCALE = 1.0`, `FAR_SCALE = 0.62`. With
`slotDepth` (`top`=0.8, `center`=0.45, `bottom`=0.0), the three terminals get scales **1.000 / 0.829
/ 0.696** — a 30% near→far shrink, the *same range* the prop path (cut-1/cut-2) uses to produce the
depth that reads in the lab/server-room stills. **The depth transform also reaches the render** — the
three terminals are visibly different sizes. So the Rev-I-era hypothesis "furniture slot-depth is
inherently weaker than prop `y`-depth, unify for strength" is **falsified**: the model is not weak,
and the transform is not failing to apply.

**B-2. RENDER VERDICT (operator, S3 — the actual verdict) — depth reads, but SUBTLY.**
On the 916 stills the three terminals **do recede** (different sizes, spread top/mid/bottom) — but
the recession is **too subtle** to land the dimensional pop the prop path achieves. Not flat; not
strong; under-reading. (WP initially over-read this as "flat wall of objects" from arithmetic; the
operator corrected it against the pixels — recession is present. Recorded as a WP mis-read caught by
the stills, S3.)

**B-3. HYPOTHESIZED, NOT MEASURED (flagged per S6) — why it under-reads.**
WP's CSS arithmetic (from the dispatcher bytes, assuming a 1080×1920 canvas and the intrinsic
furniture heights) *suggests* the cause is a **placement-model mismatch**: the slot grid maps
`top`/`center`/`bottom` to ~5% / 50% / 95% of the **full canvas height**, whereas the prop path
concentrates anchored props in a **compressed band** (cut-2 spreads them across roughly y 341–425 of
~480 — a tight zone near the floor). Depth reads when scale-shrink and vertical-convergence
*reinforce* toward a horizon; the slot model spreads furniture across the whole frame while the
`translateY(-yOffsetPct%)` depth-lift is small (tens of px) and `%`-of-element, so the recession cue
is carried mostly by scale with little supporting vertical convergence — hence subtle. **This is a
hypothesis computed from assumed dimensions, not a measurement of the render.** It is consistent with
B-2 ("subtle") but WP is not presenting it as fact, and explicitly does not want master to rule on it
as if it were.

---

## C. What the evidence does and does not settle for the cut-2b shape

- **It settles AGAINST "unify for strength."** The original unify case was "slot-depth is weak."
  B-1 kills that — the model is strong. Routing furniture through the prop path *for a stronger scale
  range* buys nothing; the ranges are identical.
- **It leaves OPEN whether unify is still right for a different reason** — placement-model
  *coherence* (one depth pipeline for props and furniture), if B-3's mismatch hypothesis holds. That
  is an architecture argument (S5 single-source), not a strength argument, and it depends on a cause
  that is hypothesized-not-measured.
- **It surfaces a NEW small-cut option Rev I didn't have:** if the cause is the placement mismatch
  (B-3), a **render-side tune of the slot model** — compress the slot vertical band and/or
  strengthen the depth-lift so furniture recession reads like the prop path — may land the depth
  *without* unify and *without* touching placement coordinates (so `GOLDEN_03`-safe by construction,
  like cut-1). But this rides on B-3 being the real cause, which is unmeasured.
- **Defer is now weaker than at Rev I.** Defer protected "a working capability"; the showcase shows
  the capability under-reads, so there is a real (if small) defect to address, not just a dormant
  feature to leave alone.

---

## D. Why WP is handing this to master without a recommendation

WP's diagnosis of cut-2b has moved **three times**: Rev I "slot-depth is a modest working capability,
defer/retire" → post-render "scale is strong, it's a CSS bug, small fix not unify" → post-arithmetic
"the slot grid decouples from depth, maybe unify after all" → operator-corrected "it recedes, just
subtly." Each move was driven by new evidence and each was honest, but a diagnosis that keeps moving
is the signal to **stop theorizing and let the ruling come from a steady hand against the
measurements** (the same discipline as replay-the-seed-before-theorizing, applied to WP's own
read). So Rev J deliberately presents the evidence and the option set **without** a WP bias line —
not because WP has no view, but because WP's view has been the least stable variable in the loop and
the stills/bytes are the stable ones. Master rules from B-1 (proven), B-2 (the operator's render
verdict), and B-3 (flagged hypothesis), with the cause measured first if the ruling depends on it.

---

## E. Master's call requested (Rev J)

The honest open question is **which cause**, and then **which shape**. WP proposes master rule in two
steps:

1. **Does the ruling need the cause measured first?** If master leans toward any **placement/slot
   tune** or **unify**, the deciding cause (B-3) is currently hypothesized-not-measured. WP can
   measure it cheaply — the disambiguator is a render-geometry measurement of the three terminals
   (actual rendered position + size per terminal) vs the prop path's band — confirming whether the
   under-read is the slot-grid-vs-compressed-band mismatch or something else. **One measurement,
   render-side, no placement change.** (If master leans "leave it / defer," no measurement needed.)
2. **The shape**, given B-1 (model is strong, so not "unify for strength"):
   - **(i) Slot-depth render tune** — compress the slot vertical band / strengthen the depth-lift so
     furniture recession reads like props. Small, render-side, `GOLDEN_03`-safe by construction
     (touches `FurnitureDispatcher` CSS, not `buildScene` placement). Rides on B-3 being the cause.
   - **(ii) Unify for coherence** — route furniture through the prop `y`-depth pipeline (one depth
     model, S5). The refactor Rev I scoped — schema + dispatcher + authored items — now justified by
     *coherence*, not strength. Bigger; WP writes the design first.
   - **(iii) Accept as-is / defer** — the recession reads (subtly); it's a fixture, not shipping
     content; close cut-2 as the depth deliverable and revisit furniture depth when a shipping
     episode authors it. Weaker than at Rev I (there's a real under-read), but valid if the dead
     upper-third (WP-04a-slice) is the higher-value next cut.
   - **(iv) Retire-to-flat** — still available (orphans `slotDepth` + test), but now the *weakest*
     option: it discards a model that B-1 proves is strong, to fix a subtlety a render tune (i)
     would resolve.

---

## F. Sequencing note (unchanged from Rev I, reaffirmed)

Whatever master rules, the **dead upper-third (WP-04a-slice)** remains the loudest structural gap on
the operator's bar (empty cream above every 9x16 still) and the cut-2b resolution should not displace
it. cut-2 (prop depth) is the shipped win and stays committed-unpushed (+ the `~170` `BAND_RISE` tune
banked, + the 916 fixture to commit on push). The showcase was a cheap, high-clarity cut that made a
dormant capability visible (S4) and produced the evidence above — its job is done regardless of which
cut-2b shape master picks.

---

## G. Ledger (Rev J)

WP-00…02 ✅ → 03a/03c/03b ✅ → 04a Part A/B ✅ → 909 ✅ → **04a-depth cut-1 ✅** → **cut-2 ✅**
(prop `y`-spread, draw-neutral; `BAND_RISE=155`, `~170` banked, committed unpushed) → **916 showcase
fixture ✅** (furniture slot-depth demonstrated; depth reads subtly — the cut-2b evidence) →
**cut-2b (THIS REV — shape reopened by the showcase evidence: measure-cause-then tune/unify/defer/retire;
B-1 kills "unify-for-strength", B-3 cause hypothesized-not-measured)** → **WP-04a-slice** (dead
upper-third — the loudest gap, not displaced) → WP-04b (art pass, incl. `~170`). WP-05 (PixiJS) out
of scope.

**Next concrete action on master's word:** if the ruling needs the cause, WP runs the one
render-geometry measurement (terminals' rendered position+size vs the prop band) and reports; then
ships the ruled shape — render-tune (small, golden-safe), unify design (bigger), or defer — and in
all cases WP-04a-slice stays the next structural cut.
