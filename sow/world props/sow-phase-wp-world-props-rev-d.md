# SOW — Phase WP: World Props & Scene System (Rev D — first visible pixels, the floor split, Part B pending)

> **Rev D is the reconciliation rev.** Rev A is the contract; Rev B recorded the
> WP-03 split; Rev C re-sequenced after the operator's patience signal and dissolved
> the false "03b-vs-visible-win" menu. Rev D records what Rev C's re-sequence
> *produced*: the first WP cuts to move pixels toward the bar, all visible, all
> green — **03c (cropped atom), 03b (the founding pill, fixed), 04a Part A
> (variant-aware floor)** — plus the operator-found floor-grid defect that reshaped
> 04a, and the one cut now correctly **blocked on cross-program coordination
> (04a Part B)**. This is the rev master rules Part B from.

**Branch:** `feat/54-arxiv` · **HEAD:** `985cb56e` (confirm-pending)
**Status:** WP-00…02 ✅ · 03a ✅ · **03c ✅ SHIPPED+VISIBLE** · **03b ✅ SHIPPED+VISIBLE (pill gone)** · **04a Part A ✅ SHIPPED+VISIBLE** · **04a Part B → THIS REV'S DECISION** · 04a-slice + 04a-rest/04b queued · core 51/51 green

---

## A. The headline: the program moved pixels, and the founding defect is closed

Rev C promised "every cut from here moves frames." Three cuts delivered, in order,
each verified on the 915 stills — the program's first visible progress toward the
bar after four correct no-op cuts:

1. **WP-03c — cropped-atom clamp (SHIPPED, visible).** The top-center cropped atom
   was a `placeOrbital` prop at the clamp floor (vb-y 24) whose body crossed the
   `xMidYMax slice` line. Fix: orbital top clamp `Math.max(24,…)` → `Math.max(svgH*0.1,…)`
   on the already-drawn `raw.y` (zero new rng). **Draw-neutrality PROVEN by
   before/after transcript diff** (17 props unchanged, kind order preserved, only 4
   orbital y-values below the new floor moved, each clamped to it). Determinism
   golden re-pinned: 3 tuples (`StarburstOrnament 506:24→50`, `202:48→50`,
   `OrbitalDecoration 24:24→50`). Operator: "significant improvement." First WP
   pixel-move.

2. **WP-03b — character-aware promotion (SHIPPED, the pill is GONE).** The founding
   defect that named the whole phase — the blurred prop compositing on Rod's face —
   is closed. Promotion re-armed (`PROMOTION_ENABLED=true`), character-aware via a
   pure post-draw cure. Confirmed on all three promote beats (01 outdoor, 02 lab,
   06 factory): the would-promote prop now sits *beside* Rod, clear of his
   silhouette, keeping near-plane depth. 51/51 core green.

3. **WP-04a Part A — variant-aware floor (SHIPPED, visible).** The operator found,
   on the stills, that the tiled perspective floor rendered *globally* — under open
   sky (outdoor/garden) and in the void, where a tiled floor reads as broken. Fix:
   `PerspectiveFloor` gained a `variant` prop and a core `floorTreatment(variant)`
   classifier (`tiled`/`ground`/`none`); renders the grid only for indoor variants.
   Confirmed: outdoor/garden/void/living lost the wrong floor, indoor kept it. Pure
   CSS render-layer gate — no rng, no determinism impact, 51/51 unchanged.

**Banked principle (S4 paid off):** the front-loaded-payoff sequencing worked —
the operator's patience signal in Rev C was answered with three visible cuts, not
more plumbing. The budget for invisible work stays spent.

---

## B. WP-03b in detail (the cut that closed the founding defect)

**The mechanism.** At the demotion site in `placeSuspended`, x/y/flip/kindProps are
drawn into locals in identical order (draw-neutral by construction — the 03a draw
guard stays green), then a pure cure runs: `wouldPromote = PROMOTION_ENABLED &&
suspendedLayer.zLayer==="foreground"`; if it would promote AND a character band is
present AND `bandContainsProp(prop, band)`, apply the cure. The cure was extracted
to `applyPromotionCure(x,y,opacity,scale,suspendedLayer,band)` — a helper with **no
rng parameter**, so draw-neutrality is structural (it cannot draw), and the
extraction also resolved a sonarjs complexity-15 lint that the inline version
tripped.

**Both cures behind the flag (§7-a, master-blessed).** `PROMOTION_CURE: "repulse" |
"attenuate"`. Repulse slides the prop's x to the nearest band edge, clamped on-canvas
(`[SVG_W*0.04, SVG_W*0.96]`), zero rng — verified arithmetically for all three
promote beats (e.g. factory propX493 band[461,620]→381, clears, on-canvas). Attenuate
demotes to background at `ATTENUATE_OPACITY=0.55`.

