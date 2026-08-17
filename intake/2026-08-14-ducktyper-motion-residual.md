---
intake: 2026-08-14-ducktyper-motion-residual
project: ducktyper
genre: intake
created: 2026-08-14
status: CHARTERED       # OPEN | CHARTERED | DECLINED | SUPERSEDED
resolved_by: RULING-285
# CHARTERED 2026-08-17 by ducktyper Master (RULING-206) into
# projects/ducktyper/sow/motion-residual/Charter-motion-residual-temporal-ir-spec.md,
# sequencing bound by RULING-285.
---
WHAT: a procedural motion layer in `@sa/motion` — streaming Matérn-3/2 residual per element, four asynchronous channels, hierarchical per-layer drift, eases with anticipation and overshoot — sampled above the freeze and baked to keyframes. Design is `temporal-ir-spec.md` §6–§7.
WHY: every episode ships with static backgrounds and one easing curve. That is the machine-tell, and the invisible-compiler law says it must never show. A viewer feels this one immediately.
DONE WHEN: a fixture episode renders with per-element residual on four channels at different lengthscales, two consecutive renders are byte-identical, `make verify-full` is green from a fresh cache, and the operator's eye passes the render.
NOT THIS: the occupancy calendar, reservation types, corridors, gaze, blinks, any Python or WASM solver, any renderer that reads a seed instead of baked keyframes.
