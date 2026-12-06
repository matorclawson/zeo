// packages/animated-comic/src/primitives/overlays/index.ts
//
// Phase B — public surface of the overlay primitive set.
//
// Consumers (the showcase, the future OverlaysDispatcher) import from here.
// Individual primitive components are exported too, for tests and stories.

export * from "./types";
export * from "./schema";
export * from "./overlayLayout";
export { OverlayFrame } from "./OverlayFrame";
export { renderOverlay, renderOverlaySafe } from "./renderOverlay";

export { BulletReveal } from "./BulletReveal";
export { TermHighlight } from "./TermHighlight";
export { DefinitionCard } from "./DefinitionCard";
export { ValueCounter } from "./ValueCounter";
export { Comparison } from "./Comparison";
export { QuotePull } from "./QuotePull";
export { CodeSnippet } from "./CodeSnippet";
export { ArrowCallout } from "./ArrowCallout";
export { PullQuoteCard } from "./PullQuoteCard";
export { LocationCard } from "./LocationCard";
