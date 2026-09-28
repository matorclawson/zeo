# PR 168 — fresh execution and trusted CI closure

The [elders' direction](https://github.com/rodriveracom/org-zeroemployeeorg/issues/721#issuecomment-5754870808) is fulfilled: the installed controller issued a fresh execution on accepted head `288a54ef372d5f9ec8ff917afa357cebe7c5c929`, with `rerun_count: 0`. No empty commit, source change, restart-metadata rewrite, trust exception, or branch-protection change was used.

**Pipeline 47 passed all nine steps. The installed receipt verifier returned PASSED / exit 0, and GitHub ci/zeo/ducktyper is SUCCESS. Independent review is APPROVED.** PR #168 remains unmerged pending the operator's merge decision. Code acceptance msg_22100c50 remains bound to the same head.

This supersedes the prior CI-blocked snapshot. Pipeline 45 remains a recorded failure (npm ECONNRESET); pipeline 46 remains a successful execution refused by trust policy because it was a restart. Neither historical result was altered.

## Controller request

The installed command was `zeo ci server request --runtime-root <installed runtime> --policy ducktyper-production-20260919-v2 --pull 168 --generation pr168-fresh-20260921`, executed in the controller's established launchd service context. Direct shell invocation could not access its App secret; no credentials were exported or copied. The controller selected current source and base itself.

```json
{
  "number": 47,
  "commit": "288a54ef372d5f9ec8ff917afa357cebe7c5c929",
  "event": "manual",
  "ref": "refs/heads/codex/coordinated-performance",
  "rerun_count": 0,
  "status": "success",
  "started": 1789960269,
  "finished": 1789961091
}
```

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

## Verified runtime receipt

```json
{
  "schema": "zeo.ci-receipt/v1",
  "request": {
    "schema": "zeo.ci-request/v1",
    "id": "9f610a1eb30bab63beab768f42b1a31d489a7ec2cb392e1e54cd7c2f81feec15",
    "plan_id": "server-5abfe25ebe9d2dba1bdb072f41ef7e4ba061590a",
    "plan_digest": "15e1362b6e69482f369d81ab261474c415b2090786343561dea08d7e3d9495d5",
    "repository": "rodriveracom/ducktyper",
    "head_sha": "288a54ef372d5f9ec8ff917afa357cebe7c5c929",
    "base_sha": "66a81b894a796d28aab45489941876c0719dcdbb",
    "source_digest": "cd73d7624d15259352cf8969f44d1c4e3055068ff105d68cdbca51e5ab240455",
    "generation": "server",
    "created_at": "2026-09-21T03:16:42.807012Z"
  },
  "plan_digest": "15e1362b6e69482f369d81ab261474c415b2090786343561dea08d7e3d9495d5",
  "executor": "woodpecker-server-58eabdd189b03807ea270b291007ffba4f2022c7a13b9f17454be9ccfadc3474",
  "image": "sha256:ee5e17c893b6d6082101d1d15aceffa716eeb79d932800f6c2dfeb8bc2c1276f",
  "worker_sha256": "0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831",
  "state": "PASSED",
  "exit_code": 0,
  "started_at": "2026-09-21T03:25:54.687322Z",
  "completed_at": "2026-09-21T03:25:54.692117Z",
  "log_digest": "ac0ea17fb43f11dab140da2033badb2c12bc7b51612bc80be1be90ebf3752124",
  "log_bytes": 1015812,
  "signature": "nUYWwpJoGqzqzmrnkQaC+gww+rQoV27Xu8D2DusT3rkB+nVLob9jyK+2J1RWWfxvPB44uZrCbOwlDxrXY1kxAA=="
}
```

## GitHub readback

2026-09-21T03:26:26.821375+00:00

```json
{
  "headRefOid": "288a54ef372d5f9ec8ff917afa357cebe7c5c929",
  "reviewDecision": "APPROVED",
  "state": "OPEN",
  "statusCheckRollup": [
    {
      "__typename": "StatusContext",
      "context": "ci/woodpecker/manual/ducktyper",
      "startedAt": "2026-09-21T03:24:51Z",
      "state": "SUCCESS",
      "targetUrl": "https://mac-mini.tail29b7b0.ts.net:8443/repos/21/pipeline/47/1"
    },
    {
      "__typename": "StatusContext",
      "context": "ci/woodpecker/pr/ducktyper",
      "startedAt": "2026-09-21T02:46:14Z",
      "state": "SUCCESS",
      "targetUrl": "https://mac-mini.tail29b7b0.ts.net:8443/repos/21/pipeline/46/1"
    },
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-21T03:25:56Z",
      "conclusion": "SUCCESS",
      "detailsUrl": "https://github.com/rodriveracom/ducktyper/commit/288a54ef372d5f9ec8ff917afa357cebe7c5c929",
      "name": "ci/zeo/ducktyper",
      "startedAt": "2026-09-21T02:28:37Z",
      "status": "COMPLETED",
      "workflowName": ""
    }
  ]
}
```

## Retention and infrastructure follow-up

The controller initially refused source capacity. Two completed, superseded-head records were archived with every file retained and SHA-256 checked before and after the move. Current accepted-head and main records were kept active. The storage limit was not raised. The archive manifest below records custody and retention through 2026-12-22.

Repeated npm transport failures remain an infrastructure follow-up. `ci/run.sh` gives each job a separate npm cache (`$job/npm-cache`) and sets no fetch-retry options. The CI owner should evaluate the elders' ordered remedies: npm fetch retry budget, a persistent cache with prefer-offline, then a registry mirror. This successful run does not prove the transport problem fixed; none of those installation changes was slipped into the accepted head or its frozen execution.

```json
{
  "reason": "Pipeline47 fresh controller execution source capacity; archive completed superseded heads only, preserve all bytes and limits",
  "at": "2026-09-21T03:13:32.991928+00:00",
  "retain_until": "2026-12-22",
  "records": [
    {
      "id": "fa0020e6fd6a40c0ac9d9f7848526d3a6adfb63779c5a1bce62bd99919a61bd0",
      "request": {
        "schema": "zeo.ci-request/v1",
        "id": "fa0020e6fd6a40c0ac9d9f7848526d3a6adfb63779c5a1bce62bd99919a61bd0",
        "plan_id": "server-1824dce5b653f9a1d977f0ce80f095d5c2a99a88",
        "plan_digest": "2023410a0944d1c9d6f76aeb34b8aeaf05ce2a682fdb80474a1632fb502dd086",
        "repository": "rodriveracom/ducktyper",
        "head_sha": "a6aed1a353c608cc196059932f435c20673f5800",
        "base_sha": "674dcc867ea58e07372f88d95ec86db40e6c7084",
        "source_digest": "8879e384c8f1129298d4fd8bf567c58a8b06bfaee99df04342398fccb8ed1e1a",
        "generation": "server",
        "created_at": "2026-09-20T17:06:59.276399Z"
      },
      "recorded_receipt_state": "PASSED",
      "files": {
        "intent.json": {
          "bytes": 537,
          "sha256": "461c23d3dcb41f6ba32ac64ba8c9030113efb6c8cb68dc0e0409ec339043dc36"
        },
        "output.log": {
          "bytes": 1014233,
          "sha256": "8eb1a30c1b979a2d0e24581512205193a553545e0b22864e254d4b4c35691dfd"
        },
        "receipt.json": {
          "bytes": 1241,
          "sha256": "d0bf1b364a910014988ea66395fb2fb029644f3ad639793bb028eb156832be32"
        },
        "request.json": {
          "bytes": 537,
          "sha256": "461c23d3dcb41f6ba32ac64ba8c9030113efb6c8cb68dc0e0409ec339043dc36"
        },
        "run.lock": {
          "bytes": 0,
          "sha256": "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
        },
        "source.bundle": {
          "bytes": 481891819,
          "sha256": "8879e384c8f1129298d4fd8bf567c58a8b06bfaee99df04342398fccb8ed1e1a"
        }
      }
    },
    {
      "id": "bafe06841ba3b056b99b7e3cbca9abe2823c647466691c05b27dedb9e9168e59",
      "request": {
        "schema": "zeo.ci-request/v1",
        "id": "bafe06841ba3b056b99b7e3cbca9abe2823c647466691c05b27dedb9e9168e59",
        "plan_id": "server-2fefc2f3afa3036fc3c72cdb6d5ee5d45c6a2250",
        "plan_digest": "76c606340831b7158d1961f214334d7098b907be42b7ccb54df08866313f083d",
        "repository": "rodriveracom/ducktyper",
        "head_sha": "e4876844bd3fd57c68876142438eb1b0f92bd8e5",
        "base_sha": "a6aed1a353c608cc196059932f435c20673f5800",
        "source_digest": "4e7b6e20d82ce1b486566dab92a7371caaa20967fe4d468da250349f53cb5327",
        "generation": "server",
        "created_at": "2026-09-21T01:14:16.965086Z"
      },
      "recorded_receipt_state": "PASSED",
      "files": {
        "intent.json": {
          "bytes": 537,
          "sha256": "4b756d7b3954b1a829c0f1dab94b2540f09c2448952eb837cb9094b0a3fd1a5a"
        },
        "output.log": {
          "bytes": 1008785,
          "sha256": "04ae8100d96faa85ef349342f0de3bf9a74956dd0ef0e8b2f539b027c98daa34"
        },
        "receipt.json": {
          "bytes": 1242,
          "sha256": "a3a742bd39e3bc82d1b1517295503522dccbadb72654e211f53355bf154e919f"
        },
        "request.json": {
          "bytes": 537,
          "sha256": "4b756d7b3954b1a829c0f1dab94b2540f09c2448952eb837cb9094b0a3fd1a5a"
        },
        "run.lock": {
          "bytes": 0,
          "sha256": "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
        },
        "source.bundle": {
          "bytes": 481921358,
          "sha256": "4e7b6e20d82ce1b486566dab92a7371caaa20967fe4d468da250349f53cb5327"
        }
      }
    }
  ]
}
```

## Review and scope

[Full flat v2 code and measurement review](https://github.com/rodriveracom/org-zeroemployeeorg/blob/da37508568c090774e81fe629189c5c4fd4bdc6b/ducktyper-coordinated-performance-review-v2.md).

#721 remains open for broader work. Natural acting, painted support, listening, and the other qualification limits remain as documented. This CI closure does not convert vault-only media into remote pixel/listening acceptance or change the stated dirty-worktree render boundary.
