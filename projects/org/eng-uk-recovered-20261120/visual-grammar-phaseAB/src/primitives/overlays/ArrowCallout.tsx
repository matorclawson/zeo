// packages/animated-comic/src/primitives/overlays/ArrowCallout.tsx
//
// Phase B primitive 8/10 — `arrow-callout`.
// A label with an arrow that draws itself from one anchor toward another —
// pointing from a piece of text to a character or another overlay.
//
// Unlike the other nine primitives this one is FULL-BLEED: it spans the canvas
// so its endpoints can sit anywhere, so it does not use OverlayFrame for
// placement. It still honours `phase` for entry/exit/reveal.

import React from "react";
import {
  houseColors,
  houseFonts,
  boxStyle,
  easings,
  overlayPhase,
  OVERLAY_Z_BASE,
} from "../../houseStyle";
import { anchorPct, sizeSpec } from "./overlayLayout";
import type { OverlayPrimitiveProps, OverlayPosition } from "./types";
import type { ArrowCalloutSpec } from "./schema";

// A character anchor resolves to a fixed zone in Phase B. The compiler will
// resolve the live character rect in a later phase; this is the stable
// fallback so the grammar accepts a character id today.
const CHARACTER_ZONE: Record<string, OverlayPosition> = {
  rod: "mid-right",
  mator: "mid-left",
  quackster: "bottom-center",
};

function resolveAnchor(a: ArrowCalloutSpec["from"]): { x: number; y: number } {
  const zone = (CHARACTER_ZONE[a] ?? a) as OverlayPosition;
  return anchorPct(zone);
}

export const ArrowCallout: React.FC<
  OverlayPrimitiveProps<ArrowCalloutSpec>
> = ({ params, timing, layout }) => {
  const phase = overlayPhase(timing);
  if (!phase.visible) return null;

  const { fontSize } = sizeSpec(layout.size);
  const opacity = phase.opacity * (layout.opacity ?? 1);

  const from = resolveAnchor(params.from);
  const to = resolveAnchor(params.to);

  // The line draws from `from` toward `to` over the reveal window.
  const draw = easings.cubicOut(phase.reveal);
  const tipX = from.x + (to.x - from.x) * draw;
  const tipY = from.y + (to.y - from.y) * draw;

  // Arrowhead — a small triangle, oriented along the line, in viewBox units.
  const ang = Math.atan2(to.y - from.y, to.x - from.x);
  const head = 2.4;
  const ax = tipX - head * Math.cos(ang);
  const ay = tipY - head * Math.sin(ang);
  const perpX = Math.cos(ang + Math.PI / 2);
  const perpY = Math.sin(ang + Math.PI / 2);
  const headPts = [
    `${tipX},${tipY}`,
    `${ax + head * 0.6 * perpX},${ay + head * 0.6 * perpY}`,
    `${ax - head * 0.6 * perpX},${ay - head * 0.6 * perpY}`,
  ].join(" ");

  return (
    <div
      style={{
        position: "absolute",
        inset: 0,
        zIndex: OVERLAY_Z_BASE,
        opacity,
        pointerEvents: "none",
      }}
    >
      <svg
        width="100%"
        height="100%"
        viewBox="0 0 100 100"
        preserveAspectRatio="none"
        style={{ position: "absolute", inset: 0 }}
      >
        <line
          x1={from.x}
          y1={from.y}
          x2={tipX}
          y2={tipY}
          stroke={houseColors.marker}
          strokeWidth={0.55}
          strokeLinecap="round"
          vectorEffect="non-scaling-stroke"
        />
        {draw > 0.9 && (
          <polygon points={headPts} fill={houseColors.marker} />
        )}
      </svg>
      {/* Label box, anchored at `from`. Rendered outside the non-uniform SVG
          so its text never skews. */}
      <div
        style={{
          position: "absolute",
          left: `${from.x}%`,
          top: `${from.y}%`,
          transform: "translate(-50%, -130%)",
          background: houseColors.boxFill,
          border: `${boxStyle.border.regular}px solid ${houseColors.boxBorder}`,
          borderRadius: boxStyle.radius.sm,
          boxShadow: boxStyle.shadow.soft,
          padding: `${Math.round(fontSize * 0.32)}px ${Math.round(fontSize * 0.6)}px`,
          fontFamily: houseFonts.heading,
          fontWeight: 800,
          fontSize: Math.round(fontSize * 0.72),
          color: houseColors.ink,
          whiteSpace: "nowrap",
        }}
      >
        {params.label}
      </div>
    </div>
  );
};
