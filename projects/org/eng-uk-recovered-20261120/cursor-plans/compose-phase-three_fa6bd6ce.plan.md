---
name: compose-phase-three
overview: Build Phase 3 around source-shaped authored drafts and compiler reprojection, eliminating direct mutation of generated IR for new commands. Add canonical scene/character asset catalogs and wire Compose’s existing interactions through the same draft→source→compile path, without adding the Phase 4 inspector UI or Phase 5 disk save.
todos:
  - id: authored-contract
    content: Add source-shaped draft types and align compiler/content-collection world-prop validation
    status: completed
  - id: command-reducer
    content: Implement complete declarative scene-authoring commands and CST adapters
    status: completed
  - id: session-compile
    content: Migrate Compose session and existing gestures to source-buffer recompilation with last-good retention
    status: completed
  - id: canonical-catalogs
    content: Add Node-safe asset manifests and typed Studio scene/character catalog endpoints
    status: completed
  - id: phase3-verification
    content: Add reducer, CST, compiler, catalog, and Compose regression coverage; run Phase 3 gates
    status: completed
isProject: false
---

# Compose Phase 3: Authoring Contract and Catalogs

## Scope and architectural boundary

- Keep `content/episodes/<slug>.md` as the in-memory document even before Phase 5 persistence: every command updates the selected moment’s CST-backed YAML buffer, then calls the existing compile-source endpoint to regenerate coherent moments, timelines, timing, seeds, and species. Do not hand-repair `CompiledEpisode`’s triple store in [`packages/composition-canvas/src/patch.ts`](packages/composition-canvas/src/patch.ts).
- Introduce a source-shaped `AuthoredMomentDraft` and declarative `CompositionCommand` model in [`packages/composition-canvas/src/`](packages/composition-canvas/src/). It will type the Phase 3-controlled fields—audio/hold, visual environment, cast, furniture, and world-prop overrides—using enums from [`packages/episode-ir/src/constants.ts`](packages/episode-ir/src/constants.ts), while excluding generated IR fields such as seeds, species, timeline events, and millisecond timing.
- Preserve unsupported/advanced authored keys through CST mutations rather than round-tripping the entire moment through JSON. Phase 3 remains in-memory; hash-checked atomic disk persistence stays in Phase 5.
- Treat “pose” as `characters[].variant`; include world-prop budgets/pins, not the separate registry-backed `moment.props[]` stream. Keep Phase 4’s tabbed scene-builder controls out of this phase.

## Implementation

1. **Align the authored contract with compiler truth**
   - Add draft audio, visual/background, character, furniture, and world-prop types plus runtime guards in a new composition-canvas authoring module, reusing `SceneFieldValue`, `Palette`, `CameraMove`, `Position`, `Size`, `ActionName`, `FurnitureKind`, and `FurniturePosition` from [`packages/episode-ir/src/constants.ts`](packages/episode-ir/src/constants.ts).
   - Extend [`packages/episode-compiler/src/stages/validate/types.ts`](packages/episode-compiler/src/stages/validate/types.ts) and [`packages/episode-compiler/src/stages/validate/visual.ts`](packages/episode-compiler/src/stages/validate/visual.ts) so `worldProps.budgets` and `worldProps.pins` survive validation instead of being discarded; keep [`packages/episode-compiler/src/stages/04-resolve.ts`](packages/episode-compiler/src/stages/04-resolve.ts) as the sole inheritance/default/generated-field authority.
   - Synchronize the structural schema in [`content-collections.ts`](content-collections.ts) with the canonical episode-ir registries and add the missing authored world-prop shape, avoiding new handwritten enum drift.

2. **Replace layout-only mutation with authored commands**
   - Add exhaustive commands and immutable reducer helpers for environment/background, cast add/remove/update (`variant`, `action`, `position`, `size`, `flip`), furniture add/remove/update/reorder, world-prop budget/pin/clear-pin, and speech/voiceOnly/hold metadata.
   - Give each command validation, stable coalescing/summary behavior, and a minimum-valid-moment invariant. Retain the current projection/A-A APIs for compatibility, but mark direct compiled-IR patching as the legacy fixture/still path rather than extending it to timelines.
   - Extend [`apps/studio-web/src/app/lib/moments.ts`](apps/studio-web/src/app/lib/moments.ts) with command-to-CST mutations and draft extraction for one moment, preserving comments and unrelated keys/bytes as far as the YAML Document API permits.

3. **Compile drafts after meaningful edits**
   - Refactor [`apps/studio-web/src/app/hooks/useCompositionSession.ts`](apps/studio-web/src/app/hooks/useCompositionSession.ts) to load source plus compiled IR, hold base/working source and selected draft, dispatch commands, and compile the working buffer through the existing `POST /api/episodes/:slug/compile` path. Keep the last successful compiled session/render when a draft fails validation and surface diagnostics without losing the draft.
   - Route existing character drag, prop budget, and prop pin interactions in [`apps/studio-web/src/app/routes/ComposeWorkspace.tsx`](apps/studio-web/src/app/routes/ComposeWorkspace.tsx) through commands so they exercise the production authoring path now. Accept/reject remains in-memory; no disk write is added.

4. **Create canonical catalogs and asset availability**
   - Add Node-safe runtime variant metadata for Mator and Quackster alongside ProfRod’s existing pose constants under [`packages/assets/src/characters/`](packages/assets/src/characters/), including `available`, `placeholder`, static/animated/video kind, alt text, and resolvable thumbnail source. Keep directional/internal variants non-authorable.
   - Build a dedicated Studio catalog service from `@sa/episode-ir` registries, `@sa/studio/character` loaders, and the pure asset metadata. Add typed wire contracts in [`apps/studio-web/src/shared/api.ts`](apps/studio-web/src/shared/api.ts), routes in [`apps/studio-web/src/server/api.ts`](apps/studio-web/src/server/api.ts), and clients in [`apps/studio-web/src/app/lib/api.ts`](apps/studio-web/src/app/lib/api.ts).
   - Expose catalog and contained thumbnail endpoints; return unavailable/placeholder variants explicitly and reject invalid character/variant thumbnail requests before selection. Do not import SVG-bearing registry modules into the Node server.

5. **Verification and acceptance**
   - Add composition-canvas reducer tests for every command family, identity/no-op behavior, command summaries, clear-pin, and exclusion of generated fields.
   - Extend [`apps/studio-web/tests/moments.test.ts`](apps/studio-web/tests/moments.test.ts) for CST preservation and add catalog service/API tests covering canon joins, authorable variants, placeholders, missing assets, and path containment.
   - Add compiler/content-collection fixtures proving authored budgets/pins compile into `CompiledMoment.visual.worldProps` and environment events; add a multi-moment integration case proving an audio/hold command recompiles downstream timing rather than patching it manually.
   - Run focused package tests/typechecks, content generation, the composition A/A and browser smoke gates, then `npx dt agent-smoke`. Update [`docs/COMPOSITION_CANVAS.md`](docs/COMPOSITION_CANVAS.md) to document draft→source→compiler projection and catalog ownership; defer broader moment/IR spec revisions to Phase 9 unless implementation changes the public format.