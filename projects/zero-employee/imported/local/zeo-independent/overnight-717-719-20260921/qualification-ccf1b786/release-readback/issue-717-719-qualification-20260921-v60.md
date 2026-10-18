
## qualification-summary.md

````
# #717/#719 protected settlement supervisor qualification

Headccf1b786ec90bf46addecd10e11b2aa2fd78e3c4,base9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b,PR https://github.com/rodriveracom/zero-employee/pull/138.

The runtime now accepts an explicit private digest-pinned settlement map at daemon run. A fair supervisor attempts one existing job per pass through protected token-settlement authority. The map cannot provision a grant, telemetry or new execution. Historical profile identity is checked without opening model/executable/credential assets. It is re-read after admission locking and before commit or replay acknowledgement. Missing/unknown jobs remain unresolved, and restart reuses the original accounting receipt. No live map or grant was provisioned.

New context-aware settlement waits on the same mutex/flock with cancellation and no abandoned waiter. Lock custody requires private regular current-owner single-link files, no symlinks. Cancellation before commit leaves accounting unchanged; cancellation after commit preserves the original receipt. Filesystem stalls and power-loss behavior are not established by these tests. Actor/worker principal refusal, closed-job provenance, exact usage and policy-expiry checks remain.

Full isolated zeoci PASSED2026-09-22T09:12:59.296357Z–09:30:25.945694Z. Request17f37fe29447a9c107f46b1c03321cf3891527db774ec820535ee21ed077629a; plan ci-review-ccf1b786-v1 digestf234f6c6f26b6cad52bcabc3494e14bc294c438ad64813738244b9d451e1dbae. SourceSHA256b9e6d3e4a54c44f7090f3090444167f1945dd509a1dbdd4ef43c1572e756221d; output28393bytes SHA256dc18ce5f2b5aba03a02e9d46313ccdc6181311b7585b6831eaeccc5516d211c8. Qualified CLI verified signature; source/log hash and size matched.

Focused settlement/context/runner/process/usage/prompt tests2.713s,budget/recovery1.992s,CLI1.039s,source/supervisor service1.426s,fiveautomaticrulingcompletion69.017s. Source/queue/ledger/provider/socket suites,all13race packages(lifecycle73.610s/service94.399s),sixDarwin cross-compiles and make verify GREEN passed. Tests cover cancellation with same-store mutex and reopened-store flock held; before/aftercommit; unsafe lockfiles; fair unknown/valid targets; restart; absent/wrong principal authority; drift/private-mode loss before commit; invalid/partial maps; no default; stop/context; run-only CLI refusal. Source qualification is not live daemon/native acceptance.

Preflight09:12:24Z host10265808KiB/root1315184/docker23680672 above floors,NTPyes/lima-guestagent noCAP_SYS_TIME/idle/allpinsmatched. Archive retained-17f37fe2/guest.tar.gz SHA256dc800a8243ab7014d84b3a5108c8919bd4e913dfeb5b8df5a3afa93a9fc69e5f; archivedsourceexact/outcome0/worker27813exactsignedsuffix. Post09:31:56Z clock/capability/idle passed. Qualifiedretirement09:31:57.342468Z retainedhostevidence.

Receipt-bound PUBLISHED sha256:4593545a71a87bd1718c6fbdcef5511bedf084b6887180d28dda6968e79ba554; independentremoteexact. PROPEN/draft/mergeableheadexact/baseunchanged. Provider observation remains UNRESOLVED: GitHub status has no entries, and authenticated Woodpecker pipeline listing HTTP200 has no matching head, latest88SUCCESSatprior446e6362. No current-head provider run is claimed live or passed, and no manual retry/activation was performed.

