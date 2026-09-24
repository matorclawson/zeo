DuckTyper needs bounded source/evidence budgets, a separate worker service, and terminal GitHub check results for blocked or canceled qualifications. This PR adds those explicit policies while preserving historical defaults, receipt identities and verified-evidence requirements.

Reconciled with merged PR136/main `aa59e0440963e09e66784baf53d285c1fe13b36d` by merge commit `d5b9285caadd490269af2c8bd6b7fbbbfee8d72b`, now published. The merge preserves configurable service selection and worker-v2 migration/recovery checks. The migration stopped-service guard now targets the selected unit, with a full named-service host-transition regression. No history rewrite or production guard relaxation.

Validation: 20 isolated race-enabled cutover regression repetitions and full `make verify` PASSED/0 at exact d5b9285c, request `e4321a7f4415f12b7171bf6f80fbace1b3883b5b7cdf775784162c6d45179ff0`, plan digest `786d2d85d357f71474460e4afcdb214c7458d7090cadd8ff2d26a03f993e547e`. Trusted receipt reader and actual source bundle/log independently verified; log20,926bytes SHA256 `ce4b07c2c78578789f078c4fe9fee7e5b14def687db6f53252e3862c47e253bc`. Source was fast-forward published through the receipt-gated trusted publisher. Clock checks passed before/after.

GitHub App attestation for this head remains pending the PR132 route ruling on org issue717: PR132 is outside the four named R8 bootstrap items. No additional bootstrap authority has been installed or inferred. Independent review is required; prior dismissed reviews do not approve this head. DuckTyper protection cutover and live worker/controller acceptance remain separate outstanding work.

Complete downloadable flat source/reconciliation evidence is linked on https://github.com/rodriveracom/org-zeroemployeeorg/issues/717 .
