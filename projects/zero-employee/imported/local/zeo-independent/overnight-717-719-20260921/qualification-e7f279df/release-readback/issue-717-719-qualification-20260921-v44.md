# #717/#719 qualification and publication: e7f279df

Exact head e7f279dfd478b45f8c29fe7c895b01063931bd3f, base9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b, PR https://github.com/rodriveracom/zero-employee/pull/138.

Full isolated zeoci gate PASSED, 2026-09-22T04:23:30.453893Z–04:39:50.549691Z. Request82d9a70f7ea788ac31180ae4d19edea113d8e981d26ac6de2105deb22afd723f; plan ci-review-e7f279df-v1 / digest5f72939260564d5a4a33d9e6e23d1bbf7981c7d15d65cc2c1c4ca4920c331fee. Source SHA256ced4bbbbb1556542143eb5bc3334769890d30f09fc9d199eb4767a85458cc8a4. Receipt signature read through qualified CLI; retained source and output log independently hashed. Log27034bytes / SHA256c2e6972eb314b3da2931a6937c158103ccb86e30783c4b4fb2abc3912a4dd68f.

The gate included focused scheduling/observation/queue/claim-expiry tests, post-intent lease expiry, ruling finalization, occupancy, source admission, five automatic ruling-completion repetitions, ledger/provider/socket suites,13 race packages,6 Darwin cross-compilations and full make verify. Candidate ran as nobody inside the admitted pinned zeoci image, without host Docker socket or SSH agent. Cross-compilation is not native macOS execution qualification.

Guest archive retained externally as retained-82d9a70f/guest.tar.gz, SHA256b345fe829b10c34524f12e30b0c2185703794524e031f505e8bcb4d2bc44dbc5. Archived source hash matched the receipt, outcome0, archived worker log26454bytes exactly matched the suffix of signed output. Post-run NTPyes and noCAP_SYS_TIME; no runningcontainers. Qualified retirement at04:41:19.944209Z preserved host evidence.

Receipt-bound publication PUBLISHED digest sha256:088d66977a4d1d71ec7040e9c693cfbd8b429d1345811f3964ebce663224aff9. Independent remote-ref readback matched exact head. Woodpecker81 / pipeline983 / workflow200 / agent4 / fullgate988 is RUNNING; clone987PASSED. GitHub ci/woodpecker/pr/runtime-go-v1 is pending. https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/81/1. No App check runs on this head. Standing controller remains BLOCKED ci.github_source_observation_changed, untouched.

Capacity was restored by a reversible cleanup of unused uv package cache: copied with rsync-aH to the existing external volume under a0700parent, checksum dry-run produced no differences, then installed uv's offline cache cleaner ran without --force. No uv/uvx processes or open cache files were found beforehand. It removed53996cachefiles/1.4GiB; the verified backup remains available. Hostfree rose1924220→3557496KiB, above3145728floor. No environment, source, VM, credential or CI evidence was removed. No Python or candidate host execution occurred. Preflight then passed guest root/docker space, clock/capability restrictions and exact tool/image pins.

Both issues remain incomplete. See implementation-notes.md for exact code claims and remaining production observer, queue orchestration/coalescing, project budgets, retries, worker custody/capacity, panels/costs/author-fix loops, native/recovery/operator acceptance and broader ledger work. No merge, production activation, controller retry, credential/ruleset change, revocation or reserved operator act occurred.


## implementation-notes.md

