# SOW — Phase BR: Spiky-Shout Anticlash (collision bbox) + Saga Handoff

**Status:** OPEN — next cut after the placement saga's structural finish (Tier 2) landed.
**Owner role:** Phase FX (BR-track bubble engineer). No direct repo access; an operator
(riverar, macOS/zsh) runs copy-paste bash and pastes results + render PNGs. "Master Claude"
gives binding rulings. THE RENDER is the only aesthetic verdict; the operator's eye on the
render is the verdict's instrument and has been correct at every step of this saga.

---

## 0. ORIENTATION FOR A FRESH CLAUDE (read first)

You are picking up a long-running, render-driven debugging collaboration on the
`sovereignagents` comic-rendering monorepo. The bar is ~70% Kurzgesagt quality at DAILY
cadence, so bubble placement and rendering must be **correct-by-construction**, not patched
per-episode. The operating doctrine, banked over many cuts:

- **The render is the verdict.** When the render contradicts a green instrument, the
  instrument is measuring the wrong thing. Do NOT tune against a model the render
  contradicts. (Multiple arithmetic models were burned in this saga before this was
  internalized — when two models disagreed with the render, the correct move was to STOP
  and bring the render verdict, not build a third model.)
- **Read the bytes before building.** Grep/read the actual transform to its end before
  changing any formula. Mis-modeling then reading-to-correct is the discipline WORKING, not
  failure. (The B-tail arc was mis-modeled 3x; each read corrected it.)
- **One-source-both-consume.** When two subsystems must agree on a quantity, compute it ONCE
  and have both read it, so they cannot diverge. This pattern fixed the grounding bug
  (`groundedBottomPx`), the tail-reach detector/waiver (`TAIL_REACH`), and is the lens for
  the present cut (the spike-reach constant must drive BOTH geometry AND the scored size).
- **Structural-over-behavioral + minimal-blast-radius.** Prefer a fix that fires only in the
  broken case and leaves working paths byte-identical. Prefer mirroring a working mechanism
  over refactoring shared code that ships. (Tier 2 mirrored the down-tail rather than
  generalizing `emitRingControlPoints`, to avoid regression risk on the shipping path.)
- **Installer discipline.** Patches apply via a Node patcher with: read-only pre-flight,
  count==1 LITERAL anchors (line-array joins to avoid template-literal nesting), `.bak`-once,
  esbuild SYNTAX sentinel with auto-revert, grep-verify edits present. APPLY != COMMIT.
  Confirm worktree+branch before any git op. Stage explicit paths, NEVER `-A`.
  **Transfer patchers via a downloadable file + sha256 gate** (a heredoc placeholder once
  caused three wasted apply cycles running a stale `/tmp` file — always verify the sha before
  running, and check the edits are actually present after).
- **One-defect-per-cut.** Clean the measurement instrument before measuring. Logged
  follow-ons wait; they do not creep into the current cut.

### Worktrees / paths (verbatim)
- BR code: `~/repos/profrodai/sovereignagents/sovereignagents-br/` (branch
  `feat/br-bubble-redesign`, permanent worktree). **This is where the code cut happens.**
- SOWs: `~/repos/profrodai/sovereignagents/sovereignagents-sows/sow/speechbubble/` (branch
  `main`). **SOWs commit HERE via heredoc, NEVER the code tree.**
- Render output: `/Users/riverar/Documents/SA_Media/renders/episodes/<slug>/midpoints/`
- Build stills: `make episode-midpoints episode=<slug>`. Compile: `make episode-compile`.
- The sandbox `$HOME` is `/root` (commands there fail; the REAL repo is on the operator's
  machine). Reason from source dumps in-hand; emit bash for the operator to run.

### Current committed tip (branch `feat/br-bubble-redesign`)
```
77da383f phase-br-sidetail (Tier 2): organic side tail as a single spline contour
b3c09c2c phase-br-bubble-pad: organic box = content + horizontal padding
9df4e3fe BR: bubble-placement test fixtures + pre-derived action IR
242eb519 BR: gitignore all scratch patch backups (*-bak)
a2a2a063 phase-br-placement: complete the placement saga (rekey + f=0.26 + tailAnchorY + B)
913cb0c4 phase-br-grounding: scene-aware grounding unification (groundedBottomPx)
```

---

## 1. WHAT JUST LANDED (the placement saga — COMPLETE)