**The test contract was REWRITTEN, not just re-pinned.** The WP-00 test "foreground
promotion disabled" asserted `zLayer.not.toBe(FG)` — a premise 03b deliberately
reverses. It became "character-aware promotion (WP-03b)": band-absent the capsule
PROMOTES (`toBe(FG)`) at its exact unchanged position/opacity/blur (the draw-neutral
pins survive verbatim — proof the restructure perturbed nothing); band-present the
cure clears it; only colliding props differ. The positional transcript golden
(`GOLDEN_03`, `[kind,x,y]` only) was untouched and stayed green throughout — the
zLayer flip isn't in it.

**⚠ THE A/B IS DEFERRED-AND-UNRUN, NOT DECIDED.** §7-a's acceptance was "build both
cures and A/B them on the stills." The flag-flip heredoc's grep missed the wrapped
flag line, so **the toggle never executed — all rendered stills are repulse,
attenuate was never rendered.** Repulse is CONFIRMED CORRECT (pill gone, depth kept,
reads right). But "repulse beats attenuate" is **not established** — it was never
compared. Recorded as unrun, not decided: if attenuate ever reads better on a beat
repulse handles poorly, the comparison is still owed. Deferral is fine (the founding
defect is closed regardless of which cure wins); freezing "repulse is the keeper" as
a settled finding is not.

---

## C. The floor-grid defect — the operator found it the right way (on the stills)

Reviewing the Part-A stills, the operator named a defect the program's own §B verdict
had pointed at but not localized: **the bottom-third perspective grid.** Byte-grounded:

- **Outdoor/garden:** a tiled perspective floor under open-air sky/hills/trees is
  WRONG. (Fixed by Part A — the grid no longer renders there.)
- **Indoor:** the tiled grid is the right instinct, BUT furniture and characters
  **float above it** — they don't rest on the floor. This is the BASELINE MISMATCH,
  measured: the grid sits `bottom:0, height:38%` (transformOrigin bottom-center, so
  its near edge is pinned at canvas-bottom); furniture at `bottom:5%`; characters at
  `bottom: floorLine` = **28%** (9x16); props at `bottom:26%`. **Four different
  ground references** → nothing shares a plane → things hover, the grid reads as a
  disconnected tile strip.

**The reframe:** Part A fixes *which floor renders* (the broken-on-outdoor/void
problem — DONE). Part B fixes *characters resting on it* (the indoor float). Two
different defects, correctly sequenced. After Part A, indoor scenes have the correct
floor but still-floating characters — strictly better than before, not incomplete.
(The operator was explicitly told indoor-float persists until Part B so Part A isn't
misread.)

---

## D. WP-04a Part B — the cross-program decision THIS rev hands to master

Part B (ground indoor characters to the floor) **cannot ship as a WP-private cut.**
The recon proved why, and it's exactly the "broad re-baseline hides a regression"
hazard master flagged — now with a concrete vector.

**The blocker (byte-confirmed):** `floorLine(aspectRatio)` (`core/narrativeUtils.ts`)
returns `28%`/`24%` — the character baseline — and is imported by **SEVEN files
across THREE programs:** FX's `bubblePlacementUtils.ts` (the -11 clearance contract),
`comic-slides/CharacterAdapter` (slides/C2), `CharacterRenderer`, `characterLayout`,
`VideoOverlayDispatcher`, `CharacterDispatcher`, and **a 913 notation golden**
(`episode-visuals/.../notationPanelGeometry.913.test.ts`). Changing `floorLine` to
ground indoor characters moves every character's feet in every program and would
shift FX's clearance math + the 913 golden.

**The geometry also forbids the naive fix:** `floorLine` is variant-blind (28% for
all), and the stills show outdoor characters stand CORRECTLY at 28%. Only indoor
floats. A global change fixes indoor and breaks outdoor. Part B needs a
**variant-aware baseline** — indoor lower, outdoor/void unchanged.

**Two shapes for master to rule on:**

- **Option 1 — variant-aware `floorLine` in core.** Cleanest single-source, but
  touches all 7 consumers + FX's clearance path + re-pins the 913 notation golden.
  → requires **FX Claude's blessing** on the clearance impact.
- **Option 2 — indoor-only offset at the dispatchers** (`CharacterDispatcher` +
  `FurnitureDispatcher`, where `floorTreatment==="tiled"`). Leaves `floorLine`
  frozen → FX/slides/golden untouched. Lower blast radius; the indoor baseline lives
  in the dispatcher (a local override) rather than core's single-source.

**WP Claude's bias (not a vote): Option 2** — it grounds indoor characters without
touching the FX-shared symbol or the 913 golden, a contained cut with no
cross-program contract risk. Single-source purity isn't worth re-pinning FX's
clearance contract for a composition tweak. **But this is master's call** — it's a
cross-program ownership question, and Part A's precedent (operator greenlit a
NS-only cut directly) does NOT extend to Part B because Part B touches shared core /
FX-shared dispatchers.

