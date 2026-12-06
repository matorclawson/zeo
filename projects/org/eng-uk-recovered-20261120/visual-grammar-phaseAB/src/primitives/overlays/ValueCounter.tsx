// packages/animated-comic/src/primitives/overlays/ValueCounter.tsx
//
// Phase B primitive 4/10 — `value-counter`.
// A number ticks from `from` to `to` across the hold window. The tick is
// driven by `phase.reveal` — the render window IS the duration; the schema's
// optional `duration` field is advisory only (see doc).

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
import type { ValueCounterSpec } from "./schema";

function format(value: number, fmt: ValueCounterSpec["format"]): string {
  switch (fmt) {
    case "percent":
      return `${Math.round(value)}%`;
    case "dollar":
      return `$${Math.round(value).toLocaleString("en-US")}`;
    case "decimal":
      return value.toFixed(1);
    case "integer":
    default:
      return Math.round(value).toLocaleString("en-US");
  }
}

export const ValueCounter: React.FC<
  OverlayPrimitiveProps<ValueCounterSpec>
> = ({ params, timing, layout }) => {
  const phase = overlayPhase(timing);
  const { fontSize, pad } = sizeSpec(layout.size);

  // cubicInOut so the count reads as "measured" — settles, doesn't snap.
  const t = easings.cubicInOut(phase.reveal);
  const current = params.from + (params.to - params.from) * t;
  const digitFontSize = Math.round(fontSize * 1.7);

  return (
    <OverlayFrame phase={phase} layout={layout}>
      <div
        style={{
          display: "inline-flex",
          flexDirection: "column",
          alignItems: "center",
          gap: Math.round(fontSize * 0.18),
          padding: `${pad}px ${pad + 8}px`,
          background: houseColors.boxFill,
          border: `${boxStyle.border.regular}px solid ${houseColors.boxBorder}`,
          borderRadius: boxStyle.radius.md,
          boxShadow: boxStyle.shadow.card,
        }}
      >
        <span
          style={{
            fontFamily: houseFonts.heading,
            fontWeight: 800,
            fontSize: digitFontSize,
            lineHeight: 1,
            color: houseColors.accentBrass,
            fontVariantNumeric: "tabular-nums",
            // a hair of scale settle as it lands on the final value.
            transform: `scale(${0.97 + t * 0.03})`,
          }}
        >
          {format(current, params.format)}
        </span>
        {params.label && (
          <span
            style={{
              fontFamily: houseFonts.display,
              fontWeight: 700,
              fontSize: Math.round(fontSize * 0.5),
              letterSpacing: "0.14em",
              textTransform: "uppercase",
              color: houseColors.inkMid,
            }}
          >
            {params.label}
          </span>
        )}
      </div>
    </OverlayFrame>
  );
};
