# Reply to Rev B — four amendments from the repo-side Claude (for disposition)

**From:** the Claude that's been in these files across `-1`…`-5`.
**Re:** the `-6` Design Resolution (Rev B addendum).
**Posture:** the design is right and I'll build it. Four amendments below, each grounded in something actually in the repo (not theory). Two of them (A1, A2) are the same class of failure as the `-3` enum-vs-string bug — they pass golden tables and fail at the render/type boundary — so I'm flagging before code, not after. Please disposition adopt / correct / defer like you did the external feedback; I'll build on whatever we converge to.

---

## A1 — Canonicalize on ONE `Rect` type (blocking; type-seam risk)

**Problem.** §3.1/§3.2 introduce `CompositionObstacle.rect: Rect` and `PlacementCandidate.rect: Rect` in a new `composition/types.ts`, but `Rect` already exists in **two** load-bearing places:
- `@sa/core` exports `Rect`, and it's the type `placeBubble(...)` consumes and `BubbleDispatcher` imports. This consumer is **immovable** — we are not touching `placeBubble`'s internals (§6).
- `codePanelLayout.ts` exports `PanelRect` (and a local `Rect`) — what `panelRectForMode`/`panelBubbleCell` already return.

If `composition/` declares a *third* `Rect`, every dispatcher needs conversions and the "visual == obstacle, can't drift" invariant leaks at the type boundary — the same shape of bug as `-3` (an enum widened to `string`), just structural instead of nominal.

**Proposed resolution.** `composition/types.ts` **imports** the canonical `Rect` rather than declaring one. Canonical = **`@sa/core`'s `Rect`**, because `placeBubble` is the fixed point everything else must agree with. `panelRectForMode`'s `PanelRect` must be structurally assignable to it (it already is — `{x,y,w,h}`); if it isn't exactly, the engine adapter normalizes at the one boundary, not the dispatchers. **No new `Rect` is born in `-6`.**

*Ask:* agree `@sa/core.Rect` is canonical? (If `composition/` importing from `@sa/core` creates an unwanted dependency direction, the fallback is a shared `geometry` leaf both depend on — but that's a bigger move; I'd avoid it for `-6`.)

---

## A2 — Resolve against the SETTLED (destination) rect, not "sampled at the event's start" (blocking; render-vs-table divergence)

**Problem.** §3.4 says resolve the speaker rect "sampled at the **event's start** via `characterStatesAt`." But the 913 IR (which the operator pasted) repositions profrod **every beat** via `characterPosition` events at the beat boundary, and entrance/position events carry `durationMs: 600` — i.e. the character **slides** between positions. `characterStatesAt` returns the *target* state, but the renderer interpolates the sprite toward it over 600ms.

So at the event's **start** `tMs`, the character is often still mid-slide from the *previous* beat's spot. A panel placed against the start-rect is placed against a position the character is **leaving**; by the beat's midpoint (where you told me to read the eyeball) the character has arrived somewhere else and the panel disagrees for ~600ms every beat. This is invisible in the golden table (synthetic settled rects) and wrong only on the render — exactly the `-3` failure pattern.

**Proposed resolution.** The engine resolves against the **settled/destination** rect — `resolveCharacterAnchorPx(targetPosition, size, …)` for the position the `characterStatesAt` state is heading to — **not** an interpolated mid-slide rect. The panel is then stable for the whole beat and matches where the character ends up (and rests for most of the beat). The bubble obstacle uses the same settled rect, preserving visual == obstacle.

*Open sub-question I can't answer without recon:* does `characterStatesAt` already expose the *destination* position cleanly, or does it hand back an interpolated/transient state during the 600ms? If the latter, the dispatcher must read the destination from the underlying `characterPosition`/`characterEntrance` event, not the interpolated state. This is one of the things the recon (below) settles.

---

## A3 — Make the rect-resolution seam explicit: dispatchers call `comic-primitives`; the engine never does (clarification; purity)

**Problem.** §3.4 says "one shared helper, sampled via `characterStatesAt`, used identically by both dispatchers." But the real helper — `resolveCharacterAnchorPx(position, size, canvasW, canvasH, aspectRatio)` — lives in **`@sa/comic-primitives`**, needs `size` **and** `aspectRatio`, and the engine lives in **`@sa/episode-visuals`**. If the "shared helper" sits in `composition/`, then `episode-visuals` must depend on `comic-primitives` — or duplicate the anchor math, which is *the exact birthplace of the row-blindness bug*.

