# #717/#719 disclosure audit and ownership inspection qualification

Published head 2f95187291bf7d191b77efeb37276a41efa3af80, base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b, in https://github.com/rodriveracom/zero-employee/pull/138.

A separate immutable read-set audit records all actual target scopes for a blocked/project response, including an explicit empty set. It binds canonical reader identity and any Architect ruling grant, immutable Git snapshot, exact request/response hashes and response size. Duplicate/foreign targets, invalid identity or grant shape, unknown snapshots and unsafe journal custody refuse. Authority is checked after waiting and immediately before writing. Retransmissions receive distinct attempt IDs; raw response bodies are not copied. Existing single-target audit schema is unchanged. Runtime integration must derive the complete target set from its actual response and withhold all bytes on audit or final authority refusal; this writer alone is not socket completion or proof of delivery.

InspectOwnershipStatusFor provides a non-mutating diagnostic counterpart to the existing ownership census. Corrupt modern or legacy evidence refuses without quarantine, repair, projection writes or lock creation. Existing mutation paths retain quarantine behavior. This remains decoded census data, not proof of private custody, complete ancestry or current permission. Stable observation still requires the existing ownership lock and canonical admission/endpoint checks; legacy markers do not invent missing packet or seat attribution.

Full isolated zeoci PASSED, 2026-09-22T11:49:48.690992Z–12:07:42.625959Z. Request d01d005e8f71a1b6e616023b23a5d7cbc0c4ce8afb7c824ac8a516f2c384bf49; plan ci-review-2f951872-v1, digest 64a2f6a303482cd9235de908a56b5a26e7b1baf016393be3313d0e63164ceb26. Source SHA256 43bc6e5c27a822e4ddd04959ee41b82bcea720ed4c41a3c0aaa8d7d52db734c9; output 28930 bytes, SHA256 479c8623a5ee676ecce96bcba9660bcc17e4f733702ad4a7e2f571017dce08aa.

Focused audit/inventory/history/lane tests passed in 27.564s; actual managed socket 7.734s; ownership-inspection/review tests 8.321s. All remaining focused suites, repeated ruling completion, thirteen race packages, six Darwin cross-compiles and make verify GREEN passed. Tests cover full/empty targets, exact hashes and grant copies, distinct retransmissions, late guard loss, invalid snapshots, unsafe files and no diagnostic mutation for corrupt ownership. Native execution acceptance is not claimed.

Qualified signature and exact source/output hashes and size verified. External retained-d01d005e/guest.tar.gz SHA256 c1ad4d5bee4cfe5534f078ede8618656107b3e3539456fb679604184d0bfdc5d: source byte-identical, outcome0, worker28350 bytes exactly matches the signed output suffix. Capacity/clock/capability/pins passed preflight. Post12:08:22Z NTP synchronized/noCAP_SYS_TIME/idle; qualified retirement12:08:50.433023Z.

Receipt-bound PUBLISHED sha256:a955b55addb07a4e26aa008a23f664690667b37ed7a657af646c99421b89c5d4; independent GitHub ref exact. Authenticated Woodpecker93 is RUNNING for this head; GitHub reports pending:
https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/93/1
No terminal provider success or current-head runtime App attestation is claimed. The prior inventory head had no observed provider pipeline; it is not represented as provider-qualified. No retry or provider administration was performed.

Both issues remain incomplete. The next headff05b4b6 combines private ownership and binding-history evidence readers and is separately under isolated qualification, unpublished. Admitted blocked/project queries, complete actor/endpoint policy, full lifecycle projection/CLI/UI, scheduled distillation/boot/doctrine/mirror, production review integration and remaining cost/native/recovery/operator acceptance remain. No merge, activation or reserved operator act occurred.


## gate-plan.json

```text
{
  "check_name": "ci/zeo/runtime",
  "colima": {
    "path": "/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima",
    "sha256": "55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf"
  },
  "commands": [
    "mkdir -m 0777 /tmp/zeo-publication",
    "chown -R nobody:$(id -g nobody) /woodpecker/src",
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger -run \"TestReadSetAudit|TestReadAudit|TestRulingReadAudit|TestLaneInventory|TestHistorical|TestLearning|TestLaneQuery|TestLaneStateObservation|TestRecordedStateReason\" -count=1; go test -race ./internal/service -run TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline -count=1; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run \"TestEvidencePromptMeasurement|TestReviewGenerationRetains|TestReviewGenerationBindsExactPromptMeasurement|TestReviewUsage|TestReviewTokenSettlement\" -count=1; go test -race ./internal/lifecycle -run \"TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure\" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run \"TestOwnershipInspection|TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission\" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./cmd/zeo -run TestReviewSettlementConfiguration -count=1; go test -race ./internal/service -run \"TestReviewSource|TestReviewSettlement\" -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run \"TestPreparedTransaction|TestRuling|TestTransactionIdentity\" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run \"TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket\" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-2f951872-v1",
  "image": "sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a",
  "profile": "zeoci",
  "repository": "rodriveracom/zero-employee",
  "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-review-reliability-20260921",
  "schema": "zeo.ci-plan/v1",
  "timeout_seconds": 1800,
  "worker_binary": ".local/bin/woodpecker-cli",
  "worker_sha256": "576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6"
}

```


## request.json

```text
{"schema":"zeo.ci-request/v1","id":"d01d005e8f71a1b6e616023b23a5d7cbc0c4ce8afb7c824ac8a516f2c384bf49","plan_id":"ci-review-2f951872-v1","plan_digest":"64a2f6a303482cd9235de908a56b5a26e7b1baf016393be3313d0e63164ceb26","repository":"rodriveracom/zero-employee","head_sha":"2f95187291bf7d191b77efeb37276a41efa3af80","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"43bc6e5c27a822e4ddd04959ee41b82bcea720ed4c41a3c0aaa8d7d52db734c9","generation":"ledgerdisclosureinspection1","created_at":"2026-09-22T11:49:38.889782Z"}

```


## receipt.json

```text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"d01d005e8f71a1b6e616023b23a5d7cbc0c4ce8afb7c824ac8a516f2c384bf49","plan_id":"ci-review-2f951872-v1","plan_digest":"64a2f6a303482cd9235de908a56b5a26e7b1baf016393be3313d0e63164ceb26","repository":"rodriveracom/zero-employee","head_sha":"2f95187291bf7d191b77efeb37276a41efa3af80","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"43bc6e5c27a822e4ddd04959ee41b82bcea720ed4c41a3c0aaa8d7d52db734c9","generation":"ledgerdisclosureinspection1","created_at":"2026-09-22T11:49:38.889782Z"},"plan_digest":"64a2f6a303482cd9235de908a56b5a26e7b1baf016393be3313d0e63164ceb26","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-22T11:49:48.690992Z","completed_at":"2026-09-22T12:07:42.625959Z","log_digest":"479c8623a5ee676ecce96bcba9660bcc17e4f733702ad4a7e2f571017dce08aa","log_bytes":28930,"signature":"MvcUIEgPvyMDFfI//fRkJR+KCO08ZTZkQFZo6RoKZlBSryarslB9e9sHk1SfkbCh6oQ27V7Ug8MqPiKrmWNmCQ=="}
```


## preflight.txt

```text
Tue Sep 22 11:49:23 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17889708   1315156      94% /
/dev/vdb1         40971488 15177472  23680584      40% /var/lib/docker
576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6  /home/rodbot.guest/.local/bin/woodpecker-cli
sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a

```


## host-capacity.txt

```text
Filesystem   1024-blocks      Used Available Capacity  Mounted on
/dev/disk3s5   482797652 451944816   7233424    99%    /System/Volumes/Data

```


## post-clock.txt

