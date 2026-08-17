---
ruling: "274"
title: "The skyline-band clamp's residual fork (worldprops-SOW-25 SS2, discovered by measuring RULING-272 Candidate A's literal formula against real data and finding it a no-op) is RULED: ship the height-aware clamp scoped ONLY to GoogieTower (SOW-25's option A), not all anchored kinds (option B) -- because GoogieTower is the one prop RULING-272 s2 itself named as the actually-observed offender, a GoogieTower-only fix is a monotonic, provably-safe improvement (clears fully at small scale, cuts 60-85% at mid-scale, never regresses, never plants a prop below floorY), and option B would silently reposition lab furniture RULING-272's own verification language ('confirm only the previously-overlapping prop(s) move') never sanctioned moving; lab's newly-measured pre-existing 53-66-unit overlap is real and RULING-272 s2's 'latent' premise about it does not hold, but it is a SEPARATE, newly-discovered defect, not folded into this fix's scope blind -- named here as its own follow-up, owed its own render-verify and likely an operator eye-check per S8 checkpoint 1, not built today. The near-scale residual gap GoogieTower keeps even under the height-aware clamp (structural: tall-variant geometry exceeds the skyline band's own height even at zero rise) is accepted as a known, documented limitation, not grounds to reach for Candidate B's per-prop geometry-scaling territory, which RULING-272 already rejected once."
authority: master
scope: project:ducktyper
status: ACTIVE
supersedes:
created: 2026-08-17
updated: 2026-08-17
landing_commit: self
binds: [worldprops]
genre: ruling
conformance: "the GoogieTower-only height-aware clamp SOW cites this ruling by number, wires ANCHORED_HEIGHT (or equivalent) scoped strictly to GoogieTower's PropKind (not a variant-wide or all-anchored condition), and its identical-seed render-verify covers the marketplace GoogieTower cases already measured this session, since no other kind should move under this ruling; a design that engages the height-aware clamp for any kind other than GoogieTower without a superseding ruling is non-conforming"
cosign: "project-scope, Master-final. Touches no org field, no other project's counter."
---

# RULING-274 — the skyline clamp's residual fork: GoogieTower-only, height-aware

## 0 — verified independently before ruling

Per this org's TEXTUAL-vs-BEHAVIOURAL discipline, Master re-checked `worldprops-SOW-25`'s
load-bearing claims against live source and by running its own tests, rather than accepting the
filing's account:

- `packages/core/src/sceneEngine.ts:925-970` — read the shipped anchor-only clamp directly.
  Confirmed it is a faithful, literal implementation of `RULING-272` §2's own formula
  (`min(ANCHORED_BAND_RISE, floorY - skylineTopY - margin)`), wired as director-owned recipe
  data (`skylineBandTop` on `VARIANT_MAP`'s `HorizonStrip` fixed-element entries, read via
  `getSkylineBandTop`), with the no-op finding documented plainly in the code's own comment —
  a future reader does not need this SOW to discover the finding.
- `packages/render-remotion/src/worldProps.tsx:706-729` — confirmed `TOWER_H.tall = 295`
  verbatim, matching the SOW's height citation (plus spire, ~345px scaled, consistent with the
  "~350px" and "~413px" figures cited for near-scale instances).
