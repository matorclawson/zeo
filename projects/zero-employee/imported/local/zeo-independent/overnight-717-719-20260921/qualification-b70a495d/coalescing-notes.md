# Queued review coalescing

Head b70a495d69e3c862cf4088e56012558323437ca5 adds immutable supersession of untouched queued admissions in the same policy and ownership lane. Current replacement observation, exact source, packet, session, binding and ownership are validated under the canonical locks. Historical evidence for the previous admission confers no new authority.

Fresh supersession requires both attempts to be absent, including execution, call-intent and occupancy evidence. Active, terminal, partial and unknown work remain reconciliation obligations. Concurrent identical decisions replay the original timestamp; no attempt, job, resource charge, provider call or cancellation is created. Queue-to-attempt claims reject any supersession marker, including partial evidence. Surviving supersession evidence prevents observation sequence reset after storage loss.

The bounded occupancy inventory refuses corruption and over-capacity rather than skipping records. Its 4096-record cap is not long-term archival. Tests cover eight concurrent stores, unchanged prior admission bytes, replacement claim and decision replay, and active/partial/orphan/stale/corrupt evidence refusal.

The first qualification of ffe875d1 failed because the test fixture changed Input.HeadSHA without changing Sources[0].RevisionSHA. Exact source validation correctly refused it. b70a495d deep-copies that source view and sets the matching revision; no production guard was weakened. The failed receipt, output and full guest archive were retained and the terminal job retired before this fresh full qualification.

The complete isolated qualification PASSED and its signed receipt, source and output were independently verified. The focused coalescing tests, full race gate and make verify passed. This API still needs a production observer and queue service caller. Project budgets, explicit retry generations, worker custody/capacity, panels, costs, author-fix loops and the wider #717/#719 implementation and operational acceptance remain open.

Budget integration research: existing lifecycle staffing-resource transactions provide atomic job admission and logical accounting. Existing review effect and slot limits are per grant, not shared project budgets. Token/time budgets need canonical project scope and explicit settlement. Unknown calls cannot return budget merely because a worker disappears; existing memory/context/device reclamation must not silently reclaim irreversible usage. No budget code or defaults were added during this qualification.

Source references at this exact head: internal/organization/review_queue_supersession.go:40 (bounded absence proof), :93 (supersession); internal/organization/review_queue_claim.go:101 and review_queue.go:101 (shared absence checks); internal/organization/review_observation.go:136 (retained-history loss fence); review_queue_supersession_test.go:50, :94, :161 (concurrency/refusal/history fixtures).