Both issues remain incomplete. Correction lineage,whole-job time/pricing/panels/retries,production observer/queue/worker capacity,ledger/mirror/distillation/retention,native/recovery/operator acceptance and current-head App attestation remain. Source for ledger.distill is separately prepared ate4d4f875,untested/unpublished. Explicit delegation covers existing-zeoci qualification and receipt-bound publication. No merge,activation,controller retry,credential/ruleset,owner,act9,DuckTyper or new-venue act occurred. Originaloperatorcheckoutuntouched.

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
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run \"TestEvidencePromptMeasurement|TestReviewGenerationRetains|TestReviewGenerationBindsExactPromptMeasurement|TestReviewUsage|TestReviewTokenSettlement\" -count=1; go test -race ./internal/lifecycle -run \"TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure\" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run \"TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission\" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./cmd/zeo -run TestReviewSettlementConfiguration -count=1; go test -race ./internal/service -run \"TestReviewSource|TestReviewSettlement\" -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run \"TestPreparedTransaction|TestRuling|TestTransactionIdentity\" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run \"TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket\" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-ccf1b786-v1",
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
{"schema":"zeo.ci-request/v1","id":"17f37fe29447a9c107f46b1c03321cf3891527db774ec820535ee21ed077629a","plan_id":"ci-review-ccf1b786-v1","plan_digest":"f234f6c6f26b6cad52bcabc3494e14bc294c438ad64813738244b9d451e1dbae","repository":"rodriveracom/zero-employee","head_sha":"ccf1b786ec90bf46addecd10e11b2aa2fd78e3c4","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"b9e6d3e4a54c44f7090f3090444167f1945dd509a1dbdd4ef43c1572e756221d","generation":"reviewsettlementrunner1","created_at":"2026-09-22T09:12:46.350919Z"}

````

## receipt.json

````
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"17f37fe29447a9c107f46b1c03321cf3891527db774ec820535ee21ed077629a","plan_id":"ci-review-ccf1b786-v1","plan_digest":"f234f6c6f26b6cad52bcabc3494e14bc294c438ad64813738244b9d451e1dbae","repository":"rodriveracom/zero-employee","head_sha":"ccf1b786ec90bf46addecd10e11b2aa2fd78e3c4","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"b9e6d3e4a54c44f7090f3090444167f1945dd509a1dbdd4ef43c1572e756221d","generation":"reviewsettlementrunner1","created_at":"2026-09-22T09:12:46.350919Z"},"plan_digest":"f234f6c6f26b6cad52bcabc3494e14bc294c438ad64813738244b9d451e1dbae","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-22T09:12:59.296357Z","completed_at":"2026-09-22T09:30:25.945694Z","log_digest":"dc18ce5f2b5aba03a02e9d46313ccdc6181311b7585b6831eaeccc5516d211c8","log_bytes":28393,"signature":"hLH1V4Tv7AIz6UXAky5FHUOOQ4TUyf+b6piyrezOvdnKufkiSQOPjTbSsvI4l5oLBauWFQByGr2FGg/MH0eeDw=="}

````

## publication.json

````
{"receipt_digest":"sha256:4593545a71a87bd1718c6fbdcef5511bedf084b6887180d28dda6968e79ba554","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"17f37fe29447a9c107f46b1c03321cf3891527db774ec820535ee21ed077629a","sha":"ccf1b786ec90bf46addecd10e11b2aa2fd78e3c4","state":"PUBLISHED"}

````

## retirement.json

````
{"request_id":"17f37fe29447a9c107f46b1c03321cf3891527db774ec820535ee21ed077629a","receipt_digest":"4593545a71a87bd1718c6fbdcef5511bedf084b6887180d28dda6968e79ba554","retired_at":"2026-09-22T09:31:57.342468Z","retirement_helper":{"binary":"/home/rodbot.guest/.local/lib/zeo-ci-guest/7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455/zeo-ci-guest","sha256":"7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455"}}

````

## preflight.txt

````
Tue Sep 22 09:12:24 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17889680   1315184      94% /
/dev/vdb1         40971488 15177384  23680672      40% /var/lib/docker
576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6  /home/rodbot.guest/.local/bin/woodpecker-cli
sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a

````

## host-capacity.txt

````
Filesystem   1024-blocks      Used Available Capacity  Mounted on
/dev/disk3s5   482797652 448912428  10265808    98%    /System/Volumes/Data

````

## post-clock.txt

````
Tue Sep 22 09:31:56 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17972024   1232840      94% /
/dev/vdb1         40971488 15177400  23680656      40% /var/lib/docker

````

## archive.sha256

````
dc800a8243ab7014d84b3a5108c8919bd4e913dfeb5b8df5a3afa93a9fc69e5f  /Volumes/AIPEMedia1/zeo-independent/overnight-717-719-20260921/retained-17f37fe2/guest.tar.gz

````

## remote-ref.json

````
{"ref":"refs/heads/principal/ci-review-reliability-20260921","node_id":"REF_kwDOTyiKvdoAM3JlZnMvaGVhZHMvcHJpbmNpcGFsL2NpLXJldmlldy1yZWxpYWJpbGl0eS0yMDI2MDkyMQ","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/ci-review-reliability-20260921","object":{"sha":"ccf1b786ec90bf46addecd10e11b2aa2fd78e3c4","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/ccf1b786ec90bf46addecd10e11b2aa2fd78e3c4"}}
````

## github-status.json

````
{"state":"pending","statuses":[],"sha":"ccf1b786ec90bf46addecd10e11b2aa2fd78e3c4","total_count":0,"repository":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments"},"commit_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/ccf1b786ec90bf46addecd10e11b2aa2fd78e3c4","url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/ccf1b786ec90bf46addecd10e11b2aa2fd78e3c4/status"}
````

## woodpecker-observation.json

````
{
  "observed_at": "2026-09-22T09:35:48Z",
  "head": "ccf1b786ec90bf46addecd10e11b2aa2fd78e3c4",
  "matching_pipelines": [],
  "latest_pipeline": {
    "id": 1010,
    "number": 88,
    "author": "matorclawson",
    "parent": 0,
    "event": "pull_request",
    "event_reason": [
      ""
    ],
    "status": "success",
    "errors": null,
    "created": 1790068112,
    "updated": 1790068636,
    "started": 1790068115,
    "finished": 1790068636,
    "deploy_to": "",
    "deploy_task": "",
    "commit": "446e636269fb8425d4a48f3920244df758f5f91f",
    "branch": "main",
    "rerun_count": 0,
    "ref": "refs/pull/138/merge",
    "refspec": "principal/ci-review-reliability-20260921:main",
    "author_avatar": "https://avatars.githubusercontent.com/u/261499607?v=4",
    "forge_url": "https://github.com/rodriveracom/zero-employee/pull/138",
    "reviewed_by": "",
    "reviewed": 0,
    "changed_files": [
      ".release/ci-review-reliability-717-719.md",
      "Makefile",
      "app/Operator/OperatorRuntimeObservation.swift",
      "app/Operator/OperatorRuntimeStatusView.swift",
      "app/Operator/OperatorWorkspaceViews.swift",
      "app/OperatorTests/OperatorClientTests.swift",
      "cmd/zeo/ci_local.go",
      "cmd/zeo/ci_server.go",
      "cmd/zeo/ci_worker.go",
      "cmd/zeo/delivery_policy.go",
      "cmd/zeo/main.go",
      "cmd/zeo/work_ledger_flags_test.go",
      "contracts/organization_attempt.schema.json",
      "contracts/organization_review_test.go",
      "contracts/organization_work_packet.schema.json",
      "contracts/ruling_admission_test.go",
      "contracts/work_ledger_test.go",
      "docs/ci-review-reliability-20260921.md",
      "docs/operator-review-reconciliation-719.md",
      "docs/work-ledger-runtime.md",
      "docs/worker-custody-recovery-717.md",
      "internal/authorityjson/decode.go",
      "internal/authorityjson/decode_test.go",
      "internal/contextledger/integrity_test.go",
      "internal/contextledger/ledger.go",
      "internal/contextledger/storage.go",
      "internal/corpus/lint.go",
      "internal/corpus/relations.go",
      "internal/corpus/relations_revision_test.go",
      "internal/delivery/authority_store.go",
      "internal/delivery/authority_store_test.go",
      "internal/delivery/github_client.go",
      "internal/delivery/lifecycle_diagnostic.go",
      "internal/delivery/local_ci.go",
      "internal/delivery/local_ci_test.go",
      "internal/delivery/provider_diagnostic_test.go",
      "internal/delivery/review_budget_directory_test.go",
      "internal/delivery/review_github.go",
      "internal/delivery/review_github_comment.go",
      "internal/delivery/review_github_comment_test.go",
      "internal/delivery/review_github_credentials.go",
      "internal/delivery/review_github_credentials_test.go",
      "internal/delivery/review_github_lazy_test.go",
      "internal/delivery/review_github_pagination.go",
      "internal/delivery/review_github_pagination_test.go",
      "internal/delivery/review_github_source.go",
      "internal/delivery/review_github_source_test.go",
      "internal/delivery/review_github_test.go",
      "internal/delivery/review_github_transport.go",
      "internal/delivery/review_github_transport_test.go",
      "internal/delivery/review_publication.go",
      "internal/delivery/review_publication_adapter_integration_test.go",
      "internal/delivery/review_publication_budget.go",
      "internal/delivery/review_publication_budget_inspect.go",
      "internal/delivery/review_publication_budget_test.go",
      "internal/delivery/review_publication_execution.go",
      "internal/delivery/review_publication_execution_test.go",
      "internal/delivery/review_publication_inspect.go",
      "internal/delivery/review_publication_inspect_test.go",
      "internal/delivery/review_publication_policy.go",
      "internal/delivery/review_publication_policy_test.go",
      "internal/delivery/review_publication_reconcile_test.go",
      "internal/delivery/review_publication_render.go",
      "internal/delivery/review_publication_render_test.go",
      "internal/delivery/review_publication_test.go",
      "internal/delivery/review_publisher_selection_test.go",
      "internal/delivery/server_discovery_test.go",
      "internal/delivery/server_lifecycle.go",
      "internal/delivery/server_projection.go",
      "internal/delivery/server_projection_pinned.go",
      "internal/delivery/server_projection_test.go",
      "internal/delivery/server_source.go",
      "internal/delivery/server_source_report_test.go",
      "internal/delivery/server_source_test.go",
      "internal/delivery/server_trigger.go",
      "internal/inferenceadapter/adapter.go",
      "internal/inferenceadapter/response.go",
      "internal/inferenceadapter/response_test.go",
      "internal/inferenceadapter/review.go",
      "internal/inferenceadapter/review_test.go",
      "internal/lifecycle/claude.go",
      "internal/lifecycle/claude_test.go",
      "internal/lifecycle/codex.go",
      "internal/lifecycle/codex_test.go",
      "internal/lifecycle/controller.go",
      "internal/lifecycle/endpoint_state_fence_test.go",
      "internal/lifecycle/evidence_assignment.go",
      "internal/lifecycle/evidence_assignment_test.go",
      "internal/lifecycle/evidence_capability_test.go",
      "internal/lifecycle/evidence_delivery.go",
      "internal/lifecycle/evidence_generation.go",
      "internal/lifecycle/evidence_generation_admission_test.go",
      "internal/lifecycle/evidence_map.go",
      "internal/lifecycle/evidence_outcome.go",
      "internal/lifecycle/evidence_outcome_test.go",
      "internal/lifecycle/evidence_ownership.go",
      "internal/lifecycle/evidence_request.go",
      "internal/lifecycle/evidence_request_test.go",
      "internal/lifecycle/evidence_resources.go",
      "internal/lifecycle/evidence_schedule.go",
      "internal/lifecycle/evidence_transaction.go",
      "internal/lifecycle/evidence_transaction_test.go",
      "internal/lifecycle/evidence_usage.go",
      "internal/lifecycle/evidence_usage_test.go",
      "internal/lifecycle/evidence_work.go",
      "internal/lifecycle/evidence_worker.go",
      "internal/lifecycle/exceptional_recovery.go",
      "internal/lifecycle/exceptional_recovery_test.go",
      "internal/lifecycle/peer_admission.go",
      "internal/lifecycle/peer_admission_test.go",
      "internal/lifecycle/provider_operations.go",
      "internal/lifecycle/provider_operations_test.go",
      "internal/lifecycle/provider_peer.go",
      "internal/lifecycle/provider_peer_test.go",
      "internal/lifecycle/provider_transition.go",
      "internal/lifecycle/provider_transition_poll_test.go",
      "internal/lifecycle/review_admission.go",
      "internal/lifecycle/review_admission_test.go",
      "internal/lifecycle/review_assignment.go",
      "internal/lifecycle/review_assignment_test.go",
      "internal/lifecycle/review_budget.go",
      "internal/lifecycle/review_budget_test.go",
      "internal/lifecycle/review_delivery.go",
      "internal/lifecycle/review_delivery_test.go",
      "internal/lifecycle/review_execution_binding.go",
      "internal/lifecycle/review_execution_binding_test.go",
      "internal/lifecycle/review_generation.go",
      "internal/lifecycle/review_generation_admission.go",
      "internal/lifecycle/review_generation_admission_test.go",
      "internal/lifecycle/review_generation_test.go",
      "internal/lifecycle/review_input.go",
      "internal/lifecycle/review_input_test.go",
      "internal/lifecycle/review_launch_test.go",
      "internal/lifecycle/review_profile.go",
      "internal/lifecycle/review_profile_test.go",
      "internal/lifecycle/review_publication_material.go",
      "internal/lifecycle/review_publication_source.go",
      "internal/lifecycle/review_recovery_test.go",
      "internal/lifecycle/review_result.go",
      "internal/lifecycle/review_result_test.go",
      "internal/lifecycle/review_selection.go",
      "internal/lifecycle/review_selection_integration_test.go",
      "internal/lifecycle/review_selection_test.go",
      "internal/lifecycle/review_settlement.go",
      "internal/lifecycle/review_settlement_process_test.go",
      "internal/lifecycle/review_settlement_test.go",
      "internal/lifecycle/review_source_admission.go",
      "internal/lifecycle/review_transaction_fence.go",
      "internal/lifecycle/review_transaction_fence_test.go",
      "internal/lifecycle/review_usage.go",
      "internal/lifecycle/review_usage_test.go",
      "internal/lifecycle/ruling_completion.go",
      "internal/lifecycle/ruling_completion_test.go",
      "internal/lifecycle/ruling_delivery.go",
      "internal/lifecycle/ruling_delivery_test.go",
      "internal/lifecycle/store.go",
      "internal/localci/authority_decode_test.go",
      "internal/localci/external_storage.go",
      "internal/localci/model.go",
      "internal/localci/runner.go",
      "internal/localci/server_policy.go",
      "internal/localci/server_range_test.go",
      "internal/localci/storage_observation.go",
      "internal/localci/storage_observation_test.go",
      "internal/localci/store.go",
      "internal/localci/worker_admission.go",
      "internal/localci/worker_admission_custody.go",
      "internal/localci/worker_admission_custody_test.go",
      "internal/localci/worker_admission_host.go",
      "internal/localci/worker_admission_host_test.go",
      "internal/localci/worker_admission_test.go",
      "internal/localci/worker_control_root_test.go",
      "internal/localci/worker_custodian.go",
      "internal/localci/worker_custodian_test.go",
      "internal/localci/worker_custody_identity.go",
      "internal/localci/worker_custody_identity_test.go",
      "internal/localci/worker_custody_lifetime_test.go",
      "internal/localci/worker_custody_observation.go",
      "internal/localci/worker_custody_observation_test.go",
      "internal/localci/worker_custody_reservation_test.go",
      "internal/localci/worker_drain_active.go",
      "internal/localci/worker_drain_active_test.go",
      "internal/localci/worker_drain_episode.go",
      "internal/localci/worker_drain_episode_test.go",
      "internal/localci/worker_drain_observation.go",
      "internal/localci/worker_drain_observation_test.go",
      "internal/localci/worker_hold_connections_test.go",
      "internal/localci/worker_install_test.go",
      "internal/localci/worker_inventory.go",
      "internal/localci/worker_inventory_test.go",
      "internal/localci/worker_launchd.go",
      "internal/localci/worker_launchd_test.go",
      "internal/localci/worker_live_preconditions_test.go",
      "internal/localci/worker_migration_host_test.go",
      "internal/localci/worker_owner_ambiguity_test.go",
      "internal/localci/worker_owner_release.go",
      "internal/localci/worker_owner_release_inspect.go",
      "internal/localci/worker_owner_release_inspect_test.go",
      "internal/localci/worker_owner_release_test.go",
      "internal/localci/worker_owner_rename_darwin.go",
      "internal/localci/worker_owner_rename_linux.go",
      "internal/localci/worker_owner_rename_other.go",
      "internal/localci/worker_owner_retirement_test.go",
      "internal/localci/worker_park_drained.go",
      "internal/localci/worker_park_drained_test.go",
      "internal/localci/worker_reconcile_next.go",
      "internal/localci/worker_reconcile_next_host_test.go",
      "internal/localci/worker_reconcile_next_test.go",
      "internal/localci/worker_reconciliation_completion.go",
      "internal/localci/worker_reconciliation_completion_test.go",
      "internal/localci/worker_scheduling_hold.go",
      "internal/localci/worker_scheduling_hold_test.go",
      "internal/localci/worker_ssh_diagnostic.go",
      "internal/localci/worker_ssh_diagnostic_test.go",
      "internal/localci/worker_supervisor_client.go",
      "internal/localci/worker_supervisor_client_test.go",
      "internal/localci/worker_supervisor_control.go",
      "internal/localci/worker_supervisor_control_test.go",
      "internal/localci/worker_transition_host.go",
      "internal/localci/worker_transition_host_test.go",
      "internal/localci/worker_transport_child.go",
      "internal/localci/worker_transport_child_test.go",
      "internal/localci/worker_transport_gate.go",
      "internal/localci/worker_transport_gate_integration_test.go",
      "internal/localci/worker_transport_gate_test.go",
      "internal/localci/worker_transport_recovery.go",
      "internal/localci/worker_transport_recovery_test.go",
      "internal/localci/worker_transport_session.go",
      "internal/localci/worker_transport_session_test.go",
      "internal/operator/review_reconcile_test.go",
      "internal/operator/store.go",
      "internal/organization/analysis_work.go",
      "internal/organization/inspect_review.go",
      "internal/organization/inspect_review_test.go",
      "internal/organization/occupancy_fence_test.go",
      "internal/organization/ownership.go",
      "internal/organization/review_attempt.go",
      "internal/organization/review_attempt_test.go",
      "internal/organization/review_call_intent.go",
      "internal/organization/review_call_intent_test.go",
      "internal/organization/review_disposition.go",
      "internal/organization/review_disposition_test.go",
      "internal/organization/review_execution.go",
      "internal/organization/review_execution_test.go",
      "internal/organization/review_findings.go",
      "internal/organization/review_findings_test.go",
      "internal/organization/review_observation.go",
      "internal/organization/review_observation_result.go",
      "internal/organization/review_observation_result_test.go",
      "internal/organization/review_observation_test.go",
      "internal/organization/review_observed_call.go",
      "internal/organization/review_observed_call_test.go",
      "internal/organization/review_occupancy.go",
      "internal/organization/review_occupancy_test.go",
      "internal/organization/review_queue.go",
      "internal/organization/review_queue_claim.go",
      "internal/organization/review_queue_claim_test.go",
      "internal/organization/review_queue_supersession.go",
      "internal/organization/review_queue_supersession_test.go",
      "internal/organization/review_queue_test.go",
      "internal/organization/review_request.go",
      "internal/organization/review_request_test.go",
      "internal/organization/review_runtime_admission_test.go",
      "internal/organization/review_writer_custody_test.go",
      "internal/organization/ruling_delivery.go",
      "internal/organization/ruling_delivery_inventory.go",
      "internal/organization/ruling_delivery_inventory_test.go",
      "internal/organization/ruling_delivery_test.go",
      "internal/organization/ruling_finalization.go",
      "internal/organization/ruling_finalization_process_test.go",
      "internal/organization/ruling_finalization_test.go",
      "internal/organization/ruling_inventory.go",
      "internal/organization/ruling_inventory_test.go",
      "internal/organization/ruling_observation.go",
      "internal/organization/ruling_observation_process_test.go",
      "internal/organization/ruling_observation_test.go",
      "internal/organization/ruling_request_authorization.go",
      "internal/organization/ruling_request_authorization_test.go",
      "internal/organization/work.go",
      "internal/organization/work_ledger.go",
      "internal/organization/work_ledger_git_test.go",
      "internal/organization/work_ledger_read.go",
      "internal/organization/work_ledger_read_test.go",
      "internal/organization/work_ledger_ruling.go",
      "internal/organization/work_ledger_ruling_test.go",
      "internal/organization/work_ledger_test.go",
      "internal/processidentity/identity_test.go",
      "internal/processidentity/tree.go",
      "internal/processidentity/tree_test.go",
      "internal/reviewartifact/admission.go",
      "internal/reviewartifact/findings.go",
      "internal/reviewartifact/findings_test.go",
      "internal/reviewartifact/git_source.go",
      "internal/reviewartifact/git_source_test.go",
      "internal/reviewartifact/request.go",
      "internal/reviewartifact/request_test.go",
      "internal/reviewartifact/scheduling.go",
      "internal/reviewartifact/scheduling_test.go",
      "internal/reviewartifact/source.go",
      "internal/reviewartifact/source_test.go",
      "internal/reviewartifact/synthesis.go",
      "internal/reviewartifact/synthesis_test.go",
      "internal/service/api.go",
      "internal/service/architect_test.go",
      "internal/service/architect_visibility.go",
      "internal/service/ci_observation.go",
      "internal/service/ci_observation_test.go",
      "internal/service/coordinator.go",
      "internal/service/operator.go",
      "internal/service/operator_review_reconcile.go",
      "internal/service/operator_review_reconcile_test.go",
      "internal/service/operator_review_socket_test.go",
      "internal/service/operator_runtime_observation.go",
      "internal/service/operator_runtime_observation_test.go",
      "internal/service/review_disposition_visibility_test.go",
      "internal/service/review_publication.go",
      "internal/service/review_publication_integration_test.go",
      "internal/service/review_publication_sweep.go",
      "internal/service/review_publication_sweep_test.go",
      "internal/service/review_publication_test.go",
      "internal/service/review_publication_visibility.go",
      "internal/service/review_source.go",
      "internal/service/review_source_test.go",
      "internal/service/ruling_completion.go",
      "internal/service/ruling_delivery.go",
      "internal/service/ruling_delivery_test.go",
      "internal/service/ruling_observation.go",
      "internal/service/ruling_sources.go",
      "internal/service/ruling_sources_test.go",
      "internal/service/standing_recovery.go",
      "internal/service/supervisor_isolation.go",
      "internal/service/work_ledger.go",
      "internal/service/work_ledger_config.go",
      "internal/service/work_ledger_config_test.go",
      "internal/service/work_ledger_read.go",
      "internal/service/work_ledger_rule.go",
      "internal/service/work_ledger_socket_test.go",
      "internal/workledger/admission.go",
      "internal/workledger/admission_test.go",
      "internal/workledger/command.go",
      "internal/workledger/command_guard_test.go",
      "internal/workledger/command_test.go",
      "internal/workledger/git_store.go",
      "internal/workledger/git_store_files.go",
      "internal/workledger/git_store_files_other.go",
      "internal/workledger/git_store_test.go",
      "internal/workledger/git_transaction_test.go",
      "internal/workledger/message_process_test.go",
      "internal/workledger/message_record.go",
      "internal/workledger/message_record_test.go",
      "internal/workledger/message_replay_test.go",
      "internal/workledger/mixed_append.go",
      "internal/workledger/mixed_append_test.go",
      "internal/workledger/mixed_history_test.go",
      "internal/workledger/query.go",
      "internal/workledger/query_test.go",
      "internal/workledger/read_audit.go",
      "internal/workledger/read_audit_test.go",
      "internal/workledger/record.go",
      "internal/workledger/record_reader.go",
      "internal/workledger/record_reader_test.go",
      "internal/workledger/record_test.go",
      "internal/workledger/reference_closure.go",
      "internal/workledger/reference_closure_test.go",
      "internal/workledger/ruling_admission.go",
      "internal/workledger/ruling_answer_origin.go",
      "internal/workledger/ruling_answer_origin_test.go",
      "internal/workledger/ruling_append.go",
      "internal/workledger/ruling_append_test.go",
      "internal/workledger/ruling_closure.go",
      "internal/workledger/ruling_closure_test.go",
      "internal/workledger/ruling_history.go",
      "internal/workledger/ruling_history_test.go",
      "internal/workledger/ruling_intent.go",
      "internal/workledger/ruling_intent_test.go",
      "internal/workledger/ruling_number.go",
      "internal/workledger/ruling_number_test.go",
      "internal/workledger/ruling_origin.go",
      "internal/workledger/ruling_origin_test.go",
      "internal/workledger/ruling_pending.go",
      "internal/workledger/ruling_pending_test.go",
      "internal/workledger/ruling_process_test.go",
      "internal/workledger/ruling_record.go",
      "internal/workledger/ruling_record_test.go",
      "internal/workledger/ruling_request.go",
      "internal/workledger/ruling_request_identity.go",
      "internal/workledger/ruling_request_test.go",
      "internal/workledger/say_command.go",
      "internal/workledger/say_command_test.go",
      "internal/workledger/transaction_identity.go",
      "internal/workledger/transaction_identity_test.go",
      "internal/workledger/wire_query.go",
      "internal/workledger/wire_query_test.go"
    ],
    "pr_draft": true,
    "version": "3.18.1",
    "title": "Prepare durable worker custody, reviews, and work history (#717/#719)",
    "message": "Prepare durable worker custody, reviews, and work history (#717/#719)",
    "timestamp": 0,
    "sender": "matorclawson",
    "author_email": ""
  }
}

````

## source-delta.patch

````
diff --git a/cmd/zeo/main.go b/cmd/zeo/main.go
index 75495f66..e44ccaa1 100644
--- a/cmd/zeo/main.go
+++ b/cmd/zeo/main.go
@@ -603,6 +603,8 @@ func daemon(args []string) error {
 	workLedgerDigest := flags.String("work-ledger-stores-sha256", "", "pinned ledger store configuration digest (run only)")
 	reviewSources := flags.String("review-sources", "", "private exact sources for already admitted review sessions (run only)")
 	reviewSourcesDigest := flags.String("review-sources-sha256", "", "pinned review source configuration digest (run only)")
+	reviewSettlements := flags.String("review-settlements", "", "private targets for independently authorized review token settlement (run only)")
+	reviewSettlementsDigest := flags.String("review-settlements-sha256", "", "pinned review settlement configuration digest (run only)")
 	if err := flags.Parse(args[1:]); err != nil {
 		return err
 	}
@@ -618,6 +620,9 @@ func daemon(args []string) error {
 	if action != "run" && (*reviewSources != "" || *reviewSourcesDigest != "") {
 		return errors.New("review sources require explicit daemon run; service installation is separate")
 	}
+	if action != "run" && (*reviewSettlements != "" || *reviewSettlementsDigest != "") {
+		return errors.New("review settlements require explicit daemon run; service installation is separate")
+	}
 	executable, err := os.Executable()
 	if err != nil {
 		return err
@@ -628,7 +633,7 @@ func daemon(args []string) error {
 	case "run":
 		ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
 		defer cancel()
-		return (&service.Coordinator{RuntimeRoot: *root, Debug: *debugMode, Executable: executable, ClaudePermissionMode: *claudePermissionMode, RecoveryProposalPath: *recoveryProposal, RecoveryProposalSHA256: *recoveryDigest, CIObservationPath: *ciObservations, CIObservationSHA256: *ciObservationDigest, WorkLedgerConfigPath: *workLedgerConfig, WorkLedgerConfigSHA256: *workLedgerDigest, ReviewSourcesPath: *reviewSources, ReviewSourcesSHA256: *reviewSourcesDigest}).Run(ctx)
+		return (&service.Coordinator{RuntimeRoot: *root, Debug: *debugMode, Executable: executable, ClaudePermissionMode: *claudePermissionMode, RecoveryProposalPath: *recoveryProposal, RecoveryProposalSHA256: *recoveryDigest, CIObservationPath: *ciObservations, CIObservationSHA256: *ciObservationDigest, WorkLedgerConfigPath: *workLedgerConfig, WorkLedgerConfigSHA256: *workLedgerDigest, ReviewSourcesPath: *reviewSources, ReviewSourcesSHA256: *reviewSourcesDigest, ReviewSettlementsPath: *reviewSettlements, ReviewSettlementsSHA256: *reviewSettlementsDigest}).Run(ctx)
 	case "install":
 		return manager.Install()
 	case "start":
diff --git a/cmd/zeo/review_settlement_flags_test.go b/cmd/zeo/review_settlement_flags_test.go
new file mode 100644
index 00000000..377361c5
--- /dev/null
+++ b/cmd/zeo/review_settlement_flags_test.go
@@ -0,0 +1,17 @@
+package main
+
+import (
+	"strings"
+	"testing"
+)
+
+func TestReviewSettlementConfigurationCannotInstallOrStartService(t *testing.T) {
+	for _, action := range []string{"install", "start", "stop", "status"} {
+		for _, option := range []string{"--review-settlements", "--review-settlements-sha256"} {
+			err := daemon([]string{action, option, "fixture-value"})
+			if err == nil || !strings.Contains(err.Error(), "review settlements require explicit daemon run") {
+				t.Fatalf("%s %s did not stop before service mutation: %v", action, option, err)
+			}
+		}
+	}
+}
diff --git a/docs/review-token-settlement.md b/docs/review-token-settlement.md
new file mode 100644
index 00000000..ccb7b6e6
--- /dev/null
+++ b/docs/review-token-settlement.md
@@ -0,0 +1,59 @@
+# Review token settlement
+
+Settlement records final, attributable token usage for an operationally closed
+review job. It does not execute a review or publish findings. Runtime activation
+and grant provisioning are separate from this source capability.
+
+The protected review grant must contain an explicit `token_settlement` policy
+inside `review_budget`: `id`, `principal_id`, `basis` and `expires_at`. The only
+supported basis is `provider-total-with-measured-input/v1`. The principal must
+differ from both actor and worker. No policy, principal or expiry is inferred
+from a recovery grant or an actor's revocation. Policy expiry also refuses replay.
+
+Protected daemon startup accepts `--review-settlements` and
+`--review-settlements-sha256`. Both are required together. They are accepted only
+by `daemon run`; supplying either to install/start/stop/status refuses before a
+service action. No socket caller can replace this configuration.
+
+The configuration is a private file at an absolute canonical path, with schema
+`zeo.review-settlements/v1` and a `targets` array of one to 32 entries. Each entry
+contains:
+
+| Field | Required value |
+| --- | --- |
+| `job_id` | Exact existing review job; unique within the file |
+| `principal_id` | Principal independently named by that job's protected settlement policy |
+| `profile` | Complete historical `EvidenceProfile` whose digest matches the retained job and grant |
+
+The configuration supplies no grant, telemetry, price or new execution allowance.
+Do not reconstruct a partial profile or substitute current asset versions for
+the retained profile. Settlement verifies historical profile identity without
+opening the model, executable or backend credential. Unknown fields, duplicate
+JSON fields, invalid targets, unsafe files and digest mismatch refuse loading.
+
+The supervisor attempts one target per pass. A refused target remains unresolved
+and does not prevent the next target from being considered. Restart may revisit
+targets; the journal's original receipt prevents duplicate accounting. The file
+pin is rechecked after acquiring the admission lock and immediately before
+commit or replay acknowledgement. Configuration drift refuses further effects.
+Lock waiting observes the supervisor context, with no deferred waiter left to
+write after cancellation. Filesystem stalls and power-loss durability are not
+qualified by cancellation tests.
+
+Settlement requires consistent provider input/output/total counts and agreement
+between provider input and measured prompt tokens. Missing or ambiguous usage
+stays held. A single atomic journal commit records full token consumption,
+releases only proven unused tokens, and retains the observation and its hashes
+in a separate settlement receipt. Usage above the reservation is recorded as an
+overrun. Whole-job time remains reserved: generation elapsed time is not a proof
+of the full job lifetime. Jobs, outbox, operational receipts and historical
+admission decisions remain unchanged.
+
+Cancellation before commit refuses without accounting changes. Cancellation or
+loss of the response after commit cannot undo consumption; retrying the same
+authorized operation returns its original receipt. Different telemetry under
+the same settlement identity is a conflict, not correction authority.
+
+Provider correction lineage, monetary pricing, whole-job time reconciliation,
+panel/synthesis/retry accounting and live operational acceptance remain separate
+requirements. A passing source gate does not activate this supervisor.
diff --git a/internal/lifecycle/admission_lock_context.go b/internal/lifecycle/admission_lock_context.go
new file mode 100644
index 00000000..f9ede17a
--- /dev/null
+++ b/internal/lifecycle/admission_lock_context.go
@@ -0,0 +1,74 @@
+package lifecycle
+
+import (
+	"context"
+	"errors"
+	"os"
+	"path/filepath"
+	"time"
+
+	"golang.org/x/sys/unix"
+)
+
+// Uses the same in-process mutex and flock as lockAdmissionTransaction. A
+// timed-out waiter leaves no goroutine that could later acquire authority.
+func (s *Store) lockAdmissionTransactionContext(ctx context.Context) (func(), error) {
+	ticker := time.NewTicker(5 * time.Millisecond)
+	defer ticker.Stop()
+	wait := func() error {
+		select {
+		case <-ctx.Done():
+			return ctx.Err()
+		case <-ticker.C:
+			return nil
+		}
+	}
+	for {
+		if err := ctx.Err(); err != nil {
+			return nil, err
+		}
+		if s.admissionMu.TryLock() {
+			break
+		}
+		if err := wait(); err != nil {
+			return nil, err
+		}
+	}
+	file, err := os.OpenFile(filepath.Join(s.Root, "production-admission.lock"), os.O_CREATE|os.O_RDWR|unix.O_NOFOLLOW|unix.O_NONBLOCK, 0600)
+	if err != nil {
+		s.admissionMu.Unlock()
+		return nil, err
+	}
+	release := func() {
+		_ = unix.Flock(int(file.Fd()), unix.LOCK_UN)
+		_ = file.Close()
+		s.admissionMu.Unlock()
+	}
+	var st unix.Stat_t
+	if unix.Fstat(int(file.Fd()), &st) != nil || st.Mode&unix.S_IFMT != unix.S_IFREG || st.Mode&0777 != 0600 || st.Uid != uint32(os.Geteuid()) || st.Nlink != 1 {
+		release()
+		return nil, ErrEvidenceAuthority
+	}
+	for {
+		if err := ctx.Err(); err != nil {
+			release()
+			return nil, err
+		}
+		err := unix.Flock(int(file.Fd()), unix.LOCK_EX|unix.LOCK_NB)
+		if err == nil {
+			if err := ctx.Err(); err != nil {
+				release()
+				return nil, err
+			}
+			return release, nil
+		}
+		if !errors.Is(err, unix.EWOULDBLOCK) && !errors.Is(err, unix.EAGAIN) {
+			release()
+			return nil, err
+		}
+		if err := wait(); err != nil {
+			release()
+			return nil, err
+		}
+	}
+}
diff --git a/internal/lifecycle/review_settlement.go b/internal/lifecycle/review_settlement.go
index 4fd253f0..6e6c3799 100644
--- a/internal/lifecycle/review_settlement.go
+++ b/internal/lifecycle/review_settlement.go
@@ -1,6 +1,7 @@
 package lifecycle
 
 import (
+	"context"
 	"encoding/json"
 	"errors"
 	"path/filepath"
@@ -38,11 +39,29 @@ type ReviewTokenSettlementReceipt struct {
 // attributed token usage; whole-job time remains held. It cannot reopen a job,
 // deliver a result, revise admission or mint another generation allowance.
 func (s *Store) SettleReviewTokens(jobID, principal string, profile EvidenceProfile) (ReviewTokenSettlementReceipt, error) {
-	return s.settleReviewTokens(jobID, principal, profile, nil)
+	return s.SettleReviewTokensContext(context.Background(), jobID, principal, profile)
+}
+
+// SettleReviewTokensContext bounds admission-lock waiting and checks cancellation
+// before commit. Cancellation cannot undo a completed settlement; callers can
+// recover its original receipt through the same idempotent operation.
+func (s *Store) SettleReviewTokensContext(ctx context.Context, jobID, principal string, profile EvidenceProfile) (ReviewTokenSettlementReceipt, error) {
+	return s.settleReviewTokensContext(ctx, jobID, principal, profile, nil)
 }
 
 func (s *Store) settleReviewTokens(jobID, principal string, profile EvidenceProfile, boundary func(string)) (ReviewTokenSettlementReceipt, error) {
+	return s.settleReviewTokensContext(context.Background(), jobID, principal, profile, boundary)
+}
+
+func (s *Store) settleReviewTokensContext(ctx context.Context, jobID, principal string, profile EvidenceProfile, boundary func(string)) (ReviewTokenSettlementReceipt, error) {
+	return s.settleReviewTokensGuarded(ctx, jobID, principal, profile, boundary, nil)
+}
+
+func (s *Store) settleReviewTokensGuarded(ctx context.Context, jobID, principal string, profile EvidenceProfile, boundary func(string), guard func() error) (ReviewTokenSettlementReceipt, error) {
 	var zero ReviewTokenSettlementReceipt
+	if err := ctx.Err(); err != nil {
+		return zero, err
+	}
 	if !validEvidenceJobID(jobID) || !staffingCanonicalID(principal) {
 		return zero, ErrEvidenceInvalid
 	}
@@ -55,11 +74,16 @@ func (s *Store) settleReviewTokens(jobID, principal string, profile EvidenceProf
 	if json.Unmarshal(profileBytes, &frozenProfile) != nil {
 		return zero, ErrEvidenceInvalid
 	}
-	release, err := s.lockAdmissionTransaction()
+	release, err := s.lockAdmissionTransactionContext(ctx)
 	if err != nil {
 		return zero, err
 	}
 	defer release()
+	if guard != nil {
+		if err := guard(); err != nil {
+			return zero, err
+		}
+	}
 	state, err := s.readEvidenceState()
 	if err != nil {
 		return zero, err
@@ -81,6 +105,9 @@ func (s *Store) settleReviewTokens(jobID, principal string, profile EvidenceProf
 	if err != nil {
 		return zero, err
 	}
+	if err := ctx.Err(); err != nil {
+		return zero, err
+	}
 	now = s.now()
 	if now.Before(g.IssuedAt) || !now.Before(p.ExpiresAt) {
 		return zero, ErrEvidenceAuthority
@@ -120,6 +147,11 @@ func (s *Store) settleReviewTokens(jobID, principal string, profile EvidenceProf
 					return zero, ErrEvidenceConflict
 				}
 			}
+			if guard != nil {
+				if err := guard(); err != nil {
+					return zero, err
+				}
+			}
 			if err := syncDirectory(s.Root); err != nil {
 				return zero, err
 			}
@@ -201,6 +233,14 @@ func (s *Store) settleReviewTokens(jobID, principal string, profile EvidenceProf
 	if boundary != nil {
 		boundary("before-commit")
 	}
+	if err := ctx.Err(); err != nil {
+		return zero, err
+	}
+	if guard != nil {
+		if err := guard(); err != nil {
+			return zero, err
+		}
+	}
 	if now := s.now(); now.Before(g.IssuedAt) || !now.Before(p.ExpiresAt) {
 		return zero, ErrEvidenceAuthority
 	}
diff --git a/internal/lifecycle/review_settlement_context_test.go b/internal/lifecycle/review_settlement_context_test.go
new file mode 100644
index 00000000..a50e8956
--- /dev/null
+++ b/internal/lifecycle/review_settlement_context_test.go
@@ -0,0 +1,142 @@
+package lifecycle
+
+import (
+	"context"
+	"errors"
+	"os"
+	"path/filepath"
+	"reflect"
+	"testing"
+	"time"
+)
+
+func TestReviewTokenSettlementRefusesUnsafeAdmissionLock(t *testing.T) {
+	for _, mode := range []string{"symlink", "hardlink", "public"} {
+		t.Run(mode, func(t *testing.T) {
+			s, _, profile, job, _, _ := reviewUsageFixture(t, testReviewSettlementPolicy())
+			before, err := s.readEvidenceState()
+			if err != nil {
+				t.Fatal(err)
+			}
+			path := filepath.Join(s.Root, "production-admission.lock")
+			switch mode {
+			case "public":
+				err = os.Chmod(path, 0644)
+			case "hardlink":
+				err = os.Link(path, path+"-alias")
+			case "symlink":
+				err = os.Rename(path, path+"-target")
+				if err == nil {
+					err = os.Symlink(path+"-target", path)
+				}
+			}
+			if err != nil {
+				t.Fatal(err)
+			}
+			if _, err := s.SettleReviewTokensContext(context.Background(), job.ID, "usage-settler", profile); err == nil {
+				t.Fatal("unsafe lock accepted")
+			}
+			after, err := s.readEvidenceState()
+			if err != nil || !reflect.DeepEqual(before, after) {
+				t.Fatal("unsafe lock changed journal", err)
+			}
+		})
+	}
+}
+
+func TestReviewTokenSettlementCancellationWhileAdmissionHeld(t *testing.T) {
+	for _, sameStore := range []bool{true, false} {
+		t.Run(map[bool]string{true: "mutex", false: "flock"}[sameStore], func(t *testing.T) {
+			s, _, profile, job, _, _ := reviewUsageFixture(t, testReviewSettlementPolicy())
+			waiter := s
+			if !sameStore {
+				var err error
+				waiter, err = NewStore(filepath.Dir(s.Root))
+				if err != nil {
+					t.Fatal(err)
+				}
+			}
+			before, err := s.readEvidenceState()
+			if err != nil {
+				t.Fatal(err)
+			}
+			release, err := s.lockAdmissionTransaction()
+			if err != nil {
+				t.Fatal(err)
+			}
+			released := false
+			defer func() {
+				if !released {
+					release()
+				}
+			}()
+			ctx, cancel := context.WithTimeout(context.Background(), 30*time.Millisecond)
+			defer cancel()
+			done := make(chan error, 1)
+			go func() {
+				_, err := waiter.SettleReviewTokensContext(ctx, job.ID, "usage-settler", profile)
+				done <- err
+			}()
+			select {
+			case err := <-done:
+				if !errors.Is(err, context.DeadlineExceeded) {
+					t.Fatal("waiter ignored deadline", err)
+				}
+			case <-time.After(2 * time.Second):
+				t.Fatal("admission lock outlived cancellation")
+			}
+			release()
+			released = true
+			after, err := s.readEvidenceState()
+			if err != nil || !reflect.DeepEqual(before, after) {
+				t.Fatal("canceled waiter changed journal", err)
+			}
+			// A fresh call must acquire both locks and settle normally; the canceled
+			// call cannot retain a waiter or spend the reservation later.
+			retry, stop := context.WithTimeout(context.Background(), 2*time.Second)
+			defer stop()
+			if _, err := waiter.SettleReviewTokensContext(retry, job.ID, "usage-settler", profile); err != nil {
+				t.Fatal("canceled waiter stranded authority", err)
+			}
+		})
+	}
+}
+
+func TestReviewTokenSettlementCancellationAtCommitBoundary(t *testing.T) {
+	for _, phase := range []string{"before-call", "before-commit", "after-commit"} {
+		t.Run(phase, func(t *testing.T) {
+			s, _, profile, job, _, _ := reviewUsageFixture(t, testReviewSettlementPolicy())
+			before, err := s.readEvidenceState()
+			if err != nil {
+				t.Fatal(err)
+			}
+			ctx, cancel := context.WithCancel(context.Background())
+			defer cancel()
+			if phase == "before-call" {
+				cancel()
+			}
+			receipt, err := s.settleReviewTokensContext(ctx, job.ID, "usage-settler", profile, func(stage string) {
+				if stage == phase {
+					cancel()
+				}
+			})
+			after, readErr := s.readEvidenceState()
+			if readErr != nil {
+				t.Fatal(readErr)
+			}
+			if phase != "after-commit" {
+				if !errors.Is(err, context.Canceled) || !reflect.DeepEqual(before, after) {
+					t.Fatal("canceled call committed", err)
+				}
+				return
+			}
+			if err != nil || len(after.TokenSettlements) != 1 || !reflect.DeepEqual(receipt, after.TokenSettlements[0]) {
+				t.Fatal("postcommit cancellation hid committed receipt", err)
+			}
+			replayed, err := s.SettleReviewTokensContext(context.Background(), job.ID, "usage-settler", profile)
+			if err != nil || !reflect.DeepEqual(receipt, replayed) {
+				t.Fatal("postcommit cancellation changed replay", err)
+			}
+		})
+	}
+}
diff --git a/internal/lifecycle/review_settlement_runner.go b/internal/lifecycle/review_settlement_runner.go
new file mode 100644
index 00000000..27ef8671
--- /dev/null
+++ b/internal/lifecycle/review_settlement_runner.go
@@ -0,0 +1,106 @@
+package lifecycle
+
+import (
+	"context"
+	"crypto/sha256"
+	"encoding/hex"
+	"errors"
+	"path/filepath"
+	"sync"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+var ErrReviewSettlementConfig = errors.New("lifecycle.review_settlement_configuration_invalid")
+
+// A protected runtime startup map selects existing policy and historical
+// profile evidence. It cannot provision a grant, launch work or supply telemetry.
+type ReviewSettlementTarget struct {
+	JobID       string          `json:"job_id"`
+	PrincipalID string          `json:"principal_id"`
+	Profile     EvidenceProfile `json:"profile"`
+}
+
+type ReviewSettlementConfig struct {
+	Schema  string                   `json:"schema"`
+	Targets []ReviewSettlementTarget `json:"targets"`
+}
+
+type ReviewSettlementRunner struct {
+	path    string
+	digest  string
+	targets []ReviewSettlementTarget
+	mu      sync.Mutex
+	cursor  uint64
+}
+
+func NewReviewSettlementRunner(path, digest string) (*ReviewSettlementRunner, error) {
+	r := &ReviewSettlementRunner{path: path, digest: digest}
+	raw, err := r.readPinned()
+	if err != nil {
+		return nil, err
+	}
+	var config ReviewSettlementConfig
+	if authorityjson.Decode(raw, &config) != nil || config.Schema != "zeo.review-settlements/v1" || len(config.Targets) == 0 || len(config.Targets) > 32 {
+		return nil, ErrReviewSettlementConfig
+	}
+	seen := map[string]bool{}
+	for _, target := range config.Targets {
+		if !validEvidenceJobID(target.JobID) || len(target.JobID) > 128 || !staffingCanonicalID(target.PrincipalID) || len(target.PrincipalID) > 128 || !reviewModelIDPattern.MatchString(target.Profile.ReviewModelID) || evidenceGenerationCalls(target.Profile.GenerationCalls) != 1 || seen[target.JobID] {
+			return nil, ErrReviewSettlementConfig
+		}
+		seen[target.JobID] = true
+	}
+	r.targets = config.Targets
+	return r, nil
+}
+
+func (r *ReviewSettlementRunner) readPinned() ([]byte, error) {
+	if !filepath.IsAbs(r.path) || filepath.Clean(r.path) != r.path {
+		return nil, ErrReviewSettlementConfig
+	}
+	raw, err := seatprofile.ReadPrivateDocument(r.path)
+	if err != nil {
+		return nil, ErrReviewSettlementConfig
+	}
+	digest := sha256.Sum256(raw)
+	if hex.EncodeToString(digest[:]) != r.digest {
+		return nil, ErrReviewSettlementConfig
+	}
+	return raw, nil
+}
+
+// Tick attempts one target fairly, including after refusals. The cursor is
+// disposable; durable settlement receipts govern replay after runtime restart.
+// Missing or unknown jobs remain unresolved, and never trigger new execution.
+func (r *ReviewSettlementRunner) Tick(ctx context.Context, store *Store) error {
+	return r.tick(ctx, store, nil)
+}
+
+func (r *ReviewSettlementRunner) tick(ctx context.Context, store *Store, boundary func(string)) error {
+	if store == nil || !r.mu.TryLock() {
+		return ErrEvidenceConflict
+	}
+	defer r.mu.Unlock()
+	guard := func() error {
+		if err := ctx.Err(); err != nil {
+			return err
+		}
+		_, err := r.readPinned()
+		if err != nil {
+			return err
+		}
+		return ctx.Err()
+	}
+	if err := guard(); err != nil {
+		return err
+	}
+	if len(r.targets) == 0 {
+		return ErrReviewSettlementConfig
+	}
+	target := r.targets[r.cursor%uint64(len(r.targets))]
+	r.cursor++
+	_, err := store.settleReviewTokensGuarded(ctx, target.JobID, target.PrincipalID, target.Profile, boundary, guard)
+	return err
+}
diff --git a/internal/lifecycle/review_settlement_runner_test.go b/internal/lifecycle/review_settlement_runner_test.go
new file mode 100644
index 00000000..7b9690b6
--- /dev/null
+++ b/internal/lifecycle/review_settlement_runner_test.go
@@ -0,0 +1,156 @@
+package lifecycle
+
+import (
+	"context"
+	"crypto/sha256"
+	"encoding/hex"
+	"encoding/json"
+	"errors"
+	"os"
+	"path/filepath"
+	"reflect"
+	"testing"
+)
+
+func settlementRunnerFile(t *testing.T, root string, targets ...ReviewSettlementTarget) (string, string) {
+	t.Helper()
+	raw, err := json.Marshal(ReviewSettlementConfig{Schema: "zeo.review-settlements/v1", Targets: targets})
+	if err != nil {
+		t.Fatal(err)
+	}
+	path := filepath.Join(root, "settlement-targets.json")
+	if err := os.WriteFile(path, raw, 0600); err != nil {
+		t.Fatal(err)
+	}
+	digest := sha256.Sum256(raw)
+	return path, hex.EncodeToString(digest[:])
+}
+
+func TestReviewTokenSettlementRunnerFairnessAndRestart(t *testing.T) {
+	s, _, profile, job, _, _ := reviewUsageFixture(t, testReviewSettlementPolicy())
+	missing := ReviewSettlementTarget{JobID: "not-yet-admitted", PrincipalID: "usage-settler", Profile: profile}
+	valid := ReviewSettlementTarget{JobID: job.ID, PrincipalID: "usage-settler", Profile: profile}
+	path, digest := settlementRunnerFile(t, s.Root, missing, valid)
+	var settled EvidenceState
+	for restart := 0; restart < 2; restart++ {
+		runner, err := NewReviewSettlementRunner(path, digest)
+		if err != nil {
+			t.Fatal(err)
+		}
+		if err := runner.Tick(context.Background(), s); !errors.Is(err, ErrEvidenceAuthority) {
+			t.Fatal("missing job did not remain unresolved", err)
+		}
+		if err := runner.Tick(context.Background(), s); err != nil {
+			t.Fatal("unresolved target starved valid settlement", err)
+		}
+		state, err := s.readEvidenceState()
+		if err != nil || len(state.TokenSettlements) != 1 || len(state.Jobs) != 1 {
+			t.Fatal("runner invented work or lost settlement", err)
+		}
+		if restart == 0 {
+			settled = state
+		} else if !reflect.DeepEqual(settled, state) {
+			t.Fatal("restart changed original settlement")
+		}
+	}
+}
+
+func TestReviewTokenSettlementRunnerPinAndAuthorityRefusals(t *testing.T) {
+	for _, mode := range []string{"wrong-principal", "no-policy", "changed-before-pass", "changed-before-commit", "public-before-commit", "canceled"} {
+		t.Run(mode, func(t *testing.T) {
+			policy := testReviewSettlementPolicy()
+			if mode == "no-policy" {
+				policy = nil
+			}
+			s, _, profile, job, _, _ := reviewUsageFixture(t, policy)
+			target := ReviewSettlementTarget{JobID: job.ID, PrincipalID: "usage-settler", Profile: profile}
+			if mode == "wrong-principal" {
+				target.PrincipalID = "ungranted-principal"
+			}
+			path, digest := settlementRunnerFile(t, s.Root, target)
+			runner, err := NewReviewSettlementRunner(path, digest)
+			if err != nil {
+				t.Fatal(err)
+			}
+			before, err := s.readEvidenceState()
+			if err != nil {
+				t.Fatal(err)
+			}
+			change := func() {
+				if err := os.WriteFile(path, []byte("{}\n"), 0600); err != nil {
+					t.Fatal(err)
+				}
+			}
+			if mode == "changed-before-pass" {
+				change()
+			}
+			ctx, cancel := context.WithCancel(context.Background())
+			defer cancel()
+			if mode == "canceled" {
+				cancel()
+			}
+			err = runner.tick(ctx, s, func(stage string) {
+				if stage != "before-commit" {
+					return
+				}
+				if mode == "changed-before-commit" {
+					change()
+				}
+				if mode == "public-before-commit" {
+					if err := os.Chmod(path, 0644); err != nil {
+						t.Fatal(err)
+					}
+				}
+			})
+			if err == nil {
+				t.Fatal("untrusted settlement accepted")
+			}
+			after, err := s.readEvidenceState()
+			if err != nil || !reflect.DeepEqual(before, after) {
+				t.Fatal("refused runtime pass changed accounting", err)
+			}
+		})
+	}
+}
+
+func TestReviewTokenSettlementRunnerRejectsWholeInvalidMap(t *testing.T) {
+	target := ReviewSettlementTarget{JobID: "job", PrincipalID: "usage-settler", Profile: EvidenceProfile{ReviewModelID: "model"}}
+	for _, mode := range []string{"duplicate-job", "empty", "too-many", "bad-job", "bad-principal", "bad-model", "multiple-calls", "wrong-pin", "symlink", "public"} {
+		t.Run(mode, func(t *testing.T) {
+			targets := []ReviewSettlementTarget{target}
+			switch mode {
+			case "duplicate-job":
+				targets = append(targets, target)
+			case "empty":
+				targets = nil
+			case "too-many":
+				targets = make([]ReviewSettlementTarget, 33)
+			case "bad-job":
+				targets[0].JobID = "../job"
+			case "bad-principal":
+				targets[0].PrincipalID = ""
+			case "bad-model":
+				targets[0].Profile.ReviewModelID = ""
+			case "multiple-calls":
+				targets[0].Profile.GenerationCalls = 2
+			}
+			path, digest := settlementRunnerFile(t, t.TempDir(), targets...)
+			switch mode {
+			case "wrong-pin":
+				digest = "wrong"
+			case "symlink":
+				if err := os.Symlink(path, path+"-link"); err != nil {
+					t.Fatal(err)
+				}
+				path += "-link"
+			case "public":
+				if err := os.Chmod(path, 0644); err != nil {
+					t.Fatal(err)
+				}
+			}
+			if runner, err := NewReviewSettlementRunner(path, digest); !errors.Is(err, ErrReviewSettlementConfig) || runner != nil {
+				t.Fatal("invalid map partially loaded", err)
+			}
+		})
+	}
+}
diff --git a/internal/service/coordinator.go b/internal/service/coordinator.go
index 95714474..560102ad 100644
--- a/internal/service/coordinator.go
+++ b/internal/service/coordinator.go
@@ -34,11 +34,14 @@ import (
 )
 
 type Coordinator struct {
-	ReviewSourcesPath   string
-	ReviewSourcesSHA256 string
-	reviewSources       []reviewSource
-	reviewSourceMu      sync.Mutex
-	reviewSourceCursor  uint64
+	ReviewSettlementsPath   string
+	ReviewSettlementsSHA256 string
+	reviewSettlements       *lifecycle.ReviewSettlementRunner
+	ReviewSourcesPath       string
+	ReviewSourcesSHA256     string
+	reviewSources           []reviewSource
+	reviewSourceMu          sync.Mutex
+	reviewSourceCursor      uint64
 	// WorkLedgerStores is installed by protected runtime startup, keyed by
 	// organization. Socket callers cannot supply or replace store configuration.
 	WorkLedgerStores       map[string]*workledger.GitStore
@@ -135,6 +138,9 @@ func (c *Coordinator) Run(ctx context.Context) (runErr error) {
 	if err := c.loadReviewSources(); err != nil {
 		return err
 	}
+	if err := c.loadReviewSettlements(); err != nil {
+		return err
+	}
 	if err := c.loadWorkLedgerStores(ctx); err != nil {
 		return err
 	}
diff --git a/internal/service/review_settlement.go b/internal/service/review_settlement.go
new file mode 100644
index 00000000..ca62b135
--- /dev/null
+++ b/internal/service/review_settlement.go
@@ -0,0 +1,33 @@
+package service
+
+import (
+	"context"
+	"errors"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
+)
+
+func (c *Coordinator) loadReviewSettlements() error {
+	if c.ReviewSettlementsPath == "" && c.ReviewSettlementsSHA256 == "" {
+		return nil
+	}
+	if c.reviewSettlements != nil {
+		return lifecycle.ErrReviewSettlementConfig
+	}
+	runner, err := lifecycle.NewReviewSettlementRunner(c.ReviewSettlementsPath, c.ReviewSettlementsSHA256)
+	if err != nil {
+		return err
+	}
+	c.reviewSettlements = runner
+	return nil
+}
+
+func (c *Coordinator) settleReviewUsage(ctx context.Context) error {
+	if c.reviewSettlements == nil {
+		return nil
+	}
+	if c.stopping.Load() || c.lifecycle == nil || c.lifecycle.Store == nil {
+		return errors.New("review.settlement_runtime_unavailable")
+	}
+	return c.reviewSettlements.Tick(ctx, c.lifecycle.Store)
+}
diff --git a/internal/service/review_settlement_test.go b/internal/service/review_settlement_test.go
new file mode 100644
index 00000000..ad323a9a
--- /dev/null
+++ b/internal/service/review_settlement_test.go
@@ -0,0 +1,78 @@
+package service
+
+import (
+	"context"
+	"crypto/sha256"
+	"encoding/json"
+	"errors"
+	"fmt"
+	"os"
+	"path/filepath"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
+)
+
+func TestReviewSettlementSupervisorRequiresPinnedExistingAuthority(t *testing.T) {
+	root, err := filepath.EvalSymlinks(t.TempDir())
+	if err != nil {
+		t.Fatal(err)
+	}
+	if err := os.Chmod(root, 0700); err != nil {
+		t.Fatal(err)
+	}
+	store, err := lifecycle.NewStore(root)
+	if err != nil {
+		t.Fatal(err)
+	}
+	config := lifecycle.ReviewSettlementConfig{Schema: "zeo.review-settlements/v1", Targets: []lifecycle.ReviewSettlementTarget{{JobID: "unadmitted-job", PrincipalID: "usage-settler", Profile: lifecycle.EvidenceProfile{ReviewModelID: "fixture"}}}}
+	raw, err := json.Marshal(config)
+	if err != nil {
+		t.Fatal(err)
+	}
+	path := filepath.Join(root, "settlements.json")
+	if err := os.WriteFile(path, raw, 0600); err != nil {
+		t.Fatal(err)
+	}
+	c := &Coordinator{ReviewSettlementsPath: path, ReviewSettlementsSHA256: fmt.Sprintf("%x", sha256.Sum256(raw)), lifecycle: &lifecycle.Controller{Store: store}}
+	if err := c.loadReviewSettlements(); err != nil {
+		t.Fatal(err)
+	}
+	if err := c.settleReviewUsage(context.Background()); !errors.Is(err, lifecycle.ErrEvidenceAuthority) {
+		t.Fatal("runtime map supplied missing job/grant authority", err)
+	}
+	if _, err := os.Stat(filepath.Join(store.Root, "evidence-work-state.json")); !errors.Is(err, os.ErrNotExist) {
+		t.Fatal("refused supervisor pass wrote accounting", err)
+	}
+	canceled, cancel := context.WithCancel(context.Background())
+	cancel()
+	if err := c.settleReviewUsage(canceled); !errors.Is(err, context.Canceled) {
+		t.Fatal("supervisor ignored cancellation", err)
+	}
+	c.stopping.Store(true)
+	if err := c.settleReviewUsage(context.Background()); err == nil {
+		t.Fatal("stopping runtime accepted settlement")
+	}
+	c.stopping.Store(false)
+	if err := os.WriteFile(path, []byte("{}"), 0600); err != nil {
+		t.Fatal(err)
+	}
+	if err := c.settleReviewUsage(context.Background()); !errors.Is(err, lifecycle.ErrReviewSettlementConfig) {
+		t.Fatal("supervisor used drifted config", err)
+	}
+}
+
+func TestReviewSettlementSupervisorHasNoDefaultConfiguration(t *testing.T) {
+	c := &Coordinator{}
+	if err := c.loadReviewSettlements(); err != nil || c.reviewSettlements != nil {
+		t.Fatal("default supplied settlement authority", err)
+	}
+	if err := c.settleReviewUsage(context.Background()); err != nil {
+		t.Fatal(err)
+	}
+	for _, c := range []*Coordinator{{ReviewSettlementsPath: "/absent/config"}, {ReviewSettlementsSHA256: "missing-path"}} {
+		if err := c.loadReviewSettlements(); err == nil || c.reviewSettlements != nil {
+			t.Fatal("partial configuration enabled settlement", err)
+		}
+	}
+}
diff --git a/internal/service/supervisor_isolation.go b/internal/service/supervisor_isolation.go
index e9d1484d..b075e7ae 100644
--- a/internal/service/supervisor_isolation.go
+++ b/internal/service/supervisor_isolation.go
@@ -20,6 +20,7 @@ func (c *Coordinator) scheduleSupervisor(ctx context.Context) {
 	runtimeCtx := ctx
 	c.scheduleRecoveryScopes(ctx)
 	c.supervise(ctx, "review-sources", c.claimReviewSource)
+	c.supervise(ctx, "review-settlements", c.settleReviewUsage)
 	c.supervise(ctx, "ruling-deliveries", c.queueRulingDelivery)
 	c.supervise(ctx, "ruling-completions", c.finalizeRulingDelivery)
 	c.supervise(ctx, "ownership", func(context.Context) error { return c.renewOwnedLifecycleEndpoints(time.Now().UTC()) })

````

## output.log

````
Note: switching to 'ccf1b786ec90bf46addecd10e11b2aa2fd78e3c4'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "ccf1b786ec90bf46addecd10e11b2aa2fd78e3c4"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run "TestEvidencePromptMeasurement|TestReviewGenerationRetains|TestReviewGenerationBindsExactPromptMeasurement|TestReviewUsage|TestReviewTokenSettlement" -count=1; go test -race ./internal/lifecycle -run "TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run "TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./cmd/zeo -run TestReviewSettlementConfiguration -count=1; go test -race ./internal/service -run "TestReviewSource|TestReviewSettlement" -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:26s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.060s
[verification:L10:26s] go: downloading modernc.org/sqlite v1.57.0
[verification:L11:26s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L12:28s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L13:40s] go: downloading github.com/google/uuid v1.6.0
[verification:L14:93s] go: downloading modernc.org/libc v1.74.4
[verification:L15:102s] go: downloading modernc.org/mathutil v1.7.1
[verification:L16:102s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L17:103s] go: downloading modernc.org/memory v1.11.0
[verification:L18:104s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L19:121s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	2.713s
[verification:L20:124s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.992s
[verification:L21:125s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.013s
[verification:L22:135s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	8.384s
[verification:L23:139s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	4.522s
[verification:L24:141s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	1.153s
[verification:L25:142s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.301s
[verification:L26:142s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L27:142s] go: downloading github.com/mattn/go-isatty v0.0.24
[verification:L28:144s] go: downloading golang.org/x/text v0.14.0
[verification:L29:180s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	1.039s
[verification:L30:184s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	1.426s
[verification:L31:253s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	69.017s
[verification:L32:299s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	45.188s
[verification:L33:301s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.346s
[verification:L34:321s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	19.096s
[verification:L35:365s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	44.078s
[verification:L36:366s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.253s
[verification:L37:368s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.366s
[verification:L38:420s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	51.490s
[verification:L39:422s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.037s
[verification:L40:422s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.346s
[verification:L41:500s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	77.381s
[verification:L42:500s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.116s
[verification:L43:500s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.387s
[verification:L44:500s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.031s
[verification:L45:500s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.339s
[verification:L46:500s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.849s
[verification:L47:500s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.036s
[verification:L48:501s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	49.681s
[verification:L49:574s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	73.610s
[verification:L50:574s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.097s
[verification:L51:597s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	94.399s
[verification:L52:607s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L53:627s] project registry valid
[verification:L54:627s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L55:627s]   zeo-app: PLANNED (verify-app)
[verification:L56:627s] [34mRunning Go Unit 1 gate...(B[m
[verification:L57:670s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.286s
[verification:L58:670s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.010s
[verification:L59:670s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.011s
[verification:L60:670s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.012s
[verification:L61:670s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L62:670s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L63:670s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L64:670s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.048s
[verification:L65:670s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L66:670s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.017s
[verification:L67:670s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L68:670s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.011s
[verification:L69:670s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L70:670s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.335s
[verification:L71:670s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.343s
[verification:L72:670s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.165s
[verification:L73:670s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.575s
[verification:L74:670s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.023s
[verification:L75:670s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.143s
[verification:L76:670s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.043s
[verification:L77:672s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.354s
[verification:L78:676s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.799s
[verification:L79:676s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.009s
[verification:L80:676s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.008s
[verification:L81:677s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.589s
[verification:L82:677s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L83:715s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	38.666s
[verification:L84:715s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	2.853s
[verification:L85:715s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.032s
[verification:L86:715s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.018s
[verification:L87:715s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.033s
[verification:L88:715s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.099s
[verification:L89:715s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.568s
[verification:L90:715s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.233s
[verification:L91:715s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	11.020s
[verification:L92:716s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.939s
[verification:L93:717s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.038s
[verification:L94:717s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.007s
[verification:L95:718s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.012s
[verification:L96:721s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.925s
[verification:L97:721s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.024s
[verification:L98:721s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.161s
[verification:L99:721s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.015s
[verification:L100:784s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	63.123s
[verification:L101:784s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.786s
[verification:L102:784s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.031s
[verification:L103:784s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.276s
[verification:L104:784s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.005s
[verification:L105:784s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	46.092s
[verification:L106:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	125.640s
[verification:L107:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.959s
[verification:L108:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.650s
[verification:L109:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.251s
[verification:L110:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.972s
[verification:L111:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.101s
[verification:L112:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	48.805s
[verification:L113:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.013s
[verification:L114:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.415s
[verification:L115:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.017s
[verification:L116:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.035s
[verification:L117:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.095s
[verification:L118:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.066s
[verification:L119:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.009s
[verification:L120:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.014s
[verification:L121:909s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L122:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.006s
[verification:L123:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.514s
[verification:L124:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.005s
[verification:L125:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.705s
[verification:L126:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.070s
[verification:L127:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.202s
[verification:L128:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.037s
[verification:L129:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.398s
[verification:L130:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.364s
[verification:L131:909s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.271s
[verification:L132:969s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	72.413s
[verification:L133:969s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.117s
[verification:L134:969s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.717s
[verification:L135:969s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.021s
[verification:L136:969s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.852s
[verification:L137:969s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.074s
[verification:L138:969s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.091s
[verification:L139:969s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	18.265s
[verification:L140:969s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.467s
[verification:L141:969s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.247s
[verification:L142:1044s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	74.913s
[verification:L143:1044s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.185s
[verification:L144:1044s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.927s
[verification:L145:1044s] [32m=== make verify-go GREEN ===(B[m
[verification:L146:1044s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L147:1044s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L148:1044s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L149:1044s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L150:1044s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L151:1044s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L152:1044s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L153:1044s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L154:1044s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L155:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L156:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L157:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L158:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L159:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L160:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L161:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L162:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L163:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L164:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L165:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L166:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L167:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:371: process-handle signal; verify test owns the child
[verification:L168:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:377: process-handle signal; verify test owns the child
[verification:L169:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_usage_test.go:52: process-handle signal; verify test owns the child
[verification:L170:1044s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L171:1044s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L172:1044s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L173:1044s] ADVISORY /woodpecker/src/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
[verification:L174:1044s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L175:1044s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L176:1044s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L177:1044s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L178:1044s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L179:1044s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L180:1044s] ADVISORY /woodpecker/src/internal/lifecycle/review_usage_test.go:92: process-handle signal; verify test owns the child
[verification:L181:1044s] ADVISORY /woodpecker/src/internal/organization/ruling_finalization_process_test.go:132: self-scoped signal; verify child-test guard
[verification:L182:1044s] ADVISORY /woodpecker/src/internal/organization/ruling_observation_process_test.go:185: self-scoped signal; verify child-test guard
[verification:L183:1044s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L184:1044s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L185:1044s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L186:1044s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
[verification:L187:1044s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L188:1044s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L189:1044s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L190:1044s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L191:1044s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L192:1044s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L193:1044s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L194:1044s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L195:1044s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L196:1044s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L197:1044s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L198:1044s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L199:1044s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L200:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L201:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L202:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L203:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L204:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L205:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L206:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L207:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L208:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L209:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L210:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L211:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L212:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L213:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L214:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L215:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L216:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L217:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L218:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L219:1044s] 
[verification:L220:1044s] [32m=== make verify GREEN (registry + active projects) ===(B[m


````
