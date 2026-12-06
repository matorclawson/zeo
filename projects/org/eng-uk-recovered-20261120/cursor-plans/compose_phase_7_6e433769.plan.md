---
name: Compose Phase 7
overview: Complete and verify the remaining Phase 6 acceptance gaps on its current branch, commit that baseline, then branch and implement host-neutral interaction adapters with parity and save-safety coverage. Phase 7 work will live on `cursor/compose-phase-7-host-adapters`; tldraw remains out of scope.
todos:
  - id: verify-phase6
    content: Complete and verify all Phase 6 acceptance gaps on the current branch
    status: completed
  - id: land-phase6
    content: Commit the verified Phase 6 completion on its existing branch
    status: completed
  - id: branch-phase7
    content: Create the isolated Phase 7 host-adapters branch from verified HEAD
    status: completed
  - id: adapter-contracts
    content: Implement pure handle, gesture, constraint-guide, and viewport adapters
    status: completed
  - id: migrate-hosts
    content: Migrate render and schematic hosts to the shared adapters
    status: completed
  - id: constraint-save-gate
    content: Surface typed problems and block Save on constraint errors
    status: completed
  - id: parity-hardening
    content: Add host parity/browser coverage, docs, and run repository gates
    status: completed
isProject: false
---

# Compose Phase 7 Host Adapters

## 1. Verify the Phase 6 baseline
- Audit commit `c23ed2c8` on `cursor/compose-phase-6-workspace-polish` against every Phase 6 requirement in [`apps/studio-web/src/app/components/ComposeLayout.tsx`](apps/studio-web/src/app/components/ComposeLayout.tsx), [`ComposeStillCompare.tsx`](apps/studio-web/src/app/components/ComposeStillCompare.tsx), [`ComposeToolbar.tsx`](apps/studio-web/src/app/components/ComposeToolbar.tsx), [`ComposeProblems.tsx`](apps/studio-web/src/app/components/ComposeProblems.tsx), and [`ComposeWorkspace.tsx`](apps/studio-web/src/app/routes/ComposeWorkspace.tsx).
- Close the verified remaining gaps on this branch:
  - show explicit loading/error states while the inspector catalog loads;
  - add selected-moment semantics and arrow-key behavior for the compact pane tabs;
  - remove the legacy stage violation list that duplicates Problems and covers render truth;
  - harden the browser smoke with isolated persisted state, split/collapse persistence across reload, and Still fit/zoom plus error/retry coverage.
- Run focused Studio/package tests, typecheck/lint, `make composition-compose-smoke`, and confirm the 1280×720, 1440×900, and compact viewport assertions—including stage/still non-overlap and no post-render layout shift. Then run `make verify` and `zeo doctor`.
- Commit the completed Phase 6 baseline on `cursor/compose-phase-6-workspace-polish` before creating the Phase 7 branch; do not mix these repairs into Phase 7.

## 2. Create the isolated Phase 7 branch
- From the clean, synchronized, verified Phase 6 HEAD, create `cursor/compose-phase-7-host-adapters` and register it as the active branch.
- Keep tldraw absent; this branch establishes the interaction contract consumed by the current SVG/render hosts and later by tldraw.

## 3. Add pure interaction and viewport contracts
- Add package-owned modules under [`packages/composition-canvas/src/`](packages/composition-canvas/src/) for:
  - projecting `CompositionLayout` plus selection into typed character/prop handles;
  - normalizing pointer drag/resize gestures into host-independent intents;
  - converting intents into `CompositionCommand` values plus typed `ConstraintViolation[]` and snap-guide overlay data;
  - pure fit/zoom and canvas/screen transforms shared by every host.
- Reuse existing [`constraints.ts`](packages/composition-canvas/src/constraints.ts), [`propPlane.ts`](packages/composition-canvas/src/propPlane.ts), and [`commands.ts`](packages/composition-canvas/src/commands.ts); export the new API through [`index.ts`](packages/composition-canvas/src/index.ts). Keep authored YAML as the only document and emit no host snapshots.

## 4. Migrate both current hosts to the adapters
- Refactor [`CompositionRenderStage.tsx`](apps/studio-web/src/app/components/CompositionRenderStage.tsx) and [`CompositionSvgStage.tsx`](apps/studio-web/src/app/components/CompositionSvgStage.tsx) so they only collect pointer events and render projected handles/guides; remove their duplicated coordinate and gesture semantics.
- Update [`useStageViewport.ts`](apps/studio-web/src/app/hooks/useStageViewport.ts) to wrap the package’s pure viewport math while retaining DOM measurement, and update [`ComposeStageHost.tsx`](apps/studio-web/src/app/components/ComposeStageHost.tsx) / [`ComposeWorkspace.tsx`](apps/studio-web/src/app/routes/ComposeWorkspace.tsx) to dispatch the adapter’s declarative commands.
- Preserve render truth below the overlay, Schematic as diagnostic mode, selection behavior, grab offsets, character snapping, prop-plane conversion, zoom/fit, and undo/redo.

## 5. Make constraint outcomes actionable
- Carry typed violations—including severity and code—through the workspace rather than flattening them to strings.
- Update [`ComposeProblems.tsx`](apps/studio-web/src/app/components/ComposeProblems.tsx) to distinguish warnings from errors, show snap guidance without covering the stage, and retain compiler diagnostics.
- Thread an error-severity constraint gate into [`ComposeInspector.tsx`](apps/studio-web/src/app/components/ComposeInspector.tsx): allow safe preview/recovery actions, but disable source Save while any active constraint error exists and explain why.

## 6. Prove host parity and harden the branch
- Add focused `@sa/composition-canvas` tests for handle projection, viewport round trips, snapping/guides, character drag, prop pinning, and error/warning classification.
- Add parity fixtures proving equivalent render-host and schematic-host gestures produce the same `CompositionCommand` and byte-equivalent `AuthoredMomentDraft` changes; extend [`compose-fixture-smoke.mjs`](apps/studio-web/scripts/compose-fixture-smoke.mjs) to exercise both hosts and the Save-blocking/Problems behavior.
- Update [`docs/COMPOSITION_CANVAS.md`](docs/COMPOSITION_CANVAS.md) with the adapter boundary and parity contract, then run package tests, Studio typecheck/lint, `make composition-roundtrip`, `make composition-compose-smoke`, `make agent-smoke`, `make verify`, and `zeo doctor`. Leave the Phase 7 branch ready for review without adding tldraw; do not create its commit unless separately requested.