```text
Tue Sep 22 12:08:22 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17972396   1232468      94% /
/dev/vdb1         40971488 15177484  23680572      40% /var/lib/docker

```


## retirement.json

```text
{"request_id":"d01d005e8f71a1b6e616023b23a5d7cbc0c4ce8afb7c824ac8a516f2c384bf49","receipt_digest":"a955b55addb07a4e26aa008a23f664690667b37ed7a657af646c99421b89c5d4","retired_at":"2026-09-22T12:08:50.433023Z","retirement_helper":{"binary":"/home/rodbot.guest/.local/lib/zeo-ci-guest/7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455/zeo-ci-guest","sha256":"7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455"}}

```


## archive.sha256

```text
c1ad4d5bee4cfe5534f078ede8618656107b3e3539456fb679604184d0bfdc5d  /Volumes/AIPEMedia1/zeo-independent/overnight-717-719-20260921/retained-d01d005e/guest.tar.gz

```


## publication.json

```text
{"receipt_digest":"sha256:a955b55addb07a4e26aa008a23f664690667b37ed7a657af646c99421b89c5d4","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"d01d005e8f71a1b6e616023b23a5d7cbc0c4ce8afb7c824ac8a516f2c384bf49","sha":"2f95187291bf7d191b77efeb37276a41efa3af80","state":"PUBLISHED"}

```


## remote-ref.json

```text
{"ref":"refs/heads/principal/ci-review-reliability-20260921","node_id":"REF_kwDOTyiKvdoAM3JlZnMvaGVhZHMvcHJpbmNpcGFsL2NpLXJldmlldy1yZWxpYWJpbGl0eS0yMDI2MDkyMQ","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/ci-review-reliability-20260921","object":{"sha":"2f95187291bf7d191b77efeb37276a41efa3af80","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/2f95187291bf7d191b77efeb37276a41efa3af80"}}
```


## github-status-published.json

```text
{"state":"pending","statuses":[{"url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/2f95187291bf7d191b77efeb37276a41efa3af80","avatar_url":"https://avatars.githubusercontent.com/oa/3856991?v=4","id":54661766647,"node_id":"SC_kwDOTyiKvc8AAAAMuhhd9w","state":"pending","description":"Pipeline is running","target_url":"https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/93/1","context":"ci/woodpecker/pr/runtime-go-v1","created_at":"2026-09-22T12:09:31Z","updated_at":"2026-09-22T12:09:31Z"}],"sha":"2f95187291bf7d191b77efeb37276a41efa3af80","total_count":1,"repository":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments"},"commit_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/2f95187291bf7d191b77efeb37276a41efa3af80","url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/2f95187291bf7d191b77efeb37276a41efa3af80/status"}
```


## woodpecker93-pipeline.json

