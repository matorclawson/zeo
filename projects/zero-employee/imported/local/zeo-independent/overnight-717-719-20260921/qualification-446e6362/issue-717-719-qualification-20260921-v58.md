
## qualification-summary.md

````
# #717/#719 settlement process-exit qualification

Head 446e636269fb8425d4a48f3920244df758f5f91f, base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b, PR https://github.com/rodriveracom/zero-employee/pull/138.

This delta adds actual child-process exit tests at the token settlement writer's before/after-commit boundaries. The child exits42 without Go defers, including lock release; the parent waits for that exact exit and reopens the runtime store. Before commit the journal is unchanged; after commit the original receipt survives and replay does not charge twice. Jobs, outbox, operational receipts and prior postings remain unchanged. This tests process exit, not power loss, full daemon restart or production backend capacity. Production settlement code is unchanged from30db359a.

Full isolated zeoci PASSED 2026-09-22T08:49:54.802296Z–09:05:40.892292Z. Request9b3dc56f7980f72bc4df314ac86b394d03ae7a7c271fd0314f761333b3c43704; plan ci-review-446e6362-v1 digest21517e315af83a18fe0fd75eda0d9a4991450b8dca1c336ce9bd22bf469252a9. SourceSHA25614096ce08423c0ebde3ff8c15fa9e6ec387b902799419e1d6263777d3cf2247b; signed output28044bytes SHA2560964b08f31f30e9deb63657f15d2c5899a44185294dfe20b321efa4459c67014. Qualified CLI verified receipt; source/output hashes and size matched.

Focused settlement/process/usage/prompt tests passed1.963s,budget/recovery1.974s,five automatic ruling-completion repetitions69.108s; source/queue/ledger/provider/socket suites,all13race packages,sixDarwin cross-compiles and make verify GREEN passed. Lifecycle73.900s/service97.207s fullrace. Candidate ran as nobody in admitted pinned zeoci. Cross-compilation is not native execution.

Preflight08:49:25Z host8340948KiB/root1315188/docker23680684 above floors,NTPyes/lima-guestagent noCAP_SYS_TIME/idle/pinsmatched. Retained archive retained-9b3dc56f/guest.tar.gz SHA256103cde1b7b87e90ae7a1b113ee2d5e3255d795a1a35319afc6c44488cf3f4714; archived source exact,outcome0,worker27464bytes exact signed-output suffix. Post09:07:57Z clock/capability/idle checks passed. Qualified retirement09:07:58.087697Z retained host evidence.

Receipt-bound PUBLISHED sha256:0ed5dd7c0680fbc2c8c1c4a649b0f9c40b1e2ae488f705d1bf941a6b4e55373b; independent remote exact. Woodpecker88 RUNNING exacthead,pipeline1010/workflow207/agent4,clone1001SUCCESS/fullgate1002RUNNING,authenticatedHTTP200/GitHubpending. https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/88/1. Terminal provider success and App attestation are not claimed.

Prior30db359a also passed Woodpecker87 (terminal v57, elders5773788171). That success does not qualify this newer head.

Both issues remain incomplete. Context-aware lock waiting and protected settlement supervisor are separately prepared atccf1b786 and UNQUALIFIED/UNPUBLISHED. Production invocation/live acceptance, correction lineage, whole-job time/pricing/panels/retries and broader production observer/queue/worker,ledger/mirror/distillation/retention,native/recovery/operator scope remain. Explicit delegation covers this existing-zeoci qualification/publication. No merge,activation,controller retry,credential/ruleset,owner,act9,DuckTyper or new-venue act occurred. Original operator checkout untouched.

````

## gate-plan.json

