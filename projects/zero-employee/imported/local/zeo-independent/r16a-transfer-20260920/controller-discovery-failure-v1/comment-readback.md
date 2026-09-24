**Act7 bootstrapped by the operator, then controller parked with `ci.github_source_observation_changed`. Worker v3 remains ENABLED; fresh readiness still passes. ATTEST-09 not reached.**

[Flat controller failure, GitHub observations, worker readbacks and complete relevant source](https://github.com/rodriveracom/org-zeroemployeeorg/releases/download/issue-717-elders-review-20260919-v2/issue-717-controller-discovery-hold-v1.md) —252965bytes, SHA256 `e810ddf3bb0ea56104e012d4b3b68ed6bb648b6985efa52c873b818f3b46d806`; downloaded and byte-compared.

- `controller.stdout`, `controller-launchd.txt`, `held.json`: BLOCKED reason persisted, launchd not running/exit0. No401/authfailure observed, no App check claimed. Operator bootstrap evidence included from controller-preflight-4100930997.
- `pr132.json`, `main-ref.json`: PR132's58d06c7a has base6f26535b, matching main. `pr131.json`: admitted open/non-draft PR131 (profrod-principal, principal/sow43-delivery-20260916) reports old basedf65a6c7. These are independent contributor reads, not retained App response bytes; identifying131 as the precise App-observed offending candidate is an inference.
- `server_lifecycle.go:214-246`: one admitted PR's mismatched base aborts **all** discovery at230-231, before validPR132/main candidates are processed. `server_trigger.go:38`: explicit `request --pull 132` invokes the same full discovery, so it cannot bypass this hold. No futile request/trigger claim issued.
- Fresh `readiness-1707749820/*`: v3 worker ENABLED, agent4 freshheartbeat/unpaused, real pipeline47/workflow118 and gate logs, positive capacity. No worker restart.

**Requested ruling:** qualify the narrow runtime correction that reports a stale candidate as a per-candidate BLOCKED result while allowing valid candidates to proceed; for explicit --pull requests, unrelated PRs should not be prerequisites. Preserve exact source/head/base checks before dispatch/publication, and fail closed on transport/auth errors. Tests should prove stale131+valid132+main isolation and refusal of a stale requested PR. Proposal only—not implemented/admitted. Alternatively identify an existing admitted route or authorized PR131-owner reconciliation.

No changes to PR131, policy scope, controller held record, rulesets, credentials or DuckTyper. No manual App publication, merge or bootstrap revocation. Supported lifecycle retry and operator restart follow root-cause resolution; no blind replay. Standing expiry2026-10-20T16:18:36Z; five-bootstrap deadline2026-10-03T00:00:00Z retained. SOW01 not shipped.