```text
{"id":1039,"number":93,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"running","errors":null,"created":1790078967,"updated":1790078970,"started":1790078970,"finished":0,"deploy_to":"","deploy_task":"","commit":"2f95187291bf7d191b77efeb37276a41efa3af80","branch":"main","rerun_count":0,"ref":"refs/pull/138/merge","refspec":"principal/ci-review-reliability-20260921:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/138","reviewed_by":"","reviewed":0,"workflows":[{"id":214,"pipeline_id":1039,"pid":1,"name":"runtime-go-v1","state":"running","started":1790078970,"agent_id":4,"children":[{"id":1029,"uuid":"01M34GARE0JJZV87VMV8EAG031","pipeline_id":1039,"pid":2,"ppid":1,"name":"git","state":"success","exit_code":0,"started":1790078971,"finished":1790078979,"type":"clone"},{"id":1030,"uuid":"01M34GARE0JJZV87VMV98VM9ZB","pipeline_id":1039,"pid":3,"ppid":1,"name":"runtime-full-go-gate","state":"running","exit_code":0,"started":1790078979,"type":"commands"}]}],"changed_files":[".release/ci-review-reliability-717-719.md","Makefile","app/Operator/OperatorRuntimeObservation.swift","app/Operator/OperatorRuntimeStatusView.swift","app/Operator/OperatorWorkspaceViews.swift","app/OperatorTests/OperatorClientTests.swift","cmd/zeo/ci_local.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","cmd/zeo/delivery_policy.go","cmd/zeo/main.go","cmd/zeo/review_settlement_flags_test.go","cmd/zeo/work_ledger_flags_test.go","contracts/organization_attempt.schema.json","contracts/organization_review_test.go","contracts/organization_work_packet.schema.json","contracts/ruling_admission_test.go","contracts/work_ledger_test.go","docs/ci-review-reliability-20260921.md","docs/operator-review-reconciliation-719.md","docs/review-token-settlement.md","docs/work-ledger-distillation.md","docs/work-ledger-lane-query.md","docs/work-ledger-runtime.md","docs/worker-custody-recovery-717.md","internal/authorityjson/decode.go","internal/authorityjson/decode_test.go","internal/contextledger/integrity_test.go","internal/contextledger/ledger.go","internal/contextledger/storage.go","internal/corpus/lint.go","internal/corpus/relations.go","internal/corpus/relations_revision_test.go","internal/delivery/authority_store.go","internal/delivery/authority_store_test.go","internal/delivery/github_client.go","internal/delivery/lifecycle_diagnostic.go","internal/delivery/local_ci.go","internal/delivery/local_ci_test.go","internal/delivery/provider_diagnostic_test.go","internal/delivery/review_budget_directory_test.go","internal/delivery/review_github.go","internal/delivery/review_github_comment.go","internal/delivery/review_github_comment_test.go","internal/delivery/review_github_credentials.go","internal/delivery/review_github_credentials_test.go","internal/delivery/review_github_lazy_test.go","internal/delivery/review_github_pagination.go","internal/delivery/review_github_pagination_test.go","internal/delivery/review_github_source.go","internal/delivery/review_github_source_test.go","internal/delivery/review_github_test.go","internal/delivery/review_github_transport.go","internal/delivery/review_github_transport_test.go","internal/delivery/review_publication.go","internal/delivery/review_publication_adapter_integration_test.go","internal/delivery/review_publication_budget.go","internal/delivery/review_publication_budget_inspect.go","internal/delivery/review_publication_budget_test.go","internal/delivery/review_publication_execution.go","internal/delivery/review_publication_execution_test.go","internal/delivery/review_publication_inspect.go","internal/delivery/review_publication_inspect_test.go","internal/delivery/review_publication_policy.go","internal/delivery/review_publication_policy_test.go","internal/delivery/review_publication_reconcile_test.go","internal/delivery/review_publication_render.go","internal/delivery/review_publication_render_test.go","internal/delivery/review_publication_test.go","internal/delivery/review_publisher_selection_test.go","internal/delivery/server_discovery_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_projection.go","internal/delivery/server_projection_pinned.go","internal/delivery/server_projection_test.go","internal/delivery/server_source.go","internal/delivery/server_source_report_test.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/inferenceadapter/adapter.go","internal/inferenceadapter/response.go","internal/inferenceadapter/response_test.go","internal/inferenceadapter/review.go","internal/inferenceadapter/review_test.go","internal/lifecycle/admission_lock_context.go","internal/lifecycle/claude.go","internal/lifecycle/claude_test.go","internal/lifecycle/codex.go","internal/lifecycle/codex_test.go","internal/lifecycle/controller.go","internal/lifecycle/endpoint_state_fence_test.go","internal/lifecycle/evidence_assignment.go","internal/lifecycle/evidence_assignment_test.go","internal/lifecycle/evidence_capability_test.go","internal/lifecycle/evidence_delivery.go","internal/lifecycle/evidence_generation.go","internal/lifecycle/evidence_generation_admission_test.go","internal/lifecycle/evidence_map.go","internal/lifecycle/evidence_outcome.go","internal/lifecycle/evidence_outcome_test.go","internal/lifecycle/evidence_ownership.go","internal/lifecycle/evidence_request.go","internal/lifecycle/evidence_request_test.go","internal/lifecycle/evidence_resources.go","internal/lifecycle/evidence_schedule.go","internal/lifecycle/evidence_transaction.go","internal/lifecycle/evidence_transaction_test.go","internal/lifecycle/evidence_usage.go","internal/lifecycle/evidence_usage_test.go","internal/lifecycle/evidence_work.go","internal/lifecycle/evidence_worker.go","internal/lifecycle/exceptional_recovery.go","internal/lifecycle/exceptional_recovery_test.go","internal/lifecycle/peer_admission.go","internal/lifecycle/peer_admission_test.go","internal/lifecycle/provider_operations.go","internal/lifecycle/provider_operations_test.go","internal/lifecycle/provider_peer.go","internal/lifecycle/provider_peer_test.go","internal/lifecycle/provider_transition.go","internal/lifecycle/provider_transition_poll_test.go","internal/lifecycle/review_admission.go","internal/lifecycle/review_admission_test.go","internal/lifecycle/review_assignment.go","internal/lifecycle/review_assignment_test.go","internal/lifecycle/review_budget.go","internal/lifecycle/review_budget_test.go","internal/lifecycle/review_delivery.go","internal/lifecycle/review_delivery_test.go","internal/lifecycle/review_execution_binding.go","internal/lifecycle/review_execution_binding_test.go","internal/lifecycle/review_generation.go","internal/lifecycle/review_generation_admission.go","internal/lifecycle/review_generation_admission_test.go","internal/lifecycle/review_generation_test.go","internal/lifecycle/review_input.go","internal/lifecycle/review_input_test.go","internal/lifecycle/review_launch_test.go","internal/lifecycle/review_profile.go","internal/lifecycle/review_profile_test.go","internal/lifecycle/review_publication_material.go","internal/lifecycle/review_publication_source.go","internal/lifecycle/review_recovery_test.go","internal/lifecycle/review_result.go","internal/lifecycle/review_result_test.go","internal/lifecycle/review_selection.go","internal/lifecycle/review_selection_integration_test.go","internal/lifecycle/review_selection_test.go","internal/lifecycle/review_settlement.go","internal/lifecycle/review_settlement_context_test.go","internal/lifecycle/review_settlement_process_test.go","internal/lifecycle/review_settlement_runner.go","internal/lifecycle/review_settlement_runner_test.go","internal/lifecycle/review_settlement_test.go","internal/lifecycle/review_source_admission.go","internal/lifecycle/review_transaction_fence.go","internal/lifecycle/review_transaction_fence_test.go","internal/lifecycle/review_usage.go","internal/lifecycle/review_usage_test.go","internal/lifecycle/ruling_completion.go","internal/lifecycle/ruling_completion_test.go","internal/lifecycle/ruling_delivery.go","internal/lifecycle/ruling_delivery_test.go","internal/lifecycle/store.go","internal/localci/authority_decode_test.go","internal/localci/external_storage.go","internal/localci/model.go","internal/localci/runner.go","internal/localci/server_policy.go","internal/localci/server_range_test.go","internal/localci/storage_observation.go","internal/localci/storage_observation_test.go","internal/localci/store.go","internal/localci/worker_admission.go","internal/localci/worker_admission_custody.go","internal/localci/worker_admission_custody_test.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_control_root_test.go","internal/localci/worker_custodian.go","internal/localci/worker_custodian_test.go","internal/localci/worker_custody_identity.go","internal/localci/worker_custody_identity_test.go","internal/localci/worker_custody_lifetime_test.go","internal/localci/worker_custody_observation.go","internal/localci/worker_custody_observation_test.go","internal/localci/worker_custody_reservation_test.go","internal/localci/worker_drain_active.go","internal/localci/worker_drain_active_test.go","internal/localci/worker_drain_episode.go","internal/localci/worker_drain_episode_test.go","internal/localci/worker_drain_observation.go","internal/localci/worker_drain_observation_test.go","internal/localci/worker_hold_connections_test.go","internal/localci/worker_install_test.go","internal/localci/worker_inventory.go","internal/localci/worker_inventory_test.go","internal/localci/worker_launchd.go","internal/localci/worker_launchd_test.go","internal/localci/worker_live_preconditions_test.go","internal/localci/worker_migration_host_test.go","internal/localci/worker_owner_ambiguity_test.go","internal/localci/worker_owner_release.go","internal/localci/worker_owner_release_inspect.go","internal/localci/worker_owner_release_inspect_test.go","internal/localci/worker_owner_release_test.go","internal/localci/worker_owner_rename_darwin.go","internal/localci/worker_owner_rename_linux.go","internal/localci/worker_owner_rename_other.go","internal/localci/worker_owner_retirement_test.go","internal/localci/worker_park_drained.go","internal/localci/worker_park_drained_test.go","internal/localci/worker_reconcile_next.go","internal/localci/worker_reconcile_next_host_test.go","internal/localci/worker_reconcile_next_test.go","internal/localci/worker_reconciliation_completion.go","internal/localci/worker_reconciliation_completion_test.go","internal/localci/worker_scheduling_hold.go","internal/localci/worker_scheduling_hold_test.go","internal/localci/worker_ssh_diagnostic.go","internal/localci/worker_ssh_diagnostic_test.go","internal/localci/worker_supervisor_client.go","internal/localci/worker_supervisor_client_test.go","internal/localci/worker_supervisor_control.go","internal/localci/worker_supervisor_control_test.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_host_test.go","internal/localci/worker_transport_child.go","internal/localci/worker_transport_child_test.go","internal/localci/worker_transport_gate.go","internal/localci/worker_transport_gate_integration_test.go","internal/localci/worker_transport_gate_test.go","internal/localci/worker_transport_recovery.go","internal/localci/worker_transport_recovery_test.go","internal/localci/worker_transport_session.go","internal/localci/worker_transport_session_test.go","internal/operator/review_reconcile_test.go","internal/operator/store.go","internal/organization/analysis_work.go","internal/organization/inspect_review.go","internal/organization/inspect_review_test.go","internal/organization/occupancy_fence_test.go","internal/organization/ownership.go","internal/organization/ownership_inspection_test.go","internal/organization/review_attempt.go","internal/organization/review_attempt_test.go","internal/organization/review_call_intent.go","internal/organization/review_call_intent_test.go","internal/organization/review_disposition.go","internal/organization/review_disposition_test.go","internal/organization/review_execution.go","internal/organization/review_execution_test.go","internal/organization/review_findings.go","internal/organization/review_findings_test.go","internal/organization/review_observation.go","internal/organization/review_observation_result.go","internal/organization/review_observation_result_test.go","internal/organization/review_observation_test.go","internal/organization/review_observed_call.go","internal/organization/review_observed_call_test.go","internal/organization/review_occupancy.go","internal/organization/review_occupancy_test.go","internal/organization/review_queue.go","internal/organization/review_queue_claim.go","internal/organization/review_queue_claim_test.go","internal/organization/review_queue_supersession.go","internal/organization/review_queue_supersession_test.go","internal/organization/review_queue_test.go","internal/organization/review_request.go","internal/organization/review_request_test.go","internal/organization/review_runtime_admission_test.go","internal/organization/review_writer_custody_test.go","internal/organization/ruling_delivery.go","internal/organization/ruling_delivery_inventory.go","internal/organization/ruling_delivery_inventory_test.go","internal/organization/ruling_delivery_test.go","internal/organization/ruling_finalization.go","internal/organization/ruling_finalization_process_test.go","internal/organization/ruling_finalization_test.go","internal/organization/ruling_inventory.go","internal/organization/ruling_inventory_test.go","internal/organization/ruling_observation.go","internal/organization/ruling_observation_process_test.go","internal/organization/ruling_observation_test.go","internal/organization/ruling_request_authorization.go","internal/organization/ruling_request_authorization_test.go","internal/organization/work.go","internal/organization/work_ledger.go","internal/organization/work_ledger_git_test.go","internal/organization/work_ledger_read.go","internal/organization/work_ledger_read_test.go","internal/organization/work_ledger_ruling.go","internal/organization/work_ledger_ruling_test.go","internal/organization/work_ledger_test.go","internal/processidentity/identity_test.go","internal/processidentity/tree.go","internal/processidentity/tree_test.go","internal/reviewartifact/admission.go","internal/reviewartifact/findings.go","internal/reviewartifact/findings_test.go","internal/reviewartifact/git_source.go","internal/reviewartifact/git_source_test.go","internal/reviewartifact/request.go","internal/reviewartifact/request_test.go","internal/reviewartifact/scheduling.go","internal/reviewartifact/scheduling_test.go","internal/reviewartifact/source.go","internal/reviewartifact/source_test.go","internal/reviewartifact/synthesis.go","internal/reviewartifact/synthesis_test.go","internal/service/api.go","internal/service/architect_test.go","internal/service/architect_visibility.go","internal/service/ci_observation.go","internal/service/ci_observation_test.go","internal/service/coordinator.go","internal/service/operator.go","internal/service/operator_review_reconcile.go","internal/service/operator_review_reconcile_test.go","internal/service/operator_review_socket_test.go","internal/service/operator_runtime_observation.go","internal/service/operator_runtime_observation_test.go","internal/service/review_disposition_visibility_test.go","internal/service/review_publication.go","internal/service/review_publication_integration_test.go","internal/service/review_publication_sweep.go","internal/service/review_publication_sweep_test.go","internal/service/review_publication_test.go","internal/service/review_publication_visibility.go","internal/service/review_settlement.go","internal/service/review_settlement_test.go","internal/service/review_source.go","internal/service/review_source_test.go","internal/service/ruling_completion.go","internal/service/ruling_delivery.go","internal/service/ruling_delivery_test.go","internal/service/ruling_observation.go","internal/service/ruling_sources.go","internal/service/ruling_sources_test.go","internal/service/standing_recovery.go","internal/service/supervisor_isolation.go","internal/service/work_ledger.go","internal/service/work_ledger_config.go","internal/service/work_ledger_config_test.go","internal/service/work_ledger_read.go","internal/service/work_ledger_rule.go","internal/service/work_ledger_socket_test.go","internal/workledger/admission.go","internal/workledger/admission_test.go","internal/workledger/command.go","internal/workledger/command_guard_test.go","internal/workledger/command_test.go","internal/workledger/git_store.go","internal/workledger/git_store_files.go","internal/workledger/git_store_files_other.go","internal/workledger/git_store_test.go","internal/workledger/git_transaction_test.go","internal/workledger/history_preservation.go","internal/workledger/history_preservation_test.go","internal/workledger/lane_inventory.go","internal/workledger/lane_inventory_test.go","internal/workledger/lane_query.go","internal/workledger/lane_query_test.go","internal/workledger/learning_append.go","internal/workledger/learning_process_test.go","internal/workledger/learning_record.go","internal/workledger/learning_test.go","internal/workledger/message_process_test.go","internal/workledger/message_record.go","internal/workledger/message_record_test.go","internal/workledger/message_replay_test.go","internal/workledger/mixed_append.go","internal/workledger/mixed_append_test.go","internal/workledger/mixed_history_test.go","internal/workledger/query.go","internal/workledger/query_test.go","internal/workledger/read_audit.go","internal/workledger/read_audit_test.go","internal/workledger/read_set_audit.go","internal/workledger/read_set_audit_test.go","internal/workledger/record.go","internal/workledger/record_reader.go","internal/workledger/record_reader_test.go","internal/workledger/record_test.go","internal/workledger/reference_closure.go","internal/workledger/reference_closure_test.go","internal/workledger/ruling_admission.go","internal/workledger/ruling_answer_origin.go","internal/workledger/ruling_answer_origin_test.go","internal/workledger/ruling_append.go","internal/workledger/ruling_append_test.go","internal/workledger/ruling_closure.go","internal/workledger/ruling_closure_test.go","internal/workledger/ruling_history.go","internal/workledger/ruling_history_test.go","internal/workledger/ruling_intent.go","internal/workledger/ruling_intent_test.go","internal/workledger/ruling_number.go","internal/workledger/ruling_number_test.go","internal/workledger/ruling_origin.go","internal/workledger/ruling_origin_test.go","internal/workledger/ruling_pending.go","internal/workledger/ruling_pending_test.go","internal/workledger/ruling_process_test.go","internal/workledger/ruling_record.go","internal/workledger/ruling_record_test.go","internal/workledger/ruling_request.go","internal/workledger/ruling_request_identity.go","internal/workledger/ruling_request_test.go","internal/workledger/say_command.go","internal/workledger/say_command_test.go","internal/workledger/state_observation.go","internal/workledger/state_observation_test.go","internal/workledger/transaction_identity.go","internal/workledger/transaction_identity_test.go","internal/workledger/wire_query.go","internal/workledger/wire_query_test.go"],"pr_draft":true,"version":"3.18.1","title":"Prepare durable worker custody, reviews, and work history (#717/#719)","message":"Prepare durable worker custody, reviews, and work history (#717/#719)","timestamp":0,"sender":"matorclawson","author_email":""}
```


