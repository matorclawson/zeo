// packages/animated-comic/src/primitives/overlays/Comparison.tsx
//
// Phase B primitive 5/10 — `comparison`.
// Two sides, A vs B, each with a label + value + a bar that grows to its share
// of the larger value. A brass "VS" sits on the dividing line.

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
import type { ComparisonSpec } from "./schema";

const Side: React.FC<{
  data: ComparisonSpec["left"];
  axis?: string;
  fill: string;
  grow: number;
  fontSize: number;
  align: "left" | "right";
}> = ({ data, axis, fill, grow, fontSize, align }) => (
  <div
    style={{
      flex: 1,
      display: "flex",
      flexDirection: "column",
      alignItems: align === "left" ? "flex-start" : "flex-end",
      gap: Math.round(fontSize * 0.22),
    }}
  >
    <span
      style={{
        fontFamily: houseFonts.display,
        fontWeight: 700,
        fontSize: Math.round(fontSize * 0.66),
        color: houseColors.inkMid,
        textTransform: "uppercase",
        letterSpacing: "0.08em",
      }}
    >
      {data.label}
    </span>
    <span
      style={{
        fontFamily: houseFonts.heading,
        fontWeight: 800,
        fontSize: Math.round(fontSize * 1.25),
        lineHeight: 1,
        color: houseColors.ink,
        fontVariantNumeric: "tabular-nums",
      }}
    >
      {data.value.toLocaleString("en-US")}
      {axis && (
        <span
          style={{
            fontSize: Math.round(fontSize * 0.45),
            color: houseColors.inkDim,
            marginLeft: 4,
          }}
        >
          {axis}
        </span>
      )}
    </span>
    <div
      style={{
        width: "100%",
        height: Math.round(fontSize * 0.5),
        background: houseColors.boxFillSunk,
        border: `${boxStyle.border.hair}px solid ${houseColors.boxBorder}`,
        borderRadius: boxStyle.radius.sm,
        overflow: "hidden",
        display: "flex",
        justifyContent: align === "left" ? "flex-start" : "flex-end",
      }}
    >
      <div
        style={{
          width: `${grow * 100}%`,
          height: "100%",
          background: fill,
        }}
      />
    </div>
  </div>
);

export const Comparison: React.FC<OverlayPrimitiveProps<ComparisonSpec>> = ({
  params,
  timing,
  layout,
}) => {
  const phase = overlayPhase(timing);
  const { fontSize, maxWidth, pad } = sizeSpec(layout.size);

  const peak = Math.max(
    Math.abs(params.left.value),
    Math.abs(params.right.value),
    1,
  );
  const g = easings.cubicInOut(phase.reveal);
  const leftGrow = (Math.abs(params.left.value) / peak) * g;
  const rightGrow = (Math.abs(params.right.value) / peak) * g;

  return (
    <OverlayFrame phase={phase} layout={layout}>
      <div
        style={{
          maxWidth,
          display: "flex",
          alignItems: "stretch",
          gap: pad,
          padding: `${pad}px ${pad + 4}px`,
          background: houseColors.boxFill,
          border: `${boxStyle.border.regular}px solid ${houseColors.boxBorder}`,
          borderRadius: boxStyle.radius.md,
          boxShadow: boxStyle.shadow.card,
        }}
      >
        <Side
          data={params.left}
          axis={params.axis}
          fill={houseColors.theoryLine}
          grow={leftGrow}
          fontSize={fontSize}
          align="left"
        />
        <div
          style={{
            display: "flex",
            alignItems: "center",
            fontFamily: houseFonts.heading,
            fontWeight: 800,
            fontSize: Math.round(fontSize * 0.7),
            color: houseColors.accentBrass,
          }}
        >
          VS
        </div>
        <Side
          data={params.right}
          axis={params.axis}
          fill={houseColors.insight}
          grow={rightGrow}
          fontSize={fontSize}
          align="right"
        />
      </div>
    </OverlayFrame>
  );
};
