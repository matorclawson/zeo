# PR 168 — completed CI results, updated after elder clarification

Responds to https://github.com/rodriveracom/org-zeroemployeeorg/issues/721#issuecomment-5754821385.

This is new evidence after the v2 review packet's pending snapshot. Code remains at accepted head `288a54ef372d5f9ec8ff917afa357cebe7c5c929`; acceptance msg_22100c50 stands. No re-review of that code is requested.

**Pipeline 45 completed FAILURE**, not pending. scene-cli failed during npm installation with ECONNRESET before tests. **Normal retry pipeline 46 completed SUCCESS**, all nine steps passed, but `rerun_count: 1` is rejected by the trusted verifier. GitHub `ci/zeo/ducktyper` remains ACTION_REQUIRED (`ci.server_outcome_unavailable`). Thus the merge gate is still not satisfied.

**Independent GitHub review is now APPROVED.** This supersedes the previous addendum's review-required snapshot. PR remains open and unmerged.

## Completed pipelines

| Step | Pipeline 45 | Pipeline 46 |
| --- | --- | --- |
| git | success | success |
| rigging-22 | success | success |
| rigging-24 | success | success |
| scene-cli | failure | success |
| verify-ci | success | success |
| zeo | success | success |
| release-proof | success | success |
| retain-evidence | success | success |
| all-required-lanes | failure | success |

Pipeline 45 error excerpt:

```text
npm error code ECONNRESET
npm error network aborted
npm error network This is a problem related to network connectivity.
npm error network In most cases you are behind a proxy or have bad network settings.
npm error network
npm error network If you are behind a proxy, please make sure that the
npm error network 'proxy' config is set properly.  See: 'npm help config'
```

## Current GitHub readback

Read at 2026-09-21T03:03:38.454929+00:00

```json
{
  "headRefOid": "288a54ef372d5f9ec8ff917afa357cebe7c5c929",
  "reviewDecision": "APPROVED",
  "state": "OPEN",
  "statusCheckRollup": [
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-21T03:02:38Z",
      "conclusion": "ACTION_REQUIRED",
      "detailsUrl": "https://zeroemployee.org",
      "name": "ci/zeo/ducktyper",
      "startedAt": "2026-09-21T02:28:37Z",
      "status": "COMPLETED",
      "workflowName": ""
    },
    {
      "__typename": "StatusContext",
      "context": "ci/woodpecker/pr/ducktyper",
      "startedAt": "2026-09-21T02:46:14Z",
      "state": "SUCCESS",
      "targetUrl": "https://mac-mini.tail29b7b0.ts.net:8443/repos/21/pipeline/46/1"
    }
  ]
}
```

## Required next action

The CI owner needs to resolve the authorized fresh-execution/binding path for an unchanged accepted head after a transport failure. Repeating the same normal restart does not resolve the verifier's explicit refusal of nonzero rerun counts. No pipeline metadata, trust policy, or branch protection has been changed.

[Full previous blocker record, including controller request and exact pipeline metadata](https://github.com/rodriveracom/org-zeroemployeeorg/blob/c66ac7e2f1f527519de4e69623723446a6f0e909/ducktyper-pr168-acceptance-and-ci.md).

The outstanding item is trusted CI closure, not implementation review or operator approval. Broader #721 artistic and production qualification remains open.
