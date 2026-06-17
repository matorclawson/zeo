# SOW Addendum — `phase-fx-wide-visual-reflow` · `-6` Design Resolution & Composition Roadmap (Rev A)

**Status:** 🟢 BINDING for `-6`. This addendum resolves §6 of the in-flight SOW after two review rounds (the first reviewing Claude's answers; an external architecture critique; the operator's render screenshots from fixture 905/913-era output) and one operator doctrine statement. It supersedes the §6 *proposal* — the §6 *questions* are all answered here. Everything else in the parent SOW (doctrine §2, history §5, file map §7) stands.

**Verdict on the external feedback:** adopted in skeleton, corrected in three places (§4). The screenshots settle what was debatable: the obstacle problem was never panel-vs-character; it is scene composition with competing actors, and `-6` must lay the substrate for that without trying to be it.

---

## §1 — The two-layer doctrine (operator-stated; now binding across programs)

The platform's end state is that **nobody authors pixel placement** — not humans, not the LLMaLS:

- **Layer A — semantic staging (in the IR, eventually inferred).** "ProfRod and Mator face each other, same row, adjacent columns." Grid positions, sizes, semantic anchors (`speakerId`, `anchor: <entity>`). This is what the LS track's future cinematographer will emit from intent labels. It is coarse, ratio-agnostic, and *meaningful*.
- **Layer B — pixel composition (computed at render, NEVER in the IR).** A deterministic engine resolves Layer A + canvas + content measurements into actual rects, avoiding collisions, respecting margins, keeping related content adjacent. Same inputs → same frame, forever.

**Consequences, each enforceable:** the IR carries semantic references (`speakerId: rod`), never pixel rects — a rect in the IR is a Layer-B leak (it bakes in canvas/ratio/camera and dies on the first responsive change). The renderer's dispatchers all consume **one** Layer-B engine so visual == obstacle can't drift. And the engine is a pure function over typed inputs — no physics, no solver loops, no learned scoring in the decision path. The external critique's "occupancy/candidates/scoring/priority" layers are the correct *vocabulary for Layer B*; its cost-surface/SDF/saliency layers are future Layer-B refinements that must never compromise determinism or testability.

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
export interface CompositionObstacle {
  rect: Rect;
  hard: boolean;     // hard: candidate rejected on intersection
  weight: number;    // soft: clearance penalty multiplier (hard obstacles: ignored)
  label: string;     // "character:rod" | "bubble" | "safe-area:left" … — for diagnostics & tests
}
```

Hard in `-6`: character body rect **inflated by a fixed face/headroom margin** (one constant — this is the entire practical content of "influence fields" today), the bubble's chosen cell, the four safe-area edge strips (frame margins as obstacles — kills the offscreen bleed class with zero special-casing). Soft in `-6`: nothing yet. The `weight` field exists so `-7` can add soft scenery without a signature change; it is dead weight today and that is deliberate (a second rewrite avoided for the cost of one field).

### 3.2 The chooser (one shared module — NOT per-adapter, correcting the feedback)

```ts
// packages/episode-visuals/src/composition/choosePlacement.ts
export interface PlacementCandidate { id: string; rect: Rect; }   // id: "right-mid", "wide-top", …
export function choosePlacement(
  candidates: readonly PlacementCandidate[],   // ORDERED — order is the final tie-break
  obstacles: readonly CompositionObstacle[],
  prefer?: { nearRect?: Rect },                // distance penalty target (the speaker, per IMG-5)
): { chosen: PlacementCandidate; rejected: Array<{ id: string; reason: string }> };
```

Selection rule, documented and total: reject any candidate intersecting a hard obstacle → among survivors minimize `(distance to prefer.nearRect, then −clearance, then candidate order)` lexicographically. **Lexicographic, not summed floats** — summed weights invite magic-number tuning and brittle tests; lexicographic order is explainable in one sentence per decision and the `rejected[]` reasons make every frame's choice auditable (the feedback's "explainable" requirement, made structural). If no candidate survives hard constraints, fall back to the first candidate **and emit a diagnostic** — never throw at render time.

The external feedback proposed candidate-generation + scoring **inside each adapter**; that duplicates the engine per content kind and they drift. Correction: adapters own only their *candidate sets* and *content size estimates*; the chooser is shared. The shared layer is now two dumb things — `panelRectForMode` (geometry, untouched, the feedback's "keep the primitive stupid" point, which was also our Q3 answer) and `choosePlacement` (selection) — and neither knows what notation is.

### 3.3 The notation adapter on top

`notationGridLayout(notation, charRect | null, canvasW, canvasH)` builds candidates **as `(mode, side, band)` tuples lowered through `panelRectForMode`** — candidate set: `{opposite-column} × {top,mid,bottom}` + `wide-top` + `wide-bottom`, same-column bands appended last as survivors-of-last-resort. "Opposite side" thereby stops being an architectural concept and becomes an *emergent preference* (opposite-column candidates simply tend to win on clearance) — the feedback's "the engine shouldn't know about opposite, it should know about cost," implemented without giving up the closed candidate set. **Center/mid-center needs no special case anymore:** with no meaningful opposite, the band candidates compete on clearance and the documented candidate order decides — encode the expected winners in the golden table (below) so the rule can't drift. Glossary gets the max-width **clamp independent of content** (estimates may shrink it, never grow it).

### 3.4 IR + dispatchers (unchanged from the prior review, restated as binding)

`speakerId` (semantic) added to `NotationVisualEventSchema`; `speakerPosition` retained as degraded fallback; **no rects in the IR, ever** (§1 — the feedback and our review agree; it is now doctrine, not preference). Rect resolution: one shared helper, sampled at the **event's start** via `characterStatesAt`, used identically by `NotationDispatcher` and `BubbleDispatcher`; speaker absent → no character obstacle → wide/centered path. Bubble placement feeds the *chosen* panel rect back as a hard obstacle into `placeBubble`/`panelBubbleCell`, and bubble-cell viability is a **hard constraint** in the panel's own scoring (a panel placement that leaves the bubble no viable cell is rejected, not penalized).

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
| `CompositionObstacle` now | Adopted minimal (`hard` + dormant `weight` + `label`) |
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

---

*End of addendum. The one-line summary for the implementer: `-6` builds the seed of Layer B — obstacles in, ordered candidates through dumb geometry, one shared lexicographic chooser out, golden tables proving not just that nothing overlaps but that the right placement won — and stops there. The screenshots are the scope contract: one defect class fixed now with the mechanism that fixes the other four next.*
