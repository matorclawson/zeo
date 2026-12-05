---
name: Composition canvas spike
overview: "Phased path from SPARRING-MEMO-COMPOSITION-CANVAS-01 (already in hand) to a tldraw-hosted composition canvas. Start at Phase 1: certify real-resolver projection and IR patches, then constraints/schema, then tldraw as a non-persistent projection shell in studio-web."
todos:
  - id: p1-project-api
    content: "Phase 1: @sa/composition-canvas project/export APIs + provisional anchoredBudget + fixture + zero-edit round-trip CI; no UI chrome"
    status: completed
  - id: p2-svg-spike
    content: "Phase 2: SVG workbench, density+anchor edits→IR patch accept/reject, format switcher, fidelity chrome"
    status: completed
  - id: p3-still-gate
    content: "Phase 3: remotion still compare + pass/fail spike report (canvas vs frame)"
    status: completed
  - id: p4-constraints
    content: "Phase 4: Live constraints — snap or red for anchors, bands, bubble attachment, bounds"
    status: completed
  - id: p5-schema-pins
    content: "Phase 5: Ratify budget field; add declared-exception prop pins; patch grammar trees/pin"
    status: completed
  - id: p6-tldraw
    content: "Phase 6: Install tldraw as projection host only; IR→shapes→IR; never persist .tldr"
    status: completed
  - id: p7-studio
    content: "Phase 7: Studio-web Compose route, scene library open/fork, patch apply to source"
    status: completed
  - id: p8-harden
    content: "Phase 8: Multi-aspect CI, regression fixtures, docs + operator runbook"
    status: completed
isProject: false
---

# Composition canvas — phased plan to tldraw

## Goal

A tldraw-style composition canvas where the operator brainstorms **frame layout** (anchors, density, balance) over episode IR — IR is the document, the canvas is a projection, the real `@sa/core` resolver runs live, sessions end as reviewable IR patches, and the render stays the verdict for look.

**Authority:** SPARRING-MEMO-COMPOSITION-CANVAS-01 is already in hand (attached to this session). No org-filing / Phase-0 gate. Execution starts at **Phase 1**.

## Non-negotiables (every phase)

1. **Never persist tldraw’s document format.** Load = IR → shapes; save = IR patch. No sibling store.
2. **Real resolver only** — `composeScene` / `buildScene`, `resolveCharacterAnchorPx`, `placeBubble`, character band. No lookalike layout engine.
3. **Declarative edits** — patches write anchors, budgets, pins; never raw bypass x/y as source of truth.
4. **Fidelity chrome** — UI always says “layout preview — not render truth.”
5. **Round-trip gate** — IR → canvas → IR with zero edits stays **byte-identical** (ships with first projection code, not later).

## Corpus facts (plan against these)

| Claim | In-repo truth |
| --- | --- |
| Layout stage | Render-time in [`packages/core`](packages/core/src/sceneEngine.ts) + [`characterLayout.ts`](packages/comic-primitives/src/characterLayout.ts); **not** materializer |
| Browser embed | `@sa/core` is pure TS — low risk |
| Tree density | Engine `BUDGETS` only today — provisional IR field lands in Phase 1; ratify in Phase 5 |
| Per-prop pin | Missing — declared-exception schema in Phase 5 |
| Still compare | `npx remotion still` ([`still-midpoints.mjs`](packages/comic-episodes/src/render/still-midpoints.mjs)), not materializer |
| Host app | [`apps/studio-web`](apps/studio-web) already runs production `EpisodeComposition` in PlayerPane |

```mermaid
flowchart TB
  P1[Phase1 ProjectAPI] --> P2[Phase2 SVGSpike]
  P2 --> P3[Phase3 StillGate]
  P3 --> P4[Phase4 Constraints]
  P4 --> P5[Phase5 SchemaPins]
  P5 --> P6[Phase6 tldraw]
  P6 --> P7[Phase7 Studio]
  P7 --> P8[Phase8 Harden]
```

---

## Phase 1 — Projection core (start here; 2–3 days)

