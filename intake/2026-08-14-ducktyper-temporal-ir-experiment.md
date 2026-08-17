---
intake: 2026-08-14-ducktyper-temporal-ir-experiment
project: ducktyper
genre: intake
created: 2026-08-14
status: CHARTERED       # OPEN | CHARTERED | DECLINED | SUPERSEDED
resolved_by: RULING-285
# CHARTERED 2026-08-17 by ducktyper Master (RULING-206) into
# projects/ducktyper/sow/motion-residual/Charter-motion-residual-temporal-ir-spec.md,
# sequencing bound by RULING-285 -- EXPERIMENT ONLY, not the full calendar build.
---
WHAT: run the falsifying experiment in `temporal-ir-spec.md` §10 — build only the reservation types and the conflict validator, and test whether a model can express two elements that collide mid-motion.
WHY: every forward version of this engine rests on one bet — that a model authors fluently against our vocabulary, and that the collision guarantee is structural rather than a critic's opinion. Code2Video's human study says the failures that survive every pipeline are temporal. If the bet fails I want to know in an afternoon, not after a schema bump.
DONE WHEN: the conflicting authoring is refused by the builder and the model restages by timing or by route; the same authoring under a static-`position` schema is shown to be accepted silently; a weaker local model is tried; both results are written up as a learning.
NOT THIS: corridors, the motion layer, any renderer, a `SCHEMA_VERSION` bump, any change landing on `feat/54-arxiv`.
