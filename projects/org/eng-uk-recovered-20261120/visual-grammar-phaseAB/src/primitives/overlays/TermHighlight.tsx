// packages/animated-comic/src/primitives/overlays/TermHighlight.tsx
//
// Phase B primitive 2/10 — `term-highlight`.
// A word manifests as a labelled callout: the term in an insight-coloured pill,
// an optional gloss below it.
//
// ── Phase D seam ──────────────────────────────────────────────────────────────
// SOW §3.2 / §6 — the speech-synchronised form of term-highlighting (a bound
// term in spoken dialogue flaring to Atomic Orange on the exact TTS word
// timestamp) is Phase D. It arrives as an EXTERNAL `flare` signal, not a schema
// change: the future OverlaysDispatcher will pass an optional `flare: number`
// (0–1, peaking on word onset) which this component multiplies into the pill
// glow. The prop is declared below and defaults to undefined so Phase B renders
// the static callout and Phase D is a drop-in. DO NOT add TTS parsing here.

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
import type { TermHighlightSpec } from "./schema";

interface TermHighlightProps extends OverlayPrimitiveProps<TermHighlightSpec> {
  /** Phase D seam — 0–1 flare driven by TTS word timing. Undefined in Phase B. */
  flare?: number;
}

export const TermHighlight: React.FC<TermHighlightProps> = ({
  params,
  timing,
  layout,
  flare,
}) => {
  const phase = overlayPhase(timing);
  const { fontSize, tracking, pad } = sizeSpec(layout.size);

  // Resting state: a steady, slightly-warm highlight. The Phase D `flare`
  // signal lifts the pill toward full insight + a brass glow on word onset.
  const lift = flare ?? 0;
  const glow =
    lift > 0
      ? `0 0 ${Math.round(fontSize * 0.5 * lift)}px ${houseColors.accentBrass}`
      : "none";
  const pillBg = houseColors.insight;

  return (
    <OverlayFrame phase={phase} layout={layout}>
      <div
        style={{
          display: "inline-flex",
          flexDirection: "column",
          alignItems: "flex-start",
          gap: Math.round(fontSize * 0.3),
        }}
      >
        <span
          style={{
            display: "inline-block",
            padding: `${Math.round(pad * 0.45)}px ${pad}px`,
            background: pillBg,
            color: houseColors.cream,
            fontFamily: houseFonts.heading,
            fontWeight: 800,
            fontSize,
            letterSpacing: tracking,
            border: `${boxStyle.border.regular}px solid ${houseColors.boxBorder}`,
            borderRadius: boxStyle.radius.pill,
            boxShadow:
              glow === "none"
                ? boxStyle.shadow.soft
                : `${boxStyle.shadow.soft}, ${glow}`,
            transform: `scale(${1 + easings.cubicOut(lift) * 0.06})`,
          }}
        >
          {params.term}
        </span>
        {params.gloss && (
          <span
            style={{
              maxWidth: Math.round(fontSize * 12),
              padding: `${Math.round(pad * 0.4)}px ${Math.round(pad * 0.7)}px`,
              background: houseColors.boxFill,
              color: houseColors.inkMid,
              fontFamily: houseFonts.display,
              fontWeight: 600,
              fontStyle: "italic",
              fontSize: Math.round(fontSize * 0.62),
              lineHeight: 1.3,
              border: `${boxStyle.border.hair}px solid ${houseColors.boxBorder}`,
              borderRadius: boxStyle.radius.sm,
            }}
          >
            {params.gloss}
          </span>
        )}
      </div>
    </OverlayFrame>
  );
};
