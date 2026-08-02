# SOW — Phase WP: World Props & Scene System (Rev H — the cut-2 design, for master's ruling)

> **Rev H is the cut-2 design rev** — the role Rev B played for the WP-03 fork: surface the
> design and the calls *with byte evidence, pre-implementation*, so master rules before any byte
> of `buildScene` moves. Rev G shipped cut-1 (render-adapter prop depth, grounded-gated) and
> framed cut-2 as furniture-into-engine + dispatcher retirement; Rev H is the recon-grounded
> design of that cut, run against the **confirmed WP worktree** (`sovereignagents-wp/`, the
> branch-flip class now gone by construction). The headline: the recon **convicts the flat lab
> in one line of bytes** and **answers master's golden-re-bless discriminator decisively —
> cut-2 is pure repositioning, draw-neutral, no new rng.**

**Worktree:** `sovereignagents-wp/` · **Branch:** `feat/wp-world-props` @ `4168ba5d` (cut-1) ·
**Recon:** read-only, identity-gated, run against the confirmed WP tree · **core 61/61 green here**

---

## 1. The recon finding that scopes cut-2 (byte-grounded — the flat lab, convicted)

`placeAnchored` (`packages/core/src/sceneEngine.ts:684`) places every anchored prop at the
**same `y`**:

```
elements.push({
  kind, x,
  y: floorY,            // <-- EVERY anchored prop. Same y -> same depth. THE flat lab.
  scale, flip, opacity, zLayer: "background", ...resolveKindProps(kind, rng),
});
```

`GOLDEN_03` confirms it in the seed-pinned transcript: the four anchored rows are all on the
floor line —

```
["ComputeStack", 668, 437], ["ComputeStack", 1032, 437],
["OperatorDesk", 78, 437],  ["ComputeStack", 281, 437],
```

— while suspended props sit in mid-bands (`WallPanel` 303, `DataPipe` 323, `CAPSULE` 398) and
orbitals spread up the plane (50–256). **So cut-1's depth read correctly on suspended/orbital
spread but flat on anchored furniture — because the engine authors all anchored props at
`floorY`.** Cut-1 reads depth from `y`; the engine gives anchored props no `y`-spread to read.
This is S9 in the bytes: consistency (one floor line) is the flat trap.

---

## 2. The cut-2 design — spread anchored `y` across depth bands (engine sets `y`; cut-1 renders it)

**Mechanism (minimal, composable with cut-1).** In `placeAnchored`, replace the constant
`y: floorY` with a **deterministic depth assignment** that lifts farther props up the receding
plane:

