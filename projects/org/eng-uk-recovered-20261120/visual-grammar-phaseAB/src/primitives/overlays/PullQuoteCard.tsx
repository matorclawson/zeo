// packages/animated-comic/src/primitives/overlays/PullQuoteCard.tsx
//
// Phase B primitive 9/10 — `pull-quote-card`.
// The closing "This Week's Pattern" card — the payoff beat, designed to be
// screenshot-shareable on its own. Lands with a stamp entrance.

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
import type { PullQuoteCardSpec } from "./schema";

export const PullQuoteCard: React.FC<
  OverlayPrimitiveProps<PullQuoteCardSpec>
> = ({ params, timing, layout }) => {
  const phase = overlayPhase(timing);
  const { fontSize, leading, tracking, maxWidth, pad } = sizeSpec(layout.size);

  const footReveal = easings.cubicOut(Math.min(1, phase.reveal / 0.3));
  const hasFooter = Boolean(params.episode || params.date);

  return (
    <OverlayFrame phase={phase} layout={layout} entrance="stamp">
      <div
        style={{
          maxWidth,
          background: houseColors.boxFill,
          border: `${boxStyle.border.heavy}px solid ${houseColors.boxBorder}`,
          borderRadius: boxStyle.radius.lg,
          boxShadow: boxStyle.shadow.stamp,
          overflow: "hidden",
        }}
      >
        {/* Kicker strip */}
        <div
          style={{
            background: houseColors.insight,
            padding: `${Math.round(pad * 0.5)}px ${pad}px`,
            borderBottom: `${boxStyle.border.regular}px solid ${houseColors.boxBorder}`,
          }}
        >
          <span
            style={{
              fontFamily: houseFonts.heading,
              fontWeight: 800,
              fontSize: Math.round(fontSize * 0.5),
              letterSpacing: "0.22em",
              textTransform: "uppercase",
              color: houseColors.cream,
            }}
          >
            This Week&rsquo;s Pattern
          </span>
        </div>
        {/* The pattern line */}
        <div style={{ padding: `${pad + 6}px ${pad + 4}px` }}>
          <p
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
            {params.pattern}
          </p>
        </div>
        {/* Footer — episode + date */}
        {hasFooter && (
          <div
            style={{
              display: "flex",
              justifyContent: "space-between",
              padding: `${Math.round(pad * 0.55)}px ${pad}px`,
              borderTop: `${boxStyle.border.hair}px solid ${houseColors.boxBorder}`,
              opacity: footReveal,
              fontFamily: houseFonts.display,
              fontWeight: 700,
              fontSize: Math.round(fontSize * 0.42),
              letterSpacing: "0.1em",
              textTransform: "uppercase",
              color: houseColors.inkMid,
            }}
          >
            <span>{params.episode ?? ""}</span>
            <span>{params.date ?? ""}</span>
          </div>
        )}
      </div>
    </OverlayFrame>
  );
};
