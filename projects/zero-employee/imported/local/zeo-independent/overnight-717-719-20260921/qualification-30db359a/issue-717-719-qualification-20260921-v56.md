
## qualification-summary.md

````
# #717/#719 review token settlement qualification

Head 30db359af681cda8823bd0bd3a465aa61b69cccb, base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b, PR https://github.com/rodriveracom/zero-employee/pull/138.

Full isolated zeoci PASSED 2026-09-22T08:27:52.510257Z–08:43:23.984067Z. Request 64450b00b42fd6f4aa7872cfefe7e52efbe752bafc2baf908e4c363b965580c4; plan ci-review-30db359a-v1 digest 4c763e63c9239b2e601184e0fc05ef40edb8704e9f0e1dd1bd930cb0e34c6306. Source SHA256 faf76c6a50bdabff97d066929bc8caecc7070d9b9f7689e38cdf1040ecdaf6e0. Signed output 28044 bytes SHA256 626583c31074d941d2797c366c46bd8b68ba73520449a95705eb781efd00a46d. Qualified CLI verified receipt; source/output hashes and size matched.

Focused settlement/usage/prompt/generation tests passed 1.790s; budget/recovery 1.927s; five automatic ruling-completion repetitions 62.933s; source/queue/ledger/provider/socket suites, all 13 race packages, six Darwin cross-compiles and full make verify GREEN passed. Lifecycle 73.120s/service 94.781s in full race. Candidate ran as nobody in the admitted pinned zeoci. Cross-compilation is not native execution.

Preflight 08:27:22Z host 9179112KiB/root 1315192/docker 23680696 exceeded admitted floors. NTP synchronized, lima-guestagent lacked CAP_SYS_TIME, idle and all pins matched. Terminal archive retained-64450b00/guest.tar.gz SHA256 53d4832c82f18d94dced2c2472de3a03806f018218fbb69558f61fa61673bec5; archived source matched, outcome 0, worker 27464 bytes exact signed-output suffix. Post-run 08:44:45Z clock/capability/idle checks passed. Qualified retirement 08:45:17.021108Z retained host evidence.

Receipt-bound PUBLISHED sha256:0d9e1c3b41924b97f1e646543d41c3b15277300da6724ff945b5f2ffec850fdd; independent remote matched. Woodpecker 87 RUNNING exact head, pipeline 1006/workflow 206/agent 4, clone 999 SUCCESS/fullgate 1000 RUNNING, authenticated HTTP200; independent GitHub status pending. https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/87/1. This is not terminal provider success or current-head App attestation.

Initial 51a81cf6 failed two test reopen calls that passed the lifecycle subdirectory to NewStore instead of the runtime parent. 30db359a fixes only those two test calls. Failed signed receipt and archive are retained; failed head was not published.

Explicit user delegation covers existing-zeoci qualification and receipt-bound publication including fixes. Both issues remain incomplete. The writer adds explicitly authorized, idempotent token settlement after operational closure, preserving jobs/outbox/operational receipts and historical admission. Production invocation, correction lineage, whole-job time, pricing/panels/retry integration and broader production observer/queue/worker, ledger/mirror/distillation/retention and native/recovery/operator acceptance remain. No merge, activation, controller retry, credential/ruleset, owner, act9, DuckTyper or new-venue act occurred. Original operator checkout untouched.

Separate follow-up 446e636269fb8425d4a48f3920244df758f5f91f prepares actual child-process exit tests. It is not part of this qualified head and remains untested/unpublished.

````

## implementation-notes.md

````
# Review token settlement implementation

Candidate 30db359af681cda8823bd0bd3a465aa61b69cccb adds a trusted runtime token-settlement writer for operationally closed review jobs. An explicit protected grant policy names an independent principal, expiry and provider-total-with-measured-input/v1 basis. Actor and worker identities cannot receive this policy. No default, actor route or live policy provisioning is introduced.

Under the admission lock, the writer reconstructs retained usage and requires all three provider counts with input equal to the measured prompt. It appends covered consumption and releases only proven unused token reservation together with a separate immutable settlement receipt in one journal commit. Usage above the reservation is recorded as an overrun. Whole-job time stays reserved. Jobs, outbox and operational receipts are not rewritten. Exact replay checks observation, closed-job and policy hashes plus exact posting sequence and operations; conflicting telemetry refuses instead of becoming implicit correction authority. Policy expiry is rechecked immediately before commit.

Tests cover concurrent independent Store instances, expired/absent/wrong-principal policy, missing or ambiguous telemetry, precommit interruption, a lost response after commit, conflicting replay, altered postings, overrun and invalid policy shape. The lost-response test uses a panic boundary and store reopen, not actual process death. The fixture uses retained source, a seeded launched snapshot and real resource/recovery operations with actor revocation; it does not qualify production admission or backend capacity. The outbox comparison starts empty and is not a selected-outbox integration proof.

Initial candidate 51a81cf6 failed two tests because NewStore expects the runtime parent and the tests passed the lifecycle subdirectory. Corrected candidate 30db359a changes only those two reopen calls to filepath.Dir(s.Root). Failed signed receipt and guest archive are retained under qualification-51a81cf6 and retained-b9d6dcc2; that head was not published.

Full isolated qualification passed, with signed receipt, source, output and archive verified. See qualification-summary.md for exact identifiers and limits.

