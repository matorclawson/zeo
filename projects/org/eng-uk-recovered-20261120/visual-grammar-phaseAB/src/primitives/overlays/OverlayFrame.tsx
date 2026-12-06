// packages/animated-comic/src/primitives/overlays/OverlayFrame.tsx
//
// Phase B — the shared shell every overlay primitive sits inside.
//
// It does three things, identically, for all ten primitives:
//   1. Places the primitive on the 9-zone grid (overlayLayout).
//   2. Applies the house-style entry: a small rise + settle on `entryConfident`,
//      a soft drop-away on `exitSoft`.
//   3. Applies the composited opacity (already eased by overlayPhase).
//
// A primitive that wants a bespoke entrance (e.g. a stamp) passes
// `entrance="stamp"`; everything internal to the primitive (staggered reveals,
// counters) is still driven by `phase.reveal`, which OverlayFrame just forwards
// untouched by being a plain wrapper.

import React from "react";
import { easings, type OverlayPhase } from "../../houseStyle";
import { OVERLAY_Z_BASE } from "../../houseStyle";
import { positionStyle } from "./overlayLayout";
import type { OverlayLayout } from "./types";

export type OverlayEntrance = "rise" | "stamp" | "none";

interface OverlayFrameProps {
  phase: OverlayPhase;
  layout: OverlayLayout;
  /** Entrance style. Default "rise". */
  entrance?: OverlayEntrance;
  children: React.ReactNode;
}

export const OverlayFrame: React.FC<OverlayFrameProps> = ({
  phase,
  layout,
  entrance = "rise",
  children,
}) => {
  if (!phase.visible) return null;

  const base = positionStyle(layout.position);
  const opacity = phase.opacity * (layout.opacity ?? 1);

  // Entry transform — composed ON TOP of the positioning transform so the
  // grid placement is never lost.
  const e = easings.quinticOut(phase.entry);
  const x = easings.quarticIn(phase.exit);

  let inner: React.CSSProperties;
  if (entrance === "stamp") {
    // backOut-eased scale punch; the stamp lands hard then settles.
    const s = easings.backOut(phase.entry);
    inner = {
      transform: `scale(${0.8 + s * 0.2}) rotate(${(1 - e) * -3}deg) translateY(${x * 26}px)`,
      transformOrigin: "center center",
    };
  } else if (entrance === "rise") {
    inner = {
      transform: `translateY(${(1 - e) * 14 + x * 22}px) scale(${0.96 + e * 0.04})`,
      transformOrigin: "center bottom",
    };
  } else {
    inner = { transform: x > 0 ? `translateY(${x * 22}px)` : undefined };
  }

  return (
    <div
      style={{
        ...base,
        zIndex: OVERLAY_Z_BASE,
        opacity,
        pointerEvents: "none",
      }}
    >
      <div style={inner}>{children}</div>
    </div>
  );
};
