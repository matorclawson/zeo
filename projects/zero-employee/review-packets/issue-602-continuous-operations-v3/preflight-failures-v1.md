# Preflight and falsification record

Created2026-09-09. These are intermediate results, not the final gate.

1. The first new lifecycle test run failed four exhaustion cases. Recovery initially returned the first matching durable sample, but a subsequent Ingest published a later timestamp. Raw failed output is embedded separately. The repair uses one earliest-matching observation helper for both recovery and metric publication.
2. The first full affected-package race run passed lifecycle but the service count fixture failed autonomy.isolation_not_enforced. The fixture supplied one isolation evidence reference; the real contract requires at least four. The fixture was corrected to four explicitly test-only references. This was a fixture error, not a weakened admission guard. The corrected operations test passed.
3. A recon command referred to nonexistent rotation_controller.go; it returned failure and subsequent chained reads did not run. Discovery located rotation.go. An optional grep with no matches similarly stopped its chained reads; those needed reads were rerun by exact known paths. Neither output was treated as behavioral evidence.

Final source attribution, uncached full gate, final GitHub checks and isolated daemon receipts are separate sections. Existing org CI uses an old released CLI per-file workflow with a15-minute timeout; local corpus gates and authored-file validation are reported separately, without claiming that workflow succeeds.