````
{
  "check_name": "ci/zeo/runtime",
  "colima": {
    "path": "/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima",
    "sha256": "55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf"
  },
  "commands": [
    "mkdir -m 0777 /tmp/zeo-publication",
    "chown -R nobody:$(id -g nobody) /woodpecker/src",
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run \"TestEvidencePromptMeasurement|TestReviewGenerationRetains|TestReviewGenerationBindsExactPromptMeasurement|TestReviewUsage|TestReviewTokenSettlement\" -count=1; go test -race ./internal/lifecycle -run \"TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure\" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run \"TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission\" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./internal/service -run TestReviewSource -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run \"TestPreparedTransaction|TestRuling|TestTransactionIdentity\" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run \"TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket\" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-446e6362-v1",
  "image": "sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a",
  "profile": "zeoci",
  "repository": "rodriveracom/zero-employee",
  "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-review-reliability-20260921",
  "schema": "zeo.ci-plan/v1",
  "timeout_seconds": 1800,
  "worker_binary": ".local/bin/woodpecker-cli",
  "worker_sha256": "576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6"
}

````

## request.json

````
{"schema":"zeo.ci-request/v1","id":"9b3dc56f7980f72bc4df314ac86b394d03ae7a7c271fd0314f761333b3c43704","plan_id":"ci-review-446e6362-v1","plan_digest":"21517e315af83a18fe0fd75eda0d9a4991450b8dca1c336ce9bd22bf469252a9","repository":"rodriveracom/zero-employee","head_sha":"446e636269fb8425d4a48f3920244df758f5f91f","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"14096ce08423c0ebde3ff8c15fa9e6ec387b902799419e1d6263777d3cf2247b","generation":"reviewsettlementprocess1","created_at":"2026-09-22T08:49:41.200788Z"}

````

## receipt.json

````
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"9b3dc56f7980f72bc4df314ac86b394d03ae7a7c271fd0314f761333b3c43704","plan_id":"ci-review-446e6362-v1","plan_digest":"21517e315af83a18fe0fd75eda0d9a4991450b8dca1c336ce9bd22bf469252a9","repository":"rodriveracom/zero-employee","head_sha":"446e636269fb8425d4a48f3920244df758f5f91f","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"14096ce08423c0ebde3ff8c15fa9e6ec387b902799419e1d6263777d3cf2247b","generation":"reviewsettlementprocess1","created_at":"2026-09-22T08:49:41.200788Z"},"plan_digest":"21517e315af83a18fe0fd75eda0d9a4991450b8dca1c336ce9bd22bf469252a9","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-22T08:49:54.802296Z","completed_at":"2026-09-22T09:05:40.892292Z","log_digest":"0964b08f31f30e9deb63657f15d2c5899a44185294dfe20b321efa4459c67014","log_bytes":28044,"signature":"k3McOGttPAWL0Cq6+U2GA0dtDMHmfulU+v9ihyGBEd+nmM3fBAQnuOi7JRXEL1DlFCF7RUh8Y8tXtW3LQC2QAA=="}

````

## publication.json

````
{"receipt_digest":"sha256:0ed5dd7c0680fbc2c8c1c4a649b0f9c40b1e2ae488f705d1bf941a6b4e55373b","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"9b3dc56f7980f72bc4df314ac86b394d03ae7a7c271fd0314f761333b3c43704","sha":"446e636269fb8425d4a48f3920244df758f5f91f","state":"PUBLISHED"}

````

## retirement.json

````
{"request_id":"9b3dc56f7980f72bc4df314ac86b394d03ae7a7c271fd0314f761333b3c43704","receipt_digest":"0ed5dd7c0680fbc2c8c1c4a649b0f9c40b1e2ae488f705d1bf941a6b4e55373b","retired_at":"2026-09-22T09:07:58.087697Z","retirement_helper":{"binary":"/home/rodbot.guest/.local/lib/zeo-ci-guest/7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455/zeo-ci-guest","sha256":"7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455"}}

````

## preflight.txt

````
Tue Sep 22 08:49:25 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17889676   1315188      94% /
/dev/vdb1         40971488 15177372  23680684      40% /var/lib/docker
576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6  /home/rodbot.guest/.local/bin/woodpecker-cli
sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a

````

## host-capacity.txt

````
Filesystem   1024-blocks      Used Available Capacity  Mounted on
/dev/disk3s5   482797652 450837288   8340948    99%    /System/Volumes/Data

````

## post-clock.txt

````
Tue Sep 22 09:07:57 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17971936   1232928      94% /
/dev/vdb1         40971488 15177384  23680672      40% /var/lib/docker

````

## archive.sha256

````
103cde1b7b87e90ae7a1b113ee2d5e3255d795a1a35319afc6c44488cf3f4714  /Volumes/AIPEMedia1/zeo-independent/overnight-717-719-20260921/retained-9b3dc56f/guest.tar.gz

````

## remote-ref.json

````
{"ref":"refs/heads/principal/ci-review-reliability-20260921","node_id":"REF_kwDOTyiKvdoAM3JlZnMvaGVhZHMvcHJpbmNpcGFsL2NpLXJldmlldy1yZWxpYWJpbGl0eS0yMDI2MDkyMQ","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/ci-review-reliability-20260921","object":{"sha":"446e636269fb8425d4a48f3920244df758f5f91f","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/446e636269fb8425d4a48f3920244df758f5f91f"}}
````

## github-status.json

````
{"state":"pending","statuses":[{"url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/446e636269fb8425d4a48f3920244df758f5f91f","avatar_url":"https://avatars.githubusercontent.com/oa/3856991?v=4","id":54650923436,"node_id":"SC_kwDOTyiKvc8AAAAMuXLprA","state":"pending","description":"Pipeline is running","target_url":"https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/88/1","context":"ci/woodpecker/pr/runtime-go-v1","created_at":"2026-09-22T09:08:36Z","updated_at":"2026-09-22T09:08:36Z"}],"sha":"446e636269fb8425d4a48f3920244df758f5f91f","total_count":1,"repository":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments"},"commit_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/446e636269fb8425d4a48f3920244df758f5f91f","url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/446e636269fb8425d4a48f3920244df758f5f91f/status"}
````

## woodpecker-88-running.json

````
{"id":1010,"number":88,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"running","errors":null,"created":1790068112,"updated":1790068115,"started":1790068115,"finished":0,"deploy_to":"","deploy_task":"","commit":"446e636269fb8425d4a48f3920244df758f5f91f","branch":"main","rerun_count":0,"ref":"refs/pull/138/merge","refspec":"principal/ci-review-reliability-20260921:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/138","reviewed_by":"","reviewed":0,"workflows":[{"id":207,"pipeline_id":1010,"pid":1,"name":"runtime-go-v1","state":"running","started":1790068115,"agent_id":4,"children":[{"id":1001,"uuid":"01M345ZG5PCYJPPRB6V5JFZ9DG","pipeline_id":1010,"pid":2,"ppid":1,"name":"git","state":"success","exit_code":0,"started":1790068116,"finished":1790068125,"type":"clone"},{"id":1002,"uuid":"01M345ZG5PCYJPPRB6V7RFREVF","pipeline_id":1010,"pid":3,"ppid":1,"name":"runtime-full-go-gate","state":"running","exit_code":0,"started":1790068125,"type":"commands"}]}],"changed_files":[".release/ci-review-reliability-717-719.md","Makefile","app/Operator/OperatorRuntimeObservation.swift","app/Operator/OperatorRuntimeStatusView.swift","app/Operator/OperatorWorkspaceViews.swift","app/OperatorTests/OperatorClientTests.swift","cmd/zeo/ci_local.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","cmd/zeo/delivery_policy.go","cmd/zeo/main.go","cmd/zeo/work_ledger_flags_test.go","contracts/organization_attempt.schema.json","contracts/organization_review_test.go","contracts/organization_work_packet.schema.json","contracts/ruling_admission_test.go","contracts/work_ledger_test.go","docs/ci-review-reliability-20260921.md","docs/operator-review-reconciliation-719.md","docs/work-ledger-runtime.md","docs/worker-custody-recovery-717.md","internal/authorityjson/decode.go","internal/authorityjson/decode_test.go","internal/contextledger/integrity_test.go","internal/contextledger/ledger.go","internal/contextledger/storage.go","internal/corpus/lint.go","internal/corpus/relations.go","internal/corpus/relations_revision_test.go","internal/delivery/authority_store.go","internal/delivery/authority_store_test.go","internal/delivery/github_client.go","internal/delivery/lifecycle_diagnostic.go","internal/delivery/local_ci.go","internal/delivery/local_ci_test.go","internal/delivery/provider_diagnostic_test.go","internal/delivery/review_budget_directory_test.go","internal/delivery/review_github.go","internal/delivery/review_github_comment.go","internal/delivery/review_github_comment_test.go","internal/delivery/review_github_credentials.go","internal/delivery/review_github_credentials_test.go","internal/delivery/review_github_lazy_test.go","internal/delivery/review_github_pagination.go","internal/delivery/review_github_pagination_test.go","internal/delivery/review_github_source.go","internal/delivery/review_github_source_test.go","internal/delivery/review_github_test.go","internal/delivery/review_github_transport.go","internal/delivery/review_github_transport_test.go","internal/delivery/review_publication.go","internal/delivery/review_publication_adapter_integration_test.go","internal/delivery/review_publication_budget.go","internal/delivery/review_publication_budget_inspect.go","internal/delivery/review_publication_budget_test.go","internal/delivery/review_publication_execution.go","internal/delivery/review_publication_execution_test.go","internal/delivery/review_publication_inspect.go","internal/delivery/review_publication_inspect_test.go","internal/delivery/review_publication_policy.go","internal/delivery/review_publication_policy_test.go","internal/delivery/review_publication_reconcile_test.go","internal/delivery/review_publication_render.go","internal/delivery/review_publication_render_test.go","internal/delivery/review_publication_test.go","internal/delivery/review_publisher_selection_test.go","internal/delivery/server_discovery_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_projection.go","internal/delivery/server_projection_pinned.go","internal/delivery/server_projection_test.go","internal/delivery/server_source.go","internal/delivery/server_source_report_test.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/inferenceadapter/adapter.go","internal/inferenceadapter/response.go","internal/inferenceadapter/response_test.go","internal/inferenceadapter/review.go","internal/inferenceadapter/review_test.go","internal/lifecycle/claude.go","internal/lifecycle/claude_test.go","internal/lifecycle/codex.go","internal/lifecycle/codex_test.go","internal/lifecycle/controller.go","internal/lifecycle/endpoint_state_fence_test.go","internal/lifecycle/evidence_assignment.go","internal/lifecycle/evidence_assignment_test.go","internal/lifecycle/evidence_capability_test.go","internal/lifecycle/evidence_delivery.go","internal/lifecycle/evidence_generation.go","internal/lifecycle/evidence_generation_admission_test.go","internal/lifecycle/evidence_map.go","internal/lifecycle/evidence_outcome.go","internal/lifecycle/evidence_outcome_test.go","internal/lifecycle/evidence_ownership.go","internal/lifecycle/evidence_request.go","internal/lifecycle/evidence_request_test.go","internal/lifecycle/evidence_resources.go","internal/lifecycle/evidence_schedule.go","internal/lifecycle/evidence_transaction.go","internal/lifecycle/evidence_transaction_test.go","internal/lifecycle/evidence_usage.go","internal/lifecycle/evidence_usage_test.go","internal/lifecycle/evidence_work.go","internal/lifecycle/evidence_worker.go","internal/lifecycle/exceptional_recovery.go","internal/lifecycle/exceptional_recovery_test.go","internal/lifecycle/peer_admission.go","internal/lifecycle/peer_admission_test.go","internal/lifecycle/provider_operations.go","internal/lifecycle/provider_operations_test.go","internal/lifecycle/provider_peer.go","internal/lifecycle/provider_peer_test.go","internal/lifecycle/provider_transition.go","internal/lifecycle/provider_transition_poll_test.go","internal/lifecycle/review_admission.go","internal/lifecycle/review_admission_test.go","internal/lifecycle/review_assignment.go","internal/lifecycle/review_assignment_test.go","internal/lifecycle/review_budget.go","internal/lifecycle/review_budget_test.go","internal/lifecycle/review_delivery.go","internal/lifecycle/review_delivery_test.go","internal/lifecycle/review_execution_binding.go","internal/lifecycle/review_execution_binding_test.go","internal/lifecycle/review_generation.go","internal/lifecycle/review_generation_admission.go","internal/lifecycle/review_generation_admission_test.go","internal/lifecycle/review_generation_test.go","internal/lifecycle/review_input.go","internal/lifecycle/review_input_test.go","internal/lifecycle/review_launch_test.go","internal/lifecycle/review_profile.go","internal/lifecycle/review_profile_test.go","internal/lifecycle/review_publication_material.go","internal/lifecycle/review_publication_source.go","internal/lifecycle/review_recovery_test.go","internal/lifecycle/review_result.go","internal/lifecycle/review_result_test.go","internal/lifecycle/review_selection.go","internal/lifecycle/review_selection_integration_test.go","internal/lifecycle/review_selection_test.go","internal/lifecycle/review_settlement.go","internal/lifecycle/review_settlement_process_test.go","internal/lifecycle/review_settlement_test.go","internal/lifecycle/review_source_admission.go","internal/lifecycle/review_transaction_fence.go","internal/lifecycle/review_transaction_fence_test.go","internal/lifecycle/review_usage.go","internal/lifecycle/review_usage_test.go","internal/lifecycle/ruling_completion.go","internal/lifecycle/ruling_completion_test.go","internal/lifecycle/ruling_delivery.go","internal/lifecycle/ruling_delivery_test.go","internal/lifecycle/store.go","internal/localci/authority_decode_test.go","internal/localci/external_storage.go","internal/localci/model.go","internal/localci/runner.go","internal/localci/server_policy.go","internal/localci/server_range_test.go","internal/localci/storage_observation.go","internal/localci/storage_observation_test.go","internal/localci/store.go","internal/localci/worker_admission.go","internal/localci/worker_admission_custody.go","internal/localci/worker_admission_custody_test.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_control_root_test.go","internal/localci/worker_custodian.go","internal/localci/worker_custodian_test.go","internal/localci/worker_custody_identity.go","internal/localci/worker_custody_identity_test.go","internal/localci/worker_custody_lifetime_test.go","internal/localci/worker_custody_observation.go","internal/localci/worker_custody_observation_test.go","internal/localci/worker_custody_reservation_test.go","internal/localci/worker_drain_active.go","internal/localci/worker_drain_active_test.go","internal/localci/worker_drain_episode.go","internal/localci/worker_drain_episode_test.go","internal/localci/worker_drain_observation.go","internal/localci/worker_drain_observation_test.go","internal/localci/worker_hold_connections_test.go","internal/localci/worker_install_test.go","internal/localci/worker_inventory.go","internal/localci/worker_inventory_test.go","internal/localci/worker_launchd.go","internal/localci/worker_launchd_test.go","internal/localci/worker_live_preconditions_test.go","internal/localci/worker_migration_host_test.go","internal/localci/worker_owner_ambiguity_test.go","internal/localci/worker_owner_release.go","internal/localci/worker_owner_release_inspect.go","internal/localci/worker_owner_release_inspect_test.go","internal/localci/worker_owner_release_test.go","internal/localci/worker_owner_rename_darwin.go","internal/localci/worker_owner_rename_linux.go","internal/localci/worker_owner_rename_other.go","internal/localci/worker_owner_retirement_test.go","internal/localci/worker_park_drained.go","internal/localci/worker_park_drained_test.go","internal/localci/worker_reconcile_next.go","internal/localci/worker_reconcile_next_host_test.go","internal/localci/worker_reconcile_next_test.go","internal/localci/worker_reconciliation_completion.go","internal/localci/worker_reconciliation_completion_test.go","internal/localci/worker_scheduling_hold.go","internal/localci/worker_scheduling_hold_test.go","internal/localci/worker_ssh_diagnostic.go","internal/localci/worker_ssh_diagnostic_test.go","internal/localci/worker_supervisor_client.go","internal/localci/worker_supervisor_client_test.go","internal/localci/worker_supervisor_control.go","internal/localci/worker_supervisor_control_test.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_host_test.go","internal/localci/worker_transport_child.go","internal/localci/worker_transport_child_test.go","internal/localci/worker_transport_gate.go","internal/localci/worker_transport_gate_integration_test.go","internal/localci/worker_transport_gate_test.go","internal/localci/worker_transport_recovery.go","internal/localci/worker_transport_recovery_test.go","internal/localci/worker_transport_session.go","internal/localci/worker_transport_session_test.go","internal/operator/review_reconcile_test.go","internal/operator/store.go","internal/organization/analysis_work.go","internal/organization/inspect_review.go","internal/organization/inspect_review_test.go","internal/organization/occupancy_fence_test.go","internal/organization/ownership.go","internal/organization/review_attempt.go","internal/organization/review_attempt_test.go","internal/organization/review_call_intent.go","internal/organization/review_call_intent_test.go","internal/organization/review_disposition.go","internal/organization/review_disposition_test.go","internal/organization/review_execution.go","internal/organization/review_execution_test.go","internal/organization/review_findings.go","internal/organization/review_findings_test.go","internal/organization/review_observation.go","internal/organization/review_observation_result.go","internal/organization/review_observation_result_test.go","internal/organization/review_observation_test.go","internal/organization/review_observed_call.go","internal/organization/review_observed_call_test.go","internal/organization/review_occupancy.go","internal/organization/review_occupancy_test.go","internal/organization/review_queue.go","internal/organization/review_queue_claim.go","internal/organization/review_queue_claim_test.go","internal/organization/review_queue_supersession.go","internal/organization/review_queue_supersession_test.go","internal/organization/review_queue_test.go","internal/organization/review_request.go","internal/organization/review_request_test.go","internal/organization/review_runtime_admission_test.go","internal/organization/review_writer_custody_test.go","internal/organization/ruling_delivery.go","internal/organization/ruling_delivery_inventory.go","internal/organization/ruling_delivery_inventory_test.go","internal/organization/ruling_delivery_test.go","internal/organization/ruling_finalization.go","internal/organization/ruling_finalization_process_test.go","internal/organization/ruling_finalization_test.go","internal/organization/ruling_inventory.go","internal/organization/ruling_inventory_test.go","internal/organization/ruling_observation.go","internal/organization/ruling_observation_process_test.go","internal/organization/ruling_observation_test.go","internal/organization/ruling_request_authorization.go","internal/organization/ruling_request_authorization_test.go","internal/organization/work.go","internal/organization/work_ledger.go","internal/organization/work_ledger_git_test.go","internal/organization/work_ledger_read.go","internal/organization/work_ledger_read_test.go","internal/organization/work_ledger_ruling.go","internal/organization/work_ledger_ruling_test.go","internal/organization/work_ledger_test.go","internal/processidentity/identity_test.go","internal/processidentity/tree.go","internal/processidentity/tree_test.go","internal/reviewartifact/admission.go","internal/reviewartifact/findings.go","internal/reviewartifact/findings_test.go","internal/reviewartifact/git_source.go","internal/reviewartifact/git_source_test.go","internal/reviewartifact/request.go","internal/reviewartifact/request_test.go","internal/reviewartifact/scheduling.go","internal/reviewartifact/scheduling_test.go","internal/reviewartifact/source.go","internal/reviewartifact/source_test.go","internal/reviewartifact/synthesis.go","internal/reviewartifact/synthesis_test.go","internal/service/api.go","internal/service/architect_test.go","internal/service/architect_visibility.go","internal/service/ci_observation.go","internal/service/ci_observation_test.go","internal/service/coordinator.go","internal/service/operator.go","internal/service/operator_review_reconcile.go","internal/service/operator_review_reconcile_test.go","internal/service/operator_review_socket_test.go","internal/service/operator_runtime_observation.go","internal/service/operator_runtime_observation_test.go","internal/service/review_disposition_visibility_test.go","internal/service/review_publication.go","internal/service/review_publication_integration_test.go","internal/service/review_publication_sweep.go","internal/service/review_publication_sweep_test.go","internal/service/review_publication_test.go","internal/service/review_publication_visibility.go","internal/service/review_source.go","internal/service/review_source_test.go","internal/service/ruling_completion.go","internal/service/ruling_delivery.go","internal/service/ruling_delivery_test.go","internal/service/ruling_observation.go","internal/service/ruling_sources.go","internal/service/ruling_sources_test.go","internal/service/standing_recovery.go","internal/service/supervisor_isolation.go","internal/service/work_ledger.go","internal/service/work_ledger_config.go","internal/service/work_ledger_config_test.go","internal/service/work_ledger_read.go","internal/service/work_ledger_rule.go","internal/service/work_ledger_socket_test.go","internal/workledger/admission.go","internal/workledger/admission_test.go","internal/workledger/command.go","internal/workledger/command_guard_test.go","internal/workledger/command_test.go","internal/workledger/git_store.go","internal/workledger/git_store_files.go","internal/workledger/git_store_files_other.go","internal/workledger/git_store_test.go","internal/workledger/git_transaction_test.go","internal/workledger/message_process_test.go","internal/workledger/message_record.go","internal/workledger/message_record_test.go","internal/workledger/message_replay_test.go","internal/workledger/mixed_append.go","internal/workledger/mixed_append_test.go","internal/workledger/mixed_history_test.go","internal/workledger/query.go","internal/workledger/query_test.go","internal/workledger/read_audit.go","internal/workledger/read_audit_test.go","internal/workledger/record.go","internal/workledger/record_reader.go","internal/workledger/record_reader_test.go","internal/workledger/record_test.go","internal/workledger/reference_closure.go","internal/workledger/reference_closure_test.go","internal/workledger/ruling_admission.go","internal/workledger/ruling_answer_origin.go","internal/workledger/ruling_answer_origin_test.go","internal/workledger/ruling_append.go","internal/workledger/ruling_append_test.go","internal/workledger/ruling_closure.go","internal/workledger/ruling_closure_test.go","internal/workledger/ruling_history.go","internal/workledger/ruling_history_test.go","internal/workledger/ruling_intent.go","internal/workledger/ruling_intent_test.go","internal/workledger/ruling_number.go","internal/workledger/ruling_number_test.go","internal/workledger/ruling_origin.go","internal/workledger/ruling_origin_test.go","internal/workledger/ruling_pending.go","internal/workledger/ruling_pending_test.go","internal/workledger/ruling_process_test.go","internal/workledger/ruling_record.go","internal/workledger/ruling_record_test.go","internal/workledger/ruling_request.go","internal/workledger/ruling_request_identity.go","internal/workledger/ruling_request_test.go","internal/workledger/say_command.go","internal/workledger/say_command_test.go","internal/workledger/transaction_identity.go","internal/workledger/transaction_identity_test.go","internal/workledger/wire_query.go","internal/workledger/wire_query_test.go"],"pr_draft":true,"version":"3.18.1","title":"Prepare durable worker custody, reviews, and work history (#717/#719)","message":"Prepare durable worker custody, reviews, and work history (#717/#719)","timestamp":0,"sender":"matorclawson","author_email":""}
````

## source-delta.patch

````
diff --git a/internal/lifecycle/review_settlement_process_test.go b/internal/lifecycle/review_settlement_process_test.go
new file mode 100644
index 00000000..c4979b26
--- /dev/null
+++ b/internal/lifecycle/review_settlement_process_test.go
@@ -0,0 +1,89 @@
+package lifecycle
+
+import (
+	"context"
+	"encoding/json"
+	"errors"
+	"os"
+	"os/exec"
+	"path/filepath"
+	"reflect"
+	"testing"
+	"time"
+)
+
+// Runs only in a child of the isolated qualification test. os.Exit deliberately
+// skips Go defers, including the transaction lock release.
+func TestReviewTokenSettlementProcessChild(t *testing.T) {
+	phase := os.Getenv("ZEO_SETTLEMENT_TEST_PHASE")
+	if phase == "" {
+		return
+	}
+	s, err := NewStore(os.Getenv("ZEO_SETTLEMENT_TEST_ROOT"))
+	if err != nil {
+		t.Fatal(err)
+	}
+	var profile EvidenceProfile
+	if err := json.Unmarshal([]byte(os.Getenv("ZEO_SETTLEMENT_TEST_PROFILE")), &profile); err != nil {
+		t.Fatal(err)
+	}
+	_, err = s.settleReviewTokens("usage-reader-job", "usage-settler", profile, func(stage string) {
+		if stage == phase {
+			os.Exit(42)
+		}
+	})
+	t.Fatalf("child did not reach requested boundary: %v", err)
+}
+
+func TestReviewTokenSettlementProcessExitRecovery(t *testing.T) {
+	for _, phase := range []string{"before-commit", "after-commit"} {
+		t.Run(phase, func(t *testing.T) {
+			s, _, profile, job, _, _ := reviewUsageFixture(t, testReviewSettlementPolicy())
+			before, err := s.readEvidenceState()
+			if err != nil {
+				t.Fatal(err)
+			}
+			encoded, err := json.Marshal(profile)
+			if err != nil {
+				t.Fatal(err)
+			}
+			ctx, cancel := context.WithTimeout(context.Background(), 20*time.Second)
+			defer cancel()
+			child := exec.CommandContext(ctx, os.Args[0], "-test.run=^TestReviewTokenSettlementProcessChild$")
+			child.Env = append(os.Environ(), "ZEO_SETTLEMENT_TEST_PHASE="+phase, "ZEO_SETTLEMENT_TEST_ROOT="+filepath.Dir(s.Root), "ZEO_SETTLEMENT_TEST_PROFILE="+string(encoded))
+			output, err := child.CombinedOutput()
+			var exit *exec.ExitError
+			if !errors.As(err, &exit) || exit.ExitCode() != 42 || ctx.Err() != nil {
+				t.Fatalf("child boundary: %v, context %v, output %s", err, ctx.Err(), output)
+			}
+			reopened, err := NewStore(filepath.Dir(s.Root))
+			if err != nil {
+				t.Fatal(err)
+			}
+			interrupted, err := reopened.readEvidenceState()
+			if err != nil {
+				t.Fatal(err)
+			}
+			if phase == "before-commit" && !reflect.DeepEqual(before, interrupted) {
+				t.Fatal("precommit process exit changed journal")
+			}
+			if phase == "after-commit" && len(interrupted.TokenSettlements) != 1 {
+				t.Fatal("committed receipt lost after process exit")
+			}
+			receipt, err := reopened.SettleReviewTokens(job.ID, "usage-settler", profile)
+			if err != nil {
+				t.Fatal(err)
+			}
+			after, err := reopened.readEvidenceState()
+			if err != nil || len(after.TokenSettlements) != 1 || len(after.Postings) != len(before.Postings)+2 {
+				t.Fatal("recovery duplicated or lost settlement", err)
+			}
+			if !reflect.DeepEqual(before.Jobs, after.Jobs) || !reflect.DeepEqual(before.Outbox, after.Outbox) || !reflect.DeepEqual(before.Receipts, after.Receipts) || !reflect.DeepEqual(before.Postings, after.Postings[:len(before.Postings)]) {
+				t.Fatal("process recovery changed operational history")
+			}
+			if phase == "after-commit" && (!reflect.DeepEqual(receipt, interrupted.TokenSettlements[0]) || !reflect.DeepEqual(interrupted, after)) {
+				t.Fatal("lost-response replay changed original settlement")
+			}
+		})
+	}
+}

````

## output.log

````
Note: switching to '446e636269fb8425d4a48f3920244df758f5f91f'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "446e636269fb8425d4a48f3920244df758f5f91f"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run "TestEvidencePromptMeasurement|TestReviewGenerationRetains|TestReviewGenerationBindsExactPromptMeasurement|TestReviewUsage|TestReviewTokenSettlement" -count=1; go test -race ./internal/lifecycle -run "TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run "TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./internal/service -run TestReviewSource -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:13s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.052s
[verification:L10:13s] go: downloading modernc.org/sqlite v1.57.0
[verification:L11:13s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L12:14s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L13:15s] go: downloading github.com/google/uuid v1.6.0
[verification:L14:24s] go: downloading modernc.org/libc v1.74.4
[verification:L15:29s] go: downloading modernc.org/mathutil v1.7.1
[verification:L16:29s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L17:29s] go: downloading modernc.org/memory v1.11.0
[verification:L18:29s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L19:45s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.963s
[verification:L20:48s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.974s
[verification:L21:49s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.011s
[verification:L22:59s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	8.313s
[verification:L23:63s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	4.578s
[verification:L24:65s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	1.177s
[verification:L25:66s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.280s
[verification:L26:74s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	1.391s
[verification:L27:144s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	69.108s
[verification:L28:192s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	47.330s
[verification:L29:192s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L30:192s] go: downloading golang.org/x/text v0.14.0
[verification:L31:200s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.331s
[verification:L32:219s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	19.083s
[verification:L33:265s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	45.645s
[verification:L34:266s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.249s
[verification:L35:268s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.319s
[verification:L36:321s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	52.287s
[verification:L37:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.014s
[verification:L38:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.352s
[verification:L39:401s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	77.665s
[verification:L40:401s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.116s
[verification:L41:401s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.367s
[verification:L42:401s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.028s
[verification:L43:401s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.318s
[verification:L44:401s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.744s
[verification:L45:401s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.039s
[verification:L46:401s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	49.666s
[verification:L47:475s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	73.900s
[verification:L48:475s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.106s
[verification:L49:500s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	97.207s
[verification:L50:510s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L51:527s] project registry valid
[verification:L52:527s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L53:527s]   zeo-app: PLANNED (verify-app)
[verification:L54:527s] [34mRunning Go Unit 1 gate...(B[m
[verification:L55:573s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.310s
[verification:L56:573s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.019s
[verification:L57:573s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.034s
[verification:L58:573s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.015s
[verification:L59:573s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L60:573s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L61:573s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L62:573s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.056s
[verification:L63:573s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L64:573s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.020s
[verification:L65:573s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L66:573s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.022s
[verification:L67:573s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L68:573s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.335s
[verification:L69:573s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.324s
[verification:L70:573s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.153s
[verification:L71:573s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.535s
[verification:L72:573s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.028s
[verification:L73:573s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.128s
[verification:L74:573s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.034s
[verification:L75:574s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.343s
[verification:L76:579s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.749s
[verification:L77:579s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.007s
[verification:L78:579s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.011s
[verification:L79:579s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.587s
[verification:L80:579s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L81:617s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	38.448s
[verification:L82:617s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	3.148s
[verification:L83:617s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.044s
[verification:L84:617s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.009s
[verification:L85:617s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.033s
[verification:L86:617s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.104s
[verification:L87:617s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.640s
[verification:L88:617s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.238s
[verification:L89:617s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	10.879s
[verification:L90:618s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.548s
[verification:L91:618s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.031s
[verification:L92:619s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.015s
[verification:L93:619s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.013s
[verification:L94:623s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.952s
[verification:L95:623s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.022s
[verification:L96:623s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.132s
[verification:L97:623s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.006s
[verification:L98:685s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	62.305s
[verification:L99:685s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.666s
[verification:L100:685s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.030s
[verification:L101:685s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.272s
[verification:L102:685s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.010s
[verification:L103:685s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	46.094s
[verification:L104:810s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	125.231s
[verification:L105:810s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.923s
[verification:L106:810s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.632s
[verification:L107:810s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.248s
[verification:L108:810s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.918s
[verification:L109:810s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.092s
[verification:L110:810s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	48.820s
[verification:L111:810s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.014s
[verification:L112:810s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.447s
[verification:L113:810s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.019s
[verification:L114:810s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.030s
[verification:L115:810s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.108s
[verification:L116:810s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.070s
[verification:L117:810s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.006s
[verification:L118:810s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.015s
[verification:L119:810s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L120:810s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.007s
[verification:L121:810s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.503s
[verification:L122:810s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.006s
[verification:L123:810s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.710s
[verification:L124:810s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.078s
[verification:L125:810s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.196s
[verification:L126:810s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.041s
[verification:L127:810s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.388s
[verification:L128:810s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.344s
[verification:L129:810s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.182s
[verification:L130:870s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	72.493s
[verification:L131:870s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.117s
[verification:L132:870s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.767s
[verification:L133:870s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.026s
[verification:L134:870s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.823s
[verification:L135:870s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.081s
[verification:L136:870s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.088s
[verification:L137:870s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	18.314s
[verification:L138:870s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.448s
[verification:L139:870s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.207s
[verification:L140:943s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	73.524s
[verification:L141:943s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.212s
[verification:L142:943s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.925s
[verification:L143:944s] [32m=== make verify-go GREEN ===(B[m
[verification:L144:944s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L145:944s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L146:944s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L147:944s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L148:944s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L149:944s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L150:944s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L151:944s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L152:944s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L153:944s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L154:944s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L155:944s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L156:944s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L157:944s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L158:944s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L159:944s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L160:944s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L161:944s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L162:944s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L163:944s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L164:944s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L165:944s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:371: process-handle signal; verify test owns the child
[verification:L166:944s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:377: process-handle signal; verify test owns the child
[verification:L167:944s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_usage_test.go:52: process-handle signal; verify test owns the child
[verification:L168:944s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L169:944s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L170:944s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L171:944s] ADVISORY /woodpecker/src/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
[verification:L172:944s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L173:944s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L174:944s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L175:944s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L176:944s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L177:944s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L178:944s] ADVISORY /woodpecker/src/internal/lifecycle/review_usage_test.go:92: process-handle signal; verify test owns the child
[verification:L179:944s] ADVISORY /woodpecker/src/internal/organization/ruling_finalization_process_test.go:132: self-scoped signal; verify child-test guard
[verification:L180:944s] ADVISORY /woodpecker/src/internal/organization/ruling_observation_process_test.go:185: self-scoped signal; verify child-test guard
[verification:L181:944s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L182:944s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L183:944s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L184:944s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
[verification:L185:944s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L186:944s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L187:944s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L188:944s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L189:944s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L190:944s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L191:944s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L192:944s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L193:944s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L194:944s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L195:944s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L196:944s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L197:944s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L198:944s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L199:944s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L200:944s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L201:944s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L202:944s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L203:944s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L204:944s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L205:944s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L206:944s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L207:944s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L208:944s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L209:944s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L210:944s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L211:944s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L212:944s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L213:944s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L214:944s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L215:944s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L216:944s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L217:944s] 
[verification:L218:944s] [32m=== make verify GREEN (registry + active projects) ===(B[m


````