The multi-root-cause bubble-placement saga is structurally complete and committed. In order:

1. **Grounding unification** (`913cb0c4`): the bubble anchorYPx was scene-blind (422px gap
   for indoor chars) while the sprite grounds scene-aware. Unified onto `groundedBottomPx`
   in `@sa/core`. Probe runs green scene-aware.
2. **Placement correctness** (`a2a2a063`): HEAD_ANCHOR rekey + `f=0.26` (render-calibrated
   eyeline for profrod; mator/quackster unchanged on the grounded box); `tailAnchorY`
   aim-source unification (body and tail share head-Y); **B** = the "bubbles go above OR
   beside" completion: B1 tail-reachability penalty (continuous, reach-derived) detects when
   an above-slot strands the fixed tail; the side-base waiver lets the side slot win when ALL
   above-slots strand; `computeTailDir` emits left/right for side slots so the promoted side
   slot gets a connecting side tail.
3. **bubble-pad** (`b3c09c2c`): organic box = content + horizontal padding (BOX_PAD_X=32).
4. **Tier 2 — side tail as single spline contour** (`77da383f`): the organic SIDE tail is
   now part of the spline body contour (mirror of the down-tail detour onto the vertical
   axis: `resolveSideTail`, `pickSideAnchorIndex`, the `shoulderT`/`shoulderB` vertical-damped
   emit branch, `reEncloseSideTailed`, `buildSideTailedControlPoints`; splice-one-anchor-
   for-three preserves 3k+1; tip at `xE ± TAIL_H` outside the box via `overflow:visible`;
   ZERO new constants; aims at the head via the already-plumbed `tailAnchorY`). The CSS
   triangle (margin AND polygon) is suppressed for organic side tails so only the spline
   renders. Down-tail goldens (31) stay green. Render-verified on 921 beat 05.

**Render verdict on Tier 2:** operator confirmed the organic side bubble "looks quite nice" —
single object, body and tail one contour, cannot misalign, no alignment constants left.

---

## 2. THIS CUT — Spiky-Shout Anticlash (collision bbox) [#2]

### Symptom (render-confirmed, 921 beats 07/08/09)
The spiky **shout** bubbles (quackster's "Pow!", "Wham!", "Boom!" — the starburst shape)
**overlap the character**. The anticlash (collision-avoidance) system does not push them
clear. On 921 the shout starburst is drawn on top of / across the duck sprite.

### Likely root cause (BYTE-CONFIRM before building — do not assume)
The placement scorer scores candidates using the bubble **box rect** (from
`estimateBubbleSize` → w,h). The spiky **starburst extends BEYOND its box**: the spikes
radiate outward past the box edges by `SPIKY_SPIKE_LEN` (22) `+ SPIKY_VALLEY_MARGIN` (8) in
`organicBubbleGeometry.ts`. So the scorer believes the bubble is box-sized, avoids collisions
on that box, but the SPIKES poke past it into the character. This is the same
**scored-extent vs rendered-extent mismatch** class as the grounding bug (the instrument
measured the wrong extent).

### What the fresh Claude MUST confirm from bytes first (C-first / read-before-build)
1. **Do shout bubbles go through `placeBubble` / `scoreCandidate` at all**, or a separate
   placement path? (Check `BubbleDispatcher.tsx` — how shouts are dispatched and whether they
   pass a speakerRect/anchor and dims into placement. If shouts bypass the scorer entirely,
   the fix is different: they need to ENTER the anticlash path, not just report a bigger box.)
2. **Does `estimateBubbleSize` account for the spike extent**, or only the text box? (Almost
   certainly only the text box — confirm.)
3. **Is the gap exactly `box` vs `box + SPIKY_SPIKE_LEN + SPIKY_VALLEY_MARGIN`?** Measure the
   rendered starburst extent against the scored rect on beats 08/09.
4. Is the shout's `edgeStyle === "spiky"` known at the placement layer? (The scorer is in
   `@sa/core` `bubblePlacementUtils.ts`; the spike constants are in `comic-primitives`
   `organicBubbleGeometry.ts` — a package boundary. The spike-reach value may need to cross
   it, or be mirrored as a single source. Mind the one-source rule: do NOT hardcode `30` in
   the scorer if `SPIKY_SPIKE_LEN + VALLEY_MARGIN` is the truth — derive it.)