Remaining work includes authenticated production invocation, correction lineage, whole-job time evidence, monetary pricing and panel/synthesis/retry accounting, production observer/queue/worker capacity, ledger/mirror/distillation/retention, and native/recovery/operator acceptance. Both #717 and #719 remain incomplete. This implementation does not authorize merge, production activation or any reserved operator act.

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
  "id": "ci-review-30db359a-v1",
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
{"schema":"zeo.ci-request/v1","id":"64450b00b42fd6f4aa7872cfefe7e52efbe752bafc2baf908e4c363b965580c4","plan_id":"ci-review-30db359a-v1","plan_digest":"4c763e63c9239b2e601184e0fc05ef40edb8704e9f0e1dd1bd930cb0e34c6306","repository":"rodriveracom/zero-employee","head_sha":"30db359af681cda8823bd0bd3a465aa61b69cccb","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"faf76c6a50bdabff97d066929bc8caecc7070d9b9f7689e38cdf1040ecdaf6e0","generation":"reviewtokensettlement2","created_at":"2026-09-22T08:27:42.629271Z"}

````

## receipt.json

````
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"64450b00b42fd6f4aa7872cfefe7e52efbe752bafc2baf908e4c363b965580c4","plan_id":"ci-review-30db359a-v1","plan_digest":"4c763e63c9239b2e601184e0fc05ef40edb8704e9f0e1dd1bd930cb0e34c6306","repository":"rodriveracom/zero-employee","head_sha":"30db359af681cda8823bd0bd3a465aa61b69cccb","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"faf76c6a50bdabff97d066929bc8caecc7070d9b9f7689e38cdf1040ecdaf6e0","generation":"reviewtokensettlement2","created_at":"2026-09-22T08:27:42.629271Z"},"plan_digest":"4c763e63c9239b2e601184e0fc05ef40edb8704e9f0e1dd1bd930cb0e34c6306","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-22T08:27:52.510257Z","completed_at":"2026-09-22T08:43:23.984067Z","log_digest":"626583c31074d941d2797c366c46bd8b68ba73520449a95705eb781efd00a46d","log_bytes":28044,"signature":"J5gpIUun/qjDweGpUViitDNU77CrcD4ADgIidcWNF/utUTtjLbeUxwWot3ErMHIkK5WJjIgP/1JZTALl1IdTBQ=="}

````

## publication.json

````
{"receipt_digest":"sha256:0d9e1c3b41924b97f1e646543d41c3b15277300da6724ff945b5f2ffec850fdd","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"64450b00b42fd6f4aa7872cfefe7e52efbe752bafc2baf908e4c363b965580c4","sha":"30db359af681cda8823bd0bd3a465aa61b69cccb","state":"PUBLISHED"}

````

## retirement.json

````
{"request_id":"64450b00b42fd6f4aa7872cfefe7e52efbe752bafc2baf908e4c363b965580c4","receipt_digest":"0d9e1c3b41924b97f1e646543d41c3b15277300da6724ff945b5f2ffec850fdd","retired_at":"2026-09-22T08:45:17.021108Z","retirement_helper":{"binary":"/home/rodbot.guest/.local/lib/zeo-ci-guest/7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455/zeo-ci-guest","sha256":"7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455"}}

````

## preflight.txt

````
Tue Sep 22 08:27:22 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1K-blocks     Used Available Use% Mounted on
/dev/root       19221248 17889672   1315192  94% /
/dev/vdb1       40971488 15177360  23680696  40% /var/lib/docker
576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6  /home/rodbot.guest/.local/bin/woodpecker-cli
sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a

````

## host-capacity.txt

````
Filesystem   1024-blocks      Used Available Capacity iused    ifree %iused  Mounted on
/dev/disk3s5   482797652 449999124   9179112    99% 4001380 91791120    4%   /System/Volumes/Data

````

## post-clock.txt

````
Tue Sep 22 08:44:45 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17971932   1232932      94% /
/dev/vdb1         40971488 15177372  23680684      40% /var/lib/docker

````

## archive.sha256

````
53d4832c82f18d94dced2c2472de3a03806f018218fbb69558f61fa61673bec5  /Volumes/AIPEMedia1/zeo-independent/overnight-717-719-20260921/retained-64450b00/guest.tar.gz

````

## remote-ref.json

````
{"ref":"refs/heads/principal/ci-review-reliability-20260921","node_id":"REF_kwDOTyiKvdoAM3JlZnMvaGVhZHMvcHJpbmNpcGFsL2NpLXJldmlldy1yZWxpYWJpbGl0eS0yMDI2MDkyMQ","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/ci-review-reliability-20260921","object":{"sha":"30db359af681cda8823bd0bd3a465aa61b69cccb","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/30db359af681cda8823bd0bd3a465aa61b69cccb"}}
````

## github-status.json

````
{"state":"pending","statuses":[{"url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/30db359af681cda8823bd0bd3a465aa61b69cccb","avatar_url":"https://avatars.githubusercontent.com/oa/3856991?v=4","id":54649563117,"node_id":"SC_kwDOTyiKvc8AAAAMuV4n7Q","state":"pending","description":"Pipeline is running","target_url":"https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/87/1","context":"ci/woodpecker/pr/runtime-go-v1","created_at":"2026-09-22T08:45:54Z","updated_at":"2026-09-22T08:45:54Z"}],"sha":"30db359af681cda8823bd0bd3a465aa61b69cccb","total_count":1,"repository":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments"},"commit_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/30db359af681cda8823bd0bd3a465aa61b69cccb","url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/30db359af681cda8823bd0bd3a465aa61b69cccb/status"}
````

## woodpecker-87-running.json

````
{"id":1006,"number":87,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"running","errors":null,"created":1790066751,"updated":1790066753,"started":1790066753,"finished":0,"deploy_to":"","deploy_task":"","commit":"30db359af681cda8823bd0bd3a465aa61b69cccb","branch":"main","rerun_count":0,"ref":"refs/pull/138/merge","refspec":"principal/ci-review-reliability-20260921:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/138","reviewed_by":"","reviewed":0,"workflows":[{"id":206,"pipeline_id":1006,"pid":1,"name":"runtime-go-v1","state":"running","started":1790066753,"agent_id":4,"children":[{"id":999,"uuid":"01M344NY9YKW3DPFKYB6ANYYBQ","pipeline_id":1006,"pid":2,"ppid":1,"name":"git","state":"success","exit_code":0,"started":1790066755,"finished":1790066768,"type":"clone"},{"id":1000,"uuid":"01M344NY9ZX9FZ7G9VSVAX2BAT","pipeline_id":1006,"pid":3,"ppid":1,"name":"runtime-full-go-gate","state":"running","exit_code":0,"started":1790066768,"type":"commands"}]}],"changed_files":[".release/ci-review-reliability-717-719.md","Makefile","app/Operator/OperatorRuntimeObservation.swift","app/Operator/OperatorRuntimeStatusView.swift","app/Operator/OperatorWorkspaceViews.swift","app/OperatorTests/OperatorClientTests.swift","cmd/zeo/ci_local.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","cmd/zeo/delivery_policy.go","cmd/zeo/main.go","cmd/zeo/work_ledger_flags_test.go","contracts/organization_attempt.schema.json","contracts/organization_review_test.go","contracts/organization_work_packet.schema.json","contracts/ruling_admission_test.go","contracts/work_ledger_test.go","docs/ci-review-reliability-20260921.md","docs/operator-review-reconciliation-719.md","docs/work-ledger-runtime.md","docs/worker-custody-recovery-717.md","internal/authorityjson/decode.go","internal/authorityjson/decode_test.go","internal/contextledger/integrity_test.go","internal/contextledger/ledger.go","internal/contextledger/storage.go","internal/corpus/lint.go","internal/corpus/relations.go","internal/corpus/relations_revision_test.go","internal/delivery/authority_store.go","internal/delivery/authority_store_test.go","internal/delivery/github_client.go","internal/delivery/lifecycle_diagnostic.go","internal/delivery/local_ci.go","internal/delivery/local_ci_test.go","internal/delivery/provider_diagnostic_test.go","internal/delivery/review_budget_directory_test.go","internal/delivery/review_github.go","internal/delivery/review_github_comment.go","internal/delivery/review_github_comment_test.go","internal/delivery/review_github_credentials.go","internal/delivery/review_github_credentials_test.go","internal/delivery/review_github_lazy_test.go","internal/delivery/review_github_pagination.go","internal/delivery/review_github_pagination_test.go","internal/delivery/review_github_source.go","internal/delivery/review_github_source_test.go","internal/delivery/review_github_test.go","internal/delivery/review_github_transport.go","internal/delivery/review_github_transport_test.go","internal/delivery/review_publication.go","internal/delivery/review_publication_adapter_integration_test.go","internal/delivery/review_publication_budget.go","internal/delivery/review_publication_budget_inspect.go","internal/delivery/review_publication_budget_test.go","internal/delivery/review_publication_execution.go","internal/delivery/review_publication_execution_test.go","internal/delivery/review_publication_inspect.go","internal/delivery/review_publication_inspect_test.go","internal/delivery/review_publication_policy.go","internal/delivery/review_publication_policy_test.go","internal/delivery/review_publication_reconcile_test.go","internal/delivery/review_publication_render.go","internal/delivery/review_publication_render_test.go","internal/delivery/review_publication_test.go","internal/delivery/review_publisher_selection_test.go","internal/delivery/server_discovery_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_projection.go","internal/delivery/server_projection_pinned.go","internal/delivery/server_projection_test.go","internal/delivery/server_source.go","internal/delivery/server_source_report_test.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/inferenceadapter/adapter.go","internal/inferenceadapter/response.go","internal/inferenceadapter/response_test.go","internal/inferenceadapter/review.go","internal/inferenceadapter/review_test.go","internal/lifecycle/claude.go","internal/lifecycle/claude_test.go","internal/lifecycle/codex.go","internal/lifecycle/codex_test.go","internal/lifecycle/controller.go","internal/lifecycle/endpoint_state_fence_test.go","internal/lifecycle/evidence_assignment.go","internal/lifecycle/evidence_assignment_test.go","internal/lifecycle/evidence_capability_test.go","internal/lifecycle/evidence_delivery.go","internal/lifecycle/evidence_generation.go","internal/lifecycle/evidence_generation_admission_test.go","internal/lifecycle/evidence_map.go","internal/lifecycle/evidence_outcome.go","internal/lifecycle/evidence_outcome_test.go","internal/lifecycle/evidence_ownership.go","internal/lifecycle/evidence_request.go","internal/lifecycle/evidence_request_test.go","internal/lifecycle/evidence_resources.go","internal/lifecycle/evidence_schedule.go","internal/lifecycle/evidence_transaction.go","internal/lifecycle/evidence_transaction_test.go","internal/lifecycle/evidence_usage.go","internal/lifecycle/evidence_usage_test.go","internal/lifecycle/evidence_work.go","internal/lifecycle/evidence_worker.go","internal/lifecycle/exceptional_recovery.go","internal/lifecycle/exceptional_recovery_test.go","internal/lifecycle/peer_admission.go","internal/lifecycle/peer_admission_test.go","internal/lifecycle/provider_operations.go","internal/lifecycle/provider_operations_test.go","internal/lifecycle/provider_peer.go","internal/lifecycle/provider_peer_test.go","internal/lifecycle/provider_transition.go","internal/lifecycle/provider_transition_poll_test.go","internal/lifecycle/review_admission.go","internal/lifecycle/review_admission_test.go","internal/lifecycle/review_assignment.go","internal/lifecycle/review_assignment_test.go","internal/lifecycle/review_budget.go","internal/lifecycle/review_budget_test.go","internal/lifecycle/review_delivery.go","internal/lifecycle/review_delivery_test.go","internal/lifecycle/review_execution_binding.go","internal/lifecycle/review_execution_binding_test.go","internal/lifecycle/review_generation.go","internal/lifecycle/review_generation_admission.go","internal/lifecycle/review_generation_admission_test.go","internal/lifecycle/review_generation_test.go","internal/lifecycle/review_input.go","internal/lifecycle/review_input_test.go","internal/lifecycle/review_launch_test.go","internal/lifecycle/review_profile.go","internal/lifecycle/review_profile_test.go","internal/lifecycle/review_publication_material.go","internal/lifecycle/review_publication_source.go","internal/lifecycle/review_recovery_test.go","internal/lifecycle/review_result.go","internal/lifecycle/review_result_test.go","internal/lifecycle/review_selection.go","internal/lifecycle/review_selection_integration_test.go","internal/lifecycle/review_selection_test.go","internal/lifecycle/review_settlement.go","internal/lifecycle/review_settlement_test.go","internal/lifecycle/review_source_admission.go","internal/lifecycle/review_transaction_fence.go","internal/lifecycle/review_transaction_fence_test.go","internal/lifecycle/review_usage.go","internal/lifecycle/review_usage_test.go","internal/lifecycle/ruling_completion.go","internal/lifecycle/ruling_completion_test.go","internal/lifecycle/ruling_delivery.go","internal/lifecycle/ruling_delivery_test.go","internal/lifecycle/store.go","internal/localci/authority_decode_test.go","internal/localci/external_storage.go","internal/localci/model.go","internal/localci/runner.go","internal/localci/server_policy.go","internal/localci/server_range_test.go","internal/localci/storage_observation.go","internal/localci/storage_observation_test.go","internal/localci/store.go","internal/localci/worker_admission.go","internal/localci/worker_admission_custody.go","internal/localci/worker_admission_custody_test.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_control_root_test.go","internal/localci/worker_custodian.go","internal/localci/worker_custodian_test.go","internal/localci/worker_custody_identity.go","internal/localci/worker_custody_identity_test.go","internal/localci/worker_custody_lifetime_test.go","internal/localci/worker_custody_observation.go","internal/localci/worker_custody_observation_test.go","internal/localci/worker_custody_reservation_test.go","internal/localci/worker_drain_active.go","internal/localci/worker_drain_active_test.go","internal/localci/worker_drain_episode.go","internal/localci/worker_drain_episode_test.go","internal/localci/worker_drain_observation.go","internal/localci/worker_drain_observation_test.go","internal/localci/worker_hold_connections_test.go","internal/localci/worker_install_test.go","internal/localci/worker_inventory.go","internal/localci/worker_inventory_test.go","internal/localci/worker_launchd.go","internal/localci/worker_launchd_test.go","internal/localci/worker_live_preconditions_test.go","internal/localci/worker_migration_host_test.go","internal/localci/worker_owner_ambiguity_test.go","internal/localci/worker_owner_release.go","internal/localci/worker_owner_release_inspect.go","internal/localci/worker_owner_release_inspect_test.go","internal/localci/worker_owner_release_test.go","internal/localci/worker_owner_rename_darwin.go","internal/localci/worker_owner_rename_linux.go","internal/localci/worker_owner_rename_other.go","internal/localci/worker_owner_retirement_test.go","internal/localci/worker_park_drained.go","internal/localci/worker_park_drained_test.go","internal/localci/worker_reconcile_next.go","internal/localci/worker_reconcile_next_host_test.go","internal/localci/worker_reconcile_next_test.go","internal/localci/worker_reconciliation_completion.go","internal/localci/worker_reconciliation_completion_test.go","internal/localci/worker_scheduling_hold.go","internal/localci/worker_scheduling_hold_test.go","internal/localci/worker_ssh_diagnostic.go","internal/localci/worker_ssh_diagnostic_test.go","internal/localci/worker_supervisor_client.go","internal/localci/worker_supervisor_client_test.go","internal/localci/worker_supervisor_control.go","internal/localci/worker_supervisor_control_test.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_host_test.go","internal/localci/worker_transport_child.go","internal/localci/worker_transport_child_test.go","internal/localci/worker_transport_gate.go","internal/localci/worker_transport_gate_integration_test.go","internal/localci/worker_transport_gate_test.go","internal/localci/worker_transport_recovery.go","internal/localci/worker_transport_recovery_test.go","internal/localci/worker_transport_session.go","internal/localci/worker_transport_session_test.go","internal/operator/review_reconcile_test.go","internal/operator/store.go","internal/organization/analysis_work.go","internal/organization/inspect_review.go","internal/organization/inspect_review_test.go","internal/organization/occupancy_fence_test.go","internal/organization/ownership.go","internal/organization/review_attempt.go","internal/organization/review_attempt_test.go","internal/organization/review_call_intent.go","internal/organization/review_call_intent_test.go","internal/organization/review_disposition.go","internal/organization/review_disposition_test.go","internal/organization/review_execution.go","internal/organization/review_execution_test.go","internal/organization/review_findings.go","internal/organization/review_findings_test.go","internal/organization/review_observation.go","internal/organization/review_observation_result.go","internal/organization/review_observation_result_test.go","internal/organization/review_observation_test.go","internal/organization/review_observed_call.go","internal/organization/review_observed_call_test.go","internal/organization/review_occupancy.go","internal/organization/review_occupancy_test.go","internal/organization/review_queue.go","internal/organization/review_queue_claim.go","internal/organization/review_queue_claim_test.go","internal/organization/review_queue_supersession.go","internal/organization/review_queue_supersession_test.go","internal/organization/review_queue_test.go","internal/organization/review_request.go","internal/organization/review_request_test.go","internal/organization/review_runtime_admission_test.go","internal/organization/review_writer_custody_test.go","internal/organization/ruling_delivery.go","internal/organization/ruling_delivery_inventory.go","internal/organization/ruling_delivery_inventory_test.go","internal/organization/ruling_delivery_test.go","internal/organization/ruling_finalization.go","internal/organization/ruling_finalization_process_test.go","internal/organization/ruling_finalization_test.go","internal/organization/ruling_inventory.go","internal/organization/ruling_inventory_test.go","internal/organization/ruling_observation.go","internal/organization/ruling_observation_process_test.go","internal/organization/ruling_observation_test.go","internal/organization/ruling_request_authorization.go","internal/organization/ruling_request_authorization_test.go","internal/organization/work.go","internal/organization/work_ledger.go","internal/organization/work_ledger_git_test.go","internal/organization/work_ledger_read.go","internal/organization/work_ledger_read_test.go","internal/organization/work_ledger_ruling.go","internal/organization/work_ledger_ruling_test.go","internal/organization/work_ledger_test.go","internal/processidentity/identity_test.go","internal/processidentity/tree.go","internal/processidentity/tree_test.go","internal/reviewartifact/admission.go","internal/reviewartifact/findings.go","internal/reviewartifact/findings_test.go","internal/reviewartifact/git_source.go","internal/reviewartifact/git_source_test.go","internal/reviewartifact/request.go","internal/reviewartifact/request_test.go","internal/reviewartifact/scheduling.go","internal/reviewartifact/scheduling_test.go","internal/reviewartifact/source.go","internal/reviewartifact/source_test.go","internal/reviewartifact/synthesis.go","internal/reviewartifact/synthesis_test.go","internal/service/api.go","internal/service/architect_test.go","internal/service/architect_visibility.go","internal/service/ci_observation.go","internal/service/ci_observation_test.go","internal/service/coordinator.go","internal/service/operator.go","internal/service/operator_review_reconcile.go","internal/service/operator_review_reconcile_test.go","internal/service/operator_review_socket_test.go","internal/service/operator_runtime_observation.go","internal/service/operator_runtime_observation_test.go","internal/service/review_disposition_visibility_test.go","internal/service/review_publication.go","internal/service/review_publication_integration_test.go","internal/service/review_publication_sweep.go","internal/service/review_publication_sweep_test.go","internal/service/review_publication_test.go","internal/service/review_publication_visibility.go","internal/service/review_source.go","internal/service/review_source_test.go","internal/service/ruling_completion.go","internal/service/ruling_delivery.go","internal/service/ruling_delivery_test.go","internal/service/ruling_observation.go","internal/service/ruling_sources.go","internal/service/ruling_sources_test.go","internal/service/standing_recovery.go","internal/service/supervisor_isolation.go","internal/service/work_ledger.go","internal/service/work_ledger_config.go","internal/service/work_ledger_config_test.go","internal/service/work_ledger_read.go","internal/service/work_ledger_rule.go","internal/service/work_ledger_socket_test.go","internal/workledger/admission.go","internal/workledger/admission_test.go","internal/workledger/command.go","internal/workledger/command_guard_test.go","internal/workledger/command_test.go","internal/workledger/git_store.go","internal/workledger/git_store_files.go","internal/workledger/git_store_files_other.go","internal/workledger/git_store_test.go","internal/workledger/git_transaction_test.go","internal/workledger/message_process_test.go","internal/workledger/message_record.go","internal/workledger/message_record_test.go","internal/workledger/message_replay_test.go","internal/workledger/mixed_append.go","internal/workledger/mixed_append_test.go","internal/workledger/mixed_history_test.go","internal/workledger/query.go","internal/workledger/query_test.go","internal/workledger/read_audit.go","internal/workledger/read_audit_test.go","internal/workledger/record.go","internal/workledger/record_reader.go","internal/workledger/record_reader_test.go","internal/workledger/record_test.go","internal/workledger/reference_closure.go","internal/workledger/reference_closure_test.go","internal/workledger/ruling_admission.go","internal/workledger/ruling_answer_origin.go","internal/workledger/ruling_answer_origin_test.go","internal/workledger/ruling_append.go","internal/workledger/ruling_append_test.go","internal/workledger/ruling_closure.go","internal/workledger/ruling_closure_test.go","internal/workledger/ruling_history.go","internal/workledger/ruling_history_test.go","internal/workledger/ruling_intent.go","internal/workledger/ruling_intent_test.go","internal/workledger/ruling_number.go","internal/workledger/ruling_number_test.go","internal/workledger/ruling_origin.go","internal/workledger/ruling_origin_test.go","internal/workledger/ruling_pending.go","internal/workledger/ruling_pending_test.go","internal/workledger/ruling_process_test.go","internal/workledger/ruling_record.go","internal/workledger/ruling_record_test.go","internal/workledger/ruling_request.go","internal/workledger/ruling_request_identity.go","internal/workledger/ruling_request_test.go","internal/workledger/say_command.go","internal/workledger/say_command_test.go","internal/workledger/transaction_identity.go","internal/workledger/transaction_identity_test.go","internal/workledger/wire_query.go","internal/workledger/wire_query_test.go"],"pr_draft":true,"version":"3.18.1","title":"Prepare durable worker custody, reviews, and work history (#717/#719)","message":"Prepare durable worker custody, reviews, and work history (#717/#719)","timestamp":0,"sender":"matorclawson","author_email":""}
````

## source-delta.patch

````
diff --git a/internal/lifecycle/evidence_ownership.go b/internal/lifecycle/evidence_ownership.go
index b19d4749..c371b332 100644
--- a/internal/lifecycle/evidence_ownership.go
+++ b/internal/lifecycle/evidence_ownership.go
@@ -294,6 +294,12 @@ func (a *evidenceJournalAuthority) AuthorizeEvidence(t EvidenceTransaction) ([]S
 			return nil, ErrEvidenceAuthority
 		}
 	}
+	return a.store.evidenceEnvelopes(g, state)
+}
+
+// Resolve every retained grant so shared policy and historical obligations
+// remain part of the same journal arithmetic, including after actor revocation.
+func (s *Store) evidenceEnvelopes(g EvidenceGrant, state EvidenceState) ([]StaffingResourceEnvelope, error) {
 	all := g.envelopes()
 	seen := map[StaffingResourceKey]StaffingResourceEnvelope{}
 	for _, e := range all {
@@ -303,7 +309,7 @@ func (a *evidenceJournalAuthority) AuthorizeEvidence(t EvidenceTransaction) ([]S
 		if job.Ownership == nil {
 			return nil, ErrEvidenceAuthority
 		}
-		prior, err := a.store.readEvidenceGrant(job.Ownership.GrantID)
+		prior, err := s.readEvidenceGrant(job.Ownership.GrantID)
 		if err != nil {
 			return nil, err
 		}
diff --git a/internal/lifecycle/evidence_transaction.go b/internal/lifecycle/evidence_transaction.go
index 576d3696..7bc513ff 100644
--- a/internal/lifecycle/evidence_transaction.go
+++ b/internal/lifecycle/evidence_transaction.go
@@ -100,11 +100,12 @@ type EvidenceTransactionReceipt struct {
 // capability. The resource arithmetic has no separate writable balance store.
 // History is retained; admission and ordinary writes preserve recovery space.
 type EvidenceState struct {
-	SchemaVersion int                               `json:"schema_version"`
-	Jobs          map[string]EvidenceJob            `json:"jobs"`
-	Postings      []StaffingResourcePosting         `json:"postings"`
-	Outbox        map[string]EvidenceDeliveryIntent `json:"outbox"`
-	Receipts      []EvidenceTransactionReceipt      `json:"receipts"`
+	TokenSettlements []ReviewTokenSettlementReceipt    `json:"token_settlements,omitempty"`
+	SchemaVersion    int                               `json:"schema_version"`
+	Jobs             map[string]EvidenceJob            `json:"jobs"`
+	Postings         []StaffingResourcePosting         `json:"postings"`
+	Outbox           map[string]EvidenceDeliveryIntent `json:"outbox"`
+	Receipts         []EvidenceTransactionReceipt      `json:"receipts"`
 }
 
 func validEvidenceDigest(s string) bool {
diff --git a/internal/lifecycle/review_budget.go b/internal/lifecycle/review_budget.go
index 065202bd..e11fae1a 100644
--- a/internal/lifecycle/review_budget.go
+++ b/internal/lifecycle/review_budget.go
@@ -7,14 +7,15 @@ import "time"
 // limit at the same key refuses against retained journal history. A new window
 // is an explicit policy act, not something a retry or head update can choose.
 type ReviewProjectBudget struct {
-	ProjectID     string `json:"project_id"`
-	WindowID      string `json:"window_id"`
-	PolicyID      string `json:"policy_id"`
-	Concurrency   int64  `json:"concurrency"`
-	Tokens        int64  `json:"tokens"`
-	Milliseconds  int64  `json:"milliseconds"`
-	ReserveTokens int64  `json:"reserve_tokens"`
-	ReserveMillis int64  `json:"reserve_milliseconds"`
+	TokenSettlement *ReviewTokenSettlementPolicy `json:"token_settlement,omitempty"`
+	ProjectID       string                       `json:"project_id"`
+	WindowID        string                       `json:"window_id"`
+	PolicyID        string                       `json:"policy_id"`
+	Concurrency     int64                        `json:"concurrency"`
+	Tokens          int64                        `json:"tokens"`
+	Milliseconds    int64                        `json:"milliseconds"`
+	ReserveTokens   int64                        `json:"reserve_tokens"`
+	ReserveMillis   int64                        `json:"reserve_milliseconds"`
 }
 
 func (g EvidenceGrant) validateReviewBudget() error {
@@ -22,6 +23,11 @@ func (g EvidenceGrant) validateReviewBudget() error {
 	if b == nil {
 		return nil // Retained legacy grants remain readable for recovery.
 	}
+	if p := b.TokenSettlement; p != nil {
+		if !staffingCanonicalID(p.ID) || len(p.ID) > 128 || !staffingCanonicalID(p.PrincipalID) || len(p.PrincipalID) > 128 || p.PrincipalID == g.ActorID || p.PrincipalID == g.WorkerID || p.Basis != "provider-total-with-measured-input/v1" || !p.ExpiresAt.After(g.IssuedAt) {
+			return ErrEvidenceInvalid
+		}
+	}
 	for _, id := range []string{b.ProjectID, b.WindowID, b.PolicyID} {
 		if !staffingCanonicalID(id) || len(id) > 128 {
 			return ErrEvidenceInvalid
diff --git a/internal/lifecycle/review_settlement.go b/internal/lifecycle/review_settlement.go
new file mode 100644
index 00000000..4fd253f0
--- /dev/null
+++ b/internal/lifecycle/review_settlement.go
@@ -0,0 +1,223 @@
+package lifecycle
+
+import (
+	"encoding/json"
+	"errors"
+	"path/filepath"
+	"reflect"
+	"time"
+)
+
+var ErrReviewUsageUnknown = errors.New("lifecycle.review_usage_unknown")
+
+// Explicit protected grant scope. Neither a recovery principal's name nor an
+// actor's revoked grant implies this entitlement. No defaults are supplied.
+type ReviewTokenSettlementPolicy struct {
+	ID          string    `json:"id"`
+	PrincipalID string    `json:"principal_id"`
+	Basis       string    `json:"basis"`
+	ExpiresAt   time.Time `json:"expires_at"`
+}
+
+type ReviewTokenSettlementReceipt struct {
+	ID                string                 `json:"id"`
+	JobID             string                 `json:"job_id"`
+	ClosedJobSHA256   string                 `json:"closed_job_sha256"`
+	PolicySHA256      string                 `json:"policy_sha256"`
+	ObservationSHA256 string                 `json:"observation_sha256"`
+	Observation       ReviewUsageObservation `json:"observation"`
+	Tokens            int64                  `json:"tokens"`
+	ReleasedTokens    int64                  `json:"released_tokens"`
+	SettledAt         time.Time              `json:"settled_at"`
+	FirstPosting      int64                  `json:"first_posting"`
+	LastPosting       int64                  `json:"last_posting"`
+}
+
+// SettleReviewTokens is a trusted runtime effect, not an actor route. Principal
+// must come from authenticated delegation. It settles only final, consistently
+// attributed token usage; whole-job time remains held. It cannot reopen a job,
+// deliver a result, revise admission or mint another generation allowance.
+func (s *Store) SettleReviewTokens(jobID, principal string, profile EvidenceProfile) (ReviewTokenSettlementReceipt, error) {
+	return s.settleReviewTokens(jobID, principal, profile, nil)
+}
+
+func (s *Store) settleReviewTokens(jobID, principal string, profile EvidenceProfile, boundary func(string)) (ReviewTokenSettlementReceipt, error) {
+	var zero ReviewTokenSettlementReceipt
+	if !validEvidenceJobID(jobID) || !staffingCanonicalID(principal) {
+		return zero, ErrEvidenceInvalid
+	}
+	// Own nested profile values before entering the effect fence.
+	profileBytes, err := json.Marshal(profile)
+	if err != nil {
+		return zero, ErrEvidenceInvalid
+	}
+	var frozenProfile EvidenceProfile
+	if json.Unmarshal(profileBytes, &frozenProfile) != nil {
+		return zero, ErrEvidenceInvalid
+	}
+	release, err := s.lockAdmissionTransaction()
+	if err != nil {
+		return zero, err
+	}
+	defer release()
+	state, err := s.readEvidenceState()
+	if err != nil {
+		return zero, err
+	}
+	j, ok := state.Jobs[jobID]
+	if !ok || !j.AccountingClosed || j.Capability != ReviewFindingsCapability || j.Ownership == nil {
+		return zero, ErrEvidenceAuthority
+	}
+	g, err := s.readEvidenceGrant(j.Ownership.GrantID)
+	if err != nil || g.ReviewBudget == nil || g.ReviewBudget.TokenSettlement == nil {
+		return zero, ErrEvidenceAuthority
+	}
+	p := g.ReviewBudget.TokenSettlement
+	now := s.now()
+	if principal != p.PrincipalID || now.Before(g.IssuedAt) || !now.Before(p.ExpiresAt) {
+		return zero, ErrEvidenceAuthority
+	}
+	observation, err := s.ReviewUsage(jobID, frozenProfile)
+	if err != nil {
+		return zero, err
+	}
+	now = s.now()
+	if now.Before(g.IssuedAt) || !now.Before(p.ExpiresAt) {
+		return zero, ErrEvidenceAuthority
+	}
+	if observation.ProviderInputTokens == nil || observation.ProviderOutputTokens == nil || observation.ProviderTotalTokens == nil || *observation.ProviderInputTokens != observation.MeasuredPromptTokens {
+		return zero, ErrReviewUsageUnknown
+	}
+	jobBytes, err := canonicalJSON(j)
+	if err != nil {
+		return zero, err
+	}
+	policyBytes, err := canonicalJSON(p)
+	if err != nil {
+		return zero, err
+	}
+	observationBytes, err := canonicalJSON(observation)
+	if err != nil {
+		return zero, err
+	}
+	id := "review-tokens-" + reviewUsageSHA([]byte(jobID))
+	jobDigest, policyDigest, observationDigest := reviewUsageSHA(jobBytes), reviewUsageSHA(policyBytes), reviewUsageSHA(observationBytes)
+	amount := int64(*observation.ProviderTotalTokens)
+	unused := max(int64(0), g.ReviewBudget.ReserveTokens-amount)
+	for _, prior := range state.TokenSettlements {
+		if prior.JobID == jobID || prior.ID == id {
+			retained, err := canonicalJSON(prior.Observation)
+			if err != nil || reviewUsageSHA(retained) != observationDigest || prior.ID != id || prior.JobID != jobID || prior.ClosedJobSHA256 != jobDigest || prior.PolicySHA256 != policyDigest || prior.ObservationSHA256 != observationDigest || prior.Tokens != amount || prior.ReleasedTokens != unused || prior.SettledAt.IsZero() || prior.SettledAt.After(now) || prior.FirstPosting < 1 || prior.LastPosting < prior.FirstPosting || prior.LastPosting > int64(len(state.Postings)) {
+				return zero, ErrEvidenceConflict
+			}
+			expected := reviewTokenSettlementOperations(g, j, observation, id, observationDigest, prior.SettledAt, amount, unused)
+			postings := state.Postings[prior.FirstPosting-1 : prior.LastPosting]
+			if len(postings) != len(expected) {
+				return zero, ErrEvidenceConflict
+			}
+			for i, posting := range postings {
+				if posting.Sequence != prior.FirstPosting+int64(i) || !reflect.DeepEqual(posting.Operation, expected[i]) {
+					return zero, ErrEvidenceConflict
+				}
+			}
+			if err := syncDirectory(s.Root); err != nil {
+				return zero, err
+			}
+			return prior, nil
+		}
+	}
+	envelopes, err := s.evidenceEnvelopes(g, state)
+	if err != nil {
+		return zero, err
+	}
+	balances, err := ApplyStaffingResources(envelopes, state.Postings, nil)
+	if err != nil {
+		return zero, err
+	}
+	tokenReservation := g.reviewBudgetReservations()[1]
+	found := false
+	for _, account := range balances.States {
+		if account.Envelope.Key != tokenReservation.envelope.Key {
+			continue
+		}
+		for _, reservation := range account.Reservations {
+			if reservation.ID == jobID {
+				if reservation.OrganizationID != j.OrganizationID || reservation.Remaining != tokenReservation.amount || reservation.Canceled {
+					return zero, ErrEvidenceConflict
+				}
+				found = true
+			}
+		}
+		for _, exposure := range account.Exposures {
+			if exposure.ReservationID == jobID && exposure.Remaining != 0 {
+				return zero, ErrEvidenceConflict
+			}
+		}
+	}
+	if !found {
+		return zero, ErrEvidenceConflict
+	}
+	operations := reviewTokenSettlementOperations(g, j, observation, id, observationDigest, now, amount, unused)
+	resources, err := ApplyStaffingResources(envelopes, state.Postings, operations)
+	if err != nil {
+		return zero, err
+	}
+	before, err := canonicalJSON(state)
+	if err != nil {
+		return zero, err
+	}
+	receipt := ReviewTokenSettlementReceipt{ID: id, JobID: jobID, ClosedJobSHA256: jobDigest, PolicySHA256: policyDigest, ObservationSHA256: observationDigest, Observation: observation, Tokens: amount, ReleasedTokens: unused, SettledAt: now, FirstPosting: int64(len(state.Postings)) + 1, LastPosting: int64(len(resources.Postings))}
+	// No assignment to Jobs, Outbox or operational Receipts is permitted here.
+	state.Postings = resources.Postings
+	state.TokenSettlements = append(state.TokenSettlements, receipt)
+	encoded, err := canonicalJSON(state)
+	if err != nil {
+		return zero, err
+	}
+	reserved := 0
+	for _, job := range state.Jobs {
+		if !job.AccountingClosed {
+			reserved += evidenceRecoverySlot
+			if job.ResultSHA256 == "" {
+				reserved += evidenceRecoverySlot
+			}
+		}
+	}
+	for _, account := range resources.States {
+		for _, reservation := range account.Reservations {
+			if reservation.Remaining != 0 {
+				reserved += evidenceRecoverySlot
+			}
+		}
+		for _, exposure := range account.Exposures {
+			if exposure.Remaining != 0 {
+				reserved += evidenceRecoverySlot
+			}
+		}
+	}
+	if len(encoded)-len(before) > evidenceRecoverySlot || len(encoded)+reserved > evidenceStateLimit {
+		return zero, ErrEvidenceStorage
+	}
+	if boundary != nil {
+		boundary("before-commit")
+	}
+	if now := s.now(); now.Before(g.IssuedAt) || !now.Before(p.ExpiresAt) {
+		return zero, ErrEvidenceAuthority
+	}
+	if err := atomicJSON(filepath.Join(s.Root, "evidence-work-state.json"), state); err != nil {
+		return zero, err
+	}
+	if boundary != nil {
+		boundary("after-commit")
+	}
+	return receipt, nil
+}
+
+func reviewTokenSettlementOperations(g EvidenceGrant, j EvidenceJob, observation ReviewUsageObservation, id, digest string, at time.Time, amount, unused int64) []StaffingResourceOperation {
+	key := g.reviewBudgetReservations()[1].envelope.Key
+	ops := []StaffingResourceOperation{{ID: id + "-observe", Kind: StaffingObserveCovered, Key: key, OrganizationID: j.OrganizationID, ReservationID: j.ID, Amount: amount, Observation: &StaffingResourceObservation{SourceID: g.ID, ObservationID: id, ObservedAt: observation.ObservedAt, IngestedAt: at}}}
+	if unused > 0 {
+		ops = append(ops, StaffingResourceOperation{ID: id + "-release", Kind: StaffingRelease, Key: key, OrganizationID: j.OrganizationID, ReservationID: j.ID, Amount: unused, ReleaseEvidence: &StaffingResourceReleaseEvidence{ID: id + "-final", Digest: digest, Key: key, OrganizationID: j.OrganizationID, ReservationID: j.ID, Reclaimable: unused, Final: true}})
+	}
+	return ops
+}
diff --git a/internal/lifecycle/review_settlement_test.go b/internal/lifecycle/review_settlement_test.go
new file mode 100644
index 00000000..6a2ec6d6
--- /dev/null
+++ b/internal/lifecycle/review_settlement_test.go
@@ -0,0 +1,295 @@
+package lifecycle
+
+import (
+	"encoding/json"
+	"errors"
+	"os"
+	"path/filepath"
+	"reflect"
+	"sync"
+	"testing"
+	"time"
+)
+
+func testReviewSettlementPolicy() *ReviewTokenSettlementPolicy {
+	return &ReviewTokenSettlementPolicy{ID: "token-policy", PrincipalID: "usage-settler", Basis: "provider-total-with-measured-input/v1", ExpiresAt: time.Now().Add(2 * time.Hour)}
+}
+
+func TestReviewTokenSettlementConcurrentReplayPreservesClosedJob(t *testing.T) {
+	policy := testReviewSettlementPolicy()
+	s, g, p, j, _, _ := reviewUsageFixture(t, policy)
+	before, err := s.readEvidenceState()
+	if err != nil {
+		t.Fatal(err)
+	}
+	const writers = 8
+	receipts := make([]ReviewTokenSettlementReceipt, writers)
+	errs := make([]error, writers)
+	var wg sync.WaitGroup
+	for i := range receipts {
+		wg.Add(1)
+		go func(i int) {
+			defer wg.Done()
+			reopened, err := NewStore(filepath.Dir(s.Root))
+			if err != nil {
+				errs[i] = err
+				return
+			}
+			receipts[i], errs[i] = reopened.SettleReviewTokens(j.ID, policy.PrincipalID, p)
+		}(i)
+	}
+	wg.Wait()
+	for i := range receipts {
+		if errs[i] != nil || !reflect.DeepEqual(receipts[0], receipts[i]) {
+			t.Fatal("duplicate settlement", i, receipts[i], errs[i])
+		}
+	}
+	r := receipts[0]
+	if r.Tokens != 130 || r.ReleasedTokens != g.ReviewBudget.ReserveTokens-130 {
+		t.Fatal("wrong token reconciliation", r)
+	}
+	after, err := s.readEvidenceState()
+	if err != nil {
+		t.Fatal(err)
+	}
+	if !reflect.DeepEqual(before.Jobs, after.Jobs) || !reflect.DeepEqual(before.Outbox, after.Outbox) || !reflect.DeepEqual(before.Receipts, after.Receipts) || !reflect.DeepEqual(before.Postings, after.Postings[:len(before.Postings)]) || len(after.TokenSettlements) != 1 || len(after.Postings) != len(before.Postings)+2 {
+		t.Fatal("settlement rewrote operational history")
+	}
+	balances, err := ApplyStaffingResources(g.envelopes(), after.Postings, nil)
+	if err != nil {
+		t.Fatal(err)
+	}
+	for _, account := range balances.States {
+		switch account.Envelope.Key.Unit {
+		case StaffingTokens:
+			if account.Consumption != 130 || account.Reserved != 0 {
+				t.Fatal("tokens not settled", account)
+			}
+		case StaffingReviewMillis:
+			if account.Consumption != 0 || account.Reserved != g.ReviewBudget.ReserveMillis {
+				t.Fatal("generation duration released whole-job time", account)
+			}
+		}
+	}
+	s.now = func() time.Time { return policy.ExpiresAt }
+	if _, err := s.SettleReviewTokens(j.ID, policy.PrincipalID, p); !errors.Is(err, ErrEvidenceAuthority) {
+		t.Fatal("expired policy replay authorized", err)
+	}
+}
+
+func TestReviewTokenSettlementRequiresIndependentPolicyAndKnownUsage(t *testing.T) {
+	for _, mode := range []string{"no-policy", "actor", "worker", "wrong-principal", "expired", "unknown", "ambiguous", "expiry-at-commit"} {
+		t.Run(mode, func(t *testing.T) {
+			policy := testReviewSettlementPolicy()
+			if mode == "no-policy" {
+				policy = nil
+			}
+			s, g, p, j, dir, _ := reviewUsageFixture(t, policy)
+			principal := "usage-settler"
+			want := ErrEvidenceAuthority
+			switch mode {
+			case "actor":
+				principal = g.ActorID
+			case "worker":
+				principal = g.WorkerID
+			case "wrong-principal":
+				principal = "other-settler"
+			case "expired":
+				s.now = func() time.Time { return policy.ExpiresAt }
+			case "unknown", "ambiguous":
+				path := filepath.Join(dir, "generation-01-result.json")
+				raw, err := os.ReadFile(path)
+				if err != nil {
+					t.Fatal(err)
+				}
+				var record evidenceGenerationRecord
+				if json.Unmarshal(raw, &record) != nil {
+					t.Fatal("fixture decode")
+				}
+				if mode == "unknown" {
+					record.Result.TotalTokens = nil
+				} else {
+					input, total := 30, 131
+					record.Result.InputTokens = &input
+					record.Result.TotalTokens = &total
+				}
+				resultBytes, _ := json.Marshal(record.Result)
+				record.ResultSHA256 = reviewUsageSHA(resultBytes)
+				encoded, _ := json.Marshal(record)
+				if err := os.WriteFile(path, encoded, 0600); err != nil {
+					t.Fatal(err)
+				}
+				want = ErrReviewUsageUnknown
+			}
+			before, err := s.readEvidenceState()
+			if err != nil {
+				t.Fatal(err)
+			}
+			_, err = s.settleReviewTokens(j.ID, principal, p, func(stage string) {
+				if mode == "expiry-at-commit" && stage == "before-commit" {
+					s.now = func() time.Time { return policy.ExpiresAt }
+				}
+			})
+			if !errors.Is(err, want) {
+				t.Fatal("unadmitted settlement", err, want)
+			}
+			after, err := s.readEvidenceState()
+			if err != nil || !reflect.DeepEqual(before, after) {
+				t.Fatal("refusal changed journal", err)
+			}
+		})
+	}
+}
+
+func TestReviewTokenSettlementLostResponseReplaysOriginalReceipt(t *testing.T) {
+	policy := testReviewSettlementPolicy()
+	s, _, p, j, _, _ := reviewUsageFixture(t, policy)
+	func() {
+		defer func() {
+			if recover() != "lost-response" {
+				t.Fatal("missing interruption")
+			}
+		}()
+		_, _ = s.settleReviewTokens(j.ID, policy.PrincipalID, p, func(stage string) {
+			if stage == "after-commit" {
+				panic("lost-response")
+			}
+		})
+	}()
+	before, err := s.readEvidenceState()
+	if err != nil || len(before.TokenSettlements) != 1 {
+		t.Fatal("commit absent", err)
+	}
+	reopened, err := NewStore(filepath.Dir(s.Root))
+	if err != nil {
+		t.Fatal(err)
+	}
+	receipt, err := reopened.SettleReviewTokens(j.ID, policy.PrincipalID, p)
+	if err != nil || !reflect.DeepEqual(receipt, before.TokenSettlements[0]) {
+		t.Fatal("lost response changed receipt", err)
+	}
+	after, err := reopened.readEvidenceState()
+	if err != nil || !reflect.DeepEqual(before, after) {
+		t.Fatal("replay charged twice", err)
+	}
+}
+
+func TestReviewTokenSettlementPrecommitInterruptionAndConflictingReplay(t *testing.T) {
+	policy := testReviewSettlementPolicy()
+	s, _, p, j, dir, _ := reviewUsageFixture(t, policy)
+	before, err := s.readEvidenceState()
+	if err != nil {
+		t.Fatal(err)
+	}
+	func() {
+		defer func() {
+			if recover() != "interrupted" {
+				t.Fatal("missing interruption")
+			}
+		}()
+		_, _ = s.settleReviewTokens(j.ID, policy.PrincipalID, p, func(stage string) {
+			if stage == "before-commit" {
+				panic("interrupted")
+			}
+		})
+	}()
+	after, err := s.readEvidenceState()
+	if err != nil || !reflect.DeepEqual(before, after) {
+		t.Fatal("precommit interruption changed journal", err)
+	}
+	receipt, err := s.SettleReviewTokens(j.ID, policy.PrincipalID, p)
+	if err != nil {
+		t.Fatal(err)
+	}
+	settled, err := s.readEvidenceState()
+	if err != nil {
+		t.Fatal(err)
+	}
+	path := filepath.Join(dir, "generation-01-result.json")
+	original, err := os.ReadFile(path)
+	if err != nil {
+		t.Fatal(err)
+	}
+	var record evidenceGenerationRecord
+	if json.Unmarshal(original, &record) != nil {
+		t.Fatal("fixture decode")
+	}
+	// Internally consistent new usage is not an implicit correction authority.
+	record.Result.OutputTokens++
+	*record.Result.TotalTokens++
+	raw, _ := json.Marshal(record.Result)
+	record.ResultSHA256 = reviewUsageSHA(raw)
+	raw, _ = json.Marshal(record)
+	if err := os.WriteFile(path, raw, 0600); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.SettleReviewTokens(j.ID, policy.PrincipalID, p); !errors.Is(err, ErrEvidenceConflict) {
+		t.Fatal("changed evidence charged again", err)
+	}
+	after, err = s.readEvidenceState()
+	if err != nil || !reflect.DeepEqual(settled, after) {
+		t.Fatal("conflict rewrote settlement", err)
+	}
+	if err := os.WriteFile(path, original, 0600); err != nil {
+		t.Fatal(err)
+	}
+	// A canonical aggregate with a changed posting must not replay its old receipt.
+	settled.Postings[receipt.FirstPosting-1].Operation.Amount++
+	if err := atomicJSON(filepath.Join(s.Root, "evidence-work-state.json"), settled); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.SettleReviewTokens(j.ID, policy.PrincipalID, p); !errors.Is(err, ErrEvidenceConflict) {
+		t.Fatal("receipt ignored posting drift", err)
+	}
+}
+
+func TestReviewTokenSettlementRecordsOverrunInsteadOfHidingUsage(t *testing.T) {
+	policy := testReviewSettlementPolicy()
+	// This seeded historical snapshot tests reconciliation, not admission of an
+	// undersized profile budget. Observed consumption cannot be erased by a limit.
+	s, g, p, j, _, _ := reviewUsageFixture(t, policy, func(g *EvidenceGrant) { g.ReviewBudget.ReserveTokens = 100; g.ReviewBudget.Tokens = 100 })
+	r, err := s.SettleReviewTokens(j.ID, policy.PrincipalID, p)
+	if err != nil || r.Tokens != 130 || r.ReleasedTokens != 0 {
+		t.Fatal("observed overrun hidden", r, err)
+	}
+	state, err := s.readEvidenceState()
+	if err != nil {
+		t.Fatal(err)
+	}
+	balances, err := ApplyStaffingResources(g.envelopes(), state.Postings, nil)
+	if err != nil {
+		t.Fatal(err)
+	}
+	for _, account := range balances.States {
+		if account.Envelope.Key.Unit == StaffingTokens && (account.Consumption != 130 || account.Reserved != 0 || !account.Breached || account.Available == nil || *account.Available != -30) {
+			t.Fatal("overrun projection", account)
+		}
+	}
+}
+
+func TestReviewTokenSettlementPolicyHasNoImplicitAuthority(t *testing.T) {
+	_, g, _ := reviewBudgetFixture(t)
+	for _, mode := range []string{"id", "principal", "actor", "worker", "basis", "expiry"} {
+		t.Run(mode, func(t *testing.T) {
+			p := testReviewSettlementPolicy()
+			switch mode {
+			case "id":
+				p.ID = ""
+			case "principal":
+				p.PrincipalID = ""
+			case "actor":
+				p.PrincipalID = g.ActorID
+			case "worker":
+				p.PrincipalID = g.WorkerID
+			case "basis":
+				p.Basis = ""
+			case "expiry":
+				p.ExpiresAt = g.IssuedAt
+			}
+			g.ReviewBudget.TokenSettlement = p
+			if err := g.validateReviewBudget(); !errors.Is(err, ErrEvidenceInvalid) {
+				t.Fatal("implicit settlement authority", err)
+			}
+		})
+	}
+}
diff --git a/internal/lifecycle/review_usage_test.go b/internal/lifecycle/review_usage_test.go
index c67cd019..20c0d0db 100644
--- a/internal/lifecycle/review_usage_test.go
+++ b/internal/lifecycle/review_usage_test.go
@@ -14,10 +14,15 @@ import (
 	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
 )
 
-func TestReviewUsageSurvivesActorRevocationWithoutSettling(t *testing.T) {
+func reviewUsageFixture(t *testing.T, policy *ReviewTokenSettlementPolicy, configure ...func(*EvidenceGrant)) (*Store, EvidenceGrant, EvidenceProfile, EvidenceJob, string, string) {
+	t.Helper()
 	s, g, journal, work := assignedReviewFixture(t, true)
+	g.ReviewBudget.TokenSettlement = policy
 	p := EvidenceProfile{ReviewModelID: "fixture-model", OutputTokens: 512}
 	g.Resources.ProfileSHA256 = p.Digest()
+	for _, change := range configure {
+		change(&g)
+	}
 	if err := s.ProvisionReviewAssignment(g); err != nil {
 		t.Fatal(err)
 	}
@@ -91,6 +96,11 @@ func TestReviewUsageSurvivesActorRevocationWithoutSettling(t *testing.T) {
 	if _, err := s.RecoverOwnedEvidence(j.ID, j.Ownership.AttemptID, g.RecoveryID, j.Revision); err != nil {
 		t.Fatal(err)
 	}
+	return s, g, p, j, dir, measurementDigest
+}
+
+func TestReviewUsageSurvivesActorRevocationWithoutSettling(t *testing.T) {
+	s, _, p, j, dir, measurementDigest := reviewUsageFixture(t, nil)
 	before, err := s.readEvidenceState()
 	if err != nil {
 		t.Fatal(err)

````

## output.log

````
Note: switching to '30db359af681cda8823bd0bd3a465aa61b69cccb'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "30db359af681cda8823bd0bd3a465aa61b69cccb"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run "TestEvidencePromptMeasurement|TestReviewGenerationRetains|TestReviewGenerationBindsExactPromptMeasurement|TestReviewUsage|TestReviewTokenSettlement" -count=1; go test -race ./internal/lifecycle -run "TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run "TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./internal/service -run TestReviewSource -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:15s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.063s
[verification:L10:15s] go: downloading modernc.org/sqlite v1.57.0
[verification:L11:15s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L12:15s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L13:16s] go: downloading github.com/google/uuid v1.6.0
[verification:L14:33s] go: downloading modernc.org/libc v1.74.4
[verification:L15:38s] go: downloading modernc.org/mathutil v1.7.1
[verification:L16:38s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L17:38s] go: downloading modernc.org/memory v1.11.0
[verification:L18:38s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L19:53s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.790s
[verification:L20:55s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.927s
[verification:L21:57s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.008s
[verification:L22:66s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	8.254s
[verification:L23:71s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	4.590s
[verification:L24:73s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	1.181s
[verification:L25:74s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.252s
[verification:L26:82s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	1.385s
[verification:L27:145s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	62.933s
[verification:L28:189s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	43.574s
[verification:L29:189s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L30:190s] go: downloading golang.org/x/text v0.14.0
[verification:L31:197s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.333s
[verification:L32:217s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	18.835s
[verification:L33:260s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	42.810s
[verification:L34:261s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.225s
[verification:L35:263s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.356s
[verification:L36:313s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	49.710s
[verification:L37:315s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.018s
[verification:L38:315s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.358s
[verification:L39:392s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	76.529s
[verification:L40:392s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.120s
[verification:L41:392s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.374s
[verification:L42:392s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.027s
[verification:L43:392s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.220s
[verification:L44:392s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.434s
[verification:L45:392s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.034s
[verification:L46:393s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	49.692s
[verification:L47:466s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	73.120s
[verification:L48:466s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.094s
[verification:L49:490s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	94.781s
[verification:L50:500s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L51:515s] project registry valid
[verification:L52:515s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L53:515s]   zeo-app: PLANNED (verify-app)
[verification:L54:515s] [34mRunning Go Unit 1 gate...(B[m
[verification:L55:561s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.169s
[verification:L56:561s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.010s
[verification:L57:561s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.028s
[verification:L58:561s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.015s
[verification:L59:561s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L60:561s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L61:561s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L62:561s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.053s
[verification:L63:561s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L64:561s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.018s
[verification:L65:561s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L66:561s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.018s
[verification:L67:561s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L68:561s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.334s
[verification:L69:561s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.339s
[verification:L70:561s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.154s
[verification:L71:561s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.592s
[verification:L72:561s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.041s
[verification:L73:561s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.123s
[verification:L74:561s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.045s
[verification:L75:563s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.377s
[verification:L76:567s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.866s
[verification:L77:567s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.008s
[verification:L78:567s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.011s
[verification:L79:567s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.596s
[verification:L80:567s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L81:606s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	38.544s
[verification:L82:606s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	2.999s
[verification:L83:606s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.037s
[verification:L84:606s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.016s
[verification:L85:606s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.025s
[verification:L86:606s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.127s
[verification:L87:606s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.761s
[verification:L88:606s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.210s
[verification:L89:606s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	10.857s
[verification:L90:606s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.461s
[verification:L91:607s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.034s
[verification:L92:607s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.022s
[verification:L93:608s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.012s
[verification:L94:611s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.959s
[verification:L95:611s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.021s
[verification:L96:611s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.128s
[verification:L97:612s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.015s
[verification:L98:673s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	62.053s
[verification:L99:673s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.615s
[verification:L100:673s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.031s
[verification:L101:673s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.273s
[verification:L102:673s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.006s
[verification:L103:673s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	46.080s
[verification:L104:797s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	124.016s
[verification:L105:797s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.919s
[verification:L106:797s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.662s
[verification:L107:797s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.233s
[verification:L108:797s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.944s
[verification:L109:797s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.086s
[verification:L110:797s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	48.704s
[verification:L111:797s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.012s
[verification:L112:797s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.402s
[verification:L113:797s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.020s
[verification:L114:797s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.030s
[verification:L115:797s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.100s
[verification:L116:797s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.066s
[verification:L117:797s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.005s
[verification:L118:797s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.016s
[verification:L119:797s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L120:797s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.006s
[verification:L121:797s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.547s
[verification:L122:797s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.007s
[verification:L123:797s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.644s
[verification:L124:797s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.065s
[verification:L125:797s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.180s
[verification:L126:797s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.036s
[verification:L127:797s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.406s
[verification:L128:797s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.355s
[verification:L129:797s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.275s
[verification:L130:856s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	71.176s
[verification:L131:856s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.117s
[verification:L132:856s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.746s
[verification:L133:856s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.022s
[verification:L134:856s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.803s
[verification:L135:856s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.077s
[verification:L136:856s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.094s
[verification:L137:856s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	17.994s
[verification:L138:856s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.455s
[verification:L139:857s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.215s
[verification:L140:929s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	72.423s
[verification:L141:929s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.172s
[verification:L142:929s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.885s
[verification:L143:929s] [32m=== make verify-go GREEN ===(B[m
[verification:L144:929s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L145:929s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L146:929s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L147:929s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L148:929s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L149:929s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L150:929s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L151:929s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L152:929s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L153:929s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L154:929s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L155:929s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L156:929s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L157:929s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L158:929s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L159:929s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L160:929s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L161:929s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L162:929s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L163:929s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L164:929s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L165:929s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:371: process-handle signal; verify test owns the child
[verification:L166:929s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:377: process-handle signal; verify test owns the child
[verification:L167:929s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_usage_test.go:52: process-handle signal; verify test owns the child
[verification:L168:929s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L169:929s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L170:929s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L171:929s] ADVISORY /woodpecker/src/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
[verification:L172:929s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L173:929s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L174:929s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L175:929s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L176:929s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L177:929s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L178:929s] ADVISORY /woodpecker/src/internal/lifecycle/review_usage_test.go:92: process-handle signal; verify test owns the child
[verification:L179:929s] ADVISORY /woodpecker/src/internal/organization/ruling_finalization_process_test.go:132: self-scoped signal; verify child-test guard
[verification:L180:929s] ADVISORY /woodpecker/src/internal/organization/ruling_observation_process_test.go:185: self-scoped signal; verify child-test guard
[verification:L181:929s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L182:929s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L183:929s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L184:929s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
[verification:L185:929s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L186:929s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L187:929s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L188:929s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L189:929s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L190:929s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L191:929s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L192:929s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L193:929s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L194:929s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L195:929s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L196:929s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L197:929s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L198:929s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L199:929s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L200:929s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L201:929s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L202:929s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L203:929s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L204:929s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L205:929s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L206:929s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L207:929s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L208:929s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L209:929s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L210:929s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L211:929s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L212:929s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L213:929s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L214:929s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L215:929s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L216:929s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L217:930s] 
[verification:L218:930s] [32m=== make verify GREEN (registry + active projects) ===(B[m


````
