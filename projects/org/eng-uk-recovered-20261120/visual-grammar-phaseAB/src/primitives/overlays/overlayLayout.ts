// packages/animated-comic/src/primitives/overlays/overlayLayout.ts
//
// Phase B — resolves the 9-zone OverlayPosition + OverlaySize vocabulary into
// concrete CSS. One place, so every primitive lands on the same grid and an
// arrow-callout's endpoints agree with where the boxes actually draw.

import type React from "react";
import { typeScale, type TypeStep } from "../../houseStyle";
import type { OverlayPosition, OverlaySize } from "./types";

// ── Size → box width + base type step ─────────────────────────────────────────
//
// Widths are px at the 1080-wide canvas. The base type step is the size a
// primitive's PRIMARY text uses; primitives step up/down from it for headings
// vs. captions.

const SIZE_SPEC: Record<
  OverlaySize,
  { maxWidth: number; step: TypeStep; pad: number }
> = {
  xs: { maxWidth: 240, step: "xs", pad: 12 },
  sm: { maxWidth: 360, step: "sm", pad: 16 },
  md: { maxWidth: 520, step: "md", pad: 20 },
  lg: { maxWidth: 720, step: "lg", pad: 26 },
  xl: { maxWidth: 940, step: "xl", pad: 32 },
};

export function sizeSpec(size: OverlaySize): {
  maxWidth: number;
  step: TypeStep;
  pad: number;
  fontSize: number;
  leading: number;
  tracking: string;
} {
  const s = SIZE_SPEC[size];
  const t = typeScale[s.step];
  return {
    maxWidth: s.maxWidth,
    step: s.step,
    pad: s.pad,
    fontSize: t.size,
    leading: t.leading,
    tracking: t.tracking,
  };
}

// ── Position → CSS box placement ──────────────────────────────────────────────
//
// Returns absolute-position CSS plus the flex alignment the OverlayFrame uses
// to seat its child. Inset margins keep overlays clear of the panel chrome.

const EDGE = "5%";
const VEDGE = "7%";

export function positionStyle(position: OverlayPosition): React.CSSProperties {
  const horiz: React.CSSProperties =
    position.endsWith("left")
      ? { left: EDGE, justifyContent: "flex-start", textAlign: "left" }
      : position.endsWith("right")
        ? { right: EDGE, justifyContent: "flex-end", textAlign: "right" }
        : {
            left: "50%",
            transform: "translateX(-50%)",
            justifyContent: "center",
            textAlign: "center",
          };

  const vert: React.CSSProperties = position.startsWith("top")
    ? { top: VEDGE }
    : position.startsWith("bottom")
      ? { bottom: VEDGE }
      : { top: "50%" };

  // mid-row needs a second translate; compose it with any horizontal one.
  const isMid = position.startsWith("mid");
  const composedTransform = isMid
    ? position.includes("center")
      ? "translate(-50%, -50%)"
      : "translateY(-50%)"
    : horiz.transform;

  return {
    position: "absolute",
    ...horiz,
    ...vert,
    transform: composedTransform,
    display: "flex",
  };
}

// ── Position → center anchor point (for arrow-callout) ────────────────────────
//
// Percent-of-canvas coordinates for the centre of each zone. arrow-callout
// draws between two of these without needing pixel dimensions.

const COL_PCT: Record<"left" | "center" | "right", number> = {
  left: 22,
  center: 50,
  right: 78,
};
const ROW_PCT: Record<"top" | "mid" | "bottom", number> = {
  top: 20,
  mid: 50,
  bottom: 80,
};

export function anchorPct(position: OverlayPosition): { x: number; y: number } {
  const [row, col] = position.split("-") as [
    "top" | "mid" | "bottom",
    "left" | "center" | "right",
  ];
  return { x: COL_PCT[col], y: ROW_PCT[row] };
}
