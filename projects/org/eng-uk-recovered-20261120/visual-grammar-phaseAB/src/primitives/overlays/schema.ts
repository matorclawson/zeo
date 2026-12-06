// packages/animated-comic/src/primitives/overlays/schema.ts
//
// Phase B — the typed SCHEMA for the overlay primitive set.
//
// Two jobs:
//   1. It is the runtime contract every primitive's `params` is validated
//      against (renderOverlay.tsx parses untrusted specs here).
//   2. `OverlaysFieldSchema` is the moment-format GRAMMAR FRAGMENT — the
//      `overlays:` field from SOW §3.1, ready to splice into `MomentSchema`
//      in content-collections.ts. See INTEGRATION in README.md §3.
//
// SOW §0.2 — making the target schema more structured than the input is what
// flips a Claude agent from hit-and-miss to reliable. This file IS that
// structure: a closed, discriminated, slot-filling shape.

import { z } from "zod";

// ── Shared placement vocabulary ───────────────────────────────────────────────

export const OverlayPositionSchema = z.enum([
  "top-left",
  "top-center",
  "top-right",
  "mid-left",
  "mid-center",
  "mid-right",
  "bottom-left",
  "bottom-center",
  "bottom-right",
]);

export const OverlaySizeSchema = z.enum(["xs", "sm", "md", "lg", "xl"]);

export const CameraBehaviorSchema = z.enum(["fixed", "tracking"]);

// Base fields every overlay spec carries. Spread into each member of the
// discriminated union below (discriminatedUnion members must be plain objects).
const baseShape = {
  /** Stable id — referenced from visual.layers.foreground (SOW §3.1). */
  id: z.string().min(1),
  position: OverlayPositionSchema.default("mid-center"),
  size: OverlaySizeSchema.default("md"),
  opacity: z.number().min(0).max(1).optional(),
  cameraBehavior: CameraBehaviorSchema.default("fixed"),
};

// ── 1. bullet-reveal ──────────────────────────────────────────────────────────

export const BulletRevealSchema = z.object({
  ...baseShape,
  kind: z.literal("bullet-reveal"),
  items: z.array(z.string().min(1)).min(1).max(8),
  pace: z.enum(["slow", "medium", "fast"]).default("medium"),
  style: z.enum(["numbered", "dotted", "dashed", "iconed"]).default("dotted"),
});

// ── 2. term-highlight ─────────────────────────────────────────────────────────
//
// Phase B standalone form: a labelled callout for a term. The Phase D
// speech-synchronised form (term brightening on TTS word timing) attaches at
// the seam noted in TermHighlight.tsx — it does NOT change this schema.

export const TermHighlightSchema = z.object({
  ...baseShape,
  kind: z.literal("term-highlight"),
  term: z.string().min(1),
  gloss: z.string().optional(),
  anchor: z.enum(["rod", "mator", "quackster"]).optional(),
});

// ── 3. definition-card ────────────────────────────────────────────────────────

export const DefinitionCardSchema = z.object({
  ...baseShape,
  kind: z.literal("definition-card"),
  term: z.string().min(1),
  definition: z.string().min(1).max(240),
  /** Advisory hold hint (ms). The render window is authoritative; see doc. */
  dwell: z.number().int().positive().optional(),
});

// ── 4. value-counter ──────────────────────────────────────────────────────────

export const ValueCounterSchema = z.object({
  ...baseShape,
  kind: z.literal("value-counter"),
  from: z.number(),
  to: z.number(),
  format: z.enum(["integer", "decimal", "percent", "dollar"]).default("integer"),
  label: z.string().optional(),
});

// ── 5. comparison ─────────────────────────────────────────────────────────────

const ComparisonSideSchema = z.object({
  label: z.string().min(1),
  value: z.number(),
});

export const ComparisonSchema = z.object({
  ...baseShape,
  kind: z.literal("comparison"),
  left: ComparisonSideSchema,
  right: ComparisonSideSchema,
  /** Optional unit shown under both values, e.g. "tokens/s". */
  axis: z.string().optional(),
});

// ── 6. quote-pull ─────────────────────────────────────────────────────────────

export const QuotePullSchema = z.object({
  ...baseShape,
  kind: z.literal("quote-pull"),
  text: z.string().min(1).max(220),
  attribution: z.string().optional(),
});

