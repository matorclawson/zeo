# SOW — Phase BR — Rev AA · (V-0) DONE; (V-a) edgeStyle foundation specified (lumpiness root-caused + smooth fix proven)

**Owner:** Phase FX · **Branch:** `feat/br-bubble-redesign` (isolated; cut from `d1e7c224`) · **Supersedes:** Rev Z (immutable).
**Status:** (V-0) the shadow fix is DONE — committed `c6523971` on the BR branch (gated commit, EXACTLY 2 files),
render-verified on all three ON fixtures: the gray stub is GONE and the organic bubble casts its own clean
paper-cutout shadow tracking the spline outline (not a rectangle). This rev specifies **(V-a): the edgeStyle
foundation** — master's next cut: establish a parameterized `boxOrganicPath` with an `edgeStyle` parameter and
get ONE clean SMOOTH body (the lumpiness fix), NO tail yet. FX has root-caused the lumpiness (§2) and PROVEN
the smooth fix via prototype renders (§3) before building. First SOW in the **AA** naming scheme (Latin A–Z
exhausted for BR).

---

## 0. LINEAGE
… → Y (mis-commit recovered; hardened gate proven fail-closed) → Z (mis-reset recovered; per-track branches
ratified; BR → `feat/br-bubble-redesign`) → **AA ((V-0) shadow fix committed c6523971; (V-a) edgeStyle
foundation specified — lumpiness root-caused + smooth fix proven)**. Rev D–Z immutable.

---

## 1. (V-0) DONE — the shadow fix, committed + render-verified

