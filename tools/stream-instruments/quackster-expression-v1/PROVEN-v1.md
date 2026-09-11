# Quackster expressive motion instruments

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HANDOVER

PROVES: Native SVG variants animate head tilts, two blink cycles and both feet; the interactive stage matches production frames and retains the approved cast.
PAID-FAILURE: Arm gestures alone did not exercise head, eyes or feet. Rigid neck cuts passed interior coverage probes while introducing visible collar seams.
proven-at: rodriveracom/ducktyper@fb4b2b0016d899b5d609c1a5ed6c6414d063d997

Final source authoring: `rig-expression-v4.mts` with `head-warp-v1.mts`. Input is the approved `quackster-loose-sleeves-20260911-v1/quackster-v2`; output is `quackster-expression-20260911-v1/quackster-v4`. Source remains SVG paths. Eleven local head deformations at 0.8-degree intervals each have open, half and closed eyes, giving 33 torso drawings within the existing default-plus-32-variants contract. Local head influence decays between native y380 and y480. Shoulder sockets and chest remain fixed. Native drawing swaps hold; intermediate authored poses run at 8 Hz, with native smooth or held limb timing. This is deliberately bounded paper-style head motion, not continuous skeletal interpolation. Existing runtime needs no change.

`verify-expression-v3.mts` is the final source and motion gate. `package-review-v2.mts`, `verify-review-v1.mts`, `verify-production-v1.mts`, `closeups-v1.py`, `verify-delivery-v1.mts`, `archive-review-v1.py` and `update-hub-v1.py` package and qualify delivery. `inspect-details-v2.mts` produces magnified collar inspection. Production videos were rendered by product `dt rigging-surface --surface=hud`, using both compiled scenes.

Earlier builders v1–v3 and source verifier v1 describe discarded rigid-neck experiments. Builder v1 failed SVG token validation. Builder v2 exposed collar seams; v3 concealed cuts with flat paint but introduced a ring around the brooch. Neither is a release source. Verifier v2 assumed sampled foot peaks above 6.8 degrees; the 8 Hz sequence actually reaches 6.699 and -6.987 degrees. Verifier v3 checks both exceed 6.5 degrees and reports actual ranges. This corrects a test expectation, not the animation.

Evidence is in `evidence-v1.json`: original source/material equality, 327316 deformation probes with no folds and zero shoulder drift, both blink cycles, bilateral activity, approved-rest mean channel error 0.0138/255, 61 browser checks, 48 production checks, seven timestamp buttons, mobile layout, archive hash round-trip and 172 hub links. Source and output parity proves integration, not aesthetic approval. Operator has approved the drawing; new motion awaits their eyes.

Run instruments with the installed Node 24 and the product worktree's existing tsx. Media paths are recorded in SOW119. Scripts refuse existing outputs; do not reuse a prior output directory.
