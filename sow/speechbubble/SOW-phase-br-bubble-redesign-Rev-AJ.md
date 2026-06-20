# SOW — Phase BR — Rev AJ · the placement fix as a tuned FRACTION is brittle by construction — escalating a STRUCTURAL head-anchor (+ bubble padding) so placement is correct-by-construction at daily cadence

**Owner:** Phase FX (BR track) · **Worktree:** `~/repos/profrodai/sovereignagents/sovereignagents-br/`
**Branch:** `feat/br-bubble-redesign` (permanent isolated worktree) · **Supersedes:** Rev AI (immutable).
**Status:** ESCALATION (architecture, master's call). Master ruled Option A (Rev AI): head-tighten the speaker
rect in `BubbleDispatcher` via a `HEAD_FRACTION` knob, calibrate on fixture 918. FX built it and calibrated on
the render — and the calibration EXPOSED that the knob is **brittle by construction**: no single fraction is
correct, because the fraction is standing in for a missing input (the head's real position). 0.2 fixed top/mid
speakers but left bottom speakers floating ~500px too high; 0.6 (my attempt to fix bottom) BROKE everything —
pushed top speakers off-frame into the title bar AND detached the tail. The render falsified the "head sits at a
fixed fraction down the box" model outright. FX reverted to the known-better 0.2 (no regression vs today, but
bottom still too high) and is escalating the REAL fix rather than tuning a third value: **give placement the
head's true anchor (kills the fraction)** + **make the bubble breathe (padding as a named property)**. The bar
this is written toward: ~70% of Kurzgesagt at DAILY output — which means placement must be correct-by-
construction, because at daily cadence no human tunes pixels per-episode, and shoddy bubbles demerit the whole
program.

---

## 0. LINEAGE
… → AH ((V-c) committed `bce0b30e`) → AI ((V-d) render-reverted; placement bug root-caused; master ruled
Option A + its-own-cut + render-verify-control) → **AJ (Option A built; HEAD_FRACTION shown brittle by render;
structural head-anchor + bubble-padding escalated)**. Rev D–AI immutable.

---

## 1. WHAT WAS BUILT, AND WHAT THE RENDER PROVED (the evidence)

Option A as master ruled: `headRect(box)` head-tightens the rect used ONLY for anchoring (`speakerRects`) while
the obstacle rect (`allCharRects`) keeps the full body box; `HEAD_FRACTION` the tunable; calibrate on 918.
Applied clean, 918 rendered across two values:

- **HEAD_FRACTION = 0.2:** top/mid speakers GOOD (bubble hovers just above the head, tail to the head, top-*
  not on the face — the no-regression case master flagged PASSES). Bottom speakers: bubble dropped from the
  917 frame-top but still floats ~500px above the head — NOT fixed.
- **HEAD_FRACTION = 0.6** (my attempt to reach the bottom head, derived from "head ≈ 60% down the box"): BROKE
  it everywhere. Top speakers' bubbles jammed UP off-frame into the episode title bar; bottom speakers' bubbles
  dropped toward the counter/monitors (not the head); the TAIL DETACHED (stray strokes aiming at nothing) on
  both. The render falsified the fixed-fraction model: if the head were at a constant fraction down the box, ONE
  value would fix all positions — instead 0.2 is right for top/mid and 0.6 is right for NONE, pushing top UP and
  bottom DOWN. Opposite of position-invariant.

**Reverted to 0.2** (known-better, no regression vs today). The thrash itself is the finding.

## 2. THE ROOT CAUSE OF THE BRITTLENESS (why no fraction can be right)

`HEAD_FRACTION` is not orthogonal to anything. Placement composes FIVE interacting mechanisms:
  1. character box = SQUARE (`sizePx × sizePx`), top = `anchorYPx`
  2. `placeBubble` candidate SCORING (above / beside / below slots)
  3. frame CLAMP
  4. obstacle avoidance (`allCharRects` + furniture)
  5. `HEAD_FRACTION` (the patch: drag the anchor toward the real head)
Tuning #5 perturbs #2/#3/#4 NON-LOCALLY — which is exactly why 0.6 broke the scorer (top bubbles re-scored to an
above-slot that clamps off-frame) AND the tail (the tail aims at the moved/shrunk rect) at once. A scalar that
isn't orthogonal to the rest is brittle by definition: a LOCAL change has GLOBAL, unpredictable effects. The
deeper truth: **we are approximating the head with a fraction of a bounding box, when the head is a REAL point
the renderer already knows.** `HEAD_FRACTION` is a behavioral patch on a STRUCTURAL gap (no true head anchor).
That's the same anti-pattern the phase has structurally killed everywhere else.

