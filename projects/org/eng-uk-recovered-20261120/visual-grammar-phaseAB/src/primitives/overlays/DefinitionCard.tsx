// packages/animated-comic/src/primitives/overlays/DefinitionCard.tsx
//
// Phase B primitive 3/10 — `definition-card`.
// A term and its short definition on a card. The term sits on an insight-tinted
// header strip; the definition reveals underneath on a brief wipe.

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
import type { DefinitionCardSpec } from "./schema";

export const DefinitionCard: React.FC<
  OverlayPrimitiveProps<DefinitionCardSpec>
> = ({ params, timing, layout }) => {
  const phase = overlayPhase(timing);
  const { fontSize, leading, maxWidth, pad } = sizeSpec(layout.size);

  // Definition wipes in over the first ~40% of the hold window.
  const defReveal = easings.cubicOut(Math.min(1, phase.reveal / 0.4));

  return (
    <OverlayFrame phase={phase} layout={layout}>
      <div
        style={{
          maxWidth,
          background: houseColors.boxFill,
          border: `${boxStyle.border.regular}px solid ${houseColors.boxBorder}`,
          borderRadius: boxStyle.radius.md,
          boxShadow: boxStyle.shadow.card,
          overflow: "hidden",
        }}
      >
        {/* Header strip — the term */}
        <div
          style={{
            background: houseColors.insight,
            padding: `${Math.round(pad * 0.55)}px ${pad}px`,
            borderBottom: `${boxStyle.border.regular}px solid ${houseColors.boxBorder}`,
          }}
        >
          <span
            style={{
              fontFamily: houseFonts.heading,
              fontWeight: 800,
              fontSize,
              color: houseColors.cream,
              textTransform: "uppercase",
              letterSpacing: "0.03em",
            }}
          >
            {params.term}
          </span>
        </div>
        {/* Definition body */}
        <div style={{ padding: `${pad}px`, overflow: "hidden" }}>
          <p
            style={{
              margin: 0,
              fontFamily: houseFonts.display,
              fontWeight: 600,
              fontSize: Math.round(fontSize * 0.74),
              lineHeight: leading,
              color: houseColors.ink,
              opacity: defReveal,
              transform: `translateY(${(1 - defReveal) * 8}px)`,
            }}
          >
            {params.definition}
          </p>
        </div>
      </div>
    </OverlayFrame>
  );
};
