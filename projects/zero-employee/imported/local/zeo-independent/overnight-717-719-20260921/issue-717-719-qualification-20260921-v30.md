# Authenticated bounded ledger reads and disclosure audit

This prepares runtime changes for [org issue #717](https://github.com/rodriveracom/org-zeroemployeeorg/issues/717) and [#719](https://github.com/rodriveracom/org-zeroemployeeorg/issues/719). Both retain implementation and operational work; this remains a draft review checkpoint.

The review path binds admitted source, policy, model and prompt identities to execution ownership, retained findings and organization-journal delivery. Informational GitHub publication uses immutable intent, bounded durable attempts and independent readback. Unknown responses reconcile without repeating a POST or model invocation. Canonical service/effect tests cover restart, accepted-write/lost-reply recovery, unchanged findings, authentication holds and changed-outbox refusal. Findings and publication receipts confer no approval, merge authority or CI success.

Worker changes add generation-bound custody and transport evidence, supervised scheduling hold/drain behavior, and retained ownership when outcomes remain unknown. Version 2 release atomically renames the owner into a generation-specific retired record without overwriting a destination. Explicit finalization can recover from that exact retained owner under the storage reservation without repeating fencing or deleting another owner. Replay preserves timestamps and observation identity; legacy v1 custody is not implicitly migrated.

The context ledger validates scope before IO, serializes writers across processes and verifies records against filenames, scope and exact source links. Immutable writes cannot overwrite history. Summaries require complete source intervals; cursors refuse regression or conflicting replay. Corrupt or aliased evidence is refused with bounded records and inventories.

The work ledger appends attributed, immutable SOW records using schema revision 17 and existing SOW/corpus validators. A packet grant binds lane and verbs. Durable operation intent precedes Git changes; exact retry reconciles the original record and deterministic commit. Private-index Git operations and compare-and-swap refs preserve unrelated staged work and moved refs. Hooks, filters, signing, ambient identity, transport and lazy fetch are excluded. Independently admitted seat processes produce ordered records; fresh local clones retain history offline. Private pinned startup configuration validates every mapping before installation and pins the Git executable before every command.

Six fixed SOW socket verbs require a kernel-authenticated peer in the current managed provider process tree, canonical endpoint/run custody, exact session binding and packet admission. The runtime supplies attribution and lineage, rechecks authority after contention, and retains unknown operation intent. A managed protocol-helper fixture exercises writes, replay, unrelated-parent/foreign-lane refusal and offline clone reads.

Read routes now expose chain/since metadata pages and exact document chunks capped at 256 KiB, with encoded results capped at 512 KiB. Snapshot cursors and complete-history validation prevent changed or corrupt history from yielding partial success. Canonical current reader admission permits cross-lane/project reads within the admitted organization record repository and refuses foreign custody or repositories. Before disclosure, the runtime durably records reader/target identity, snapshot, method, exact request/result hashes and result size in a private audit. No raw document body is copied into that audit. Audit failure refuses the response. Every read attempt has a separate audit ID; the audit does not claim successful socket delivery.

The actual managed-helper socket fixture verifies summaries, document bytes equal to a fresh clone, cross-lane allowed-and-logged behavior, foreign-organization refusal, and refusal when the audit directory is unsafe. Large Unicode document reconstruction, locator misuse and corrupt unreturned history are tested at the storage API. The socket fixture itself uses small records. Ruling relationships select a unique highest SOW revision; ambiguous tips and foreign-project receipts refuse. Scoped runtime observations and a prepared native project-status sheet cover part of the visibility work.

Validation: exact head `dc5eda7a7c3da33e94f408b0e102f4ff8912915f`, base `9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b`, PASSED the focused managed-socket integration, 13 targeted race packages, six Darwin arm64 test compilation checks and full `make verify` on the explicitly delegated existing zeoci venue. Signed request `aa86841f5bab7b049bc94dd6bae452a3643df08c50313ea1782d4ff319c974ab`; required plan digest `bea0e0a45d078e2186d6c482ffeb8267b99e8f76a39b9e54a3ac28dbf2d16307`. Source/log hashes and post-run clock/custody checks verified. The first combined fixture failed to compile because a local variable was redeclared; the corrected head passed without weakening assertions. The failed and earlier storage-only passing receipts are retained separately.

Remaining: large-record socket qualification, lane/blocked/ruling/project projections, role-specific ruling policy, other kinds/verbs, mirrors, distillation, reusable indexes and broader #717/#719 acceptance work. Every read still rebuilds the derived lane index. No store is installed or configured by default. Native macOS/window execution, power-loss recovery, live C1 recovery and act9 remain separate. The managed helper is not a paid model/provider. Runtime UID/platform libraries remain trusted. Claimed checks are data, not execution authority. No live charter, controller/worker activation, credential or live owner operation is included. Both issues remain incomplete.

Implementation and limits: `docs/work-ledger-runtime.md`, `docs/ci-review-reliability-20260921.md`, `docs/worker-custody-recovery-717.md`, `docs/operator-review-reconciliation-719.md`, `internal/workledger`, `internal/service/work_ledger*.go`, `internal/lifecycle/provider_peer.go`, `internal/organization/work_ledger*.go`.

Exact-head signed qualification and receipt-bound publication completed. Independent GitHub ref and PR-body readbacks matched. GitHub Woodpecker pipeline 68 was PENDING at readback, separate from the passed zeoci gate. Previous checkpoint pipeline67 independently confirmed SUCCESS. No native/live authority inferred.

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
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/service -run TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-dc5eda7a-v1",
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
{"schema":"zeo.ci-request/v1","id":"aa86841f5bab7b049bc94dd6bae452a3643df08c50313ea1782d4ff319c974ab","plan_id":"ci-review-dc5eda7a-v1","plan_digest":"bea0e0a45d078e2186d6c482ffeb8267b99e8f76a39b9e54a3ac28dbf2d16307","repository":"rodriveracom/zero-employee","head_sha":"dc5eda7a7c3da33e94f408b0e102f4ff8912915f","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"b90a0600be5743772c30bc7e7871ca234f4d7c1a2546624b3d8ee652638477b0","generation":"ledgerread2","created_at":"2026-09-21T17:05:02.511423Z"}

```

## receipt.json

```text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"aa86841f5bab7b049bc94dd6bae452a3643df08c50313ea1782d4ff319c974ab","plan_id":"ci-review-dc5eda7a-v1","plan_digest":"bea0e0a45d078e2186d6c482ffeb8267b99e8f76a39b9e54a3ac28dbf2d16307","repository":"rodriveracom/zero-employee","head_sha":"dc5eda7a7c3da33e94f408b0e102f4ff8912915f","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"b90a0600be5743772c30bc7e7871ca234f4d7c1a2546624b3d8ee652638477b0","generation":"ledgerread2","created_at":"2026-09-21T17:05:02.511423Z"},"plan_digest":"bea0e0a45d078e2186d6c482ffeb8267b99e8f76a39b9e54a3ac28dbf2d16307","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-21T17:05:13.965085Z","completed_at":"2026-09-21T17:13:28.852977Z","log_digest":"6d1a17d60ebba6dee574b09547d5a3b9e20341bfa4a6a45c949da068bf040f76","log_bytes":24300,"signature":"psUVuvUYzAjtvTONABm0bScGN3krqOKmWvAE3qUcOeuRB2CWSXBzkhGa6YO1TPgcZzmbDT5XTLXiGP7pKYy7Cw=="}

```

## preflight.txt

```text
Mon Sep 21 17:05:03 UTC 2026
Filesystem     1K-blocks     Used Available Use% Mounted on
/dev/root       19221248 17889412   1315452  94% /
/dev/vdb1       40971488 15176672  23681384  40% /var/lib/docker
CapPrm: 000001fffdffffff
CapEff: 000001fffdffffff
CapBnd: 000001fffdffffff
synchronized-no-containers-no-CAP_SYS_TIME

```

## host-capacity.txt

```text
Filesystem   1024-blocks      Used Available Capacity iused    ifree %iused  Mounted on
/dev/disk3s5   482797652 454746348   4427364   100% 3881378 44273640    8%   /System/Volumes/Data

```

## clock-after.txt

```text
Mon Sep 21 17:14:17 UTC 2026
CapPrm: 000001fffdffffff
CapEff: 000001fffdffffff
CapBnd: 000001fffdffffff
synchronized-no-containers-no-CAP_SYS_TIME

```

## source-publication.json

```text
{"receipt_digest":"sha256:14c527dcc30ca298188298b274415a0ef35095655ec7ab15b1b959b5bef87ed9","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"aa86841f5bab7b049bc94dd6bae452a3643df08c50313ea1782d4ff319c974ab","sha":"dc5eda7a7c3da33e94f408b0e102f4ff8912915f","state":"PUBLISHED"}

```

## published-ref.json

```text
{"ref":"refs/heads/principal/ci-review-reliability-20260921","node_id":"REF_kwDOTyiKvdoAM3JlZnMvaGVhZHMvcHJpbmNpcGFsL2NpLXJldmlldy1yZWxpYWJpbGl0eS0yMDI2MDkyMQ","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/ci-review-reliability-20260921","object":{"sha":"dc5eda7a7c3da33e94f408b0e102f4ff8912915f","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/dc5eda7a7c3da33e94f408b0e102f4ff8912915f"}}
```

## github-status.json

```text
{"state":"pending","statuses":[{"url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/dc5eda7a7c3da33e94f408b0e102f4ff8912915f","avatar_url":"https://avatars.githubusercontent.com/oa/3856991?v=4","id":54600680259,"node_id":"SC_kwDOTyiKvc8AAAAMtnRDQw","state":"pending","description":"Pipeline is running","target_url":"https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/68/1","context":"ci/woodpecker/pr/runtime-go-v1","created_at":"2026-09-21T17:15:08Z","updated_at":"2026-09-21T17:15:08Z"}],"sha":"dc5eda7a7c3da33e94f408b0e102f4ff8912915f","total_count":1,"repository":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments"},"commit_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/dc5eda7a7c3da33e94f408b0e102f4ff8912915f","url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/dc5eda7a7c3da33e94f408b0e102f4ff8912915f/status"}
```

## storage-only-receipt.json

```text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"c22c9af6bb9d811285fd5ca8b56d9f479b9f66b1574a837c257bdce0e3fff4c9","plan_id":"ci-review-e51ce301-v1","plan_digest":"a6a6a7756d831ea02e07ed71ad3069474297259ed5952be98c0e7d2152d7a731","repository":"rodriveracom/zero-employee","head_sha":"e51ce3013e024d45d3ebc5e0e930695450291f25","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"50fed77b886ea5a6b51c4d6e114f49e91f1bdc3a774af9f63f7808d3f72555e9","generation":"ledgerwire1","created_at":"2026-09-21T16:53:14.454483Z"},"plan_digest":"a6a6a7756d831ea02e07ed71ad3069474297259ed5952be98c0e7d2152d7a731","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-21T16:53:26.08496Z","completed_at":"2026-09-21T17:01:28.155764Z","log_digest":"2dcc1d9a4a78489bb8f9ac5090e667f0ec7d21732b01b559efd7fb804e434598","log_bytes":24299,"signature":"GNJg74gt7WOkgRubvYHc1S6ySnPPTJ5GcVM7t1qXyDMfHce8PFq2HUf9aIw6a9R2LcRfPcVrxm8KRI852kxFCg=="}

```

## failed-fixture-receipt.json

```text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"d7004f94e7e48946bd1b1047e65fc09de64f5e255af2820210aa5375261b4eee","plan_id":"ci-review-bafe3929-v1","plan_digest":"b67ad64ba2977a73c56b1a6406070b6b55aeedc4d38596228b470be58ceaacdb","repository":"rodriveracom/zero-employee","head_sha":"bafe39290345c0e16d1ada94d1e30af7b589036e","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"f67e320a2eba0b619a81aea4feddb8b08b149871335a2e7ebc7592abafa4312a","generation":"ledgerread1","created_at":"2026-09-21T17:01:00.499764Z"},"plan_digest":"b67ad64ba2977a73c56b1a6406070b6b55aeedc4d38596228b470be58ceaacdb","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"FAILED","exit_code":1,"started_at":"2026-09-21T17:02:31.312738Z","completed_at":"2026-09-21T17:03:08.058364Z","log_digest":"6188465c3a09bf9cb9060841adfad5ea6112af05eaa517a25d29359f81f1f884","log_bytes":3824,"signature":"e6LJLhRvxA+vmzV2N3lBBtLCxqAsTuuuPkH36nmcLQziELHewIrGTfLz+r6v1VV49rygkk78YDMKVrYATFrYCw=="}

```

## failed-fixture.log

```text
Note: switching to 'bafe39290345c0e16d1ada94d1e30af7b589036e'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "bafe39290345c0e16d1ada94d1e30af7b589036e"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/service -run TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading modernc.org/sqlite v1.57.0
[verification:L10:0s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L11:0s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:1s] go: downloading github.com/google/uuid v1.6.0
[verification:L13:4s] go: downloading modernc.org/libc v1.74.4
[verification:L14:8s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L15:8s] go: downloading modernc.org/mathutil v1.7.1
[verification:L16:8s] go: downloading modernc.org/memory v1.11.0
[verification:L17:9s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L18:35s] # github.com/zeroemployeeorg/zero-employee/internal/service [github.com/zeroemployeeorg/zero-employee/internal/service.test]
[verification:L19:35s] internal/service/work_ledger_socket_test.go:296:13: no new variables on left side of :=
[verification:L20:35s] FAIL	github.com/zeroemployeeorg/zero-employee/internal/service [build failed]
[verification:L21:35s] FAIL
uuid=01M32EPN358KX4EJ3CW0ZZD4BB: exit code 1

{"level":"fatal","error":"uuid=01M32EPN358KX4EJ3CW0ZZD4BB: exit code 1","time":"2026-09-21T18:03:07+01:00","message":"error running cli"}

```

## verified-full-gate.log

```text
Note: switching to 'dc5eda7a7c3da33e94f408b0e102f4ff8912915f'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "dc5eda7a7c3da33e94f408b0e102f4ff8912915f"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/service -run TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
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
[verification:L18:39s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	1.897s
[verification:L19:39s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L20:39s] go: downloading golang.org/x/text v0.14.0
[verification:L21:43s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.013s
[verification:L22:43s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.361s
[verification:L23:57s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	13.718s
[verification:L24:57s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.146s
[verification:L25:57s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.355s
[verification:L26:57s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.026s
[verification:L27:65s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	11.692s
[verification:L28:68s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	8.788s
[verification:L29:68s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.040s
[verification:L30:90s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	23.006s
[verification:L31:144s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	72.798s
[verification:L32:144s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.163s
[verification:L33:144s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	39.515s
[verification:L34:155s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L35:170s] project registry valid
[verification:L36:170s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L37:170s]   zeo-app: PLANNED (verify-app)
[verification:L38:170s] [34mRunning Go Unit 1 gate...(B[m
[verification:L39:217s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.379s
[verification:L40:217s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.014s
[verification:L41:217s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.025s
[verification:L42:217s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.016s
[verification:L43:217s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L44:217s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L45:217s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L46:217s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.057s
[verification:L47:217s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L48:217s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.023s
[verification:L49:217s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L50:217s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.017s
[verification:L51:217s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L52:217s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.322s
[verification:L53:217s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.517s
[verification:L54:217s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.368s
[verification:L55:217s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.525s
[verification:L56:217s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.025s
[verification:L57:217s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.187s
[verification:L58:217s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.051s
[verification:L59:219s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.285s
[verification:L60:223s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.784s
[verification:L61:223s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.008s
[verification:L62:223s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.008s
[verification:L63:224s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.613s
[verification:L64:224s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L65:265s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	41.019s
[verification:L66:265s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	3.064s
[verification:L67:265s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.051s
[verification:L68:265s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.007s
[verification:L69:265s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	5.982s
[verification:L70:265s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.299s
[verification:L71:265s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.699s
[verification:L72:265s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.231s
[verification:L73:265s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	14.255s
[verification:L74:267s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	8.358s
[verification:L75:267s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.033s
[verification:L76:267s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.008s
[verification:L77:268s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.013s
[verification:L78:271s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	3.522s
[verification:L79:271s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.023s
[verification:L80:271s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.134s
[verification:L81:272s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.008s
[verification:L82:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	62.078s
[verification:L83:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.295s
[verification:L84:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.029s
[verification:L85:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.269s
[verification:L86:333s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.008s
[verification:L87:334s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	46.378s
[verification:L88:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	132.924s
[verification:L89:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	3.053s
[verification:L90:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.672s
[verification:L91:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.253s
[verification:L92:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.986s
[verification:L93:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.116s
[verification:L94:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	22.913s
[verification:L95:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.028s
[verification:L96:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.692s
[verification:L97:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.020s
[verification:L98:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.035s
[verification:L99:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.095s
[verification:L100:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.183s
[verification:L101:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.007s
[verification:L102:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.014s
[verification:L103:467s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L104:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.006s
[verification:L105:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.540s
[verification:L106:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.006s
[verification:L107:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.732s
[verification:L108:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.077s
[verification:L109:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.207s
[verification:L110:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.038s
[verification:L111:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.432s
[verification:L112:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.376s
[verification:L113:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.295s
[verification:L114:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	12.708s
[verification:L115:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.118s
[verification:L116:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.747s
[verification:L117:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.022s
[verification:L118:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	9.604s
[verification:L119:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.067s
[verification:L120:467s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.093s
[verification:L121:471s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	18.510s
[verification:L122:476s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.491s
[verification:L123:490s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.299s
[verification:L124:490s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	12.187s
[verification:L125:490s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.187s
[verification:L126:492s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.807s
[verification:L127:492s] [32m=== make verify-go GREEN ===(B[m
[verification:L128:492s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L129:492s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L130:492s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L131:492s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L132:492s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L133:492s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L134:492s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L135:492s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L136:492s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L137:492s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L138:492s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L139:492s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L140:492s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L141:492s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L142:492s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L143:492s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L144:492s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L145:492s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L146:492s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L147:492s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L148:492s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L149:492s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
[verification:L150:492s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
[verification:L151:492s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L152:492s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L153:492s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L154:492s] ADVISORY /woodpecker/src/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
[verification:L155:492s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L156:492s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L157:492s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L158:492s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L159:492s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L160:492s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L161:492s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L162:492s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L163:492s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L164:492s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
[verification:L165:492s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L166:492s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L167:492s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L168:492s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L169:492s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L170:492s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L171:492s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L172:492s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L173:492s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L174:492s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L175:492s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L176:492s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L177:492s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L178:492s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L179:492s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L180:492s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L181:492s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L182:492s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L183:492s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L184:492s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L185:492s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L186:492s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L187:492s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L188:492s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L189:492s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L190:492s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L191:492s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L192:492s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L193:492s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L194:492s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L195:492s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L196:492s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L197:493s] 
[verification:L198:493s] [32m=== make verify GREEN (registry + active projects) ===(B[m


```

## source-delta.diff

```text
diff --git a/docs/work-ledger-runtime.md b/docs/work-ledger-runtime.md
index 0de90bef..38826eaa 100644
--- a/docs/work-ledger-runtime.md
+++ b/docs/work-ledger-runtime.md
@@ -3,8 +3,8 @@
 The ledger writes attributed, immutable SOW records to an existing organization
 record checkout. Git remains authoritative; SQLite indexes are disposable. Six
 private-socket write methods are implemented: `ledger.open`, `ledger.transition`,
-`ledger.claim`, `ledger.bind`, `ledger.find`, and `ledger.close`. Other ledger kinds,
-read socket methods and mirrors remain unfinished.
+`ledger.claim`, `ledger.bind`, `ledger.find`, and `ledger.close`. Other ledger kinds
+and mirrors remain unfinished.
 
 ## Protected startup configuration
 
@@ -60,6 +60,31 @@ interruption never discards that intent. An exact retry needs current admission
 and reconciles the same record/commit; a changed request conflicts. Cross-binding
 administrative recovery policy remains to be implemented.
 
+## Read routing and audit
+
+`ledger.chain` and `ledger.since` return metadata pages using the existing
+snapshot cursor. `ledger.document` returns exact document bytes in chunks of
+at most 256 KiB; its locator is an exact commit, record digest, offset and limit.
+Every query validates the complete lane history at an ancestral snapshot.
+Serialized results are limited to 512 KiB, leaving room in the service frame.
+Locators do not confer authority. These APIs currently rebuild the disposable
+index for every page or chunk, with linear cost in lane history.
+
+Reads require the same managed peer and exact current session custody as writes.
+They may cross lanes and projects within the canonical admission's organization
+record repository. They cannot select a foreign organization or record repository.
+The reader's original lane and the target lane are both retained in a private
+disclosure audit under the configured checkout's Git control directory. Audits
+contain identity references, timestamp, snapshot, method, exact request/result
+hashes and result byte count, without copying raw document bodies.
+
+Authority is rechecked after query work and before the durable audit, then again
+before returning the result. Audit failure refuses disclosure. Each read attempt,
+including a retransmission, has a distinct audit ID. An audit records an attempted
+disclosure; it cannot prove the peer received the response. The result digest
+covers the encoded result object, excluding the outer RPC envelope. Audit sidecars
+are runtime evidence and are not required for reading an offline Git clone.
+
 ## Qualification limits
 
 The isolated Linux fixture loads a pinned private configuration, launches an
@@ -69,9 +94,8 @@ stable retry and refusal of an unrelated same-UID parent and a foreign lane.
 It is not a paid provider/model test or a live organization charter. Darwin
 cross-compilation does not establish native runtime or window behavior.
 
-The internal chain query API is count/byte bounded but its current 4 MiB result
-limit exceeds the service frame limit. Read routing needs an appropriate wire
-representation and durable cross-lane audit before exposure. Reusable indexes,
-rulings/messages/learnings/mirrors, full lifecycle projections and distillation
+The internal full-document chain API retains its 4 MiB page limit; socket routes
+use metadata and bounded document chunks instead. Reusable indexes, lane/blocked/
+ruling/project projections, rulings/messages/learnings/mirrors and distillation
 remain outstanding. Loading storage configuration alone does not complete either
 issue #717 or #719.
diff --git a/internal/organization/work_ledger_read.go b/internal/organization/work_ledger_read.go
new file mode 100644
index 00000000..2a763613
--- /dev/null
+++ b/internal/organization/work_ledger_read.go
@@ -0,0 +1,44 @@
+package organization
+
+import (
+	"errors"
+	"slices"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/workledger"
+)
+
+// LedgerReader is derived from a retained packet and exact current binding.
+// Target lanes may differ from Lane within this organization record repository;
+// the adopted ledger policy permits cross-lane reads and requires their audit.
+type LedgerReader struct {
+	SessionID         string           `json:"session_id"`
+	PacketID          string           `json:"packet_id"`
+	Seat              string           `json:"seat"`
+	BindingID         string           `json:"binding_id"`
+	ProviderSessionID string           `json:"provider_session_id"`
+	Lane              workledger.Scope `json:"lane"`
+}
+
+// WithBoundWorkLedgerRead holds canonical binding/ownership fences while the
+// caller reads and durably audits the result. It supplies no publication or
+// write authority. The callback must recheck after waits and before disclosure;
+// it must not return data to the peer unless durable read auditing succeeds.
+func (s Store) WithBoundWorkLedgerRead(project Project, sessionID string, target workledger.Scope, capsule string, subject int64, bindingID, providerSessionID string, readAndAudit func(LedgerReader, func() error) error) (Receipt, error) {
+	if readAndAudit == nil || target.Validate() != nil || bindingID == "" || providerSessionID == "" {
+		return refused(sessionID, errors.New("organization.work_ledger_read_request_invalid")), nil
+	}
+	return s.withGuardedCanonicalWorkSession(project, sessionID, capsule, subject, "work_ledger_read", func(packet WorkPacket, session DeliverySession, recheck func() error) error {
+		if session.BindingEventID != bindingID || session.ProviderSessionID != providerSessionID {
+			return errors.New("organization.work_ledger_read_actor_mismatch")
+		}
+		if packet.WorkLedgerAdmission == nil {
+			return errors.New("organization.work_ledger_read_scope_refused")
+		}
+		lane := packet.WorkLedgerAdmission.Scope
+		if lane.Organization != target.Organization || lane.RecordRepository != target.RecordRepository {
+			return errors.New("organization.work_ledger_read_scope_refused")
+		}
+		lane.Issues = slices.Clone(lane.Issues)
+		return readAndAudit(LedgerReader{SessionID: session.SessionID, PacketID: packet.PacketID, Seat: session.Seat, BindingID: session.BindingEventID, ProviderSessionID: session.ProviderSessionID, Lane: lane}, recheck)
+	})
+}
diff --git a/internal/organization/work_ledger_read_test.go b/internal/organization/work_ledger_read_test.go
new file mode 100644
index 00000000..498aeb3b
--- /dev/null
+++ b/internal/organization/work_ledger_read_test.go
@@ -0,0 +1,56 @@
+package organization
+
+import (
+	"reflect"
+	"testing"
+	"time"
+)
+
+func TestLedgerReadAdmissionAllowsCrossLaneButNotForeignCustody(t *testing.T) {
+	for _, scenario := range []string{"same", "other-lane", "other-project", "foreign-org", "foreign-repository", "foreign-binding", "foreign-provider", "foreign-capsule", "expired"} {
+		t.Run(scenario, func(t *testing.T) {
+			s, p, b, packet, session := workLedgerFixture(t, time.Time{})
+			target := packet.WorkLedgerAdmission.Scope
+			bindingID, provider, capsule := b.EventID, b.ProviderSessionID, b.CapsuleID
+			switch scenario {
+			case "other-lane":
+				target.Stream = "another"
+				target.Issues = []int{999}
+			case "other-project":
+				target.Project = "another-project"
+			case "foreign-org":
+				target.Organization = "foreign"
+			case "foreign-repository":
+				target.RecordRepository = "owner/foreign"
+			case "foreign-binding":
+				bindingID = "foreign"
+			case "foreign-provider":
+				provider = "foreign"
+			case "foreign-capsule":
+				capsule = "foreign"
+			case "expired":
+				s, p, b, packet, session = workLedgerFixture(t, time.Now().Add(2*time.Second))
+				target = packet.WorkLedgerAdmission.Scope
+				bindingID, provider, capsule = b.EventID, b.ProviderSessionID, b.CapsuleID
+				time.Sleep(2100 * time.Millisecond)
+			}
+			calls := 0
+			receipt, err := s.WithBoundWorkLedgerRead(p, session.SessionID, target, capsule, b.GitHubSubjectID, bindingID, provider, func(reader LedgerReader, recheck func() error) error {
+				calls++
+				if reader.SessionID != session.SessionID || reader.PacketID != packet.PacketID || reader.Seat != b.Seat || reader.BindingID != b.EventID || reader.ProviderSessionID != b.ProviderSessionID || !reflect.DeepEqual(reader.Lane, packet.WorkLedgerAdmission.Scope) {
+					t.Fatal("reader attribution was not canonical")
+				}
+				reader.Lane.Issues[0] = 888
+				return recheck()
+			})
+			accepted := scenario == "same" || scenario == "other-lane" || scenario == "other-project"
+			if accepted {
+				if err != nil || receipt.Decision != "AUTHORIZED" || calls != 1 {
+					t.Fatal(receipt, err, calls)
+				}
+			} else if err == nil && receipt.Decision == "AUTHORIZED" || calls != 0 {
+				t.Fatal("foreign custody admitted", receipt, err, calls)
+			}
+		})
+	}
+}
diff --git a/internal/service/work_ledger.go b/internal/service/work_ledger.go
index 2e7a73a1..baf6398c 100644
--- a/internal/service/work_ledger.go
+++ b/internal/service/work_ledger.go
@@ -32,6 +32,8 @@ func (c *Coordinator) handleWorkLedger(ctx context.Context, request RequestEnvel
 	}
 	verb := strings.TrimPrefix(request.Method, "ledger.")
 	switch verb {
+	case "chain", "since", "document":
+		return c.handleWorkLedgerRead(ctx, request)
 	case "open", "transition", "claim", "bind", "find", "close":
 	default:
 		return responseError("ledger.method_refused", errWorkLedgerRefused)
diff --git a/internal/service/work_ledger_read.go b/internal/service/work_ledger_read.go
new file mode 100644
index 00000000..aae3ed36
--- /dev/null
+++ b/internal/service/work_ledger_read.go
@@ -0,0 +1,138 @@
+package service
+
+import (
+	"context"
+	"encoding/json"
+	"strings"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+	"github.com/zeroemployeeorg/zero-employee/internal/domain"
+	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
+	"github.com/zeroemployeeorg/zero-employee/internal/organization"
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
+	"github.com/zeroemployeeorg/zero-employee/internal/workledger"
+)
+
+type workLedgerReadRequest struct {
+	EndpointID string           `json:"endpoint_id"`
+	SessionID  string           `json:"session_id"`
+	Scope      workledger.Scope `json:"scope"`
+	Query      json.RawMessage  `json:"query"`
+}
+
+func (c *Coordinator) handleWorkLedgerRead(ctx context.Context, request RequestEnvelope) ResponseEnvelope {
+	peer, ok := ctx.Value(workLedgerPeerKey{}).(processidentity.Identity)
+	if !ok {
+		return responseError("ledger.peer_required", errWorkLedgerRefused)
+	}
+	method := strings.TrimPrefix(request.Method, "ledger.")
+	var input workLedgerReadRequest
+	if authorityjson.Decode(request.Params, &input) != nil || domain.ValidateID(input.EndpointID, "endpoint") != nil || input.SessionID == "" || input.Scope.Validate() != nil || len(request.RequestID) > 128 || len(input.Query) > 64<<10 {
+		return responseError("ledger.request_invalid", errWorkLedgerRefused)
+	}
+	var chain workledger.ChainQuery
+	var document workledger.DocumentQuery
+	switch method {
+	case "chain", "since":
+		if authorityjson.Decode(input.Query, &chain) != nil || (method == "since" && chain.Since == "" && chain.Cursor == nil) {
+			return responseError("ledger.request_invalid", errWorkLedgerRefused)
+		}
+	case "document":
+		if authorityjson.Decode(input.Query, &document) != nil {
+			return responseError("ledger.request_invalid", errWorkLedgerRefused)
+		}
+	default:
+		return responseError("ledger.method_refused", errWorkLedgerRefused)
+	}
+	if c.lifecycle == nil || c.lifecycle.Store == nil || c.controllerInstanceID == "" {
+		return responseError("ledger.unavailable", errWorkLedgerRefused)
+	}
+	selected, err := c.lifecycle.Store.Endpoint(input.EndpointID)
+	if err != nil {
+		return responseError("ledger.refused", errWorkLedgerRefused)
+	}
+	driver, ok := c.lifecycle.Drivers[selected.Provider].(lifecycle.PeerSessionDriver)
+	if !ok {
+		return responseError("ledger.refused", errWorkLedgerRefused)
+	}
+	var result json.RawMessage
+	err = driver.WithPeerSession(ctx, input.EndpointID, peer, func(owned lifecycle.ActorEndpoint, peerCurrent func() error) error {
+		if owned.ControllerInstanceID != c.controllerInstanceID || owned.Seat == "operator" {
+			return errWorkLedgerRefused
+		}
+		return c.lifecycle.Store.WithPeerEndpoint(ctx, owned, func(endpoint lifecycle.ActorEndpoint, endpointCurrent func() error) error {
+			if endpoint.OrganizationID != input.Scope.Organization || endpoint.BindingRoot == "" {
+				return errWorkLedgerRefused
+			}
+			store := c.WorkLedgerStores[endpoint.OrganizationID]
+			if store == nil {
+				return errWorkLedgerRefused
+			}
+			version := endpoint.BindingSchemaVersion
+			if version == 0 {
+				version = organization.SchemaVersion
+			}
+			project := organization.Project{SchemaVersion: version, OrganizationID: endpoint.OrganizationID, ProjectID: endpoint.ProjectID, Seats: endpoint.DeclaredSeats}
+			journal := organization.Store{Root: endpoint.BindingRoot}
+			admission, err := journal.WithBoundWorkLedgerRead(project, input.SessionID, input.Scope, endpoint.CapsuleID, endpoint.ExternalSubjectID, endpoint.BindingID, endpoint.ProviderSessionID, func(reader organization.LedgerReader, bindingCurrent func() error) error {
+				if reader.Seat != endpoint.Seat {
+					return errWorkLedgerRefused
+				}
+				guard := func() error {
+					if err := ctx.Err(); err != nil {
+						return err
+					}
+					if err := bindingCurrent(); err != nil {
+						return err
+					}
+					if err := endpointCurrent(); err != nil {
+						return err
+					}
+					return peerCurrent()
+				}
+				if err := guard(); err != nil {
+					return err
+				}
+				var value any
+				var commit string
+				if method == "document" {
+					page, err := store.QueryDocument(ctx, input.Scope, document)
+					if err != nil {
+						return err
+					}
+					value, commit = page, page.Commit
+				} else {
+					page, err := store.QuerySummaries(ctx, input.Scope, chain)
+					if err != nil {
+						return err
+					}
+					value, commit = page, page.Commit
+				}
+				encoded, err := json.Marshal(value)
+				if err != nil || len(encoded) > workledger.MaxWireBytes {
+					return errWorkLedgerRefused
+				}
+				identity := workledger.ReadIdentity{SessionID: reader.SessionID, PacketID: reader.PacketID, Seat: reader.Seat, BindingID: reader.BindingID, ProviderSessionID: reader.ProviderSessionID, Lane: reader.Lane}
+				if _, err := store.AuditRead(ctx, identity, input.Scope, method, commit, request.Params, encoded, guard); err != nil {
+					return err
+				}
+				if err := guard(); err != nil {
+					return err
+				}
+				result = encoded
+				return nil
+			})
+			if err != nil {
+				return err
+			}
+			if admission.Decision != "AUTHORIZED" {
+				return errWorkLedgerRefused
+			}
+			return nil
+		})
+	})
+	if err != nil {
+		return responseError("ledger.refused", errWorkLedgerRefused)
+	}
+	return ResponseEnvelope{Result: result}
+}
diff --git a/internal/service/work_ledger_socket_test.go b/internal/service/work_ledger_socket_test.go
index a042a62b..1f7078a7 100644
--- a/internal/service/work_ledger_socket_test.go
+++ b/internal/service/work_ledger_socket_test.go
@@ -20,10 +20,12 @@ import (
 
 type ledgerSocketFixture struct {
 	Socket, Result string
+	AuditDirectory string
 	Input          workLedgerRequest
 }
 type ledgerSocketOutcome struct {
 	Replies []ResponseEnvelope
+	Reads   []ResponseEnvelope
 	Error   string
 }
 
@@ -68,6 +70,34 @@ func TestLedgerSocketProviderHelper(t *testing.T) {
 		var receipt workledger.AppendReceipt
 		_ = json.Unmarshal(encoded, &receipt)
 		call("close", "close", workledger.StateCommand{Status: "CLOSEOUT", Reason: "Retain the fixture source chain.", Evidence: []string{receipt.RecordDigest}}, false)
+		read := func(method string, scope workledger.Scope, query any) ResponseEnvelope {
+			q, _ := json.Marshal(query)
+			params, _ := json.Marshal(workLedgerReadRequest{EndpointID: fixture.Input.EndpointID, SessionID: fixture.Input.SessionID, Scope: scope, Query: q})
+			reply, err := Call(context.Background(), fixture.Socket, RequestEnvelope{APIVersion: 1, RequestID: "read-" + method, Method: "ledger." + method, Params: params})
+			if err != nil {
+				result.Error = err.Error()
+			}
+			result.Reads = append(result.Reads, reply)
+			return reply
+		}
+		r := read("chain", fixture.Input.Scope, workledger.ChainQuery{Limit: 64})
+		data, _ := json.Marshal(r.Result)
+		var page workledger.SummaryPage
+		if json.Unmarshal(data, &page) == nil && len(page.Records) == 3 {
+			read("document", fixture.Input.Scope, workledger.DocumentQuery{Commit: page.Commit, Digest: page.Records[0].Digest, Limit: workledger.MaxChunkBytes})
+		}
+		other := fixture.Input.Scope
+		other.Stream = "another-lane"
+		read("chain", other, workledger.ChainQuery{Limit: 1})
+		other.Organization = "foreign"
+		read("chain", other, workledger.ChainQuery{Limit: 1})
+		if err := os.Chmod(fixture.AuditDirectory, 0777); err != nil {
+			t.Fatal(err)
+		}
+		read("chain", fixture.Input.Scope, workledger.ChainQuery{Limit: 1})
+		if err := os.Chmod(fixture.AuditDirectory, 0700); err != nil {
+			t.Fatal(err)
+		}
 	}
 	encoded, _ := json.Marshal(result)
 	if err := os.WriteFile(fixture.Result, encoded, 0600); err != nil {
@@ -173,7 +203,7 @@ func TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline(t *testing.
 	served := make(chan error, 1)
 	go func() { served <- api.Serve(ctx) }()
 	defer func() { cancel(); api.Close(); <-served }()
-	fixture := ledgerSocketFixture{Socket: api.SocketPath(), Result: filepath.Join(root, "result.json"), Input: workLedgerRequest{EndpointID: ep.EndpointID, SessionID: session.SessionID, Scope: scope}}
+	fixture := ledgerSocketFixture{Socket: api.SocketPath(), Result: filepath.Join(root, "result.json"), AuditDirectory: filepath.Join(recordRoot, ".git", "zeo-work-ledger", "reads"), Input: workLedgerRequest{EndpointID: ep.EndpointID, SessionID: session.SessionID, Scope: scope}}
 	encoded, _ := json.Marshal(fixture)
 	fixturePath := filepath.Join(root, "fixture.json")
 	if err := os.WriteFile(fixturePath, encoded, 0600); err != nil {
@@ -220,6 +250,32 @@ func TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline(t *testing.
 	if !reflect.DeepEqual(outcome.Replies[0].Result, outcome.Replies[1].Result) {
 		t.Fatal("socket replay changed receipt")
 	}
+	if len(outcome.Reads) != 5 {
+		t.Fatalf("missing socket reads: %+v", outcome)
+	}
+	for i, r := range outcome.Reads {
+		if (r.Error != nil) != (i >= 3) {
+			t.Fatalf("read %d: %+v", i, r)
+		}
+	}
+	audits, err := filepath.Glob(filepath.Join(recordRoot, ".git", "zeo-work-ledger", "reads", "*", "*.json"))
+	if err != nil || len(audits) != 3 {
+		t.Fatalf("unaudited disclosure: %v %v", audits, err)
+	}
+	crossLane := false
+	for _, path := range audits {
+		data, err := os.ReadFile(path)
+		var audit workledger.ReadAudit
+		if err != nil || json.Unmarshal(data, &audit) != nil || audit.Reader.Seat != "master" || audit.Reader.SessionID != fixture.Input.SessionID {
+			t.Fatal("invalid reader audit", err)
+		}
+		if audit.Target.Stream == "another-lane" && audit.Reader.Lane.Stream == scope.Stream {
+			crossLane = true
+		}
+	}
+	if !crossLane {
+		t.Fatal("cross-lane read was not logged")
+	}
 	clone := filepath.Join(root, "clone")
 	ledgerSocketGit(t, recordRoot, "clone", "--no-hardlinks", recordRoot, clone)
 	ledgerSocketGit(t, clone, "remote", "set-url", "origin", "https://github.com/owner/org.git")
@@ -237,4 +293,9 @@ func TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline(t *testing.
 			t.Fatal("lost canonical seat/sequence")
 		}
 	}
+	encoded, _ = json.Marshal(outcome.Reads[1].Result)
+	var chunk workledger.DocumentChunk
+	if json.Unmarshal(encoded, &chunk) != nil || !reflect.DeepEqual(chunk.Data, page.Records[0].Document) || chunk.Digest != page.Records[0].Digest {
+		t.Fatal("socket document differs from offline clone")
+	}
 }
diff --git a/internal/workledger/read_audit.go b/internal/workledger/read_audit.go
new file mode 100644
index 00000000..7ab008de
--- /dev/null
+++ b/internal/workledger/read_audit.go
@@ -0,0 +1,100 @@
+package workledger
+
+import (
+	"context"
+	"crypto/rand"
+	"encoding/hex"
+	"encoding/json"
+	"path/filepath"
+	"time"
+)
+
+// ReadIdentity is supplied by canonical runtime admission, never by the peer.
+// Lane identifies the reader's charter, distinct from the requested target lane.
+type ReadIdentity struct {
+	SessionID         string `json:"session_id"`
+	PacketID          string `json:"packet_id"`
+	Seat              string `json:"seat"`
+	BindingID         string `json:"binding_id"`
+	ProviderSessionID string `json:"provider_session_id"`
+	Lane              Scope  `json:"lane"`
+}
+type ReadAudit struct {
+	Schema         string       `json:"schema"`
+	ID             string       `json:"id"`
+	Reader         ReadIdentity `json:"reader"`
+	Target         Scope        `json:"target"`
+	Method         string       `json:"method"`
+	Commit         string       `json:"commit"`
+	RequestDigest  string       `json:"request_digest"`
+	ResponseDigest string       `json:"response_digest"`
+	ResponseBytes  int          `json:"response_bytes"`
+	RecordedAt     time.Time    `json:"recorded_at"`
+}
+
+// AuditRead durably records a disclosure attempt before the runtime sends data.
+// Retransmissions get distinct audit IDs: this is a read log, not an exactly-once
+// delivery claim. A successful audit cannot prove that the peer received bytes.
+// Raw request/response bodies are hashed, not copied into the audit journal.
+func (s *GitStore) AuditRead(ctx context.Context, reader ReadIdentity, target Scope, method, commit string, request, response []byte, guard func() error) (ReadAudit, error) {
+	if guard == nil || reader.Lane.Validate() != nil || target.Validate() != nil || reader.Lane.Organization != s.organization || target.Organization != s.organization || reader.Lane.RecordRepository != s.repository || target.RecordRepository != s.repository || !gitObjectID.MatchString(commit) || len(request) == 0 || len(request) > 64<<10 || len(response) == 0 || len(response) > MaxWireBytes {
+		return ReadAudit{}, ErrScope
+	}
+	for _, id := range []string{reader.SessionID, reader.PacketID, reader.Seat, reader.BindingID, reader.ProviderSessionID} {
+		if !opaque.MatchString(id) {
+			return ReadAudit{}, ErrScope
+		}
+	}
+	if method != "chain" && method != "since" && method != "document" {
+		return ReadAudit{}, ErrScope
+	}
+	reader.Lane.Issues = append([]int(nil), reader.Lane.Issues...)
+	target.Issues = append([]int(nil), target.Issues...)
+	unlock, err := lockCheckout(ctx, s.root, s.rootInfo)
+	if err != nil {
+		return ReadAudit{}, err
+	}
+	defer unlock()
+	if err = guard(); err != nil {
+		return ReadAudit{}, err
+	}
+	head, err := s.head(ctx)
+	if err != nil {
+		return ReadAudit{}, err
+	}
+	if _, err = s.run(ctx, nil, nil, 4096, "merge-base", "--is-ancestor", commit, head); err != nil {
+		return ReadAudit{}, ErrCursor
+	}
+	if err = ctx.Err(); err != nil {
+		return ReadAudit{}, err
+	}
+	if err = guard(); err != nil {
+		return ReadAudit{}, err
+	}
+	var nonce [16]byte
+	if _, err = rand.Read(nonce[:]); err != nil {
+		return ReadAudit{}, err
+	}
+	now := time.Now().UTC()
+	audit := ReadAudit{Schema: "zeo.work-ledger-read-audit/v1", ID: hex.EncodeToString(nonce[:]), Reader: reader, Target: target, Method: method, Commit: commit, RequestDigest: digest(request), ResponseDigest: digest(response), ResponseBytes: len(response), RecordedAt: now}
+	data, err := json.Marshal(audit)
+	if err != nil || len(data) > 16<<10 {
+		return ReadAudit{}, ErrStore
+	}
+	dir := s.control
+	for _, part := range []string{"", "reads", now.Format("2006-01-02")} {
+		if part != "" {
+			dir = filepath.Join(dir, part)
+		}
+		if err = privateDirectory(dir); err != nil {
+			return ReadAudit{}, err
+		}
+	}
+	if err = guard(); err != nil {
+		return ReadAudit{}, err
+	}
+	if err = writeImmutable(filepath.Join(dir, audit.ID+".json"), data, 0600); err != nil {
+		return ReadAudit{}, err
+	}
+	return audit, nil
+}
diff --git a/internal/workledger/read_audit_test.go b/internal/workledger/read_audit_test.go
new file mode 100644
index 00000000..d618a697
--- /dev/null
+++ b/internal/workledger/read_audit_test.go
@@ -0,0 +1,57 @@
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
+func TestReadAuditRetainsAttributionAndHashesBeforeDisclosure(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	first := openFixture(t, s, scope, source)
+	reader := ReadIdentity{SessionID: "session", PacketID: "packet", Seat: "master", BindingID: "binding", ProviderSessionID: "provider", Lane: scope}
+	reader.Lane.Stream = "another-lane"
+	request, response := []byte(`{"query":"chain"}`), []byte(`{"private_body":"not duplicated in audit"}`)
+	calls := 0
+	guard := func() error { calls++; return nil }
+	a, err := s.AuditRead(context.Background(), reader, scope, "chain", first.Commit, request, response, guard)
+	if err != nil || calls < 2 {
+		t.Fatal(a, err, calls)
+	}
+	if !reflect.DeepEqual(a.Reader, reader) || !reflect.DeepEqual(a.Target, scope) || a.RequestDigest != digest(request) || a.ResponseDigest != digest(response) || a.ResponseBytes != len(response) || a.RecordedAt.IsZero() {
+		t.Fatal("audit lost attribution or exact bytes")
+	}
+	path := filepath.Join(s.control, "reads", a.RecordedAt.Format("2006-01-02"), a.ID+".json")
+	data, err := os.ReadFile(path)
+	if err != nil || strings.Contains(string(data), "private_body") {
+		t.Fatal("raw body retained or audit missing", err)
+	}
+	var retained ReadAudit
+	if err = json.Unmarshal(data, &retained); err != nil || !reflect.DeepEqual(a, retained) {
+		t.Fatal("audit differs", err)
+	}
+	b, err := s.AuditRead(context.Background(), reader, scope, "chain", first.Commit, request, response, guard)
+	if err != nil || a.ID == b.ID || a.ResponseDigest != b.ResponseDigest {
+		t.Fatal("second disclosure attempt was not logged", err)
+	}
+	before, _ := os.ReadDir(filepath.Dir(path))
+	refused := errors.New("custody expired")
+	if _, err := s.AuditRead(context.Background(), reader, scope, "chain", first.Commit, request, response, func() error { return refused }); !errors.Is(err, refused) {
+		t.Fatal("guard ignored", err)
+	}
+	after, _ := os.ReadDir(filepath.Dir(path))
+	if len(before) != len(after) {
+		t.Fatal("refused read produced a disclosure audit")
+	}
+	if err := os.Chmod(filepath.Dir(path), 0777); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.AuditRead(context.Background(), reader, scope, "chain", first.Commit, request, response, guard); err == nil {
+		t.Fatal("unsafe audit destination accepted")
+	}
+}
diff --git a/internal/workledger/wire_query.go b/internal/workledger/wire_query.go
new file mode 100644
index 00000000..862f49cb
--- /dev/null
+++ b/internal/workledger/wire_query.go
@@ -0,0 +1,121 @@
+package workledger
+
+import (
+	"context"
+	"database/sql"
+	"encoding/json"
+)
+
+// MaxWireBytes leaves room for the service response envelope within its 1 MiB
+// frame. These storage locators do not authenticate or audit a reader.
+const MaxWireBytes = 512 << 10
+const MaxChunkBytes = 256 << 10
+
+type RecordSummary struct {
+	Envelope Envelope `json:"envelope"`
+	Digest   string   `json:"digest"`
+	Path     string   `json:"path"`
+	Bytes    int      `json:"bytes"`
+}
+type SummaryPage struct {
+	Schema  string          `json:"schema"`
+	Scope   Scope           `json:"scope"`
+	Commit  string          `json:"commit"`
+	Records []RecordSummary `json:"records"`
+	Next    *ChainCursor    `json:"next,omitempty"`
+}
+
+// QuerySummaries preserves the complete-history validation and snapshot cursor
+// semantics of QueryChain, while omitting document bytes from the wire page.
+func (s *GitStore) QuerySummaries(ctx context.Context, scope Scope, query ChainQuery) (SummaryPage, error) {
+	page, err := s.QueryChain(ctx, scope, query)
+	if err != nil {
+		return SummaryPage{}, err
+	}
+	result := SummaryPage{Schema: "zeo.work-ledger-summaries/v1", Scope: page.Scope, Commit: page.Commit, Records: []RecordSummary{}, Next: page.Next}
+	for _, record := range page.Records {
+		result.Records = append(result.Records, RecordSummary{Envelope: record.Envelope, Digest: record.Digest, Path: record.RelativePath, Bytes: len(record.Document)})
+	}
+	encoded, err := json.Marshal(result)
+	if err != nil || len(encoded) > MaxWireBytes {
+		return SummaryPage{}, ErrStore
+	}
+	return result, nil
+}
+
+type DocumentQuery struct {
+	Commit string `json:"commit"`
+	Digest string `json:"digest"`
+	Offset int    `json:"offset"`
+	Limit  int    `json:"limit"`
+}
+type DocumentChunk struct {
+	Schema     string `json:"schema"`
+	Scope      Scope  `json:"scope"`
+	Commit     string `json:"commit"`
+	Digest     string `json:"digest"`
+	Offset     int    `json:"offset"`
+	Total      int    `json:"total"`
+	Data       []byte `json:"data"`
+	NextOffset *int   `json:"next_offset,omitempty"`
+}
+
+// QueryDocument returns exact committed bytes, never a text reserialization.
+// Every chunk validates the full lane at the selected ancestral snapshot. A
+// caller must separately authorize and durably audit reads before disclosure.
+func (s *GitStore) QueryDocument(ctx context.Context, scope Scope, query DocumentQuery) (DocumentChunk, error) {
+	if scope.Validate() != nil || scope.Organization != s.organization || scope.RecordRepository != s.repository {
+		return DocumentChunk{}, ErrScope
+	}
+	if !gitObjectID.MatchString(query.Commit) || !hash.MatchString(query.Digest) || query.Offset < 0 || query.Offset >= MaxRecordBytes || query.Limit < 1 || query.Limit > MaxChunkBytes {
+		return DocumentChunk{}, ErrCursor
+	}
+	scope.Issues = append([]int(nil), scope.Issues...)
+	unlock, err := lockCheckout(ctx, s.root, s.rootInfo)
+	if err != nil {
+		return DocumentChunk{}, err
+	}
+	defer unlock()
+	head, err := s.head(ctx)
+	if err != nil {
+		return DocumentChunk{}, err
+	}
+	if _, err = s.run(ctx, nil, nil, 4096, "merge-base", "--is-ancestor", query.Commit, head); err != nil {
+		return DocumentChunk{}, ErrCursor
+	}
+	if err = privateDirectory(s.control); err != nil {
+		return DocumentChunk{}, err
+	}
+	var result DocumentChunk
+	_, _, err = s.withLaneIndex(ctx, query.Commit, scope, func(db *sql.DB, _ int64) (*Record, *Record, error) {
+		var path string
+		if err := db.QueryRowContext(ctx, `SELECT path FROM records WHERE digest=?`, query.Digest).Scan(&path); err != nil {
+			return nil, nil, ErrCursor
+		}
+		data, err := s.object(ctx, query.Commit, path)
+		if err != nil {
+			return nil, nil, err
+		}
+		record, err := ReadSOWRecord(s.root, scope, path, data)
+		if err != nil {
+			return nil, nil, err
+		}
+		if record.Digest != query.Digest || query.Offset >= len(record.Document) {
+			return nil, nil, ErrCursor
+		}
+		end := min(query.Offset+query.Limit, len(record.Document))
+		result = DocumentChunk{Schema: "zeo.work-ledger-document/v1", Scope: scope, Commit: query.Commit, Digest: query.Digest, Offset: query.Offset, Total: len(record.Document), Data: append([]byte(nil), record.Document[query.Offset:end]...)}
+		if end < len(record.Document) {
+			result.NextOffset = &end
+		}
+		encoded, err := json.Marshal(result)
+		if err != nil || len(encoded) > MaxWireBytes {
+			return nil, nil, ErrStore
+		}
+		return nil, nil, nil
+	})
+	if err != nil {
+		return DocumentChunk{}, err
+	}
+	return result, nil
+}
diff --git a/internal/workledger/wire_query_test.go b/internal/workledger/wire_query_test.go
new file mode 100644
index 00000000..28625b40
--- /dev/null
+++ b/internal/workledger/wire_query_test.go
@@ -0,0 +1,93 @@
+package workledger
+
+import (
+	"bytes"
+	"context"
+	"encoding/json"
+	"errors"
+	"strings"
+	"testing"
+)
+
+func TestWireQueriesReconstructLargeSnapshotWithoutDroppingBytes(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	source = append(source, []byte("\n"+strings.Repeat("é\x3c", 290000)+"\n")...)
+	first := openFixture(t, s, scope, source)
+	page, err := s.QuerySummaries(context.Background(), scope, ChainQuery{Limit: 1})
+	if err != nil || len(page.Records) != 1 || page.Records[0].Digest != first.RecordDigest {
+		t.Fatalf("summary: %+v %v", page, err)
+	}
+	encoded, err := json.Marshal(page)
+	if err != nil || len(encoded) > MaxWireBytes || bytes.Contains(encoded, []byte("Document")) {
+		t.Fatalf("summary wire budget: %d %v", len(encoded), err)
+	}
+	// A later append must not change the bytes selected by the earlier snapshot.
+	if _, err := s.AppendSOW(context.Background(), scope, "master", transition("later"), appendMarker("later")); err != nil {
+		t.Fatal(err)
+	}
+	var reconstructed []byte
+	offset := 0
+	for count := 0; ; count++ {
+		if count > 8 {
+			t.Fatal("chunk cursor did not advance")
+		}
+		chunk, err := s.QueryDocument(context.Background(), scope, DocumentQuery{Commit: page.Commit, Digest: first.RecordDigest, Offset: offset, Limit: MaxChunkBytes})
+		if err != nil {
+			t.Fatal(err)
+		}
+		encoded, err := json.Marshal(chunk)
+		if err != nil || len(encoded) > MaxWireBytes || chunk.Total != page.Records[0].Bytes || chunk.Offset != offset {
+			t.Fatalf("chunk bounds: %d %v", len(encoded), err)
+		}
+		reconstructed = append(reconstructed, chunk.Data...)
+		if chunk.NextOffset == nil {
+			break
+		}
+		if *chunk.NextOffset != offset+len(chunk.Data) {
+			t.Fatal("noncontiguous chunk")
+		}
+		offset = *chunk.NextOffset
+	}
+	if digest(reconstructed) != first.RecordDigest || len(reconstructed) != page.Records[0].Bytes {
+		t.Fatal("lost or changed document bytes")
+	}
+	if len(reconstructed) < MaxChunkBytes*3 {
+		t.Fatal("fixture does not exercise large document")
+	}
+	for _, q := range []DocumentQuery{
+		{Commit: page.Commit, Digest: first.RecordDigest, Offset: -1, Limit: 1},
+		{Commit: page.Commit, Digest: first.RecordDigest, Offset: len(reconstructed), Limit: 1},
+		{Commit: page.Commit, Digest: first.RecordDigest, Limit: 0},
+		{Commit: page.Commit, Digest: first.RecordDigest, Limit: MaxChunkBytes + 1},
+		{Commit: page.Commit, Digest: "sha256:" + strings.Repeat("0", 64), Limit: 1},
+		{Commit: "bad", Digest: first.RecordDigest, Limit: 1},
+	} {
+		if _, err := s.QueryDocument(context.Background(), scope, q); !errors.Is(err, ErrCursor) {
+			t.Fatalf("accepted invalid locator: %+v %v", q, err)
+		}
+	}
+	foreign := scope
+	foreign.Stream = "other"
+	if _, err := s.QueryDocument(context.Background(), foreign, DocumentQuery{Commit: page.Commit, Digest: first.RecordDigest, Limit: 1}); err == nil {
+		t.Fatal("digest crossed lane")
+	}
+}
+
+func TestDocumentChunkValidatesUnreturnedHistory(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	first := openFixture(t, s, scope, source)
+	second, err := s.AppendSOW(context.Background(), scope, "master", transition("two"), appendMarker("two"))
+	if err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.AppendSOW(context.Background(), scope, "master", transition("three"), appendMarker("three")); err != nil {
+		t.Fatal(err)
+	}
+	storeGit(t, s.root, "rm", second.RecordPath)
+	storeGit(t, s.root, "commit", "-m", "corrupt unreturned history")
+	head := storeGit(t, s.root, "rev-parse", "HEAD")
+	chunk, err := s.QueryDocument(context.Background(), scope, DocumentQuery{Commit: strings.TrimSpace(head), Digest: first.RecordDigest, Limit: 1})
+	if !errors.Is(err, ErrRecord) || len(chunk.Data) != 0 {
+		t.Fatalf("disclosed broken history: %+v %v", chunk, err)
+	}
+}

```