**Why this matters at the program's bar — 70% of Kurzgesagt, DAILY.** At daily cadence nobody hand-tunes a
per-episode fraction; placement must be right with no human in the loop. A knob that needs babysitting (and
explodes when the next Claude — without this context — nudges it) is incompatible with the premise. Shoddy
bubbles demerit every other thing the redesign got right (the smooth body, the in-contour tail, the spiky
shout). Placement is the load-bearing "does it read as a comic" property; it has to be correct-by-construction.

## 3. THE STRUCTURAL FIX — a real head-anchor (kills the fraction) + bubble padding

### (A) Anchor at the head's REAL position, not a fraction of a square.
The sprite draws at a known place; the head is a real point in that drawing, not a mystery. The robust move:
expose ONE head-anchor per character from the sprite's own draw metrics — e.g. a `headAnchorPx(state, …)`
beside the existing `resolveCharacterAnchorPx`, or a per-sprite head offset the same way characters already
carry draw metrics — and have `placeBubble` anchor the bubble at THAT point. Then:
  - no `HEAD_FRACTION`; nothing interacts non-locally with the scorer/clamp/tail,
  - it's the real point for EVERY position (top/mid/bottom) → no per-position breakage,
  - one source of truth for "where's the head" — the next Claude reads ONE thing, not five interacting ones.
This is "probe the real thing, don't approximate" applied to the anchor itself. (Recon needed: where does the
sprite's head actually sit in its box — is it a per-character constant, or derivable from the draw metrics
`CharacterRenderer` already uses? Measure, don't assume — the same discipline that found this bug.)

### (B) Make the bubble BREATHE (the operator's other note — same brittleness class).
The bubble is too tight to its text. `estimateContentWidth` + the ghost-height heuristic size the box to the
text with little padding. The robust framing: padding is a real typographic property, not a per-fixture fudge —
so it belongs in the box-sizing primitive as a named constant (content + 2·PAD, a sane default), tuned ONCE on
stills, living where the box is built. Not discovered per-episode.

### Why (A)+(B) are LESS brittle (the structural-over-behavioral case, the phase's through-line)
The phase has repeatedly replaced discipline/fudge with structure: worktrees (not "remember the branch"),
`.gitignore *.sa-bak-*` (not "don't commit backups"), the gated installer (not "name the right files"). Each
made a whole failure-class UNCONSTRUCTABLE. The head-anchor is the same move for placement: a real anchor can't
explode non-locally because it's just "where the head is," which the scorer/tail then consume correctly. The
fraction is the residual fudge; the anchor is the structure that retires it.

## 4. THE DISPOSITION FX ASKS MASTER TO RULE

Two paths, master's call (this touches shared sprite/layout metrics — bigger than the BR cut, same scope class
as the Option-A-vs-B ruling):

- **(1) Ship HEAD_FRACTION=0.2 now as a known-partial floor** (top/mid correct, bottom still too high, NO
  regression vs today), and build the real head-anchor as its own follow-on cut. Pro: an immediate partial
  improvement lands. Con: banks a brittle primitive the next Claude inherits; the fraction lives in the tree.
- **(2) HOLD the placement fix; build the head-anchor properly first**, so the brittle fraction is NEVER
  committed. Pro: we never ship the fragile thing; placement lands correct-by-construction, matching the daily-
  Kurzgesagt bar. Con: bottom-speaker placement stays wrong a little longer (but it's wrong TODAY regardless —
  this is pre-existing; holding doesn't regress anything).

**FX lean: (2) HOLD and build it right.** We've watched the fraction break twice; committing it even at 0.2
banks debt the operator's instinct correctly flags ("can we do better?" — yes, by not shipping the fragile
thing). Bottom placement is already wrong today, so holding regresses nothing; it just declines to enshrine a
brittle patch. The head-anchor is a small, well-scoped cut once master rules the scope (where the head metric
lives). If master prefers an interim improvement, (1) at 0.2 is safe (no regression) — but FX would still build
the head-anchor immediately after and rip the fraction out.

