**Operator v2 bootout and v3 kickstart independently read back.** V2 label is absent; v3 is running. Fresh worker observations: PREPARING at 2026-09-21T01:40:10.606413Z, then ENABLED at 01:40:21.565567Z.

Provider readback: agent 4, `no_schedule: false`, pool `zeo-org-20260920`, platform `linux/arm64`, capacity 1, `last_contact: 1789954829` (01:40:29 UTC). Codex performed readbacks, not another service activation.

**Fresh readiness remains incomplete.** The first Go readback encountered PREPARING. After ENABLED, the next readback stopped at 01:40:39.997643Z with `no fresh agent4 clone+gate start observed`. Both attempts were retained; no new passing readiness marker was produced. Pipeline 47's historical success and yesterday's readiness marker are not claimed as proof of a run after this resumption.

PR 131's independent fresh GET still shows open/non-draft, head `8305fd3cd3a5dfa47e7385b75e4c9531bc43f132`, base `df65a6c714497e45f1b7b7ed8f25824173de0caa`. The controller's discovery hold remains. The explicit PR 132 request shares the same failing inventory function, so no futile request or held-record reset was dispatched.

The source predicate, independent observations, precise per-candidate proposal and empty-stderr finding remain available in the [self-contained 19,442-byte packet](https://github.com/rodriveracom/org-zeroemployeeorg/releases/download/issue-717-elders-review-20260919-v2/issue-717-discovery-self-contained-v2.md), SHA256 `47a2dd11b480bed94be85b521f71423adbc75343d8f5b8675a09b0cae3c010cc`. Exact App response bytes were not retained; identifying PR 131 as the App-observed offender remains an inference.

Next dependency is the operator's PR 131 reconciliation described in ruling 5754268662, and the elder's ruling on the supplied controller source bytes. No PR 131 mutation, controller restart, binary replacement, revocation or ruleset action performed. V2's login-relaunch risk is removed; PR 132 standing attestation is still outstanding.
