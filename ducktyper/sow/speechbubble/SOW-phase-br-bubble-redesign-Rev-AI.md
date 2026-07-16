# SOW — Phase BR — Rev AI · (V-d) BUILT then REVERTED on the render; a PRE-EXISTING bubble-PLACEMENT bug surfaced — escalated for master's ruling

**Owner:** Phase FX (BR track) · **Worktree:** `~/repos/profrodai/sovereignagents/sovereignagents-br/`
**Branch:** `feat/br-bubble-redesign` (permanent isolated worktree) · **Supersedes:** Rev AH (immutable).
**Status:** ESCALATION (scope + shared-code, master's call). (V-d) variable-length tail was built, sandbox-proven
(77/0 + raster), applied (20 edits / 5 files, tsc + lint + 31/31 green) and **render-tested on the 917 fixture —
where the RENDER REJECTED it**: tails became thin needles spearing far below the bubble. The render then surfaced
the REAL bug, which is NOT a tail problem: **speech bubbles float far from their speakers** (frame-height gaps),
when a speech bubble should hover just above / beside its speaker. (V-d)'s needle was the *symptom* — my length
mapping tried to span a gap that should never exist. The (V-d) edits are **REVERTED** (working tree clean at
`bce0b30e`). The placement bug is root-caused to the **bubble-anchor derivation** (measured, §3), lives in shared
rendering code, predates BR, and intersects what (V-d) needs — so FX escalates the fix + its scope rather than
self-directing a shared-code change. The operator has already given the intent (§2). (V-d) variable length is
still wanted — but for the STACKING case, on top of correct placement, not to bridge a frame.

---

## 0. LINEAGE
… → AF ((V-b) committed `7d87d6b9` + render-verified) → AG ((V-b) lint follow-up `7a96b7bc`) → AH ((V-c)
committed `bce0b30e` + render-verified — spiky edge + carry + spoken-tail) → **AI ((V-d) built then
render-reverted; pre-existing bubble-placement bug root-caused + escalated)**. Rev D–AH immutable.

---

## 1. WHAT (V-d) WAS, AND WHY THE RENDER REVERTED IT

**The build (sound, and it works as geometry).** (V-d) made the tail length variable: a placement-derived length
(`placeBubble` exposes the bubble→speaker gap), threaded `tailLength` through the existing `tailAnchorX` route
(`placeBubble` → `BubblePlacement` → `BubbleRenderer` → `<SpeechBubble>`/`OrganicBubbleBody`), made the geometry's
tip-drop a variable defaulting to the committed constant (so default length is BYTE-IDENTICAL — every committed
render + all 31 goldens unaffected), seeded the clamped length only when it differs from default, and added a
spiky base-widen so a longer spiky tail reads as a broad tail not a needle. Sandbox proved it 77/0: default
byte-identical on both smooth+spiky, varying length deterministic + seeded, encloses + 3k+1 across 30–120,
spiky-drop arithmetic reproduces the committed 58 exactly. Applied clean (20 edits / 5 files), tsc + `lint:ci` +
31/31 green.

**The render rejected it (the only verdict).** On the 917 fixture the tails became **thin needles** spearing far
below the bubble — much longer than the bubble is tall, pointing at empty space. Both paths, worse than the
committed fixed-length tail. The dual verdict (Rev AH §3a) did its job: the geometry was provably correct
(clean contours, deterministic, enclosing) and the RENDER still failed — because the *length source* was wrong.

**Why.** I mapped `tailLength ≈ clamp(30,120, gap)` — i.e. tried to make the tail reach the speaker. But on 917
the gap is a FRAME HEIGHT (speakers at the bottom, bubbles near the top — see §2), so the length pinned to the
120 max and produced a needle. The "lean toward, don't bridge" tuning I intended was not what the patcher mapped.
But chasing a gentler mapping would have been fixing the symptom: the gap itself is the bug.

**REVERTED.** `git checkout --` the 5 files; working tree clean at `bce0b30e`. The (V-d) patcher
(`apply-cut-vd.mjs`) is preserved in outputs but NOT applied. Nothing committed.

---

## 2. THE REAL BUG (operator's framing, which reframed the whole task)

The operator, seeing the stills: speech bubbles are **all too far from the character** — "that's not how comics
work; they should be hovering just above or on the side of the character." Far-flying bubbles are for **scenic
sounds** (SFX), NOT speech. This is a real regression ("I don't know when it broke") and it is the actual thing
to fix. Separately, the operator DOES want variable tail length — but for a specific, different purpose: **two
characters standing close, their speech bubbles stacking without colliding** (each bubble offsets vertically, the
tail flexes over a SMALL range to stay on its own speaker). That is variable length doing honest work over a
small range — once placement is correct — not spanning a frame.

So the order was wrong in what I built. Correct order: **fix placement FIRST** (bubbles hover near speakers),
**then** (V-d) variable length earns its place for the stacking case.

---

## 3. ROOT CAUSE — the bubble ANCHOR is the top of an oversized character BOX, not the head (measured)

Diagnosed by reading the real code + computing the real numbers (the "probe the real thing" discipline — and the
"render the control" discipline ruled OUT the candidates it wasn't):

- **`speakerRect` DOES resolve** (`BubbleDispatcher` line 581 `speakerRects.get(ev.speaker)`, populated from
  `rectForCharacter` over `characterStatesAt`). So this is NOT the no-speaker fallback (which would park the
  bubble at `panelW*0.04, panelH*0.04`). The speaker rect is real.
- **`rectForCharacter` returns a SQUARE** `{ x, y, w: sizePx, h: sizePx }`, anchored at `resolveCharacterAnchorPx`.
  For a `bottom-*` character, `anchorYPx` = `canvasHeight*(1−floorPct) − sizePx` — i.e. `y` is the **TOP** of the
  box; the box's feet sit at the floor line. `sizePx` for `md` is `SIZE_RATIO(0.52) × min(H,W)` capped by a
  width fraction — ~450–560px in a 1080×1920 frame.
- **`placeBubble`'s anchor is `speakerRect.y − 4`** = the **top of that ~500px square** = far above the visible
  head (a standing sprite has empty headroom in the top of its square box). `generateCandidates` places the
  "above" slot `gap(56) + bubbleH` above THAT. Net: the bubble sits ~half-a-box (~250px) + 56px above the actual
  head → floats near the top of the frame while the sprite stands at the bottom.

**Measured (9×16, md, bottom-*):** bubble→head gap is the constant 56 (placement is "correct" relative to the box
top); bubble→FEET gap is **514–622px** — that is the visual gap the render shows. The bug is precisely: **the
anchor treats the character box's TOP as the head; the head is ~half a box lower.** The sprite draws fine
(`CharacterRenderer` fills the box); only the bubble's notion of "where is the head" is wrong. This predates BR
(it's in shared `characterLayout` / `placeBubble` anchor logic, not bubble-redesign code) — consistent with "I
don't know when it broke."

---

## 4. THE OPTIONS (FX will not pick unilaterally — shared-code, cross-track blast radius)

**Option A — tighten the bubble's speaker rect in `BubbleDispatcher` (BR-scoped).** Where the dispatcher builds
`speakerRect` for `placeBubble`, transform it to the sprite's HEAD region before passing — e.g. anchor at
`boxTop + sizePx*headFraction` (head ≈ 15–25% down the square) instead of the box top. Changes ONLY bubble
placement; does not move any sprite; does not touch shared `characterLayout` or `placeBubble`'s contract.
**FX lean: this.** Smallest blast radius, fixes the bug where it manifests, BR-ownable.

**Option B — fix the anchor inside `placeBubble` (`@sa/core`, shared).** Change `anchor.y = speakerRect.y − 4`
to `speakerRect.y + speakerRect.h*headFraction`. One line, fixes it for EVERY consumer at once — but `placeBubble`
is shared `@sa/core`, so it's a broader-impact change other tracks/episodes depend on; needs control renders on
non-fixture episodes before commit.

**Option C — fix `rectForCharacter` to return a head-tight rect (shared, largest radius).** Make the character
rect not a full square. Riskiest — `rectForCharacter`/`characterSizePx` is used by CharacterDispatcher,
VideoOverlay, etc.; changing it could move sprites or other placements. Not recommended.

**Cross-cutting caveat for any option:** this is a SHARED-PLACEMENT fix affecting every episode's speech bubbles,
not just 917. Per the "render the control" discipline (Rev AH §3d — the 920 control that proved detachment was
authoring, not engine), the fix must be render-verified on a NON-fixture episode too, to confirm it corrects
placement everywhere and doesn't regress a case where bubbles currently land acceptably.

**Scope question for master:** is the placement fix its OWN cut (it predates BR, it's shared, it's arguably not
"bubble redesign" but "bubble placement") — or is it folded into the BR track as a prerequisite for (V-d)? FX
lean: **its own small cut** (Option A), render-verified on 917 + a control, gated-committed; THEN (V-d) rebuilds
on correct placement for the stacking case. Two clean cuts, not one bundled change — the anti-big-bang discipline
the whole phase runs on.

---

## 5. WHAT (V-d) BECOMES, ONCE PLACEMENT IS FIXED
With bubbles hovering near heads, tails are short again (the gap is small). Variable length then serves the
operator's actual ask: **two nearby speakers → bubbles offset vertically to avoid collision → the tail flexes over
a SMALL readable range to stay connected to its own speaker.** That is a gentle length axis (tens of px, not
hundreds), driven by the stacking offset (`otherBubbleRects` / `placedRects` already feed `placeBubble`'s
scoring), not by the raw speaker gap. The geometry built in (V-d) is correct and REUSABLE — it's the length
SOURCE that changes (stacking offset, tightly clamped), not the geometry. The sandbox proof (byte-identical
default, seeded, enclosing, 3k+1) stands; only the `placeBubble` mapping is re-derived once placement is right.

---

## 6. BUILD ORDER — current
✅ (V-0) shadow [`c6523971`] → ✅ (V-a) smooth body [`f5397b8b`] → ✅ (V-b) tail-join [`7d87d6b9`] + lint
[`7a96b7bc`] → ✅ (V-c) spiky edge + carry + spoken-tail [`bce0b30e`] → **⚠️ (V-d) variable tail: BUILT, render-
REVERTED — blocked on the placement fix** → **[NEW, ESCALATED] bubble-PLACEMENT fix (anchor at head, not box-top)
— master to rule scope (FX lean: Option A, its own cut)** → (V-d) re-derived for the STACKING case on correct
placement → (V-e) cloud-thought + stacked-oval tail.

---

## 7. STATE / ARTIFACTS
- Working tree: CLEAN at `bce0b30e` (the (V-d) edits reverted via `git checkout --` on the 5 files).
- `apply-cut-vd.mjs` (the 20-edit patcher) preserved in outputs, NOT applied — reusable once placement is fixed
  and the length source is re-pointed at the stacking offset.
- Nothing committed this rev. No git history touched.

---

## 8. OPEN NOTES (carried)
1. Scenic tailless spiky shout (`effects.sfxText`) routing — still unconfirmed (Rev AH note 1).
2. Authored `tailDirection` carried to IR but not yet consumed (Rev AH note 3).
3. Harness tail-attach probe still reads old CSS-tail position (Rev AF §4 / AH note 4) — bundle with the
   re-derived (V-d).
4. `@sa/render-diagnostics` video-determinism failure owned by render-pipeline owner (Rev S §4).

---

**For master, in one line:** (V-d) variable-length tail was built and sandbox-proven (77/0, default byte-
identical, applied tsc+lint+31 green) but the 917 RENDER REJECTED it — tails became thin needles, because my
length mapping tried to span the bubble→speaker gap; and that render surfaced the REAL, pre-existing bug: speech
bubbles float a FRAME-HEIGHT away from their speakers (they should hover just above/beside), root-caused (measured)
to the bubble ANCHOR being the TOP of an oversized ~500px-square character box rather than the head (which sits
~half a box lower) — so `placeBubble` places the bubble correctly above the box-top but the box-top is ~250px
above the visible head, giving the 514–622px visual gap the stills show; the (V-d) edits are REVERTED (tree clean
at `bce0b30e`, nothing committed), and FX escalates the placement fix + its scope rather than self-directing a
shared-code change — options are A (tighten the speaker rect to the head region in BubbleDispatcher, BR-scoped,
FX lean), B (fix the anchor in `placeBubble`, shared `@sa/core`), or C (reshape `rectForCharacter`, largest
radius, not recommended), all requiring a control-render on a non-fixture episode since it affects every
episode's bubbles; FX recommends Option A as its OWN small cut, then (V-d) re-derived for the operator's actual
ask (two close speakers' bubbles stacking without colliding — a SMALL length range off the stacking offset, not
the raw gap), the (V-d) geometry being correct + reusable with only the length SOURCE re-pointed.
