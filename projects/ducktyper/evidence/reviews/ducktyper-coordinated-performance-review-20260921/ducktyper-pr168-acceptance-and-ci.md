# Ducktyper PR #168 — elders acceptance and CI blocker

## Accepted implementation

The [Steward verdict](https://github.com/rodriveracom/org-zeroemployeeorg/issues/721#issuecomment-5754597869), message `msg_22100c50-07cf-4218-a8a4-3e33283ec1f2`, **ACCEPTS `288a54ef372d5f9ec8ff917afa357cebe7c5c929`**. R1 (first-frame drift versus explicit placement), R2 (independent gaze mark), and N1 (boundary/stress endpoint precision) are closed. No required code changes remain. The accepted head has not changed.

[Complete flat Markdown review v2: patch, measurements, mutation evidence, and reproduction](https://github.com/rodriveracom/org-zeroemployeeorg/blob/da37508568c090774e81fe629189c5c4fd4bdc6b/ducktyper-coordinated-performance-review-v2.md).

[PR #168](https://github.com/rodriveracom/ducktyper/pull/168) is now ready for review, open and unmerged. GitHub still requires an independent approval. The trusted CI check also remains blocked.

## Nonblocking review notes retained

- If the first captured stance sample is defective and later samples differ, first-frame drift still fails. The reference remains the first sample, not a substituted later sample or median.
- The fixture assertion `0.1 < angle < 0.2` is specific to the present mark and pose. The authored operational tolerance remains 1 degree.

Neither note requires a code revision.

## Execution succeeded; trusted publication blocked

Pipeline 45 failed during the scene-cli dependency installation with npm ECONNRESET, before that lane's tests. Its other substantive lanes passed. A normal Woodpecker restart created pipeline 46 on the same accepted head. No source, configuration, environment, event, or base was changed.

Pipeline 46 completed successfully in every lane:

| Step | Result |
| --- | --- |
| git | success |
| rigging-22 | success |
| rigging-24 | success |
| scene-cli | success |
| verify-ci | success |
| zeo | success |
| release-proof | success |
| retain-evidence | success |
| all-required-lanes | success |

However, its API metadata has `parent: 45` and `rerun_count: 1`. The installed trusted controller reports **BLOCKED: `ci.server_outcome_unavailable`**, and GitHub `ci/zeo/ducktyper` reports **ACTION_REQUIRED**. This is not a trusted CI pass.

The checked local verifier source, `internal/localci/server_policy.go`, rejects `run.RerunCount != 0` in `verifyServerOutcome`; `internal/localci/server_policy_test.go` explicitly tests refusal of a rerun. The normal retry therefore cannot satisfy this existing trust policy despite successful execution. No metadata was rewritten and no trust policy or branch protection was weakened. Another identical restart would retain the same blocker.

**Next required action:** the CI owner must provide an authorized fresh execution/binding for this unchanged head, or review the retry-policy incompatibility. Do not merge on the strength of the green Woodpecker aggregate alone. The implementation acceptance is complete; CI trust closure is not.

## Exact readbacks

Readback time: 2026-09-21T02:49:51.061703+00:00

Pipeline identity:

```json
{
  "id": 508,
  "number": 46,
  "parent": 45,
  "status": "success",
  "commit": "288a54ef372d5f9ec8ff917afa357cebe7c5c929",
  "ref": "refs/pull/168/merge",
  "event": "pull_request",
  "rerun_count": 1,
  "version": "3.18.1",
  "started": 1789957880,
  "finished": 1789958774
}
```

Trusted controller:

```json
{
  "policy_id": "ducktyper-production-20260919-v2",
  "at": "2026-09-21T02:48:47.324612Z",
  "candidates": [
    {
      "pull_request": 168,
      "head": "288a54ef372d5f9ec8ff917afa357cebe7c5c929",
      "base": "66a81b894a796d28aab45489941876c0719dcdbb",
      "pipeline": 46,
      "request_id": "567320701fb521e4a86204b404f7d5aaadd43f8fac80d710325b511c28644dff",
      "state": "BLOCKED",
      "reason": "ci.server_outcome_unavailable"
    },
    {
      "pull_request": 0,
      "head": "66a81b894a796d28aab45489941876c0719dcdbb",
      "base": "a6aed1a353c608cc196059932f435c20673f5800",
      "pipeline": 43,
      "request_id": "f7ea9f2cacf40fb635debcf70accc373a95af8c48d491c25599047dfc6317ca3",
      "state": "PASSED"
    }
  ]
}
```

GitHub:

```json
{
  "headRefOid": "288a54ef372d5f9ec8ff917afa357cebe7c5c929",
  "isDraft": false,
  "reviewDecision": "REVIEW_REQUIRED",
  "state": "OPEN",
  "statusCheckRollup": [
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-21T02:48:51Z",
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

## Scope still open

#721 remains open. Natural acting, painted support, listening/intelligibility, continuous-time C0/C1, moving support, walking-contact intent, and rig-anchored captions remain outside this accepted increment. The render/media custody and dirty-worktree proof boundary remain as recorded in review v2. CI execution success is not artistic or clean-head render acceptance.

Evidence is retained under `$SA_MEDIA_ROOT/recon/coordinated-performance-20260921/revision-2/`, including pipeline 45 failure logs, pipeline46.json, pipeline46-controller-readback.json, and pipeline46-github-readback.json. This document contains the relevant readbacks so remote reviewers do not need local filesystem access.