## source-delta.patch

```text
diff --git a/docs/work-ledger-lane-query.md b/docs/work-ledger-lane-query.md
index f3aedcbe..9c7e8b10 100644
--- a/docs/work-ledger-lane-query.md
+++ b/docs/work-ledger-lane-query.md
@@ -78,3 +78,28 @@ This inventory is currently a store API. Socket integration must retain canonica
 reader admission and audit every scope disclosed before returning it. In
 particular, attributed HELD/BLOCKED origins do not identify the actor currently
 permitted to act; that requires current runtime policy and lifecycle facts.
+
+The separate read-set audit format prepares multi-lane blocked/project
+responses. A trusted runtime caller supplies targets derived from the actual
+response; zero matches records an explicit empty set. The immutable audit binds
+all targets, canonical reader identity and any exact Architect ruling grant,
+Git snapshot, request/response digests and response size. Duplicate or foreign
+scopes, invalid reader custody, unknown snapshots and unsafe audit destinations
+refuse. Authority is rechecked after waiting and immediately before the write;
+callers must also recheck before disclosure. Each retransmission receives a new
+attempt ID. Raw response bodies are not duplicated in the audit journal.
+
+Existing single-target audits retain their original schema. The new writer is
+not yet socket integration: the blocked/project handler must derive the complete
+target set and withhold all bytes on audit refusal. An audit establishes neither
+delivery nor current permission to act on the described work.
+
+Organization ownership diagnostics have a separate InspectOwnershipStatusFor
+reader. It reports the same decoded current-claim or legacy-marker census as
+the existing reader but never quarantines corrupt bytes or creates locks,
+projections or repairs. Corruption still refuses; absent ownership does not
+create a root. Existing mutation paths retain their quarantine behavior.
+This diagnostic census does not establish private record custody, complete
+claim ancestry or permission to act. A stable actor observation still needs the
+existing ownership lock and independent canonical admission/endpoint checks.
+Legacy markers cannot supply missing packet or seat attribution.
diff --git a/internal/organization/ownership.go b/internal/organization/ownership.go
index f992aa5a..4302a27a 100644
--- a/internal/organization/ownership.go
+++ b/internal/organization/ownership.go
@@ -209,6 +209,10 @@ func (s Store) withOwnershipLock(fn func() error) error {
 // moved or deleted. Today's stuck keys therefore keep working and become
 // NAMEABLE in a refusal that used to be anonymous, with no migration pass.
 func (s Store) legacyOwnershipHead(key string) (OwnershipClaim, bool, error) {
+	return s.readLegacyOwnershipHead(key, true)
+}
+
+func (s Store) readLegacyOwnershipHead(key string, quarantine bool) (OwnershipClaim, bool, error) {
 	path, err := s.legacyOwnershipPath(key)
 	if err != nil {
 		return OwnershipClaim{}, false, err
@@ -229,7 +233,9 @@ func (s Store) legacyOwnershipHead(key string) (OwnershipClaim, bool, error) {
 	}
 	sessionID := strings.TrimSpace(string(data))
 	if sessionID == "" {
-		_ = s.quarantine("organization.ownership_claim_unreadable", data)
+		if quarantine {
+			_ = s.quarantine("organization.ownership_claim_unreadable", data)
+		}
 		return OwnershipClaim{}, false, ErrOwnershipClaimUnreadable
 	}
 	claim := OwnershipClaim{
@@ -250,6 +256,10 @@ func (s Store) legacyOwnershipHead(key string) (OwnershipClaim, bool, error) {
 // its own filename, is QUARANTINED AND REFUSED -- never assumed stale. Assuming
 // stale is how a live holder loses a key it still owns.
 func (s Store) ownershipHead(key string) (OwnershipClaim, bool, error) {
+	return s.readOwnershipHead(key, true)
+}
+
+func (s Store) readOwnershipHead(key string, quarantine bool) (OwnershipClaim, bool, error) {
 	dir, err := s.ownershipClaimsDir(key)
 	if err != nil {
 		return OwnershipClaim{}, false, err
@@ -275,7 +285,9 @@ func (s Store) ownershipHead(key string) (OwnershipClaim, bool, error) {
 		}
 		var claim OwnershipClaim
 		if json.Unmarshal(data, &claim) != nil || claim.Epoch != epoch {
-			_ = s.quarantine("organization.ownership_claim_unreadable", data)
+			if quarantine {
+				_ = s.quarantine("organization.ownership_claim_unreadable", data)
+			}
 			return OwnershipClaim{}, false, ErrOwnershipClaimUnreadable
 		}
 		if !found || claim.Epoch > head.Epoch {
@@ -286,7 +298,7 @@ func (s Store) ownershipHead(key string) (OwnershipClaim, bool, error) {
 	if found {
 		return head, true, nil
 	}
-	return s.legacyOwnershipHead(key)
+	return s.readLegacyOwnershipHead(key, quarantine)
 }
 
 // appendOwnershipClaim writes one epoch record and then PROVES the transition by
@@ -427,6 +439,19 @@ func (s Store) OwnershipStatusFor(key string) (OwnershipClaim, bool, error) {
 	return s.ownershipHead(key)
 }
 
+// InspectOwnershipStatusFor is the non-mutating diagnostic counterpart of
+// OwnershipStatusFor. Corrupt retained evidence refuses without quarantine,
+// repair, projection writes or lock creation. This is the same decoded census,
+// not proof of private record custody, complete ancestry or current permission.
+// Callers requiring a stable observation must hold the existing ownership lock;
+// execution still requires independent canonical admission and custody checks.
+func (s Store) InspectOwnershipStatusFor(key string) (OwnershipClaim, bool, error) {
+	if err := validateOwnershipKey(key); err != nil {
+		return OwnershipClaim{}, false, err
+	}
+	return s.readOwnershipHead(key, false)
+}
+
 // CloseSession is the GRACEFUL release, gated by the same capsule-and-subject
 // check OpenSession requires so a foreign seat cannot close another seat's key.
 // It is the easy case and it is NOT the one that matters: a release path that
diff --git a/internal/organization/ownership_inspection_test.go b/internal/organization/ownership_inspection_test.go
new file mode 100644
index 00000000..db132fcf
--- /dev/null
+++ b/internal/organization/ownership_inspection_test.go
@@ -0,0 +1,105 @@
+package organization
+
+import (
+	"bytes"
+	"errors"
+	"os"
+	"path/filepath"
+	"reflect"
+	"testing"
+)
+
+func TestOwnershipInspectionDoesNotQuarantineCorruptEvidence(t *testing.T) {
+	for _, mode := range []string{"claim", "epoch", "legacy"} {
+		t.Run(mode, func(t *testing.T) {
+			s := Store{Root: t.TempDir()}
+			key := "inspection"
+			var path string
+			raw := []byte("malformed claim")
+			if mode == "legacy" {
+				path, _ = s.legacyOwnershipPath(key)
+				raw = []byte(" \n")
+			} else {
+				dir, err := s.ownershipClaimsDir(key)
+				if err != nil {
+					t.Fatal(err)
+				}
+				path = filepath.Join(dir, "1.json")
+				if mode == "epoch" {
+					raw = []byte(`{"epoch":2}`)
+				}
+			}
+			if err := os.MkdirAll(filepath.Dir(path), 0700); err != nil {
+				t.Fatal(err)
+			}
+			if err := os.WriteFile(path, raw, 0600); err != nil {
+				t.Fatal(err)
+			}
+			for i := 0; i < 2; i++ {
+				claim, present, err := s.InspectOwnershipStatusFor(key)
+				if !errors.Is(err, ErrOwnershipClaimUnreadable) || present || !reflect.DeepEqual(claim, OwnershipClaim{}) {
+					t.Fatal("corruption became usable observation", claim, present, err)
+				}
+				mustNotExist(t, "read-only quarantine", filepath.Join(s.Root, "quarantine"))
+				mustNotExist(t, "read-only lock", filepath.Join(s.Root, ".ownership.lock"))
+				after, err := os.ReadFile(path)
+				if err != nil || !bytes.Equal(after, raw) {
+					t.Fatal("inspection repaired evidence", err)
+				}
+			}
+			// Preserve the existing mutation-path diagnostic behavior.
+			if _, _, err := s.OwnershipStatusFor(key); !errors.Is(err, ErrOwnershipClaimUnreadable) {
+				t.Fatal("writer refusal changed", err)
+			}
+			if _, err := os.Stat(filepath.Join(s.Root, "quarantine")); err != nil {
+				t.Fatal("writer quarantine disappeared", err)
+			}
+		})
+	}
+}
+
+func TestOwnershipInspectionMatchesHeldReleasedAndLegacyCensus(t *testing.T) {
+	s, p, b, packet := ownershipFixture(t, "inspection")
+	session := sessionFor(b, packet, "inspection-session", "2026-09-22T00:00:00Z")
+	if receipt, err := s.OpenSession(p, packet, session, b.CapsuleID, b.GitHubSubjectID); err != nil || receipt.Decision != "AUTHORIZED" {
+		t.Fatal(receipt, err)
+	}
+	for _, release := range []bool{false, true} {
+		if release {
+			receipt, err := s.CloseSession(p, packet, session, 1, b.CapsuleID, b.GitHubSubjectID, "2026-09-22T00:01:00Z")
+			if err != nil || receipt.Decision != "AUTHORIZED" {
+				t.Fatal(receipt, err)
+			}
+		}
+		expected, present, err := s.OwnershipStatusFor(packet.OwnershipKey)
+		if err != nil || !present {
+			t.Fatal(err)
+		}
+		got, present, err := s.InspectOwnershipStatusFor(packet.OwnershipKey)
+		if err != nil || !present || !reflect.DeepEqual(got, expected) {
+			t.Fatal("inspection changed census", got, err)
+		}
+	}
+	legacy, _ := s.legacyOwnershipPath("legacy")
+	if err := os.MkdirAll(filepath.Dir(legacy), 0700); err != nil {
+		t.Fatal(err)
+	}
+	if err := os.WriteFile(legacy, []byte("old-session\n"), 0600); err != nil {
+		t.Fatal(err)
+	}
+	got, present, err := s.InspectOwnershipStatusFor("legacy")
+	if err != nil || !present || got.SessionID != "old-session" || got.PacketID != "" || got.Seat != "" || got.Epoch != 1 {
+		t.Fatal("legacy observation invented attribution", got, err)
+	}
+}
+
+func TestOwnershipInspectionMissingRootAndUnsafeKeyWriteNothing(t *testing.T) {
+	s := Store{Root: filepath.Join(t.TempDir(), "absent")}
+	if _, present, err := s.InspectOwnershipStatusFor("missing"); err != nil || present {
+		t.Fatal("missing ownership", present, err)
+	}
+	if _, _, err := s.InspectOwnershipStatusFor("../escape"); !errors.Is(err, ErrOwnershipKeyInvalid) {
+		t.Fatal("unsafe key accepted", err)
+	}
+	mustNotExist(t, "inspection created root", s.Root)
+}
diff --git a/internal/workledger/read_set_audit.go b/internal/workledger/read_set_audit.go
new file mode 100644
index 00000000..bf5e8f00
--- /dev/null
+++ b/internal/workledger/read_set_audit.go
@@ -0,0 +1,120 @@
+package workledger
+
+import (
+	"context"
+	"crypto/rand"
+	"encoding/hex"
+	"encoding/json"
+	"fmt"
+	"path/filepath"
+	"reflect"
+	"time"
+)
+
+// ReadSetAudit describes one attempted disclosure across zero or more lanes.
+// Targets is explicit even for an empty result. It is derived by the trusted
+// runtime from the actual response, never supplied as authority by the peer.
+// Existing single-lane audits retain their original schema and Target field.
+type ReadSetAudit struct {
+	Schema         string       `json:"schema"`
+	ID             string       `json:"id"`
+	Reader         ReadIdentity `json:"reader"`
+	Targets        []Scope      `json:"targets"`
+	Method         string       `json:"method"`
+	Commit         string       `json:"commit"`
+	RequestDigest  string       `json:"request_digest"`
+	ResponseDigest string       `json:"response_digest"`
+	ResponseBytes  int          `json:"response_bytes"`
+	RecordedAt     time.Time    `json:"recorded_at"`
+}
+
+// AuditReadSet commits one immutable audit for a blocked/project response. The
+// caller must derive the complete target set from its selected response and
+// withhold all response bytes if auditing or the final authority recheck fails.
+// This records a disclosure attempt, not delivery or permission to act.
+func (s *GitStore) AuditReadSet(ctx context.Context, reader ReadIdentity, targets []Scope, method, commit string, request, response []byte, guard func() error) (ReadSetAudit, error) {
+	if guard == nil || (method != "blocked" && method != "project") || reader.Lane.Validate() != nil || reader.Lane.Organization != s.organization || reader.Lane.RecordRepository != s.repository || !gitObjectID.MatchString(commit) || len(targets) > MaxInventoryLanes || len(request) == 0 || len(request) > 64<<10 || len(response) == 0 || len(response) > MaxWireBytes {
+		return ReadSetAudit{}, ErrScope
+	}
+	for _, id := range []string{reader.SessionID, reader.PacketID, reader.Seat, reader.BindingID, reader.ProviderSessionID} {
+		if !opaque.MatchString(id) {
+			return ReadSetAudit{}, ErrScope
+		}
+	}
+	if reader.RulingAdmission != nil {
+		if reader.Seat != "architect" || reader.RulingAdmission.Validate() != nil || !reflect.DeepEqual(reader.RulingAdmission.Request.Scope, reader.Lane) {
+			return ReadSetAudit{}, ErrScope
+		}
+		grant := *reader.RulingAdmission
+		grant.Request.Scope.Issues = append([]int(nil), grant.Request.Scope.Issues...)
+		reader.RulingAdmission = &grant
+	}
+	reader.Lane.Issues = append([]int(nil), reader.Lane.Issues...)
+	copied := make([]Scope, len(targets))
+	seen := map[string]bool{}
+	for i, target := range targets {
+		if target.Validate() != nil || target.Organization != s.organization || target.RecordRepository != s.repository {
+			return ReadSetAudit{}, ErrScope
+		}
+		key := fmt.Sprintf("%s/%s/%d", target.Project, target.Stream, target.Number)
+		if seen[key] {
+			return ReadSetAudit{}, ErrScope
+		}
+		seen[key] = true
+		target.Issues = append([]int(nil), target.Issues...)
+		copied[i] = target
+	}
+	// Capture exact response identity before waiting for the checkout. The
+	// runtime retains ownership of the byte buffers throughout this call.
+	requestDigest, responseDigest, responseBytes := digest(request), digest(response), len(response)
+	unlock, err := lockCheckout(ctx, s.root, s.rootInfo)
+	if err != nil {
+		return ReadSetAudit{}, err
+	}
+	defer unlock()
+	if err := guard(); err != nil {
+		return ReadSetAudit{}, err
+	}
+	head, err := s.head(ctx)
+	if err != nil {
+		return ReadSetAudit{}, err
+	}
+	if _, err := s.run(ctx, []string{"GIT_GRAFT_FILE=/dev/null"}, nil, 4096, "-c", "core.commitGraph=false", "merge-base", "--is-ancestor", commit, head); err != nil {
+		return ReadSetAudit{}, ErrCursor
+	}
+	if err := ctx.Err(); err != nil {
+		return ReadSetAudit{}, err
+	}
+	if err := guard(); err != nil {
+		return ReadSetAudit{}, err
+	}
+	var nonce [16]byte
+	if _, err := rand.Read(nonce[:]); err != nil {
+		return ReadSetAudit{}, err
+	}
+	now := time.Now().UTC()
+	audit := ReadSetAudit{Schema: "zeo.work-ledger-read-set-audit/v1", ID: hex.EncodeToString(nonce[:]), Reader: reader, Targets: copied, Method: method, Commit: commit, RequestDigest: requestDigest, ResponseDigest: responseDigest, ResponseBytes: responseBytes, RecordedAt: now}
+	data, err := json.Marshal(audit)
+	if err != nil || len(data) > 64<<10 {
+		return ReadSetAudit{}, ErrStore
+	}
+	dir := s.control
+	for _, part := range []string{"", "reads", now.Format("2006-01-02")} {
+		if part != "" {
+			dir = filepath.Join(dir, part)
+		}
+		if err := privateDirectory(dir); err != nil {
+			return ReadSetAudit{}, err
+		}
+	}
+	if err := ctx.Err(); err != nil {
+		return ReadSetAudit{}, err
+	}
+	if err := guard(); err != nil {
+		return ReadSetAudit{}, err
+	}
+	if err := writeImmutable(filepath.Join(dir, audit.ID+".json"), data, 0600); err != nil {
+		return ReadSetAudit{}, err
+	}
+	return audit, nil
+}
diff --git a/internal/workledger/read_set_audit_test.go b/internal/workledger/read_set_audit_test.go
new file mode 100644
index 00000000..cdf77b1b
--- /dev/null
+++ b/internal/workledger/read_set_audit_test.go
@@ -0,0 +1,133 @@
+package workledger
+
+import (
+	"context"
+	"encoding/json"
+	"errors"
+	"os"
+	"path/filepath"
+	"reflect"
+	"strings"
+	"testing"
+)
+
+func TestReadSetAuditRetainsEveryTargetAndExplicitEmptySet(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	first := openFixture(t, s, scope, source)
+	reader := ReadIdentity{SessionID: "session", PacketID: "packet", Seat: "master", BindingID: "binding", ProviderSessionID: "provider", Lane: scope}
+	other := scope
+	other.Number++
+	targets := []Scope{scope, other}
+	request, response := []byte(`{"query":"blocked"}`), []byte(`{"lanes":["private detail"]}`)
+	calls := 0
+	guard := func() error { calls++; return nil }
+	audit, err := s.AuditReadSet(context.Background(), reader, targets, "blocked", first.Commit, request, response, guard)
+	if err != nil || calls != 3 || !reflect.DeepEqual(audit.Targets, targets) || !reflect.DeepEqual(audit.Reader, reader) || audit.RequestDigest != digest(request) || audit.ResponseDigest != digest(response) || audit.ResponseBytes != len(response) {
+		t.Fatal("incomplete disclosure audit", audit, err, calls)
+	}
+	path := filepath.Join(s.control, "reads", audit.RecordedAt.Format("2006-01-02"), audit.ID+".json")
+	raw, err := os.ReadFile(path)
+	var retained ReadSetAudit
+	if err != nil || json.Unmarshal(raw, &retained) != nil || !reflect.DeepEqual(retained, audit) || strings.Contains(string(raw), "private detail") {
+		t.Fatal("durable audit changed or retained raw body", err)
+	}
+	targets[0].Issues[0] = 1
+	reader.Lane.Issues[1] = 720
+	if !reflect.DeepEqual(retained, audit) {
+		t.Fatal("audit aliases caller scope")
+	}
+	empty, err := s.AuditReadSet(context.Background(), reader, nil, "blocked", first.Commit, request, []byte(`{"lanes":[]}`), guard)
+	if err != nil || empty.Targets == nil || len(empty.Targets) != 0 || empty.ID == audit.ID {
+		t.Fatal("empty result invented target or reused attempt", err)
+	}
+	raw, err = os.ReadFile(filepath.Join(s.control, "reads", empty.RecordedAt.Format("2006-01-02"), empty.ID+".json"))
+	if err != nil || !strings.Contains(string(raw), `"targets":[]`) {
+		t.Fatal("empty target set not explicit", err)
+	}
+	replay, err := s.AuditReadSet(context.Background(), reader, nil, "blocked", first.Commit, request, []byte(`{"lanes":[]}`), guard)
+	if err != nil || replay.ID == empty.ID || replay.ResponseDigest != empty.ResponseDigest {
+		t.Fatal("retransmission attempt not distinct", err)
+	}
+}
+
+func TestReadSetAuditRefusesScopeCustodyAndLateGuardLoss(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	first := openFixture(t, s, scope, source)
+	reader := ReadIdentity{SessionID: "session", PacketID: "packet", Seat: "master", BindingID: "binding", ProviderSessionID: "provider", Lane: scope}
+	for _, mode := range []string{"duplicate", "foreign-org", "foreign-repo", "too-many", "method", "reader", "grant"} {
+		t.Run(mode, func(t *testing.T) {
+			targets := []Scope{scope}
+			altered := reader
+			method := "project"
+			switch mode {
+			case "duplicate":
+				targets = append(targets, scope)
+			case "foreign-org":
+				targets[0].Organization = "foreign"
+			case "foreign-repo":
+				targets[0].RecordRepository = "foreign/org"
+			case "too-many":
+				targets = make([]Scope, MaxInventoryLanes+1)
+			case "method":
+				method = "chain"
+			case "reader":
+				altered.BindingID = "invalid#binding"
+			case "grant":
+				altered.RulingAdmission = &RulingAdmission{Schema: "zeo.work-ledger-ruling-admission/v1", Request: RecordReference{Scope: scope, Digest: first.RecordDigest}, QuestionID: "capacity"}
+			}
+			if _, err := s.AuditReadSet(context.Background(), altered, targets, method, first.Commit, []byte("request"), []byte("response"), func() error { return nil }); !errors.Is(err, ErrScope) {
+				t.Fatal("unsafe audit admitted", err)
+			}
+		})
+	}
+	calls := 0
+	lost := errors.New("binding expired")
+	_, err := s.AuditReadSet(context.Background(), reader, []Scope{scope}, "blocked", first.Commit, []byte("request"), []byte("response"), func() error {
+		calls++
+		if calls == 3 {
+			return lost
+		}
+		return nil
+	})
+	if !errors.Is(err, lost) || calls != 3 {
+		t.Fatal("late authority loss ignored", err, calls)
+	}
+	files, err := filepath.Glob(filepath.Join(s.control, "reads", "*", "*.json"))
+	if err != nil || len(files) != 0 {
+		t.Fatal("refused audit wrote an entry", files, err)
+	}
+	ctx, cancel := context.WithCancel(context.Background())
+	cancel()
+	if _, err := s.AuditReadSet(ctx, reader, nil, "blocked", first.Commit, []byte("request"), []byte("response"), func() error { return nil }); err == nil {
+		t.Fatal("canceled disclosure admitted")
+	}
+	if err := os.Chmod(filepath.Join(s.control, "reads"), 0777); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.AuditReadSet(context.Background(), reader, nil, "blocked", first.Commit, []byte("request"), []byte("response"), func() error { return nil }); err == nil {
+		t.Fatal("unsafe destination admitted")
+	}
+}
+
+func TestReadSetAuditRetainsArchitectGrantAndRejectsUnknownSnapshot(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	first := openFixture(t, s, scope, source)
+	grant := RulingAdmission{Schema: "zeo.work-ledger-ruling-admission/v1", Request: RecordReference{Scope: scope, Digest: first.RecordDigest}, QuestionID: "capacity"}
+	reader := ReadIdentity{SessionID: "session", PacketID: "packet", Seat: "architect", BindingID: "binding", ProviderSessionID: "provider", Lane: scope, RulingAdmission: &grant}
+	audit, err := s.AuditReadSet(context.Background(), reader, []Scope{scope}, "project", first.Commit, []byte("request"), []byte("response"), func() error { return nil })
+	if err != nil || !reflect.DeepEqual(audit.Reader.RulingAdmission, &grant) {
+		t.Fatal("lost ruling grant", err)
+	}
+	grant.Request.Scope.Issues[0] = 1
+	if audit.Reader.RulingAdmission.Request.Scope.Issues[0] == 1 || audit.Reader.Lane.Issues[0] == 1 || audit.Targets[0].Issues[0] == 1 {
+		t.Fatal("retained grant aliases caller")
+	}
+	before, _ := filepath.Glob(filepath.Join(s.control, "reads", "*", "*.json"))
+	if _, err := s.AuditReadSet(context.Background(), reader, nil, "blocked", strings.Repeat("f", 40), []byte("request"), []byte("response"), func() error { return nil }); !errors.Is(err, ErrCursor) {
+		t.Fatal("unknown snapshot accepted", err)
+	}
+	after, _ := filepath.Glob(filepath.Join(s.control, "reads", "*", "*.json"))
+	if len(before) != len(after) {
+		t.Fatal("unknown snapshot wrote audit")
+	}
+}

```