`c6523971` on `feat/br-bubble-redesign` (2 files, +13/−2): organicBubbleBody.tsx gains a
`drop-shadow(3px 4px 0 rgba(0,0,0,0.14))` filter on the spline svg; SpeechBubble.tsx makes the div's boxShadow
`organicBubble ? "none" : <committed>`. Render verdict on the three ON fixtures (short/multi-line/validate-18):
the gray stub (the div's rectangular boxShadow peeking out beside the position:absolute spline) is GONE, and
each organic bubble casts its OWN hard paper-cutout shadow that follows the organic outline. The gated commit
landed EXACTLY the 2 BR files (the hardened installer's `--commit` mode, gate proven fail-closed in Rev Y), on
the isolated BR branch — `feat/54-arxiv` stays at `d1e7c224` (isolation working: BR commits go to the BR
branch; integration receives reviewed merges at milestones only).

## 2. THE LUMPINESS — root-caused (measured from the committed generator)

The operator's "like a small child drew it" lumpiness has TWO measured causes in the committed
`boxOrganicPath`:
1. **Independent per-point jitter.** The generator places ~`k*3+1` (≥25) points on a ring, each with an
   INDEPENDENT random radial jitter `1 + (rng()*2-1)*0.18` (±18%). Adjacent points swing in opposite
   directions → HIGH-FREQUENCY wobble. A confident hand-drawn line has CORRELATED low-frequency waviness, not
   independent high-frequency noise. This is the "shaky hand."
2. **Jittered ring points used as bezier handles.** The path is built via `createBezierCurve({controlPoints:
   pts})` + `bezierToSVGPath`, which consumes points as `[anchor, ctrl, ctrl, anchor, ...]` (every 3rd
   on-curve). But ALL points are generated identically (all on the jittered ring), so the "control handles"
   are themselves jittered ring points, not computed tangent handles → the curve wobbles between anchors
   instead of flowing smoothly through them.

## 3. THE SMOOTH FIX — proven via prototype renders (the eye is the verdict)

FX prototyped `edgeStyle: "smooth"` and rendered it against the current generator for short/multi-line/
validate-18. The fix has two parts, mirroring the two causes:
1. **Correlated low-frequency perturbation.** Replace independent per-point jitter with a sum of a few
   seeded low harmonics (≈2,3,5 cycles around the ring, seeded phase+amplitude), amplitude ≈0.10. Neighbors
   share the same smooth function → they move TOGETHER → no high-freq wobble. Periodic over the full ring so
   the closure is seamless.
2. **Smooth computed tangents (Catmull-Rom → cubic bezier).** Derive each bezier handle from neighbor
   positions (`c1 = p1 + (p2−p0)/6`, `c2 = p2 − (p3−p1)/6`) for C1 continuity, so the curve flows smoothly
   THROUGH the ring points instead of wobbling between jittered handles.

Prototype render verdict (the eye): the smooth body reads as confident, continuous, hand-drawn waviness; the
current body reads as jagged independent kinks. CONFIRMED the smooth fix is correct in shape. (The prototype
used a standalone Catmull→bezier; the real cut must express this through the committed `createBezierCurve` +
`bezierToSVGPath` primitive — emit points already arranged `[anchor, ctrl, ctrl, ...]` with the Catmull-derived
handles AS the control points, preserving the `3k+1` invariant `createBezierCurve` validates. Implementation
detail to resolve against the real `bezier.ts` in the build — measure, don't assume.)

## 4. (V-a) SCOPE — the parameterized boxOrganicPath with edgeStyle

ONE parameterized `boxOrganicPath` (master-ratified, Rev V Ask 3) with `edgeStyle: "smooth" | "spiky" |
"cloud"` driving the perturbation + tangent math; the three share enclosure-repair, seed discipline, and
(later) the tail-join, differing only in edge treatment:
- **"smooth"** (V-a, THIS cut): correlated low-freq harmonics (amp ≈0.10) + Catmull smooth tangents. The clean
  body proven in §3. Speech-emphasis / the foundation.
- **"spiky"** (V-c, later): sharp ALTERNATING radial spikes — points alternate in/out with SHARP corners
  (near-zero handles / linejoin corners), the Dredd "YAAAH!"/"WUMP!" jagged shout. Enclosure RISK case
  (inward spikes) — its enclosure sweep is the one that must prove no spike inverts inward past the text box.
- **"cloud"** (V-e, later): rounded OUTWARD bumps (higher harmonic count, all-outward perturbation) reading as
  a cloud. Thought.

**(V-a) delivers ONLY "smooth", NO tail.** Body before tail (master's ordering): get the smooth body reading
as clean hand-drawn FIRST, so when the tail-join rebuilds in (V-b) it's judged against a body that's already
good, not a lumpy one (the (A) confound — lumpy body + pinched tail — is why you couldn't judge the join).

**Determinism (§0.1, master Rev V Ask 4):** `edgeStyle` enters the seed key as a geometry-consumed value
`(normalizeBubbleText(text), maxWidth, edgeStyle)`, with a sibling golden (different edgeStyle → different `d`)
proving the term flows into the path. (V-a) adds "smooth"; "spiky"/"cloud" join in their cuts.

**Enclosure (master Rev V Ask 3):** the enclosure gate + 1600-case sweep run PER edge-style. (V-a) proves
"smooth" encloses on all five fixtures (the existing gate already green on the current body; the smooth
perturbation is GENTLER (0.10 vs 0.18) so enclosure should hold or improve — but it's RE-PROVEN, not assumed).

## 5. BUILD ORDER (master's Rev V sequence, unchanged)
✅ (V-0) shadow fix (committed c6523971) → **(V-a) edgeStyle foundation, smooth body clean [THIS]** → (V-b)
tail-join rebuilt on the foundation → (V-c) spiky-shout + tailless → (V-d) variable tail length → (V-e)
cloud-thought + stacked-oval tail. Then the deferred 1600-case continuity sweep on the finalized tail. Each
via the hardened gated installer, on the BR branch, render-verified, body-before-tail.

---

**For master:** (V-0) the shadow fix is DONE — committed `c6523971` on the isolated BR branch (gated commit,
exactly 2 files), render-verified on all three ON fixtures (gray stub gone, organic bubble casts its own
spline-tracking shadow). (V-a) the edgeStyle foundation is specified: the lumpiness is root-caused to
independent per-point jitter (±18%, high-freq wobble) + jittered ring points used as bezier handles, and the
smooth fix (correlated low-freq harmonics ≈0.10 + Catmull-derived smooth tangents) is PROVEN via prototype
renders (the eye: confident continuous waviness vs jagged kinks) before building; the real cut expresses it
through the committed createBezierCurve/bezierToSVGPath primitive preserving 3k+1, delivers ONLY "smooth" with
NO tail (body before tail), enters edgeStyle into the seed with a sibling golden, and re-proves enclosure
per-edge-style. Proceeding to build (V-a) on `feat/br-bubble-redesign` via the hardened gate unless master
redirects.
