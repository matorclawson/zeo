// packages/animated-comic/src/overlayShowcaseRoot.tsx
//
// Phase B — runnable SHOWCASE for the overlay primitive set.
//
//   remotion studio src/overlayShowcaseRoot.tsx
//
// Co-exists with root.tsx (legacy slides) and episodeRoot.tsx (IR renderer) —
// it replaces neither. It registers ONE composition, `OverlayShowcase`, a
// 2×5 grid in which every primitive loops through entry → hold → exit on its
// own staggered cycle. This is the Phase B acceptance surface: it renders the
// primitives through the SAME renderOverlay() dispatch the future
// OverlaysDispatcher uses, so what you preview is what an episode will draw.

import React from "react";
import {
  AbsoluteFill,
  Composition,
  registerRoot,
  useCurrentFrame,
  useVideoConfig,
} from "remotion";

import { houseColors, houseFonts, type OverlayTiming } from "./houseStyle";
import { renderOverlay, type OverlaySpec } from "./primitives/overlays";

// ── Sample specs — one per primitive ──────────────────────────────────────────
//
// Every spec is positioned `mid-center` so it seats inside its own grid cell;
// the showcase cell is the positioned ancestor each OverlayFrame resolves to.

const SAMPLES: { label: string; spec: OverlaySpec }[] = [
  {
    label: "bullet-reveal",
    spec: {
      kind: "bullet-reveal",
      id: "s-bullets",
      position: "mid-center",
      size: "sm",
      cameraBehavior: "fixed",
      items: ["Working memory", "Episodic memory", "Semantic memory"],
      pace: "medium",
      style: "numbered",
    },
  },
  {
    label: "term-highlight",
    spec: {
      kind: "term-highlight",
      id: "s-term",
      position: "mid-center",
      size: "md",
      cameraBehavior: "fixed",
      term: "softmax",
      gloss: "normalises scores into a probability distribution",
    },
  },
  {
    label: "definition-card",
    spec: {
      kind: "definition-card",
      id: "s-def",
      position: "mid-center",
      size: "sm",
      cameraBehavior: "fixed",
      term: "Attention",
      definition: "A weighted lookup: each query scores every key, then pulls the values.",
    },
  },
  {
    label: "value-counter",
    spec: {
      kind: "value-counter",
      id: "s-counter",
      position: "mid-center",
      size: "sm",
      cameraBehavior: "fixed",
      from: 0,
      to: 94,
      format: "percent",
      label: "accuracy",
    },
  },
  {
    label: "comparison",
    spec: {
      kind: "comparison",
      id: "s-cmp",
      position: "mid-center",
      size: "sm",
      cameraBehavior: "fixed",
      left: { label: "Baseline", value: 41 },
      right: { label: "Ours", value: 88 },
      axis: "F1",
    },
  },
  {
    label: "quote-pull",
    spec: {
      kind: "quote-pull",
      id: "s-quote",
      position: "mid-center",
      size: "sm",
      cameraBehavior: "fixed",
      text: "Memory is what turns a chatbot into an agent.",
      attribution: "Prof Rod",
    },
  },
  {
    label: "code-snippet",
    spec: {
      kind: "code-snippet",
      id: "s-code",
      position: "mid-center",
      size: "sm",
      cameraBehavior: "fixed",
      language: "python",
      code: "def attention(q, k, v):\n    scores = q @ k.T  # similarity\n    w = softmax(scores)\n    return w @ v",
      highlightLines: [3],
      revealMode: "line-by-line",
    },
  },
  {
    label: "arrow-callout",
    spec: {
      kind: "arrow-callout",
      id: "s-arrow",
      position: "mid-center",
      size: "sm",
      cameraBehavior: "fixed",
      label: "this term",
      from: "top-left",
      to: "bottom-right",
    },
  },
  {
    label: "pull-quote-card",
    spec: {
      kind: "pull-quote-card",
      id: "s-pull",
      position: "mid-center",
      size: "sm",
      cameraBehavior: "fixed",
      pattern: "Add the second memory layer before you scale the first.",
      episode: "Ep. 001",
      date: "2026-05",
    },
  },
  {
    label: "location-card",
    spec: {
      kind: "location-card",
      id: "s-loc",
      position: "mid-center",
      size: "sm",
      cameraBehavior: "fixed",
      location: "Prof Rod's Lab",
      subtitle: "three layers deep",
    },
  },
];

// ── Showcase composition ──────────────────────────────────────────────────────

const LOOP = 150; //  5s cycle per cell
const COLS = 2;
const ROWS = 5;

const Cell: React.FC<{ label: string; spec: OverlaySpec; index: number }> = ({
  label,
  spec,
  index,
}) => {
  const frame = useCurrentFrame();
  const { fps } = useVideoConfig();

  // Staggered loop so the grid never pulses in unison.
  const local = (frame + index * 9) % LOOP;
  const timing: OverlayTiming = {
    frame: local,
    fps,
    startFrame: 10,
    durationInFrames: LOOP - 20,
  };

  return (
    <div
      style={{
        position: "relative",
        overflow: "hidden",
        background: houseColors.surfacePage,
        border: `2px solid ${houseColors.boxBorder}`,
        display: "flex",
        alignItems: "center",
        justifyContent: "center",
      }}
    >
      {/* primitive */}
      {renderOverlay(spec, timing)}
      {/* cell label */}
      <span
        style={{
          position: "absolute",
          top: 10,
          left: 12,
          fontFamily: houseFonts.mono,
          fontSize: 18,
          fontWeight: 700,
          letterSpacing: "0.06em",
          color: houseColors.inkDim,
          background: houseColors.surfaceWarm,
          padding: "2px 8px",
          border: `1.5px solid ${houseColors.boxBorder}`,
          borderRadius: 4,
        }}
      >
        {label}
      </span>
    </div>
  );
};

const OverlayShowcase: React.FC = () => (
  <AbsoluteFill style={{ background: houseColors.surfaceWarm }}>
    <div
      style={{
        position: "absolute",
        inset: 0,
        display: "grid",
        gridTemplateColumns: `repeat(${COLS}, 1fr)`,
        gridTemplateRows: `repeat(${ROWS}, 1fr)`,
        gap: 6,
        padding: 6,
      }}
    >
      {SAMPLES.map((s, i) => (
        <Cell key={s.spec.id} label={s.label} spec={s.spec} index={i} />
      ))}
    </div>
  </AbsoluteFill>
);

const OverlayShowcaseRoot: React.FC = () => (
  <>
    <style>{`* { box-sizing: border-box; -webkit-font-smoothing: antialiased; }`}</style>
    <Composition
      id="OverlayShowcase"
      component={OverlayShowcase}
      width={1080}
      height={1920}
      fps={30}
      durationInFrames={LOOP * 2}
    />
  </>
);

registerRoot(OverlayShowcaseRoot);

export { OverlayShowcaseRoot, OverlayShowcase };
