# Protected org CI cutover and PR709 delivery

**Created:** 2026-09-14 · **Last-updated:** 2026-09-14 · **Status:** FINDING

A real PR merged under the restricted Woodpecker-backed check, the three replaced Actions workflows are disabled, and main qualified. PR711 was merged by owner rodriveracom to f95eb9ff4f54149c2601256a1016b0590f9f063c; its main pipeline33 passed. PR709 was updated against that main, passed pipeline34 at b6fc08529f45521484295c0d995476304256232a, and GitHub reported APPROVED and CLEAN. Principal merged709 through protection to ae2f9108a472ee190606270b075850ccdedea4ed at22:20:02Z. Main pipeline35 and independent Runtime qualification passed; App4796237 check104175093087 is success. Principal neither self-approved nor bypassed protection.

## Exact protected sequence

The owner changed only zeo/App15368 to ci/zeo/org/App4796237 in ruleset21196718. Effective-rule readback confirms strict base checks, independent review, last-push approval, deletion and non-fast-forward protection remain. Owner-side full export explicitly had bypass_actors:[]; owner legacy branch protection returned404 Branch not protected. The owner export/diff is in the prior flat cutover packet linked below. Disabled workflow IDs339777539,341318273,347872489 correspond to zeo, zeo-sow-ruling-gate and seat-watchdog-fixtures.

A commissioned invalid status value on PR711 head5d55d336 failed actual pipeline30. The real merge API returned405 naming both failing required ci/zeo/org and missing independent approval. This demonstrates explicit check enforcement without claiming review was already satisfied at the negative attempt. An older success could not republish over that newer failure.

The owner redelivered the actual GitHub pull_request synchronize delivery. Original3842757151143567360 and redelivery3842757862904307712 share GUIDb3eb1e80-b087-11f1-986f-74f82284f45a; both returned200. The redelivery caused duplicate execution31, which failed again. Runtime maintained one authoritative failed App check104169705422. This is safe duplicate handling, not a claim that redundant CPU execution was prevented. Delivery IDs are preserved as decimal strings because jq numeric formatting rounded them in an earlier display. Receiver credentials are excluded.

Corrected headb2f4f576 restored the original good tree byte-for-byte and passed pipeline32 with a new receipt. Owner approval on that head preceded the owner's protected merge711. Base advanced from565b491a to f95eb9ff. PR709 then qualified its updated head against f95eb9ff before its protected merge. Receipts below bind actual head/base tuples. No earlier PR receipt is reused as main qualification. Closed/old source publication is already refused; the sequence changed both source eligibility and base, so it is not presented as an isolated single-variable base experiment.

## Capacity failure and bounded recovery

Main35 execution passed, but the original Runtime store refused qualification at its hard4GiB retained-source ceiling. It retained4175170215 bytes, leaving less than the required256MiB admission reservation. No files were deleted and no bound was raised. Principal stopped the sole server service, revoked the old publisher through the supported Go policy command, and retained its evidence store. The existing qualified Go binary installed the unchanged publisher and template, and a new lifecycle policy starting at35, in private /Volumes/ZeoCI20260914/runtime-ci/org-server-runtime-20260914-v2. The same launchd service now targets that root. Main35 received a fresh signed receipt there and one successful App check.

The new active store has the same4GiB limit in addition to the preserved historical store. Worker physical-volume reservations are unchanged. This explicit, bounded store rollover restores operation; automatic archival and sustainable retention are NOT implemented. Repeated unbounded rollovers are not a completion strategy. Retention is a concrete Go follow-up exposed by this cutover, not a reason to deny the delivered protected merge or silently weaken its gate. The historical store retains the private server credential referenced by the unchanged template, so it must not be deleted as disposable data.

## Operating conditions and remaining scope

This initial service admits non-draft same-repository PRs by profrod-principal on principal/ branches into main, plus actual main execution. It is not unrestricted repository-wide author coverage. Installed authority expires2026-10-14T19:31:38.704043Z. A logged-in user and mounted encrypted volume remain declared initial operating conditions. Loss of required resources blocks qualification. Runtime PR124, fleet/native/release parity and automatic retention remain separate work; this report does not claim their completion.

Resume useful local inference against a real actor task immediately, including reference verification and correction effort. Historical model failures remain valid. No calendar gate or fleet-wide hold is restored, and no useful-consumption or net-benefit result is claimed by this CI report.

## Earlier implementation and recovery evidence

