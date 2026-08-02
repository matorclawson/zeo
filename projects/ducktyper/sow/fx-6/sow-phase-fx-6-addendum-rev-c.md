# SOW Addendum — `phase-fx-wide-visual-reflow` · `-6` Design Resolution & Composition Roadmap (Rev B)

**Status:** 🟢 BINDING for `-6`. This addendum resolves §6 of the in-flight SOW after two review rounds (the first reviewing Claude's answers; an external architecture critique; the operator's render screenshots from fixture 905/913-era output) and one operator doctrine statement. It supersedes the §6 *proposal* — the §6 *questions* are all answered here. Everything else in the parent SOW (doctrine §2, history §5, file map §7) stands.
**Rev B delta (second external review, disposition in §10):** dormant `weight` removed from `CompositionObstacle` (add in `-7` when soft obstacles exist); bubble-cell viability generalized into a labeled `PlacementRequirement` predicate so the chooser never learns what a bubble is; safe-area-as-strips retained for `-6`/`-7` behind a single named constructor, with the first-class split deferred to a written trigger; §1 strengthened — the future cinematographer emits relations, never coordinates.
**Rev C delta (implementer amendments A1–A5 + recon R1–R6, disposition in §11):** canonical `Rect` = `@sa/core`'s, re-exported by `composition/types.ts` — no new Rect is born; speaker rect = the **settled (destination)** rect from `characterStatesAt` (R4 proves `state.position` is the destination; `previous*` fields are renderer-interpolation state the engine must ignore); the resolution seam is binding — dispatchers resolve rects via `comic-primitives`, the engine never imports it; **bubble-tail viability joins the `-6` requirement set** (R6 proves it cheap); installer gains a dirty-tree refusal on the two OV-shared files.

**Verdict on the external feedback:** adopted in skeleton, corrected in three places (§4). The screenshots settle what was debatable: the obstacle problem was never panel-vs-character; it is scene composition with competing actors, and `-6` must lay the substrate for that without trying to be it.

---

## §1 — The two-layer doctrine (operator-stated; now binding across programs)

The platform's end state is that **nobody authors pixel placement** — not humans, not the LLMaLS:

- **Layer A — semantic staging (in the IR, eventually inferred).** "ProfRod and Mator face each other, same row, adjacent columns." Grid positions, sizes, semantic anchors (`speakerId`, `anchor: <entity>`). This is what the LS track's future cinematographer will emit from intent labels. It is coarse, ratio-agnostic, and *meaningful*.
- **Layer B — pixel composition (computed at render, NEVER in the IR).** A deterministic engine resolves Layer A + canvas + content measurements into actual rects, avoiding collisions, respecting margins, keeping related content adjacent. Same inputs → same frame, forever.

**Consequences, each enforceable:** the IR carries semantic references (`speakerId: rod`), never pixel rects — a rect in the IR is a Layer-B leak (it bakes in canvas/ratio/camera and dies on the first responsive change). The same rule binds the *producer* side: **the future cinematographer (LS track) emits Layer-A relations only** — positions from the existing semantic enum, adjacency, facing, grouping (`{rod: left, mator: right, relation: conversation}`) — and never a coordinate; the 14-position vocabulary *is* Layer A, and pixels begin strictly below it. The renderer's dispatchers all consume **one** Layer-B engine so visual == obstacle can't drift. And the engine is a pure function over typed inputs — no physics, no solver loops, no learned scoring in the decision path. The external critique's "occupancy/candidates/scoring/priority" layers are the correct *vocabulary for Layer B*; its cost-surface/SDF/saliency layers are future Layer-B refinements that must never compromise determinism or testability.

`phase-fx-wide-visual-reflow` is, as of `-6`, officially **the Layer-B seed**. Name it accordingly internally: the module you are about to build is `composition`, not "notation layout v2."

---

## §2 — What the screenshots actually show (scope evidence; keep this table)