**Purpose:** Prove IR ↔ layout projection with the real resolver and the round-trip gate — **before** any canvas chrome or npm canvas libs.

### Exact achievements

- Pick fixture: one outdoor moment with ProfRod (coverage / world-prop fixture lineage, or a one-moment authored episode under `content/episodes/`).
- New package `@sa/composition-canvas` (`packages/composition-canvas`) depending only on `@sa/core`, `@sa/comic-primitives`, `@sa/episode-ir` (and types). **No React, no Remotion, no tldraw.**
- APIs:
  - `projectMoment(episode, momentId, aspectRatio) → CompositionLayout`
    - Characters via `resolveCharacterAnchorPx`
    - World props via `composeScene(variant, seed, aspect, characterBand?)`
    - Canvas dims via existing `dimensionsFor` / aspect union `"1x1" | "9x16" | "4x5"`
  - `exportMoment(layoutOrSession, baseEpisode) → CompiledEpisode` (identity when untouched)
  - `diffMoment(before, after) → CompositionPatch` (readable ops: `position`, `anchoredBudget`, later `pin`)
- Wire **provisional** `visual.worldProps.anchoredBudget?: number` through `composeScene` / `buildScene` (default-preserving when absent). Memo DoD needs honest `trees: 5→10`; Phase 5 ratifies the field name/shape.
- **CI fixture ships in this phase:** load fixture IR → `projectMoment` → `exportMoment` with zero edits → `JSON.stringify` byte-identical to input. Fail the PR if dirty.
- Unit tests: outdoor + lab variants; aspect switch changes resolved positions; budget override changes prop count.

### Exit criteria

Round-trip A/A green in CI; project API callable from Node and browser bundles; no UI.

### Not in this phase

SVG stage, drag, tldraw, still export, studio route.

---

## Phase 2 — SVG spike workbench (3–4 days)

**Purpose:** Human-playable projection that edits the declarative layer and exits as a patch — still no tldraw (falsify fidelity/UX cheaply).

### Exact achievements

- Studio-web route or pane (e.g. `/compose/:slug/:momentId` or a tab beside EpisodeWorkspace) hosting a **minimal SVG stage**:
  - Real character SVG/PNG assets + world-prop assets under existing brand tokens (same publicDir / registry paths as preview).
  - Format-target dropdown re-calls `projectMoment` for the selected aspect.
  - Chrome banner: **“layout preview — not render truth.”**
- Interactions (declarative only):
  - Drag ProfRod → nearest legal `position` enum (or snap to anchor slots); patch op `character.position: left → bottom-right`.
  - Density control → `anchoredBudget` patch op `worldProps.anchoredBudget: 5 → 10`; re-`composeScene` live.
- **Patch-review exit:** panel listing ops; Accept writes patch onto working IR in memory / scratch; Reject discards session. No auto-write to markdown source yet (that is Phase 7).
- Session model: `CompositionSession = { baseIR, workingIR, layout }` — tldraw store must not appear.

### Exit criteria

Operator can open fixture, move ProfRod, change tree count, see patch text, accept/reject; zero-edit round-trip still green through the UI path.

### Not in this phase

tldraw; remotion still; pin-one-tree; bubble constraint teaching; writing patches back to episode markdown.

---

## Phase 3 — Still gate & fidelity verdict (2 days)

**Purpose:** Memo DoD (6)+(7): eyes on canvas vs real frame; certify or name gaps at `file:line`.

### Exact achievements

- Server endpoint or Makefile target: scratch IR → `npx remotion still` at moment midpoint (reuse [`still-midpoints.mjs`](packages/comic-episodes/src/render/still-midpoints.mjs) / [`pipeline.ts`](apps/studio-web/src/server/pipeline.ts) patterns).
- Compose UI: side-by-side or overlay — SVG projection vs still PNG.
- Spike report artifact (markdown in PR or `docs/decisions/`):
  - Pass/fail: “close enough to trust composition decisions?”
  - Any mismatch named at `file:line` (z-order, grounding, asset scale, band repulsion, etc.).
  - Explicit note: canvas proves layout; Remotion still is still not motion/atmosphere verdict.
