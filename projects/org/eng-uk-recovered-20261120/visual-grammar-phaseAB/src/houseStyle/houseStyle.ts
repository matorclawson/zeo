// packages/animated-comic/src/houseStyle/houseStyle.ts
//
// Phase A — house-style TOKEN layer. Canonical, typed.
//
// `houseStyle.tokens.json` mirrors the RESOLVED values of this file for any
// non-TS consumer (the future agent pipeline, design tooling). This module is
// the source of truth: it links brand-derived tokens to @sa/brand so they can
// never drift, and defines the new tokens the visual-grammar work introduces.
//
// SOW §0.4 / §10.3 — "map prior proposal colors to existing palette tokens".
// We do exactly that: `insight`, `theoryLine`, `surfaceWarm` are NOT new
// hexes — they are aliases onto the existing brand palette. Atomic Orange
// stays meaningful precisely because it is one token (`colors.primary`),
// referenced, never re-typed.

import { colors } from "@sa/brand/colors";
import { fonts } from "@sa/brand/fonts";

// ── Color tokens ──────────────────────────────────────────────────────────────
//
// Two groups:
//   • brand-linked  — alias onto @sa/brand. Changing the brand changes these.
//   • grammar-local — new tokens this work introduces (SOW §8.1). Phase B
//                     renders the overlay-* and code-* group; the notation-*
//                     and furniture-* group is DEFINED here for Phase C/D
//                     forward-compat, per the Phase A mandate to spec them all.

export const houseColors = {
  // ── Brand-linked (SOW §0.4 carry-forward) ──────────────────────────────────
  /** "the insight" treatment. RESERVED — never use for anything else. */
  insight: colors.primary, //  Atomic Orange
  theoryLine: colors.secondary, //  Retro Teal
  surfaceWarm: colors.backgroundCard, //  Card Cream
  surfacePage: colors.background, //  Warm Cream
  ink: colors.panelBorder, //  near-black outline ink
  inkMid: colors.foregroundMid, //  warm gray
  inkDim: colors.foregroundDim,
  paper: colors.bubbleBg, //  warm white — overlay box fill
  cream: colors.white,

  // ── Overlay-local (Phase B renders these) ──────────────────────────────────
  boxBorder: colors.panelBorder,
  boxFill: colors.bubbleBg,
  boxFillSunk: colors.thoughtBg,
  accentBrass: colors.accent, //  golden brass — counters, pull-quote rule
  marker: colors.primary, //  bullet markers, arrowheads (= insight family)
  quoteMark: colors.accent,
  // code surface
  codeBg: "hsl(30, 14%, 13%)", //  warm near-black panel
  codeFg: "hsl(42, 24%, 88%)",
  codeKeyword: "hsl(24, 80%, 64%)", //  atomic-orange-ish keyword
  codeString: "hsl(135, 30%, 62%)", //  sage string
  codeComment: "hsl(30, 8%, 50%)",
  codeNumber: "hsl(45, 70%, 65%)",
  codeLineHighlight: "hsl(24, 85%, 55%, 0.16)",
  codeGutter: "hsl(30, 10%, 40%)",

  // ── Notation / furniture (Phase C/D — DEFINED, not yet rendered) ────────────
  equationDim: colors.foregroundDim,
  equationDefault: colors.foreground,
  equationHighlight: colors.primary, //  = insight; the term-binding flare
  theoremBorder: colors.secondary,
  definitionFill: colors.backgroundCard,
  algorithmLineCurrent: "hsl(45, 90%, 92%)",
  terminalCursor: colors.primary,
  dashboardAlert: colors.terracotta,
} as const;

export type HouseColorToken = keyof typeof houseColors;

// ── Typography ────────────────────────────────────────────────────────────────
//
// Faces follow the prior proposal (SOW §8.1): Space Grotesk for dialogue/UI,
// mono for code/notation. Confirmed against @sa/brand/fonts — all three slots
// already resolve there, so we re-export rather than re-declare.

export const houseFonts = {
  /** dialogue, captions, body copy */
  display: fonts["animated-comic"],
  /** headers, quote-pulls, badges */
  heading: fonts.display,
  /** code, notation, symbols */
  mono: fonts.mono,
} as const;

/**
 * The five-step type scale, in px AT THE 1080-WIDE CANVAS. Overlays scale
 * their own internals off these; never hardcode a font-size in a primitive.
 * `tracking` = letter-spacing, `leading` = line-height.
 */
export const typeScale = {
  xs: { size: 18, leading: 1.35, tracking: "0.01em" },
  sm: { size: 24, leading: 1.32, tracking: "0.005em" },
  md: { size: 32, leading: 1.28, tracking: "0em" },
  lg: { size: 44, leading: 1.16, tracking: "-0.015em" },
  xl: { size: 60, leading: 1.06, tracking: "-0.025em" },
} as const;

export type TypeStep = keyof typeof typeScale;

// ── Box styles ────────────────────────────────────────────────────────────────
//
// Corner radii, border weights, and the hard paper-cutout shadow vocabulary —
// matched to the existing SpeechBubble / ComicFrame / OutroSlide treatment so
// overlays sit on the same shelf as everything already on screen.

export const boxStyle = {
  radius: { sm: 8, md: 14, lg: 18, pill: 999 },
  border: { hair: 1.5, regular: 2.5, heavy: 4 },
  /** hard, non-blurred offset shadows — the paper-cutout grammar. */
  shadow: {
    soft: "3px 4px 0px rgba(0,0,0,0.14)",
    card: "4px 5px 0px rgba(0,0,0,0.16)",
    stamp: "6px 7px 0px rgba(0,0,0,0.20)",
  },
  /** sticker treatment for screenshot/figure overlays (SOW §0.4 carry-forward). */
  sticker: {
    rotationRangeDeg: 1.4,
    borderWeight: 4,
    shadowOffset: "8px 10px 0px rgba(0,0,0,0.18)",
  },
} as const;

// ── Layer opacity rules ───────────────────────────────────────────────────────
//
// SOW §8.1 — overlays render at full opacity above the ambient/furniture/
// character stack. Camera moves must preserve these (overlays are cameraBehavior
// `fixed` by default; see §5.4).

export const layerOpacity = {
  ambient: { min: 0.3, max: 0.5 },
  furniture: { min: 0.85, max: 1.0 },
  characters: 1.0,
  overlays: 1.0,
  diagrams: 1.0,
} as const;

/** zIndex band for the overlay/foreground layer (above characters at ~10–40). */
export const OVERLAY_Z_BASE = 70;

// ── Aggregate ─────────────────────────────────────────────────────────────────

export const houseStyle = {
  colors: houseColors,
  fonts: houseFonts,
  typeScale,
  boxStyle,
  layerOpacity,
  overlayZBase: OVERLAY_Z_BASE,
} as const;

export type HouseStyle = typeof houseStyle;