```text
# Implementation awaiting qualification: e7f279df

The new review scheduling primitives retain an ordered pre-fetch reservation, accept only the latest completed provider observation, and bind initial queue admission to exact packet-admitted source bytes. A later reserved read fences earlier responses even if that later read fails or never completes. Scheduling identity preserves independent repository/PR/policy/role/model/prompt lanes while grouping head/base changes; storage adds organization/project scope.

Sources: internal/reviewartifact/scheduling.go:14; internal/organization/review_observation.go:167; internal/organization/review_observation_result.go:32; internal/organization/review_queue.go:54.

Queue-to-attempt admission revalidates the current observation and immutable private queue/source records under the same canonical binding/ownership locks as the exclusive attempt write. New observations get distinct queue admissions but retain the exact attempt ID for execution deduplication. Any orphan execution/call evidence prevents reconstruction. The direct legacy claim API cannot create fresh work in an observed lane; existing attempts remain reconcilable. Source and claim writes also recheck binding expiry immediately before their effects. Sources: internal/organization/review_queue_claim.go:20; internal/organization/review_attempt.go:141.

The existing production model-call admission invokes a freshness check under its current authority locks before the exclusive shared call intent. An observed lane requires its latest completed OPEN observation to match the exact retained attempt. Pending/newer incomplete, changed, closed, draft, corrupt or unsafe observation storage refuses without rewriting attempt/execution history. Lease and cancellation checks repeat after durable intent synchronization; an expired admission retains its consumed intent. Sources: internal/organization/review_observed_call.go:14; internal/lifecycle/review_generation_admission.go:83.

Empty reservation history, or missing reservations with surviving completed-observation/queue evidence, refuses instead of recreating sequence one or reopening legacy admission. Bounded storage scans are refusal limits, not archival or a complete retention policy. Total erasure of all related local evidence is not claimed detectable.

Scope still open: trusted production forge observer and retained provider readbacks; dynamic packet/source admission; service queue orchestration, queued-only coalescing, project budgets, retry generations, panels, worker production capacity/custody, native and full recovery acceptance, costs, author-fix loops, and the remaining #717/#719 requirements. Provider evidence digests are references from a trusted caller, not independent forge verification. Current observation/queue primitives have no production observer/service caller yet; the model-call guard is integrated with the existing execution path. No activation, merge, key/ruleset change or reserved operator act occurred.

Qualification state: PASSED from 2026-09-22T04:23:30.453893Z to 04:39:50.549691Z. See receipt.json for exact source/plan identity. All new source tests ran inside admitted zeoci, not on the host. Receipt-bound publication returned PUBLISHED with digest sha256:088d66977a4d1d71ec7040e9c693cfbd8b429d1345811f3964ebce663224aff9; independent remote-ref readback matched e7f279df. The distinct Woodpecker pipeline 81 is RUNNING at this packet's readback; no terminal provider success is claimed. No App check runs exist on this head. The standing controller is still BLOCKED with ci.github_source_observation_changed and was not retried.

```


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
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run \"TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission\" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./internal/service -run TestReviewSource -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run \"TestPreparedTransaction|TestRuling|TestTransactionIdentity\" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run \"TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket\" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-e7f279df-v1",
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
{"schema":"zeo.ci-request/v1","id":"82d9a70f7ea788ac31180ae4d19edea113d8e981d26ac6de2105deb22afd723f","plan_id":"ci-review-e7f279df-v1","plan_digest":"5f72939260564d5a4a33d9e6e23d1bbf7981c7d15d65cc2c1c4ca4920c331fee","repository":"rodriveracom/zero-employee","head_sha":"e7f279dfd478b45f8c29fe7c895b01063931bd3f","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"ced4bbbbb1556542143eb5bc3334769890d30f09fc9d199eb4767a85458cc8a4","generation":"reviewobservationsqueue1","created_at":"2026-09-22T04:23:20.744321Z"}
```


## receipt.json

```text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"82d9a70f7ea788ac31180ae4d19edea113d8e981d26ac6de2105deb22afd723f","plan_id":"ci-review-e7f279df-v1","plan_digest":"5f72939260564d5a4a33d9e6e23d1bbf7981c7d15d65cc2c1c4ca4920c331fee","repository":"rodriveracom/zero-employee","head_sha":"e7f279dfd478b45f8c29fe7c895b01063931bd3f","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"ced4bbbbb1556542143eb5bc3334769890d30f09fc9d199eb4767a85458cc8a4","generation":"reviewobservationsqueue1","created_at":"2026-09-22T04:23:20.744321Z"},"plan_digest":"5f72939260564d5a4a33d9e6e23d1bbf7981c7d15d65cc2c1c4ca4920c331fee","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-22T04:23:30.453893Z","completed_at":"2026-09-22T04:39:50.549691Z","log_digest":"c2e6972eb314b3da2931a6937c158103ccb86e30783c4b4fb2abc3912a4dd68f","log_bytes":27034,"signature":"Rn3j+LXs0dtv/Q+MePAtpC+4ju4emAvUAhYp+vMXKemufy7bIyD3PSHPOcIHGT68yThX9knzwPd5To8z88ylAw=="}

```


## archive.sha256

```text
b345fe829b10c34524f12e30b0c2185703794524e031f505e8bcb4d2bc44dbc5  /Volumes/AIPEMedia1/zeo-independent/overnight-717-719-20260921/retained-82d9a70f/guest.tar.gz

```


## retirement.json

```text
{"request_id":"82d9a70f7ea788ac31180ae4d19edea113d8e981d26ac6de2105deb22afd723f","receipt_digest":"088d66977a4d1d71ec7040e9c693cfbd8b429d1345811f3964ebce663224aff9","retired_at":"2026-09-22T04:41:19.944209Z","retirement_helper":{"binary":"/home/rodbot.guest/.local/lib/zeo-ci-guest/7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455/zeo-ci-guest","sha256":"7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455"}}

```


## publication.json

```text
{"receipt_digest":"sha256:088d66977a4d1d71ec7040e9c693cfbd8b429d1345811f3964ebce663224aff9","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"82d9a70f7ea788ac31180ae4d19edea113d8e981d26ac6de2105deb22afd723f","sha":"e7f279dfd478b45f8c29fe7c895b01063931bd3f","state":"PUBLISHED"}

```


## remote-ref.json

```text
{"ref":"refs/heads/principal/ci-review-reliability-20260921","node_id":"REF_kwDOTyiKvdoAM3JlZnMvaGVhZHMvcHJpbmNpcGFsL2NpLXJldmlldy1yZWxpYWJpbGl0eS0yMDI2MDkyMQ","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/ci-review-reliability-20260921","object":{"sha":"e7f279dfd478b45f8c29fe7c895b01063931bd3f","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/e7f279dfd478b45f8c29fe7c895b01063931bd3f"}}
```


## preflight.txt

```text
Tue Sep 22 04:22:58 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17889632   1315232      94% /
/dev/vdb1         40971488 15177240  23680816      40% /var/lib/docker

```


## post-clock.txt

```text
Tue Sep 22 04:41:07 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff

```


## host-capacity.txt

```text
Filesystem   1024-blocks      Used Available Capacity iused    ifree %iused  Mounted on
/dev/disk3s5   482797652 456256040   2922200   100% 4000554 29222000   12%   /System/Volumes/Data

```


## github-status.json

```text
{"state":"pending","statuses":[{"url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/e7f279dfd478b45f8c29fe7c895b01063931bd3f","avatar_url":"https://avatars.githubusercontent.com/oa/3856991?v=4","id":54638513785,"node_id":"SC_kwDOTyiKvc8AAAAMuLWOeQ","state":"pending","description":"Pipeline is running","target_url":"https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/81/1","context":"ci/woodpecker/pr/runtime-go-v1","created_at":"2026-09-22T04:41:52Z","updated_at":"2026-09-22T04:41:52Z"}],"sha":"e7f279dfd478b45f8c29fe7c895b01063931bd3f","total_count":1,"repository":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments"},"commit_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/e7f279dfd478b45f8c29fe7c895b01063931bd3f","url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/e7f279dfd478b45f8c29fe7c895b01063931bd3f/status"}
```


## github-check-runs.json

```text
{"total_count":0,"check_runs":[]}
```


## woodpecker-81-running.json

```text
{"id":983,"number":81,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"running","errors":null,"created":1790052109,"updated":1790052111,"started":1790052111,"finished":0,"deploy_to":"","deploy_task":"","commit":"e7f279dfd478b45f8c29fe7c895b01063931bd3f","branch":"main","rerun_count":0,"ref":"refs/pull/138/merge","refspec":"principal/ci-review-reliability-20260921:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/138","reviewed_by":"","reviewed":0,"workflows":[{"id":200,"pipeline_id":983,"pid":1,"name":"runtime-go-v1","state":"running","started":1790052111,"agent_id":4,"children":[{"id":987,"uuid":"01M33PQ3PRTBSEKYMYDEN77CYQ","pipeline_id":983,"pid":2,"ppid":1,"name":"git","state":"success","exit_code":0,"started":1790052112,"finished":1790052120,"type":"clone"},{"id":988,"uuid":"01M33PQ3PRTBSEKYMYDFHNYZBY","pipeline_id":983,"pid":3,"ppid":1,"name":"runtime-full-go-gate","state":"running","exit_code":0,"started":1790052120,"type":"commands"}]}],"changed_files":[".release/ci-review-reliability-717-719.md","Makefile","app/Operator/OperatorRuntimeObservation.swift","app/Operator/OperatorRuntimeStatusView.swift","app/Operator/OperatorWorkspaceViews.swift","app/OperatorTests/OperatorClientTests.swift","cmd/zeo/ci_local.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","cmd/zeo/delivery_policy.go","cmd/zeo/main.go","cmd/zeo/work_ledger_flags_test.go","contracts/organization_attempt.schema.json","contracts/organization_review_test.go","contracts/organization_work_packet.schema.json","contracts/ruling_admission_test.go","contracts/work_ledger_test.go","docs/ci-review-reliability-20260921.md","docs/operator-review-reconciliation-719.md","docs/work-ledger-runtime.md","docs/worker-custody-recovery-717.md","internal/authorityjson/decode.go","internal/authorityjson/decode_test.go","internal/contextledger/integrity_test.go","internal/contextledger/ledger.go","internal/contextledger/storage.go","internal/corpus/lint.go","internal/corpus/relations.go","internal/corpus/relations_revision_test.go","internal/delivery/authority_store.go","internal/delivery/authority_store_test.go","internal/delivery/github_client.go","internal/delivery/lifecycle_diagnostic.go","internal/delivery/local_ci.go","internal/delivery/local_ci_test.go","internal/delivery/provider_diagnostic_test.go","internal/delivery/review_budget_directory_test.go","internal/delivery/review_github.go","internal/delivery/review_github_comment.go","internal/delivery/review_github_comment_test.go","internal/delivery/review_github_credentials.go","internal/delivery/review_github_credentials_test.go","internal/delivery/review_github_lazy_test.go","internal/delivery/review_github_pagination.go","internal/delivery/review_github_pagination_test.go","internal/delivery/review_github_source.go","internal/delivery/review_github_source_test.go","internal/delivery/review_github_test.go","internal/delivery/review_github_transport.go","internal/delivery/review_github_transport_test.go","internal/delivery/review_publication.go","internal/delivery/review_publication_adapter_integration_test.go","internal/delivery/review_publication_budget.go","internal/delivery/review_publication_budget_inspect.go","internal/delivery/review_publication_budget_test.go","internal/delivery/review_publication_execution.go","internal/delivery/review_publication_execution_test.go","internal/delivery/review_publication_inspect.go","internal/delivery/review_publication_inspect_test.go","internal/delivery/review_publication_policy.go","internal/delivery/review_publication_policy_test.go","internal/delivery/review_publication_reconcile_test.go","internal/delivery/review_publication_render.go","internal/delivery/review_publication_render_test.go","internal/delivery/review_publication_test.go","internal/delivery/review_publisher_selection_test.go","internal/delivery/server_discovery_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_projection.go","internal/delivery/server_projection_pinned.go","internal/delivery/server_projection_test.go","internal/delivery/server_source.go","internal/delivery/server_source_report_test.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/inferenceadapter/review.go","internal/inferenceadapter/review_test.go","internal/lifecycle/claude.go","internal/lifecycle/claude_test.go","internal/lifecycle/codex.go","internal/lifecycle/codex_test.go","internal/lifecycle/controller.go","internal/lifecycle/endpoint_state_fence_test.go","internal/lifecycle/evidence_assignment.go","internal/lifecycle/evidence_assignment_test.go","internal/lifecycle/evidence_capability_test.go","internal/lifecycle/evidence_delivery.go","internal/lifecycle/evidence_generation.go","internal/lifecycle/evidence_generation_admission_test.go","internal/lifecycle/evidence_map.go","internal/lifecycle/evidence_outcome.go","internal/lifecycle/evidence_outcome_test.go","internal/lifecycle/evidence_ownership.go","internal/lifecycle/evidence_request.go","internal/lifecycle/evidence_request_test.go","internal/lifecycle/evidence_resources.go","internal/lifecycle/evidence_schedule.go","internal/lifecycle/evidence_transaction.go","internal/lifecycle/evidence_work.go","internal/lifecycle/evidence_worker.go","internal/lifecycle/exceptional_recovery.go","internal/lifecycle/exceptional_recovery_test.go","internal/lifecycle/peer_admission.go","internal/lifecycle/peer_admission_test.go","internal/lifecycle/provider_operations.go","internal/lifecycle/provider_operations_test.go","internal/lifecycle/provider_peer.go","internal/lifecycle/provider_peer_test.go","internal/lifecycle/provider_transition.go","internal/lifecycle/provider_transition_poll_test.go","internal/lifecycle/review_admission.go","internal/lifecycle/review_admission_test.go","internal/lifecycle/review_assignment.go","internal/lifecycle/review_assignment_test.go","internal/lifecycle/review_delivery.go","internal/lifecycle/review_delivery_test.go","internal/lifecycle/review_execution_binding.go","internal/lifecycle/review_execution_binding_test.go","internal/lifecycle/review_generation.go","internal/lifecycle/review_generation_admission.go","internal/lifecycle/review_generation_admission_test.go","internal/lifecycle/review_generation_test.go","internal/lifecycle/review_input.go","internal/lifecycle/review_input_test.go","internal/lifecycle/review_launch_test.go","internal/lifecycle/review_profile.go","internal/lifecycle/review_profile_test.go","internal/lifecycle/review_publication_material.go","internal/lifecycle/review_publication_source.go","internal/lifecycle/review_recovery_test.go","internal/lifecycle/review_result.go","internal/lifecycle/review_result_test.go","internal/lifecycle/review_selection.go","internal/lifecycle/review_selection_integration_test.go","internal/lifecycle/review_selection_test.go","internal/lifecycle/review_source_admission.go","internal/lifecycle/review_transaction_fence.go","internal/lifecycle/review_transaction_fence_test.go","internal/lifecycle/ruling_completion.go","internal/lifecycle/ruling_completion_test.go","internal/lifecycle/ruling_delivery.go","internal/lifecycle/ruling_delivery_test.go","internal/lifecycle/store.go","internal/localci/authority_decode_test.go","internal/localci/external_storage.go","internal/localci/model.go","internal/localci/runner.go","internal/localci/server_policy.go","internal/localci/server_range_test.go","internal/localci/storage_observation.go","internal/localci/storage_observation_test.go","internal/localci/store.go","internal/localci/worker_admission.go","internal/localci/worker_admission_custody.go","internal/localci/worker_admission_custody_test.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_control_root_test.go","internal/localci/worker_custodian.go","internal/localci/worker_custodian_test.go","internal/localci/worker_custody_identity.go","internal/localci/worker_custody_identity_test.go","internal/localci/worker_custody_lifetime_test.go","internal/localci/worker_custody_observation.go","internal/localci/worker_custody_observation_test.go","internal/localci/worker_custody_reservation_test.go","internal/localci/worker_drain_active.go","internal/localci/worker_drain_active_test.go","internal/localci/worker_drain_episode.go","internal/localci/worker_drain_episode_test.go","internal/localci/worker_drain_observation.go","internal/localci/worker_drain_observation_test.go","internal/localci/worker_hold_connections_test.go","internal/localci/worker_install_test.go","internal/localci/worker_inventory.go","internal/localci/worker_inventory_test.go","internal/localci/worker_launchd.go","internal/localci/worker_launchd_test.go","internal/localci/worker_live_preconditions_test.go","internal/localci/worker_migration_host_test.go","internal/localci/worker_owner_ambiguity_test.go","internal/localci/worker_owner_release.go","internal/localci/worker_owner_release_inspect.go","internal/localci/worker_owner_release_inspect_test.go","internal/localci/worker_owner_release_test.go","internal/localci/worker_owner_rename_darwin.go","internal/localci/worker_owner_rename_linux.go","internal/localci/worker_owner_rename_other.go","internal/localci/worker_owner_retirement_test.go","internal/localci/worker_park_drained.go","internal/localci/worker_park_drained_test.go","internal/localci/worker_reconcile_next.go","internal/localci/worker_reconcile_next_host_test.go","internal/localci/worker_reconcile_next_test.go","internal/localci/worker_reconciliation_completion.go","internal/localci/worker_reconciliation_completion_test.go","internal/localci/worker_scheduling_hold.go","internal/localci/worker_scheduling_hold_test.go","internal/localci/worker_ssh_diagnostic.go","internal/localci/worker_ssh_diagnostic_test.go","internal/localci/worker_supervisor_client.go","internal/localci/worker_supervisor_client_test.go","internal/localci/worker_supervisor_control.go","internal/localci/worker_supervisor_control_test.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_host_test.go","internal/localci/worker_transport_child.go","internal/localci/worker_transport_child_test.go","internal/localci/worker_transport_gate.go","internal/localci/worker_transport_gate_integration_test.go","internal/localci/worker_transport_gate_test.go","internal/localci/worker_transport_recovery.go","internal/localci/worker_transport_recovery_test.go","internal/localci/worker_transport_session.go","internal/localci/worker_transport_session_test.go","internal/operator/review_reconcile_test.go","internal/operator/store.go","internal/organization/analysis_work.go","internal/organization/inspect_review.go","internal/organization/inspect_review_test.go","internal/organization/occupancy_fence_test.go","internal/organization/ownership.go","internal/organization/review_attempt.go","internal/organization/review_attempt_test.go","internal/organization/review_call_intent.go","internal/organization/review_call_intent_test.go","internal/organization/review_disposition.go","internal/organization/review_disposition_test.go","internal/organization/review_execution.go","internal/organization/review_execution_test.go","internal/organization/review_findings.go","internal/organization/review_findings_test.go","internal/organization/review_observation.go","internal/organization/review_observation_result.go","internal/organization/review_observation_result_test.go","internal/organization/review_observation_test.go","internal/organization/review_observed_call.go","internal/organization/review_observed_call_test.go","internal/organization/review_occupancy.go","internal/organization/review_occupancy_test.go","internal/organization/review_queue.go","internal/organization/review_queue_claim.go","internal/organization/review_queue_claim_test.go","internal/organization/review_queue_test.go","internal/organization/review_request.go","internal/organization/review_request_test.go","internal/organization/review_runtime_admission_test.go","internal/organization/review_writer_custody_test.go","internal/organization/ruling_delivery.go","internal/organization/ruling_delivery_inventory.go","internal/organization/ruling_delivery_inventory_test.go","internal/organization/ruling_delivery_test.go","internal/organization/ruling_finalization.go","internal/organization/ruling_finalization_process_test.go","internal/organization/ruling_finalization_test.go","internal/organization/ruling_inventory.go","internal/organization/ruling_inventory_test.go","internal/organization/ruling_observation.go","internal/organization/ruling_observation_process_test.go","internal/organization/ruling_observation_test.go","internal/organization/ruling_request_authorization.go","internal/organization/ruling_request_authorization_test.go","internal/organization/work.go","internal/organization/work_ledger.go","internal/organization/work_ledger_git_test.go","internal/organization/work_ledger_read.go","internal/organization/work_ledger_read_test.go","internal/organization/work_ledger_ruling.go","internal/organization/work_ledger_ruling_test.go","internal/organization/work_ledger_test.go","internal/processidentity/identity_test.go","internal/processidentity/tree.go","internal/processidentity/tree_test.go","internal/reviewartifact/admission.go","internal/reviewartifact/findings.go","internal/reviewartifact/findings_test.go","internal/reviewartifact/git_source.go","internal/reviewartifact/git_source_test.go","internal/reviewartifact/request.go","internal/reviewartifact/request_test.go","internal/reviewartifact/scheduling.go","internal/reviewartifact/scheduling_test.go","internal/reviewartifact/source.go","internal/reviewartifact/source_test.go","internal/reviewartifact/synthesis.go","internal/reviewartifact/synthesis_test.go","internal/service/api.go","internal/service/architect_test.go","internal/service/architect_visibility.go","internal/service/ci_observation.go","internal/service/ci_observation_test.go","internal/service/coordinator.go","internal/service/operator.go","internal/service/operator_review_reconcile.go","internal/service/operator_review_reconcile_test.go","internal/service/operator_review_socket_test.go","internal/service/operator_runtime_observation.go","internal/service/operator_runtime_observation_test.go","internal/service/review_disposition_visibility_test.go","internal/service/review_publication.go","internal/service/review_publication_integration_test.go","internal/service/review_publication_sweep.go","internal/service/review_publication_sweep_test.go","internal/service/review_publication_test.go","internal/service/review_publication_visibility.go","internal/service/review_source.go","internal/service/review_source_test.go","internal/service/ruling_completion.go","internal/service/ruling_delivery.go","internal/service/ruling_delivery_test.go","internal/service/ruling_observation.go","internal/service/ruling_sources.go","internal/service/ruling_sources_test.go","internal/service/standing_recovery.go","internal/service/supervisor_isolation.go","internal/service/work_ledger.go","internal/service/work_ledger_config.go","internal/service/work_ledger_config_test.go","internal/service/work_ledger_read.go","internal/service/work_ledger_rule.go","internal/service/work_ledger_socket_test.go","internal/workledger/admission.go","internal/workledger/admission_test.go","internal/workledger/command.go","internal/workledger/command_guard_test.go","internal/workledger/command_test.go","internal/workledger/git_store.go","internal/workledger/git_store_files.go","internal/workledger/git_store_files_other.go","internal/workledger/git_store_test.go","internal/workledger/git_transaction_test.go","internal/workledger/message_process_test.go","internal/workledger/message_record.go","internal/workledger/message_record_test.go","internal/workledger/message_replay_test.go","internal/workledger/mixed_append.go","internal/workledger/mixed_append_test.go","internal/workledger/mixed_history_test.go","internal/workledger/query.go","internal/workledger/query_test.go","internal/workledger/read_audit.go","internal/workledger/read_audit_test.go","internal/workledger/record.go","internal/workledger/record_reader.go","internal/workledger/record_reader_test.go","internal/workledger/record_test.go","internal/workledger/reference_closure.go","internal/workledger/reference_closure_test.go","internal/workledger/ruling_admission.go","internal/workledger/ruling_answer_origin.go","internal/workledger/ruling_answer_origin_test.go","internal/workledger/ruling_append.go","internal/workledger/ruling_append_test.go","internal/workledger/ruling_closure.go","internal/workledger/ruling_closure_test.go","internal/workledger/ruling_history.go","internal/workledger/ruling_history_test.go","internal/workledger/ruling_intent.go","internal/workledger/ruling_intent_test.go","internal/workledger/ruling_number.go","internal/workledger/ruling_number_test.go","internal/workledger/ruling_origin.go","internal/workledger/ruling_origin_test.go","internal/workledger/ruling_pending.go","internal/workledger/ruling_pending_test.go","internal/workledger/ruling_process_test.go","internal/workledger/ruling_record.go","internal/workledger/ruling_record_test.go","internal/workledger/ruling_request.go","internal/workledger/ruling_request_identity.go","internal/workledger/ruling_request_test.go","internal/workledger/say_command.go","internal/workledger/say_command_test.go","internal/workledger/transaction_identity.go","internal/workledger/transaction_identity_test.go","internal/workledger/wire_query.go","internal/workledger/wire_query_test.go"],"pr_draft":true,"version":"3.18.1","title":"Prepare durable worker custody, reviews, and work history (#717/#719)","message":"Prepare durable worker custody, reviews, and work history (#717/#719)","timestamp":0,"sender":"matorclawson","author_email":""}
```


## source-delta.patch

```text
diff --git a/internal/lifecycle/review_generation_admission.go b/internal/lifecycle/review_generation_admission.go
index 92ff515e..1bab68d4 100644
--- a/internal/lifecycle/review_generation_admission.go
+++ b/internal/lifecycle/review_generation_admission.go
@@ -79,6 +79,16 @@ func (w *EvidenceWorker) admitReviewGeneration(ctx context.Context, job Evidence
 		if err := (organization.Store{Root: g.Assignment.BindingRoot}).RecordReviewCallIntent(binding); err != nil {
 			return zero, err
 		}
+		// Observation validation and durable intent sync can consume the
+		// remaining lease. Refuse the local/model effect if it expired; the
+		// retained intent stays spent-or-unknown and is never recycled.
+		now = s.now()
+		if now.Before(current.Execution.AdmittedAt) || !now.Before(current.Execution.Deadline) || now.Before(g.IssuedAt) || !now.Before(g.ExpiresAt) || !now.Before(endpoint.OwnershipExpiresAt) {
+			return zero, ErrEvidenceAuthority
+		}
+		if err := ctx.Err(); err != nil {
+			return zero, err
+		}
 		return zero, commit()
 	})
 	return err
diff --git a/internal/lifecycle/review_generation_admission_test.go b/internal/lifecycle/review_generation_admission_test.go
index 48a355c1..1e03bfa0 100644
--- a/internal/lifecycle/review_generation_admission_test.go
+++ b/internal/lifecycle/review_generation_admission_test.go
@@ -14,7 +14,7 @@ import (
 )
 
 func TestReviewGenerationAdmissionFencesIntentAndRefusesStaleAuthority(t *testing.T) {
-	for _, mode := range []string{"commit", "exec-transition", "revoked", "closed", "expired", "changed-process", "changed-parent", "wrong-engine"} {
+	for _, mode := range []string{"commit", "exec-transition", "revoked", "closed", "expired", "expired-after-intent", "changed-process", "changed-parent", "wrong-engine"} {
 		t.Run(mode, func(t *testing.T) {
 			s, g, journal, _ := assignedReviewFixture(t, true)
 			child := ownedChild(t)
@@ -75,6 +75,16 @@ func TestReviewGenerationAdmissionFencesIntentAndRefusesStaleAuthority(t *testin
 				t.Fatal(receipt, err)
 			}
 			called := false
+			if mode == "expired-after-intent" {
+				// Advance only the fixture clock once the durable shared
+				// intent exists. No sleeps or host-clock changes are needed.
+				s.now = func() time.Time {
+					if _, err := os.Lstat(filepath.Join(journal.Root, "work", "review-call-intents", execution.AttemptID+".json")); err == nil {
+						return j.Execution.Deadline.Add(time.Second)
+					}
+					return now
+				}
+			}
 			w := EvidenceWorker{Store: s, Profile: profile}
 			err = w.admitReviewGeneration(context.Background(), j, func() error {
 				called = true
@@ -110,6 +120,15 @@ func TestReviewGenerationAdmissionFencesIntentAndRefusesStaleAuthority(t *testin
 			} else if err == nil || called {
 				t.Fatal("stale authority reached intent", called, err)
 			}
+			if mode == "expired-after-intent" {
+				intent, err := journal.ReadReviewCallIntent(execution.AttemptID)
+				if err != nil || intent.Execution != execution {
+					t.Fatal("expired admission lost its consumed intent", intent, err)
+				}
+				if err := journal.RecordReviewCallIntent(execution); !errors.Is(err, organization.ErrReviewCallConsumed) {
+					t.Fatal("expired admission reused consumed intent", err)
+				}
+			}
 		})
 	}
 }
diff --git a/internal/organization/review_attempt.go b/internal/organization/review_attempt.go
index b3072662..813db2ff 100644
--- a/internal/organization/review_attempt.go
+++ b/internal/organization/review_attempt.go
@@ -40,6 +40,14 @@ func reviewAttemptID(input reviewartifact.Input, generation uint64) (string, err
 // observe/reconcile the original execution; it never means run the model again.
 // A claim records work only. Execution still needs the admitted runtime bridge.
 func (s Store) BeginReviewAttempt(project Project, request ReviewAttemptRequest, capsule string, subject int64) (ReviewAttemptClaim, error) {
+	return s.beginReviewAttempt(project, request, capsule, subject, nil)
+}
+
+func (s Store) beginReviewAttempt(project Project, request ReviewAttemptRequest, capsule string, subject int64, beforeGuard func(string)) (ReviewAttemptClaim, error) {
+	return s.beginReviewAttemptWithQueue(project, request, capsule, subject, beforeGuard, nil)
+}
+
+func (s Store) beginReviewAttemptWithQueue(project Project, request ReviewAttemptRequest, capsule string, subject int64, beforeGuard func(string), queue *ReviewQueueAdmission) (ReviewAttemptClaim, error) {
 	out := ReviewAttemptClaim{State: "REFUSED"}
 	requestDigest := ""
 	if request.SourceRequest != nil {
@@ -59,13 +67,24 @@ func (s Store) BeginReviewAttempt(project Project, request ReviewAttemptRequest,
 	if request.Supersedes != "" && (validateRecordID(request.Supersedes) != nil || request.Supersedes == id) {
 		return out, errors.New("organization.review_supersession_invalid")
 	}
-	permission, err := s.withReviewSession(project, request.SessionID, capsule, subject, func(packet WorkPacket, session DeliverySession) error {
+	permission, err := s.withGuardedCanonicalWorkSession(project, request.SessionID, capsule, subject, "review", func(packet WorkPacket, session DeliverySession, guard func() error) error {
+		check := func(stage string) error {
+			if beforeGuard != nil {
+				beforeGuard(stage)
+			}
+			return guard()
+		}
 		if packet.ReviewAdmission == nil || !packet.ReviewAdmission.Allows(request.Input) {
 			return errors.New("organization.review_not_admitted")
 		}
 		if request.SourceRequest != nil && !reviewRequestAllowed(packet, *request.SourceRequest, requestDigest) {
 			return errors.New("organization.review_source_not_admitted")
 		}
+		if queue != nil {
+			if err := s.validateReviewQueueClaim(project, packet, session, request, *queue); err != nil {
+				return err
+			}
+		}
 		if request.Generation > 1 && request.Supersedes == "" {
 			return errors.New("organization.review_supersession_required")
 		}
@@ -97,16 +116,31 @@ func (s Store) BeginReviewAttempt(project Project, request ReviewAttemptRequest,
 					return err
 				}
 			}
-			out.State, out.Attempt = "EXISTING", prior
 			b, err := canonical(prior)
 			if err != nil {
 				return err
 			}
+			if err := check("existing"); err != nil {
+				return err
+			}
+			out.State, out.Attempt = "EXISTING", prior
 			out.Receipt = authorized(id, b)
 			return nil
 		} else if !errors.Is(err, os.ErrNotExist) {
 			return err
 		}
+		if queue == nil {
+			// Ordered observation opts this lane into queue-mediated initial
+			// claims. The legacy API may still reconcile an existing attempt,
+			// but must not create work around a pending or newer source read.
+			history, err := s.reviewObservationHistory(project, request.Input)
+			if err != nil {
+				return err
+			}
+			if len(history) != 0 {
+				return errors.New("organization.review_queue_admission_required")
+			}
+		}
 		input := request.Input
 		a := Attempt{SchemaVersion: 1, AttemptID: id, PacketID: packet.PacketID, SessionID: session.SessionID, Seat: session.Seat, BindingEventID: session.BindingEventID, ProviderSessionID: session.ProviderSessionID, Occupancy: "ACTIVE", StartedAt: time.Now().UTC().Format(time.RFC3339Nano), ReviewInput: &input, ReviewRequestDigest: requestDigest, ReviewGeneration: request.Generation, ReviewSupersedes: request.Supersedes}
 		if err := a.Validate(); err != nil {
@@ -116,6 +150,9 @@ func (s Store) BeginReviewAttempt(project Project, request ReviewAttemptRequest,
 		// an unreferenced source record, never an executable claim without bytes.
 		if request.SourceRequest != nil {
 			requestID := "request-" + strings.TrimPrefix(requestDigest, "sha256:")
+			if err := check("source"); err != nil {
+				return err
+			}
 			if _, err := s.writeWork("review-requests", requestID, *request.SourceRequest); err != nil {
 				return err
 			}
@@ -127,6 +164,9 @@ func (s Store) BeginReviewAttempt(project Project, request ReviewAttemptRequest,
 				return errors.New("organization.review_request_identity")
 			}
 		}
+		if err := check("claim"); err != nil {
+			return err
+		}
 		receipt, err := s.writeWork("attempts", id, a)
 		if err != nil {
 			return err
diff --git a/internal/organization/review_call_intent.go b/internal/organization/review_call_intent.go
index fa424441..e6bbabfd 100644
--- a/internal/organization/review_call_intent.go
+++ b/internal/organization/review_call_intent.go
@@ -33,6 +33,9 @@ func (s Store) RecordReviewCallIntent(binding ReviewExecutionBinding) error {
 	if err != nil || retained != binding {
 		return errors.New("organization.review_execution_changed")
 	}
+	if err := s.reviewObservedCallCurrent(binding); err != nil {
+		return err
+	}
 	intent := ReviewCallIntent{SchemaVersion: 1, Execution: binding, RecordedAt: time.Now().UTC().Format(time.RFC3339Nano)}
 	data, err := canonical(intent)
 	if err != nil {
diff --git a/internal/organization/review_observation.go b/internal/organization/review_observation.go
new file mode 100644
index 00000000..d3cff865
--- /dev/null
+++ b/internal/organization/review_observation.go
@@ -0,0 +1,239 @@
+package organization
+
+import (
+	"crypto/sha256"
+	"encoding/hex"
+	"errors"
+	"io"
+	"os"
+	"path/filepath"
+	"reflect"
+	"strconv"
+	"strings"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+	"golang.org/x/sys/unix"
+)
+
+var ErrReviewObservation = errors.New("organization.review_observation_invalid")
+
+// ReviewObservationReservation orders runtime source reads before they begin.
+// Probe is the admitted lane selector, not a claim about currently observed
+// source. A reservation grants no attempt, execution, supersession or publication.
+// Consumers must compare against the latest reservation under the same canonical
+// locks when committing an observation; an unlocked read is not a dispatch gate.
+type ReviewObservationReservation struct {
+	SchemaVersion  int                  `json:"schema_version"`
+	ObservationID  string               `json:"observation_id"`
+	OrganizationID string               `json:"organization_id"`
+	ProjectID      string               `json:"project_id"`
+	LaneKey        string               `json:"lane_key"`
+	Sequence       uint64               `json:"sequence"`
+	PreviousDigest string               `json:"previous_digest"`
+	SessionID      string               `json:"session_id"`
+	BindingEventID string               `json:"binding_event_id"`
+	Probe          reviewartifact.Input `json:"probe"`
+	RecordedAt     string               `json:"recorded_at"`
+}
+
+func reviewObservationLane(project Project, input reviewartifact.Input) (string, error) {
+	key, err := input.SchedulingKey()
+	if err != nil || project.OrganizationID == "" || project.ProjectID == "" {
+		return "", ErrReviewObservation
+	}
+	raw, err := canonical(struct{ Schema, Organization, Project, Lane string }{"zeo.review-observation-lane/v1", project.OrganizationID, project.ProjectID, key})
+	if err != nil {
+		return "", err
+	}
+	sum := sha256.Sum256(raw)
+	return hex.EncodeToString(sum[:]), nil
+}
+
+func reviewObservationDigest(record ReviewObservationReservation) (string, error) {
+	raw, err := canonical(record)
+	if err != nil {
+		return "", err
+	}
+	sum := sha256.Sum256(raw)
+	return "sha256:" + hex.EncodeToString(sum[:]), nil
+}
+
+// Caller holds the canonical binding -> ownership locks. Every record and name
+// is validated before returning history. Partial records and capacity exhaustion
+// refuse rather than discarding an older read's reconciliation evidence.
+func (s Store) reviewObservationHistory(project Project, input reviewartifact.Input) ([]ReviewObservationReservation, error) {
+	lane, err := reviewObservationLane(project, input)
+	if err != nil {
+		return nil, err
+	}
+	dir := filepath.Join(s.Root, "work", "review-observations", lane)
+	for _, p := range []string{s.Root, filepath.Join(s.Root, "work"), filepath.Join(s.Root, "work", "review-observations"), dir} {
+		if _, err := os.Lstat(p); errors.Is(err, os.ErrNotExist) {
+			return nil, s.reviewObservationAbsence(lane)
+		} else if err != nil {
+			return nil, err
+		}
+		if seatprofile.ValidatePrivateDirectory(p) != nil {
+			return nil, ErrReviewObservation
+		}
+	}
+	f, err := os.OpenFile(dir, os.O_RDONLY|unix.O_NOFOLLOW|unix.O_DIRECTORY, 0)
+	if err != nil {
+		return nil, err
+	}
+	defer f.Close()
+	entries, err := f.ReadDir(4097)
+	if err != nil && !errors.Is(err, io.EOF) {
+		return nil, err
+	}
+	if len(entries) == 0 || len(entries) > 4096 {
+		return nil, ErrReviewObservation
+	}
+	for _, entry := range entries {
+		n, err := strconv.ParseUint(strings.TrimSuffix(entry.Name(), ".json"), 10, 64)
+		if err != nil || n < 1 || n > uint64(len(entries)) || entry.Name() != strconv.FormatUint(n, 10)+".json" || !entry.Type().IsRegular() {
+			return nil, ErrReviewObservation
+		}
+	}
+	records := make([]ReviewObservationReservation, 0, len(entries))
+	previous := ""
+	var lastTime time.Time
+	seen := map[string]bool{}
+	for n := 1; n <= len(entries); n++ {
+		var r ReviewObservationReservation
+		if err := readPrivateWorkRecord(filepath.Join(dir, strconv.Itoa(n)+".json"), &r); err != nil {
+			return nil, err
+		}
+		selected, err := reviewObservationLane(project, r.Probe)
+		at, timeErr := parseRecordedTime(r.RecordedAt)
+		if err != nil || timeErr != nil || selected != lane || r.SchemaVersion != 1 || r.OrganizationID != project.OrganizationID || r.ProjectID != project.ProjectID || r.LaneKey != lane || r.Sequence != uint64(n) || r.PreviousDigest != previous || validateRecordID(r.ObservationID) != nil || validateRecordID(r.SessionID) != nil || validateRecordID(r.BindingEventID) != nil || seen[r.ObservationID] || at.Before(lastTime) {
+			return nil, ErrReviewObservation
+		}
+		seen[r.ObservationID] = true
+		lastTime = at
+		previous, err = reviewObservationDigest(r)
+		if err != nil {
+			return nil, err
+		}
+		records = append(records, r)
+	}
+	return records, nil
+}
+
+// Missing reservation storage is not evidence of a legacy lane if downstream
+// observation or queue evidence survives. Never recreate sequence one over it.
+// Caller holds the same canonical locks as the history reader.
+func (s Store) reviewObservationAbsence(lane string) error {
+	results, err := s.reviewQueueDirectory("review-observation-results")
+	if err != nil {
+		return err
+	}
+	if _, err := os.Lstat(filepath.Join(results, lane)); !errors.Is(err, os.ErrNotExist) {
+		return ErrReviewObservation
+	}
+	queue, err := s.reviewQueueDirectory("review-queue-admissions")
+	if err != nil {
+		return err
+	}
+	f, err := os.OpenFile(queue, os.O_RDONLY|unix.O_NOFOLLOW|unix.O_DIRECTORY, 0)
+	if errors.Is(err, os.ErrNotExist) {
+		return nil
+	}
+	if err != nil {
+		return err
+	}
+	defer f.Close()
+	entries, err := f.ReadDir(4097)
+	if err != nil && !errors.Is(err, io.EOF) {
+		return err
+	}
+	if len(entries) > 4096 {
+		return ErrReviewObservation
+	}
+	for _, entry := range entries {
+		if strings.Contains(entry.Name(), "-o"+lane+"-") {
+			return ErrReviewObservation
+		}
+	}
+	return nil
+}
+
+// ReserveReviewObservation is called by the trusted runtime before a forge read,
+// never by a model. Repeating an operation ID returns its original reservation;
+// it does not make an old read current again. A new operation advances the lane
+// even when its eventual read fails, so older in-flight reads cannot win later.
+func (s Store) ReserveReviewObservation(project Project, sessionID, operationID string, probe reviewartifact.Input, capsule string, subject int64) (ReviewObservationReservation, error) {
+	var result ReviewObservationReservation
+	if validateRecordID(operationID) != nil {
+		return result, ErrReviewObservation
+	}
+	lane, err := reviewObservationLane(project, probe)
+	if err != nil {
+		return result, err
+	}
+	permission, err := s.withGuardedCanonicalWorkSession(project, sessionID, capsule, subject, "review_observation", func(packet WorkPacket, session DeliverySession, guard func() error) error {
+		if packet.ReviewAdmission == nil || !packet.ReviewAdmission.Allows(probe) {
+			return ErrReviewObservation
+		}
+		history, err := s.reviewObservationHistory(project, probe)
+		if err != nil {
+			return err
+		}
+		for _, prior := range history {
+			if prior.ObservationID != operationID {
+				continue
+			}
+			if prior.SessionID != sessionID || prior.BindingEventID != session.BindingEventID || !reflect.DeepEqual(prior.Probe, probe) {
+				return ErrReviewObservation
+			}
+			if err := guard(); err != nil {
+				return err
+			}
+			result = prior
+			return nil
+		}
+		if len(history) >= 4096 {
+			return ErrReviewObservation
+		}
+		now := time.Now().UTC()
+		previous := ""
+		if len(history) > 0 {
+			latest := history[len(history)-1]
+			at, err := parseRecordedTime(latest.RecordedAt)
+			if err != nil || now.Before(at) {
+				return ErrReviewObservation
+			}
+			previous, err = reviewObservationDigest(latest)
+			if err != nil {
+				return err
+			}
+		}
+		proposed := ReviewObservationReservation{SchemaVersion: 1, ObservationID: operationID, OrganizationID: project.OrganizationID, ProjectID: project.ProjectID, LaneKey: lane, Sequence: uint64(len(history) + 1), PreviousDigest: previous, SessionID: sessionID, BindingEventID: session.BindingEventID, Probe: probe, RecordedAt: now.Format(time.RFC3339Nano)}
+		if err := guard(); err != nil {
+			return err
+		}
+		dir := filepath.Join(s.Root, "work", "review-observations", lane)
+		for _, p := range []string{s.Root, filepath.Join(s.Root, "work"), filepath.Join(s.Root, "work", "review-observations"), dir} {
+			if err := ensureRulingDirectory(p); err != nil {
+				return err
+			}
+		}
+		if err := guard(); err != nil {
+			return err
+		}
+		if err := persistRulingRecord(filepath.Join(dir, strconv.FormatUint(proposed.Sequence, 10)+".json"), proposed); err != nil {
+			return err
+		}
+		result = proposed
+		return nil
+	})
+	if err != nil {
+		return ReviewObservationReservation{}, err
+	}
+	if permission.Decision != "AUTHORIZED" {
+		return ReviewObservationReservation{}, ErrReviewObservation
+	}
+	return result, nil
+}
diff --git a/internal/organization/review_observation_result.go b/internal/organization/review_observation_result.go
new file mode 100644
index 00000000..021d71f3
--- /dev/null
+++ b/internal/organization/review_observation_result.go
@@ -0,0 +1,121 @@
+package organization
+
+import (
+	"errors"
+	"os"
+	"path/filepath"
+	"reflect"
+	"strconv"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+// ReviewSourceObservation is a trusted runtime's retained provider observation,
+// not independently verified source membership or execution authority. The
+// provider evidence digest identifies the caller's separately retained readback.
+// CLOSED and DRAFT remain observable outcomes, never runnable queue candidates.
+type ReviewSourceObservation struct {
+	SchemaVersion          int                          `json:"schema_version"`
+	Reservation            ReviewObservationReservation `json:"reservation"`
+	Input                  reviewartifact.Input         `json:"input"`
+	SourceState            string                       `json:"source_state"`
+	ProviderEvidenceDigest string                       `json:"provider_evidence_digest"`
+	RecordedAt             string                       `json:"recorded_at"`
+}
+
+// CompleteReviewObservation commits only the latest reserved read under the
+// canonical locks. A newer reservation fences an older response even if the
+// newer provider read is incomplete or failed. Never fall back to old evidence.
+// No provider callback executes while holding these locks.
+func (s Store) CompleteReviewObservation(project Project, reservation ReviewObservationReservation, observed reviewartifact.Input, sourceState, providerEvidenceDigest, capsule string, subject int64) (ReviewSourceObservation, error) {
+	var result ReviewSourceObservation
+	lane, err := reviewObservationLane(project, observed)
+	if err != nil || lane != reservation.LaneKey || !reviewRequestDigestPattern.MatchString(providerEvidenceDigest) || (sourceState != "OPEN" && sourceState != "CLOSED" && sourceState != "DRAFT") {
+		return result, ErrReviewObservation
+	}
+	permission, err := s.withGuardedCanonicalWorkSession(project, reservation.SessionID, capsule, subject, "review_observation_result", func(packet WorkPacket, session DeliverySession, guard func() error) error {
+		if packet.ReviewAdmission == nil || !packet.ReviewAdmission.Allows(observed) || session.BindingEventID != reservation.BindingEventID {
+			return ErrReviewObservation
+		}
+		history, err := s.reviewObservationHistory(project, reservation.Probe)
+		if err != nil {
+			return err
+		}
+		if len(history) == 0 || !reflect.DeepEqual(history[len(history)-1], reservation) {
+			return ErrReviewObservation
+		}
+		reservedAt, err := parseRecordedTime(reservation.RecordedAt)
+		if err != nil {
+			return ErrReviewObservation
+		}
+		dir := filepath.Join(s.Root, "work", "review-observation-results", lane)
+		paths := []string{s.Root, filepath.Join(s.Root, "work"), filepath.Join(s.Root, "work", "review-observation-results"), dir}
+		for _, path := range paths {
+			if _, err := os.Lstat(path); errors.Is(err, os.ErrNotExist) {
+				break
+			} else if err != nil {
+				return err
+			}
+			if seatprofile.ValidatePrivateDirectory(path) != nil {
+				return ErrReviewObservation
+			}
+		}
+		path := filepath.Join(dir, strconv.FormatUint(reservation.Sequence, 10)+".json")
+		proposed := ReviewSourceObservation{SchemaVersion: 1, Reservation: reservation, Input: observed, SourceState: sourceState, ProviderEvidenceDigest: providerEvidenceDigest}
+		var prior ReviewSourceObservation
+		if err := readPrivateWorkRecord(path, &prior); err == nil {
+			at, err := parseRecordedTime(prior.RecordedAt)
+			if err != nil || at.Before(reservedAt) {
+				return ErrReviewObservation
+			}
+			proposed.RecordedAt = prior.RecordedAt
+			if !reflect.DeepEqual(proposed, prior) {
+				return ErrReviewObservation
+			}
+			if err := guard(); err != nil {
+				return err
+			}
+			raw, err := canonical(prior)
+			if err != nil {
+				return err
+			}
+			if err := verifyRulingRecord(path, raw); err != nil {
+				return err
+			}
+			result = prior
+			return nil
+		} else if !errors.Is(err, os.ErrNotExist) {
+			return err
+		}
+		now := time.Now().UTC()
+		if now.Before(reservedAt) {
+			return ErrReviewObservation
+		}
+		proposed.RecordedAt = now.Format(time.RFC3339Nano)
+		if err := guard(); err != nil {
+			return err
+		}
+		for _, path := range paths {
+			if err := ensureRulingDirectory(path); err != nil {
+				return err
+			}
+		}
+		if err := guard(); err != nil {
+			return err
+		}
+		if err := persistRulingRecord(path, proposed); err != nil {
+			return err
+		}
+		result = proposed
+		return nil
+	})
+	if err != nil {
+		return ReviewSourceObservation{}, err
+	}
+	if permission.Decision != "AUTHORIZED" {
+		return ReviewSourceObservation{}, ErrReviewObservation
+	}
+	return result, nil
+}
diff --git a/internal/organization/review_observation_result_test.go b/internal/organization/review_observation_result_test.go
new file mode 100644
index 00000000..0b5d2740
--- /dev/null
+++ b/internal/organization/review_observation_result_test.go
@@ -0,0 +1,96 @@
+package organization
+
+import (
+	"os"
+	"path/filepath"
+	"reflect"
+	"strconv"
+	"strings"
+	"testing"
+)
+
+func TestReviewObservationCompletionFencesOlderReadsAndHeadABA(t *testing.T) {
+	s, p, b, session, input := reviewWorkFixture(t)
+	evidence := "sha256:" + strings.Repeat("a", 64)
+	first, err := s.ReserveReviewObservation(p, session.SessionID, "first", input, b.CapsuleID, b.GitHubSubjectID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	second, err := s.ReserveReviewObservation(p, session.SessionID, "second", input, b.CapsuleID, b.GitHubSubjectID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	// Even an incomplete newer read prevents the older response becoming current.
+	if got, err := s.CompleteReviewObservation(p, first, input, "OPEN", evidence, b.CapsuleID, b.GitHubSubjectID); err == nil || !reflect.DeepEqual(got, ReviewSourceObservation{}) {
+		t.Fatal("late response accepted", got, err)
+	}
+	changed := input
+	changed.HeadSHA = strings.Repeat("e", 40)
+	completed, err := s.CompleteReviewObservation(p, second, changed, "OPEN", evidence, b.CapsuleID, b.GitHubSubjectID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	replay, err := (Store{Root: s.Root}).CompleteReviewObservation(p, second, changed, "OPEN", evidence, b.CapsuleID, b.GitHubSubjectID)
+	if err != nil || !reflect.DeepEqual(replay, completed) {
+		t.Fatal("completion replay changed", replay, err)
+	}
+	if _, err := s.CompleteReviewObservation(p, second, input, "OPEN", evidence, b.CapsuleID, b.GitHubSubjectID); err == nil {
+		t.Fatal("completed observation rewritten")
+	}
+	third, err := s.ReserveReviewObservation(p, session.SessionID, "third", changed, b.CapsuleID, b.GitHubSubjectID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	// A -> B -> A is a new observation, not resurrection of sequence one.
+	latest, err := s.CompleteReviewObservation(p, third, input, "OPEN", evidence, b.CapsuleID, b.GitHubSubjectID)
+	if err != nil || latest.Reservation.Sequence != 3 {
+		t.Fatal("ABA sequence", latest, err)
+	}
+	if _, err := s.CompleteReviewObservation(p, second, changed, "OPEN", evidence, b.CapsuleID, b.GitHubSubjectID); err == nil {
+		t.Fatal("historical replay reported current")
+	}
+	dir := filepath.Join(s.Root, "work", "review-observation-results", first.LaneKey)
+	if _, err := os.Lstat(filepath.Join(dir, "1.json")); !os.IsNotExist(err) {
+		t.Fatal("late read retained current result", err)
+	}
+	var historical ReviewSourceObservation
+	if err := readPrivateWorkRecord(filepath.Join(dir, "2.json"), &historical); err != nil || !reflect.DeepEqual(historical, completed) {
+		t.Fatal("supersession erased history", err)
+	}
+	for _, kind := range []string{"attempts", "occupancy", "review-executions", "review-call-intents"} {
+		if _, err := os.Lstat(filepath.Join(s.Root, "work", kind)); !os.IsNotExist(err) {
+			t.Fatal("observation created work", kind, err)
+		}
+	}
+}
+
+func TestReviewObservationCompletionRetainsNonRunnableStatesAndRefusesCorruption(t *testing.T) {
+	for _, state := range []string{"CLOSED", "DRAFT"} {
+		t.Run(state, func(t *testing.T) {
+			s, p, b, session, input := reviewWorkFixture(t)
+			reservation, err := s.ReserveReviewObservation(p, session.SessionID, "observe", input, b.CapsuleID, b.GitHubSubjectID)
+			if err != nil {
+				t.Fatal(err)
+			}
+			evidence := "sha256:" + strings.Repeat("b", 64)
+			result, err := s.CompleteReviewObservation(p, reservation, input, state, evidence, b.CapsuleID, b.GitHubSubjectID)
+			if err != nil || result.SourceState != state {
+				t.Fatal("provider state lost", result, err)
+			}
+			if _, err := s.CompleteReviewObservation(p, reservation, input, "OPEN", evidence, b.CapsuleID, b.GitHubSubjectID); err == nil {
+				t.Fatal("non-runnable result became open")
+			}
+			path := filepath.Join(s.Root, "work", "review-observation-results", reservation.LaneKey, strconv.FormatUint(reservation.Sequence, 10)+".json")
+			if err := os.WriteFile(path, []byte("{"), 0600); err != nil {
+				t.Fatal(err)
+			}
+			if _, err := s.CompleteReviewObservation(p, reservation, input, state, evidence, b.CapsuleID, b.GitHubSubjectID); err == nil {
+				t.Fatal("corrupt result repaired")
+			}
+			raw, err := os.ReadFile(path)
+			if err != nil || string(raw) != "{" {
+				t.Fatal("corruption lost", err)
+			}
+		})
+	}
+}
diff --git a/internal/organization/review_observation_test.go b/internal/organization/review_observation_test.go
new file mode 100644
index 00000000..0b0cace1
--- /dev/null
+++ b/internal/organization/review_observation_test.go
@@ -0,0 +1,106 @@
+package organization
+
+import (
+	"fmt"
+	"os"
+	"path/filepath"
+	"reflect"
+	"strings"
+	"testing"
+)
+
+func TestReviewObservationReservationOrdersAndReplaysWithoutExecution(t *testing.T) {
+	s, p, b, session, input := reviewWorkFixture(t)
+	type outcome struct {
+		record ReviewObservationReservation
+		err    error
+	}
+	results := make(chan outcome, 8)
+	for n := 0; n < 8; n++ {
+		go func(n int) {
+			r, err := (Store{Root: s.Root}).ReserveReviewObservation(p, session.SessionID, fmt.Sprintf("observation-%d", n), input, b.CapsuleID, b.GitHubSubjectID)
+			results <- outcome{r, err}
+		}(n)
+	}
+	records := map[string]ReviewObservationReservation{}
+	sequences := map[uint64]bool{}
+	for n := 0; n < 8; n++ {
+		got := <-results
+		if got.err != nil || got.record.Sequence < 1 || got.record.Sequence > 8 || sequences[got.record.Sequence] {
+			t.Fatal("reservation order", got, got.err)
+		}
+		sequences[got.record.Sequence] = true
+		records[got.record.ObservationID] = got.record
+	}
+	for operation, original := range records {
+		replay, err := (Store{Root: s.Root}).ReserveReviewObservation(p, session.SessionID, operation, input, b.CapsuleID, b.GitHubSubjectID)
+		if err != nil || !reflect.DeepEqual(replay, original) {
+			t.Fatal("replay changed reservation", replay, err)
+		}
+	}
+	changed := input
+	changed.HeadSHA = strings.Repeat("e", 40)
+	latest, err := s.ReserveReviewObservation(p, session.SessionID, "new-head", changed, b.CapsuleID, b.GitHubSubjectID)
+	if err != nil || latest.Sequence != 9 {
+		t.Fatal("head change reset observation order", latest, err)
+	}
+	if _, err := s.ReserveReviewObservation(p, session.SessionID, "new-head", input, b.CapsuleID, b.GitHubSubjectID); err == nil {
+		t.Fatal("operation identity reused for different probe")
+	}
+	history, err := s.reviewObservationHistory(p, input)
+	if err != nil || len(history) != 9 || !reflect.DeepEqual(history[8], latest) {
+		t.Fatal("retained history changed", err)
+	}
+	for _, kind := range []string{"attempts", "review-executions", "review-call-intents", "occupancy"} {
+		if _, err := os.Lstat(filepath.Join(s.Root, "work", kind)); !os.IsNotExist(err) {
+			t.Fatal("reservation created executable work", kind, err)
+		}
+	}
+}
+
+func TestReviewObservationReservationRefusesCorruptOrUnadmittedHistory(t *testing.T) {
+	for _, mode := range []string{"corrupt", "gap", "alias", "policy", "empty"} {
+		t.Run(mode, func(t *testing.T) {
+			s, p, b, session, input := reviewWorkFixture(t)
+			first, err := s.ReserveReviewObservation(p, session.SessionID, "first", input, b.CapsuleID, b.GitHubSubjectID)
+			if err != nil {
+				t.Fatal(err)
+			}
+			dir := filepath.Join(s.Root, "work", "review-observations", first.LaneKey)
+			path := filepath.Join(dir, "1.json")
+			switch mode {
+			case "empty":
+				if err := os.Remove(path); err != nil {
+					t.Fatal(err)
+				}
+			case "corrupt":
+				if err := os.WriteFile(path, []byte("{"), 0600); err != nil {
+					t.Fatal(err)
+				}
+			case "gap":
+				if err := os.Rename(path, filepath.Join(dir, "2.json")); err != nil {
+					t.Fatal(err)
+				}
+			case "alias":
+				saved := filepath.Join(t.TempDir(), "saved")
+				if os.Rename(path, saved) != nil || os.Symlink(saved, path) != nil {
+					t.Fatal("alias fixture")
+				}
+			case "policy":
+				input.ReviewPolicyDigest = "sha256:" + strings.Repeat("e", 64)
+			}
+			before, err := os.ReadDir(dir)
+			if err != nil {
+				t.Fatal(err)
+			}
+			result, err := s.ReserveReviewObservation(p, session.SessionID, "second", input, b.CapsuleID, b.GitHubSubjectID)
+			if err == nil || !reflect.DeepEqual(result, ReviewObservationReservation{}) {
+				t.Fatal("unproven reservation accepted", result, err)
+			}
+			after, err := os.ReadDir(dir)
+			if err != nil || len(after) != len(before) {
+				t.Fatal("refusal changed history", err)
+			}
+		})
+	}
+}
diff --git a/internal/organization/review_observed_call.go b/internal/organization/review_observed_call.go
new file mode 100644
index 00000000..6c446900
--- /dev/null
+++ b/internal/organization/review_observed_call.go
@@ -0,0 +1,70 @@
+package organization
+
+import (
+	"path/filepath"
+	"reflect"
+	"strconv"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+// Caller holds current binding/ownership locks through call-intent creation.
+// An observed lane cannot spend its first model call on a pending, stale or
+// non-open read. Existing attempts and execution records are never rewritten.
+func (s Store) reviewObservedCallCurrent(binding ReviewExecutionBinding) error {
+	var attempt Attempt
+	if err := s.readAnalysisWork("attempts", binding.AttemptID, &attempt); err != nil {
+		return err
+	}
+	if attempt.Validate() != nil || attempt.AttemptID != binding.AttemptID || attempt.ReviewInput == nil || attempt.ReviewRequestDigest != binding.RequestDigest {
+		return ErrReviewObservation
+	}
+	var packet WorkPacket
+	if err := s.readAnalysisWork("packets", attempt.PacketID, &packet); err != nil {
+		return err
+	}
+	if packet.PacketID != attempt.PacketID || packet.OwnerSeat != attempt.Seat || packet.ReviewAdmission == nil || !packet.ReviewAdmission.Allows(*attempt.ReviewInput) {
+		return ErrReviewObservation
+	}
+	project := Project{OrganizationID: packet.Organization, ProjectID: packet.ProjectID}
+	history, err := s.reviewObservationHistory(project, *attempt.ReviewInput)
+	if err != nil {
+		return err
+	}
+	if len(history) == 0 {
+		return nil
+	}
+	latest := history[len(history)-1]
+	if latest.SessionID != attempt.SessionID || latest.BindingEventID != attempt.BindingEventID {
+		return ErrReviewObservation
+	}
+	dir, err := s.reviewQueueDirectory("review-observation-results")
+	if err != nil {
+		return err
+	}
+	dir = filepath.Join(dir, latest.LaneKey)
+	if seatprofile.ValidatePrivateDirectory(dir) != nil {
+		return ErrReviewObservation
+	}
+	path := filepath.Join(dir, strconv.FormatUint(latest.Sequence, 10)+".json")
+	var observation ReviewSourceObservation
+	if err := readPrivateWorkRecord(path, &observation); err != nil {
+		return err
+	}
+	if observation.SchemaVersion != 1 || !reflect.DeepEqual(observation.Reservation, latest) || observation.SourceState != "OPEN" || observation.Input != *attempt.ReviewInput || !reviewRequestDigestPattern.MatchString(observation.ProviderEvidenceDigest) {
+		return ErrReviewObservation
+	}
+	reservedAt, err := parseRecordedTime(latest.RecordedAt)
+	if err != nil {
+		return err
+	}
+	observedAt, err := parseRecordedTime(observation.RecordedAt)
+	if err != nil || observedAt.Before(reservedAt) {
+		return ErrReviewObservation
+	}
+	raw, err := canonical(observation)
+	if err != nil {
+		return err
+	}
+	return verifyRulingRecord(path, raw)
+}
diff --git a/internal/organization/review_observed_call_test.go b/internal/organization/review_observed_call_test.go
new file mode 100644
index 00000000..0ae4f4a2
--- /dev/null
+++ b/internal/organization/review_observed_call_test.go
@@ -0,0 +1,95 @@
+package organization
+
+import (
+	"os"
+	"path/filepath"
+	"strings"
+	"testing"
+)
+
+func TestReviewObservationFencesFirstModelCallAndPreservesExecution(t *testing.T) {
+	for _, scenario := range []string{"open", "pending", "changed-head", "closed", "draft", "newer-incomplete", "corrupt", "public", "missing-reservations"} {
+		t.Run(scenario, func(t *testing.T) {
+			s, execution := reviewCallFixture(t)
+			var attempt Attempt
+			if err := s.readAnalysisWork("attempts", execution.AttemptID, &attempt); err != nil {
+				t.Fatal(err)
+			}
+			p := project()
+			b := binding("review-binding", "sparring", "review-capsule", 102)
+			input := *attempt.ReviewInput
+			r, err := s.ReserveReviewObservation(p, attempt.SessionID, "read", input, b.CapsuleID, b.GitHubSubjectID)
+			if err != nil {
+				t.Fatal(err)
+			}
+			if scenario != "pending" {
+				observed := input
+				state := "OPEN"
+				if scenario == "changed-head" {
+					observed.HeadSHA = strings.Repeat("e", 40)
+				}
+				if scenario == "closed" || scenario == "draft" {
+					state = strings.ToUpper(scenario)
+				}
+				if _, err := s.CompleteReviewObservation(p, r, observed, state, "sha256:"+strings.Repeat("a", 64), b.CapsuleID, b.GitHubSubjectID); err != nil {
+					t.Fatal(err)
+				}
+			}
+			if scenario == "newer-incomplete" {
+				if _, err := s.ReserveReviewObservation(p, attempt.SessionID, "next", input, b.CapsuleID, b.GitHubSubjectID); err != nil {
+					t.Fatal(err)
+				}
+			}
+			path := filepath.Join(s.Root, "work", "review-observation-results", r.LaneKey, "1.json")
+			if scenario == "missing-reservations" {
+				if err := os.RemoveAll(filepath.Join(s.Root, "work", "review-observations")); err != nil {
+					t.Fatal(err)
+				}
+			}
+			if scenario == "corrupt" {
+				if err := os.WriteFile(path, []byte("{"), 0600); err != nil {
+					t.Fatal(err)
+				}
+			}
+			if scenario == "public" {
+				if err := os.Chmod(path, 0644); err != nil {
+					t.Fatal(err)
+				}
+			}
+			// As in production, hold the canonical locks through the intent.
+			permission, callErr := s.withReviewSession(p, attempt.SessionID, b.CapsuleID, b.GitHubSubjectID, func(WorkPacket, DeliverySession) error { return s.RecordReviewCallIntent(execution) })
+			if permission.Decision != "AUTHORIZED" {
+				t.Fatal(permission)
+			}
+			if scenario == "open" {
+				if callErr != nil {
+					t.Fatal(callErr)
+				}
+				intent, err := s.ReadReviewCallIntent(execution.AttemptID)
+				if err != nil || intent.Execution != execution {
+					t.Fatal(intent, err)
+				}
+			} else {
+				if callErr == nil {
+					t.Fatal("unsafe observation spent a model call")
+				}
+				if _, err := os.Lstat(filepath.Join(s.Root, "work", "review-call-intents", execution.AttemptID+".json")); !os.IsNotExist(err) {
+					t.Fatal("refusal wrote call intent", err)
+				}
+			}
+			retained, err := s.ReadReviewExecution(execution.AttemptID)
+			if err != nil || retained != execution {
+				t.Fatal("execution evidence lost", retained, err)
+			}
+			var after Attempt
+			if err := s.readAnalysisWork("attempts", execution.AttemptID, &after); err != nil {
+				t.Fatal(err)
+			}
+			beforeBytes, _ := canonical(attempt)
+			afterBytes, _ := canonical(after)
+			if string(beforeBytes) != string(afterBytes) {
+				t.Fatal("attempt rewritten")
+			}
+		})
+	}
+}
diff --git a/internal/organization/review_queue.go b/internal/organization/review_queue.go
new file mode 100644
index 00000000..28a3be6d
--- /dev/null
+++ b/internal/organization/review_queue.go
@@ -0,0 +1,191 @@
+package organization
+
+import (
+	"errors"
+	"os"
+	"path/filepath"
+	"reflect"
+	"strconv"
+	"strings"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+var ErrReviewQueue = errors.New("organization.review_queue_invalid")
+
+// ReviewQueueAdmission is immutable evidence of initial queue admission, not
+// current queue state or permission to dispatch. Promotion must independently
+// revalidate source freshness, ownership, budgets and execution custody under
+// the canonical locks. Retry generations are not admitted by this API.
+type ReviewQueueAdmission struct {
+	SchemaVersion     int                     `json:"schema_version"`
+	AdmissionID       string                  `json:"admission_id"`
+	Observation       ReviewSourceObservation `json:"observation"`
+	AttemptID         string                  `json:"attempt_id"`
+	PacketID          string                  `json:"packet_id"`
+	ProviderSessionID string                  `json:"provider_session_id"`
+	SourceDigest      string                  `json:"source_digest"`
+	RecordedAt        string                  `json:"recorded_at"`
+}
+
+// reviewQueueDirectory checks every existing parent before returning a path.
+// Missing directories are acceptable only for subsequent guarded creation.
+func (s Store) reviewQueueDirectory(kind string) (string, error) {
+	dir := filepath.Join(s.Root, "work", kind)
+	for _, path := range []string{s.Root, filepath.Join(s.Root, "work"), dir} {
+		if _, err := os.Lstat(path); errors.Is(err, os.ErrNotExist) {
+			return dir, nil
+		} else if err != nil {
+			return "", err
+		}
+		if seatprofile.ValidatePrivateDirectory(path) != nil {
+			return "", ErrReviewQueue
+		}
+	}
+	return dir, nil
+}
+
+// QueueObservedReview retains exact packet-admitted source bytes before an
+// initial queue record. It creates no attempt, occupancy, job, grant or model
+// call. Any existing attempt or execution evidence refuses admission, including
+// partial evidence: ACTIVE and UNKNOWN work cannot be relabelled as queued.
+func (s Store) QueueObservedReview(project Project, observation ReviewSourceObservation, source reviewartifact.Request, capsule string, subject int64) (ReviewQueueAdmission, error) {
+	var result ReviewQueueAdmission
+	if observation.SchemaVersion != 1 || observation.SourceState != "OPEN" || source.Input != observation.Input || !reviewRequestDigestPattern.MatchString(observation.ProviderEvidenceDigest) {
+		return result, ErrReviewQueue
+	}
+	if _, err := reviewartifact.BuildWithOutputLimit(source, 1); err != nil {
+		return result, err
+	}
+	digest, err := source.Digest()
+	if err != nil {
+		return result, err
+	}
+	id, err := reviewAttemptID(source.Input, 1)
+	if err != nil {
+		return result, err
+	}
+	lane, err := reviewObservationLane(project, source.Input)
+	if err != nil || lane != observation.Reservation.LaneKey {
+		return result, ErrReviewQueue
+	}
+	permission, err := s.withGuardedCanonicalWorkSession(project, observation.Reservation.SessionID, capsule, subject, "review_queue", func(packet WorkPacket, session DeliverySession, guard func() error) error {
+		if session.BindingEventID != observation.Reservation.BindingEventID || !reviewRequestAllowed(packet, source, digest) {
+			return ErrReviewQueue
+		}
+		history, err := s.reviewObservationHistory(project, source.Input)
+		if err != nil {
+			return err
+		}
+		if len(history) == 0 || !reflect.DeepEqual(history[len(history)-1], observation.Reservation) {
+			return ErrReviewQueue
+		}
+		results, err := s.reviewQueueDirectory("review-observation-results")
+		if err != nil {
+			return err
+		}
+		if seatprofile.ValidatePrivateDirectory(filepath.Join(results, lane)) != nil {
+			return ErrReviewQueue
+		}
+		var retained ReviewSourceObservation
+		if err := readPrivateWorkRecord(filepath.Join(results, lane, strconv.FormatUint(observation.Reservation.Sequence, 10)+".json"), &retained); err != nil {
+			return err
+		}
+		reservedAt, reservationErr := parseRecordedTime(observation.Reservation.RecordedAt)
+		observedAt, observationErr := parseRecordedTime(observation.RecordedAt)
+		if !reflect.DeepEqual(retained, observation) || reservationErr != nil || observationErr != nil || observedAt.Before(reservedAt) {
+			return ErrReviewQueue
+		}
+		for _, kind := range []string{"attempts", "review-executions", "review-call-intents"} {
+			dir, err := s.reviewQueueDirectory(kind)
+			if err != nil {
+				return err
+			}
+			if _, err := os.Lstat(filepath.Join(dir, id+".json")); !errors.Is(err, os.ErrNotExist) {
+				return ErrReviewQueue
+			}
+		}
+		queueDir, err := s.reviewQueueDirectory("review-queue-admissions")
+		if err != nil {
+			return err
+		}
+		sourceDir, err := s.reviewQueueDirectory("review-requests")
+		if err != nil {
+			return err
+		}
+		// A later read of the same head needs a distinct admission. It cannot
+		// resurrect this observation. All such entries retain the SAME attempt
+		// identity, whose exclusive claim must still deduplicate promotion.
+		admissionID := id + "-o" + lane + "-" + strconv.FormatUint(observation.Reservation.Sequence, 10)
+		path := filepath.Join(queueDir, admissionID+".json")
+		sourcePath := filepath.Join(sourceDir, "request-"+strings.TrimPrefix(digest, "sha256:")+".json")
+		proposed := ReviewQueueAdmission{SchemaVersion: 1, AdmissionID: admissionID, Observation: observation, AttemptID: id, PacketID: packet.PacketID, ProviderSessionID: session.ProviderSessionID, SourceDigest: digest}
+		var prior ReviewQueueAdmission
+		if err := readPrivateWorkRecord(path, &prior); err == nil {
+			at, err := parseRecordedTime(prior.RecordedAt)
+			if err != nil || at.Before(observedAt) {
+				return ErrReviewQueue
+			}
+			proposed.RecordedAt = prior.RecordedAt
+			if !reflect.DeepEqual(proposed, prior) {
+				return ErrReviewQueue
+			}
+			if err := guard(); err != nil {
+				return err
+			}
+			for path, value := range map[string]any{sourcePath: source, path: prior} {
+				raw, err := canonical(value)
+				if err != nil {
+					return err
+				}
+				if err := verifyRulingRecord(path, raw); err != nil {
+					return err
+				}
+			}
+			if err := guard(); err != nil {
+				return err
+			}
+			result = prior
+			return nil
+		} else if !errors.Is(err, os.ErrNotExist) {
+			return err
+		} else {
+			now := time.Now().UTC()
+			if now.Before(observedAt) {
+				return ErrReviewQueue
+			}
+			proposed.RecordedAt = now.Format(time.RFC3339Nano)
+		}
+		if err := guard(); err != nil {
+			return err
+		}
+		for _, dir := range []string{s.Root, filepath.Join(s.Root, "work"), sourceDir, queueDir} {
+			if err := ensureRulingDirectory(dir); err != nil {
+				return err
+			}
+		}
+		if err := guard(); err != nil {
+			return err
+		}
+		if err := persistRulingRecord(sourcePath, source); err != nil {
+			return err
+		}
+		if err := guard(); err != nil {
+			return err
+		}
+		if err := persistRulingRecord(path, proposed); err != nil {
+			return err
+		}
+		result = proposed
+		return nil
+	})
+	if err != nil {
+		return ReviewQueueAdmission{}, err
+	}
+	if permission.Decision != "AUTHORIZED" {
+		return ReviewQueueAdmission{}, ErrReviewQueue
+	}
+	return result, nil
+}
diff --git a/internal/organization/review_queue_claim.go b/internal/organization/review_queue_claim.go
new file mode 100644
index 00000000..f185eda7
--- /dev/null
+++ b/internal/organization/review_queue_claim.go
@@ -0,0 +1,104 @@
+package organization
+
+import (
+	"errors"
+	"os"
+	"path/filepath"
+	"reflect"
+	"strconv"
+	"strings"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+// BeginQueuedReviewAttempt claims initial work only. It grants no job, budget,
+// worker or model-call authority. The current observation, immutable queue
+// admission and exact source are revalidated inside the same canonical locks
+// as the exclusive attempt write; a newer reservation fences old admissions.
+// EXISTING always means reconcile the original attempt, never execute again.
+func (s Store) BeginQueuedReviewAttempt(project Project, queue ReviewQueueAdmission, source reviewartifact.Request, capsule string, subject int64) (ReviewAttemptClaim, error) {
+	request := ReviewAttemptRequest{SourceRequest: &source, SessionID: queue.Observation.Reservation.SessionID, Input: source.Input, Generation: 1}
+	return s.beginReviewAttemptWithQueue(project, request, capsule, subject, nil, &queue)
+}
+
+// The caller holds canonical binding -> ownership locks until the attempt is
+// written. Do not expose this check as an unlocked dispatch predicate.
+func (s Store) validateReviewQueueClaim(project Project, packet WorkPacket, session DeliverySession, request ReviewAttemptRequest, queue ReviewQueueAdmission) error {
+	o := queue.Observation
+	id, err := reviewAttemptID(request.Input, 1)
+	if err != nil || queue.SchemaVersion != 1 || request.Generation != 1 || request.Supersedes != "" || request.SourceRequest == nil || queue.AttemptID != id || queue.PacketID != packet.PacketID || queue.ProviderSessionID != session.ProviderSessionID || o.Reservation.SessionID != session.SessionID || o.Reservation.BindingEventID != session.BindingEventID || o.SchemaVersion != 1 || o.SourceState != "OPEN" || o.Input != request.Input || !reviewRequestDigestPattern.MatchString(o.ProviderEvidenceDigest) {
+		return ErrReviewQueue
+	}
+	digest, err := request.SourceRequest.Digest()
+	if err != nil || digest != queue.SourceDigest || !reviewRequestAllowed(packet, *request.SourceRequest, digest) {
+		return ErrReviewQueue
+	}
+	lane, err := reviewObservationLane(project, request.Input)
+	if err != nil || lane != o.Reservation.LaneKey || queue.AdmissionID != id+"-o"+lane+"-"+strconv.FormatUint(o.Reservation.Sequence, 10) {
+		return ErrReviewQueue
+	}
+	history, err := s.reviewObservationHistory(project, request.Input)
+	if err != nil {
+		return err
+	}
+	if len(history) == 0 || !reflect.DeepEqual(history[len(history)-1], o.Reservation) {
+		return ErrReviewQueue
+	}
+	reservedAt, err := parseRecordedTime(o.Reservation.RecordedAt)
+	if err != nil {
+		return err
+	}
+	observedAt, err := parseRecordedTime(o.RecordedAt)
+	if err != nil || observedAt.Before(reservedAt) {
+		return ErrReviewQueue
+	}
+	queuedAt, err := parseRecordedTime(queue.RecordedAt)
+	if err != nil || queuedAt.Before(observedAt) {
+		return ErrReviewQueue
+	}
+	for _, record := range []struct {
+		kind, name string
+		value      any
+	}{
+		{"review-observation-results", filepath.Join(lane, strconv.FormatUint(o.Reservation.Sequence, 10)+".json"), o},
+		{"review-requests", "request-" + strings.TrimPrefix(digest, "sha256:") + ".json", *request.SourceRequest},
+		{"review-queue-admissions", queue.AdmissionID + ".json", queue},
+	} {
+		dir, err := s.reviewQueueDirectory(record.kind)
+		if err != nil {
+			return err
+		}
+		path := filepath.Join(dir, record.name)
+		if seatprofile.ValidatePrivateDirectory(filepath.Dir(path)) != nil {
+			return ErrReviewQueue
+		}
+		raw, err := canonical(record.value)
+		if err != nil {
+			return err
+		}
+		if err := verifyRulingRecord(path, raw); err != nil {
+			return err
+		}
+	}
+	// A lost attempt with retained execution evidence is UNKNOWN, not a
+	// fresh claim opportunity. Preserve even incomplete downstream records.
+	attemptDir, err := s.reviewQueueDirectory("attempts")
+	if err != nil {
+		return err
+	}
+	if _, err := os.Lstat(filepath.Join(attemptDir, id+".json")); errors.Is(err, os.ErrNotExist) {
+		for _, kind := range []string{"review-executions", "review-call-intents"} {
+			dir, err := s.reviewQueueDirectory(kind)
+			if err != nil {
+				return err
+			}
+			if _, err := os.Lstat(filepath.Join(dir, id+".json")); !errors.Is(err, os.ErrNotExist) {
+				return ErrReviewQueue
+			}
+		}
+	} else if err != nil {
+		return err
+	}
+	return nil
+}
diff --git a/internal/organization/review_queue_claim_test.go b/internal/organization/review_queue_claim_test.go
new file mode 100644
index 00000000..01e359a3
--- /dev/null
+++ b/internal/organization/review_queue_claim_test.go
@@ -0,0 +1,167 @@
+package organization
+
+import (
+	"os"
+	"path/filepath"
+	"reflect"
+	"strings"
+	"sync"
+	"testing"
+	"time"
+)
+
+func TestReviewQueueClaimSerializesExactAttempt(t *testing.T) {
+	source := reviewSourceFixture()
+	s, p, b, session, input := reviewWorkFixtureWithSource(t, time.Now().Add(time.Hour), &source, true)
+	r, err := s.ReserveReviewObservation(p, session.SessionID, "read", input, b.CapsuleID, b.GitHubSubjectID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	o, err := s.CompleteReviewObservation(p, r, input, "OPEN", "sha256:"+strings.Repeat("a", 64), b.CapsuleID, b.GitHubSubjectID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	q, err := s.QueueObservedReview(p, o, source, b.CapsuleID, b.GitHubSubjectID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	var wg sync.WaitGroup
+	claims := make([]ReviewAttemptClaim, 8)
+	errs := make([]error, len(claims))
+	for i := range claims {
+		wg.Add(1)
+		go func(i int) {
+			defer wg.Done()
+			claims[i], errs[i] = (Store{Root: s.Root}).BeginQueuedReviewAttempt(p, q, source, b.CapsuleID, b.GitHubSubjectID)
+		}(i)
+	}
+	wg.Wait()
+	created := 0
+	for i, claim := range claims {
+		if errs[i] != nil || claim.Receipt.Decision != "AUTHORIZED" || !reflect.DeepEqual(claim.Attempt, claims[0].Attempt) {
+			t.Fatal(i, claim, errs[i])
+		}
+		switch claim.State {
+		case "CLAIMED":
+			created++
+		case "EXISTING":
+		default:
+			t.Fatal(claim)
+		}
+	}
+	if created != 1 {
+		t.Fatal("exclusive attempt claim count", created)
+	}
+	for _, kind := range []string{"occupancy", "review-executions", "review-call-intents"} {
+		if _, err := os.Lstat(filepath.Join(s.Root, "work", kind)); !os.IsNotExist(err) {
+			t.Fatal("claim executed work", kind, err)
+		}
+	}
+}
+
+func TestReviewQueueClaimRefusesStaleOrLostEvidence(t *testing.T) {
+	for _, scenario := range []string{"newer-read", "missing-source", "missing-admission", "altered-admission", "review-executions", "review-call-intents"} {
+		t.Run(scenario, func(t *testing.T) {
+			source := reviewSourceFixture()
+			s, p, b, session, input := reviewWorkFixtureWithSource(t, time.Now().Add(time.Hour), &source, true)
+			r, err := s.ReserveReviewObservation(p, session.SessionID, "read", input, b.CapsuleID, b.GitHubSubjectID)
+			if err != nil {
+				t.Fatal(err)
+			}
+			o, err := s.CompleteReviewObservation(p, r, input, "OPEN", "sha256:"+strings.Repeat("a", 64), b.CapsuleID, b.GitHubSubjectID)
+			if err != nil {
+				t.Fatal(err)
+			}
+			q, err := s.QueueObservedReview(p, o, source, b.CapsuleID, b.GitHubSubjectID)
+			if err != nil {
+				t.Fatal(err)
+			}
+			var missingPath, retainedPath string
+			switch scenario {
+			case "newer-read":
+				if _, err := s.ReserveReviewObservation(p, session.SessionID, "newer", input, b.CapsuleID, b.GitHubSubjectID); err != nil {
+					t.Fatal(err)
+				}
+			case "missing-source":
+				missingPath = filepath.Join(s.Root, "work", "review-requests", "request-"+strings.TrimPrefix(q.SourceDigest, "sha256:")+".json")
+			case "missing-admission":
+				missingPath = filepath.Join(s.Root, "work", "review-queue-admissions", q.AdmissionID+".json")
+			case "altered-admission":
+				q.ProviderSessionID += "-different"
+			case "review-executions", "review-call-intents":
+				dir := filepath.Join(s.Root, "work", scenario)
+				if err := os.MkdirAll(dir, 0700); err != nil {
+					t.Fatal(err)
+				}
+				retainedPath = filepath.Join(dir, q.AttemptID+".json")
+				if err := os.WriteFile(retainedPath, []byte("{"), 0600); err != nil {
+					t.Fatal(err)
+				}
+			}
+			if missingPath != "" {
+				if err := os.Remove(missingPath); err != nil {
+					t.Fatal(err)
+				}
+			}
+			got, err := s.BeginQueuedReviewAttempt(p, q, source, b.CapsuleID, b.GitHubSubjectID)
+			if err == nil || got.State != "REFUSED" || got.Attempt.AttemptID != "" || got.Receipt.Decision == "AUTHORIZED" {
+				t.Fatal("unsafe queue claim", got, err)
+			}
+			if _, err := os.Lstat(filepath.Join(s.Root, "work", "attempts", q.AttemptID+".json")); !os.IsNotExist(err) {
+				t.Fatal("refusal created attempt", err)
+			}
+			if missingPath != "" {
+				if _, err := os.Lstat(missingPath); !os.IsNotExist(err) {
+					t.Fatal("refusal repaired missing evidence", err)
+				}
+			}
+			if retainedPath != "" {
+				if raw, err := os.ReadFile(retainedPath); err != nil || string(raw) != "{" {
+					t.Fatal("refusal altered partial execution evidence", err)
+				}
+			}
+		})
+	}
+}
+
+func TestReviewQueueLegacyClaimsCannotBypassObservedLane(t *testing.T) {
+	for _, scenario := range []string{"pending", "open", "closed", "existing"} {
+		t.Run(scenario, func(t *testing.T) {
+			source := reviewSourceFixture()
+			s, p, b, session, input := reviewWorkFixtureWithSource(t, time.Now().Add(time.Hour), &source, true)
+			request := ReviewAttemptRequest{SourceRequest: &source, SessionID: session.SessionID, Input: input, Generation: 1}
+			var original ReviewAttemptClaim
+			var err error
+			if scenario == "existing" {
+				original, err = s.BeginReviewAttempt(p, request, b.CapsuleID, b.GitHubSubjectID)
+				if err != nil || original.State != "CLAIMED" {
+					t.Fatal(original, err)
+				}
+			}
+			r, err := s.ReserveReviewObservation(p, session.SessionID, "read", input, b.CapsuleID, b.GitHubSubjectID)
+			if err != nil {
+				t.Fatal(err)
+			}
+			if scenario == "open" || scenario == "closed" {
+				if _, err := s.CompleteReviewObservation(p, r, input, strings.ToUpper(scenario), "sha256:"+strings.Repeat("a", 64), b.CapsuleID, b.GitHubSubjectID); err != nil {
+					t.Fatal(err)
+				}
+			}
+			claim, err := s.BeginReviewAttempt(p, request, b.CapsuleID, b.GitHubSubjectID)
+			if scenario == "existing" {
+				if err != nil || claim.State != "EXISTING" || !reflect.DeepEqual(claim.Attempt, original.Attempt) {
+					t.Fatal("existing work lost", claim, err)
+				}
+				return
+			}
+			if err == nil || err.Error() != "organization.review_queue_admission_required" || claim.State != "REFUSED" {
+				t.Fatal("legacy path bypassed observation", claim, err)
+			}
+			for _, kind := range []string{"attempts", "review-requests"} {
+				if _, err := os.Lstat(filepath.Join(s.Root, "work", kind)); !os.IsNotExist(err) {
+					t.Fatal("refusal wrote work", kind, err)
+				}
+			}
+		})
+	}
+}
diff --git a/internal/organization/review_queue_test.go b/internal/organization/review_queue_test.go
new file mode 100644
index 00000000..37e83173
--- /dev/null
+++ b/internal/organization/review_queue_test.go
@@ -0,0 +1,293 @@
+package organization
+
+import (
+	"os"
+	"path/filepath"
+	"reflect"
+	"strings"
+	"sync"
+	"testing"
+	"time"
+)
+
+func TestReviewQueueConcurrentAdmissionAndReplay(t *testing.T) {
+	source := reviewSourceFixture()
+	s, p, b, session, input := reviewWorkFixtureWithSource(t, time.Now().Add(time.Hour), &source, true)
+	r, err := s.ReserveReviewObservation(p, session.SessionID, "read", input, b.CapsuleID, b.GitHubSubjectID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	o, err := s.CompleteReviewObservation(p, r, input, "OPEN", "sha256:"+strings.Repeat("a", 64), b.CapsuleID, b.GitHubSubjectID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	var wg sync.WaitGroup
+	results := make([]ReviewQueueAdmission, 8)
+	errs := make([]error, len(results))
+	for i := range results {
+		wg.Add(1)
+		go func(i int) {
+			defer wg.Done()
+			results[i], errs[i] = (Store{Root: s.Root}).QueueObservedReview(p, o, source, b.CapsuleID, b.GitHubSubjectID)
+		}(i)
+	}
+	wg.Wait()
+	for i := range results {
+		if errs[i] != nil || !reflect.DeepEqual(results[i], results[0]) || results[i].AttemptID == "" {
+			t.Fatal(i, results[i], errs[i])
+		}
+	}
+	entries, err := os.ReadDir(filepath.Join(s.Root, "work", "review-queue-admissions"))
+	if err != nil || len(entries) != 1 {
+		t.Fatal("duplicate admissions", entries, err)
+	}
+	for _, kind := range []string{"attempts", "occupancy", "review-executions", "review-call-intents"} {
+		if _, err := os.Lstat(filepath.Join(s.Root, "work", kind)); !os.IsNotExist(err) {
+			t.Fatal("admission created execution", kind, err)
+		}
+	}
+	// Replay must not repair source loss after a committed admission.
+	sourcePath := filepath.Join(s.Root, "work", "review-requests", "request-"+strings.TrimPrefix(results[0].SourceDigest, "sha256:")+".json")
+	if err := os.Remove(sourcePath); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.QueueObservedReview(p, o, source, b.CapsuleID, b.GitHubSubjectID); err == nil {
+		t.Fatal("repaired lost source")
+	}
+	if _, err := os.Lstat(sourcePath); !os.IsNotExist(err) {
+		t.Fatal("source recreated", err)
+	}
+}
+
+func TestReviewQueueRefusesStaleUnadmittedAndExistingExecution(t *testing.T) {
+	for _, scenario := range []string{"newer-incomplete", "closed", "draft", "unadmitted", "attempts", "review-executions", "review-call-intents", "corrupt-observation"} {
+		t.Run(scenario, func(t *testing.T) {
+			source := reviewSourceFixture()
+			s, p, b, session, input := reviewWorkFixtureWithSource(t, time.Now().Add(time.Hour), &source, scenario != "unadmitted")
+			r, err := s.ReserveReviewObservation(p, session.SessionID, "read", input, b.CapsuleID, b.GitHubSubjectID)
+			if err != nil {
+				t.Fatal(err)
+			}
+			state := "OPEN"
+			if scenario == "closed" || scenario == "draft" {
+				state = strings.ToUpper(scenario)
+			}
+			o, err := s.CompleteReviewObservation(p, r, input, state, "sha256:"+strings.Repeat("a", 64), b.CapsuleID, b.GitHubSubjectID)
+			if err != nil {
+				t.Fatal(err)
+			}
+			id, err := reviewAttemptID(input, 1)
+			if err != nil {
+				t.Fatal(err)
+			}
+			var retainedPath string
+			switch scenario {
+			case "newer-incomplete":
+				if _, err := s.ReserveReviewObservation(p, session.SessionID, "newer", input, b.CapsuleID, b.GitHubSubjectID); err != nil {
+					t.Fatal(err)
+				}
+			case "attempts", "review-executions", "review-call-intents":
+				dir := filepath.Join(s.Root, "work", scenario)
+				if err := os.MkdirAll(dir, 0700); err != nil {
+					t.Fatal(err)
+				}
+				retainedPath = filepath.Join(dir, id+".json")
+			case "corrupt-observation":
+				retainedPath = filepath.Join(s.Root, "work", "review-observation-results", r.LaneKey, "1.json")
+			}
+			if retainedPath != "" {
+				if err := os.WriteFile(retainedPath, []byte("{"), 0600); err != nil {
+					t.Fatal(err)
+				}
+			}
+			got, err := s.QueueObservedReview(p, o, source, b.CapsuleID, b.GitHubSubjectID)
+			if err == nil || !reflect.DeepEqual(got, ReviewQueueAdmission{}) {
+				t.Fatal("unsafe queue admission", got, err)
+			}
+			if _, err := os.Lstat(filepath.Join(s.Root, "work", "review-queue-admissions")); !os.IsNotExist(err) {
+				t.Fatal("refused admission wrote queue", err)
+			}
+			if retainedPath != "" {
+				data, err := os.ReadFile(retainedPath)
+				if err != nil || string(data) != "{" {
+					t.Fatal("evidence altered", err)
+				}
+			}
+		})
+	}
+}
+
+func TestReviewQueueAdmissionCannotReplayAfterClaimOrNewObservation(t *testing.T) {
+	for _, scenario := range []string{"claim", "new-observation"} {
+		t.Run(scenario, func(t *testing.T) {
+			source := reviewSourceFixture()
+			s, p, b, session, input := reviewWorkFixtureWithSource(t, time.Now().Add(time.Hour), &source, true)
+			r, err := s.ReserveReviewObservation(p, session.SessionID, "read", input, b.CapsuleID, b.GitHubSubjectID)
+			if err != nil {
+				t.Fatal(err)
+			}
+			o, err := s.CompleteReviewObservation(p, r, input, "OPEN", "sha256:"+strings.Repeat("a", 64), b.CapsuleID, b.GitHubSubjectID)
+			if err != nil {
+				t.Fatal(err)
+			}
+			q, err := s.QueueObservedReview(p, o, source, b.CapsuleID, b.GitHubSubjectID)
+			if err != nil {
+				t.Fatal(err)
+			}
+			path := filepath.Join(s.Root, "work", "review-queue-admissions", q.AdmissionID+".json")
+			before, err := os.ReadFile(path)
+			if err != nil {
+				t.Fatal(err)
+			}
+			if scenario == "claim" {
+				claim, err := s.BeginQueuedReviewAttempt(p, q, source, b.CapsuleID, b.GitHubSubjectID)
+				if err != nil || claim.State != "CLAIMED" {
+					t.Fatal(claim, err)
+				}
+			} else {
+				r, err := s.ReserveReviewObservation(p, session.SessionID, "new-read", input, b.CapsuleID, b.GitHubSubjectID)
+				if err != nil {
+					t.Fatal(err)
+				}
+				newObservation, err := s.CompleteReviewObservation(p, r, input, "OPEN", "sha256:"+strings.Repeat("b", 64), b.CapsuleID, b.GitHubSubjectID)
+				if err != nil {
+					t.Fatal(err)
+				}
+				latest, err := s.QueueObservedReview(p, newObservation, source, b.CapsuleID, b.GitHubSubjectID)
+				if err != nil || latest.AdmissionID == q.AdmissionID || latest.AttemptID != q.AttemptID {
+					t.Fatal("later read must have distinct admission but same exclusive attempt", latest, err)
+				}
+			}
+			if _, err := s.QueueObservedReview(p, o, source, b.CapsuleID, b.GitHubSubjectID); err == nil {
+				t.Fatal("stale admission replay succeeded")
+			}
+			after, err := os.ReadFile(path)
+			if err != nil || string(before) != string(after) {
+				t.Fatal("initial admission changed", err)
+			}
+		})
+	}
+}
+
+func TestReviewQueueReplayRefusesChangedCustody(t *testing.T) {
+	for _, target := range []string{"source", "admission", "observation"} {
+		for _, mutation := range []string{"symlink", "hardlink", "public", "noncanonical"} {
+			t.Run(target+"/"+mutation, func(t *testing.T) {
+				source := reviewSourceFixture()
+				s, p, b, session, input := reviewWorkFixtureWithSource(t, time.Now().Add(time.Hour), &source, true)
+				r, err := s.ReserveReviewObservation(p, session.SessionID, "read", input, b.CapsuleID, b.GitHubSubjectID)
+				if err != nil {
+					t.Fatal(err)
+				}
+				o, err := s.CompleteReviewObservation(p, r, input, "OPEN", "sha256:"+strings.Repeat("a", 64), b.CapsuleID, b.GitHubSubjectID)
+				if err != nil {
+					t.Fatal(err)
+				}
+				q, err := s.QueueObservedReview(p, o, source, b.CapsuleID, b.GitHubSubjectID)
+				if err != nil {
+					t.Fatal(err)
+				}
+				path := filepath.Join(s.Root, "work", "review-queue-admissions", q.AdmissionID+".json")
+				switch target {
+				case "source":
+					path = filepath.Join(s.Root, "work", "review-requests", "request-"+strings.TrimPrefix(q.SourceDigest, "sha256:")+".json")
+				case "observation":
+					path = filepath.Join(s.Root, "work", "review-observation-results", r.LaneKey, "1.json")
+				}
+				original, err := os.ReadFile(path)
+				if err != nil {
+					t.Fatal(err)
+				}
+				expected := original
+				switch mutation {
+				case "symlink":
+					other := filepath.Join(t.TempDir(), "record.json")
+					if err := os.Rename(path, other); err != nil {
+						t.Fatal(err)
+					}
+					if err := os.Symlink(other, path); err != nil {
+						t.Fatal(err)
+					}
+				case "hardlink":
+					if err := os.Link(path, filepath.Join(t.TempDir(), "record.json")); err != nil {
+						t.Fatal(err)
+					}
+				case "public":
+					if err := os.Chmod(path, 0644); err != nil {
+						t.Fatal(err)
+					}
+				case "noncanonical":
+					expected = append(append([]byte(nil), original...), '\n')
+					if err := os.WriteFile(path, expected, 0600); err != nil {
+						t.Fatal(err)
+					}
+				}
+				got, err := s.QueueObservedReview(p, o, source, b.CapsuleID, b.GitHubSubjectID)
+				if err == nil || !reflect.DeepEqual(got, ReviewQueueAdmission{}) {
+					t.Fatal("unsafe replay", got, err)
+				}
+				after, err := os.ReadFile(path)
+				if err != nil || string(after) != string(expected) {
+					t.Fatal("refusal repaired retained bytes", err)
+				}
+				stat, err := os.Lstat(path)
+				if err != nil {
+					t.Fatal(err)
+				}
+				if mutation == "symlink" && stat.Mode()&os.ModeSymlink == 0 {
+					t.Fatal("refusal replaced alias")
+				}
+				if mutation == "public" && stat.Mode().Perm() != 0644 {
+					t.Fatal("refusal repaired permissions")
+				}
+			})
+		}
+	}
+}
+
+func TestReviewQueueEvidencePreventsReservationHistoryReset(t *testing.T) {
+	for _, retainResult := range []bool{true, false} {
+		source := reviewSourceFixture()
+		s, p, b, session, input := reviewWorkFixtureWithSource(t, time.Now().Add(time.Hour), &source, true)
+		r, err := s.ReserveReviewObservation(p, session.SessionID, "read", input, b.CapsuleID, b.GitHubSubjectID)
+		if err != nil {
+			t.Fatal(err)
+		}
+		o, err := s.CompleteReviewObservation(p, r, input, "OPEN", "sha256:"+strings.Repeat("a", 64), b.CapsuleID, b.GitHubSubjectID)
+		if err != nil {
+			t.Fatal(err)
+		}
+		q, err := s.QueueObservedReview(p, o, source, b.CapsuleID, b.GitHubSubjectID)
+		if err != nil {
+			t.Fatal(err)
+		}
+		queuePath := filepath.Join(s.Root, "work", "review-queue-admissions", q.AdmissionID+".json")
+		before, err := os.ReadFile(queuePath)
+		if err != nil {
+			t.Fatal(err)
+		}
+		historyPath := filepath.Join(s.Root, "work", "review-observations")
+		if err := os.RemoveAll(historyPath); err != nil {
+			t.Fatal(err)
+		}
+		if !retainResult {
+			if err := os.RemoveAll(filepath.Join(s.Root, "work", "review-observation-results")); err != nil {
+				t.Fatal(err)
+			}
+		}
+		if _, err := s.ReserveReviewObservation(p, session.SessionID, "reset", input, b.CapsuleID, b.GitHubSubjectID); err == nil {
+			t.Fatal("lost history reset sequence", retainResult)
+		}
+		request := ReviewAttemptRequest{SourceRequest: &source, SessionID: session.SessionID, Input: input, Generation: 1}
+		if claim, err := s.BeginReviewAttempt(p, request, b.CapsuleID, b.GitHubSubjectID); err == nil || claim.State != "REFUSED" {
+			t.Fatal("lost history reopened legacy path", claim, err)
+		}
+		if _, err := os.Lstat(historyPath); !os.IsNotExist(err) {
+			t.Fatal("missing history reconstructed", err)
+		}
+		after, err := os.ReadFile(queuePath)
+		if err != nil || string(before) != string(after) {
+			t.Fatal("surviving evidence changed", err)
+		}
+	}
+}
diff --git a/internal/organization/review_request_test.go b/internal/organization/review_request_test.go
index 52bec8bb..84f108ab 100644
--- a/internal/organization/review_request_test.go
+++ b/internal/organization/review_request_test.go
@@ -1,6 +1,7 @@
 package organization
 
 import (
+	"bytes"
 	"crypto/sha256"
 	"fmt"
 	"os"
@@ -12,6 +13,65 @@ import (
 	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
 )
 
+func TestReviewClaimExpiryAfterInitialAdmission(t *testing.T) {
+	for _, stage := range []string{"source", "claim", "existing"} {
+		t.Run(stage, func(t *testing.T) {
+			source := reviewSourceFixture()
+			expiry := time.Now().Add(2 * time.Second)
+			s, p, b, session, input := reviewWorkFixtureWithSource(t, expiry, &source, true)
+			request := ReviewAttemptRequest{SourceRequest: &source, SessionID: session.SessionID, Input: input, Generation: 1}
+			id, err := reviewAttemptID(input, 1)
+			if err != nil {
+				t.Fatal(err)
+			}
+			path := filepath.Join(s.Root, "work", "attempts", id+".json")
+			var original []byte
+			if stage == "existing" {
+				if claim, err := s.BeginReviewAttempt(p, request, b.CapsuleID, b.GitHubSubjectID); err != nil || claim.State != "CLAIMED" {
+					t.Fatal("initial claim fixture", claim, err)
+				}
+				original, err = os.ReadFile(path)
+				if err != nil {
+					t.Fatal(err)
+				}
+			}
+			reached := false
+			claim, err := s.beginReviewAttempt(p, request, b.CapsuleID, b.GitHubSubjectID, func(at string) {
+				if at == stage {
+					reached = true
+					time.Sleep(time.Until(expiry) + time.Millisecond)
+				}
+			})
+			if !reached || err == nil || claim.State != "REFUSED" || claim.Attempt.AttemptID != "" || claim.Receipt.Decision == "AUTHORIZED" {
+				t.Fatal("expired mid-admission binding authorized claim", reached, claim, err)
+			}
+			retained, readErr := os.ReadFile(path)
+			if stage == "existing" {
+				if readErr != nil || !bytes.Equal(retained, original) {
+					t.Fatal("refused replay changed original claim", readErr)
+				}
+			} else if !os.IsNotExist(readErr) {
+				t.Fatal("expired binding wrote claim", readErr)
+			}
+			digest, err := source.Digest()
+			if err != nil {
+				t.Fatal(err)
+			}
+			retained, readErr = os.ReadFile(filepath.Join(s.Root, "work", "review-requests", "request-"+strings.TrimPrefix(digest, "sha256:")+".json"))
+			if stage == "source" {
+				if !os.IsNotExist(readErr) {
+					t.Fatal("expired binding retained new source", readErr)
+				}
+			} else {
+				expected, err := canonical(source)
+				if err != nil || readErr != nil || !bytes.Equal(retained, expected) {
+					t.Fatal("expiry erased or changed already retained source", err, readErr)
+				}
+			}
+		})
+	}
+}
+
 func reviewSourceFixture() reviewartifact.Request {
 	i := reviewWorkInput()
 	i.PromptDigest = reviewartifact.RequestPromptDigest()
diff --git a/internal/reviewartifact/scheduling.go b/internal/reviewartifact/scheduling.go
new file mode 100644
index 00000000..085c7fdd
--- /dev/null
+++ b/internal/reviewartifact/scheduling.go
@@ -0,0 +1,34 @@
+package reviewartifact
+
+import (
+	"crypto/sha256"
+	"encoding/hex"
+	"encoding/json"
+)
+
+// SchedulingKey groups source revisions within one admitted review lane.
+// Callers must additionally scope storage and locks by organization/project.
+// This key establishes neither source order nor permission to supersede work;
+// only pre-dispatch queued work can be considered for coalescing. Input.Key
+// remains the identity for exact attempts, execution and publication evidence.
+func (i Input) SchedulingKey() (string, error) {
+	if err := i.Validate(); err != nil {
+		return "", err
+	}
+	// Policy, role, model and prompt changes form separate lanes. They must
+	// not cancel an independently required reviewer or silently weaken policy.
+	data, err := json.Marshal(struct {
+		Schema             string `json:"schema"`
+		Repository         string `json:"repository"`
+		PullRequest        int    `json:"pull_request"`
+		ReviewPolicyDigest string `json:"review_policy_digest"`
+		ReviewerRole       string `json:"reviewer_role"`
+		ModelID            string `json:"model_id"`
+		PromptDigest       string `json:"prompt_digest"`
+	}{"zeo.review-scheduling-key/v1", i.Repository, i.PullRequest, i.ReviewPolicyDigest, i.ReviewerRole, i.ModelID, i.PromptDigest})
+	if err != nil {
+		return "", err
+	}
+	sum := sha256.Sum256(data)
+	return hex.EncodeToString(sum[:]), nil
+}
diff --git a/internal/reviewartifact/scheduling_test.go b/internal/reviewartifact/scheduling_test.go
new file mode 100644
index 00000000..e233bea9
--- /dev/null
+++ b/internal/reviewartifact/scheduling_test.go
@@ -0,0 +1,57 @@
+package reviewartifact
+
+import (
+	"strings"
+	"testing"
+)
+
+func TestSchedulingLanePreservesIndependentReviewRequirements(t *testing.T) {
+	input := fixtureInput()
+	lane, err := input.SchedulingKey()
+	if err != nil {
+		t.Fatal(err)
+	}
+	exact, err := input.Key()
+	if err != nil || lane == exact {
+		t.Fatal("scheduling identity substituted for exact evidence", err)
+	}
+	for _, field := range []string{"head", "base", "repository", "pull", "policy", "role", "model", "prompt", "invalid-head"} {
+		t.Run(field, func(t *testing.T) {
+			changed := input
+			switch field {
+			case "head":
+				changed.HeadSHA = strings.Repeat("e", 40)
+			case "base":
+				changed.ComparisonBaseSHA = strings.Repeat("e", 40)
+			case "repository":
+				changed.Repository = "other/repository"
+			case "pull":
+				changed.PullRequest++
+			case "policy":
+				changed.ReviewPolicyDigest = "sha256:" + strings.Repeat("e", 64)
+			case "role":
+				changed.ReviewerRole = "security-reviewer"
+			case "model":
+				changed.ModelID = "other-model"
+			case "prompt":
+				changed.PromptDigest = "sha256:" + strings.Repeat("e", 64)
+			case "invalid-head":
+				changed.HeadSHA = "unobserved"
+			}
+			got, err := changed.SchedulingKey()
+			if field == "invalid-head" {
+				if err == nil || got != "" {
+					t.Fatal("invalid exact input entered scheduling lane")
+				}
+				return
+			}
+			if err != nil || (got == lane) != (field == "head" || field == "base") {
+				t.Fatal("incorrect coalescing boundary", got, err)
+			}
+			changedExact, err := changed.Key()
+			if err != nil || changedExact == exact {
+				t.Fatal("source or review requirement lost exact identity", err)
+			}
+		})
+	}
+}

```


## output.log

```text
Note: switching to 'e7f279dfd478b45f8c29fe7c895b01063931bd3f'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "e7f279dfd478b45f8c29fe7c895b01063931bd3f"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run "TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./internal/service -run TestReviewSource -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:29s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.015s
[verification:L10:29s] go: downloading modernc.org/sqlite v1.57.0
[verification:L11:29s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L12:29s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L13:30s] go: downloading github.com/google/uuid v1.6.0
[verification:L14:39s] go: downloading modernc.org/libc v1.74.4
[verification:L15:46s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L16:46s] go: downloading modernc.org/mathutil v1.7.1
[verification:L17:46s] go: downloading modernc.org/memory v1.11.0
[verification:L18:46s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L19:71s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	7.966s
[verification:L20:76s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	4.553s
[verification:L21:77s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	1.155s
[verification:L22:81s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.276s
[verification:L23:89s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	1.414s
[verification:L24:165s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	75.499s
[verification:L25:214s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	48.347s
[verification:L26:214s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L27:215s] go: downloading golang.org/x/text v0.14.0
[verification:L28:224s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.347s
[verification:L29:244s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	19.485s
[verification:L30:291s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	46.632s
[verification:L31:293s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.259s
[verification:L32:294s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.351s
[verification:L33:346s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	51.775s
[verification:L34:349s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.030s
[verification:L35:349s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.362s
[verification:L36:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	85.593s
[verification:L37:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.149s
[verification:L38:434s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.507s
[verification:L39:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.033s
[verification:L40:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	14.261s
[verification:L41:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	8.465s
[verification:L42:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.040s
[verification:L43:434s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	49.514s
[verification:L44:505s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	72.449s
[verification:L45:505s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.103s
[verification:L46:539s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	102.001s
[verification:L47:549s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L48:565s] project registry valid
[verification:L49:565s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L50:565s]   zeo-app: PLANNED (verify-app)
[verification:L51:565s] [34mRunning Go Unit 1 gate...(B[m
[verification:L52:611s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.192s
[verification:L53:611s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.013s
[verification:L54:611s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.021s
[verification:L55:611s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.017s
[verification:L56:611s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L57:611s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L58:611s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L59:611s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.056s
[verification:L60:611s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L61:611s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.017s
[verification:L62:611s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L63:611s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.017s
[verification:L64:611s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L65:611s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.333s
[verification:L66:611s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.344s
[verification:L67:611s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.156s
[verification:L68:611s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.560s
[verification:L69:611s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.030s
[verification:L70:611s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.125s
[verification:L71:611s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.046s
[verification:L72:612s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.368s
[verification:L73:617s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.847s
[verification:L74:617s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.010s
[verification:L75:617s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.008s
[verification:L76:617s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.597s
[verification:L77:617s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L78:656s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	38.444s
[verification:L79:656s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	3.015s
[verification:L80:656s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.041s
[verification:L81:656s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.009s
[verification:L82:656s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.030s
[verification:L83:656s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.107s
[verification:L84:656s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.708s
[verification:L85:656s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.129s
[verification:L86:656s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	10.811s
[verification:L87:656s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.611s
[verification:L88:657s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.037s
[verification:L89:657s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.012s
[verification:L90:658s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.012s
[verification:L91:661s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.946s
[verification:L92:661s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.019s
[verification:L93:661s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.123s
[verification:L94:662s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.011s
[verification:L95:722s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	60.843s
[verification:L96:722s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.565s
[verification:L97:722s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.030s
[verification:L98:722s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.307s
[verification:L99:722s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.009s
[verification:L100:722s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	45.819s
[verification:L101:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	123.689s
[verification:L102:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.971s
[verification:L103:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.661s
[verification:L104:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.224s
[verification:L105:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.944s
[verification:L106:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.097s
[verification:L107:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	48.323s
[verification:L108:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.013s
[verification:L109:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.406s
[verification:L110:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.021s
[verification:L111:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.034s
[verification:L112:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.088s
[verification:L113:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.067s
[verification:L114:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.007s
[verification:L115:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.016s
[verification:L116:846s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L117:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.012s
[verification:L118:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.482s
[verification:L119:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.006s
[verification:L120:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.681s
[verification:L121:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.068s
[verification:L122:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.201s
[verification:L123:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.043s
[verification:L124:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.324s
[verification:L125:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.352s
[verification:L126:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.110s
[verification:L127:905s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	71.253s
[verification:L128:905s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.119s
[verification:L129:905s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.755s
[verification:L130:905s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.023s
[verification:L131:905s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.866s
[verification:L132:905s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.073s
[verification:L133:905s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.084s
[verification:L134:905s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	17.847s
[verification:L135:905s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.461s
[verification:L136:906s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.209s
[verification:L137:978s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	72.730s
[verification:L138:978s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.196s
[verification:L139:978s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.916s
[verification:L140:978s] [32m=== make verify-go GREEN ===(B[m
[verification:L141:978s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L142:978s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L143:978s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L144:978s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L145:978s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L146:978s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L147:978s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L148:978s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L149:978s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L150:978s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L151:978s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L152:978s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L153:978s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L154:978s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L155:978s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L156:978s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L157:978s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L158:978s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L159:978s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L160:978s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L161:978s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L162:978s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
[verification:L163:978s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
[verification:L164:978s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L165:978s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L166:978s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L167:978s] ADVISORY /woodpecker/src/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
[verification:L168:978s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L169:978s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L170:978s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L171:978s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L172:978s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L173:978s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L174:978s] ADVISORY /woodpecker/src/internal/organization/ruling_finalization_process_test.go:132: self-scoped signal; verify child-test guard
[verification:L175:978s] ADVISORY /woodpecker/src/internal/organization/ruling_observation_process_test.go:185: self-scoped signal; verify child-test guard
[verification:L176:978s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L177:978s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L178:978s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L179:978s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
[verification:L180:978s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L181:978s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L182:978s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L183:978s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L184:978s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L185:978s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L186:978s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L187:978s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L188:978s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L189:978s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L190:978s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L191:978s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L192:978s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L193:978s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L194:978s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L195:978s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L196:978s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L197:978s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L198:978s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L199:978s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L200:978s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L201:978s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L202:978s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L203:978s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L204:978s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L205:978s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L206:978s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L207:978s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L208:978s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L209:978s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L210:978s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L211:978s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L212:978s] 
[verification:L213:978s] [32m=== make verify GREEN (registry + active projects) ===(B[m


```