- Round-trip gate remains green.

### Exit criteria

**Go / no-go for tldraw charter.** Go = Phase 3 pass. No-go = stop and fix resolver/projection fidelity before Phase 6.

### Not in this phase

tldraw install; product polish; distribution/briefing editor work.

---

## Phase 4 — Live constraints on the canvas (3–4 days)

**Purpose:** Memo load-bearing #3 — canvas teaches the constraint system during play.

### Exact achievements

- Constraint layer over projection (still SVG host is fine):
  - Character anchors: drag snaps to legal `position` slots; illegal hover shows red.
  - Character band / collision buffers: props that would violate promotion-cure / band rules flag red or auto-repulse as the real engine does (same functions, not a copy).
  - Sandbox / frame bounds: no silent off-canvas placement.
  - Bubble attachment (if bubbles shown): may move within reach band; never detach — reuse `placeBubble` / tail attachment contract from [`bubblePlacementUtils.ts`](packages/core/src/bubblePlacementUtils.ts) + existing attachment tests.
- Violations appear in the patch panel as blocked or as “would be rejected by pipeline.”
- Tests: attempting illegal detach/off-bounds does not dirty export toward an illegal IR state.

### Exit criteria

Operator cannot accept a patch that the pipeline would mangle/reject for the covered constraint set; canvas visibly teaches snap-or-red.

### Not in this phase

tldraw; full motion timeline; atmosphere WYSIWYG.

---

## Phase 5 — Schema ratification & declared-exception pins (3–5 days)

**Purpose:** Make “drag one specific tree” and stable density patches first-class IR — Master-shaped, not spike hacks.

### Exact achievements

- Ratify `visual.worldProps.anchoredBudget` (or renamed final field) in [`episode-ir` schema](packages/episode-ir/src/schema.ts) + [`IR_SPEC.md`](docs/IR_SPEC.md) / moment format docs; compiler passthrough; Remotion path unchanged when absent.
- Add **declared-exception** prop pins, e.g. `visual.worldProps.pins?: { kind, indexOrKey, x?, y?, anchor? }[]` (exact shape per Master ruling):
  - Unpinned props stay seed/budget resolved.
  - Pinned props override placement after `composeScene` (or skip RNG slot and inject fixed), matching “exception” doctrine.
- Patch grammar: `trees: 5→10`, `prop.pin[AtomicTree#2]: …`, `profrod.anchor: …`.
- Update project/export/diff APIs + round-trip fixtures for pinned scenes.
- Still-compare regression on a pinned fixture (one still).

### Exit criteria

Pinned + budget patches survive compile → project → still without a second store; docs describe the fields.

### Not in this phase

tldraw (prefer sequential after schema so custom shapes are shaped once).

---

## Phase 6 — tldraw as projection host (4–6 days)

**Purpose:** Replace the SVG spike shell with tldraw for pan/zoom/selection UX — **without** adopting tldraw as source of truth.

### Exact achievements

- Add `tldraw` (and only required peers) to `apps/studio-web` (or the canvas package’s React layer).
- **Adapter contract (hard):**
  - `layoutToTldrawShapes(CompositionLayout) → TLShape[]` (custom shape types for character, worldProp, frame, bubble).
  - `tldrawEditsToPatch(editor, baseLayout) → CompositionPatch` — maps shape transforms back to **declarative** ops (anchor slot, budget via UI control, pin), never “save .tldr”.
  - On every declarative change: re-run `projectMoment` and **replace** shapes from IR/layout (projection refresh), so tldraw cannot drift into a second document.
- Persistence policy enforced in code + test: no `getSnapshot()` write to disk/localStorage for episode composition; only IR patch export.
- Port Phase 2–4 interactions onto tldraw custom shapes (drag character → anchor; density control in chrome outside or as non-shape UI; pin via select+drag prop).
- Keep fidelity banner + format switcher.
- Round-trip CI still uses project/export APIs (tldraw not in the Node fixture path).

### Exit criteria