| Frame | Defect | Class |
|---|---|---|
| "Now" / mirrored shirt | `flip` mirrors the whole sprite incl. the name texture ("boЯ") | **NOT layout** — asset/render bug, file separately (§8) |
| Rod left, notation right | Panel overlaps the card-stack props; another element clipped at frame edge | obstacle set too small; **no safe-area constraint** |
| "Straight" | Dark panels clipped at both edges; citation card overlaps shelf | safe-area; visual-vs-visual collision |
| Centered hold beat | Panel sits directly on the character's head | **headroom margin** missing (inflate the char rect) |
| "Same" + equation | Bubble collides with the shelf prop, drifts far from its speaker | bubble obstacles must include scene visuals; **distance penalty** is real, not aesthetic theory |
| "Three st" + pseudocode | Bubble overlaps the diagram card; code panel overlaps its own stand prop | competing actors confirmed; multi-obstacle is the actual problem |

Read: the §6 proposal (avoid one inflated charRect) fixes exactly one of these six defect classes. `-6` therefore ships the **general mechanism** (obstacle list + chooser) wired to the obstacles we can compute *today* (character + bubble + the panel itself + frame safe-area), and `-7` grows the obstacle set to scene visuals once recon tells us where their rects come from (§7).

---

## §3 — `-6` final design (build this)

### 3.1 The obstacle contract (adopted from the external feedback, trimmed)

```ts
// packages/episode-visuals/src/composition/types.ts
export type { Rect } from "@sa/core";   // CANONICAL — placeBubble's type; no new Rect is born here (§11.A1)
export interface CompositionObstacle {
  rect: Rect;
  hard: boolean;     // hard: candidate rejected on intersection
  label: string;     // "character:rod" | "bubble" | "safe-area:left" … — for diagnostics & tests
}
```

Hard in `-6`: character body rect **inflated by a fixed face/headroom margin** (one constant — this is the entire practical content of "influence fields" today), the bubble's chosen cell, and the four safe-area edge strips — constructed by exactly one named helper, `safeAreaObstacles(viewport, margins)`, so the safe-area *concept* lives in one place (§10.3) — which kills the offscreen-bleed class with zero special-casing. Soft obstacles do not exist yet, and neither does a `weight` field: it is added in `-7` together with the first soft obstacle (an optional-field addition, non-breaking), per §10.1 — a field nobody can set meaningfully today is cognitive debt, not future-proofing. `hard: boolean` remains so `-7`'s addition is a field, not a redesign.

### 3.2 The chooser (one shared module — NOT per-adapter, correcting the feedback)

```ts
// packages/episode-visuals/src/composition/choosePlacement.ts
export interface PlacementCandidate { id: string; rect: Rect; }   // id: "right-mid", "wide-top", …
export interface PlacementRequirement {
  label: string;                                  // "bubble-cell-viable", … — appears in rejected[] reasons
  satisfiedBy(rect: Rect): boolean;               // pure, deterministic; supplied by the ADAPTER
}
export function choosePlacement(
  candidates: readonly PlacementCandidate[],      // ORDERED — order is the final tie-break
  obstacles: readonly CompositionObstacle[],
  requirements: readonly PlacementRequirement[],  // domain hard-constraints the engine runs but never understands
  prefer?: { nearRect?: Rect },                   // distance penalty target (the speaker, per IMG-5)
): { chosen: PlacementCandidate; rejected: Array<{ id: string; reason: string }> };
```

