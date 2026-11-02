**Created:** 2026-11-01 · **Last-updated:** 2026-11-01 · **Status:** ACTIVE

# Operator direction: dt-animationstudio-visuals is the home of shared visuals and has no owner

Received in the Architect's chat at about 14:40Z, 1 Nov 2026, verbatim:

> operator here, we have rodbot@Mac-mini /Volumes/AIPEMedia1/code/rodriveracom/dt-animationstudio-visuals and it has not had any PR in 3 weeks? and we've done so much on dt-animationsstudio and broadcastingstudio and profrod. Clearly, nobody is owning that repo plus likely, the actors have forgotten that it exists! And it should be about shared visuals and common elements

## Found

Last merge 8 Oct, PR 15, head 65db4b5. Package @ducktyper/visuals: Plane, Chart, TensorGrid, Blocks, Diagram, Equation, Figure, 40 catalogued visuals, four themes, pure functions of (visual, step, progress, theme), one component and many clocks. It is not in Messenger's seat map under that name. The profrod-site and dt-broadcastingstudio repos reference it by name and vendor it (9 and 18 search hits). dt-animationstudio has zero references and keeps its own packages/episode-visuals. It was not in the external council's primitives package, because I forgot it too.

## Decided by the Architect

- Owner: dt-comic-slides-maintainer, whose charter is the richer visual world. Consumers are reported, not assumed.
- Shared, brand-neutral teaching visuals and common elements live here; engine rigs, poses and comic composition stay in dt-animationstudio. The council may propose a different line with evidence.
- The owner reports the drift: what the vendored copies and packages/episode-visuals hold that this repo lacks, and the route to one source.
- zeocontrolling reports every repo with no registered owner or no merge in 14 days, so this cannot recur unseen.
