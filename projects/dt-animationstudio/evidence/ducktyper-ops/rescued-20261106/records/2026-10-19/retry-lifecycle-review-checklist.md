---
sow: ducktyper-ops-SOW-1
subject: Review checklist for DuckTyper's retry-lifecycle PR (failure/recovery boundary)
status: ready to apply when the draft PR exists; no implementation of mine
base: dt-animationstudio main e787160d, packages/zeo-creator-adapter/src/intake.ts claimExternalAuthoring
---

Apply to the draft. Each item: PASS only with a test or a read of the exact lines.

1. Half-state after a crash. Kill between the close receipt write and the rename of the active claim. Re-run: the claim must stay NON-retryable (or the close must resume to completion). A retryable half-state is a FAIL.
2. Order of writes. The terminal record is written with wx before the claim is moved; a second close of the same attempt must fail, never overwrite.
3. Concurrent close. Two closers on one attempt: exactly one succeeds, history bytes unchanged.
4. Concurrent claim. Two claimers after a failed close: exactly one gets attempt N+1.
5. Legacy retained claim (no attempt number). Story A attempt 1 and the attempt3 setup refusal left claims of this shape. Migration must be explicit and verify terminal state from the receipts (provider request/response files, handoff manifest sha 406c1243...). Silent retirement is a FAIL.
6. Provenance. The close binds output dir, intake, production and receipt digests; a caller-supplied outcome alone must not close a claim.
7. Completed is final. A completed attempt cannot reopen; no flag bypasses it.
8. Costs. The next attempt's report carries prior attempt USD (story A: 0.0152825, 3 calls, 125,423 in / 9,134 out tokens) so my cap arithmetic stays whole.
9. Scope. No guard, registry map, selection record or model-call path changed; no new default provider; same-registry only, no empty-registry workaround, no deleted receipts.
10. Mutation proof in the PR body: list the failing test for each mutation (ignore active claim; reopen completed; delete instead of keep; reuse attempt number; close with no claim; claim keyed without briefDigest).
11. Consumer proof, beyond unit tests: a dry run of `dt producer author --json` without --write passes, and the migration step is shown on a COPY of the story A registry, never the original.

My reference tests: records/2026-10-19/retry-lifecycle-acceptance-tests/ (sha256 6d0b4f48...15b3d), not run.