- `npm test --workspace=@sa/core -- sceneEngine.skyline-band-clamp.test.ts` — run directly by
  Master, not trusted from the stream's report: **6/6 pass**, including the machine-checked
  no-op finding (an 11-seed sweep asserting the clamp floor is never the binding constraint for
  either marketplace `GoogieTower` or lab's ordinary furniture) and the mechanism-correctness
  tests (a synthetic case proving the clamp math itself is right, independent of whether real
  data exercises it).
- `npm test --workspace=@sa/core` (full) — **105/105 pass**, `npm run typecheck` clean on both
  touched packages (`@sa/core`, `@sa/render-remotion`).
- Grepped for `ANCHORED_HEIGHT`/`height-aware`/`heightAware` in `sceneEngine.ts`: only a single
  comment reference remains — the height-aware version was genuinely NOT wired in, confirming
  the SOW's claim that it built and measured but did not silently ship the broader fix.

The mechanism, the no-op finding, and the claim that the height-aware code was withheld (not
shipped) all hold under independent re-verification.

## 1 — RULED: option (A), GoogieTower-only height-aware clamp

Ship the height-aware clamp — bounding the prop's own drawn top edge against the skyline band,
not just its anchor point — scoped **strictly to `GoogieTower`**, not every anchored kind.

**Why (A) over (B), stated plainly:**

- **`GoogieTower` is the one prop `RULING-272` §2 itself named as "the actually-observed
  offender."** A fix scoped to the diagnosed problem is not a retreat from Candidate A's own
  reasoning — it is what "fix the offender" means once measurement shows the anchor-only
  mechanism doesn't reach it. Widening scope beyond the named offender needs its own
  justification, and "the formula could apply to other kinds too" is not evidence any other
  kind is currently broken.
- **A GoogieTower-only fix is provably safe, not merely convenient.** SOW-25's own measurement
  (§SS2) shows it fully clears the overlap at small/far-depth scale and cuts it 60-85% at mid
  scale, with a structural guarantee against planting a prop below `floorY`. It is a monotonic
  improvement with no measured downside anywhere in the pool it touches.
- **Option (B) would violate `RULING-272`'s own verification requirement.** §2's identical-seed
  render-check language — "confirm only the previously-overlapping prop(s) move" — was written
  against the understanding that lab's ordinary furniture was not overlapping. SOW-25 measured
  the shipped `GOLDEN_03` golden directly and found that premise false: lab furniture is
  *already* 53-66 units into the band at ordinary scale. That is a real, separate defect this
  ruling does **not** wave through as collateral scope of a marketplace fix — moving unflagged
  furniture needs its own before/after render-verify (a different seed/scene than this
  session's marketplace-only, zero-movement check, since by construction it would move props
  that were never previously flagged) and, per `CLAUDE.md` §8 checkpoint 1, likely the
  operator's own eye-judgment on whether the repositioned furniture still reads correctly — none
  of which happened this session, correctly, because it wasn't chartered.
- **The near-scale residual gap is accepted, not chased.** Even under the height-aware clamp,
  `GoogieTower`'s tall variant (up to ~413px scaled) structurally exceeds the skyline band's own
  height (155-175px) at scale ≥1.0, standing flush on the floor with zero rise. No y-only
  placement fix closes that gap — it would require scaling the prop's own geometry at depth,
  which is Candidate B's territory (per-prop symptom patch), already rejected by `RULING-272`
  for leaving the systemic gap untouched. Chasing full closure here would mean re-opening a
  fork this org already settled. **Ruled: the residual gap at near-scale is a known, documented
  limitation** — the height-aware clamp is a real, monotonic improvement over the current no-op,
  not a claim of total resolution, and should be documented as such in its own code comment and
  SOW, not silently treated as "fixed."

## 2 — the lab furniture overlap: named, not built

`worldprops-SOW-25` measured that lab's ordinary anchored furniture (`OperatorDesk`,
`ModularShelf`, and most of the pool) already overlaps the skyline band by 53-66 units in the
shipped `GOLDEN_03` golden, at ordinary (non-small) scale — meaning `RULING-272` §2's premise
that lab's defect was "latent... since its anchored pool has no tower-height prop" **does not
hold.** This ruling accepts that finding as correct (re-verified independently, §0 above) and
**opens it as its own, separate, named restaufwand item** — not folded into the GoogieTower fix,
not decided here beyond acknowledging it is real. A future worldprops session should charter it
explicitly, with its own render-verify pass and (per §8 checkpoint 1) likely an operator
eye-check on whether the repositioned furniture still reads correctly in a lab scene, since by
definition every anchored prop in that golden would move.

## 3 — what this ruling does not do

- Does not charter or design the lab-furniture fix (§2) — a separate, future item.
- Does not choose a different margin, height source, or accept-the-gap-and-do-nothing option
  (SOW-25's option C) — (A) is chosen outright, not left as a further menu.
- Does not re-open Candidate A vs B vs the structural reserved-zone option — `RULING-272` §2
  settled that; this ruling is entirely about the *residual* gap Candidate A's literal formula
  left, discovered only by building and measuring it, per this org's TEXTUAL-vs-BEHAVIOURAL
  discipline.
- Does not touch restaufwand items 1/3/4 (width-aware dispersion, CeilingGrid, GROW-2) — already
  SHIPPED and gate-verified independent of this ruling, per `worldprops-SOW-25`'s own account,
  independently re-verified in §0.

## 4 — reception, and the next act

A `zeo-stream` (or the next worldprops seat) builds the `GoogieTower`-only height-aware clamp
per this ruling, citing it by number, using the `ANCHORED_HEIGHT`-style per-kind table SOW-25
already measured this session (survey method: worst-case variant height, same discipline as
`ANCHORED_FOOTPRINT`). Render-verify: the marketplace `GoogieTower` cases SOW-25 already
measured (small/mid/near scale) should show the small-scale case fully clearing and the mid-scale
case improved, with **no other prop kind moving** — since the clamp is scoped to `GoogieTower`
alone, a seed sweep showing any other kind's `y` changed would mean the scope leaked and needs
fixing before landing. Once landed, `worldprops-SOW-25`'s restaufwand item 2 is fully closed
(item 1 was "get the ruling," now done; item 2 is "build what's ruled"), and the stream may file
CLOSEOUT — the lab-furniture finding (§2 above) travels forward as a new, separate, named
carry-forward, not blocking this closeout.

— ducktyper Master (AGENT, RULING-206), 2026-08-17
