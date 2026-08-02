# SOW — Phase WP: World Props & Scene System (Rev I — cut-2 shipped, the cut-2b shape for master)

> **Rev I is the cut-2-shipped rev.** Rev A is the contract; Rev B split WP-03; Rev C
> re-sequenced after the patience signal; Rev D handed Part B to master; Rev E captured the
> Paper Mario depth model; Rev F/G shipped cut-1 (render-adapter prop depth, grounded-gated);
> Rev H designed cut-2 for master's ruling. **Rev I records what Rev H's ruling produced —
> cut-2 SHIPPED: the flat lab is gone, anchored props now spread across depth bands, draw-neutral,
> committed (unpushed) — and the operator's first taste tune (`BAND_RISE 140→155`).** It then hands
> master the one open question: **cut-2b's shape**, where the recon **inverts master's prior lean**
> (furniture is slot-positioned, not `y`-positioned — "unify" is a refactor, not a reuse). This is
> the rev master rules cut-2b from, with the full program picture restored.

**Worktree:** `sovereignagents-wp/` (dedicated git worktree, permanently `feat/wp-world-props` —
the branch-flip class is gone by construction) · **Branch:** `feat/wp-world-props`, ahead of
`origin` by 4, **unpushed** · **Status:** WP-00…02 ✅ · 03a/03c/03b ✅ · 04a Part A/B ✅ · 909 ✅
closed · **04a-depth cut-1 ✅** · **cut-2 ✅ SHIPPED (anchored y-spread, draw-neutral; `BAND_RISE=155`)**
· **cut-2b → THIS REV'S DECISION (recon done, shape unruled)** · **core 65/65 green** (61 + 4 new
`anchoredDepthFromScale` tests)

---

## A. The headline: cut-2 shipped — the flat lab is gone

Rev H convicted the flat lab in one line (`placeAnchored` set `y: floorY` for every anchored prop)
and reported the discriminator: spreading those `y` is **pure repositioning, draw-neutral**. Master
ratified all four calls (y-spread with scale-coupling; draw-neutral re-bless required exactly as
planned; cut-2b sequenced not bundled; `D_MAX`/`BAND_RISE` operator-tuned within the orbital-band
bound). cut-2 shipped to that ruling and **the lab now reads with depth on the 915 stills** — the
desks/racks sit at distinct depths instead of one flat row (server-room and factory stagger the same
way; the grounded gate from cut-1 keeps void/starfield/lattice/empty-cluster free of anchored
furniture and floating shadows).