Operator workflow runs entirely on tldraw chrome; abandoning the session leaves no `.tldr` artifact; accept still yields the same patch grammar as Phase 2; A/A round-trip green.

### Failure handling

If tldraw forces document-centric persistence patterns that fight projection refresh, stop and document — keep SVG host rather than accept a two-store design (memo sync-census rule).

---

## Phase 7 — Studio productization (4–6 days)

**Purpose:** Make the canvas a real studio leg: author → **compose** → certify → distribute.

### Exact achievements

- First-class Compose entry in studio-web shell (nav + deep link from EpisodeWorkspace moment).
- **Scene library:** open any compiled episode moment as a composition session (IR → canvas); fork session without mutating source until accept.
- Accept path:
  - Apply patch to working compiled IR for preview/still.
  - Optional Phase-7b: map patch back to authored moments markdown / YAML CST (same spirit as existing moment card edits) so source stays SSOT — only if mapping is reliable; otherwise accept writes a reviewed IR sidecar and a human merge step is explicit.
- Wire “compare still” into the Compose UI as a one-click action (Phase 3 endpoint).
- Format-target switcher persists per-session only (not a second store).
- PlayerPane can optionally show accepted working IR (real Remotion) beside canvas for layout spot-checks — Remotion remains look/motion instrument.

### Exit criteria

Operator opens an existing outdoor episode, riffs composition, accepts a small patch, regenerates a still, without leaving studio-web.

### Not in this phase

Motion editing, timeline scrubbing as composition authority, distribution push.

---

## Phase 8 — Hardening & cadence (ongoing / ~1 week)

**Purpose:** Sustainable gates so the canvas cannot quietly become a second authoring system.

### Exact achievements

- CI matrix: round-trip A/A on N fixture moments × 3 aspects.
- Optional perceptual still-diff threshold job (hash / diagnostics) for pinned golden frames — advisory, not “canvas equals render.”
- Docs: operator runbook (“compose vs render”), schema fields, patch grammar examples.
- Makefile targets: `make composition-roundtrip`, `make composition-still slug=… moment=…`.
- Explicit non-goals restated in UI and docs (no feTurbulence / timing claims).

### Exit criteria

Gates in `make verify` or a documented smoke path; new contributors cannot miss the fidelity boundary.

---

## Phase dependency summary

| Phase | Delivers | Unlocks |
| --- | --- | --- |
| 1 Project API | Real resolver projection + provisional budget + A/A CI | All UI hosts |
| 2 SVG spike | Playable declarative edit + patch exit | Human DoD |
| 3 Still gate | Canvas↔frame trust verdict | Go/no-go for tldraw |
| 4 Constraints | Snap-or-red teaching | Safe tldraw interactions |
| 5 Schema pins | Density + pin as IR | Stable patch grammar |
| 6 tldraw | Projection host UX | Product feel |
| 7 Studio | Compose leg in studio-web | Daily operator use |
| 8 Harden | CI + docs + make targets | Cadence |

## Package / file touch map (across phases)

- **New:** `packages/composition-canvas/` — project, export, diff, types, Node round-trip tests
- **Schema/engine:** [`packages/episode-ir/src/schema.ts`](packages/episode-ir/src/schema.ts), [`packages/core/src/sceneEngine.ts`](packages/core/src/sceneEngine.ts) / [`sceneSpec.ts`](packages/core/src/sceneSpec.ts)
- **Studio UI:** [`apps/studio-web`](apps/studio-web) — Compose route, SVG then tldraw host, patch panel, still action via [`pipeline.ts`](apps/studio-web/src/server/pipeline.ts)
- **Still:** reuse [`packages/comic-episodes/src/render/still-midpoints.mjs`](packages/comic-episodes/src/render/still-midpoints.mjs)
- **Docs:** `docs/IR_SPEC.md`, moment format, short compose runbook

## Explicitly out of program scope

- Replacing Remotion preview/render
- Animation timeline / motion authoring on the canvas
- Briefing editor and distribution buffer (sibling studio legs)
- Persisting `.tldr` or any canvas-native document beside IR
- Org memo filing / Phase-0 prerequisites (memo already attached)