### Fix DIRECTION (not prescriptive — the render + master rule the final shape)
Make the scorer aware of the spiky EXTENT so the anticlash avoids the true rendered bounds:
- **Option A:** `estimateBubbleSize` (or a spiky-aware wrapper) returns a larger box for
  spiky bubbles = text box + spike reach on each side. Then the existing scorer terms
  (speakerOverlap, faceOcclusion, otherCharOverlap) avoid the true extent automatically.
- **Option B:** the scorer adds the spike margin to the collision test when the bubble is
  spiky (a spiky-aware inflation in `scoreCandidate`).
- **One-source requirement:** the spike-reach quantity (`SPIKY_SPIKE_LEN + SPIKY_VALLEY_MARGIN`)
  must be the SINGLE source feeding both the geometry (which already uses it) and the scored
  size (so they cannot diverge — if someone later changes the spike length, the scored size
  tracks automatically). This likely means exporting the reach from `organicBubbleGeometry.ts`
  and consuming it at the placement layer, or defining it once where both can read it.

### Acceptance (the render, both halves)
- **FIX half:** 921 beats 08/09 (spiky shouts at top/mid) — the shout no longer overlaps the
  character; the anticlash pushes it clear (above/beside, like speech bubbles).
- **CONTROL half:** speech/down/side bubbles and NON-spiky shouts are byte-stable — the spiky
  inflation fires ONLY for spiky bubbles, so nothing else moves. (Prove the non-spiky cases
  don't regress, the same discipline the grounding fix and B1 used.)
- Tune any inflation/weight on the RENDER, not arithmetic (scorer weights are render-
  calibrated in this codebase, like `f` and the B1 weight).

### Scope guardrails
- This is ONE defect: the spiky shout collision bbox. Do not fold in the all-organic cut
  (below) or any other follow-on.
- Spiky shouts are ALWAYS tailless (the starburst is the affect) — do not touch tail
  machinery. The fix is purely the scored EXTENT, not the bubble's shape.

---

## 3. LOGGED FOLLOW-ONS (NOT this cut — do not start without a ruling)

- **A. All-organic bubbles (retire CSS rounded-rect).** OPERATOR-APPROVED in direction:
  "all speechbubbles rendered as a single object." Beat 01 (a CSS rounded-rect bubble) still
  renders a phony two-pieces-glued tail because it is NOT organic. The right fix is to make
  ALL speech bubbles organic (so they get the single-contour spline tail), retiring the CSS
  rect+triangle path. **REQUIRES AN AUDIT FIRST:** where is the CSS rounded-rect path still
  used (thought bubbles? captions? any bubble type that depends on it), and does flipping the
  default to organic regress anything? This is a redesign-scope cut, sequenced AFTER #2.
- **B. frameCaption position (#4).** `CaptionsDispatcher.tsx:41` renders frameCaption at
  `top:6%` (collides with top-row chars at top:4%) while the spec (MOMENT_FORMAT_SPEC §3.7)
  says frameCaption is "bottom chrome." Spec-vs-impl contradiction; needs master input + a
  shared-rendering owner. Logged, waiting.

---

## 4. KEY FILES & SYMBOLS (verbatim, for fast orientation)

- `packages/core/src/bubblePlacementUtils.ts` — `placeBubble`; `generateCandidates` (above-
  left/center/right + side-left/side-right slots; `gap = TAIL_H + 10`); `scoreCandidate`
  (ANTICLASH scorer — weights `W`: speakerOverlap 1000, faceOcclusion 2000 (strongest),
  otherCharOverlap 1200, otherFaceOccl 1600, offscreen 1500, bubbleOverlap 800,
  distFromAnchor 0.4, slotPreference 10, **tailReachability 1.2** added in B1);
  `SLOT_BASE_PENALTY` (above-center 0, above-left/right 1, side 3) — side-base WAIVED when
  `allAboveStrand`; `computeTailDir(rect, anchor, slot?)` — emits down-*/up-* for above
  slots, left/right for side slots; `estimateBubbleSize(text, fontSize, maxW)` → {w,h} via
  `charW=fontSize*0.56`, `h = lines*fontSize*1.38 + 24` (NOTE: a SECOND height estimator,
  `estimateBoxHeight` in organicBubbleGeometry, uses 1.35/0.52 — a ~2-3px delta exists; a
  one-source unification of the two estimators is a noted potential cut if the render ever
  flags the drift); local `TAIL_H = 46`, `TAIL_REACH = TAIL_H + 10` (single source for B1 +
  the all-above-strand detector + side-base waiver).
- `packages/comic-primitives/src/organicBubbleGeometry.ts` — `boxOrganicPath` (smooth/spiky/
  cloud edge styles + down-tail detour + **side-tail detour (Tier 2)**); spiky path:
  `SPIKY_SPIKES=13`, **`SPIKY_SPIKE_LEN=22`**, **`SPIKY_VALLEY_MARGIN=8`**, `SPIKY_TAIL_DROP`;
  `buildSpikyAnchors` (the starburst that extends past the box — THE EXTENT THE SCORER DOESN'T
  KNOW); 3k+1 enclosure invariant runtime-guarded; `resolveDownTail`/`resolveSideTail`;
  `emitRingControlPoints` (shoulderR/L down branch + shoulderT/B side branch);
  `assertTailedContour`.
- `packages/comic-primitives/src/organicBubbleBody.tsx` — `OrganicBubbleBody`; computes
  down + side tails; threads `tailAnchorX` + `tailAnchorY`; folds tail centers into the seed
  key (append-only when a tail renders → goldens byte-identical); `overflow:visible` on the
  spline SVG (this is what lets tails extend past the box).
- `packages/comic-primitives/src/SpeechBubble.tsx` — `resolveTail` (CSS down + side tails);
  the CSS tail polygon render guard (line ~390) now suppresses organic down AND side;
  `OrganicBubbleBody` mounted when `organicBubble && typeof maxWidth === "number"`.
- `packages/comic-episodes/src/dispatchers/BubbleDispatcher.tsx` — `HEAD_ANCHOR` table
  (`profrod:0.26, mator:0.18, quackster:0.24`); `headRect`; `organicBubble`/`spikeRegularity`
  threaded per beat (lines ~438). **Check here for how SHOUTS are dispatched into placement.**
- `packages/comic-primitives/src/BubbleRenderer.tsx` — passes `tailAnchorX/Y` as box-relative
  (`placement.tailAnchorX - rect.x`, `placement.tailAnchorY - rect.y`).

### Registers / fixtures
- `MOMENT_ID_PATTERN = /^[a-z]+(-[a-z]+)*-\d{2}$/`. Registers: profrod=explainer,
  mator=confused, quackster=deadpan. E202 on bad id.
- 921 fixture: `content/episodes/921-fixture-advanced-bubble-stress.md` (12 beats; beats
  08/09 are the spiky shouts that overlap the character — THE FIX TARGET; beat 07 is a CSS
  shout). Beats 05/06 carry `bubble: { organicBubble: true }`; others are CSS.
- Render with `make episode-midpoints episode=921-fixture-advanced-bubble-stress`.

---

## 5. FIRST MOVES FOR THE FRESH CLAUDE

1. Read `BubbleDispatcher.tsx` for how shouts enter placement (do they call `placeBubble`
   with a speakerRect/anchor? do they pass dims?). This decides whether the fix is "report a
   bigger box" (shouts ARE in the scorer) or "put shouts INTO the anticlash path" (they
   aren't).
2. Read `estimateBubbleSize` and confirm it ignores the spike extent.
3. Read `buildSpikyAnchors` + the spike constants; compute the true rendered extent
   (box + SPIKY_SPIKE_LEN + SPIKY_VALLEY_MARGIN) vs the scored rect.
4. Bring master the byte-confirmed root cause + the one-source fix proposal (export the
   spike-reach, inflate the scored size for spiky only). Do NOT build before the bytes
   confirm which of the two root-cause shapes it is.
5. Build via the installer discipline (downloadable patcher + sha gate; count==1 anchors;
   esbuild sentinel; grep-verify edits present). Render 921 beats 08/09 (fix) + the speech/
   non-spiky beats (control). Operator's eye is the verdict.

---

## 6. WHAT "DONE" LOOKS LIKE
- 921 beats 08/09: spiky shouts cleared of the character (anticlash triggers).
- Speech + non-spiky beats byte-stable (no regression).
- The spike-reach is single-source (geometry + scored size cannot diverge).
- Committed on `feat/br-bubble-redesign`, explicit paths, with a Rev banking the cut.
- Then: follow-on A (all-organic, with the audit) is the next candidate, pending ruling.