- [Qualified Go lifecycle implementation and active-execution interruption](https://github.com/rodriveracom/org-zeroemployeeorg/blob/d0b4b1891ea8b606250aeed7b9572ee28ebc7d91/projects/zero-employee/recon/woodpecker-production-lifecycle-20260914-v1/review-v1.md)
- [Complete owner before/desired ruleset and exact two-value diff](https://github.com/rodriveracom/org-zeroemployeeorg/blob/47f601aabdeafa499ed847c90d4d64985894ed9b/projects/zero-employee/recon/woodpecker-admin-cutover-20260914-v1/review-v2.md)
- [Elder direction](https://github.com/rodriveracom/org-zeroemployeeorg/issues/703#issuecomment-5671104906)

Historical interruption shorthand is corrected: no running job survived, but stopped exit137 evidence containers remain. Pipeline27 encountered a real physical-capacity refusal; bounded guest fstrim reclaimed unused extents, followed by explicit cancellation/reconciliation and fresh pipeline28 qualification. No physical resource floor was lowered. Those failures remain part of the evidence.

The following records are embedded in this single Markdown file. Raw private logs remain at the recorded roots and their signed digests bind the qualified executions. This later report commit is not itself qualified by the earlier execution receipts.

## protected-merges-owner-and-principal-v1.json

SHA256: b1ec358c053dcc042e8dff52706a3f95ce588a544870519ab82e0e54b7d72cea

```json
{
  "709": {
    "number": 709,
    "merged": true,
    "merged_at": "2026-09-14T22:20:02Z",
    "merge_commit_sha": "ae2f9108a472ee190606270b075850ccdedea4ed",
    "merged_by": "profrod-principal"
  },
  "711": {
    "number": 711,
    "merged": true,
    "merged_at": "2026-09-14T22:13:54Z",
    "merge_commit_sha": "f95eb9ff4f54149c2601256a1016b0590f9f063c",
    "merged_by": "rodriveracom"
  },
  "rules": [
    {
      "type": "deletion",
      "ruleset_source_type": "Repository",
      "ruleset_source": "rodriveracom/org-zeroemployeeorg",
      "ruleset_id": 21196718
    },
    {
      "type": "non_fast_forward",
      "ruleset_source_type": "Repository",
      "ruleset_source": "rodriveracom/org-zeroemployeeorg",
      "ruleset_id": 21196718
    },
    {
      "type": "required_status_checks",
      "parameters": {
        "strict_required_status_checks_policy": true,
        "do_not_enforce_on_create": true,
        "required_status_checks": [
          {
            "context": "ci/zeo/org",
            "integration_id": 4796237
          }
        ]
      },
      "ruleset_source_type": "Repository",
      "ruleset_source": "rodriveracom/org-zeroemployeeorg",
      "ruleset_id": 21196718
    },
    {
      "type": "pull_request",
      "parameters": {
        "required_approving_review_count": 1,
        "dismiss_stale_reviews_on_push": true,
        "required_reviewers": [],
        "require_code_owner_review": false,
        "require_last_push_approval": true,
        "required_review_thread_resolution": false,
        "require_extra_approval_for_unattributed_changes": true,
        "allowed_merge_methods": [
          "merge"
        ]
      },
      "ruleset_source_type": "Repository",
      "ruleset_source": "rodriveracom/org-zeroemployeeorg",
      "ruleset_id": 21196718
    }
  ],
  "workflows": [
    {
      "id": 347872489,
      "name": "seat-watchdog-fixtures",
      "path": ".github/workflows/seat-watchdog-fixtures.yml",
      "state": "disabled_manually"
    },
    {
      "id": 341318273,
      "name": "zeo-sow-ruling-gate",
      "path": ".github/workflows/zeo-sow-ruling-gate.yml",
      "state": "disabled_manually"
    },
    {
      "id": 339777539,
      "name": "zeo",
      "path": ".github/workflows/zeo.yml",
      "state": "disabled_manually"
    }
  ]
}
```

## protected-failing-merge-refusal-v1.json

SHA256: ef893f63454818a4fc895695f5a0e3dc6a50424de8a956662c3db52ed9dd137c

```json
{
  "at": "2026-09-14T22:03:09.793084+00:00",
  "head": "5d55d3361c6176fa05e82a79997da381de49d005",
  "base": "565b491ac1155f1c7842a943de8503670edc8e8e",
  "check": {
    "id": 104169705422,
    "name": "ci/zeo/org",
    "node_id": "CR_kwDOS8zl5M8AAAAYQP-Pzg",
    "head_sha": "5d55d3361c6176fa05e82a79997da381de49d005",
    "external_id": "zeo-ci-1b7d9461a21247d66b728b98de2457885e425175616bd186cec4cdb9c3aa6a98",
    "url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/check-runs/104169705422",
    "html_url": "https://github.com/rodriveracom/org-zeroemployeeorg/runs/104169705422",
    "details_url": "https://github.com/rodriveracom/org-zeroemployeeorg/commit/5d55d3361c6176fa05e82a79997da381de49d005",
    "status": "completed",
    "conclusion": "failure",
    "started_at": "2026-09-14T22:01:19Z",
    "completed_at": "2026-09-14T22:02:30Z",
    "output": {
      "title": "Local verification FAILED",
      "summary": "sha256:1f4fbe3ba9a789314012287150637223bc8e74cf8ed0d9c2590259b82dc6beea",
      "text": null,
      "annotations_count": 0,
      "annotations_url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/check-runs/104169705422/annotations"
    },
    "check_suite": {
      "id": 94514657615
    },
    "app": {
      "id": 4796237,
      "client_id": "Iv23lii3CU1YCtFYLllq",
      "slug": "zeo-delivery",
      "node_id": "A_kwDOAAGLyM4ASS9N",
      "owner": {
        "login": "rodriveracom",
        "id": 101320,
        "node_id": "MDQ6VXNlcjEwMTMyMA==",
        "avatar_url": "https://avatars.githubusercontent.com/u/101320?v=4",
        "gravatar_id": "",
        "url": "https://api.github.com/users/rodriveracom",
        "html_url": "https://github.com/rodriveracom",
        "followers_url": "https://api.github.com/users/rodriveracom/followers",
        "following_url": "https://api.github.com/users/rodriveracom/following{/other_user}",
        "gists_url": "https://api.github.com/users/rodriveracom/gists{/gist_id}",
        "starred_url": "https://api.github.com/users/rodriveracom/starred{/owner}{/repo}",
        "subscriptions_url": "https://api.github.com/users/rodriveracom/subscriptions",
        "organizations_url": "https://api.github.com/users/rodriveracom/orgs",
        "repos_url": "https://api.github.com/users/rodriveracom/repos",
        "events_url": "https://api.github.com/users/rodriveracom/events{/privacy}",
        "received_events_url": "https://api.github.com/users/rodriveracom/received_events",
        "type": "User",
        "user_view_type": "public",
        "site_admin": false
      },
      "name": "zeo-delivery",
      "description": "",
      "external_url": "https://zeroemployee.org",
      "html_url": "https://github.com/apps/zeo-delivery",
      "created_at": "2026-09-01T18:32:10Z",
      "updated_at": "2026-09-06T17:37:09Z",
      "permissions": {
        "checks": "write",
        "contents": "write",
        "metadata": "read",
        "pull_requests": "write",
        "statuses": "write"
      },
      "events": []
    },
    "pull_requests": [
      {
        "url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/pulls/711",
        "id": 4530177942,
        "number": 711,
        "head": {
          "ref": "principal/runtime-ci-lifecycle-20260914",
          "sha": "5d55d3361c6176fa05e82a79997da381de49d005",
          "repo": {
            "id": 1271719396,
            "url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg",
            "name": "org-zeroemployeeorg"
          }
        },
        "base": {
          "ref": "main",
          "sha": "565b491ac1155f1c7842a943de8503670edc8e8e",
          "repo": {
            "id": 1271719396,
            "url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg",
            "name": "org-zeroemployeeorg"
          }
        }
      }
    ]
  },
  "effective_rules": [
    {
      "type": "deletion",
      "ruleset_source_type": "Repository",
      "ruleset_source": "rodriveracom/org-zeroemployeeorg",
      "ruleset_id": 21196718
    },
    {
      "type": "non_fast_forward",
      "ruleset_source_type": "Repository",
      "ruleset_source": "rodriveracom/org-zeroemployeeorg",
      "ruleset_id": 21196718
    },
    {
      "type": "required_status_checks",
      "parameters": {
        "strict_required_status_checks_policy": true,
        "do_not_enforce_on_create": true,
        "required_status_checks": [
          {
            "context": "ci/zeo/org",
            "integration_id": 4796237
          }
        ]
      },
      "ruleset_source_type": "Repository",
      "ruleset_source": "rodriveracom/org-zeroemployeeorg",
      "ruleset_id": 21196718
    },
    {
      "type": "pull_request",
      "parameters": {
        "required_approving_review_count": 1,
        "dismiss_stale_reviews_on_push": true,
        "required_reviewers": [],
        "require_code_owner_review": false,
        "require_last_push_approval": true,
        "required_review_thread_resolution": false,
        "require_extra_approval_for_unattributed_changes": true,
        "allowed_merge_methods": [
          "merge"
        ]
      },
      "ruleset_source_type": "Repository",
      "ruleset_source": "rodriveracom/org-zeroemployeeorg",
      "ruleset_id": 21196718
    }
  ],
  "exit": 1,
  "stdout": "{\"message\":\"Repository rule violations found\\n\\nRequired status check \\\"ci/zeo/org\\\" is failing.\\n\\nNew changes require approval from someone other than the last pusher.\\n\\n\",\"documentation_url\":\"https://docs.github.com/rest/pulls/pulls#merge-a-pull-request\",\"status\":\"405\"}",
  "stderr": "gh: Repository rule violations found\n\nRequired status check \"ci/zeo/org\" is failing.\n\nNew changes require approval from someone other than the last pusher.\n\n (HTTP 405)\n",
  "merged_after": false
}
```

## protected-older-success-after-failure-v1.json

SHA256: ae53d134d5796c5463f04075dc5bccc80474acb1d22c1c3d9cd93df2890a1d51

```json
{
  "at": "2026-09-14T22:04:23.790903+00:00",
  "exit": 1,
  "stdout": "",
  "stderr": "zeo: ci.server_pipeline_superseded\n"
}
```

## actual-github-webhook-redelivery-v1.json

SHA256: 735b6f6b0f56d882a3e87ef02d7264e769d98acf50d472d4e483e12deb00bd0d

```json
{
  "recorded_at": "2026-09-14T22:07:31.195836+00:00",
  "provenance": "Operator supplied owner-side raw GitHub delivery readbacks and payload verification; IDs retained as decimal strings",
  "hook_id": "679111752",
  "repository": "rodriveracom/org-zeroemployeeorg",
  "pull_request": 711,
  "head": "5d55d3361c6176fa05e82a79997da381de49d005",
  "guid": "b3eb1e80-b087-11f1-986f-74f82284f45a",
  "original": {
    "id": "3842757151143567360",
    "delivered_at": "2026-09-14T22:00:41.865Z",
    "redelivery": false,
    "status_code": 200,
    "pipeline": 30
  },
  "redelivery": {
    "id": "3842757862904307712",
    "delivered_at": "2026-09-14T22:06:13.266Z",
    "redelivery": true,
    "status_code": 200,
    "pipeline": 31
  },
  "receiver": "https://mac-mini.tail29b7b0.ts.net:8443/api/hook",
  "credentials_excluded": true
}
```

## actual-redelivery-single-failed-check-v1.json

SHA256: 9c7e473e05a3983c623f10826c4a7c2bebbcf7d03753695fbd6710ba618ebf4c

```json
{
  "at": "2026-09-14T22:08:50.768349+00:00",
  "checks": [
    {
      "id": 104169705422,
      "name": "ci/zeo/org",
      "node_id": "CR_kwDOS8zl5M8AAAAYQP-Pzg",
      "head_sha": "5d55d3361c6176fa05e82a79997da381de49d005",
      "external_id": "zeo-ci-1b7d9461a21247d66b728b98de2457885e425175616bd186cec4cdb9c3aa6a98",
      "url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/check-runs/104169705422",
      "html_url": "https://github.com/rodriveracom/org-zeroemployeeorg/runs/104169705422",
      "details_url": "https://github.com/rodriveracom/org-zeroemployeeorg/commit/5d55d3361c6176fa05e82a79997da381de49d005",
      "status": "completed",
      "conclusion": "failure",
      "started_at": "2026-09-14T22:01:19Z",
      "completed_at": "2026-09-14T22:08:48Z",
      "output": {
        "title": "Local verification FAILED",
        "summary": "sha256:a186c2f7bd9478ef48a9e15ad06d8e7f3e07f840689073f47848ca73a12c22e2",
        "text": null,
        "annotations_count": 0,
        "annotations_url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/check-runs/104169705422/annotations"
      },
      "check_suite": {
        "id": 94514657615
      },
      "app": {
        "id": 4796237,
        "client_id": "Iv23lii3CU1YCtFYLllq",
        "slug": "zeo-delivery",
        "node_id": "A_kwDOAAGLyM4ASS9N",
        "owner": {
          "login": "rodriveracom",
          "id": 101320,
          "node_id": "MDQ6VXNlcjEwMTMyMA==",
          "avatar_url": "https://avatars.githubusercontent.com/u/101320?v=4",
          "gravatar_id": "",
          "url": "https://api.github.com/users/rodriveracom",
          "html_url": "https://github.com/rodriveracom",
          "followers_url": "https://api.github.com/users/rodriveracom/followers",
          "following_url": "https://api.github.com/users/rodriveracom/following{/other_user}",
          "gists_url": "https://api.github.com/users/rodriveracom/gists{/gist_id}",
          "starred_url": "https://api.github.com/users/rodriveracom/starred{/owner}{/repo}",
          "subscriptions_url": "https://api.github.com/users/rodriveracom/subscriptions",
          "organizations_url": "https://api.github.com/users/rodriveracom/orgs",
          "repos_url": "https://api.github.com/users/rodriveracom/repos",
          "events_url": "https://api.github.com/users/rodriveracom/events{/privacy}",
          "received_events_url": "https://api.github.com/users/rodriveracom/received_events",
          "type": "User",
          "user_view_type": "public",
          "site_admin": false
        },
        "name": "zeo-delivery",
        "description": "",
        "external_url": "https://zeroemployee.org",
        "html_url": "https://github.com/apps/zeo-delivery",
        "created_at": "2026-09-01T18:32:10Z",
        "updated_at": "2026-09-06T17:37:09Z",
        "permissions": {
          "checks": "write",
          "contents": "write",
          "metadata": "read",
          "pull_requests": "write",
          "statuses": "write"
        },
        "events": []
      },
      "pull_requests": [
        {
          "url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/pulls/711",
          "id": 4530177942,
          "number": 711,
          "head": {
            "ref": "principal/runtime-ci-lifecycle-20260914",
            "sha": "5d55d3361c6176fa05e82a79997da381de49d005",
            "repo": {
              "id": 1271719396,
              "url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg",
              "name": "org-zeroemployeeorg"
            }
          },
          "base": {
            "ref": "main",
            "sha": "565b491ac1155f1c7842a943de8503670edc8e8e",
            "repo": {
              "id": 1271719396,
              "url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg",
              "name": "org-zeroemployeeorg"
            }
          }
        }
      ]
    }
  ]
}
```

## actual-redelivery-failed-receipt-v1.json

SHA256: aafa032f3de79ae1ce92f7d81b0e7d98b90f1a990f0d3734cee11ff77feac203

```json
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"1e09d51b13e3c529ef6d85b377a96ca14e5f274deb193879303b51817c844543","plan_id":"server-80b061e512f1636c68dd42f019bf783056b10dc8","plan_digest":"41515b8d7417e6910c6053ce9aedd42a38c6978bab898e21d4d9c88a7eb98e0a","repository":"rodriveracom/org-zeroemployeeorg","head_sha":"5d55d3361c6176fa05e82a79997da381de49d005","base_sha":"565b491ac1155f1c7842a943de8503670edc8e8e","source_digest":"b9be8619966a9503f03bb848f460e35a305315d20d1f570be4b6f7985e25aedb","generation":"server","created_at":"2026-09-14T22:07:34.545212Z"},"plan_digest":"41515b8d7417e6910c6053ce9aedd42a38c6978bab898e21d4d9c88a7eb98e0a","executor":"woodpecker-server-adc8d3d4bad9d3b9f2fe2d941a8b61531504d4bb53df04a1db995f79777881f8","image":"sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562","worker_sha256":"0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831","state":"FAILED","exit_code":1,"started_at":"2026-09-14T22:07:35.999608Z","completed_at":"2026-09-14T22:07:36.004246Z","log_digest":"afa7993fedc997bb5737adc241c7016e6e567df0fe8f90bdfac96c72a9344a25","log_bytes":10354,"signature":"BRCbfvRcgvOsvn2q9/+fToW7WGiBjeGyXyX1xebBKV3v8n83uy37ql3Xh6en8zkxzjAvxtfHJeLKyQ5pQWFbDA=="}
```

## protected-valid-restoration-v1.json

SHA256: 8a5e22e583768e05ef70d1087b192dea1ad02616bb9caabdbfbdef150f41b719

```json
{
  "at": "2026-09-14T22:08:54.108500+00:00",
  "parent": "5d55d3361c6176fa05e82a79997da381de49d005",
  "head": "b2f4f5766ee52d05436e649da8e5483a95d0be99",
  "original_good_head": "47f601aabdeafa499ed847c90d4d64985894ed9b",
  "identical_original_good_tree": "48e05319aa3c9d656cf307442b7ee2b038dd09ef",
  "path": "projects/zero-employee/sow/runtime-woodpecker-retirement/runtime-woodpecker-retirement-SOW-13-exercise-commissioned-invalid-governance-documen.md",
  "valid_sha256": "09879ef9520033294a4950303b4ae5cb15762e7f874ac2d8863815074617a3b7"
}
```

## protected-corrected-pipeline32-receipt-v1.json

SHA256: 460e63174ac27aca12cc3e5f0eb1cc7172be3e3c5d10a9eb7f03ef92b46abb4c

```json
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"abb9f9b17e90e04486b19d42f8040e93c1dd459bda9c1a58dcfc693b9874fa1c","plan_id":"server-ad870865548b4c6d916ef383b4129ce07090978f","plan_digest":"4fe6d57746270d6ee97aa778db6899e93bc87382445a9ef2f7079076e9a012c3","repository":"rodriveracom/org-zeroemployeeorg","head_sha":"b2f4f5766ee52d05436e649da8e5483a95d0be99","base_sha":"565b491ac1155f1c7842a943de8503670edc8e8e","source_digest":"c734408f32b3480fd2348e3f3dbbb519fcf4ec063107a86770f27324e1defc65","generation":"server","created_at":"2026-09-14T22:10:16.135423Z"},"plan_digest":"4fe6d57746270d6ee97aa778db6899e93bc87382445a9ef2f7079076e9a012c3","executor":"woodpecker-server-2ed48c88d4754ebb85244b219a2c3a84500928d75fad0bd5e960f7f0b34ede4a","image":"sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562","worker_sha256":"0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831","state":"PASSED","exit_code":0,"started_at":"2026-09-14T22:11:28.345643Z","completed_at":"2026-09-14T22:11:28.350115Z","log_digest":"b2460ee03e355a0db80cb033e7f430ebd6bbb2d7e81ca33db9705e9e292fdc67","log_bytes":35050,"signature":"Acu4Hh+va1mhENSgNZCHMxLuHiVaiWvbnPxbGXEllVRHN79squi8g0q68uV8X2/GNVqja+ksHI3M6vk96F5IDA=="}
```

## protected-main33-receipt-v1.json

SHA256: 5433f09f32a7e3631284c77ac3073ba8f36a7cc57a34f1598fc60ab3952807b8

```json
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"87870b095e3faff00fa3fd5123d4fa3ea70a6e596d24ff9dc09fd7d3d7d67b54","plan_id":"server-4951b81f5f54926f9ffadd91c50249fc75d62718","plan_digest":"81eadb956f2f5baeca25c22edb31b4b8e62d1b4cd632404f66d876a3d807a4b9","repository":"rodriveracom/org-zeroemployeeorg","head_sha":"f95eb9ff4f54149c2601256a1016b0590f9f063c","base_sha":"565b491ac1155f1c7842a943de8503670edc8e8e","source_digest":"c5e01d726ada05b98d7d6a6e048c63c6aae6cda112883410c42b283d487a0d2c","generation":"server","created_at":"2026-09-14T22:15:53.250627Z"},"plan_digest":"81eadb956f2f5baeca25c22edb31b4b8e62d1b4cd632404f66d876a3d807a4b9","executor":"woodpecker-server-6ae06c0e43de179d84449b6e5ec9acb549c41d556fb36f61833dc3fd956dcdad","image":"sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562","worker_sha256":"0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831","state":"PASSED","exit_code":0,"started_at":"2026-09-14T22:17:05.772761Z","completed_at":"2026-09-14T22:17:05.77658Z","log_digest":"0b8831ce31b693f6ffe78a7db399f6d99eae20116722a881c4a7682a1f09f2ca","log_bytes":34798,"signature":"w/i77E1bIWefTSXIdOAblNeuNjyyn1GRfe5KLizrUbEaokvmam5pY/Rrl9YG4eag+U3mYXOqlDE+KdEfnAnlBA=="}
```

## protected-pr709-34-receipt-v1.json

SHA256: 5bb7991f512e1765f5267d233f8d14318d9b4534b0fcf99120377e907494cf0d

```json
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"e827f26f4a7d2c879bebf7f1f11a79027e1bb521ab0284b338ed98a5bdfd6f9b","plan_id":"server-835f67347ea5b973264121801d3df6f85046b229","plan_digest":"8ac1bfa0d5dcf5b0e6ca67e21dabc2ae83851d783bf7ffa2534bc34de0da885f","repository":"rodriveracom/org-zeroemployeeorg","head_sha":"b6fc08529f45521484295c0d995476304256232a","base_sha":"f95eb9ff4f54149c2601256a1016b0590f9f063c","source_digest":"0f0c12a523a9e9bf358f22cea11396c1209f8c75d65df9b9eeba359512ddf8c6","generation":"server","created_at":"2026-09-14T22:15:20.955389Z"},"plan_digest":"8ac1bfa0d5dcf5b0e6ca67e21dabc2ae83851d783bf7ffa2534bc34de0da885f","executor":"woodpecker-server-15ca235f9d310dce7e724525749f54d41a084fefb135f7ce3c66c0c65ae335ea","image":"sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562","worker_sha256":"0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831","state":"PASSED","exit_code":0,"started_at":"2026-09-14T22:17:01.382265Z","completed_at":"2026-09-14T22:17:01.387067Z","log_digest":"cdf930dd03e6e40fbbccf699fcc393bca120e6bf0824a91a04de1ffcd938fc7f","log_bytes":35050,"signature":"P6XQJxdtKTMqWGx2CX06wqQ+QjJA4i0DJf2SHZLhbpSXV2AYr1I8z/2MWwAiCLrtwgRkc7uqAFQiryEQJE1GAA=="}
```

## protected-source-rollover-v1.json

SHA256: 347ce30ab2f556a861bd76ef505de4ff183b3135eba9a58b5516eee61b3d0678

```json
{
  "recorded_at": "2026-09-14T22:24:42.221659+00:00",
  "old_root": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1",
  "active_root": "/Volumes/ZeoCI20260914/runtime-ci/org-server-runtime-20260914-v2",
  "old_publisher_revocation": {
    "id": "org-server-production-20260914-v1",
    "state": "REVOKED"
  },
  "old_source_bytes": 4175170215,
  "new_source_bytes": 187342915,
  "new_policy": {
    "schema": "zeo.server-lifecycle-policy/v1",
    "id": "org-production-20260914-v2",
    "template_plan_id": "org-server-production-20260914-v1",
    "template_digest": "0659451f19ed69f8f59884a4d2e9b1b9f916ac4a19207d6595b19a04a165173a",
    "publisher_policy_id": "org-server-production-20260914-v1",
    "publisher_digest": "d967688e9124ec4296a1addeb6242645541114fdbc25d7daef5d22e4aa3c430c",
    "first_pipeline": 35,
    "max_candidates": 8,
    "max_source_bytes": 268435456,
    "max_requests": 256,
    "max_stored_source_bytes": 4294967296,
    "fetch_timeout_seconds": 180
  },
  "launchd_sha256": "4f7f57521a314d535e3be2facc02925c868e961423dd84c5383c21b3b652e2a3",
  "automatic_retention_implemented": false,
  "old_evidence_preserved": true
}
```

## protected-main35-standing-report-v1.json

SHA256: 8cb33e664a0213a1bd645f5c8eec109dbcae0a93bd1a5b5d4b475bff37ccd076

```json
{"policy_id":"org-production-20260914-v2","at":"2026-09-14T22:22:54.475422Z","candidates":[{"pull_request":0,"head":"ae2f9108a472ee190606270b075850ccdedea4ed","base":"f95eb9ff4f54149c2601256a1016b0590f9f063c","pipeline":35,"request_id":"8836a2ba4e74e33b31eff0f85f91979cec8b59e5a1bcf4178506e33fe8fdffa4","state":"PASSED"}]}
```

## protected-main35-receipt-v1.json

SHA256: e30c0931e7f92b4c1697e2a2454c6738e4882f8390a0cdb938337586be99cde3

```json
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"8836a2ba4e74e33b31eff0f85f91979cec8b59e5a1bcf4178506e33fe8fdffa4","plan_id":"server-7ca82e8cf418d6dc06ccffcd5bb38594f630065f","plan_digest":"1322e9ad45e01aec85cc1b5ec47fb9ce60b00b81cb44f9c16d69523c259b5502","repository":"rodriveracom/org-zeroemployeeorg","head_sha":"ae2f9108a472ee190606270b075850ccdedea4ed","base_sha":"f95eb9ff4f54149c2601256a1016b0590f9f063c","source_digest":"6c9e40ee7b2b86400bebb626774544af2aba9c7c2d00e5ed5401e17c2ba2a47e","generation":"server","created_at":"2026-09-14T22:23:21.48406Z"},"plan_digest":"1322e9ad45e01aec85cc1b5ec47fb9ce60b00b81cb44f9c16d69523c259b5502","executor":"woodpecker-server-30e687dfa4fe0b22d15559f2d63d325ed66dd9018e8e82ba3ffc5928c35ccadd","image":"sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562","worker_sha256":"0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831","state":"PASSED","exit_code":0,"started_at":"2026-09-14T22:23:23.667162Z","completed_at":"2026-09-14T22:23:23.677104Z","log_digest":"ad887f3c315f47e608f1f5479516b597dad3b8d4af0c7ff1c3f42b4f00c08fc9","log_bytes":34798,"signature":"2LeKXS1F+VyzlJz1Xu6eb1MVofiAVOTGtgwHnTVg9uNYoCHLaiYm0Dv6F+p4jlJ0xWGsGRI76vnJkQhzhY7KCw=="}
```

## protected-main35-check-v1.json

SHA256: 27081b509991c9ddddb971e1f8825e535247aaadfde2d999885a4d9c16162997

```json
[
  {
    "id": 104175093087,
    "name": "ci/zeo/org",
    "node_id": "CR_kwDOS8zl5M8AAAAYQVHFXw",
    "head_sha": "ae2f9108a472ee190606270b075850ccdedea4ed",
    "external_id": "zeo-ci-a5519900edb97379608981517df43c904d0cbf7a60f53f76729ef45c007da017",
    "url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/check-runs/104175093087",
    "html_url": "https://github.com/rodriveracom/org-zeroemployeeorg/runs/104175093087",
    "details_url": "https://github.com/rodriveracom/org-zeroemployeeorg/commit/ae2f9108a472ee190606270b075850ccdedea4ed",
    "status": "completed",
    "conclusion": "success",
    "started_at": "2026-09-14T22:20:34Z",
    "completed_at": "2026-09-14T22:23:26Z",
    "output": {
      "title": "Local verification PASSED",
      "summary": "sha256:564a945901e3b58f5aa573d94b65733fee08f9ad4ab92dd2a8a1107269e97295",
      "text": null,
      "annotations_count": 0,
      "annotations_url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/check-runs/104175093087/annotations"
    },
    "check_suite": {
      "id": 94519210917
    },
    "app": {
      "id": 4796237,
      "client_id": "Iv23lii3CU1YCtFYLllq",
      "slug": "zeo-delivery",
      "node_id": "A_kwDOAAGLyM4ASS9N",
      "owner": {
        "login": "rodriveracom",
        "id": 101320,
        "node_id": "MDQ6VXNlcjEwMTMyMA==",
        "avatar_url": "https://avatars.githubusercontent.com/u/101320?v=4",
        "gravatar_id": "",
        "url": "https://api.github.com/users/rodriveracom",
        "html_url": "https://github.com/rodriveracom",
        "followers_url": "https://api.github.com/users/rodriveracom/followers",
        "following_url": "https://api.github.com/users/rodriveracom/following{/other_user}",
        "gists_url": "https://api.github.com/users/rodriveracom/gists{/gist_id}",
        "starred_url": "https://api.github.com/users/rodriveracom/starred{/owner}{/repo}",
        "subscriptions_url": "https://api.github.com/users/rodriveracom/subscriptions",
        "organizations_url": "https://api.github.com/users/rodriveracom/orgs",
        "repos_url": "https://api.github.com/users/rodriveracom/repos",
        "events_url": "https://api.github.com/users/rodriveracom/events{/privacy}",
        "received_events_url": "https://api.github.com/users/rodriveracom/received_events",
        "type": "User",
        "user_view_type": "public",
        "site_admin": false
      },
      "name": "zeo-delivery",
      "description": "",
      "external_url": "https://zeroemployee.org",
      "html_url": "https://github.com/apps/zeo-delivery",
      "created_at": "2026-09-01T18:32:10Z",
      "updated_at": "2026-09-06T17:37:09Z",
      "permissions": {
        "checks": "write",
        "contents": "write",
        "metadata": "read",
        "pull_requests": "write",
        "statuses": "write"
      },
      "events": []
    },
    "pull_requests": []
  }
]
```
