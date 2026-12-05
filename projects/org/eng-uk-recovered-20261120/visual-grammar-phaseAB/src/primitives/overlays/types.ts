// packages/animated-comic/src/primitives/overlays/types.ts
//
// Phase B — shared vocabulary for the overlay primitive set.
//
// Every primitive is a PURE, FRAME-DRIVEN React component with one contract:
//
//     <Primitive params={…} timing={…} layout={…} />
//
//   params  — the primitive's own typed payload (see schema.ts)
//   timing  — OverlayTiming: { frame, fps, startFrame, durationInFrames }
//   layout  — where on the 1080-wide canvas it sits, and how big
//
// No primitive reads a Remotion hook. The SHOWCASE feeds `timing` from
// useCurrentFrame(); the future OverlaysDispatcher feeds it from the IR event
// window. One component, two drivers — see renderOverlay.tsx.

import type { OverlayTiming } from "../../houseStyle";

// ── Placement vocabulary ──────────────────────────────────────────────────────
//
// A 9-zone grid. This is the overlay analogue of the 14-zone CHARACTER grid in
// schemas/index.ts — kept deliberately coarser because overlays are boxes, not
// figures, and a 3×3 reads cleanly against the cast.

export type OverlayPosition =
  | "top-left"
  | "top-center"
  | "top-right"
  | "mid-left"
  | "mid-center"
  | "mid-right"
  | "bottom-left"
  | "bottom-center"
  | "bottom-right";

/** Overlay size — selects max-width AND the base type step (see overlayLayout). */
export type OverlaySize = "xs" | "sm" | "md" | "lg" | "xl";

/**
 * cameraBehavior — SOW §5.4. `fixed` overlays stay crisp and on-screen during
 * a Ken Burns / pan move; `tracking` overlays ride the camera with the stage.
 * Phase B renders everything `fixed`; the field is carried so the grammar and
 * the future CameraDispatcher seam are correct ahead of time.
 */
export type CameraBehavior = "fixed" | "tracking";

export interface OverlayLayout {
  position: OverlayPosition;
  size: OverlaySize;
  /** 0–1 multiplier on the primitive's own opacity. Default 1. */
  opacity?: number;
  /** Default "fixed". */
  cameraBehavior?: CameraBehavior;
}

// ── Primitive prop contract ───────────────────────────────────────────────────

export interface OverlayPrimitiveProps<TParams> {
  params: TParams;
  timing: OverlayTiming;
  layout: OverlayLayout;
}

export type { OverlayTiming };
