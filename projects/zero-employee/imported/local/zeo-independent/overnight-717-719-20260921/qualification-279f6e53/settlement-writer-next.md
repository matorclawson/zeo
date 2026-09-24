# Usage-only writer next implementation

Current reader code is implemented and undergoing qualification; no settlement writer yet.

ReadReviewRequest uses immutable readAnalysisWork records and no organization mutation locks. A usage-only writer can call ReviewUsage under the lifecycle admission lock without inverting binding/ownership lock order. It must still authenticate a separately admitted settlement policy; historical readability is not authority.

Concrete next slice:
- Add optional protected token-settlement policy to the grant's ReviewProjectBudget: explicit policy ID, settlement principal, separate expiry, and fixed provider-total evidence contract. Absence means no settlement authority. No default principal or expiry. Actor revocation does not revoke this separate scope; policy expiry still refuses, including replay. Runtime source provisioning APIs only; no live grant provisioning or actor route.
- Add separately typed settlement receipt/observation to EvidenceState with omitempty compatibility for old aggregates. Keep jobs, their revision/admission/execution/ownership/result and outbox byte-for-byte unchanged. Do not bypass AccountingClosed in generic transaction writer.
- Under admission lock re-read protected grant, closed job and strict ReviewUsage proof. For provider-total settlement require present provider input/output/total, consistent sum and explicit agreement with measured input. Missing/ambiguous telemetry stays held and cannot authorize a refund. Observed overrun must be charged in full (existing arithmetic exposes Breached); do not cap actual consumption at reservation.
- Apply existing OBSERVE_COVERED and authenticated final release of exact known unused token reservation in one aggregate commit. Leave whole-job time reserved: generation elapsed is not whole-job cost. A one-job settlement identity prevents double charging across duplicate/resumed calls; exact repeated evidence/policy returns original receipt and timestamp. Different evidence under the same identity refuses.
- Preserve all historical postings. Enforce aggregate growth/recovery-space bounds and atomicJSON rename+fsync durability. Add before/after-commit interruption seams and independent Store concurrency tests.
- Explicit correction lineage remains a subsequent requirement; do not call the entire A10 complete after initial token settlement. External/provider corrections need new attributable immutable evidence, not overwriting generation records. Monetary pricing, panel/synthesis/retry integration and full-job terminal duration also remain.
- Tests: no policy, actor/worker/wrong principal, expired policy, valid independently authorized settlement after actor revoke, exact duplicate/reopen/concurrent calls, source/measurement/result changes, unknown and explicit zero, overrun/Breached, original job/outbox unchanged, all prior receipts/postings preserved, lost response recovery and retained time balance.

No source implementation of this writer/policy has been added yet. No production defaults or operational grants have been changed.
