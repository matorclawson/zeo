#719 A1/A6 source audit while the integrated ledger gate runs

The work-ledger checkpoint does not complete review attempt orchestration.
Concrete current evidence:
- internal/organization/review_attempt.go:42: BeginReviewAttempt derives an attempt
  ID from review input key and generation; it validates exact source request and
  retained admission under canonical binding/ownership. An existing claim returns
  EXISTING and the old attempt rather than requesting execution. Supersession
  validates same repository/PR/role and same-input next generation or changed input.
- At internal/organization/review_attempt.go:111 the new attempt is immediately recorded with Occupancy ACTIVE. This primitive
  contains no queued-trigger replacement policy. A6's obsolete queued-work
  coalescing cannot be claimed from this claim deduplication alone.
- internal/lifecycle/review_generation.go:27 uses retained intent/result generation,
  exact request digest/model/profile checks, one call and output validation after
  retaining transport-valid bytes and usage. Truncation cannot grant another call.
- internal/lifecycle/review_generation_admission.go:17 holds current organization/
  runtime locks only through durable intent, validates worker profile/engine,
  endpoint/binding and deadline after lock waits, and writes organization call
  intent before the local callback. This is stronger than a stored finding alone,
  but does not by itself prove trigger scheduling or an end-to-end provider run.
- internal/lifecycle/review_admission.go:18 retains the organization execution owner
  before the local job/resource transaction. Existing job admission preserves the
  original execution deadline; it refuses changed identity. The check at review_admission.go:82 treats any retained call
  intent means spent/UNKNOWN and prevents reconstructed execution permission.

Remaining proof/implementation scope: identify the canonical trigger queue and
its exact-source coalescing policy; demonstrate changed head/base/policy while
older jobs are QUEUED, ACTIVE or UNKNOWN; retain active/unknown obligations and
historical findings while rejecting stale gate eligibility. Test concurrent
triggers and restart across admission/execution/publication with current source
readback. Neither this source inspection nor the ledger tests close A1/A6.