// ── 7. code-snippet ───────────────────────────────────────────────────────────

export const CodeSnippetSchema = z.object({
  ...baseShape,
  kind: z.literal("code-snippet"),
  language: z.enum(["ts", "js", "python", "bash", "plain"]).default("ts"),
  code: z.string().min(1),
  highlightLines: z.array(z.number().int().positive()).optional(),
  revealMode: z.enum(["all", "line-by-line"]).default("line-by-line"),
});

// ── 8. arrow-callout ──────────────────────────────────────────────────────────
//
// `from`/`to` are 9-zone anchors. A character anchor ("rod"/"mator"/
// "quackster") is allowed for `to`; the Phase B renderer maps it to a fixed
// zone (compiler resolves the live character rect in a later phase).

const ArrowAnchorSchema = z.union([
  OverlayPositionSchema,
  z.enum(["rod", "mator", "quackster"]),
]);

export const ArrowCalloutSchema = z.object({
  ...baseShape,
  kind: z.literal("arrow-callout"),
  label: z.string().min(1),
  from: ArrowAnchorSchema,
  to: ArrowAnchorSchema,
});

// ── 9. pull-quote-card ────────────────────────────────────────────────────────
//
// The closing "This Week's Pattern" card — social-shareable by default.

export const PullQuoteCardSchema = z.object({
  ...baseShape,
  kind: z.literal("pull-quote-card"),
  pattern: z.string().min(1).max(160),
  episode: z.string().optional(),
  date: z.string().optional(),
});

// ── 10. location-card ─────────────────────────────────────────────────────────
//
// The richer animated replacement for the moment-format `locationCaption`
// field. See patches/CaptionsDispatcher.tokens.md for the migration seam.

export const LocationCardSchema = z.object({
  ...baseShape,
  kind: z.literal("location-card"),
  location: z.string().min(1).max(80),
  subtitle: z.string().optional(),
});

// ── The overlay spec union ────────────────────────────────────────────────────

export const OverlaySpecSchema = z.discriminatedUnion("kind", [
  BulletRevealSchema,
  TermHighlightSchema,
  DefinitionCardSchema,
  ValueCounterSchema,
  ComparisonSchema,
  QuotePullSchema,
  CodeSnippetSchema,
  ArrowCalloutSchema,
  PullQuoteCardSchema,
  LocationCardSchema,
]);

export type OverlaySpec = z.infer<typeof OverlaySpecSchema>;
export type OverlayKind = OverlaySpec["kind"];

// Per-primitive param types — handy for the component prop signatures.
export type BulletRevealSpec = z.infer<typeof BulletRevealSchema>;
export type TermHighlightSpec = z.infer<typeof TermHighlightSchema>;
export type DefinitionCardSpec = z.infer<typeof DefinitionCardSchema>;
export type ValueCounterSpec = z.infer<typeof ValueCounterSchema>;
export type ComparisonSpec = z.infer<typeof ComparisonSchema>;
export type QuotePullSpec = z.infer<typeof QuotePullSchema>;
export type CodeSnippetSpec = z.infer<typeof CodeSnippetSchema>;
export type ArrowCalloutSpec = z.infer<typeof ArrowCalloutSchema>;
export type PullQuoteCardSpec = z.infer<typeof PullQuoteCardSchema>;
export type LocationCardSpec = z.infer<typeof LocationCardSchema>;

// ── Moment-format grammar fragment ────────────────────────────────────────────
//
// SOW §3.1 — the `overlays:` field on a moment. Splice `OverlaysFieldSchema`
// into `MomentSchema` in content-collections.ts:
//
//     const MomentSchema = z.object({
//       …
//       overlays: OverlaysFieldSchema,   // ← add this line
//       …
//     }).strict();
//
// Phase B stops here: the field VALIDATES at content-collections build time.
// Turning a validated `overlays:` array into rendered pixels needs the IR
// `OverlayEvent` kind + an `OverlaysDispatcher` — Phase B's compiler tail,
// see README.md §3. Until then the field is inert (validated, not rendered),
// which is the safe half-state: no episode breaks by adding it.

export const OverlaysFieldSchema = z.array(OverlaySpecSchema).optional();