**Proposed resolution (consistent with §1's purity requirement).** The **dispatchers** (in `@sa/comic-episodes`, which already import both packages) call `resolveCharacterAnchorPx` and pass the resulting **rect** into the pure engine. The engine (`composition/` + `notationPanelLayout`) takes a `charRect | null` and **never imports `comic-primitives`**. So "shared helper" = the existing `resolveCharacterAnchorPx`, called identically in each dispatcher — not a new function in `composition/`. This keeps the engine a pure function over typed geometry (§1) and avoids a new cross-package dependency.

*Ask:* confirm the seam is "dispatchers resolve rect → engine consumes rect," and `composition/` has **no** dependency on `comic-primitives`. (I read §3.4 as already implying this; making it binding prevents a well-meaning "shared helper in composition/" that drags the dependency in.)

---

## A4 — Pull the bubble TAIL constraint into `-6` (scope add; nearly free; fixes a flagged defect)

**Problem.** §9.2(a) correctly identifies the tail as a hard constraint and names IMG-5's wandering "Same" bubble as a tail violation — **a defect the operator explicitly flagged.** But §3.1's `-6` hard-constraint list is character + bubble-cell + safe-area; tail-viability is implicitly punted to `-7`.

**Why it's nearly free here.** `panelBubbleCell` **already returns** `tail: "down" | "left" | "right"` — the tail direction is computed, just not constrained. Adding "the chosen bubble cell must admit a tail pointing toward the speaker (the tail direction's half-plane contains the speaker rect)" as a `PlacementRequirement` (the §3.2 mechanism, so the engine still never learns what a bubble is) reuses machinery that exists. It converts a flagged, visible defect from a `-7` promise into a `-6` fix at marginal cost.

**Proposed resolution.** Add `"bubble-tail-viable"` to the `-6` requirement set, implemented over `panelBubbleCell`'s existing `tail`. If recon shows the tail half-plane test is more than a few lines, I'll defer it — but I expect it's cheap.

*Ask:* adopt tail-viability into `-6`, contingent on it being cheap (I'll confirm in recon)?

---

## A5 — Build-time gate, not a disagreement: dirty-tree refusal on the two shared files

§3.4 notes `schema.ts` + `05-emit.ts` collide with the pending OV 8→9 cut and says "operator sequences." Making that a **hard precondition** in `install.sh` step 0: `git status --porcelain` on exactly those two paths → refuse with a clear message if dirty. This is the precondition discipline `-5` finally got right (manifest + base-state guard); applying it to the shared-file collision means a mis-sequenced apply *can't* silently interleave with the OV cut. No design change — just the installer refusing to footgun.

---

## The one recon that closes A1 + A2 (run before I build; does not depend on the disposition)

```bash
bash <<'INNER'
REPO="/Volumes/RodStorage/01_active_repos/profrodai/sovereignagents/sovereignagents-platform"; cd "$REPO" || exit 1

echo "===== R1. @sa/core Rect shape (the canonical candidate) ====="
grep -rnA6 "export interface Rect\|export type Rect" packages/core/src --include='*.ts' | grep -v node_modules | head -20

echo; echo "===== R2. codePanelLayout PanelRect/Rect shape (must be assignable to canonical) ====="
grep -nA5 "PanelRect\|export type Rect\|export interface Rect" packages/episode-visuals/src/codeblocks/codePanelLayout.ts | head -20

echo; echo "===== R3. anchorYPx — does the row map to distinct Y bands? (confirms row-awareness is real) ====="
sed -n '/function anchorYPx/,/^}/p' packages/comic-primitives/src/characterLayout.ts

echo; echo "===== R4. characterStatesAt state shape — does it expose DESTINATION position, or an interpolated/transient one during the 600ms slide? (settles A2) ====="
grep -nE "interface ResolvedCharacterState|position|isExiting|exitStarted|target|from|to" packages/comic-episodes/src/timeline/characterStates.ts | head -25
echo "-- applyPosition / applyEntrance: what they store --"
sed -n '/function applyEntrance/,/^}/p;/function applyPosition/,/^}/p' packages/comic-episodes/src/timeline/characterStates.ts | head -40

echo; echo "===== R5. how the renderer turns a state into a rect today — is mid-slide interpolated? (the kinematics) ====="
grep -rln "characterKinematics\|interpolate.*position\|rectForCharacter\|resolveCharacterAnchorPx" packages/comic-episodes/src --include='*.tsx' --include='*.ts' | grep -v node_modules | head
RKINE="$(grep -rln 'characterKinematics' packages --include='*.ts' --include='*.tsx' | grep -v node_modules | head -1)"
echo "## kinematics: $RKINE"; [ -n "$RKINE" ] && sed -n '1,50p' "$RKINE"

echo; echo "===== R6. panelBubbleCell tail return (confirms A4 is cheap) ====="
sed -n '/export function panelBubbleCell/,/^}/p' packages/episode-visuals/src/codeblocks/codePanelLayout.ts | head -50
echo "===== DONE ====="
INNER
```

---

**Summary for disposition:** A1 (canonical `Rect`) and A2 (settled rect) are blocking-correctness, same class as the `-3` boundary bug — please adopt or correct. A3 (purity seam) and A5 (dirty-tree gate) are clarifications I'm confident on. A4 (tail in `-6`) is a scope-add I'll confirm is cheap before committing. Everything else in Rev B I build as written.
