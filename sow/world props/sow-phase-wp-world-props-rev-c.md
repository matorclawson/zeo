# SOW — Phase WP: World Props & Scene System (Rev C — re-sequencing after 03a)

> **Rev C is written at the moment the operator's patience signal arrived.** Rev A
> is the contract; Rev B recorded the 03a design and the WP-03 split. Rev C records
> 03a *landed and correctly no-op*, captures the operator's three scene complaints
> as the WP-04 brief, and — grounded in fresh recon, not "probably" — puts a
> corrected sequencing decision to master. The menu that prompted this ("03b vs
> visible-win") was a false choice; Rev C dissolves it.

**Branch:** `feat/54-arxiv` · **HEAD:** `00e1a558`
**Status:** WP-00 ✅ · 00b ✅ · 00c ✅ · 01 ✅ · 02 ✅ (+02b/02c) · **03a ✅ LANDED (no-op, build green, 50/50 core tests)** · 03b designed · 04a scoped

---

## A. 03a landed — and "the scenes look identical" is 03a PASSING, not failing

03a threaded an optional `characterBand?` from the episode layer (`characterBandAt`
→ EnvironmentDispatcher) down through NarrativeStage → composeScene → buildScene →
placeSuspended, **carried but unread** (`void characterBand` at the demotion site;
promotion still `false`). By design it moves **zero pixels** — the proof of
correctness is that 915 renders byte-identical. So the operator's "all those scenes
look exactly the same" is the no-op acceptance holding, not a defect.

**This must be stated in both halves, because the felt-progress frustration is
trying to erase the first:** the plumbing was *necessary and correct* — the band
could not reach the engine without it (Rev B §C, a three-layer data-flow fact), and
four no-op cuts (00→01→02→03a) each correctly moved zero pixels — **AND** the
ratio of infrastructure-to-visible-payoff tilted too far. Both are true. The second
does not retroactively make the first wasted. WP-03a is settled green work.

**Cost paid along the way (recorded, not relitigated):** 03a's installer churn was
real and mine — an anchor-replace tool that misfired on a partially-edited tree,
producing a duplicate `const characterBand` declaration that broke the esbuild
bundle, plus an orphaned test shipped into a package (`@sa/comic-episodes`) whose
tsconfig only includes `src` and which has no vitest. Both fixed; the lesson is
recorded as a standing installer principle (§F). The convergence-installer design
(desired-state, not anchor-replace) is the durable fix.

---

## B. The operator's WP-04 brief (three complaints, captured verbatim as datums)

Looking at the rendered 915 beats, the operator named three things — and every one
is already in the program's own §B verdict (Rev B), now with byte-grounding:

1. **"2/3 of the space is wasted; the upper third is dead cream."** = Rev B §B.4,
   the 9x16 slice-crop discarding the upper band. Confirmed structural: scenes are
   authored as a landscape strip (viewBox heights 440–550 over a 1920 canvas),
   bottom-anchored by `preserveAspectRatio="xMidYMax slice"`.

2. **"Indoors look lame; we're not using living backgrounds as walls/floor, or as a
   moving sky/sun outdoors."** = Rev B §B.2/B.3. **Recon confirms WHY:** NarrativeStage
   line 291 `renderPropLayers = !isLiving` — living fields and prop scenes are
   **mutually exclusive today.** A classic variant (lab/factory/outdoor) gets *no*
   living atmosphere, only cream + props. The living-as-atmosphere idea is not yet
   wired at all.

3. **"The atom top-center looks cropped."** = a **real, standalone clip bug** (not
   merely a 9x16 symptom — recon settled this, see §D-1).

---

## C. The reframe master forced: 03b and the visible-win are DIFFERENT AXES

The prior menu offered "03b (pill story) vs 04a (depth)" as rivals. They are not on
the same axis:

- **03b fixes near-plane occlusion** — the promoted prop landing on Rod's face, the
  program's *founding defect*. It does **nothing** about the empty upper-third.
- **The operator's three pains are all the landscape-band-cropped-by-9x16 problem** —
  WP-04a territory. They do **nothing** about occlusion.

They are disjoint. "Do 03b first" does not *delay* the visible win, because 03b was
never going to fill the wasted space. And 03b is **small** (recon C: it's the flip
of one const + replacing `void characterBand` with a cure that reads the already-
exported `bandContainsProp`) and it is the cut that finally makes four cuts of
plumbing *do something* — deferring it past 04a leaves the wire unread longer, the
opposite of what the frustration asks. So 03b is not demoted; it's the plumbing's
payoff.

---

## D. Recon-grounded findings (the three "probably"s, now byte-facts)

**D-1. Cropped atom = standalone cheap fix (the surprise win).** The atom is an
orbital prop (`AtomicTree/Lamp/Sun` via `placeOrbital`). Line 789 clamps orbital
Y to `[24, svgH−24]` in viewBox space; `getEnergyCenters` returns Y over the full
`[0,svgH]`. So an orbital can land at vb-y≈24 — the very top of the authored band —
which `xMidYMax slice` then **crops**. The fix is a tighter top clamp on the
already-drawn `raw.y` (draw-neutral: post-clamp, no new rng), keeping orbitals out
of the sliced zone. **Small, standalone, visible. Candidate for the very next cut.**

**D-2. Living-as-atmosphere full-bleed = contained slice (the operator's loudest
win).** Recon B: NarrativeStage gates living/props apart (`renderPropLayers =
!isLiving`); but `SceneSpec.isLiving` already exists (line 79) and `slots` was built
for atmosphere (line 86). The contained change: mount the living field as a
full-bleed layer **behind** the prop layers for classic variants too (read a flag,
drop the mutual exclusion), filling the dead upper-third with a moving sky/wall —
**without** building the far/mid/floor slot recipe. Draw-neutral (sibling render
layer; `getEnergyCenters`/prop draws untouched). Taste-judged on stills. **Smaller
than full 04a; it is the "living-as-sky/wall" the operator asked for.**

**D-3. 03b is still just the flip.** Recon C confirms: `FOREGROUND_PROP_PROMOTION`
(line 727), the call-site demotion ternary (752-754), `bandContainsProp` +
`canvasRectToViewBox` exported, band carried-unread to placeSuspended. 03b = flip
the const + swap `void characterBand` for the cure. As designed.

---

## E. The recommendation to master (corrected from the menu)

A re-sequenced ledger that front-loads visible payoff from here on, with 03b kept
on the path because it's small and closes the founding defect:

1. **WP-03c — cropped-atom clamp** (NEW, tiny, visible). The cheapest visible win on
   the board: tighten the orbital top clamp so atoms stop getting sliced. Standalone,
   draw-neutral, one-function. Ships first because it's near-free and immediately
   visible. *(Numbered 03c to sit beside the band work; it's a scene-engine fix.)*

2. **WP-03b — character-aware promotion** (small, closes the founding pill defect).
   The flip + the pure draw-free cure, both repulse & attenuate behind the operator
   flag (§7-a), judged on the three promote beats + a 913 re-render. Pays off the
   plumbing.

3. **WP-04a-slice — living-as-atmosphere full-bleed** (contained, the operator's
   loudest win). Drop the living/prop mutual exclusion; render the living field
   behind props on classic variants to fill the dead upper-third. The thin slice of
   04a that recon (D-2) proved contained — NOT the full slot recipe.

4. **WP-04a-rest + WP-04b** — the full composition model (rooms, far/mid/floor
   slots, portrait/9x16 reframe) and the art pass. The bigger build, taste-gated on
   915 re-renders.

**Master's calls requested:** (a) ratify this re-sequence (03c → 03b → 04a-slice →
04a-rest/04b), or reorder; (b) confirm §7-a "both cures behind the flag" for 03b;
(c) bless splitting 04a into the contained atmosphere-slice and the rest.

**Operator-facing promise in Rev C:** every cut from here is scoped so the near ones
move frames. 03c and the 04a-slice are both visible; 03b moves the pill. No more
"trust me, this plumbing matters" cuts without a visible cut beside them.

---

## F. Standing principles added this rev

- **S4 — Front-load visible payoff.** The budget for no-op-by-design cuts is spent.
  Each remaining cut either moves frames or ships beside one that does. Four no-ops
  was correct engineering and exhausted the operator's patience for invisible work;
  honor that as a sequencing constraint, not a criticism of the no-ops.
- **S5 — Installers converge, they don't anchor-replace.** The 03a duplicate-decl
  break came from a tool that assumed a pristine tree. Desired-state convergence
  (check "is the correct result already present?" per touchpoint) is the standard;
  it's idempotent from any partial state. Never ship a test into a package without
  confirming its tsconfig `include` + a test runner exist.

---

## G. Carried forward (unchanged)

- §7-a A/B: both cures behind the flag (03b). §7-b: core stays in `@sa/core`. §7-c:
  prop-budget is a 04 taste call.
- Owed upstream: master's §7-a confirmation; the 909 run1/run2 one-liner.
- Housekeeping: branch ahead of origin unpushed; the WP-02→03a blob (now committed
  as `9a745d8f adding characterband worldprops`) wants a clean label per S1; the
  boЯ mirrored-sprite defect on right-position beats is out of WP scope (recorded
  for master's assignment).

## H. Ledger forward (re-sequenced)

WP-03c (cropped-atom clamp — tiny, visible) → WP-03b (character-aware promotion —
closes the pill) → WP-04a-slice (living-as-atmosphere full-bleed — fills the dead
space) → WP-04a-rest + WP-04b (full composition + art). WP-05 (PixiJS) still out of
scope. **Next concrete action on master's word:** cut WP-03c.
