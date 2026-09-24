# Qualification readiness: b6907529

PREPARED, NOT RUN. Candidate b6907529bbd158e9e25391b1154edc012465bec8 supersedes the prepared-only 9fbc4694 candidate. PRIMARY remains qualified/published 71ee022f571069bfb5dd20339ffdb3652b06dba2; no newer receipt exists.

Plan ci-review-b6907529-v1 preserves every qualified gate and the added scheduling/observation/queue/expiry focused tests. TestReviewQueue also selects the new claim tests. Plan file SHA-256 dcce405495a021737e84e368f112e16d093fdb96f16502932eceda54f7421a96 is not the CLI-installed plan digest. Source delta SHA-256 4ba75e16920718394289a5fb60fda990d612b5c536c0e1a06ffed29b41664446.

Additional implementation: BeginQueuedReviewAttempt validates latest reservation, exact complete OPEN observation, private retained source/admission bytes, current packet/session/binding, then uses the existing exclusive attempt writer under the SAME canonical binding and ownership locks. No unlocked read-to-write interval. Missing attempt plus ANY retained execution/call-intent record refuses reconstruction, including partial evidence. Existing attempt returns EXISTING for reconciliation, not rerun permission. No jobs, resources, occupancy events, grants or model calls are created by this API.

Prepared tests: eight competing Stores produce exactly one CLAIMED and seven EXISTING results referencing identical attempt bytes; stale read, missing source/admission, altered admission, and partial execution/call-intent evidence refuse without repair or new attempt. These tests have not run. gofmt and git diff --check passed.

Limitations: no production service caller yet; direct BeginReviewAttempt remains available for the existing static protected-source flow. Full queue dispatch, durable queued-only coalescing, budgets, retry generations, provider observer, and the broader #717/#719 acceptance remain incomplete. This is a claim primitive, not the complete scheduler or production containment.

Do not install/prepare/run until fresh host capacity >=3145728 KiB plus guest capacity, clock/capability, idle venue and binary/image pin checks pass. Current host check fails (host-capacity.txt). Then verify clean PRIMARY and fast-forward to the exact candidate before plan registration. Follow existing full zeoci qualification, terminal evidence archive, retirement and receipt-bound publisher workflow. No predecessor receipt reuse, host candidate execution, evidence deletion or new venue authority.
