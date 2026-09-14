# Owner-authorized ruleset cutover payload

**Created:** 2026-09-14 · **Last-updated:** 2026-09-14 · **Status:** FINDING

The Operator supplied the result of the requested owner-side gh api export on localhost. Ruleset21196718 is main/branch, source rodriveracom/org-zeroemployeeorg, active, created2026-08-22T13:48:30.491+01:00, last updated2026-09-09T20:55:56.052+01:00. Its explicit bypass_actors is[]. This resolves the earlier provenance gap under the Operator's stated owner session. The files below are normalized writable JSON transcribed from that supplied object, not a claim to the original file's byte hash. Read-only response metadata is excluded from the PUT payload.

Recursive comparison proves exactly two changed scalar values: the required context and its integration ID. Name, target, enforcement, bypass actors, branch conditions, every review setting, strict required checking, do_not_enforce_on_create, deletion and non-fast-forward protections remain identical. The owner performs the restricted operation; Principal has not applied it.

The Operator performed the owner-side legacy branch-protection read and supplied HTTP404, message Branch not protected. This resolves the legacy-protection prerequisite for the current snapshot. Principal's metadata-visible ruleset inventory lists only21196718; a restricted404 does not establish legacy absence. Keep the coordinated merge freeze through readback, replacement workflow disablement and protected failing/corrected/approved/merge/main proof. The successful normal-PR and active-recovery evidence is in the production lifecycle review atd0b4b189; later source revisions require their own qualification.

The supported API accepts name, target, enforcement, bypass_actors, conditions and rules: https://docs.github.com/en/rest/repos/rules#update-a-repository-ruleset . No unrelated setting is intentionally omitted from the writable projection.

## Operating interruption during preparation

Worker admission paused pipeline27 at2026-09-14T21:36:16.031068Z with ci.storage_capacity_refused and ci.worker_guest_execution_unresolved. The encrypted volume had104085778432 free bytes against104755250791 required, preserving the full72GiB reservation and20% floor. Guest Docker storage had substantial free blocks still allocated in the host sparse image. A bounded sudo fstrim -v /var/lib/docker in the owned CI guest reported25729429504 bytes trimmed; host free space became122940858368, restoring18185607577 bytes of headroom without deleting live files or lowering any limit.

Pipeline27 was explicitly canceled; provider log download was empty, so the local stopped-container log was preserved separately,4068 bytes, SHA2565a6999ca28deeb011d421c40fdc45941b3c0114d92494e0e6373816315ec3450. Supported Go reconciliation preceded fresh generation storage-recovery-v1 and pipeline28. Pipeline28 full execution passed; standing qualification must independently pass before this recovery is called qualified. Two stopped exit137 containers for24/27 remain retained. Earlier shorthand that no job container survived meant no running job container; docker ps -a established the stopped evidence containers still exist. No broad cleanup was performed.

## Exact diff

```diff
--- before
+++ desired
@@ -22,8 +22,8 @@
         "do_not_enforce_on_create": true,
         "required_status_checks": [
           {
-            "context": "zeo",
-            "integration_id": 15368
+            "context": "ci/zeo/org",
+            "integration_id": 4796237
           }
         ],
         "strict_required_status_checks_policy": true
```

## before-writable-v1.json

SHA256 5de135e786c42dbbbb0dee7376fa714050e698c01828f188a9ee8a5aa8f8218a

```json
{
  "bypass_actors": [],
  "conditions": {
    "ref_name": {
      "exclude": [],
      "include": [
        "refs/heads/main"
      ]
    }
  },
  "enforcement": "active",
  "name": "main",
  "rules": [
    {
      "type": "deletion"
    },
    {
      "type": "non_fast_forward"
    },
    {
      "parameters": {
        "do_not_enforce_on_create": true,
        "required_status_checks": [
          {
            "context": "zeo",
            "integration_id": 15368
          }
        ],
        "strict_required_status_checks_policy": true
      },
      "type": "required_status_checks"
    },
    {
      "parameters": {
        "allowed_merge_methods": [
          "merge"
        ],
        "dismiss_stale_reviews_on_push": true,
        "require_code_owner_review": false,
        "require_extra_approval_for_unattributed_changes": true,
        "require_last_push_approval": true,
        "required_approving_review_count": 1,
        "required_review_thread_resolution": false,
        "required_reviewers": []
      },
      "type": "pull_request"
    }
  ],
  "target": "branch"
}
```

## desired-v1.json

SHA256 34745893d1da53f8c15848f955ad4b9bed3a27dd91c81f36283b8c842bf646a3

```json
{
  "bypass_actors": [],
  "conditions": {
    "ref_name": {
      "exclude": [],
      "include": [
        "refs/heads/main"
      ]
    }
  },
  "enforcement": "active",
  "name": "main",
  "rules": [
    {
      "type": "deletion"
    },
    {
      "type": "non_fast_forward"
    },
    {
      "parameters": {
        "do_not_enforce_on_create": true,
        "required_status_checks": [
          {
            "context": "ci/zeo/org",
            "integration_id": 4796237
          }
        ],
        "strict_required_status_checks_policy": true
      },
      "type": "required_status_checks"
    },
    {
      "parameters": {
        "allowed_merge_methods": [
          "merge"
        ],
        "dismiss_stale_reviews_on_push": true,
        "require_code_owner_review": false,
        "require_extra_approval_for_unattributed_changes": true,
        "require_last_push_approval": true,
        "required_approving_review_count": 1,
        "required_review_thread_resolution": false,
        "required_reviewers": []
      },
      "type": "pull_request"
    }
  ],
  "target": "branch"
}
```

## verified-delta-v1.json

SHA256 3ab69e1717cb972eeb86a883baa4b56464339157e0234fb76582abb045c96ec9

```json
[
  {
    "after": "ci/zeo/org",
    "before": "zeo",
    "path": "/rules/2/parameters/required_status_checks/0/context"
  },
  {
    "after": 4796237,
    "before": 15368,
    "path": "/rules/2/parameters/required_status_checks/0/integration_id"
  }
]
```

## Coordinated owner action

1. Confirm the owner export and all applicable protections are still current. Capture owner login and complete fresh export locally; compare the writable projection with before-writable-v1.json. Abort on any unexpected difference. The Operator original file remains /tmp/zeo-ruleset-21196718-before.json on localhost.
2. Prepare desired JSON from that verified preimage, changing only the one old context/integration pair and preserving every other field above. The exact desired payload is embedded here and stored alongside this document. The owner applies it with gh api --method PUT repos/rodriveracom/org-zeroemployeeorg/rulesets/21196718 --input /tmp/zeo-ruleset-21196718-desired.json .
3. Read back the complete ruleset, compare its writable projection with desired, and verify effective main rules and strict App4796237 binding. No merge or protection bypass is authorized.
4. In the same owner session, list repository hooks and choose the Woodpecker receiver by its verified endpoint; inspect the actual PR711 delivery, retain delivery identity, and request its redelivery. Record whether another execution occurs and whether Runtime qualifications converge safely. Principal cannot invent the hook/delivery IDs before that authorized read.
5. Complete protected failing/corrected/independently-approved/merge/main proof and confirm zeo.yml, zeo-sow-ruling-gate.yml and seat-watchdog-fixtures.yml are disabled once replaced. No other workflow or repository is retired here.

If recovery is required, retain protection and freeze merges while restoring a functioning executor. Restoring the old JSON without restoring working Actions is not a functioning rollback. There is no waiting-period or broad engineering gate.