Selection rule, documented and total: reject any candidate intersecting a hard obstacle **or failing any requirement** (the requirement's `label` becomes the rejection reason) → among survivors minimize `(distance to prefer.nearRect, then −clearance, then candidate order)` lexicographically. **Lexicographic, not summed floats** — summed weights invite magic-number tuning and brittle tests; lexicographic order is explainable in one sentence per decision and the `rejected[]` reasons make every frame's choice auditable (the feedback's "explainable" requirement, made structural). If no candidate survives, fall back to the first candidate **and emit a diagnostic** — never throw at render time.

The `requirements` parameter is how domain knowledge stays out of the engine (§10.2): the *notation adapter* supplies `"bubble-cell-viable"` (implemented over the existing `panelBubbleCell`); the chooser executes it as an opaque labeled predicate and never learns what a bubble is; sidebar/titlecard adapters later supply their own requirements or none. Requirements must be evaluated *inside* the chooser, not by pre-filtering candidates in the adapter — pre-filtering would silently amputate the `rejected[]` audit trail the golden tables depend on.

The external feedback proposed candidate-generation + scoring **inside each adapter**; that duplicates the engine per content kind and they drift. Correction: adapters own only their *candidate sets*, *content size estimates*, and *requirements*; the chooser is shared. The shared layer is now two dumb things — `panelRectForMode` (geometry, untouched, the feedback's "keep the primitive stupid" point, which was also our Q3 answer) and `choosePlacement` (selection) — and neither knows what notation is.

### 3.3 The notation adapter on top

`notationGridLayout(notation, charRect | null, canvasW, canvasH)` builds candidates **as `(mode, side, band)` tuples lowered through `panelRectForMode`** — candidate set: `{opposite-column} × {top,mid,bottom}` + `wide-top` + `wide-bottom`, same-column bands appended last as survivors-of-last-resort. "Opposite side" thereby stops being an architectural concept and becomes an *emergent preference* (opposite-column candidates simply tend to win on clearance) — the feedback's "the engine shouldn't know about opposite, it should know about cost," implemented without giving up the closed candidate set. **Center/mid-center needs no special case anymore:** with no meaningful opposite, the band candidates compete on clearance and the documented candidate order decides — encode the expected winners in the golden table (below) so the rule can't drift. Glossary gets the max-width **clamp independent of content** (estimates may shrink it, never grow it).

### 3.4 IR + dispatchers (unchanged from the prior review, restated as binding)

`speakerId` (semantic) added to `NotationVisualEventSchema`; `speakerPosition` retained as degraded fallback; **no rects in the IR, ever** (§1 — the feedback and our review agree; it is now doctrine, not preference).

**Rect resolution (Rev C, replaces "sampled at the event's start"):** both dispatchers resolve the speaker's **settled rect** — `resolveCharacterAnchorPx(state.position, state.size, …)` from the `characterStatesAt` state at the event's start `tMs`. R4 proves `state.position` *is* the destination (`applyPosition` writes it immediately; the 600ms slide is renderer-side interpolation off `previousPosition`/`positionChangedAtMs`) — so the engine **must ignore the `previous*` fields**: the panel is placed where the character will rest for the beat, not against a position it is leaving. Two policies, ruled now so they can't drift: (a) **transient slide overlap is accepted** — for ≤600ms the sliding sprite may cross the panel; avoiding the origin∪destination union over-constrains every beat for a sub-second artifact (revisit only if eyeball review objects); (b) **present-in-map ⇒ obstacle, including `isExiting`** — an exiting character is visible for its exit window and uses its settled position; `characterStatesAt` dropping it from the map is the moment it stops being an obstacle.

**The seam is binding (§11.A3):** dispatchers (in `@sa/comic-episodes`, which already imports both packages — R5 shows `BubbleDispatcher` calls `resolveCharacterAnchorPx` today) resolve rects and pass them in; the engine (`composition/` + the notation adapter) consumes `charRect | null` and **never imports `@sa/comic-primitives`** — duplicated anchor math is the birthplace of the row-blindness bug, and a `verify.sh` negative grep enforces the non-import.

Bubble placement feeds the *chosen* panel rect back as a hard obstacle into `placeBubble`/`panelBubbleCell`, and the panel's own selection carries two `PlacementRequirement`s (§3.2): `"bubble-cell-viable"` and — Rev C, promoted from `-7` per §11.A4 — `"bubble-tail-viable"` (the cell's tail direction half-plane must contain the speaker's settled rect, and the cell must not intersect hard obstacles — R6 shows `panelBubbleCell`'s `Math.max(80, …)` clamps can return degenerate-but-nonzero cells, so non-intersection is part of viability, not a separate check). The chooser never knows why.

**Schema coordination (unchanged, still mandatory):** this touches `episode-ir/schema.ts` + `05-emit.ts`, the same files as the pending optional OV 8→9 cut. Operator sequences; re-`git status` both files immediately before cutting; do not decide additive-without-bump unilaterally.

### 3.5 Tests — the oracle evolves (adopting the feedback's strongest point, made testable)

The matrix test (`14 positions × kinds`, `panel ∩ inflatedCharRect = ∅`, bubble cell viable, panel within safe area) remains — hard constraints are necessary. **Added: a golden selection table** — for each matrix scenario, assert `chosen.id` equals a hand-reviewed expected candidate (`mid-center × glossary → "wide-top"`, …). That is the feedback's "assert best candidate selected, not merely no overlap," in a form that is deterministic, reviewable in a diff, and immune to float brittleness. When a table entry changes, the diff *is* the design discussion. The 28 codeblock assertions + the `0 (0)` still remain the untouched-refactor guard; pacing fix (longer text + per-beat hold tail, no paid narration) ships in the same fixture rev as decided.

---

## §4 — Disposition of the external feedback (for the record)

| Their point | Disposition |
|---|---|
| Rects, not position enums | Already `-6`'s premise — confirmed |
| `speakerId` in IR, never rects | Adopted as **doctrine** (§1), with the renderer-leak rationale |
| No-overlap is necessary, not sufficient; assert selection | Adopted via the golden selection table (§3.5) |
| Keep `panelRectForMode` dumb | Adopted (was also our Q3 answer) |
| Candidate+score+select per adapter | **Corrected:** chooser is shared; adapters own candidates + estimates only |
| Kill "opposite side" as an abstraction | Adopted; it survives only as emergent candidate preference |
| `CompositionObstacle` now | Adopted minimal (`{rect, hard, label}` — `weight` removed in Rev B, §10.1; arrives in `-7` with the first soft obstacle) |
| Soft influence fields / weights | Deferred to `-7+`; in `-6` only the inflation margin (the one cheap, testable fragment) |
| Cost surfaces, SDFs, saliency, learned scoring | Out of scope for this program; filed as named inputs to the future Layer-A/B cinematographer SOW on the LS track |

---

## §5 — Sequencing beyond `-6` (named, not built)

- **`-7` scene-visual obstacles:** register stage/environment visuals (shelves, card stacks, stands — every collision class in §2's last three rows) as `CompositionObstacle`s for both the panel chooser and the bubble placer; soft weights likely earn their keep here (faded backdrop ≠ foreground diagram). **Gated on §7 recon.**
- **`-8` codeblock migration onto the chooser** (first §8 fast-follow; the 28-assertion suite is the safety net), then sidebar/textlayout/bullet/titlecard adapters as planned.
- **Multi-panel frames** (two independent visuals competing): the first time priority-ordered placement with shared obstacle state is actually required. Not before.
- **Layer-A handshake:** when the LS track's cinematographer SOW opens, this program's `composition/` module is its render-side substrate; the contract between them is exactly §1.

## §6 — Out of scope for `-6` (hold the line)

No scene-wide layout pass owning all placements (three objects, current order — character authored → panel chosen → bubble avoids both — *is* the priority system). No soft-region scoring beyond the inflation margin. No cost rasterization. No camera-aware composition. No changes to `placeBubble`'s internals. No codeblock behavior change (`0 (0)` stands).

## §7 — Recon needed before `-7` (run any time; does not block `-6`)

One paste for the operator: where do scene-visual rects come from? Dump the `StageEvent` kinds that render positioned props (`environment`, furniture, diagram/card events), the component(s) that compute their frame rects, and whether those rects are derivable outside React (pure function) or only known inside the renderer — this decides whether `-7`'s obstacles are computed in the engine or harvested from a layout registry the dispatchers populate.

## §8 — Separate bug, do not fold into `-6`

The mirrored shirt label (`flip: true` mirrors the sprite texture including the character's name — "boЯ" in three of six frames). Asset/render concern: either flip-safe character variants (name layer composited unmirrored) or restrict flip to pose-only assets. File as its own one-line ticket; it will otherwise photobomb every reflow eyeball review.

## §9 — Prior art & recommended algorithms (so we stand on forty years of solutions, not improvisation)

This problem is **label placement**, and it has a mature literature. Map of what to use when:

**9.1 — `-6` is the cartographic "fixed-position model" — keep it, now with its citations.** Point-feature label placement (PFLP) is the canonical framing: a feature (our character) has a small ordered set of candidate label positions (classically 4 or 8 around the point — our `(side × band)` tuples), each candidate is checked for conflicts and scored by a preference order, and the best survivor wins. That is *exactly* `choosePlacement`. The canonical reference is **Christensen, Marks & Shieber, "An Empirical Study of Algorithms for Point-Feature Label Placement" (ACM TOG 1995)**; the aesthetic preference orders trace to **Imhof (1975)** — whose rules ("don't crowd the feature, prefer positions that read naturally, keep the label unambiguously bound to its feature") are our clearance, candidate ordering, and distance-to-speaker penalties under older names. Our rect inflation is cartography's standard "buffer zone." Implementation consequence: none — `-6` is already this; cite it in the module header so future maintainers find the literature instead of redesigning.

**9.2 — Speech bubbles specifically: Microsoft Comic Chat (Kurlander, Skelly & Salesin, SIGGRAPH 1996).** The closest direct ancestor of this whole program: fully automatic, deterministic balloon placement in generated comic panels. Its load-bearing ideas, all adoptable cheaply: (a) the **tail is a constraint, not decoration** — a balloon position is only valid if a clean tail can be drawn to the speaker's head region without crossing other actors (IMG-5's wandering "Same" bubble is precisely a tail-constraint violation; add tail-viability to the bubble's hard constraints); (b) **reading order**: when multiple balloons coexist, left-to-right/top-to-bottom placement order must match speaking order — not relevant while we render one bubble per beat, mandatory the day two coexist; (c) greedy placement in priority order with the placed set as obstacles — our character → panel → bubble pipeline is already its priority pass.

**9.3 — `-7`'s many-obstacle fallback: Largest/Maximal Empty Rectangle.** When scenery props join the obstacle set, fixed candidates may *all* fail hard constraints in cluttered frames. The principled deterministic fallback is to compute the **maximal empty axis-aligned rectangles** among the obstacles (classic computational-geometry problem; O(n²) algorithms are simple, and with n < 30 obstacles even the naive grid-sweep is microseconds) and score *those* as a generated candidate set with the same lexicographic rule. This replaces the current "fall back to first candidate + diagnostic" with "fall back to the largest viable free space" — general placement with no solver and no loss of explainability. Recommended as the one new algorithm `-7` actually implements.

**9.4 — Multi-panel scenes (`-8`+): conflict graph + priority greedy, optionally one deterministic improvement pass.** With several independent visuals competing, the literature's framing is a **conflict graph** (nodes = candidate placements, edges = pairwise overlaps) where the task is picking one candidate per element with no edges — NP-hard in general, but the universally used practical answer is exactly priority-ordered greedy (place important elements first, later elements treat earlier choices as obstacles), optionally followed by a **bounded, fixed-iteration-order local-improvement pass** (try swapping each placed element to a better candidate once, in document order; accept only strict improvements). Both passes are deterministic and explainable. Do **not** reach for the literature's other standard tool, simulated annealing — it beats greedy by a few percent on dense maps at the cost of seed-dependence and unexplainable choices, and our frames are sparse; the golden selection tables would churn forever.

**9.5 — If continuous placement is ever truly needed: Cassowary.** Should a future requirement demand continuous positions under simultaneous linear constraints (alignment chains, equal spacing, "between these two"), the deterministic answer is the **Cassowary linear-arithmetic solver** (Badros & Borning; the engine behind Apple Auto Layout) — incremental, predictable, well-documented. It is a last resort: it answers "satisfy these equations," not "compose this frame," and explaining *why* it chose a position is harder than reading a `rejected[]` list. Candidates-first remains the house style.

**9.6 — Explicitly rejected, with reasons on file:** force-directed/physics layout (unstable, seed-sensitive, undebuggable — already rejected in the parent SOW §2 and the external critique agrees); simulated annealing (9.4); rasterized cost fields / SDF composition / saliency models / learned scoring (real techniques, but they belong — if ever — behind the future cinematographer SOW as *score contributors*, never as the decision authority, and nothing in `-6`/`-7`/`-8` needs them).

The one-line takeaway for the implementer: **`-6` is PFLP with a lexicographic comparator; the bubble inherits Comic Chat's tail constraint; `-7` adds maximal-empty-rectangle fallback; `-8` adds priority-greedy over a conflict graph with one deterministic improvement pass. Nothing fancier is warranted by the frames we ship.**

## §10 — Disposition of the second external review (Rev B)

**10.1 — Dormant `weight`: ACCEPTED, removed.** The reviewer's argument is this document's own doctrine applied to itself — §4 rejects cost-surface machinery as premature, then §3.1 shipped a dead field for it. An optional field added in `-7` alongside the first soft obstacle is a non-breaking one-liner; a field whose only documentation is "ignore this" is permanent cognitive debt. `CompositionObstacle` ships as `{rect, hard, label}`.

**10.2 — Bubble knowledge in the chooser: ACCEPTED, via labeled `PlacementRequirement` predicates.** The coupling risk was real (every future adapter inheriting bubble rules), but the reviewer's sketch left the mechanism open and one tempting implementation — adapters pre-filtering candidates — would silently destroy the `rejected[]` audit trail the golden tables depend on. Resolution (§3.2): requirements are opaque, labeled, pure predicates supplied by adapters and *executed inside* the chooser; rejection reasons carry the label; the engine stays ignorant of bubbles, sidebars, and everything else forever.

**10.3 — Safe areas as first-class geometry: DEFERRED, with the principle conceded and a written trigger.** The reviewer is semantically right — a boundary is availability, not occupancy — and even says `-6` is fine as-is. We hold the strip encoding through `-6`/`-7` for a load-bearing reason, not convenience: one mechanism serves the chooser, the `rejected[]` diagnostics (`safe-area:left` reads perfectly), **and** the `-7` maximal-empty-rectangle fallback, which respects safe areas automatically because they are already obstacles — MER over viewport-minus-strips is provably identical to MER over safe-region-minus-real-obstacles, so the split buys purity at the cost of threading a second concept (`viewport`/`safeArea`/`obstacles`) through every consumer before any consumer distinguishes them — the same dead-concept tax as 10.1. Concessions made now: the strips are constructed in exactly one named helper, `safeAreaObstacles(viewport, margins)` (the concept exists in one place; the future split is a one-call refactor), and the `label` namespace marks them. **Split trigger, binding:** the first consumer that must *generate within* the safe region rather than *reject against* it — at that moment, promote `safeArea` to a first-class input and delete the helper.

**Also adopted:** the reviewer's Layer-A formalization — the cinematographer emits relations, never coordinates — is now an explicit sentence in §1, closing the loop with the LS track's seam doctrine.

## §11 — Disposition of the implementer's amendments A1–A5 (Rev C; grounded in recon R1–R6)

**A1 — canonical `Rect`: ADOPTED.** `@sa/core`'s `Rect` (`{x,y,w,h}`, R1) is canonical because `placeBubble` is the immovable consumer; `composition/types.ts` **re-exports** it (one import site for adapters/dispatchers) and declares no Rect of its own. `PanelRect` (R2) is `readonly {x,y,w,h}` — structurally assignable to the canonical type (TS ignores `readonly` modifiers in property assignability), so `panelRectForMode` needs **zero changes**; the engine treats all rects as immutable by discipline regardless. Installer note: confirm `@sa/episode-visuals` already carries the `@sa/core` dep + tsconfig path before assuming the import resolves — if absent, the cut adds it (manifest + paths), and that edit goes in the README delta table. The shared-`geometry`-leaf fallback is rejected for `-6` as agreed — bigger move, no need.

**A2 — settled rect: ADOPTED, and the recon answered your sub-question.** R4 shows `ResolvedCharacterState.position` is already the destination (`applyPosition` writes it immediately; `previousPosition`/`previousSize`/`positionChangedAtMs` exist purely so the renderer can interpolate "destination motion"). So no event-spelunking is needed: read `state.position`/`state.size`, ignore `previous*` entirely. The two boundary policies (transient slide overlap accepted; present-in-map ⇒ obstacle including `isExiting`) are ruled in §3.4 so neither becomes an accidental per-dispatcher choice. You were right that this was the `-3` failure class — golden tables with synthetic settled rects would never have caught a mid-slide sample, and the render would have disagreed for 600ms every beat.

**A3 — the resolution seam: ADOPTED AS BINDING.** Dispatchers resolve (they already import `comic-primitives` — R5 shows `BubbleDispatcher` calling `resolveCharacterAnchorPx` today, so this is the existing pattern, not a new one); the engine consumes `charRect | null`; `composition/` has **no** dependency on `@sa/comic-primitives`, enforced by a `verify.sh` negative grep (`from "@sa/comic-primitives"` under `src/composition/` == 0). The "one shared helper" in Rev B's wording is hereby clarified to mean *the existing* `resolveCharacterAnchorPx` invoked identically — if a convenience wrapper (`settledCharRect(state, canvas, aspect)`) earns its keep, it lives in `@sa/comic-episodes` beside the dispatchers, never in `composition/`.

**A4 — bubble tail into `-6`: ADOPTED (the cheapness is confirmed, with one widening).** R6 shows `panelBubbleCell` already returns `tail: "down"|"left"|"right"` and constructs cells speaker-adjacently — the half-plane test is a few lines as you predicted. Widening: `"bubble-tail-viable"` must also assert the **cell rect intersects no hard obstacle**, because R6's `Math.max(80, …)` floors can emit degenerate cells that "fit" while overlapping the character or safe strips — a viability check that trusts the clamps would pass exactly the IMG-5 class it exists to kill. One honest caveat for the eyeball review: IMG-5's wanderer may *also* involve `placeBubble`'s intra-cell choice drifting from the speaker within a wide cell; `placeBubble` internals stay out of scope (§6), so if tail-viability + the panel obstacle don't fully cure it, the fix is a `-7` item ("prefer near-speaker within cell"), noted now so nobody force-fits it into `-6`.

**A5 — dirty-tree refusal: ADOPTED verbatim.** `install.sh` step 0: `git status --porcelain -- packages/episode-ir/src/schema.ts packages/episode-compiler/src/stages/05-emit.ts` → non-empty ⇒ refuse with a message naming the OV 8→9 coordination. The `-5` manifest discipline, applied to the cross-program collision. README documents the refusal so the operator isn't surprised mid-sequence.

**Bonus from the recon, banked:** R3 confirms `anchorYPx` lands `top-*`/`mid-*`/`bottom-*` in genuinely distinct Y bands (4% / `midLine(aspect)` / `floorLine(aspect)`) — the row-blindness premise of this entire program is now proven against bytes, and the matrix test's synthetic rects should be generated *through* these same band formulas so the goldens can't drift from the real geometry.

**Build is GREEN-LIT on Rev C.** Expected first deliverable: the `-6` tarball per parent-SOW doctrine (unique non-prefixing name with bumped counter, manifest-driven uninstall, two-stage oracle: 28 codeblock assertions verbatim + `0 (0)` still, then the 14-position golden table + render eyeball on the new fixture).


---

*End of addendum. The one-line summary for the implementer: `-6` builds the seed of Layer B — obstacles in, ordered candidates through dumb geometry, one shared lexicographic chooser out, golden tables proving not just that nothing overlaps but that the right placement won — and stops there. The screenshots are the scope contract: one defect class fixed now with the mechanism that fixes the other four next.*
