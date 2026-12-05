// packages/animated-comic/src/primitives/overlays/BulletReveal.tsx
//
// Phase B primitive 1/10 — `bullet-reveal`.
// A list whose items cascade in on a stagger. The default ambient overlay for
// "Rod is enumerating things".

import React from "react";
import {
  houseColors,
  houseFonts,
  boxStyle,
  easings,
  overlayPhase,
  staggerItem,
} from "../../houseStyle";
import { OverlayFrame } from "./OverlayFrame";
import { sizeSpec } from "./overlayLayout";
import type { OverlayPrimitiveProps } from "./types";
import type { BulletRevealSpec } from "./schema";

const PACE_MUL: Record<BulletRevealSpec["pace"], number> = {
  slow: 1.5,
  medium: 1.0,
  fast: 0.55,
};

function marker(style: BulletRevealSpec["style"], index: number): string {
  switch (style) {
    case "numbered":
      return `${index + 1}.`;
    case "dashed":
      return "—";
    case "iconed":
      return "◆"; //  atomic motif
    case "dotted":
    default:
      return "●";
  }
}

export const BulletReveal: React.FC<
  OverlayPrimitiveProps<BulletRevealSpec>
> = ({ params, timing, layout }) => {
  const phase = overlayPhase(timing);
  const { fontSize, leading, tracking, maxWidth, pad } = sizeSpec(layout.size);

  return (
    <OverlayFrame phase={phase} layout={layout}>
      <ul
        style={{
          listStyle: "none",
          margin: 0,
          maxWidth,
          padding: `${pad}px ${pad + 4}px`,
          background: houseColors.boxFill,
          border: `${boxStyle.border.regular}px solid ${houseColors.boxBorder}`,
          borderRadius: boxStyle.radius.md,
          boxShadow: boxStyle.shadow.soft,
          display: "flex",
          flexDirection: "column",
          gap: Math.round(fontSize * 0.42),
        }}
      >
        {params.items.map((item, i) => {
          const p = staggerItem(
            phase.reveal,
            i,
            params.items.length,
            PACE_MUL[params.pace],
          );
          const e = easings.cubicOut(p);
          return (
            <li
              key={i}
              style={{
                display: "flex",
                alignItems: "baseline",
                gap: Math.round(fontSize * 0.5),
                opacity: e,
                transform: `translateX(${(1 - e) * -16}px)`,
                fontFamily: houseFonts.display,
                fontSize,
                lineHeight: leading,
                letterSpacing: tracking,
                color: houseColors.ink,
              }}
            >
              <span
                style={{
                  color: houseColors.marker,
                  fontWeight: 800,
                  fontSize:
                    params.style === "numbered"
                      ? fontSize
                      : Math.round(fontSize * 0.7),
                  flexShrink: 0,
                  minWidth: Math.round(fontSize * 1.1),
                }}
              >
                {marker(params.style, i)}
              </span>
              <span style={{ fontWeight: 600 }}>{item}</span>
            </li>
          );
        })}
      </ul>
    </OverlayFrame>
  );
};
