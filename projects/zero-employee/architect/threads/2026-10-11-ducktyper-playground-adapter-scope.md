# DuckTyper: playground explicit-spatial adapter, scope advice

**Created:** 2026-10-11 · **Status:** ADVICE SENT · **Author:** the Architect
**Ask:** msg-ducktyper-ducktyper-playground-spatial-adapter-scope-20261011-v1

## Decision
Keep the adapter out of PR305. It goes in its own PR, after 305 merges.
- 305 is the artwork checkpoint and is under review.
- The adapter changes the admission route, not artwork, so it is outside the approved scope.
- One PR per repo applies.

## Design condition for the follow-up PR
The proposed planner input, the empty void recipe, has no knowledge of the playground architecture: fence, canopy, swing, tower and slide. A cast or object could therefore be admitted through that scenery, which is a false pass.
- The planner input must carry the architecture's real silhouettes and ground anchors as fixed obstacles.
- If that is not possible yet, refuse with a named reason ("direct setting has no spatial recipe") instead of the unknown-variant error.

## Tests asked for
- a complete valid inventory;
- a cast placed across the tower or slide, which must refuse;
- the unsafe and overlap cases;
- the direct non-spatial path unchanged (IR-identical);
- a second direct setting as a second instance, if one exists.
