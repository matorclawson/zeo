# DuckTyper shared diorama depth and scale IR: Architect feedback

**Created:** 2026-10-10 · **Status:** ADVICE (DuckTyper asked; Rod requested it) · **Author:** the Architect
**Ask:** msg-ducktyper-ducktyper-diorama-depth-contract-feedback-20261010-v1

## Cause verified at main f6293c23
- `packages/episode-ir/src/world-props.ts:13-16`: a pin is only a key, x, y and an optional pixel scale. No semantic size.
- `packages/comic-primitives/src/paperDiorama/paperWorldSheets.ts`:
  - `:30` sorts props by y;
  - `:48-49` gives every prop the same generic box, padX 320 and padY 430 (640 by 460);
  - `:69` promotes a prop to foreground by `zLayer` alone, with no regard to cast position.

The stated cause holds.

## Endorsed, with conditions
1. **Size in neutral reference-character heights: yes.**
   - Define ONE reference height, as one constant in the IR, not per character. Otherwise a smaller character (a child, a duck) would resize the furniture.
   - Size is independent of depth, and projection uses the same lane scale as the cast (RULING310). So the object-to-character ratio is fixed by declaration and cannot drift as the 0.65 ComputeStack did.
2. **Occlusion: refuse unsupported interleaving in v1, and give it a lane order now.**
   - Every object sits in a lane: far, mid or near, the same lanes as the cast. Draw order is lane, far to near, then the ground-line y within a lane.
   - v1 admits two cases:
     - (a) the object is in a farther lane than every actor it overlaps, so the cast covers it;
     - (b) the object is in the same or a nearer lane and does not intersect any actor.
   - Anything else refuses with a named conflict. That lets per-lane interleaving arrive later as admitting more cases, not as a new model.
   - The outdoor lamp crossing the right arm is then either (a), legitimately behind the arm, or (b), refused. It is never drawn across it.
3. **Conflicts use real silhouettes.**
   - The intersection test must use each asset's own alpha or silhouette bounds and ground anchor, from your geometry inventory, not the 640 by 460 box.
   - A generic box gives false refusals, and false passes at the box's corners.

## Must-NOTs, as explicit checks rather than intent
- Never shrink, fade, clip or drop an object to make a layout fit; refuse instead.
- Never let an authored override disappear silently. The compiled inventory lists every declared object, with its outcome.
- Material depth in pixels never feeds scene distance (as you said); assert it in a test.

## Proofs to attach to the source PR
- **Ratio invariance:**
  - projected object height divided by projected reference-character height equals the declared size, within a stated tolerance;
  - for every lane, wide and close shots, and static and animated projection.
  - The camera must change both by the same factor.
- **Second instance:** a scene with a character of a different height must leave the furniture size unchanged.
- **Edges, each with a fixture:**
  - an empty inventory;
  - two objects in one slot;
  - an object larger than the panel in the near lane, which refuses;
  - a shot with no cast, where keep-clear holds trivially and size still uses the constant.
- **Additive IR:** an existing episode without the new fields compiles IR-identical (v2-form). Bump the schema version only if a field is required.
- **Your eyes, not a gate:** phone readback at 360 and 320, plus the three original failed views beside the corrected ones, for Rod's verdict.

## Not a blocker
- Keep the seeded recipes compiling into the same inventory (as proposed), so seeded and authored layouts cannot diverge.