## 5. STATE / ARTIFACTS
- Working tree: the `HEAD_FRACTION` patch is in the tree at 0.2 (reverted from 0.6). **FX recommends reverting
  to FULLY CLEAN** (`git checkout -- BubbleDispatcher.tsx`, drop the headRect/HEAD_FRACTION patch entirely) so
  we don't sit on the brittle change while master rules — unless master picks disposition (1), in which case
  0.2 stays as the interim floor. Nothing committed.
- The 918 placement-coverage fixture (11 beats, every position × size + stacking) is the calibration/no-
  regression harness and is reused by EITHER path — it's the controlled environment that surfaced the
  brittleness and will verify the head-anchor. Keep it; it commits with whichever placement cut lands.
- `apply-cut-placement.mjs` (the Option-A patcher) preserved in outputs but its approach is superseded by the
  head-anchor if master picks (2).

## 6. BUILD ORDER — current
✅ (V-0)…(V-c) [`bce0b30e`] → ⚠️ (V-d) render-reverted (Rev AI) → **placement fix: Option A built, shown
brittle; STRUCTURAL head-anchor + bubble-padding ESCALATED (master to rule disposition 1 vs 2 + where the head
metric lives)** → placement lands correct-by-construction → (V-d) re-derived for the stacking case on correct
placement → (V-e) cloud-thought + stacked-oval tail.

## 7. OPEN NOTES (carried)
1. Scenic tailless spiky shout routing — unconfirmed (Rev AH note 1).
2. Authored `tailDirection` carried to IR, not yet consumed (Rev AH note 3).
3. Harness tail-attach probe reads old CSS-tail position — bundle with re-derived (V-d) (Rev AF §4).
4. `@sa/render-diagnostics` video-determinism failure owned by render-pipeline owner (Rev S §4).
5. NON-FIXTURE control render (master's Rev AI condition) still owed for whichever placement cut lands — 918
   covers positions exhaustively but a real episode must confirm no-regression on the shared surface.

---

**For master, in one line:** Option A (head-tighten the speaker rect via `HEAD_FRACTION`, master-ruled Rev AI)
was built and calibrated on 918 — and the render proved the knob is BRITTLE BY CONSTRUCTION: 0.2 fixes top/mid
but leaves bottom speakers ~500px too high, and 0.6 (to reach the bottom head) BROKE everything (top bubbles
jammed off-frame into the title, tail detached), falsifying the fixed-fraction model, because the fraction is a
behavioral patch standing in for a missing structural input (the head's real position) and it perturbs the
scorer/clamp/tail non-locally; FX reverted to the known-better 0.2 and escalates the REAL fix — give placement
the head's TRUE anchor from the sprite's own draw metrics (a `headAnchorPx` / per-sprite head offset, killing
the fraction so nothing interacts non-locally and it's correct for every position) plus make the bubble BREATHE
(padding as a named box-sizing property, not a per-fixture fudge) — the same structural-over-behavioral move the
phase already made for git (worktrees), backups (`.gitignore`), and commits (gated installer), now applied to
placement so it's correct-by-construction, which the program's bar (70% of Kurzgesagt at DAILY output, no human
tuning pixels per-episode) REQUIRES; FX asks master to rule the disposition — (1) ship 0.2 now as a no-
regression partial floor then build the head-anchor, or (2) HOLD and build the head-anchor first so the brittle
fraction is never committed (FX lean: (2), since bottom placement is already wrong today so holding regresses
nothing and we decline to enshrine a fragile patch) — and to rule the scope of where the head metric lives,
since it touches shared sprite/layout code; the 918 fixture is the controlled harness that surfaced this and
will verify the head-anchor either way.
