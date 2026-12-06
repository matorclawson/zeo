---
name: Compose Director Workspace
overview: "Turn Compose into a first-class scene-director workspace: select an episode and moment before editing, create complete scenes and new episode shells from canonical registries, save safely back to moments YAML, and culminate in a hybrid tldraw interaction layer over the real Remotion render."
todos:
  - id: foundation
    content: Land and stabilize the current render-truth/multi-band foundation
    status: pending
  - id: navigation
    content: Build episode-first landing, moment picker, and composition session hook
    status: pending
  - id: authoring-contract
    content: Create authored-moment draft model and canonical scene/asset catalogs
    status: pending
  - id: scene-builder
    content: Implement full new-episode, new-moment, scene, cast, set, and story controls
    status: pending
  - id: source-save
    content: Add previewed, hash-checked, atomic moments-YAML persistence
    status: pending
  - id: workspace-polish
    content: Rebuild Compose with resizable panes and dedicated Still compare surface
    status: pending
  - id: host-adapters
    content: Extract host-neutral gesture, constraint, and projection adapters
    status: pending
  - id: tldraw
    content: Adopt tldraw as transparent interaction layer over Remotion render
    status: pending
  - id: hardening
    content: Add fixture matrix, browser layout tests, gates, and operator docs
    status: pending
isProject: false
---

# Compose Director Workspace

## Product contract

- **Two entry paths:** open an existing episode, then select its moment; or create an episode shell / append a new moment and enter the same editor.
- **One document:** `content/episodes/<slug>.md` moments YAML remains authoritative. Compiled IR, Remotion, and tldraw are projections.
- **Real assets first:** the default stage is `EpisodeComposition`; tldraw eventually supplies selection, pan/zoom, and drag handles over that render, never replacement artwork or `.tldr` persistence.
- **Safe save:** preview source changes, enforce an expected-content hash, write atomically, recompile, and retain the last good scene if validation fails.

```mermaid
flowchart LR
  EpisodePicker[EpisodePicker] --> MomentPicker[MomentPicker]
  MomentPicker --> SceneSession[SceneSession]
  NewEpisode[NewEpisodeShell] --> SceneSession
  NewMoment[NewMoment] --> SceneSession
  SceneSession --> DraftMoment[AuthoredMomentDraft]
  DraftMoment --> Compile[CompilerValidation]
  Compile --> RenderStage[RemotionRenderTruth]
  RenderStage --> InteractionLayer[SVGThenTldrawOverlay]
  InteractionLayer --> DraftMoment
  DraftMoment --> SavePreview[SourceDiffAndConflictCheck]
  SavePreview --> EpisodeMarkdown[EpisodeMarkdown]
```

## Phase 1 — Land and stabilize the corrected foundation

- Finish the current uncommitted render-truth work before expanding scope: multi-band `worldProps.budgets`, `propPlane`, `CompositionRenderStage`, still cleanup, and removal of the failed geo-box tldraw host.
- Preserve the A/A projection gate and add a browser smoke for `/compose/fixture/outdoor-01`.
- Primary files: [packages/composition-canvas/src/](packages/composition-canvas/src/), [apps/studio-web/src/app/components/CompositionRenderStage.tsx](apps/studio-web/src/app/components/CompositionRenderStage.tsx), [docs/COMPOSITION_CANVAS.md](docs/COMPOSITION_CANVAS.md).

## Phase 2 — Episode-first and moment-first workspace

- Replace the fixture-first `/compose` empty state with `ComposeLanding`: searchable episodes, recent work, “New episode,” and explicit moment selection before entering the stage.
- Add a persistent moment rail/timeline inside Compose; switching moments updates `/compose/:slug/:momentId` and prompts before discarding dirty edits.
- Extract loading, URL synchronization, dirty state, accept/reject, and last-good compilation into `useCompositionSession` rather than keeping them in one route component.
- Reuse Studio patterns: `SplitPane`, `Timeline`, `Panel`, `Tabs`, status badges, search/filter controls, and `useLiveCompile` behavior.
- Primary files: [apps/studio-web/src/app/routes/ComposeWorkspace.tsx](apps/studio-web/src/app/routes/ComposeWorkspace.tsx), new `ComposeLanding.tsx`, `ComposeMomentRail.tsx`, `useCompositionSession.ts`, and [apps/studio-web/src/app/App.tsx](apps/studio-web/src/app/App.tsx).

## Phase 3 — Canonical scene-authoring model and catalogs

- Introduce an `AuthoredMomentDraft` matching the moments YAML contract, separate from `CompiledEpisode`; compile the draft into IR after each meaningful edit instead of mutating generated timelines by hand.
- Add typed server catalog endpoints sourced from canonical registries:
  - scene/background variants, palettes, cameras, furniture, positions, sizes, and actions from `@sa/episode-ir`;
  - characters/species/canon from `@sa/studio/character`;
  - real pose/variant thumbnails from asset registries, with missing-asset validation before selection.
- Expand composition patch/session commands from layout-only operations to scene authoring: scene/background, character add/remove, pose, action, position, size, flip, furniture, prop budgets/pins, and minimum audio/hold metadata.
- Keep compiler-generated fields—seeds, species stamping, timelines, timing—out of the authoring UI.
- Primary files: [packages/episode-ir/src/schema.ts](packages/episode-ir/src/schema.ts), [packages/episode-ir/src/constants.ts](packages/episode-ir/src/constants.ts), [packages/composition-canvas/src/](packages/composition-canvas/src/), [packages/episode-compiler/src/stages/04-resolve.ts](packages/episode-compiler/src/stages/04-resolve.ts), and new Studio catalog APIs.

