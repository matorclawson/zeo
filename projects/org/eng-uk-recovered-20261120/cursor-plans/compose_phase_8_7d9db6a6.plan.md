---
name: Compose Phase 8
overview: Create `cursor/compose-phase-8-tldraw` from the clean Phase 7 tip and replace only the render host’s SVG interaction chrome with a transient tldraw layer over the real Remotion frame. Localhost needs no license; the existing `TLDRAW_API_KEY` will be treated as the domain-restricted SDK license and only supplied for a production `profrod.ai` host, so no CNAME is required for local Studio work.
todos:
  - id: branch-dependency
    content: Create the Phase 8 branch and add/configure tldraw licensing safely
    status: completed
  - id: tldraw-host
    content: Implement transient custom shapes and the Remotion-backed tldraw stage
    status: completed
  - id: gesture-bridge
    content: Bridge tldraw gestures to host-neutral declarative commands
    status: completed
  - id: workspace-integration
    content: Integrate camera, toolbar, selection, undo/redo, and Schematic fallback
    status: completed
  - id: verification
    content: Add parity/browser tests, update docs, and run repository gates
    status: completed
isProject: false
---

# Compose Phase 8 — tldraw interaction host

## 1. Branch and dependency baseline
- Create `cursor/compose-phase-8-tldraw` from current `cursor/compose-phase-7-host-adapters` (`f33304ae3`) after confirming the tree is clean and Phase 7 parity tests remain green.
- Add the current `tldraw` package to [`apps/studio-web/package.json`](apps/studio-web/package.json) through npm, updating the root lockfile; import the SDK stylesheet once at the Studio app boundary.
- Map the already-loaded `TLDRAW_API_KEY` to an explicit client license prop without logging or reading its value. Omit it on localhost/HTTP development; only use it for a production `profrod.ai` hostname. Document the variable in [`.env.example`](.env.example).

## 2. Build a transient Compose tldraw host
- Add a focused tldraw module under [`apps/studio-web/src/app/components/compose-tldraw/`](apps/studio-web/src/app/components/) containing custom `character-handle`, `prop-handle`, and locked frame/guide shape utilities plus a projection bridge.
- Project deterministic tldraw records from `buildInteractionHandles`; refresh them from the current `CompositionLayout` and selection on every accepted draft projection. Do not set a `persistenceKey`, write localStorage, call `getSnapshot()`, or introduce `.tldr` state.
- Keep `EpisodeComposition` / Remotion `Thumbnail` as the actual scene image at page coordinates `(0,0)` and render transparent tldraw hit targets above it. Configure a bounded camera for fit, pan/hand, wheel zoom, select, translate, and only supported character resize; hide drawing, text, arrows, deletion, rotation, duplication, and default editing UI.

## 3. Translate tldraw events through the existing adapters
- Convert shape translation into `InteractionDragGesture` and pass it through `resolveInteractionDrag`; dispatch only the resulting declarative `CompositionCommand`s from [`ComposeWorkspace.tsx`](apps/studio-web/src/app/routes/ComposeWorkspace.tsx).
- Reproject after each completed gesture so tldraw never becomes authoritative. Preserve snap guides, blocked prop drops, Problems-panel violations, save blocking, selected-character synchronization, and draft-level undo/redo.
- If resize is enabled, add a small host-neutral character-resize adapter in [`packages/composition-canvas/src/interaction/`](packages/composition-canvas/src/interaction/) that quantizes bounds to canonical authored sizes and emits `updateCharacter`; otherwise expose no resize affordance. Keep Schematic on the existing SVG host as the diagnostic comparison path.

## 4. Integrate the host and preserve render truth
- Refactor [`CompositionRenderStage.tsx`](apps/studio-web/src/app/components/CompositionRenderStage.tsx) to mount the new transparent interaction layer and use tldraw camera coordinates for pan/zoom while retaining Remotion loading/error behavior and real frame selection.
- Update [`ComposeStageHost.tsx`](apps/studio-web/src/app/components/ComposeStageHost.tsx) and [`ComposeToolbar.tsx`](apps/studio-web/src/app/components/ComposeToolbar.tsx) so the default is clearly “Render + tldraw,” Schematic remains available, handle visibility works, and moment/aspect switches reset ephemeral editor records without losing the source draft.

## 5. Prove parity, reload safety, and rollout gates
- Extend [`packages/composition-canvas/tests/interaction-parity.test.ts`](packages/composition-canvas/tests/interaction-parity.test.ts) for any resize adapter and add Studio tests for deterministic shape projection/event translation.
- Extend [`apps/studio-web/scripts/compose-fixture-smoke.mjs`](apps/studio-web/scripts/compose-fixture-smoke.mjs) to verify tldraw mounts over a painted Remotion stage, pan/zoom, character select/move/snap, prop pin/error recovery, draft undo/redo, moment switching, source save, reload-from-disk equivalence, no tldraw persistence artifacts, Schematic fallback, and stable wide/narrow layouts.
- Update [`docs/COMPOSITION_CANVAS.md`](docs/COMPOSITION_CANVAS.md) and [`docs/decisions/composition-canvas-spike-01.md`](docs/decisions/composition-canvas-spike-01.md) with the final authority boundary and license behavior.
- Run package typechecks/tests, composition A/A, browser smoke, Studio lint/typecheck, `make agent-smoke`, and final `make verify`/`zeo` path verification before handoff. Keep the work as a reviewable branch; do not commit or open a PR unless requested.