**Part B's verification gate (master's, carried):** no determinism golden pins feet,
so verification is **purely visual** — every changed indoor still must change BECAUSE
feet now rest on the floor, nothing else (eyeball lab/factory/server-room, not
wholesale); outdoor/void stills must be UNCHANGED (proof the variant-awareness held).
If Option 1: confirm the 913 notation re-pin is the intended re-grounding and FX
confirms clearance still holds.

---

## E. Master's calls requested in this rev

1. **Part B shape + ownership:** Option 1 (variant-aware `floorLine`, needs FX
   coordination + 913 golden re-pin) or Option 2 (indoor dispatcher offset, contained).
2. **Greenlight authority:** may the operator greenlight the chosen Part B directly
   (as with Part A), or does Option 1 specifically require FX-Claude sign-off first?
3. **The 03b A/B:** confirm it stays deferred-and-unrun (repulse shipped & correct,
   attenuate never rendered) — or direct that attenuate be rendered for the real A/B
   before 03b is closed.

---

## F. Standing principles (carried + added)

- **S4 — Front-load visible payoff.** Honored: 03c/03b/04a-A all visible. Budget for
  invisible cuts stays spent.
- **S5 — Installers converge, not anchor-replace.** Held across all three cuts.
- **S6 (NEW) — A verification that didn't run is unrun, not passed.** The 03b A/B
  toggle silently no-opped (grep missed a prettier-wrapped line) and was nearly
  recorded as "repulse decided." A check that didn't execute must be reported as
  unrun, never wearing the confidence of a run one. (Same family as the emphasis
  no-op and the seam that "looked clean.")
- **S7 (NEW) — Re-grep after every write; the formatter rewraps.** Two cut steps
  (03b extraction, 03c apply) failed first attempt because prettier wrapped a line
  the anchor matched pre-format. Anchor on live bytes after any write; prefer
  range-replace on stable boundary lines over whole-block string match.
- **S8 (NEW) — A shared symbol is not a private knob.** `floorLine` looked like a WP
  baseline; it's load-bearing for FX clearance + a 913 golden across 7 files.
  Before editing any `@sa/core` symbol, grep its consumers; if another program's
  invariant depends on it, hand to master for coordination, don't edit unilaterally.

---

## G. Carried forward / housekeeping (recorded, mostly non-blocking)

- **R3 — the 03c clamp is provisional-until-atmosphere.** Taste-tuned against cream;
  when the 04a-slice puts a living field behind it, re-judge atom positions against
  the new sky/ground. Tracking holds as predicted.
- **R2 — the 04a-slice must pin its draw-order contract** before building: mounting a
  living field on a classic variant introduces draws that don't happen today
  (`renderPropLayers=!isLiving` gates them off); state "field draws fully THEN props,
  pinned" and prove on re-render; confirm living-variant goldens unperturbed.
- **Commit hygiene (G1, recorded-not-rewritable):** `9a745d8f "adding characterband
  worldprops"` is PUSHED — it carries the 8 WP band-channel files (correct) plus
  FX's `scripts/sa-tail-seam-scan.mjs` (swept under a WP label) and the shared
  `.sa-applied-tarballs.log` (correctly versioned — the cross-track ledger; an
  earlier "entanglement" flag on it was WRONG and is withdrawn). Because it's pushed,
  doctrine forbids rewrite (record-don't-rewrite). Disposition of the stray FX file
  is master's + FX's. Going forward: explicit-path commits, never `git add -A` (the
  branch carries LS+WP+FX simultaneously; the shared log makes entanglement
  automatic).
- **`NarrativeStage.tsx.bak`** sitting in the tree — confirmed INERT (not git-tracked,
  zero references in source). Local editor litter; flag for cleanup, no tendril.
- **909 run1/run2** magick-compare one-liner still owed upstream (405,567px/~19.6% AE
  — render-nondeterminism-ticket vs nothing).
- **boЯ mirrored-sprite** defect on right-position beats — out of WP scope, recorded
  for master's assignment (character/sticker pipeline).
- §7-b: core stays in `@sa/core`. §7-c: prop-budget is a 04 taste call.

---

## H. Ledger forward (re-sequenced, Rev D state)

WP-03c ✅ → WP-03b ✅ (pill closed) → WP-04a Part A ✅ (variant floor) →
**WP-04a Part B (THIS REV — master rules shape + FX coordination: indoor characters
rest on the floor)** → WP-04a-slice (living-as-atmosphere full-bleed — fills the dead
upper-third; pins R2 draw-order; re-judges R3 clamp) → WP-04a-rest + WP-04b (full
composition model: rooms / far-mid-floor slots / portrait reframe + art pass,
taste-gated on 915 re-renders). WP-05 (PixiJS spike) still out of scope.

**Next concrete action on master's word:** rule Part B (Option 1 vs 2 + ownership),
then ship it — and indoor scenes finally read as rooms with Rod standing *in* them.
