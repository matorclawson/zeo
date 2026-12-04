// packages/animated-comic/src/houseStyle/motion.ts
//
// Phase A — house-style MOTION layer.
//
// Every overlay primitive references a NAMED easing + a NAMED timing here.
// No primitive hardcodes a raw millisecond number or an inline cubic-bezier.
// This is the single knob the show turns to retune "how things feel".
//
// Motion is FRAME-DRIVEN, never wall-clock. Remotion renders deterministically:
// the same frame must always produce the same pixels. framer-motion's
// time-based `motion` components are therefore NOT used in render primitives
// (they are fine in the web-only @sa/brand character components). Everything
// below is pure math over an integer frame index.

// ── Named easings ─────────────────────────────────────────────────────────────
//
// SOW §8.1 reserves `entry-confident` (quintic-out) and `exit-soft`
// (quartic-in). The rest round out the vocabulary so primitives never need a
// bespoke curve.

export const easings = {
  /** entry-confident — fast arrival, gentle settle. The default entrance. */
  quinticOut: (t: number): number => 1 - Math.pow(1 - t, 5),
  /** exit-soft — slow leave, accelerating away. The default exit. */
  quarticIn: (t: number): number => t * t * t * t,
  /** general-purpose deceleration for internal reveals. */
  cubicOut: (t: number): number => 1 - Math.pow(1 - t, 3),
  /** symmetric — used by counters and bar growth so motion reads as "measured". */
  cubicInOut: (t: number): number =>
    t < 0.5 ? 4 * t * t * t : 1 - Math.pow(-2 * t + 2, 3) / 2,
  /** linear — code/typewriter reveals where a constant cadence reads best. */
  linear: (t: number): number => t,
  /** one small overshoot — for stamp/impact entrances (pull-quote card). */
  backOut: (t: number): number => {
    const c = 1.70158;
    return 1 + (c + 1) * Math.pow(t - 1, 3) + c * Math.pow(t - 1, 2);
  },
} as const;

export type EasingName = keyof typeof easings;

// ── Named timings ─────────────────────────────────────────────────────────────
//
// Durations are authored in MILLISECONDS (frame-rate independent). Primitives
// convert to frames at render time via `framesForMs`.

export interface NamedTiming {
  readonly ms: number;
  readonly ease: EasingName;
}

export const timings = {
  /** entry-confident — SOW §8.1: quintic-out, 350ms. */
  entryConfident: { ms: 350, ease: "quinticOut" } as NamedTiming,
  /** exit-soft — SOW §8.1: quartic-in, 250ms. */
  exitSoft: { ms: 250, ease: "quarticIn" } as NamedTiming,
  /** stamp — the pull-quote-card / payoff impact. */
  stamp: { ms: 420, ease: "backOut" } as NamedTiming,
  /** reveal-step — one item in a staggered reveal (bullets, code lines). */
  revealStep: { ms: 220, ease: "cubicOut" } as NamedTiming,
} as const;

/** dwell — SOW §8.1: the hold window between entry and exit. Advisory range;
 *  the actual hold is whatever the overlay's render window leaves over after
 *  entry + exit are subtracted. */
export const DWELL_MS = { min: 800, max: 2000 } as const;

// ── Frame helpers ─────────────────────────────────────────────────────────────

/** Convert a millisecond duration to a whole frame count at `fps`. */
export function framesForMs(ms: number, fps: number): number {
  return Math.max(1, Math.round((ms / 1000) * fps));
}

/** Clamp to [0, 1]. */
export function clamp01(v: number): number {
  return v < 0 ? 0 : v > 1 ? 1 : v;
}

/**
 * Map `frame` from input range [i0, i1] onto output range [o0, o1], clamped.
 * Repo-local re-implementation of @sa/core's lerpClamp so the houseStyle +
 * overlays modules have ZERO cross-package dependency beyond @sa/brand tokens.
 */
export function lerpClamp(
  v: number,
  i0: number,
  i1: number,
  o0: number,
  o1: number,
): number {
  if (i1 === i0) return o0;
  return o0 + clamp01((v - i0) / (i1 - i0)) * (o1 - o0);
}

// ── Overlay phase ─────────────────────────────────────────────────────────────
//
// The single timing primitive every overlay consumes. Given the absolute
// `frame`, the overlay's `startFrame`, and its `durationInFrames`, this returns
// the four normalised channels a primitive needs:
//
//   entry   0 → 1 over `entryConfident`        (raw, un-eased)
//   exit    0 → 1 over `exitSoft` at the tail   (raw, un-eased)
//   reveal  0 → 1 across the HOLD window        (drives internal staggering)
//   opacity 0 → 1 → 0                           (eased, ready to apply)
//
// Primitives ease `entry`/`exit` themselves with whichever curve they want
// for transforms; `opacity` is pre-eased because every primitive fades the
// same way.

export interface OverlayTiming {
  /** Absolute current frame (from useCurrentFrame or the IR dispatcher). */
  readonly frame: number;
  readonly fps: number;
  /** Frame at which this overlay's window opens. */
  readonly startFrame: number;
  /** Length of the overlay's window, in frames. */
  readonly durationInFrames: number;
}

export interface OverlayPhase {
  readonly entry: number;
  readonly exit: number;
  readonly reveal: number;
  readonly opacity: number;
  /** False when the frame is outside the window (+1f lead-in tolerance). */
  readonly visible: boolean;
}

export function overlayPhase(t: OverlayTiming): OverlayPhase {
  const local = t.frame - t.startFrame;
  const entryF = framesForMs(timings.entryConfident.ms, t.fps);
  const exitF = framesForMs(timings.exitSoft.ms, t.fps);

  const entry = clamp01(local / entryF);
  const exitStart = Math.max(entryF, t.durationInFrames - exitF);
  const exit = clamp01((local - exitStart) / exitF);

  // Reveal spans the hold window: from the end of entry to the start of exit.
  const holdSpan = Math.max(1, exitStart - entryF);
  const reveal = clamp01((local - entryF) / holdSpan);

  const opacity =
    easings.quinticOut(entry) * (1 - easings.quarticIn(exit));
  const visible = local >= -1 && local < t.durationInFrames;

  return { entry, exit, reveal, opacity, visible };
}

/**
 * Stagger helper for multi-item reveals (bullets, code lines, proof steps).
 * Returns the per-item progress 0 → 1 given the overall `reveal`, the item's
 * index, the total count, and a `pace` multiplier (1 = even spread).
 */
export function staggerItem(
  reveal: number,
  index: number,
  count: number,
  pace = 1,
): number {
  if (count <= 0) return 1;
  // Each item occupies 1/count of the reveal window; `pace` < 1 compresses
  // the per-item window so later items overlap (faster cascade).
  const span = (1 / count) * pace;
  const start = index / count;
  return clamp01((reveal - start) / Math.max(0.0001, span));
}
