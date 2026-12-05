// packages/animated-comic/src/primitives/overlays/LocationCard.tsx
//
// Phase B primitive 10/10 — `location-card`.
// The richer animated replacement for the moment-format `locationCaption`
// field. A navy plate with the location, an optional subtitle, and a small
// brass tick that draws in. See patches/CaptionsDispatcher.tokens.md for how
// the CaptionsDispatcher `location` branch migrates onto this primitive.

import React from "react";
import {
  houseColors,
  houseFonts,
  boxStyle,
  easings,
  overlayPhase,
} from "../../houseStyle";
import { OverlayFrame } from "./OverlayFrame";
import { sizeSpec } from "./overlayLayout";
import type { OverlayPrimitiveProps } from "./types";
import type { LocationCardSpec } from "./schema";

// Navy plate — matches the existing locationCaption treatment in
// CaptionsDispatcher (colors.navy / white), so swapping it in is seamless.
const PLATE_BG = "hsl(220, 35%, 25%)"; //  = colors.navy

export const LocationCard: React.FC<
  OverlayPrimitiveProps<LocationCardSpec>
> = ({ params, timing, layout }) => {
  const phase = overlayPhase(timing);
  const { fontSize, pad } = sizeSpec(layout.size);

  // The brass tick wipes across the bottom edge as the card settles.
  const tick = easings.cubicOut(phase.entry);
  const subReveal = easings.cubicOut(Math.min(1, phase.reveal / 0.3));

  return (
    <OverlayFrame phase={phase} layout={layout} entrance="rise">
      <div
        style={{
          display: "inline-flex",
          flexDirection: "column",
          // a small hand-placed tilt, matching the sticker grammar.
          transform: "rotate(-1.5deg)",
        }}
      >
        <div
          style={{
            background: PLATE_BG,
            border: `${boxStyle.border.regular}px solid ${houseColors.boxBorder}`,
            borderRadius: boxStyle.radius.sm,
            boxShadow: boxStyle.shadow.card,
            padding: `${Math.round(pad * 0.55)}px ${pad}px`,
            overflow: "hidden",
          }}
        >
          <span
            style={{
              fontFamily: houseFonts.heading,
              fontWeight: 800,
              fontSize,
              letterSpacing: "0.12em",
              textTransform: "uppercase",
              color: houseColors.cream,
            }}
          >
            {params.location}
          </span>
          {params.subtitle && (
            <div
              style={{
                marginTop: Math.round(fontSize * 0.16),
                fontFamily: houseFonts.display,
                fontWeight: 600,
                fontStyle: "italic",
                fontSize: Math.round(fontSize * 0.52),
                color: houseColors.inkDim,
                opacity: subReveal,
              }}
            >
              {params.subtitle}
            </div>
          )}
          {/* brass underscore tick */}
          <div
            style={{
              marginTop: Math.round(fontSize * 0.28),
              width: `${tick * 100}%`,
              height: Math.max(3, Math.round(fontSize * 0.12)),
              background: houseColors.accentBrass,
              borderRadius: 2,
            }}
          />
        </div>
      </div>
    </OverlayFrame>
  );
};