## output.log

```text
Note: switching to '2f95187291bf7d191b77efeb37276a41efa3af80'.

You are in 'detached HEAD' state. You can look around, make experimental
changes and commit them, and you can discard any commits you make in this
state without impacting any branches by switching back to a branch.

If you want to create a new branch to retain commits you create, you may
do so (now or later) by using -c with the switch command. Example:

  git switch -c <new-branch-name>

Or undo this operation with:

  git switch -

Turn off this advice by setting config variable advice.detachedHead to false

# workflow
[verification:L0:0s] + git config --global --add safe.directory /woodpecker/src
[verification:L1:0s] + test ! -e /var/run/docker.sock
[verification:L2:0s] + test -z "$SSH_AUTH_SOCK"
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "2f95187291bf7d191b77efeb37276a41efa3af80"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger -run "TestReadSetAudit|TestReadAudit|TestRulingReadAudit|TestLaneInventory|TestHistorical|TestLearning|TestLaneQuery|TestLaneStateObservation|TestRecordedStateReason" -count=1; go test -race ./internal/service -run TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline -count=1; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run "TestEvidencePromptMeasurement|TestReviewGenerationRetains|TestReviewGenerationBindsExactPromptMeasurement|TestReviewUsage|TestReviewTokenSettlement" -count=1; go test -race ./internal/lifecycle -run "TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run "TestOwnershipInspection|TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./cmd/zeo -run TestReviewSettlementConfiguration -count=1; go test -race ./internal/service -run "TestReviewSource|TestReviewSettlement" -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L10:3s] go: downloading modernc.org/sqlite v1.57.0
[verification:L11:7s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:8s] go: downloading github.com/google/uuid v1.6.0
[verification:L13:25s] go: downloading modernc.org/libc v1.74.4
[verification:L14:41s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L15:41s] go: downloading modernc.org/mathutil v1.7.1
[verification:L16:42s] go: downloading modernc.org/memory v1.11.0
[verification:L17:42s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L18:91s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	27.564s
[verification:L19:106s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	7.734s
[verification:L20:108s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.058s
[verification:L21:113s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	2.607s
[verification:L22:115s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.919s
[verification:L23:116s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.017s
[verification:L24:126s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	8.321s
[verification:L25:131s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	4.599s
[verification:L26:132s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	1.170s
[verification:L27:134s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.293s
[verification:L28:134s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L29:134s] go: downloading github.com/mattn/go-isatty v0.0.24
[verification:L30:135s] go: downloading golang.org/x/text v0.14.0
[verification:L31:150s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	1.052s
[verification:L32:152s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	1.406s
[verification:L33:220s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	68.433s
[verification:L34:267s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	45.797s
[verification:L35:268s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.327s
[verification:L36:287s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	18.974s
[verification:L37:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	44.876s
[verification:L38:334s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.252s
[verification:L39:336s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.364s
[verification:L40:390s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	53.762s
[verification:L41:392s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.030s
[verification:L42:392s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.347s
[verification:L43:503s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	110.163s
[verification:L44:503s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.110s
[verification:L45:503s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.379s
[verification:L46:503s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.035s
[verification:L47:503s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.405s
[verification:L48:503s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	8.391s
[verification:L49:503s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.041s
[verification:L50:503s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	49.874s
[verification:L51:539s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	66.915s
[verification:L52:539s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.166s
[verification:L53:599s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	93.827s
[verification:L54:608s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L55:624s] project registry valid
[verification:L56:624s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L57:624s]   zeo-app: PLANNED (verify-app)
[verification:L58:624s] [34mRunning Go Unit 1 gate...(B[m
[verification:L59:668s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.389s
[verification:L60:668s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.012s
[verification:L61:668s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.017s
[verification:L62:668s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.016s
[verification:L63:668s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L64:668s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L65:668s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L66:668s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.049s
[verification:L67:668s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L68:668s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.026s
[verification:L69:668s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L70:668s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.024s
[verification:L71:668s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L72:668s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.333s
[verification:L73:668s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.331s
[verification:L74:668s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.109s
[verification:L75:668s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.585s
[verification:L76:668s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.023s
[verification:L77:668s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.169s
[verification:L78:668s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.043s
[verification:L79:670s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.341s
[verification:L80:674s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.815s
[verification:L81:674s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.010s
[verification:L82:674s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.009s
[verification:L83:674s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.593s
[verification:L84:674s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L85:713s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	38.645s
[verification:L86:713s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	2.931s
[verification:L87:713s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.032s
[verification:L88:713s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.013s
[verification:L89:713s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.021s
[verification:L90:713s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.101s
[verification:L91:713s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.659s
[verification:L92:713s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.242s
[verification:L93:713s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	10.944s
[verification:L94:713s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.360s
[verification:L95:714s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.039s
[verification:L96:714s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.007s
[verification:L97:715s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.012s
[verification:L98:718s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.957s
[verification:L99:718s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.021s
[verification:L100:718s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.097s
[verification:L101:719s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.011s
[verification:L102:783s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	64.531s
[verification:L103:783s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.671s
[verification:L104:783s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.030s
[verification:L105:783s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.308s
[verification:L106:783s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.006s
[verification:L107:783s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	46.329s
[verification:L108:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	128.619s
[verification:L109:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.984s
[verification:L110:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.645s
[verification:L111:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.239s
[verification:L112:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.922s
[verification:L113:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.106s
[verification:L114:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	50.472s
[verification:L115:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.013s
[verification:L116:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.432s
[verification:L117:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.022s
[verification:L118:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.035s
[verification:L119:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.104s
[verification:L120:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.067s
[verification:L121:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.007s
[verification:L122:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.016s
[verification:L123:909s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L124:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.008s
[verification:L125:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.510s
[verification:L126:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.006s
[verification:L127:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.735s
[verification:L128:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.065s
[verification:L129:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.186s
[verification:L130:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.038s
[verification:L131:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.401s
[verification:L132:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.384s
[verification:L133:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.118s
[verification:L134:974s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	77.080s
[verification:L135:974s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.117s
[verification:L136:974s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.783s
[verification:L137:974s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.022s
[verification:L138:974s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.783s
[verification:L139:974s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.071s
[verification:L140:974s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.092s
[verification:L141:974s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	18.045s
[verification:L142:974s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.475s
[verification:L143:974s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.227s
[verification:L144:1071s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	102.220s
[verification:L145:1071s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.205s
[verification:L146:1071s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.926s
[verification:L147:1071s] [32m=== make verify-go GREEN ===(B[m
[verification:L148:1072s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L149:1072s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L150:1072s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L151:1072s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L152:1072s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L153:1072s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L154:1072s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L155:1072s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L156:1072s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L157:1072s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L158:1072s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L159:1072s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L160:1072s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L161:1072s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L162:1072s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L163:1072s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L164:1072s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L165:1072s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L166:1072s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L167:1072s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L168:1072s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L169:1072s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:371: process-handle signal; verify test owns the child
[verification:L170:1072s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:377: process-handle signal; verify test owns the child
[verification:L171:1072s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_usage_test.go:52: process-handle signal; verify test owns the child
[verification:L172:1072s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L173:1072s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L174:1072s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L175:1072s] ADVISORY /woodpecker/src/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
[verification:L176:1072s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L177:1072s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L178:1072s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L179:1072s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L180:1072s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L181:1072s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L182:1072s] ADVISORY /woodpecker/src/internal/lifecycle/review_usage_test.go:92: process-handle signal; verify test owns the child
[verification:L183:1072s] ADVISORY /woodpecker/src/internal/organization/ruling_finalization_process_test.go:132: self-scoped signal; verify child-test guard
[verification:L184:1072s] ADVISORY /woodpecker/src/internal/organization/ruling_observation_process_test.go:185: self-scoped signal; verify child-test guard
[verification:L185:1072s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L186:1072s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L187:1072s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L188:1072s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
[verification:L189:1072s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L190:1072s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L191:1072s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L192:1072s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L193:1072s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L194:1072s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L195:1072s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L196:1072s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L197:1072s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L198:1072s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L199:1072s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L200:1072s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L201:1072s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L202:1072s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L203:1072s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L204:1072s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L205:1072s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L206:1072s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L207:1072s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L208:1072s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L209:1072s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L210:1072s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L211:1072s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L212:1072s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L213:1072s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L214:1072s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L215:1072s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L216:1072s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L217:1072s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L218:1072s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L219:1072s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L220:1072s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L221:1072s] 
[verification:L222:1072s] [32m=== make verify GREEN (registry + active projects) ===(B[m


```
