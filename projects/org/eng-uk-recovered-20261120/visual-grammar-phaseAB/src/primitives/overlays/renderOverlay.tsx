// packages/animated-comic/src/primitives/overlays/renderOverlay.tsx
//
// Phase B — the DISPATCH SEAM.
//
// `renderOverlay(spec, timing)` turns one validated OverlaySpec into the right
// primitive element. It is the single switch both drivers go through:
//
//   • the SHOWCASE (overlayShowcaseRoot.tsx) — calls it per cell, feeding
//     `timing` from useCurrentFrame().
//   • the future OverlaysDispatcher — Phase B's compiler tail. It will filter
//     `OverlayEvent`s off the IR stage timeline, compute an OverlayTiming from
//     each event's [startMs, endMs] window, and call this exact function. See
//     the skeleton in README.md §3.
//
// Because the dispatcher and the showcase share this one function, a primitive
// is verified by the showcase EXACTLY as it will run in an episode.

import React from "react";
import type { OverlayTiming } from "../../houseStyle";
import type { OverlayLayout } from "./types";
import {
  OverlaySpecSchema,
  type OverlaySpec,
} from "./schema";

import { BulletReveal } from "./BulletReveal";
import { TermHighlight } from "./TermHighlight";
import { DefinitionCard } from "./DefinitionCard";
import { ValueCounter } from "./ValueCounter";
import { Comparison } from "./Comparison";
import { QuotePull } from "./QuotePull";
import { CodeSnippet } from "./CodeSnippet";
import { ArrowCallout } from "./ArrowCallout";
import { PullQuoteCard } from "./PullQuoteCard";
import { LocationCard } from "./LocationCard";

function layoutOf(spec: OverlaySpec): OverlayLayout {
  return {
    position: spec.position,
    size: spec.size,
    opacity: spec.opacity,
    cameraBehavior: spec.cameraBehavior,
  };
}

/**
 * Render a single overlay. `spec` is assumed already validated (the dispatcher
 * parses the moment's `overlays` array once); `renderOverlaySafe` below parses
 * defensively for callers holding an untrusted object.
 */
export function renderOverlay(
  spec: OverlaySpec,
  timing: OverlayTiming,
): React.ReactElement | null {
  const layout = layoutOf(spec);
  switch (spec.kind) {
    case "bullet-reveal":
      return <BulletReveal params={spec} timing={timing} layout={layout} />;
    case "term-highlight":
      return <TermHighlight params={spec} timing={timing} layout={layout} />;
    case "definition-card":
      return <DefinitionCard params={spec} timing={timing} layout={layout} />;
    case "value-counter":
      return <ValueCounter params={spec} timing={timing} layout={layout} />;
    case "comparison":
      return <Comparison params={spec} timing={timing} layout={layout} />;
    case "quote-pull":
      return <QuotePull params={spec} timing={timing} layout={layout} />;
    case "code-snippet":
      return <CodeSnippet params={spec} timing={timing} layout={layout} />;
    case "arrow-callout":
      return <ArrowCallout params={spec} timing={timing} layout={layout} />;
    case "pull-quote-card":
      return <PullQuoteCard params={spec} timing={timing} layout={layout} />;
    case "location-card":
      return <LocationCard params={spec} timing={timing} layout={layout} />;
    default: {
      // Exhaustiveness guard — adding a kind without a case fails the build.
      const _never: never = spec;
      return _never;
    }
  }
}

/** Parse an untrusted object against the schema, then render. Null on failure. */
export function renderOverlaySafe(
  raw: unknown,
  timing: OverlayTiming,
): React.ReactElement | null {
  const parsed = OverlaySpecSchema.safeParse(raw);
  if (!parsed.success) {
    if (process.env["NODE_ENV"] !== "production") {
      console.warn("[renderOverlay] invalid overlay spec:", parsed.error.message);
    }
    return null;
  }
  return renderOverlay(parsed.data, timing);
}
