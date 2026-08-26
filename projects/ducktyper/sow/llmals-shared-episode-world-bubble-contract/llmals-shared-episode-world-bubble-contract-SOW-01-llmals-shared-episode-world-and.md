---
sow: llmals-shared-episode-world-bubble-contract
n: 1
schema_rev: 17
project: ducktyper
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-08-26'
updated: '2026-08-26'
genre: sow
done_when: '`make verify` → exit 0 on the exact integration head; `npx dt episode-transcript-gate
  --episode=<new-fixture>` → all dialogue placements pass; operator reviews full-duration
  contact sheets for Episode 004 and one newly authored fixture; neither relies on
  episode-specific coordinates or bubble exceptions'
restaufwand: 1
sow_repo: example-org/org
work_repo: example-org/ducktyper
requested_by: intake:2026-08-26-llmals-shared-episode-world-and-bubble-contract-json
---

# SOW-01: LLMaLS shared episode world and bubble contract

_Promoted from intake `intake/2026-08-26-llmals-shared-episode-world-and-bubble-contract-json.md` (grounded proposal)._

## Problem

World props, environments and bubble obstacles can currently be selected through separate episode-facing inputs, encouraging episode-specific placement repairs and leaving future LLMaLS episodes without a complete render contract.

## Desired invariant

LLMaLS emits only semantic scene intent and never pixel coordinates, prop IDs, bubble exceptions or blink directives. A shared deterministic resolver derives a coherent environment and permitted prop family, and one shared bubble pass treats rendered characters, bubble contours, information surfaces, props and safe margins as constraints for every episode.

## Approach

- Define a versioned LLMaLS scene-intent schema with environment family, narrative role, display need and density; keep explicit coordinates out of authoring.
- Introduce one deterministic composition plan that resolves background, furniture, prop families and stable seed from the episode ID plus moment ID, with coherent-family compatibility rules.
- Route bubble placement through the same plan’s typed obstacle inventory, including actual painted character silhouettes, baked bubble tail contour, display surfaces, props and safe margins; retain a diagnostics trace explaining rejected candidates.
- Keep internal blink selection as shared silent-default cast policy and test it cannot occur during speech, lip-sync or authored action variants.
- Add a new non-004 episode fixture and a matrix of character position, environment family, display prop and dialogue cases; render contact sheets as visual regression gates.

## Files expected to change

- `packages/episode-ir`
- `packages/episode-materializer`
- `packages/comic-primitives`
- `packages/comic-episodes`
- `packages/core`
- `packages/cli`
- `content/episodes`

## Non-goals

- No E04-specific prop coordinates or bubble exception.
- No procedural facial overlay or blink directive in authored content.
- No perceptual acceptance without full-duration renders and operator review.

## Grounded observations

- The existing shared bubble SOW explicitly identifies renderer-level code used by every episode and records that the complete shared bubble producer remains unfinished. (`projects/ducktyper/sow/episode-shared-bubble-engine/episode-shared-bubble-engine-SOW-1-hold-frame-mirror-chip-occupancy-fix.md:63-90`)
- The existing shared implementation already centralizes bubble reveal timing and has a transcript gate wired to live dispatcher behavior. (`projects/ducktyper/sow/episode-shared-bubble-engine/episode-shared-bubble-engine-SOW-1-hold-frame-mirror-chip-occupancy-fix.md:148-175`)
- The prop catalog requires seed-deterministic motion and swept-envelope collision checking against characters, bubbles, labels, safe area and other props. (`projects/ducktyper/design/information-display-props-catalog-2026-08-24.md:57-71`)
- The information-prop SOW prohibits displays from covering dialogue, bubbles, characters, labels or social safe area, requiring omission rather than forced overlay. (`projects/ducktyper/sow/information-display-props/information-display-props-SOW-01-catalog-design-sparring-request.md:93-102`)

## Interpretations

- Episode-specific scene budgets or bubble exceptions duplicate information that the renderer can derive from semantic scene intent and make future episodes regress-prone.
- The existing shared timing path is precedent for a single shared geometry/obstacle path, rather than a bespoke Episode 004 repair.

## Done when

- command: `make verify` expect exit 0 on the exact integration head
- command: `npx dt episode-transcript-gate --episode=<new-fixture>` expect all dialogue placements pass
- inspection: operator reviews full-duration contact sheets for Episode 004 and one newly authored fixture; neither relies on episode-specific coordinates or bubble exceptions
