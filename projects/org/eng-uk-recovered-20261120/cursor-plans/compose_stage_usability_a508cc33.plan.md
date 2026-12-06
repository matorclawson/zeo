---
name: Compose stage usability
overview: Fix the blank "Render + handles" stage (raw IR audio 404s trip Remotion's media error boundary, and failures are silent because nothing catches them), and make the stage usable by giving both hosts a shared fit/zoom viewport, collapsible side panels, and scale-corrected labels.
todos:
  - id: silent-audio
    content: "Add withSilentAudio to irAudio.ts: null voice/sfx/ambient audioFile and blank music track/file so deriveMusicPlan emits nothing"
    status: completed
  - id: thumbnail
    content: Switch CompositionRenderStage from <Player> to <Thumbnail> with frameToDisplay, errorFallback, renderLoading, and silent audio
    status: completed
  - id: error-boundary
    content: Add a local error boundary around the stage region so throws outside the Thumbnail tree surface a message
    status: completed
  - id: viewport-hook
    content: "Create useStageViewport(canvas): measured fit box, scale, zoom/fit controls, scroll-to-pan container"
    status: completed
  - id: render-host-viewport
    content: Adopt useStageViewport in CompositionRenderStage and scale handle strokes/labels by 1/scale
    status: completed
  - id: schematic-viewport
    content: Adopt useStageViewport in CompositionSvgStage and scale label font sizes so text stays ~12 CSS px
    status: completed
  - id: collapsible-panes
    content: Add persisted collapse toggles for the moment rail and inspector, plus zoom/fit controls in the stage overlay
    status: completed
  - id: smoke
    content: "Harden compose-fixture-smoke.mjs: fail on page/console errors and assert the stage painted"
    status: completed
  - id: verify
    content: Typecheck, lint, run composition-compose-smoke, and check both hosts at 1280x720 and 1440x900
    status: completed
isProject: false
---

# Compose stage usability

## Diagnosis

Two separate causes, which is why both hosts look broken in different ways.

**1. Render host paints nothing.** [CompositionRenderStage.tsx](apps/studio-web/src/app/components/CompositionRenderStage.tsx) hands the raw IR straight to `<Player>`. The working player does not:

```27:27:apps/studio-web/src/app/components/PlayerPane.tsx
import { withPlayableAudio } from "../lib/irAudio.js";
```

The reason is already written down in [irAudio.ts](apps/studio-web/src/app/lib/irAudio.ts): "handing the raw IR to `<Player>` makes every un-materialized moment 404 its `<audio>` element, and on newer Remotion throws inside the player's media error boundary." Compose never got that treatment, so any episode without voice clips on disk blanks the stage. Music has the same exposure — `MusicDispatcher` synthesises `audio/bgm/<track>.mp3` when a segment has no file. There is no `errorFallback`, no `renderLoading`, and no React error boundary anywhere in `apps/studio-web`, so the failure is completely silent.

**2. Both hosts are too small to read.** A 1080x1920 canvas in a pane that Phase 2 narrowed (220px moment rail plus the inspector) is height-bound, so it renders roughly 430px wide on a 1440px screen. There is no zoom or fit control and no way to collapse either side panel. Schematic label sizes are authored in canvas units (`fontSize={14}`...`{22}` against a 1080-wide viewBox), so at that scale they land at 5-8 CSS px — "squeezed and barely understood".

## Fix

### Stage becomes a real still

Swap `<Player>` for Remotion's `<Thumbnail>` (exported by the installed `@remotion/player` 4.0.462, with `frameToDisplay`, `errorFallback`, `renderLoading`). No playback machinery for a surface that is frozen at the moment midpoint by contract.

- Add `withSilentAudio(episode)` to [irAudio.ts](apps/studio-web/src/app/lib/irAudio.ts): null `audioFile` on voice/sfx/ambient events and blank `track`/`file` on music events so `deriveMusicPlan` skips them (`if (!ev.track) continue;`). Events stay in `audioTimeline`, so bubble, caption, and character timing are unchanged — only the media sources go away.
- Pass `errorFallback` and `renderLoading` so a throw or a stalled `delayRender` (the `MonoFont` / `BrandFont` gates) shows a readable message instead of nothing.
- Wrap the stage region in a small local error boundary component for anything thrown outside the Thumbnail tree.

### One shared viewport for both hosts

New `useStageViewport(canvas)` hook replacing the duplicated ResizeObserver math: returns the container ref, the fitted pixel `box`, the current `scale`, and `zoom` / `fit` controls. Both hosts render into an explicitly sized box inside an `overflow-auto` container, so zooming in pans by scrolling.

```mermaid
flowchart LR
  Canvas["layout.canvas 1080x1920"] --> Viewport["useStageViewport: fit + zoom"]
  Viewport --> RenderHost["Thumbnail + SVG handles"]
  Viewport --> Schematic["Schematic SVG"]
  Viewport -.-> Tldraw["future tldraw host (Phase 7)"]
```

Drag math is unaffected: both hosts map pointer coordinates through `svg.getScreenCTM()`, which stays correct at any zoom.

### Legibility

- Schematic: derive `k = canvas.width / box.w` and multiply label font sizes by `k` so text holds ~12 CSS px at any zoom, in [CompositionSvgStage.tsx](apps/studio-web/src/app/components/CompositionSvgStage.tsx).
- Render handles: scale stroke widths and the character label the same way so handles stay visible when zoomed out.

### Room to work

In [ComposeWorkspace.tsx](apps/studio-web/src/app/routes/ComposeWorkspace.tsx):

- Collapse toggles for the moment rail (`w-[220px] shrink-0`) and the inspector, persisted in `localStorage`; collapsed inspector gives the stage the full pane instead of the current `defaultRatio={0.72}` split.
- Zoom / fit controls in the stage's existing top-left overlay row, next to the handles toggle.

## Verification

- Extend [compose-fixture-smoke.mjs](apps/studio-web/scripts/compose-fixture-smoke.mjs) to fail on `pageerror` / console errors and to assert the stage actually painted (non-zero box, no error fallback visible). Today a silently blank stage passes this smoke.
- `npm run -w @sa/studio-web typecheck`, eslint on touched files, `make composition-compose-smoke`.
- Manual check of both hosts at 1280x720 and 1440x900, collapsed and expanded.

## Note on sequencing

The shared viewport is the "viewport transform shared by render, schematic, and future tldraw hosts" item from Phase 7, landing early because the stage is unusable without it. The Phase 6 items not pulled in here — persisted resizable pane set, dedicated Still compare surface, `ComposeToolbar` — stay in Phase 6.