## Phase 4 — Full scene builder and creation flows

- Add a guided new-episode shell flow: slug/title/pillar/cast, then create the first valid moment. Add “New moment” to existing episodes using `nextMomentId` and inherited defaults.
- Build a structured inspector with tabs or collapsible panels, not one scrolling rail:
  - **Scene:** background/scene, palette, camera, aspect preview;
  - **Cast:** searchable character cards, pose thumbnail grid, action, size, facing, position;
  - **Set:** furniture, per-band prop recipes/density, pin controls;
  - **Story:** audio kind, speaker/register/text or hold duration;
  - **Review:** diagnostics and source diff.
- Use progressive disclosure: only the selected object’s controls appear; advanced/generated detail stays behind disclosure panels.
- Support add/remove/reorder operations while always producing a compiler-valid minimum moment.
- Primary files: new `ComposeInspector`, `ScenePanel`, `CastPanel`, `SetPanel`, `StoryPanel`, `CharacterCatalog`, and `SceneCreationWizard` components.

## Phase 5 — Direct, conflict-safe source persistence

- Extend the CST-preserving helpers in [apps/studio-web/src/app/lib/moments.ts](apps/studio-web/src/app/lib/moments.ts) to insert/update one moment and create a complete episode shell without reformatting unrelated source.
- Add preview/apply endpoints that accept slug, moment draft, and expected source hash. Preview returns source diff plus compiler diagnostics; apply performs atomic write, recompiles, and rolls back or reports failure without losing the in-memory draft.
- “Save” means source persisted and recompiled; “Apply layout” remains an in-session operation. Show dirty/saving/saved/compile-error states explicitly.
- Add integration tests for existing-moment update, append moment, new episode creation, conflict rejection, byte stability outside the changed YAML node, and failed compile recovery.

## Phase 6 — Pixar-level workspace and still verdict

- Replace the fixed `1fr 300px` layout with persisted resizable panes: moment rail, central stage, tabbed inspector, and an independently docked/collapsible verdict surface.
- Move Still out of the inspector flow. Present it in a dedicated compare pane/modal with fit/zoom, refresh/retry, clear render-truth labeling, and non-overlapping error/progress states.
- Add selection hierarchy, breadcrumbs, keyboard navigation, undo/redo at the draft-command level, accessible focus states, skeleton/loading views, and empty/error states designed for the workflow.
- Validate at 1280×720, 1440×900, and narrow layouts with screenshot/browser tests; no overlap, bleed, or layout shift after still generation.
- Primary files: new `ComposeLayout`, `ComposeToolbar`, `ComposeStillCompare`, `ComposeProblems`, plus shared [apps/studio-web/src/app/ui/](apps/studio-web/src/app/ui/) primitives.

## Phase 7 — Extract host-neutral interaction adapters

- Before reinstalling tldraw, extract and test pure adapters:
  - layout/draft selection → interaction handles;
  - drag/resize gesture → declarative draft command;
  - constraints/snap guides → host-neutral overlay data;
  - viewport transform shared by render, schematic, and future tldraw hosts.
- Add parity tests proving identical character drag and prop-pin gestures produce identical source changes from SVG and adapter paths.
- Block Save when a constraint has error severity; surface warnings in the Problems panel.

## Phase 8 — Adopt tldraw as the interaction layer

- Re-add tldraw only after Phases 1–7 pass. Mount a transparent, tightly configured tldraw layer over the Remotion render:
  - custom `character-handle`, `prop-handle`, optional `bubble-handle`, and locked frame/guide shapes;
  - select, hand/pan, zoom, translate, and approved resize controls only;
  - no draw/text/arrow tools unless a later authored IR command explicitly supports them.
- Refresh tldraw shapes from the current draft projection; translate tldraw events immediately into declarative commands and reproject. Never persist `getSnapshot()`, `.tldr`, or localStorage state.
- Keep the production render beneath tldraw and retain Schematic as a diagnostic mode.
- Acceptance: pan/zoom, select actual rendered assets, move/snap characters, pin props, undo/redo, switch moments, save source, reload from disk, and obtain the same scene with no tldraw artifact.

## Phase 9 — Hardening and rollout

- Add a fixture matrix spanning empty/new scenes, multiple characters/poses, furniture, classic and living backgrounds, all aspect ratios, and source conflict/error cases.
- Gates: composition A/A, compiler/schema tests, source-write integration tests, host parity tests, Studio typecheck/lint, `make agent-smoke`, and browser screenshot tests for pane/still stability.
- Update [docs/MOMENT_FORMAT_SPEC.md](docs/MOMENT_FORMAT_SPEC.md), [docs/IR_SPEC.md](docs/IR_SPEC.md), [docs/COMPOSITION_CANVAS.md](docs/COMPOSITION_CANVAS.md), the spike decision record, and operator commands.

## Sequencing rule

Each phase should land as a reviewable commit/PR with its own acceptance evidence. Do not begin tldraw integration until source persistence, complete scene commands, responsive workspace layout, and host-neutral gesture parity are green; otherwise tldraw will only give the existing incomplete authoring model a more sophisticated shell.