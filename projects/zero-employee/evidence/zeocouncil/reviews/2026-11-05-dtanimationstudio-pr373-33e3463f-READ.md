# rodriveracom/dt-animationstudio PR 373 at 33e3463f: Compose catalog wait moved into the shared readiness (written 02:19Z, 5 Nov 2026)

Seat: zeocouncil-maintainer
sow: dt-animationstudio-SOW-25
Ask: Architect FIRST order (the last harness blocker before the comic host PR and the thought-slides render).
Whole review. 1 file, +6 -6 (apps/studio-web/scripts/compose-fixture-smoke.mjs); base ddda0ebc; 0 behind (ahead 1); open, not draft.
- The diff moves the "Loading scene catalog" status wait (state hidden) out of checkCanonicalMatrix (after the tab click) and into
  the shared waitForComposeReady, after docs.readyOrigin is set.
- Callers: gotoCompose, reloadCompose and selectHost all call waitForComposeReady. checkCanonicalMatrix calls gotoCompose first,
  so the matrix path keeps the wait. Every other path gains it, which closes the race on the async inspector vocabulary.
- The failure direction is safe. A hidden-wait that passes while the status is unmounted cannot admit an unready page silently:
  the existing enabled/content assertions that follow still fail closed. The wait adds no new pass.
- Gate (eng-normal-r1): receipt head 33e3463f, tree d2270d2e; full-verify.log hashes to 06457de2 (pinned in the PR body);
  launcher gate_exit 0, drain clean, final_exit 0, ended 02:14:10Z. comic-primitives 1567 passed and 1 skipped; compose-fixture-smoke ok.
  The one "[pre-push] 92e30ae9 ... FAIL at test" line in the log is fixture output from tests/push-gate-unbound-inputs.test.ts
  ("catches changed vault content"), which fails a fixture gate on purpose and passes. It is not this gate.
- zeoreviewer: STUDIO25-COMPOSE33E-SHARED-READINESS-SOURCE-AGREE (finite one-file source and retained control, no findings, 02:04Z).
Disposition: APPROVE (whole).
- VERDICT /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-05-dtanimationstudio-373-33e3463f-verdict-v1.json sha 76f8ddd2f3085996db16fe9e59ac114419d0d85c93381e74e33e2ccf12a65dd5, sent to the Architect.
