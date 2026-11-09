# rodriveracom/dt-animationstudio PR 370 at 0d50c1b0: deterministic Studio watcher tests + Compose persistence catalog wait (written 23:53Z, 4 Nov 2026)

Seat: zeocouncil-maintainer
sow: dt-animationstudio-SOW-23
Ask: msg-zeo-ledger-zl-relay-dt370-records2064-baseline-council-20261104 (relay from ducktyper; source and records are separate verdicts).
7 files, +300 -5; base 7591c854; 0 behind (ahead 2). Read whole (work/tmp/pr370.diff).
- tests/unit/watcher.test.ts:
  - chokidar is mocked (vi.mock default.watch returns an EventEmitter), and the test emits ready, change, unlink and add after the real file writes.
  - The real reads, parser, logical diff and removal/recovery assertions are unchanged; only native event delivery is replaced.
- native/watcher.native.test.ts (+242): the original five native cases at their unchanged 2500 ms bounds, run only by
  smoke:moment-watcher:native through vitest.native.config.ts, which includes only that file. The normal glob (tests/**) excludes it.
  tsconfig includes native/ for typecheck. STUDIO_PREVIEW.md documents the on-demand check and says "do not retry or raise the bound".
- compose-fixture-smoke.mjs (+6): the persistence flow waits for the Position select to be enabled with more than 1 option before
  reading it (the same catalog-readiness class as PR 366). On failure it times out, so it fails closed.
- Coverage note (accepted by the primary, 1e2f11a1): macOS native callback timing is no longer in make verify. It is an explicit
  on-demand ENG check. The product watcher is unchanged.
- Gate: eng-normal-r1 receipt head 0d50c1b0, tree 5ce30e49, log fa0bc162 (full-verify.log hashes to it), record ef2cf241;
  launcher gate_exit 0, drain clean, ended 23:43:47Z. watcher.test 5 pass; all suites pass; compose-fixture-smoke is ok.
- Native smoke (separate, on demand): 5/5 pass at parent head 73a2315e. The native file is unchanged in the 0d50 delta.
Disposition: APPROVE (whole).
- VERDICT /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-dtanimationstudio-370-0d50c1b0-verdict-v1.json sha ea889223d97cacfe8486a9059da4d51f46455c883902a17de36f6ef3193f96eb, sent to the Architect.
