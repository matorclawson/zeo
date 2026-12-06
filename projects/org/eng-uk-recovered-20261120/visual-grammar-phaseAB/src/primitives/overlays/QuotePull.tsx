// packages/animated-comic/src/primitives/overlays/QuotePull.tsx
//
// Phase B primitive 6/10 — `quote-pull`.
// A punchy line set large, with an oversized brass quote mark and an optional
// attribution. For the one sentence in a moment that should land hard.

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
import type { QuotePullSpec } from "./schema";

export const QuotePull: React.FC<OverlayPrimitiveProps<QuotePullSpec>> = ({
  params,
  timing,
  layout,
}) => {
  const phase = overlayPhase(timing);
  const { fontSize, leading, tracking, maxWidth, pad } = sizeSpec(layout.size);

  // Attribution arrives a beat after the quote text settles.
  const attribReveal = easings.cubicOut(Math.min(1, phase.reveal / 0.35));

  return (
    <OverlayFrame phase={phase} layout={layout}>
      <figure
        style={{
          margin: 0,
          maxWidth,
          padding: `${pad}px ${pad + 6}px`,
          background: houseColors.surfaceWarm,
          borderLeft: `${boxStyle.border.heavy + 2}px solid ${houseColors.insight}`,
          borderRadius: boxStyle.radius.sm,
          boxShadow: boxStyle.shadow.soft,
          position: "relative",
        }}
      >
        <span
          aria-hidden
          style={{
            position: "absolute",
            top: -Math.round(fontSize * 0.5),
            left: Math.round(pad * 0.4),
            fontFamily: houseFonts.heading,
            fontWeight: 800,
            fontSize: Math.round(fontSize * 2.4),
            lineHeight: 1,
            color: houseColors.quoteMark,
            opacity: 0.55,
          }}
        >
          &ldquo;
        </span>
        <blockquote
          style={{
            margin: 0,
            fontFamily: houseFonts.heading,
            fontWeight: 800,
            fontSize,
            lineHeight: leading,
            letterSpacing: tracking,
            color: houseColors.ink,
          }}
        >
          {params.text}
        </blockquote>
        {params.attribution && (
          <figcaption
            style={{
              marginTop: Math.round(fontSize * 0.4),
              fontFamily: houseFonts.display,
              fontWeight: 700,
              fontStyle: "italic",
              fontSize: Math.round(fontSize * 0.5),
              color: houseColors.inkMid,
              opacity: attribReveal,
              transform: `translateX(${(1 - attribReveal) * -10}px)`,
            }}
          >
            &mdash; {params.attribution}
          </figcaption>
        )}
      </figure>
    </OverlayFrame>
  );
};