- Derive depth `d_i ∈ [0, D_MAX]` for each anchored prop from its **already-drawn `scale`**
  (line 697): bigger drawn scale → nearer (`d≈0`, stays at/near `floorY`); smaller drawn scale →
  farther (`d→D_MAX`, raised up the plane). This **couples size and depth coherently** ("the
  bigger prop reads as the nearer one") and — critically — uses a value the rng *already drew*,
  so it adds no draw. (Index `i`/`count` is the fallback encoding if master prefers a
  position-slot model over scale-coupling; both are no-rng.)
- Set `y_i = floorY − d_i · BAND_RISE` (viewBox units). The hero prop (`i=0`, already the
  largest scale) anchors near; the rest recede.
- **The engine sets only `y`.** It does **not** touch `scale` — cut-1's render adapter already
  computes `depthTransform(propDepthFromY(el.y))` and multiplies `el.scale`, so the spread `y`
  *automatically* yields spread scale + stacked blur + the grounded contact shadow downstream.
  Cut-2 is therefore a **one-field change in the engine**; cut-1 does the rendering. The two cuts
  compose exactly as designed.

**Why anchored stays mid-ground, not sky.** `BAND_RISE` is bounded so anchored furniture spreads
through the lower plane (interleaving with the suspended band) but never climbs into the orbital
"far tree" layer. Near draws over far is already handled by cut-1's `bgOrdered` paint sort. No
z-contract change, no new pass.

**Tuning knobs (taste, 915-gated — not logic):** `D_MAX` (how far back anchored props recede),
`BAND_RISE` (the `y` lift at `D_MAX`). First-light values, tuned on the 915 re-render alongside
cut-1's `FAR_SCALE`/shadow knobs.

---

## 3. The discriminator master must rule on — REPORTED: pure repositioning, draw-neutral

**This is the load-bearing answer.** Master's contract: draw-neutral re-bless is the blessed
target; a new-draws re-bless comes back as its own ruling and must not ride in disguised. The
recon settles which case cut-2 is, with byte evidence:

- **`y` is currently a no-rng constant.** A4 enumerated every rng call in `placeAnchored`:
  `rng.pick`(kind, 696), `rng.r`(scale, 697), `dispersedX(rng.f…)`(x, 698), `rng.bool`(flip, 705),
  `rng.r`(opacity, 706), and `resolveKindProps(kind, rng)`. **`y: floorY` is not among them.**
- **The replacement adds zero draws.** `y = floorY − d_i·BAND_RISE`, with `d_i` a pure function
  of already-drawn `scale` (or `i`/`count`). No `rng.` call introduced; the object-literal draw
  order (flip → opacity → `resolveKindProps`) is unperturbed because `y` is evaluated before
  them and consumes no rng.
- **Therefore the kind-sequence, x, flip, opacity, draw-order, and draw-count are byte-identical;
  only `y` moves, and only for anchored props.** `GOLDEN_03` records `[kind, round(x),
  round(y)]`, so the diff is **exactly the four anchored rows' `y` column** (`…,437` → banded).
  The 12 suspended/orbital rows, every kind, and every x are untouched. The 03b cure assertions
  (`CAPSULE` left 423/398, right 646/378, cured) are on a **suspended** prop — untouched.

**Verdict reported to master: cut-2 is PURE REPOSITIONING — draw-neutral, no full re-bless
required.** This is the case master blessed to proceed on now.

---

## 4. The dispatcher-retirement call — grep-clean, but its own decision (S8)

Master's rule: grep every consumer; grep-clean → eligible for cut-2; entangled → its own cut.
The grep (B1–B3):

- **`FurnitureDispatcher` is mounted and live as a dispatcher** — imported and rendered in
  `EpisodeComposition.tsx:59,124` (`<FurnitureDispatcher furniture={activeFurniture} />`). Every
  other reference is a **comment, doc, or "the FurnitureDispatcher pattern" citation** (the
  Container/TextLayout/Notation dispatchers were modeled on it). So **the dispatcher is not dead**
  — exactly the S8 caution ("its depth path is dead ≠ the dispatcher is dead").
- **Its depth path is internal and cross-program-clean.** The `slotDepth`+`depthTransform` usage
  lives only in `FurnitureDispatcher.tsx:200–218` (→ a CSS `transform`). No other program imports
  that path.
- **But retiring it cascades.** B3 shows **`slotDepth`'s only consumer is `FurnitureDispatcher`**
  (`depthTransform` has two: cut-1's `worldProps` and the dispatcher). Retire the furniture depth
  path → `slotDepth` is orphaned → `slotDepth` + its test become dead code to clean. And it
  changes how the **901 furniture-coverage fixture** renders (furniture loses its depth CSS).

**Recommendation (WP bias, not a vote):** the grep is clean, so retirement is *eligible* for
cut-2 — but **sequence it as its own small cut (cut-2b), not bundled into the y-spread**, because
(a) it's a distinct design choice — *retire furniture to flat* vs *unify furniture into the same
`y`-keyed depth as background props* (the cleaner long-term, a bigger refactor); (b) it orphans
`slotDepth`, a cascade cleanup that deserves its own step; (c) it alters the 901 fixture, which
wants its own visual check; and (d) bundling muddies the y-spread's clean, provable golden
re-bless. **Master rules: bundle into cut-2, or sequence as cut-2b.**

---

## 5. The golden re-bless plan — its own committed step, separate from the placement change

Per master's hard condition (placement → replay → review diff → re-pin; never entangled):

1. **Commit A — the placement change** (`placeAnchored` `y`-spread only). No golden touched yet;
   `GOLDEN_03` goes red, expectedly.
2. **Replay** `buildScene(LAB, 3051192893, "9x16")`, dump the transcript, **diff against the
   current `GOLDEN_03`.** Prove the diff is **exactly the four anchored rows' `y` values** — same
   16 kinds in the same order, same x's, the 12 non-anchored rows byte-identical.
3. **Commit B — re-pin** the four moved `y` tuples in `GOLDEN_03`, with the before/after diff in
   the commit message as the justification. Golden green again.

Two commits, reviewable, so the re-pin can never hide drift. (If — contrary to §3 — a future band
model needs new rng, that is a full re-bless and comes back to master per the contract; §3 reports
it does **not**.)

---

## 6. Master's calls requested (Rev H)

1. **Ratify the y-spread design** (anchored `y` spread across depth bands, depth coupled to the
   already-drawn `scale`, engine sets `y` only and lets cut-1's adapter render the depth) — or
   rule a different depth encoding (e.g. an explicit position-slot model via `slotDepth`).
2. **Confirm the draw-neutral re-bless path** — §3 reports the discriminator: pure repositioning,
   no new rng, only the four anchored `y` tuples move. Confirm this proceeds now (vs requiring the
   full-re-bless treatment, which §3 shows is not needed).
3. **Rule the dispatcher retirement:** bundle into cut-2 (grep is clean) or sequence as cut-2b
   (WP bias — distinct decision, orphans `slotDepth`, touches the 901 fixture). And if sequenced:
   *retire-to-flat* vs *unify-furniture-into-`y`-depth* as cut-2b's shape.
4. **Tuning** (`D_MAX`, `BAND_RISE`) is taste, 915-gated — confirm it stays an operator stills
   call, not a master ruling.

---

## 7. Ledger forward (Rev H)

WP-00…02 ✅ → 03a/03c/03b ✅ → 04a Part A/B ✅ → **04a-depth cut-1 ✅ (render-adapter prop depth,
grounded-gated)** → **cut-2 (THIS REV — anchored `y`-spread in `buildScene`, draw-neutral; golden
re-bless as a separate step)** → **cut-2b (dispatcher depth-path retirement — bundled or sequenced
per master's §6.3 ruling)** → WP-04a-slice (living-as-atmosphere, dead upper-third) → WP-04b (art
pass: haze, `FAR_SCALE`/`D_MAX`/shadow tuning, 915-gated). WP-05 (PixiJS) out of scope, reinforced
by the pure-core `depthTransform`/`propDepthFromY` shape.

**Next concrete action on master's word:** on ratification, implement the `placeAnchored`
`y`-spread in the WP worktree as **Commit A**, replay seed 3051192893, post the transcript diff,
re-pin as **Commit B**, then render 915 to judge the lab finally reading with depth — and tune
`D_MAX`/`BAND_RISE` on the stills. No byte of `buildScene` moves before the ruling.
