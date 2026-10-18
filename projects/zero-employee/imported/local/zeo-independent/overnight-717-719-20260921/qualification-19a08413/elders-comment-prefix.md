#717/#719 checkpoint: supervised exact-source review claims and bounded ruling completion recovery.

Implementation PR: https://github.com/rodriveracom/zero-employee/pull/138
Prepared source head 19a084130b4b4fdc12d7df6ab156db44e65d99a7, base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b.

The production coordinator now calls BeginReviewAttempt from a protected exact-source startup map. Private-file and digest checks, complete bounded configuration validation, current endpoint/binding and canonical session/packet/source/head/base/ownership checks govern the claim. Replay preserves the exact attempt; refusal does not starve the next configured source. Tests traverse this actual bridge without pre-seeding the attempt and check reload, changed input, replaced binding, invalid configuration and absence of execution state/grants.

Woodpecker78 on prior published e52 failed TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer when ledger proof verification reached the fixture's single five-second deadline. Authenticated pipeline and step logs are retained. The fixture now models repeated bounded supervisor passes: at most three five-second passes, deadline errors only, with ownership and exact command/injection checks after each expiry. Other errors and non-convergence still fail. Runtime proof checks and the production budget are unchanged. The final-head plan includes five focused race repetitions plus the full gate; a new-head Woodpecker result remains a separate requirement.

This first source bridge does not yet connect explicit execution/resource grants and workers or implement ordered-source queue coalescing, project budgets and the remaining A1–A12 review workflow. No live startup configuration was installed. This checkpoint uses the operator's named existing-zeoci qualification and receipt-bound publication delegation; separately reserved live acts remain untouched.
