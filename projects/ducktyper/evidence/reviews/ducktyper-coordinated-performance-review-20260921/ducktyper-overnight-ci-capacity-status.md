# Overnight CI status and admission capacity

Snapshot: 2026-09-21T04:45:32.140142+00:00

Main remains 6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606 (merged approved PR168), with trusted pipeline48 success. No new overnight PR has been merged.

| PR | Scope | Hosted qualification | Independent review |
|---|---|---|---|
| 169 | npm transport retries | trusted success, pipeline49 | required |
| 170 | captured-trace index | trusted success, pipeline50 | required |
| 171 | walking/contact study and midpoint opt-in | trusted success, pipeline51 | required |
| 172 | correct frame-ratio label | trusted success, pipeline52 | required |
| 173 | contract-window inspection frames | queued/running, pipeline53 | required |
| 174 | batch PNG decoding | queued/running, pipeline54 | required |
| 175 | moving-support measurement/study (includes170) | blocked before admission, pipeline55 | required |

PR175 is blocked by `ci.server_source_capacity_refused`. The installed policy allows 4 GiB active source storage and reserves 1 GiB before another admission. The active request set contains only current main48 and PR169–174, about 3.38 billion bytes total. There are no obsolete requests left in that active set to retire. No active request was archived and no quota, verifier or approval requirement was changed. PR175's local gates, clean movie, 15 findings, complete diff and browser evidence are already in its separate flat review. This local evidence is not substituted for hosted qualification.

Earlier completed/superseded history was moved to retained archives with byte-count/SHA256 manifests, not deleted. The last two archives preserve failed/unqualified PR168 pipelines45/46 and merged PR153 terminal pipelines7/9; absent trusted receipts are explicitly recorded as absent. Retention is through 2026-12-22. Those records no longer supply a candidate's current qualification. Main/active-PR records remain in place.

Normal independent review and protected merges will allow superseded records to retire as the current main advances. PR170 is an explicit parent dependency of PR175. The local combined candidate has passed 51 focused tests and full verification; its production/repair evidence is being filed separately. None of that replaces independent review of the pinned heads.

Each individual PR's complete flat Markdown packet is linked in issue721. Exact status identifiers follow so the elders can inspect this snapshot without local files.

```json
{
  "at": "2026-09-21T04:45:32.140142+00:00",
  "candidates": [
    {
      "pull": 175,
      "head": "9fd15745515f81790c832325ab9cbdfa5a28aa9f",
      "pipeline": 55,
      "controller_state": "BLOCKED",
      "reason": "ci.server_source_capacity_refused",
      "request_id": null,
      "github_trusted": [
        {
          "name": "ci/zeo/ducktyper",
          "status": "completed",
          "conclusion": "action_required"
        }
      ]
    },
    {
      "pull": 174,
      "head": "027e77da288830437e8135a1b243b2dcdf9af654",
      "pipeline": 54,
      "controller_state": "WAITING",
      "reason": "ci.server_execution_pending",
      "request_id": "f4ac7055d4d95d1b6a25c2040bd2737d7ce3935ca6f490bfedf952ea5e574da8",
      "github_trusted": [
        {
          "name": "ci/zeo/ducktyper",
          "status": "in_progress",
          "conclusion": null
        }
      ]
    },
    {
      "pull": 173,
      "head": "ec6790056732a5752123bf437fbd8e0dcc161367",
      "pipeline": 53,
      "controller_state": "WAITING",
      "reason": "ci.server_execution_pending",
      "request_id": "96aba001add428c35c8f3c0549b9e9b9517f89faa66301b294fb3194c75ddfbf",
      "github_trusted": [
        {
          "name": "ci/zeo/ducktyper",
          "status": "in_progress",
          "conclusion": null
        }
      ]
    },
    {
      "pull": 172,
      "head": "de01b92d210c325c1d6322104ff3fbe4db068bf7",
      "pipeline": 52,
      "controller_state": "PASSED",
      "reason": null,
      "request_id": "abdfd0b5203452867bf8a32bcf181f68d6892c322b247574ea3397ea384b84d5",
      "github_trusted": [
        {
          "name": "ci/zeo/ducktyper",
          "status": "completed",
          "conclusion": "success"
        }
      ]
    },
    {
      "pull": 171,
      "head": "5aadfd74b027b3be2346fd40464b5361b5204922",
      "pipeline": 51,
      "controller_state": "PASSED",
      "reason": null,
      "request_id": "497110e97106f598b88e6042f22b97a0e5728c3bfffdab23073542e6647cccd6",
      "github_trusted": [
        {
          "name": "ci/zeo/ducktyper",
          "status": "completed",
          "conclusion": "success"
        }
      ]
    },
    {
      "pull": 170,
      "head": "f6ed705fe06e4cac28f93eb4d0579464fde96c1c",
      "pipeline": 50,
      "controller_state": "PASSED",
      "reason": null,
      "request_id": "ba8d2931501104a2156736f3302e44eccb617bc00f20350be82f86869c6c9672",
      "github_trusted": [
        {
          "name": "ci/zeo/ducktyper",
          "status": "completed",
          "conclusion": "success"
        }
      ]
    },
    {
      "pull": 169,
      "head": "9c20fda557343bb9946c9be7a5ca33a67d562e71",
      "pipeline": 49,
      "controller_state": "PASSED",
      "reason": null,
      "request_id": "b126c518930b2415e22e8bd008a32594c51e1db88acd3eb0f2c74762b039d032",
      "github_trusted": [
        {
          "name": "ci/zeo/ducktyper",
          "status": "completed",
          "conclusion": "success"
        }
      ]
    },
    {
      "pull": 0,
      "head": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
      "pipeline": 48,
      "controller_state": "PASSED",
      "reason": null,
      "request_id": "48a3ce6f68b927c8b09c6eaad737ab9b6fe83aa516232353389a4d4b5db8d683",
      "github_trusted": [
        {
          "name": "ci/zeo/ducktyper",
          "status": "completed",
          "conclusion": "success"
        }
      ]
    }
  ]
}
```