**Pre-Commit-A conditions (master's two), both resolved on live bytes before any edit:**
- **Ordering** — `scale` is a pre-drawn `const` at `sceneEngine.ts:697`, before the push literal at
  700; computing `y` from it has no property-eval-order dependency. Confirmed.
- **Encoding** — replay of seed `3051192893` showed the four anchored props' drawn scales are
  **distinct** (`[1.1307, 0.8503, 0.9587, 0.77]`, distinct=4) → **scale-coupling** (the coherent
  encoding: bigger drawn scale → nearer), not the index-banding fallback.

**The mechanism (one field in the engine, composes with cut-1):**
- New pure helper `anchoredDepthFromScale(scale)` in `@sa/core/depthTransform.ts` (sibling of
  `slotDepth`/`propDepthFromY`): `t = (1.18 − scale)/(1.18 − 0.64)` clamped, `× ANCHORED_DEPTH_MAX
  (0.9)`. Exported via `index.ts`; 4-corner unit test.
- `placeAnchored`'s one push field changed: `y: floorY` → `y: floorY − anchoredDepthFromScale(scale)
  · ANCHORED_BAND_RISE`. The engine sets **only `y`**; cut-1's render adapter reads the spread `y`
  via `depthTransform(propDepthFromY(el.y))` and produces the spread scale + stacked blur + grounded
  contact shadow downstream. The two cuts compose exactly as Rev H designed.

**The draw-neutral re-bless (master's required §5 two-commit plan, executed):**
- **Commit A** `ccd70a6d` — placement only; golden goes red by design.
- **Replay gate** — `buildScene(LAB, 3051192893, "9x16")` diffed against `GOLDEN_03`:
  `DIFFCOUNT changed=4 nonY=0` — exactly the four anchored rows, `y` only, all
  `ComputeStack`/`OperatorDesk`; the 12 suspended/orbital rows, every kind, every x byte-identical.
  Analysis predicted, replay verified.
- **Commit B** `29682b05` — re-pin `GOLDEN_03`'s four `y` (`668:437→425`, `1032:437→360`,
  `78:437→385`, `281:437→341`), the diff in the commit message. Golden green.

**The operator's first taste tune (Call 4, on the stills):** the spread read but gently, so
`ANCHORED_BAND_RISE 140 → 155`, landed as one replay-gated commit `fa936269` (gate confirmed
`changed=4 nonY=0` still; golden re-pinned from the live replay to `424/352/380/331`). **Operator's
read on 155: still slightly timid — `~170` is the eventual target**, banked as a one-commit tune for
the WP-04b art pass (each tune = a small golden re-pin; the mechanism is locked, only the knob
moves).

---

## B. Infrastructure changes this arc (recorded — they reshaped how WP works)

- **Worktree migration (master-led).** Every track previously shared ONE working checkout; any tab's
  `git switch` flipped `HEAD` for all of them — the root cause of repeated branch pollution across
  WP/BR/LS/FX. Fixed with `git worktree`: WP now works exclusively in `sovereignagents-wp/`,
  permanently on `feat/wp-world-props`. **The branch can no longer flip under a recon** — identity is
  structural, not vigilance. Sibling worktrees: `…-platform` (`feat/54-arxiv`, integration only),
  `…-br`, `…-ls`.
- **Per-track exclusive branches.** WP commits/pushes only to `feat/wp-world-props`; `feat/54-arxiv`
  is integration (reviewed merges at milestones). The `git add -A` shared-branch sweep that bit all
  four tracks is structurally retired (S1 + worktrees).
- **SOW repo split.** SOWs live in `sovereignagents-sows/sow/worldprops/` (this repo), **not** the
  platform tree. Revs A–I are here. (Housekeeping note: `rev-g` and `rev-g-2` both exist — a
  double-commit of Rev G; flagged for the SOW-repo curator, not WP's to rewrite.)
- **`.sa-applied-tarballs.log`** is now untracked per-worktree install-state; never a WP commit
  artifact; its handling is master's.
- **`.env`** copied into the worktree from `…-platform/.env` (env-level secrets, gitignored;
  confirmed invisible to git) so 915 materialize/render runs; media/music/font vaults re-linked.

---

## C. cut-2b — the decision THIS rev hands to master (recon done; the lean inverts)

Master sequenced cut-2b separately (Rev H Call 3) and leaned *unify-furniture-into-`y`-depth*, to
rule when its recon landed. The recon landed — full read of dispatcher + schema + a real component —
and it **inverts the lean**.

**C-1. The decider: furniture is SLOT-positioned, props are Y-positioned — two different models.**
A furniture item declares its place as a grid keyword, not a coordinate: `position:
FurniturePosition` — a 9-cell grid (`"bottom-left"`, `"top-right"`, `"center"`, `"bottom"`…,
`episode-ir/constants.ts:288`), the same vocabulary characters use. `FurnitureDispatcher` turns that
into a CSS `POSITION_STYLE` box plus the depth `transform` (`:195, :217–218`). **There is no
`floorY` and no `y` coordinate in the furniture placement path** — every `y:` in the furniture tree
is internal SVG drawing (Dashboard sparkline points, StickyNotes offsets, FramedPosters wall-jitter),
never placement. Contrast `placeAnchored`: numeric `y` on a `floorY` line, depth from drawn scale,
the whole cut-2 mechanism keyed on `y`. **So props and furniture run genuinely different positioning
systems — a numeric floor line vs a grid slot.**

**Consequence:** "unify furniture into the same `y`-keyed depth as props" is **not a reuse of
`placeAnchored`'s model — it's an invention.** Furniture has no `y` to spread; unify means giving
furniture a numeric floor it doesn't have (a slot→`y` projection, or rebuilding furniture placement
onto `buildScene`'s coordinate model), touching the schema, the dispatcher, and authored items. That
is a real refactor, not the small cleanup cut-2b was scoped as. **The recon inverts the prior lean:
unify is the big cut; retire-to-flat is the small one.** master's "read whether unifying is a clean
reuse or a tangle" → **it's a tangle** (the two models don't share a coordinate).

**C-2. Reachability: live across 8 fixtures, fixtures-only.** `activeFurniture =
activeMoment?.furniture ?? []` (`EpisodeComposition.tsx:97`) → any moment can carry furniture, fed
to `<FurnitureDispatcher>` (:124). **8 episode files author furniture** (901 plus 903–909), not the
single dead 901 track Rev H assumed. The depth path is exercised broadly across the fixture suite —
but no shipping content episode uses it yet. Retiring its depth flattens furniture on those 8
fixtures (none shipping; each wants a glance).

**C-3. Depth path + orphan cascade: as predicted, grep-clean.** The block to retire
(`FurnitureDispatcher.tsx:200–204, 218`): `slotDepth(item.position)` → `depthTransform(depth)` → a
CSS `scale()/translateY()` on the furniture div — self-contained, no cross-program consumer.
`slotDepth`'s **only** non-test consumer repo-wide is this single call; retiring the path orphans
`slotDepth` (`depthTransform.ts:51–56`) **and** its 6-line unit test — the cleanup tail.
`depthTransform` itself stays (cut-1's render adapter consumes it), so only `slotDepth` cascades.

**C-4. The three shapes (with the third the recon surfaced):**

| | Retire-to-flat | Unify into `y`-depth | Defer |
|---|---|---|---|
| Scope | delete depth block + orphaned `slotDepth`/test | invent furniture `y`, rewire onto buildScene's model | leave the working path |
| Files | 1 dispatcher + 1 helper + 1 test | schema + dispatcher + every authored item | none |
| cut-2b as scoped? | yes — small, grep-safe | no — a real refactor | n/a |
| Cost | 8 fixtures lose a subtle slot-depth CSS | furniture+props share one depth pipeline (S5) | nothing changes |
| Risk | low | high (touches the authoring contract) | none |

**WP's read (stated plainly so master can discount it): defer is the honest call.** cut-2 already
delivered the real depth win on the live prop path. Retire-to-flat discards a working capability
(furniture's slot-depth) for a marginal cleanup; unify is a refactor with no shipping consumer to
justify it yet. Neither is urgent. The unify *end-state* is still the nicer architecture (one depth
pipeline, S5) — but it should be designed against a real furniture-authoring episode, not invented
speculatively. **It's master's pipeline call; ruling needed before any furniture byte moves.**

---

## D. Master's calls requested (Rev I)

1. **Rule cut-2b's shape:** **retire-to-flat** (small, grep-safe, WP ships immediately cut-2-style:
   explicit paths, fixture re-render), **unify** (a refactor — WP writes the design first, as with
   cut-2, against a furniture-bearing fixture), or **defer** (WP's read — close cut-2 as the depth
   deliverable; `slotDepth` stays consumed; revisit when a shipping episode authors furniture).
2. **Push authority for cut-2 (4 unpushed commits).** cut-2 + tune are committed unpushed on
   `feat/wp-world-props` (kept amend-friendly). Confirm WP pushes now, or holds for the `~170` tune
   and/or the cut-2b ruling so they land together. (The `~170` tune is amend-friendly only while
   unpushed.)
3. **Confirm `BAND_RISE` tuning stays operator stills-work** within the structural bound (anchored
   never climbs into the orbital band) — `~170` pending, applied at the WP-04b art pass not now.
4. **03b A/B (carried, S6, still owed):** confirm it stays deferred-and-unrun (repulse shipped &
   correct; attenuate never rendered), or direct the attenuate render for the real A/B.

---

## E. The honest gap list (whole-program, against the operator's bar: 70% Kurzgesagt at daily cadence)

1. **Deliberate prop depth — DONE (cut-1 + cut-2).** The headline gap from Rev E is closed for the
   prop path: anchored props spread across depth, scale/blur/contact-shadow follow, grounded-gated.
2. **Furniture depth — the cut-2b open question (§C).** Working but on a separate slot-model path;
   retire/unify/defer pending master.
3. **The dead upper-third — STILL OPEN (WP-04a-slice).** Every 9x16 still has empty cream/grey above
   the scene; the living-as-atmosphere full-bleed slice fills it. The operator's longest-standing
   complaint; untouched by cut-1/cut-2 (those work the lower plane).
4. **`BAND_RISE` taste — `~170` pending** (E/§A), a one-commit tune at the art pass.
5. **Atmospheric perspective / haze — OPEN (WP-04b).** Far props are full-saturation; a
   depth→opacity/desaturation ramp is cheap and high-impact. The `FAR_BAND_FRAC` knob is in place.
6. **Living variants still bare (08/10/11) — OPEN.** Field renders, no props/depth at front; reached
   by the atmosphere-slice + depth model.
7. **03b A/B deferred-and-unrun (S6)** — repulse correct, attenuate never compared.
8. **boЯ mirrored-sprite** on right-position beats — out of WP scope, owed to master for the
   character/sticker pipeline.

---

## F. Carried / housekeeping (recorded)

- **Commit provenance (record-don't-rewrite, S11).** cut-1's first five files landed in an earlier
  mislabeled pushed "sows" commit; only the worldProps gate is in cut-1's labelled `4168ba5d`.
  Pushed → recorded, not rewritten. cut-2's commits (`ccd70a6d`/`29682b05`/`fa936269`) are clean,
  explicit-path, unpushed.
- **`rev-g` / `rev-g-2` double-commit** in the SOW repo — flagged for the curator; WP used the clean
  next letter (`rev-i`) to avoid forking the rev sequence.
- **verify-full is pre-existing RED (non-WP).** Failures in audio/voice/studio (`retime-stage`,
  `voice-loader` `@sa/studio/character`, `cache-key`) + a `render-diagnostics` orchestration flake;
  none imports WP surfaces. A broad gate red for unrelated reasons can't certify any cut (S6) → WP
  self-certifies on per-package gates (core 65/65 + episodes lint). Flagged for the audio owner.
- **909 — CLOSED** (Rev E): controlled re-render AE=0; the 19.6% was a one-off uncached-render
  sub-frame sample, not a determinism break.
- **`NarrativeStage.tsx.bak`** — inert editor litter, flag for cleanup.
- §7-b: core stays `@sa/core` (rule-of-three; `depthTransform`/`propDepthFromY`/`anchoredDepthFromScale`
  reinforce the pure-core contract a future PixiJS adapter would consume). §7-c: prop-budget is a
  WP-04b taste call.

---

## G. Standing principles (full set, S1–S11)

- **S1** — explicit-path commits; never `git add -A` (the integration branch carries WP+FX+BR+LS).
- **S2** — grep-first / live-bytes-win; replay the seed before theorizing.
- **S3** — stills are the verdict.
- **S4** — front-load visible payoff.
- **S5** — installers converge (idempotent from any partial state), fail-loud anchors on live bytes.
- **S6** — a verification that didn't RUN is unrun, not passed.
- **S7** — re-grep after every write; the formatter rewraps; view before editing.
- **S8** — a shared symbol is not a private knob; grep consumers before editing `@sa/core` or a
  shared dispatcher.
- **S9** — consistency is not depth; the shared plane is the flat trap; the spread across a depth
  axis IS the dimensionality.
- **S10** — deliver runnable artifacts, not fragile pastes: `.sh` installers, surgical one-liners,
  `node --input-type=module` (works on Node 18 and 22) — never bare `import` in a pasted node block.
- **S11** — confirm branch identity before every git action; a shared branch sweeps; verify
  branch+upstream and staged scope (explicit paths + count) before commit; unpushed mislabel →
  `reset --soft` + re-scope; pushed → record-don't-rewrite. (Now structural under worktrees, but the
  staged-scope assert stays.)

*Tooling note (this arc):* every cut-2 step that touched the tree was a fail-loud idempotent `.sh`
launched from a guarded launcher (`cd` worktree → assert branch + file sha256 → run). The
`y: floorY` anchor mis-fire (it appears twice — 619 outside `placeAnchored`, 703 inside) was caught
by the preflight before any edit, and the anchor was made surgical (the unique `y/scale/flip` run).
S5/S7 in practice.

---

## H. Ledger forward (Rev I)

WP-00…02 ✅ → 03a ✅ → 03c ✅ → 03b ✅ → 04a Part A ✅ → 04a Part B ✅ → 909 ✅ closed →
**04a-depth cut-1 ✅** (render-adapter prop depth, grounded-gated) →
**cut-2 ✅** (anchored `y`-spread, draw-neutral; `BAND_RISE=155`, committed unpushed; `~170` banked) →
**cut-2b (THIS REV — shape unruled: retire / unify / defer; recon inverts the unify lean)** →
**WP-04a-slice** (living-as-atmosphere full-bleed — fills the dead upper-third, the loudest open gap;
R2 draw-order to pin; re-judges the 03c clamp) →
**WP-04b** (art pass: atmospheric haze, `FAR_SCALE`/`BAND_RISE`-to-~170/shadow tuning, palette
discipline — taste-gated on 915). WP-05 (PixiJS spike) out of scope, reinforced by the pure-core
depth shape.

**Next concrete action on master's word:** rule cut-2b (retire/unify/defer) + push authority. On a
retire ruling WP ships it cut-2-style immediately; on unify WP writes the design first; on defer WP
pushes cut-2 and moves to WP-04a-slice (the dead upper-third) — the loudest remaining gap on the
operator's bar.
