# Bounded SOW snapshots and large managed-socket record qualification

This prepares runtime changes for [org issue #717](https://github.com/rodriveracom/org-zeroemployeeorg/issues/717) and [#719](https://github.com/rodriveracom/org-zeroemployeeorg/issues/719). Both retain implementation and operational work; this remains a draft review checkpoint.

The review path binds admitted source, policy, model and prompt identities to execution ownership, retained findings and organization-journal delivery. Informational GitHub publication uses immutable intent, bounded durable attempts and independent readback. Unknown responses reconcile without repeating a POST or model invocation. Canonical service/effect tests cover restart, accepted-write/lost-reply recovery, unchanged findings, authentication holds and changed-outbox refusal. Findings and publication receipts confer no approval, merge authority or CI success.

Worker changes add generation-bound custody and transport evidence, supervised scheduling hold/drain behavior, and retained ownership when outcomes remain unknown. Version 2 release atomically renames the owner into a generation-specific retired record without overwriting a destination. Explicit finalization can recover from that exact retained owner under the storage reservation without repeating fencing or deleting another owner. Replay preserves timestamps and observation identity; legacy v1 custody is not implicitly migrated.

The context ledger validates scope before IO, serializes writers across processes and verifies records against filenames, scope and exact source links. Immutable writes cannot overwrite history. Summaries require complete source intervals; cursors refuse regression or conflicting replay. Corrupt or aliased evidence is refused with bounded records and inventories.

The work ledger appends attributed, immutable SOW records using schema revision 17 and existing SOW/corpus validators. A packet grant binds lane and verbs. Durable operation intent precedes Git changes; exact retry reconciles the original record and deterministic commit. Private-index Git operations and compare-and-swap refs preserve unrelated staged work and moved refs. Hooks, filters, signing, ambient identity, transport and lazy fetch are excluded. Independently admitted seat processes produce ordered records; fresh local clones retain history offline. Private pinned startup configuration validates every mapping before installation and pins the Git executable before every command.

Six fixed SOW socket verbs require a kernel-authenticated peer in the current managed provider process tree, canonical endpoint/run custody, exact session binding and packet admission. The runtime supplies attribution and lineage, rechecks authority after contention, and retains unknown operation intent. A managed protocol-helper fixture exercises writes, replay, unrelated-parent/foreign-lane refusal and offline clone reads.

Read routes now expose chain/since metadata pages and exact document chunks capped at 256 KiB, with encoded results capped at 512 KiB. Snapshot cursors and complete-history validation prevent changed or corrupt history from yielding partial success. Canonical current reader admission permits cross-lane/project reads within the admitted organization record repository and refuses foreign custody or repositories. Before disclosure, the runtime durably records reader/target identity, snapshot, method, exact request/result hashes and result size in a private audit. No raw document body is copied into that audit. Audit failure refuses the response. Every read attempt has a separate audit ID; the audit does not claim successful socket delivery.

The actual managed-helper socket fixture verifies summaries, document bytes equal to a fresh clone, cross-lane allowed-and-logged behavior, foreign-organization refusal, and refusal when the audit directory is unsafe. The actual socket fixture also reconstructs an approximately 870 KiB Unicode record in four bounded chunks and compares it with a fresh clone; it asserts that the complete record JSON would exceed one frame. Since-query pagination resumes the same snapshot, and an unrelated same-UID parent is refused on reads. Locator misuse and corrupt unreturned history are tested at the storage API. Ruling relationships select a unique highest SOW revision; ambiguous tips and foreign-project receipts refuse. Scoped runtime observations and a prepared native project-status sheet cover part of the visibility work.

SOW command snapshots now retain original charter prose and the current machine event, with earlier events available through immutable predecessor records. A closed, hash-checked marker identifies only the exact prior runtime event suffix. Legacy unmarked prose is preserved in full. Codec validation refuses changed or malformed markers. Regression coverage writes six long reasons, bounds current snapshot size, and verifies every historical reason remains readable. This removes copied-event accumulation; it does not bound a growing claim list or implement distillation.

An existing asynchronous-provider fixture could expire its 100 ms command during store setup, before dispatch, and incorrectly report zero injections as a duplicate-injection failure. It now holds lifecycle time until the provider has entered the stalled call and its real call deadline has elapsed, then advances lifecycle time. The one-injection, responsiveness, inspection and independent-seat assertions remain. Production provider logic is unchanged.

Validation: exact head `7341fc2293d65533b16618cb90afb90912ac372f`, base `9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b`, PASSED five repetitions of the corrected provider-stall regression, focused large-record managed-socket integration, 13 targeted race packages, six Darwin arm64 test compilation checks and full `make verify` on the explicitly delegated existing zeoci venue. Signed request `3f6c723d47640210a976505385d8153bdeae206b912975fc351b37208ae32451`; required plan digest `00ef3a0e73095a3f2c628138463b9d5302abc1d778a5cd62de8fe476528d3a94`. Source/log hashes and post-run clock/custody checks verified. The earlier failed provider-fixture receipt/log are retained separately. Publication is receipt-bound with independent GitHub readback.

Remaining: mixed event kinds/verbs and role-specific ruling policy, lane/blocked/ruling/project projections, mirrors, distillation, reusable indexes and broader #717/#719 acceptance work. Every read still rebuilds its derived lane index; claim lists and original prose remain subject to record bounds. No store is installed or configured by default. Native macOS/window execution, power-loss recovery, live C1 recovery and act9 remain separate. The managed helper is not a paid model/provider. Runtime UID/platform libraries remain trusted. Claimed checks are data, not execution authority. No live charter, controller/worker activation, credential or live owner operation is included. Both issues remain incomplete.

Implementation and limits: `docs/work-ledger-runtime.md`, `docs/ci-review-reliability-20260921.md`, `docs/worker-custody-recovery-717.md`, `docs/operator-review-reconciliation-719.md`, `internal/workledger`, `internal/service/work_ledger*.go`, `internal/lifecycle/provider_peer.go`, `internal/organization/work_ledger*.go`.

Exact-head signed qualification and receipt-bound publication completed. Independent GitHub ref and PR-body readbacks matched. GitHub Woodpecker pipeline69 was PENDING at readback, separate from the passed zeoci gate; preceding pipeline68 independently confirmed SUCCESS.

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
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/service -run TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-7341fc22-v1",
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
{"schema":"zeo.ci-request/v1","id":"3f6c723d47640210a976505385d8153bdeae206b912975fc351b37208ae32451","plan_id":"ci-review-7341fc22-v1","plan_digest":"00ef3a0e73095a3f2c628138463b9d5302abc1d778a5cd62de8fe476528d3a94","repository":"rodriveracom/zero-employee","head_sha":"7341fc2293d65533b16618cb90afb90912ac372f","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"221aedad147413050add77392591d75793fd3f1424e3ebee48ecf84b2e07910f","generation":"ledgerbounded1","created_at":"2026-09-21T17:25:39.3637Z"}

```

## receipt.json

```text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"3f6c723d47640210a976505385d8153bdeae206b912975fc351b37208ae32451","plan_id":"ci-review-7341fc22-v1","plan_digest":"00ef3a0e73095a3f2c628138463b9d5302abc1d778a5cd62de8fe476528d3a94","repository":"rodriveracom/zero-employee","head_sha":"7341fc2293d65533b16618cb90afb90912ac372f","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"221aedad147413050add77392591d75793fd3f1424e3ebee48ecf84b2e07910f","generation":"ledgerbounded1","created_at":"2026-09-21T17:25:39.3637Z"},"plan_digest":"00ef3a0e73095a3f2c628138463b9d5302abc1d778a5cd62de8fe476528d3a94","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-21T17:25:50.676243Z","completed_at":"2026-09-21T17:34:18.669695Z","log_digest":"ca32963c16a04b11ecb392dd37def5cb4ecd60d3c7c6dc8807d34f7383020155","log_bytes":24502,"signature":"pVpcqncIXgLyTtyn64B7Q96p4xlVmewUGI9Q595tM0d14luLEtDjbsfs09h5KmJn02WUQkIgKnvtVgx3gV01DQ=="}

```

## preflight.txt

```text
Mon Sep 21 17:25:39 UTC 2026
Filesystem     1K-blocks     Used Available Use% Mounted on
/dev/root       19221248 17889420   1315444  94% /
/dev/vdb1       40971488 15176696  23681360  40% /var/lib/docker
CapPrm: 000001fffdffffff
CapEff: 000001fffdffffff
CapBnd: 000001fffdffffff
synchronized-no-containers-no-CAP_SYS_TIME

```

## host-capacity.txt

```text
Filesystem   1024-blocks      Used Available Capacity iused    ifree %iused  Mounted on
/dev/disk3s5   482797652 455304536   3869176   100% 3891297 38691760    9%   /System/Volumes/Data

```

## clock-after.txt

```text
Mon Sep 21 17:34:45 UTC 2026
CapPrm: 000001fffdffffff
CapEff: 000001fffdffffff
CapBnd: 000001fffdffffff
synchronized-no-containers-no-CAP_SYS_TIME

```

## source-publication.json

```text
{"receipt_digest":"sha256:2b80d61231f33773ab50a557cd42f16ef3f0d52cbef38c887f8e25a6470e0ddf","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"3f6c723d47640210a976505385d8153bdeae206b912975fc351b37208ae32451","sha":"7341fc2293d65533b16618cb90afb90912ac372f","state":"PUBLISHED"}

```

## published-ref.json

```text
{"ref":"refs/heads/principal/ci-review-reliability-20260921","node_id":"REF_kwDOTyiKvdoAM3JlZnMvaGVhZHMvcHJpbmNpcGFsL2NpLXJldmlldy1yZWxpYWJpbGl0eS0yMDI2MDkyMQ","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/ci-review-reliability-20260921","object":{"sha":"7341fc2293d65533b16618cb90afb90912ac372f","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/7341fc2293d65533b16618cb90afb90912ac372f"}}
```

## github-status.json

```text
{"state":"pending","statuses":[{"url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/7341fc2293d65533b16618cb90afb90912ac372f","avatar_url":"https://avatars.githubusercontent.com/oa/3856991?v=4","id":54602277759,"node_id":"SC_kwDOTyiKvc8AAAAMtoyjfw","state":"pending","description":"Pipeline is running","target_url":"https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/69/1","context":"ci/woodpecker/pr/runtime-go-v1","created_at":"2026-09-21T17:35:35Z","updated_at":"2026-09-21T17:35:35Z"}],"sha":"7341fc2293d65533b16618cb90afb90912ac372f","total_count":1,"repository":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments"},"commit_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/7341fc2293d65533b16618cb90afb90912ac372f","url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/7341fc2293d65533b16618cb90afb90912ac372f/status"}
```

## previous-github-status.json

```text
{"state":"success","statuses":[{"url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/dc5eda7a7c3da33e94f408b0e102f4ff8912915f","avatar_url":"https://avatars.githubusercontent.com/oa/3856991?v=4","id":54601246158,"node_id":"SC_kwDOTyiKvc8AAAAMtnzlzg","state":"success","description":"Pipeline was successful","target_url":"https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/68/1","context":"ci/woodpecker/pr/runtime-go-v1","created_at":"2026-09-21T17:22:24Z","updated_at":"2026-09-21T17:22:24Z"}],"sha":"dc5eda7a7c3da33e94f408b0e102f4ff8912915f","total_count":1,"repository":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments"},"commit_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/dc5eda7a7c3da33e94f408b0e102f4ff8912915f","url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/dc5eda7a7c3da33e94f408b0e102f4ff8912915f/status"}
```

## failed-provider-receipt.json

```text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"5a40223766cbece4a3c0d03777b37fb952e5681d9bd8b8cf3b2db07d4ed9677a","plan_id":"ci-review-6cfa02ad-v1","plan_digest":"cfa2ee852454858ed0a4b01c539f1c42e9a7eb5bb73a11f96615217551896ad9","repository":"rodriveracom/zero-employee","head_sha":"6cfa02ad2f998b043b16615195ba7598bf1038e4","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"51dc10e43ab710dbd602abae9ae333f7b1d5a9ffa8b03042c6441ee8f6a1ca32","generation":"ledgerlarge1","created_at":"2026-09-21T17:19:18.111225Z"},"plan_digest":"cfa2ee852454858ed0a4b01c539f1c42e9a7eb5bb73a11f96615217551896ad9","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"FAILED","exit_code":1,"started_at":"2026-09-21T17:19:34.662204Z","completed_at":"2026-09-21T17:22:23.866272Z","log_digest":"1cec032a51968587b30749e70458dc78955efa32407ffa7bdfb079f12769ee1a","log_bytes":5181,"signature":"h1/nhyhqTcaRYjM9MaZ8L5QuFf6PJ3yTgy87paDImCW+VjO5LRQGBPTqDkqG8BJjaI8mEDwNuzg9zeeMtRF2Dw=="}

```

## failed-provider.log

```text
Note: switching to '6cfa02ad2f998b043b16615195ba7598bf1038e4'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "6cfa02ad2f998b043b16615195ba7598bf1038e4"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/service -run TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading modernc.org/sqlite v1.57.0
[verification:L10:4s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L11:4s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:6s] go: downloading github.com/google/uuid v1.6.0
[verification:L13:16s] go: downloading modernc.org/libc v1.74.4
[verification:L14:23s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L15:23s] go: downloading modernc.org/mathutil v1.7.1
[verification:L16:23s] go: downloading modernc.org/memory v1.11.0
[verification:L17:23s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L18:56s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	4.952s
[verification:L19:56s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L20:56s] go: downloading golang.org/x/text v0.14.0
[verification:L21:61s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.023s
[verification:L22:61s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.388s
[verification:L23:75s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	14.132s
[verification:L24:75s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.151s
[verification:L25:75s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.382s
[verification:L26:75s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.025s
[verification:L27:83s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	11.723s
[verification:L28:86s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	8.175s
[verification:L29:86s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.037s
[verification:L30:108s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	23.078s
[verification:L31:167s] --- FAIL: TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection (0.60s)
[verification:L32:167s]     provider_operations_test.go:81: duplicate injection 0
[verification:L33:167s] FAIL
[verification:L34:167s] FAIL	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	78.724s
[verification:L35:167s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.138s
[verification:L36:167s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	48.863s
[verification:L37:167s] FAIL
uuid=01M32FNWCCZ0F4XHB09G73S9XN: exit code 1

{"level":"fatal","error":"uuid=01M32FNWCCZ0F4XHB09G73S9XN: exit code 1","time":"2026-09-21T18:22:23+01:00","message":"error running cli"}

```

## verified-full-gate.log

```text
Note: switching to '7341fc2293d65533b16618cb90afb90912ac372f'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "7341fc2293d65533b16618cb90afb90912ac372f"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/service -run TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading modernc.org/sqlite v1.57.0
[verification:L10:0s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L11:0s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:1s] go: downloading github.com/google/uuid v1.6.0
[verification:L13:5s] go: downloading modernc.org/libc v1.74.4
[verification:L14:8s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L15:8s] go: downloading modernc.org/mathutil v1.7.1
[verification:L16:8s] go: downloading modernc.org/memory v1.11.0
[verification:L17:8s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L18:36s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	2.186s
[verification:L19:49s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	4.864s
[verification:L20:49s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L21:49s] go: downloading golang.org/x/text v0.14.0
[verification:L22:53s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.025s
[verification:L23:53s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.376s
[verification:L24:69s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	15.071s
[verification:L25:69s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.126s
[verification:L26:69s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.368s
[verification:L27:69s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.026s
[verification:L28:74s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.548s
[verification:L29:78s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.550s
[verification:L30:78s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.035s
[verification:L31:99s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	22.924s
[verification:L32:151s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	72.019s
[verification:L33:151s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.103s
[verification:L34:151s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	42.249s
[verification:L35:161s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L36:175s] project registry valid
[verification:L37:175s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L38:175s]   zeo-app: PLANNED (verify-app)
[verification:L39:175s] [34mRunning Go Unit 1 gate...(B[m
[verification:L40:222s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.240s
[verification:L41:222s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.013s
[verification:L42:222s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.023s
[verification:L43:222s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.021s
[verification:L44:222s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L45:222s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L46:222s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L47:222s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.053s
[verification:L48:222s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L49:222s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.021s
[verification:L50:222s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L51:222s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.016s
[verification:L52:222s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L53:222s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.335s
[verification:L54:222s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.342s
[verification:L55:222s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.198s
[verification:L56:222s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.549s
[verification:L57:222s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.028s
[verification:L58:222s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.185s
[verification:L59:222s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.035s
[verification:L60:223s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.356s
[verification:L61:228s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.825s
[verification:L62:228s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.007s
[verification:L63:228s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.007s
[verification:L64:228s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.638s
[verification:L65:228s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L66:268s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	39.544s
[verification:L67:268s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	3.140s
[verification:L68:268s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.031s
[verification:L69:268s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.019s
[verification:L70:268s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	5.977s
[verification:L71:268s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.227s
[verification:L72:268s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.682s
[verification:L73:268s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.341s
[verification:L74:268s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	11.439s
[verification:L75:268s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	8.078s
[verification:L76:269s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.043s
[verification:L77:269s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.013s
[verification:L78:270s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.014s
[verification:L79:273s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	3.114s
[verification:L80:273s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.021s
[verification:L81:273s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.108s
[verification:L82:274s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.005s
[verification:L83:337s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	64.187s
[verification:L84:337s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.055s
[verification:L85:337s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.033s
[verification:L86:337s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	2.267s
[verification:L87:337s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.008s
[verification:L88:342s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	51.139s
[verification:L89:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	136.256s
[verification:L90:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	4.148s
[verification:L91:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	3.237s
[verification:L92:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.279s
[verification:L93:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.993s
[verification:L94:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.103s
[verification:L95:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	22.903s
[verification:L96:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.015s
[verification:L97:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.448s
[verification:L98:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.020s
[verification:L99:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.035s
[verification:L100:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.102s
[verification:L101:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.086s
[verification:L102:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.008s
[verification:L103:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.032s
[verification:L104:474s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L105:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.010s
[verification:L106:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	2.037s
[verification:L107:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.006s
[verification:L108:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.716s
[verification:L109:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.073s
[verification:L110:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.219s
[verification:L111:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.042s
[verification:L112:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.661s
[verification:L113:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.396s
[verification:L114:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.444s
[verification:L115:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	16.042s
[verification:L116:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.126s
[verification:L117:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.797s
[verification:L118:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.023s
[verification:L119:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.824s
[verification:L120:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.294s
[verification:L121:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.180s
[verification:L122:488s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	25.217s
[verification:L123:488s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	9.148s
[verification:L124:504s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.641s
[verification:L125:504s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	13.406s
[verification:L126:504s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.151s
[verification:L127:505s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.832s
[verification:L128:505s] [32m=== make verify-go GREEN ===(B[m
[verification:L129:506s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L130:506s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L131:506s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L132:506s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L133:506s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L134:506s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L135:506s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L136:506s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L137:506s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L138:506s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L139:506s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L140:506s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L141:506s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L142:506s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L143:506s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L144:506s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L145:506s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L146:506s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L147:506s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L148:506s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L149:506s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L150:506s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
[verification:L151:506s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
[verification:L152:506s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L153:506s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L154:506s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L155:506s] ADVISORY /woodpecker/src/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
[verification:L156:506s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L157:506s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L158:506s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L159:506s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L160:506s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L161:506s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L162:506s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L163:506s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L164:506s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L165:506s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
[verification:L166:506s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L167:506s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L168:506s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L169:506s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L170:506s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L171:506s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L172:506s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L173:506s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L174:506s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L175:506s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L176:506s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L177:506s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L178:506s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L179:506s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L180:506s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L181:506s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L182:506s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L183:506s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L184:506s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L185:506s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L186:506s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L187:506s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L188:506s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L189:506s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L190:506s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L191:506s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L192:506s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L193:506s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L194:506s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L195:506s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L196:506s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L197:506s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L198:506s] 
[verification:L199:506s] [32m=== make verify GREEN (registry + active projects) ===(B[m


```

## source-delta.diff

```text
diff --git a/internal/lifecycle/provider_operations_test.go b/internal/lifecycle/provider_operations_test.go
index 6ca6d302..be37b3d6 100644
--- a/internal/lifecycle/provider_operations_test.go
+++ b/internal/lifecycle/provider_operations_test.go
@@ -48,6 +48,12 @@ func TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection(t *testing.T) {
 	d := &stalledSeatDriver{blocked: a.EndpointID, release: make(chan struct{}), calls: map[string]int{}, commands: map[string]LifecycleCommand{}}
 	defer close(d.release)
 	c := &Controller{Store: store, AsyncProviderCalls: true, ProviderCallBudget: 10 * time.Millisecond, Bindings: &fakeBindingVerifier{}, Drivers: map[Provider]Driver{ProviderClaude: d}}
+	// Hold lifecycle time until the provider has actually entered its stalled
+	// call. Setup/fsync under race instrumentation can exceed the command's
+	// short lease; expiry before dispatch does not exercise a stalled provider.
+	var clockMu sync.Mutex
+	clockNow := now
+	c.Now = func() time.Time { clockMu.Lock(); defer clockMu.Unlock(); return clockNow }
 	first := NewCommand(a, CommandStatusProbe, "operator", "blocked", now)
 	first.ExpiresAt = now.Add(100 * time.Millisecond)
 	first.AckDueAt = now.Add(50 * time.Millisecond)
@@ -60,6 +66,14 @@ func TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection(t *testing.T) {
 	}
 	deadline := time.Now().Add(2 * time.Second)
 	for time.Now().Before(deadline) {
+		d.mu.Lock()
+		entered := d.calls[a.EndpointID] != 0
+		d.mu.Unlock()
+		if entered && c.providerResponsiveness(a.EndpointID) == "CALL_DEADLINE_EXCEEDED_STOP_UNVERIFIED" {
+			clockMu.Lock()
+			clockNow = now.Add(200 * time.Millisecond)
+			clockMu.Unlock()
+		}
 		start := time.Now()
 		if err = c.Tick(context.Background()); err != nil {
 			t.Fatal(err)
diff --git a/internal/service/work_ledger_socket_test.go b/internal/service/work_ledger_socket_test.go
index 1f7078a7..372ced75 100644
--- a/internal/service/work_ledger_socket_test.go
+++ b/internal/service/work_ledger_socket_test.go
@@ -12,6 +12,7 @@ import (
 	"testing"
 	"time"
 
+	"github.com/zeroemployeeorg/zero-employee/internal/authoring"
 	"github.com/zeroemployeeorg/zero-employee/internal/domain"
 	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
 	"github.com/zeroemployeeorg/zero-employee/internal/organization"
@@ -22,11 +23,13 @@ type ledgerSocketFixture struct {
 	Socket, Result string
 	AuditDirectory string
 	Input          workLedgerRequest
+	LargeScope     workledger.Scope
 }
 type ledgerSocketOutcome struct {
-	Replies []ResponseEnvelope
-	Reads   []ResponseEnvelope
-	Error   string
+	Replies       []ResponseEnvelope
+	Reads         []ResponseEnvelope
+	Error         string
+	LargeDocument []byte
 }
 
 func TestLedgerSocketProviderHelper(t *testing.T) {
@@ -77,6 +80,10 @@ func TestLedgerSocketProviderHelper(t *testing.T) {
 			if err != nil {
 				result.Error = err.Error()
 			}
+			wire, err := json.Marshal(reply)
+			if err != nil || len(wire) > MaxFrameSize {
+				t.Fatal("unbounded read response", err)
+			}
 			result.Reads = append(result.Reads, reply)
 			return reply
 		}
@@ -98,6 +105,43 @@ func TestLedgerSocketProviderHelper(t *testing.T) {
 		if err := os.Chmod(fixture.AuditDirectory, 0700); err != nil {
 			t.Fatal(err)
 		}
+		since := read("since", fixture.Input.Scope, workledger.ChainQuery{Limit: 1, Since: receipt.RecordDigest})
+		data, _ = json.Marshal(since.Result)
+		var delta workledger.SummaryPage
+		if json.Unmarshal(data, &delta) != nil || len(delta.Records) != 1 || delta.Next == nil {
+			t.Fatal("missing delta cursor")
+		}
+		resumed := read("since", fixture.Input.Scope, workledger.ChainQuery{Limit: 1, Cursor: delta.Next})
+		data, _ = json.Marshal(resumed.Result)
+		var tail workledger.SummaryPage
+		if json.Unmarshal(data, &tail) != nil || len(tail.Records) != 1 || tail.Next != nil || tail.Commit != delta.Commit || tail.Records[0].Envelope.Sequence != delta.Records[0].Envelope.Sequence+1 {
+			t.Fatal("delta snapshot failed to resume")
+		}
+		large := read("chain", fixture.LargeScope, workledger.ChainQuery{Limit: 1})
+		data, _ = json.Marshal(large.Result)
+		var summary workledger.SummaryPage
+		if json.Unmarshal(data, &summary) != nil || len(summary.Records) != 1 {
+			t.Fatal("large record summary missing")
+		}
+		for offset, count := 0, 0; ; count++ {
+			if count >= 8 {
+				t.Fatal("chunk cursor failed to finish")
+			}
+			reply := read("document", fixture.LargeScope, workledger.DocumentQuery{Commit: summary.Commit, Digest: summary.Records[0].Digest, Offset: offset, Limit: workledger.MaxChunkBytes})
+			data, _ = json.Marshal(reply.Result)
+			var chunk workledger.DocumentChunk
+			if json.Unmarshal(data, &chunk) != nil || len(chunk.Data) == 0 || chunk.Offset != offset || chunk.Total != summary.Records[0].Bytes || chunk.Digest != summary.Records[0].Digest {
+				t.Fatal("chunk identity changed")
+			}
+			result.LargeDocument = append(result.LargeDocument, chunk.Data...)
+			if chunk.NextOffset == nil {
+				break
+			}
+			if *chunk.NextOffset != offset+len(chunk.Data) {
+				t.Fatal("chunk gap")
+			}
+			offset = *chunk.NextOffset
+		}
 	}
 	encoded, _ := json.Marshal(result)
 	if err := os.WriteFile(fixture.Result, encoded, 0600); err != nil {
@@ -193,6 +237,21 @@ func TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline(t *testing.
 	if err := c.loadWorkLedgerStores(context.Background()); err != nil {
 		t.Fatal("reviewed ledger store configuration refused", err)
 	}
+	// Seed a large committed record through the trusted local writer. This is
+	// fixture setup, not a claim that a single socket write accepts a large body.
+	largeScope := scope
+	largeScope.Stream = "large-record"
+	fm, err := authoring.BuildFrontmatter(recordRoot, authoring.SOWSpec{Project: largeScope.Project, Stream: largeScope.Stream, Title: "Large offline record", Status: "DESIGN", Lifecycle: "DESIGN-MEMO", DoneWhen: "Exact bytes survive bounded socket reads.", RequestedBy: "fixture", WorkRepo: largeScope.WorkRepository, SOWRepo: largeScope.RecordRepository, Today: now, Extra: map[string]any{"rev": 1, "supersedes": "none"}}, 1)
+	if err != nil {
+		t.Fatal(err)
+	}
+	largeSource, err := authoring.RenderSOW(fm, "# Large record\n"+strings.Repeat("é<", 290000)+"\n")
+	if err != nil {
+		t.Fatal(err)
+	}
+	if _, err := c.WorkLedgerStores[scope.Organization].AppendSOW(context.Background(), largeScope, "principal", workledger.SOWOperation{ID: "large-fixture", Kind: "charter", Payload: []byte("large-fixture")}, func(*workledger.Record) ([]byte, error) { return largeSource, nil }); err != nil {
+		t.Fatal(err)
+	}
 	api := NewAPIServer(root, c.handle)
 	if err := api.Listen(); err != nil {
 		t.Fatal(err)
@@ -203,7 +262,7 @@ func TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline(t *testing.
 	served := make(chan error, 1)
 	go func() { served <- api.Serve(ctx) }()
 	defer func() { cancel(); api.Close(); <-served }()
-	fixture := ledgerSocketFixture{Socket: api.SocketPath(), Result: filepath.Join(root, "result.json"), AuditDirectory: filepath.Join(recordRoot, ".git", "zeo-work-ledger", "reads"), Input: workLedgerRequest{EndpointID: ep.EndpointID, SessionID: session.SessionID, Scope: scope}}
+	fixture := ledgerSocketFixture{Socket: api.SocketPath(), Result: filepath.Join(root, "result.json"), AuditDirectory: filepath.Join(recordRoot, ".git", "zeo-work-ledger", "reads"), Input: workLedgerRequest{EndpointID: ep.EndpointID, SessionID: session.SessionID, Scope: scope}, LargeScope: largeScope}
 	encoded, _ := json.Marshal(fixture)
 	fixturePath := filepath.Join(root, "fixture.json")
 	if err := os.WriteFile(fixturePath, encoded, 0600); err != nil {
@@ -223,6 +282,11 @@ func TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline(t *testing.
 	if err != nil || denied.Error == nil {
 		t.Fatal("unrelated parent admitted", denied, err)
 	}
+	readParams, _ := json.Marshal(workLedgerReadRequest{EndpointID: ep.EndpointID, SessionID: session.SessionID, Scope: scope, Query: json.RawMessage(`{"limit":1}`)})
+	denied, err = Call(ctx, api.SocketPath(), RequestEnvelope{APIVersion: 1, RequestID: "foreign-parent-read", Method: "ledger.chain", Params: readParams})
+	if err != nil || denied.Error == nil {
+		t.Fatal("unrelated parent read admitted", denied, err)
+	}
 	command := lifecycle.NewCommand(ep, lifecycle.CommandStatusProbe, "fixture", "Start socket fixture", now)
 	if _, err := driver.Inject(ctx, ep, command, "Start socket fixture"); err != nil {
 		t.Fatal(err)
@@ -250,16 +314,16 @@ func TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline(t *testing.
 	if !reflect.DeepEqual(outcome.Replies[0].Result, outcome.Replies[1].Result) {
 		t.Fatal("socket replay changed receipt")
 	}
-	if len(outcome.Reads) != 5 {
+	if len(outcome.Reads) != 12 {
 		t.Fatalf("missing socket reads: %+v", outcome)
 	}
 	for i, r := range outcome.Reads {
-		if (r.Error != nil) != (i >= 3) {
+		if (r.Error != nil) != (i == 3 || i == 4) {
 			t.Fatalf("read %d: %+v", i, r)
 		}
 	}
 	audits, err := filepath.Glob(filepath.Join(recordRoot, ".git", "zeo-work-ledger", "reads", "*", "*.json"))
-	if err != nil || len(audits) != 3 {
+	if err != nil || len(audits) != 10 {
 		t.Fatalf("unaudited disclosure: %v %v", audits, err)
 	}
 	crossLane := false
@@ -298,4 +362,12 @@ func TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline(t *testing.
 	if json.Unmarshal(encoded, &chunk) != nil || !reflect.DeepEqual(chunk.Data, page.Records[0].Document) || chunk.Digest != page.Records[0].Digest {
 		t.Fatal("socket document differs from offline clone")
 	}
+	largePage, err := offline.QueryChain(ctx, largeScope, workledger.ChainQuery{Limit: 1})
+	if err != nil || len(largePage.Records) != 1 || !reflect.DeepEqual(outcome.LargeDocument, largePage.Records[0].Document) {
+		t.Fatal("large socket document differs from offline clone", err)
+	}
+	whole, err := json.Marshal(largePage.Records[0])
+	if err != nil || len(whole) <= MaxFrameSize {
+		t.Fatal("fixture did not exceed one response frame", err)
+	}
 }
diff --git a/internal/workledger/command.go b/internal/workledger/command.go
index 112faa90..b0b06ea5 100644
--- a/internal/workledger/command.go
+++ b/internal/workledger/command.go
@@ -189,9 +189,48 @@ func (s *GitStore) AppendGuardedCommand(ctx context.Context, scope Scope, seat,
 			Verb   string          `json:"verb"`
 			Params json.RawMessage `json:"params"`
 		}{verb, payload})
-		body = append(body, []byte("\n\nRuntime ledger event:\n\n    ")...)
-		body = append(body, event...)
-		body = append(body, '\n')
+		body, err = replaceCommandEvent(fields, body, event)
+		if err != nil {
+			return nil, err
+		}
 		return corpus.RenderFrontmatter(fields, body)
 	}, guard)
 }
+
+const commandBodyField = "work_ledger_event_body"
+
+type commandBodyBoundary struct {
+	PrefixBytes  int    `json:"prefix_bytes"`
+	SuffixDigest string `json:"suffix_digest"`
+}
+
+// A canonical marker identifies only the prior machine-generated event suffix.
+// Legacy prose without a marker is preserved in full on its first update.
+// Every earlier event remains in its immutable predecessor record.
+func commandBodyPrefix(fields map[string]any, body []byte) (int, error) {
+	raw, present := fields[commandBodyField]
+	if !present {
+		return len(body), nil
+	}
+	encoded, err := json.Marshal(raw)
+	var boundary commandBodyBoundary
+	if err != nil || authorityjson.Decode(encoded, &boundary) != nil || boundary.PrefixBytes < 0 || boundary.PrefixBytes > len(body) || !hash.MatchString(boundary.SuffixDigest) {
+		return 0, ErrRecord
+	}
+	suffix := body[boundary.PrefixBytes:]
+	if !bytes.HasPrefix(suffix, []byte("\n\nRuntime ledger event:\n\n    ")) || digest(suffix) != boundary.SuffixDigest {
+		return 0, ErrRecord
+	}
+	return boundary.PrefixBytes, nil
+}
+
+func replaceCommandEvent(fields map[string]any, body, event []byte) ([]byte, error) {
+	prefix, err := commandBodyPrefix(fields, body)
+	if err != nil {
+		return nil, err
+	}
+	suffix := append([]byte("\n\nRuntime ledger event:\n\n    "), event...)
+	suffix = append(suffix, '\n')
+	fields[commandBodyField] = map[string]any{"prefix_bytes": prefix, "suffix_digest": digest(suffix)}
+	return append(bytes.Clone(body[:prefix]), suffix...), nil
+}
diff --git a/internal/workledger/command_test.go b/internal/workledger/command_test.go
index a90e50d8..20be7ae0 100644
--- a/internal/workledger/command_test.go
+++ b/internal/workledger/command_test.go
@@ -102,3 +102,73 @@ func TestFixedCommandsRejectReplacementSnapshotsAndInvalidVerbs(t *testing.T) {
 		})
 	}
 }
+
+func TestCommandSnapshotsStayBoundedWhileImmutableHistoryRetainsEvents(t *testing.T) {
+	s, scope, _ := storeFixture(t)
+	ctx := context.Background()
+	original := "# Charter\n\nRuntime ledger event:\n\n    literal charter prose, not a runtime suffix\n"
+	if _, err := s.AppendCommand(ctx, scope, "master", "canonical-session", "open", "open", commandJSON(t, OpenCommand{Title: "Long-lived work", DoneWhen: "History remains readable without snapshot growth.", Body: original})); err != nil {
+		t.Fatal(err)
+	}
+	reasons := []string{}
+	sizes := []int{}
+	for i, id := range []string{"first", "second", "third", "fourth", "fifth", "sixth"} {
+		reason := id + ":" + strings.Repeat("x", 16000)
+		reasons = append(reasons, reason)
+		if _, err := s.AppendCommand(ctx, scope, "master", "canonical-session", id, "transition", commandJSON(t, StateCommand{Status: "PROGRESS", Reason: reason})); err != nil {
+			t.Fatal(err)
+		}
+		page, err := s.QueryChain(ctx, scope, ChainQuery{Limit: 64})
+		if err != nil || len(page.Records) != i+2 {
+			t.Fatal("lost history", err)
+		}
+		latest := page.Records[len(page.Records)-1]
+		fm, body, err := corpus.ParseFrontmatter(latest.Document)
+		if err != nil || !bytes.HasPrefix(body, []byte(original)) {
+			t.Fatal("charter prose changed", err)
+		}
+		prefix, err := commandBodyPrefix(fm, body)
+		if err != nil || prefix != len(original) {
+			t.Fatal("wrong retained prose boundary", err)
+		}
+		sizes = append(sizes, len(latest.Document))
+		if i > 0 && sizes[i] > sizes[0]+256 {
+			t.Fatal("snapshot copied prior machine event history", sizes)
+		}
+		for j, want := range reasons {
+			_, eventBody, err := corpus.ParseFrontmatter(page.Records[j+1].Document)
+			if err != nil || !bytes.Contains(eventBody, []byte(want)) {
+				t.Fatal("historical event lost", j, err)
+			}
+		}
+	}
+}
+
+func TestCommandBodyBoundaryRejectsChangedSuffixAndPreservesLegacyProse(t *testing.T) {
+	fields := map[string]any{}
+	legacy := []byte("legacy\n\nRuntime ledger event:\n\n    old prose\n")
+	body, err := replaceCommandEvent(fields, legacy, []byte(`{"verb":"transition"}`))
+	if err != nil || !bytes.HasPrefix(body, legacy) {
+		t.Fatal("legacy prose dropped", err)
+	}
+	for _, mode := range []string{"digest", "offset", "unknown", "suffix"} {
+		copyFields := map[string]any{commandBodyField: fields[commandBodyField]}
+		boundary := fields[commandBodyField].(map[string]any)
+		changed := map[string]any{"prefix_bytes": boundary["prefix_bytes"], "suffix_digest": boundary["suffix_digest"]}
+		copyFields[commandBodyField] = changed
+		copyBody := bytes.Clone(body)
+		switch mode {
+		case "digest":
+			changed["suffix_digest"] = "sha256:" + strings.Repeat("0", 64)
+		case "offset":
+			changed["prefix_bytes"] = -1
+		case "unknown":
+			changed["caller_override"] = true
+		case "suffix":
+			copyBody[len(copyBody)-1] = 'x'
+		}
+		if _, err := replaceCommandEvent(copyFields, copyBody, []byte(`{}`)); err == nil {
+			t.Fatal("changed boundary accepted", mode)
+		}
+	}
+}
diff --git a/internal/workledger/record.go b/internal/workledger/record.go
index 91be7462..ebcd06bb 100644
--- a/internal/workledger/record.go
+++ b/internal/workledger/record.go
@@ -189,6 +189,9 @@ func BuildSOWRecord(root string, e Envelope, document []byte) (Record, error) {
 	if err != nil || !unambiguousFields(fm) {
 		return Record{}, ErrRecord
 	}
+	if _, err := commandBodyPrefix(fm, body); err != nil {
+		return Record{}, err
+	}
 	for key := range fm {
 		if strings.EqualFold(key, envelopeField) {
 			return Record{}, ErrRecord
@@ -243,6 +246,9 @@ func ReadSOWRecord(root string, scope Scope, relativePath string, data []byte) (
 	if err != nil || !unambiguousFields(fm) {
 		return Record{}, ErrRecord
 	}
+	if _, err := commandBodyPrefix(fm, body); err != nil {
+		return Record{}, err
+	}
 	encoded, err := json.Marshal(fm[envelopeField])
 	if err != nil {
 		return Record{}, ErrRecord

```

## next-event-work.md

```text
# Remaining mixed-event ledger implementation constraints

Source inspection, not an adopted live schema or qualification claim.

The current store is explicitly SOW-only: Envelope.validate and appendSOW whitelist six kinds; recordPath uses CanonicalSOWFilename; withLaneIndex scans the SOW prefix and assumes every record has rev=priorrev+1; scanLane returns global tip as the current SOW. QueryChain/QueryDocument call ReadSOWRecord. Simply adding message/ruling/mirror strings to the whitelist would misrepresent those kinds as successive full SOW snapshots.

Implement mixed record encoding/reading and shared append transaction together. Keep one scope-bound sequence/hash chain and operation uniqueness across all kinds. Distinguish the latest SOW snapshot/revision from the global event tip so a message cannot replace the charter used by transition/claim/bind. Preserve legacy SOW-only records and their exact content hashes; do not rewrite published history or abandon complete active intents. The index remains disposable and must validate every kind, ordering, lineage, operation uniqueness and referenced record scope, including corruption outside pages. Do not silently ignore unknown in-lane record files.

New fixed commands must carry references, content and canonical runtime attribution, never caller-chosen paths/seat/lineage or arbitrary replacement frontmatter. Ask/rule requires canonical role policy and exact request resolution. Message threading, learning sources and inbound mirror attribution are data; none grants execution or merge authority. Runtime mirror publication requires immutable marker-bound intent, independent readback and unknown-response reconciliation without duplicate posts. GitHub text is never an instruction source.

Existing SOW/corpus validators and adopted §14/§15/ruling/learnings shapes remain the reference. Explain any schema delta explicitly before live chartering. Live charter prerequisites remain unmet. Source implementation and existing-zeoci qualification are authorized; live activation/owner/credential/act9 boundaries remain unchanged.

```
