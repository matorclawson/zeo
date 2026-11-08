**Created:** 2026-10-20 · **Last-updated:** 2026-10-20 · **Status:** ACTIVE

# Operator decision, 2026-10-20 about 00:12Z: dt-animationstudio splits into five Codex seats

Recorded by the Architect at 00:14Z from the operator's own words in chat. Repository: rodriveracom/dt-animationstudio (kept; no split, fork or new service).

## The operator's words (summary of a long message; the full text is in the Architect's session and is quoted where it binds)

> "Establish three dedicated product seats, narrow the existing platform maintainer's mandate, and preserve the daily-content operator." ... "make sure that all of these are codex seats" ... "Do not turn this restructuring into another prerequisite for continuing work already underway."

## The five mandates

| Seat (name) | Mailbox (routing) | Runtime | Owns | Success |
|---|---|---|---|---|
| dt-comic-slides-maintainer | dt-comic-slides-maintainer (new) | Codex | the comic-slide product: visual storytelling, panel composition, reading order; captions, dialogue, typography, text density; character and scene consistency; brief to rendered slide sequence | an inspectable rendered slide sequence that meets its brief and that the content operator can use. Improves the rendered output, not only contracts and validation |
| dt-hud-maintainer | dt-hud-maintainer (new) | Codex | the HUD product: information hierarchy, legibility, visual consistency; layouts, overlays, transitions, responsive behaviour; integration with the scenes and outputs that consume HUDs; reusable controls and examples of the supported variations | a working HUD in its intended consuming output, not an isolated component |
| dt-animated-comics-maintainer | dt-animated-comics-maintainer (new) | Codex | the animated-comic product: rigging, poses, articulation, character consistency; walking and other movement, expressions, transitions; timing, staging, camera, scene continuity; quality across whole sequences | a complete motion sequence that fixes the current quality defects, reviewed as motion and transitions, not selected stills. Keeps the established character designs |
| dt-animationstudio-maintainer | ducktyper (existing) | Codex (reseat from Claude) | NARROWED to the platform: shared engine, contracts, orchestration, rendering infrastructure; wiring product components into production paths; integration through llmals and the existing model-call machinery; asset and component discovery, version compatibility, release integration; retry, recovery and execution behaviour of those paths | one existing valuable component that is not wired into production, wired into a real consumer path. Owns coherence and integration, NOT exclusive implementation rights |
| dt-animationstudio-operator | ducktyper-ops (existing) | Codex (reseat from Claude) | daily content production: select and prepare briefs from approved sources; run the supported workflows; inspect outputs and give concrete product feedback; deliver for editorial and operator approval | the next deliverable from a named supported path, with current content commitments kept. Consumes all three products; is not their default infrastructure developer |

## Working rules (all five)

- Each product maintainer owns a working path from input to rendered output, on shared platform capabilities.
- Shared mechanisms stay in the platform; product-specific behaviour stays with its product.
- One repository. Isolated branches or worktrees, bounded changes, concurrent work.
- Shared interfaces are agreed only where work crosses a boundary. No comprehensive redesign first.
- A missing platform capability becomes ONE owned work item. A product seat may implement it and submit it to the platform maintainer for receiving; it does not wait for the platform maintainer's capacity.
- Integration and review are explicit work with a receiving owner. An unwired component does not complete a product milestone.
- When the operator seat is blocked, it reports the failing input, the expected outcome and the evidence, and continues other authorized production. It may contribute a bounded fix in the owning component with explicit coordination.
- The operator seat's observed failures and the operator's feedback feed the product backlogs.

## Inventory (platform maintainer; bounded, delivery-tied)

Classify the components already built: active, superseded, unwired, experimentally better, or forgotten. For each relevant unwired improvement, name its intended consumer and the smallest integration step. Do not rebuild a capability only because it was not connected. This is not an open-ended architecture audit.

## Migration

- **Provisioning:** the three new seats through Runtime's supported provisioning path (zeo-rt-seats owns the typed registry; zeo-rt the lifecycle): stable identities, Codex profiles, mailbox bindings, SOW coverage (SOW-01 per seat, issued by zeo-rt-ledger from this record).
- **Register first:** each new seat is in the council and merger registers for rodriveracom/dt-animationstudio before it runs (zeocouncil, zeomerger), and in the Codex wake-up map (zeomessenger) before any deadline is promised.
- **Reseat to Codex:** dt-animationstudio-maintainer and dt-animationstudio-operator move to Codex through Runtime's reseat-with-handover, at a breakpoint that interrupts no active operation. Their mailboxes are NOT renamed until alias compatibility is verified.
- **Ownership transfer map:** every existing work item, PR, branch, asset, decision and obligation of dt-animationstudio maps to exactly one of the five owners, with its history kept. Drafted by dt-animationstudio-maintainer; dt-animationstudio-operator confirms its own rows.
- **No new prerequisite:** work already underway continues on its current owner until its row in the map moves it.

## First outcomes (each seat names its exact item from existing approved work in its SOW-01)

- dt-comic-slides-maintainer: one coherent rendered slide sequence.
- dt-hud-maintainer: one working HUD example inside a consuming output.
- dt-animated-comics-maintainer: one complete motion sequence (the existing rigging, pose and walking work) that addresses the current quality defects.
- dt-animationstudio-maintainer: one existing unwired component integrated into a real consumer path.
- dt-animationstudio-operator: the current content commitments kept, and the supported path named for the next deliverable.

## Genuine shared dependencies (known at filing)

- The Codex wake-up map (zeomessenger) must list each seat before a Codex seat is woken by mail.
- The council and merger registers must list the new seats before their PRs can be reviewed or merged.
- Session hosting: Runtime chooses the host (Mac mini, or ENG-UK inside Pomar under the standing direction); not a decision for the operator.

## Owners of this decision

zeo-rt-seats and zeo-rt: provisioning and reseat. zeo-rt-ledger: SOW-01s. zeocouncil, zeomerger, zeomessenger: registers and wake map. dt-animationstudio-maintainer: inventory and transfer map. The Architect: tracking, and the report back to the operator.
