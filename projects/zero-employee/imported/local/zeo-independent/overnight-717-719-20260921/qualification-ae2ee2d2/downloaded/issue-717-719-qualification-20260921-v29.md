## Protected runtime work-ledger startup configuration

Exact source: ae2ee2d2640d86cfe9b561227a5d5fb68e8529c9; previous published checkpoint 871ce016d6d61662ce6c1afeb6e93ebe27832588.

Adds a private, exact-byte SHA-256-pinned closed JSON startup manifest for existing organization record checkouts. All mappings validate before installation; duplicate organization/repository mappings and overlapping roots refuse. The loader validates local Git origin/ref/directory without creating a checkout, ledger control state or actor grants. Run-only CLI flags refuse other daemon actions. The Git executable is pinned and checked before each command and tree stream. The socket integration fixture now exercises this loader rather than injecting a map.

New regression coverage includes valid read-only loading, manifest digest mismatch, public permissions, path alias, duplicate mappings, nested roots, wrong origin, wrong executable digest, second-entry failure without partial installation, unknown fields, and an executable changed after startup. The full gate also exercises actual managed-helper Unix-socket writes and offline clone reads.

Existing zeoci qualification and receipt-bound publication are explicitly delegated by the operator. No candidate host execution, native activation, live organization charter, controller/worker/owner changes, credential operations or act9 are included. These checks trust the runtime UID and platform libraries; they are not hostile same-UID containment or atomic kernel executable measurement.

Remaining scope includes audited read routing with service-frame-compatible pages, additional ledger kinds/verbs, mirrors, projections/distillation, native/live qualification and other #717/#719 acceptance criteria. Neither issue is complete.

## Qualification and publication outcome

Exact head PASSED the required full gate. Signed receipt was verified using the qualified CLI; source bundle, log digest and log byte count matched. Post-run clock/custody checks passed. Qualified receipt-bound publication completed, and independent GitHub ref and PR-body readbacks matched. PR138 remains draft. GitHub Woodpecker pipeline 67 was PENDING at this readback, separate from the passed zeoci qualification.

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
  "id": "ci-review-ae2ee2d2-v1",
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
{"schema":"zeo.ci-request/v1","id":"eb4653387ff33f7877eefaf9d260f5586a38523ae158a3ef7d94fc58186ad945","plan_id":"ci-review-ae2ee2d2-v1","plan_digest":"0c843955b92544ed90ef2becfc13a4e10fdc64d497585bf84f872ff517a5d480","repository":"rodriveracom/zero-employee","head_sha":"ae2ee2d2640d86cfe9b561227a5d5fb68e8529c9","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"3d9a7eb27571e28fe04753ffc009a447cbe59df8668c80132da60a8d0500b615","generation":"ledgerconfig1","created_at":"2026-09-21T16:39:22.410968Z"}

```

## receipt.json

```text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"eb4653387ff33f7877eefaf9d260f5586a38523ae158a3ef7d94fc58186ad945","plan_id":"ci-review-ae2ee2d2-v1","plan_digest":"0c843955b92544ed90ef2becfc13a4e10fdc64d497585bf84f872ff517a5d480","repository":"rodriveracom/zero-employee","head_sha":"ae2ee2d2640d86cfe9b561227a5d5fb68e8529c9","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"3d9a7eb27571e28fe04753ffc009a447cbe59df8668c80132da60a8d0500b615","generation":"ledgerconfig1","created_at":"2026-09-21T16:39:22.410968Z"},"plan_digest":"0c843955b92544ed90ef2becfc13a4e10fdc64d497585bf84f872ff517a5d480","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-21T16:39:35.105246Z","completed_at":"2026-09-21T16:47:29.35999Z","log_digest":"647c1c828b9a6762ffea05d72eb45c967080c59085ab6225831e59255a2ad383","log_bytes":24297,"signature":"gsxxFj0dfPpB7o2Hb6gdNZH5Z772MsqDaLVBFzFei7EzQp5p8T0dra026gEuivYNla5IEvog/G+4KBtGGWrOBQ=="}

```

## preflight.txt

```text
2026-09-21 16:39 UTC preflight
Host /Users/rodbot: 4540460 KiB available (>3145728 threshold; rechecked before run).
Guest jobs after verified terminal-job archival/retirement: 1315464 KiB (>1310720).
Guest Docker: 23681420 KiB (>8388608).
No running containers. NTPSynchronized=yes.
lima-guestagent CapPrm/CapEff/CapBnd: 000001fffdffffff; CAP_SYS_TIME bit 25 absent in all.
Previous 9bbc75b1 terminal job archived externally with source/outcome/log hashes checked against the verified signed receipt before qualified retirement.
Archive SHA256 fdfdec4a50890bcac2bf3e1136ce93f2031961fa33e61a845a6fda5d15ff4b9f.
Source bundle SHA256 3d9a7eb27571e28fe04753ffc009a447cbe59df8668c80132da60a8d0500b615 independently checked before execution.

```

## clock-after.txt

```text
Mon Sep 21 16:48:08 UTC 2026
CapPrm: 000001fffdffffff
CapEff: 000001fffdffffff
CapBnd: 000001fffdffffff
NTP-synchronized-no-containers-no-CAP_SYS_TIME

```

## source-publication.json

```text
{"receipt_digest":"sha256:d267b08661e5cfbdfe1f2932685ba24f7ca583fee53c2edbc26275a804d56297","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"eb4653387ff33f7877eefaf9d260f5586a38523ae158a3ef7d94fc58186ad945","sha":"ae2ee2d2640d86cfe9b561227a5d5fb68e8529c9","state":"PUBLISHED"}

```

## published-ref.json

```text
{"ref":"refs/heads/principal/ci-review-reliability-20260921","node_id":"REF_kwDOTyiKvdoAM3JlZnMvaGVhZHMvcHJpbmNpcGFsL2NpLXJldmlldy1yZWxpYWJpbGl0eS0yMDI2MDkyMQ","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/ci-review-reliability-20260921","object":{"sha":"ae2ee2d2640d86cfe9b561227a5d5fb68e8529c9","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/ae2ee2d2640d86cfe9b561227a5d5fb68e8529c9"}}
```

## pr-body.md

```text
This prepares runtime changes for [org issue #717](https://github.com/rodriveracom/org-zeroemployeeorg/issues/717) and [#719](https://github.com/rodriveracom/org-zeroemployeeorg/issues/719). Both retain implementation and operational work; this remains a draft review checkpoint.

The review path binds admitted source, policy, model and prompt identities to execution ownership, retained findings and organization-journal delivery. Informational GitHub publication uses immutable intent, bounded durable attempts and independent readback. An unknown response is reconciled without repeating a POST or model invocation. Canonical service/effect tests cover restart, accepted-write/lost-reply recovery, unchanged findings, authentication holds and changed-outbox refusal. Findings and publication receipts confer no approval, merge authority or CI success.

Worker changes add generation-bound custody and transport evidence, supervised scheduling hold/drain behavior, and retained ownership when outcomes remain unknown. Version 2 release atomically renames the owner into a generation-specific retired record without overwriting a destination. Explicit finalization can recover from that exact retained owner under the storage reservation without repeating fencing or deleting another owner. Replay preserves timestamps and observation identity; legacy v1 custody is not implicitly migrated.

The context ledger validates scope before IO, serializes writers across processes and verifies records against filenames, scope and exact source links. Immutable writes cannot overwrite history. Summaries require complete source intervals; cursors refuse regression or conflicting replay. Corrupt or aliased evidence is refused with bounded records and inventories.

The work ledger appends attributed, immutable SOW records using schema revision 17 and the existing SOW/corpus validators. A packet grant binds the lane and verbs. The writer derives lineage and time, retains a complete operation intent before Git changes, and reconciles exact retry into the original record and deterministic commit. Private-index Git operations and compare-and-swap refs preserve unrelated staged work and moved refs. Hooks, filters, signing, ambient identity, transport and lazy fetch are excluded. Two independently admitted seat processes produce ordered records and commits; fresh local clones retain history offline. Disposable SQLite indexes validate complete history; count/byte-bounded queries bind cursors to an exact snapshot.

Six fixed private-socket SOW verbs—open, transition, claim, bind, find and close—require a kernel-authenticated peer in the current managed provider process tree, canonical endpoint/run custody, exact work-session binding and packet admission. The runtime supplies attribution and lineage. Authority is checked again after checkout contention and before intent/recovery work; unknown work retains its durable intent. An actual managed protocol-helper child exercises socket writes, stable replay, unrelated-parent and foreign-lane refusal, and offline clone reads.

A private, SHA-256-pinned startup manifest now selects existing organization checkouts and pinned Git executables. Closed schema, ownership, permissions, canonical paths, duplicate/overlapping mappings, origin and ref are checked before the complete mapping is installed. Every Git command rechecks the executable pin. Loading creates no checkout, grant or ledger control state. Run-only CLI flags refuse other daemon actions. The socket fixture uses this loader; adversarial tests cover altered manifests/binaries, unsafe paths/permissions and partial-load failure.

Ruling relationships select a unique highest SOW revision before dates; ambiguous tips and foreign-project receipts refuse. Legacy basename references remain unchanged. Scoped runtime observations and a prepared native project-status sheet cover part of the broader visibility work.

Validation: exact head `ae2ee2d2640d86cfe9b561227a5d5fb68e8529c9`, base `9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b`, PASSED the focused socket integration, thirteen targeted race packages, six Darwin arm64 test compilation checks and full `make verify` on the explicitly delegated existing zeoci venue. Signed request `eb4653387ff33f7877eefaf9d260f5586a38523ae158a3ef7d94fc58186ad945`; required plan digest `0c843955b92544ed90ef2becfc13a4e10fdc64d497585bf84f872ff517a5d480`. Source/log hashes and post-run clock/custody checks verified. Publication uses the qualified receipt-bound publisher and independent GitHub readback.

Remaining: authenticated read socket routing and cross-lane audit, frame-compatible query output, role-specific ruling policy, other kinds/verbs, mirrors, projections, distillation and the broader #717/#719 acceptance work. No store is configured by default. Live installation, native macOS/window execution, power-loss recovery, live C1 recovery and act9 remain separate. The managed helper is not a paid model/provider. Runtime UID and platform libraries remain trusted; executable pinning is not hostile same-UID containment. Claimed checks are data, not execution authority. No live charter, controller/worker activation, credential or live owner operation is included.

Implementation and limits: `docs/work-ledger-runtime.md`, `docs/ci-review-reliability-20260921.md`, `docs/worker-custody-recovery-717.md`, `docs/operator-review-reconciliation-719.md`, `internal/workledger`, `internal/service/work_ledger*.go`, `internal/lifecycle/provider_peer.go`, `internal/organization/work_ledger.go`.

```

## github-status.json

```text
{"state":"pending","statuses":[{"url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/ae2ee2d2640d86cfe9b561227a5d5fb68e8529c9","avatar_url":"https://avatars.githubusercontent.com/oa/3856991?v=4","id":54598590697,"node_id":"SC_kwDOTyiKvc8AAAAMtlRg6Q","state":"pending","description":"Pipeline is running","target_url":"https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/67/1","context":"ci/woodpecker/pr/runtime-go-v1","created_at":"2026-09-21T16:48:41Z","updated_at":"2026-09-21T16:48:41Z"}],"sha":"ae2ee2d2640d86cfe9b561227a5d5fb68e8529c9","total_count":1,"repository":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments"},"commit_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/ae2ee2d2640d86cfe9b561227a5d5fb68e8529c9","url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/ae2ee2d2640d86cfe9b561227a5d5fb68e8529c9/status"}
```

## verified-full-gate.log

```text
Note: switching to 'ae2ee2d2640d86cfe9b561227a5d5fb68e8529c9'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "ae2ee2d2640d86cfe9b561227a5d5fb68e8529c9"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/service -run TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading modernc.org/sqlite v1.57.0
[verification:L10:1s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L11:1s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:1s] go: downloading github.com/google/uuid v1.6.0
[verification:L13:5s] go: downloading modernc.org/libc v1.74.4
[verification:L14:9s] go: downloading modernc.org/mathutil v1.7.1
[verification:L15:9s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L16:9s] go: downloading modernc.org/memory v1.11.0
[verification:L17:9s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L18:37s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	1.591s
[verification:L19:37s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L20:37s] go: downloading golang.org/x/text v0.14.0
[verification:L21:42s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.028s
[verification:L22:42s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.334s
[verification:L23:51s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	9.068s
[verification:L24:51s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.139s
[verification:L25:51s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.356s
[verification:L26:51s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.028s
[verification:L27:62s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.371s
[verification:L28:62s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.713s
[verification:L29:62s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.037s
[verification:L30:83s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	20.690s
[verification:L31:135s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	70.593s
[verification:L32:135s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.111s
[verification:L33:135s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	37.503s
[verification:L34:145s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L35:160s] project registry valid
[verification:L36:160s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L37:160s]   zeo-app: PLANNED (verify-app)
[verification:L38:160s] [34mRunning Go Unit 1 gate...(B[m
[verification:L39:206s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.112s
[verification:L40:206s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.014s
[verification:L41:206s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.027s
[verification:L42:206s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.020s
[verification:L43:206s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L44:206s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L45:206s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L46:206s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.056s
[verification:L47:206s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L48:206s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.019s
[verification:L49:206s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L50:206s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.022s
[verification:L51:206s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L52:206s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.329s
[verification:L53:206s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.398s
[verification:L54:206s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.241s
[verification:L55:206s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.559s
[verification:L56:206s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.030s
[verification:L57:206s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.132s
[verification:L58:206s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.051s
[verification:L59:208s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.285s
[verification:L60:212s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.791s
[verification:L61:212s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.009s
[verification:L62:212s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.009s
[verification:L63:212s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.635s
[verification:L64:212s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L65:252s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	39.689s
[verification:L66:252s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	3.066s
[verification:L67:252s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.023s
[verification:L68:252s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.015s
[verification:L69:252s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	5.977s
[verification:L70:252s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.252s
[verification:L71:252s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.661s
[verification:L72:252s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.220s
[verification:L73:252s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	11.566s
[verification:L74:253s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	8.191s
[verification:L75:253s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.033s
[verification:L76:254s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.012s
[verification:L77:254s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.013s
[verification:L78:258s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	3.170s
[verification:L79:258s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.021s
[verification:L80:258s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.101s
[verification:L81:258s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.007s
[verification:L82:320s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	61.969s
[verification:L83:320s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.887s
[verification:L84:320s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.031s
[verification:L85:320s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.286s
[verification:L86:320s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.005s
[verification:L87:320s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	46.759s
[verification:L88:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	129.551s
[verification:L89:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	3.056s
[verification:L90:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.670s
[verification:L91:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.257s
[verification:L92:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.994s
[verification:L93:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.090s
[verification:L94:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	20.640s
[verification:L95:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.014s
[verification:L96:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.420s
[verification:L97:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.019s
[verification:L98:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.031s
[verification:L99:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.098s
[verification:L100:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.077s
[verification:L101:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.006s
[verification:L102:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.014s
[verification:L103:450s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L104:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.007s
[verification:L105:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.528s
[verification:L106:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.005s
[verification:L107:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.707s
[verification:L108:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.072s
[verification:L109:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.207s
[verification:L110:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.040s
[verification:L111:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.630s
[verification:L112:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.405s
[verification:L113:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.515s
[verification:L114:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	12.941s
[verification:L115:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.122s
[verification:L116:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.893s
[verification:L117:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.024s
[verification:L118:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.824s
[verification:L119:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.078s
[verification:L120:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.089s
[verification:L121:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	18.375s
[verification:L122:459s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.476s
[verification:L123:469s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.352s
[verification:L124:469s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	8.877s
[verification:L125:470s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.170s
[verification:L126:472s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.831s
[verification:L127:472s] [32m=== make verify-go GREEN ===(B[m
[verification:L128:472s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L129:472s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L130:472s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L131:472s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L132:472s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L133:472s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L134:472s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L135:472s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L136:472s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L137:472s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L138:472s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L139:472s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L140:472s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L141:472s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L142:472s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L143:472s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L144:472s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L145:472s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L146:472s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L147:472s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L148:472s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L149:472s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
[verification:L150:472s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
[verification:L151:472s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L152:472s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L153:472s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L154:472s] ADVISORY /woodpecker/src/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
[verification:L155:472s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L156:472s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L157:472s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L158:472s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L159:472s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L160:472s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L161:472s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L162:472s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L163:472s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L164:472s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
[verification:L165:472s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L166:472s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L167:472s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L168:472s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L169:472s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L170:472s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L171:472s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L172:472s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L173:472s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L174:472s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L175:472s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L176:472s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L177:472s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L178:472s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L179:472s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L180:472s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L181:472s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L182:472s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L183:472s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L184:472s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L185:472s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L186:472s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L187:472s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L188:472s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L189:472s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L190:472s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L191:472s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L192:472s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L193:472s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L194:472s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L195:472s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L196:472s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L197:472s] 
[verification:L198:472s] [32m=== make verify GREEN (registry + active projects) ===(B[m


```

## source-delta.diff

```text
diff --git a/cmd/zeo/main.go b/cmd/zeo/main.go
index fdc19a32..85b72536 100644
--- a/cmd/zeo/main.go
+++ b/cmd/zeo/main.go
@@ -599,6 +599,8 @@ func daemon(args []string) error {
 	recoveryDigest := flags.String("recovery-proposals-sha256", "", "independently pinned proposal file digest (run only)")
 	ciObservations := flags.String("ci-observations", "", "private organization-scoped controller observation map (run only)")
 	ciObservationDigest := flags.String("ci-observations-sha256", "", "pinned observation map digest (run only)")
+	workLedgerConfig := flags.String("work-ledger-stores", "", "private reviewed ledger store configuration (run only)")
+	workLedgerDigest := flags.String("work-ledger-stores-sha256", "", "pinned ledger store configuration digest (run only)")
 	if err := flags.Parse(args[1:]); err != nil {
 		return err
 	}
@@ -608,6 +610,9 @@ func daemon(args []string) error {
 	if action != "run" && (*ciObservations != "" || *ciObservationDigest != "") {
 		return errors.New("CI observations require explicit daemon run; service installation is separate")
 	}
+	if action != "run" && (*workLedgerConfig != "" || *workLedgerDigest != "") {
+		return errors.New("ledger stores require explicit daemon run; service installation is separate")
+	}
 	executable, err := os.Executable()
 	if err != nil {
 		return err
@@ -618,7 +623,7 @@ func daemon(args []string) error {
 	case "run":
 		ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
 		defer cancel()
-		return (&service.Coordinator{RuntimeRoot: *root, Debug: *debugMode, Executable: executable, ClaudePermissionMode: *claudePermissionMode, RecoveryProposalPath: *recoveryProposal, RecoveryProposalSHA256: *recoveryDigest, CIObservationPath: *ciObservations, CIObservationSHA256: *ciObservationDigest}).Run(ctx)
+		return (&service.Coordinator{RuntimeRoot: *root, Debug: *debugMode, Executable: executable, ClaudePermissionMode: *claudePermissionMode, RecoveryProposalPath: *recoveryProposal, RecoveryProposalSHA256: *recoveryDigest, CIObservationPath: *ciObservations, CIObservationSHA256: *ciObservationDigest, WorkLedgerConfigPath: *workLedgerConfig, WorkLedgerConfigSHA256: *workLedgerDigest}).Run(ctx)
 	case "install":
 		return manager.Install()
 	case "start":
diff --git a/cmd/zeo/work_ledger_flags_test.go b/cmd/zeo/work_ledger_flags_test.go
new file mode 100644
index 00000000..75c18197
--- /dev/null
+++ b/cmd/zeo/work_ledger_flags_test.go
@@ -0,0 +1,17 @@
+package main
+
+import (
+	"strings"
+	"testing"
+)
+
+func TestLedgerConfigurationCannotImplicitlyInstallOrStartService(t *testing.T) {
+	for _, action := range []string{"install", "start", "stop", "status"} {
+		for _, option := range []string{"--work-ledger-stores", "--work-ledger-stores-sha256"} {
+			err := daemon([]string{action, option, "fixture-value"})
+			if err == nil || !strings.Contains(err.Error(), "ledger stores require explicit daemon run") {
+				t.Fatalf("%s %s did not stop before service mutation: %v", action, option, err)
+			}
+		}
+	}
+}
diff --git a/docs/work-ledger-runtime.md b/docs/work-ledger-runtime.md
new file mode 100644
index 00000000..0de90bef
--- /dev/null
+++ b/docs/work-ledger-runtime.md
@@ -0,0 +1,77 @@
+# Runtime work ledger
+
+The ledger writes attributed, immutable SOW records to an existing organization
+record checkout. Git remains authoritative; SQLite indexes are disposable. Six
+private-socket write methods are implemented: `ledger.open`, `ledger.transition`,
+`ledger.claim`, `ledger.bind`, `ledger.find`, and `ledger.close`. Other ledger kinds,
+read socket methods and mirrors remain unfinished.
+
+## Protected startup configuration
+
+`zeo daemon run` accepts `--work-ledger-stores` and
+`--work-ledger-stores-sha256`. The first names a private, owned, canonical file;
+the second pins its exact bytes with lowercase SHA-256 hex. These flags are
+refused on install/start/stop/status and are not copied into a service plist.
+Neither a socket caller nor a provider command can configure a checkout.
+
+The document is a closed JSON object with schema `zeo.work-ledger-stores/v1`
+and a `stores` array of one to 32 entries. Each entry contains:
+
+| Field | Meaning |
+| --- | --- |
+| `organization` | Canonical organization identifier |
+| `record_repository` | Exact GitHub `owner/repository` identity |
+| `root` | Existing absolute canonical record checkout |
+| `ref` | Existing configured `refs/heads/...` branch, also checked against HEAD |
+| `git.path` | Absolute canonical executable path |
+| `git.sha256` | Lowercase SHA-256 of that executable |
+
+The same organization or repository cannot occur twice. Roots cannot overlap.
+All entries must validate before the runtime installs the mapping. The loader
+checks each checkout's origin, HEAD/ref and Git directory through the isolated
+local Git interface. It never creates a checkout or ledger, fetches, commits,
+issues a work grant, or starts a provider. No mapping is installed by default.
+
+Executable ownership, permissions, path and hash are checked before each Git
+command, including tree streaming. A later binary change refuses the operation.
+The existing Git environment disables hooks, external filters, signing, ambient
+credentials/identity, transports and lazy fetching. The runtime UID and platform
+libraries remain trusted; these checks are not hostile same-UID containment or
+an atomic kernel executable measurement.
+
+## Write admission and recovery
+
+A request selects an endpoint and a work session. The peer identity comes from
+the kernel, not from JSON. Its process must be the retained managed provider
+incarnation or a currently verified descendant. The runtime then fences the
+canonical active endpoint, claimed run, exact binding/provider session, admitted
+work packet and held work ownership. Lane scope and verb must match the packet's
+explicit ledger grant. Operator-seat writers are refused.
+
+The runtime supplies attribution, repositories, revision, predecessor, sequence
+and record time. Fixed commands transform the current validated SOW rather than
+accepting a replacement snapshot. Existing SOW schema 17 and corpus validation
+remain in use. A claim's check text is attributed data, not proof of execution.
+
+The guarded writer rechecks process custody and binding/endpoint leases after
+checkout contention and history validation, before intent/recovery writes. A
+complete durable intent is the operation admission point. Later expiry or
+interruption never discards that intent. An exact retry needs current admission
+and reconciles the same record/commit; a changed request conflicts. Cross-binding
+administrative recovery policy remains to be implemented.
+
+## Qualification limits
+
+The isolated Linux fixture loads a pinned private configuration, launches an
+actual managed protocol-helper process, writes through Unix sockets and reads
+three resulting records from a fresh local clone without a GitHub call. It tests
+stable retry and refusal of an unrelated same-UID parent and a foreign lane.
+It is not a paid provider/model test or a live organization charter. Darwin
+cross-compilation does not establish native runtime or window behavior.
+
+The internal chain query API is count/byte bounded but its current 4 MiB result
+limit exceeds the service frame limit. Read routing needs an appropriate wire
+representation and durable cross-lane audit before exposure. Reusable indexes,
+rulings/messages/learnings/mirrors, full lifecycle projections and distillation
+remain outstanding. Loading storage configuration alone does not complete either
+issue #717 or #719.
diff --git a/internal/service/coordinator.go b/internal/service/coordinator.go
index 6147605e..a6b030b2 100644
--- a/internal/service/coordinator.go
+++ b/internal/service/coordinator.go
@@ -36,7 +36,9 @@ import (
 type Coordinator struct {
 	// WorkLedgerStores is installed by protected runtime startup, keyed by
 	// organization. Socket callers cannot supply or replace store configuration.
-	WorkLedgerStores map[string]*workledger.GitStore
+	WorkLedgerStores       map[string]*workledger.GitStore
+	WorkLedgerConfigPath   string
+	WorkLedgerConfigSHA256 string
 	// RecoveryScopes is fixed by protected startup configuration after admission.
 	// It is never loaded from provider/worker request parameters.
 	RecoveryScopes         map[string]standingrecovery.Store
@@ -116,6 +118,9 @@ func (c *Coordinator) Run(ctx context.Context) (runErr error) {
 	if err := c.loadCIObservations(); err != nil {
 		return err
 	}
+	if err := c.loadWorkLedgerStores(ctx); err != nil {
+		return err
+	}
 	if c.RuntimeFactory == nil {
 		c.RuntimeFactory = func(mode fake.Mode) providers.IntelligenceRuntime {
 			runtime := fake.New(mode)
diff --git a/internal/service/work_ledger_config.go b/internal/service/work_ledger_config.go
new file mode 100644
index 00000000..d8672e74
--- /dev/null
+++ b/internal/service/work_ledger_config.go
@@ -0,0 +1,80 @@
+package service
+
+import (
+	"context"
+	"crypto/sha256"
+	"encoding/hex"
+	"errors"
+	"path/filepath"
+	"strings"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+	"github.com/zeroemployeeorg/zero-employee/internal/workledger"
+)
+
+type workLedgerStoreEntry struct {
+	Organization     string                    `json:"organization"`
+	RecordRepository string                    `json:"record_repository"`
+	Root             string                    `json:"root"`
+	Ref              string                    `json:"ref"`
+	Git              seatprofile.FileReference `json:"git"`
+}
+type workLedgerStoreConfig struct {
+	Schema string                 `json:"schema"`
+	Stores []workLedgerStoreEntry `json:"stores"`
+}
+
+var errWorkLedgerConfig = errors.New("ledger.store_configuration_invalid")
+
+// Loading is read-only: no checkout creation, fetch, ref/index change, actor
+// grant or provider start. Install the complete mapping only after validation.
+// The pinned private startup file is configuration, never a socket payload.
+func (c *Coordinator) loadWorkLedgerStores(ctx context.Context) error {
+	if c.WorkLedgerConfigPath == "" && c.WorkLedgerConfigSHA256 == "" {
+		return nil
+	}
+	if len(c.WorkLedgerStores) != 0 || !filepath.IsAbs(c.WorkLedgerConfigPath) || filepath.Clean(c.WorkLedgerConfigPath) != c.WorkLedgerConfigPath {
+		return errWorkLedgerConfig
+	}
+	raw, err := seatprofile.ReadPrivateDocument(c.WorkLedgerConfigPath)
+	if err != nil {
+		return errWorkLedgerConfig
+	}
+	sum := sha256.Sum256(raw)
+	if hex.EncodeToString(sum[:]) != c.WorkLedgerConfigSHA256 {
+		return errWorkLedgerConfig
+	}
+	var config workLedgerStoreConfig
+	if authorityjson.Decode(raw, &config) != nil || config.Schema != "zeo.work-ledger-stores/v1" || len(config.Stores) == 0 || len(config.Stores) > 32 {
+		return errWorkLedgerConfig
+	}
+	organizations, repositories := map[string]bool{}, map[string]bool{}
+	roots := []string{}
+	// Reject duplicate mappings and unpinned executables before opening stores.
+	for _, entry := range config.Stores {
+		if organizations[entry.Organization] || repositories[entry.RecordRepository] || !filepath.IsAbs(entry.Root) || filepath.Clean(entry.Root) != entry.Root || entry.Git.SHA256 == "" || seatprofile.ValidateExecutable(entry.Git) != nil {
+			return errWorkLedgerConfig
+		}
+		for _, root := range roots {
+			if root == entry.Root || strings.HasPrefix(root, entry.Root+string(filepath.Separator)) || strings.HasPrefix(entry.Root, root+string(filepath.Separator)) {
+				return errWorkLedgerConfig
+			}
+		}
+		organizations[entry.Organization], repositories[entry.RecordRepository] = true, true
+		roots = append(roots, entry.Root)
+	}
+	installed := make(map[string]*workledger.GitStore, len(config.Stores))
+	for _, entry := range config.Stores {
+		if ctx.Err() != nil {
+			return ctx.Err()
+		}
+		store, err := workledger.NewGitStore(ctx, workledger.GitStoreConfig{Root: entry.Root, GitBinary: entry.Git.Path, GitSHA256: entry.Git.SHA256, Ref: entry.Ref, Organization: entry.Organization, RecordRepository: entry.RecordRepository})
+		if err != nil {
+			return errWorkLedgerConfig
+		}
+		installed[entry.Organization] = store
+	}
+	c.WorkLedgerStores = installed
+	return nil
+}
diff --git a/internal/service/work_ledger_config_test.go b/internal/service/work_ledger_config_test.go
new file mode 100644
index 00000000..3b3e8115
--- /dev/null
+++ b/internal/service/work_ledger_config_test.go
@@ -0,0 +1,169 @@
+package service
+
+import (
+	"context"
+	"crypto/sha256"
+	"encoding/hex"
+	"encoding/json"
+	"os"
+	"os/exec"
+	"path/filepath"
+	"strings"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+	"github.com/zeroemployeeorg/zero-employee/internal/workledger"
+)
+
+func ledgerConfigGitReference(t *testing.T, binary string) seatprofile.FileReference {
+	t.Helper()
+	path, err := filepath.EvalSymlinks(binary)
+	if err != nil {
+		t.Fatal(err)
+	}
+	data, err := os.ReadFile(path)
+	if err != nil {
+		t.Fatal(err)
+	}
+	sum := sha256.Sum256(data)
+	return seatprofile.FileReference{Path: path, SHA256: hex.EncodeToString(sum[:])}
+}
+func ledgerConfigFile(t *testing.T, path string, config workLedgerStoreConfig) (string, string) {
+	t.Helper()
+	data, err := json.Marshal(config)
+	if err != nil {
+		t.Fatal(err)
+	}
+	if err := os.WriteFile(path, data, 0600); err != nil {
+		t.Fatal(err)
+	}
+	sum := sha256.Sum256(data)
+	return path, hex.EncodeToString(sum[:])
+}
+func TestLedgerConfigurationIsPinnedPrivateAtomicAndReadOnly(t *testing.T) {
+	for _, mode := range []string{"valid", "digest", "public", "alias", "duplicate-org", "duplicate-repo", "nested-root", "bad-origin", "bad-git", "second-invalid", "unknown-field", "changed-binary"} {
+		t.Run(mode, func(t *testing.T) {
+			root, err := filepath.EvalSymlinks(t.TempDir())
+			if err != nil {
+				t.Fatal(err)
+			}
+			repo := filepath.Join(root, "repo")
+			if err := os.Mkdir(repo, 0700); err != nil {
+				t.Fatal(err)
+			}
+			ledgerSocketGit(t, repo, "init", "-b", "ledger")
+			if err := os.WriteFile(filepath.Join(repo, "README.md"), []byte("fixture\n"), 0644); err != nil {
+				t.Fatal(err)
+			}
+			ledgerSocketGit(t, repo, "add", "README.md")
+			ledgerSocketGit(t, repo, "commit", "-m", "fixture")
+			ledgerSocketGit(t, repo, "remote", "add", "origin", "https://github.com/owner/org.git")
+			binary, err := exec.LookPath("git")
+			if err != nil {
+				t.Fatal(err)
+			}
+			ref := ledgerConfigGitReference(t, binary)
+			if mode == "changed-binary" {
+				data, err := os.ReadFile(ref.Path)
+				if err != nil {
+					t.Fatal(err)
+				}
+				if err := os.Mkdir(filepath.Join(root, "pinned"), 0700); err != nil {
+					t.Fatal(err)
+				}
+				copied := filepath.Join(root, "pinned", "git")
+				if err := os.WriteFile(copied, data, 0700); err != nil {
+					t.Fatal(err)
+				}
+				ref = ledgerConfigGitReference(t, copied)
+			}
+			entry := workLedgerStoreEntry{Organization: "org", RecordRepository: "owner/org", Root: repo, Ref: "refs/heads/ledger", Git: ref}
+			config := workLedgerStoreConfig{Schema: "zeo.work-ledger-stores/v1", Stores: []workLedgerStoreEntry{entry}}
+			switch mode {
+			case "duplicate-org":
+				other := entry
+				other.RecordRepository = "owner/other"
+				config.Stores = append(config.Stores, other)
+			case "duplicate-repo":
+				other := entry
+				other.Organization = "other"
+				config.Stores = append(config.Stores, other)
+			case "nested-root":
+				other := entry
+				other.Organization = "other"
+				other.RecordRepository = "owner/other"
+				other.Root = filepath.Join(repo, "nested")
+				config.Stores = append(config.Stores, other)
+			case "bad-origin":
+				ledgerSocketGit(t, repo, "remote", "set-url", "origin", "https://github.com/owner/foreign.git")
+			case "bad-git":
+				config.Stores[0].Git.SHA256 = strings.Repeat("0", 64)
+			case "second-invalid":
+				other := entry
+				other.Organization = "other"
+				other.RecordRepository = "owner/other"
+				other.Root = filepath.Join(root, "missing")
+				config.Stores = append(config.Stores, other)
+			}
+			path, digest := ledgerConfigFile(t, filepath.Join(root, "stores.json"), config)
+			if mode == "digest" {
+				digest = strings.Repeat("0", 64)
+			}
+			if mode == "public" {
+				if err := os.Chmod(path, 0644); err != nil {
+					t.Fatal(err)
+				}
+			}
+			if mode == "alias" {
+				alias := filepath.Join(root, "alias.json")
+				if err := os.Symlink(path, alias); err != nil {
+					t.Fatal(err)
+				}
+				path = alias
+			}
+			if mode == "unknown-field" {
+				data, _ := json.Marshal(config)
+				data = append([]byte(`{"caller_grant":true,`), data[1:]...)
+				if err := os.WriteFile(path, data, 0600); err != nil {
+					t.Fatal(err)
+				}
+				sum := sha256.Sum256(data)
+				digest = hex.EncodeToString(sum[:])
+			}
+			before := ledgerSocketGit(t, repo, "rev-parse", "HEAD")
+			c := &Coordinator{WorkLedgerConfigPath: path, WorkLedgerConfigSHA256: digest}
+			err = c.loadWorkLedgerStores(context.Background())
+			accepted := mode == "valid" || mode == "changed-binary"
+			if (err == nil) != accepted {
+				t.Fatalf("configuration result: %v", err)
+			}
+			if !accepted && len(c.WorkLedgerStores) != 0 {
+				t.Fatal("partial mapping installed")
+			}
+			if accepted && len(c.WorkLedgerStores) != 1 {
+				t.Fatal("valid mapping not installed")
+			}
+			if ledgerSocketGit(t, repo, "rev-parse", "HEAD") != before || ledgerSocketGit(t, repo, "status", "--porcelain") != "" {
+				t.Fatal("configuration changed repository")
+			}
+			if _, err := os.Lstat(filepath.Join(repo, ".git", "zeo-work-ledger")); !os.IsNotExist(err) {
+				t.Fatal("loading created a ledger control directory")
+			}
+			if mode == "changed-binary" {
+				f, err := os.OpenFile(ref.Path, os.O_WRONLY|os.O_APPEND, 0)
+				if err != nil {
+					t.Fatal(err)
+				}
+				_, err = f.WriteString("changed executable\n")
+				f.Close()
+				if err != nil {
+					t.Fatal(err)
+				}
+				scope := workledger.Scope{Organization: "org", Project: "project", Stream: "work-ledger", Number: 1, WorkRepository: "owner/runtime", RecordRepository: "owner/org", Issues: []int{719}}
+				if _, err := c.WorkLedgerStores["org"].QueryChain(context.Background(), scope, workledger.ChainQuery{Limit: 1}); err == nil {
+					t.Fatal("changed executable ran after startup pin")
+				}
+			}
+		})
+	}
+}
diff --git a/internal/service/work_ledger_socket_test.go b/internal/service/work_ledger_socket_test.go
index 435429ca..a042a62b 100644
--- a/internal/service/work_ledger_socket_test.go
+++ b/internal/service/work_ledger_socket_test.go
@@ -120,10 +120,6 @@ func TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline(t *testing.
 		t.Fatal(err)
 	}
 	config := workledger.GitStoreConfig{Root: recordRoot, GitBinary: binary, Ref: "refs/heads/ledger", Organization: scope.Organization, RecordRepository: scope.RecordRepository}
-	writer, err := workledger.NewGitStore(context.Background(), config)
-	if err != nil {
-		t.Fatal(err)
-	}
 	project := organization.Project{SchemaVersion: 1, OrganizationID: scope.Organization, ProjectID: scope.Project, Seats: []string{"operator", "principal", "master", "sparring"}}
 	if err := organization.ValidateProject(project); err != nil {
 		t.Fatal("invalid canonical project fixture", err)
@@ -161,7 +157,12 @@ func TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline(t *testing.
 	ep.ProcessIncarnation = run.ProcessIncarnation
 	driver := lifecycle.NewClaudeDriver(os.Args[0], "-test.run=^TestLedgerSocketProviderHelper$")
 	driver.AcceptanceTimeout = time.Millisecond
-	c := &Coordinator{RuntimeRoot: root, controllerInstanceID: run.ControllerInstanceID, WorkLedgerStores: map[string]*workledger.GitStore{scope.Organization: writer}, lifecycle: &lifecycle.Controller{Store: store, Drivers: map[lifecycle.Provider]lifecycle.Driver{lifecycle.ProviderClaude: driver}}}
+	manifest := workLedgerStoreConfig{Schema: "zeo.work-ledger-stores/v1", Stores: []workLedgerStoreEntry{{Organization: scope.Organization, RecordRepository: scope.RecordRepository, Root: recordRoot, Ref: config.Ref, Git: ledgerConfigGitReference(t, binary)}}}
+	configPath, configDigest := ledgerConfigFile(t, filepath.Join(root, "ledger-stores.json"), manifest)
+	c := &Coordinator{RuntimeRoot: root, controllerInstanceID: run.ControllerInstanceID, WorkLedgerConfigPath: configPath, WorkLedgerConfigSHA256: configDigest, lifecycle: &lifecycle.Controller{Store: store, Drivers: map[lifecycle.Provider]lifecycle.Driver{lifecycle.ProviderClaude: driver}}}
+	if err := c.loadWorkLedgerStores(context.Background()); err != nil {
+		t.Fatal("reviewed ledger store configuration refused", err)
+	}
 	api := NewAPIServer(root, c.handle)
 	if err := api.Listen(); err != nil {
 		t.Fatal(err)
diff --git a/internal/workledger/git_store.go b/internal/workledger/git_store.go
index 899ad9f5..8e51340d 100644
--- a/internal/workledger/git_store.go
+++ b/internal/workledger/git_store.go
@@ -23,6 +23,7 @@ import (
 	"github.com/zeroemployeeorg/zero-employee/internal/authoring"
 	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
 	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
 	_ "modernc.org/sqlite"
 )
 
@@ -38,6 +39,7 @@ var gitObjectID = regexp.MustCompile(`^(?:[0-9a-f]{40}|[0-9a-f]{64})$`)
 type GitStore struct {
 	root, git, ref, control  string
 	organization, repository string
+	gitSHA256                string
 	rootInfo                 os.FileInfo
 	after                    func(string) // deterministic interruption boundary for process fixtures
 }
@@ -48,6 +50,7 @@ type GitStoreConfig struct {
 	Ref              string
 	Organization     string
 	RecordRepository string
+	GitSHA256        string
 }
 
 type SOWOperation struct {
@@ -93,7 +96,7 @@ func NewGitStore(ctx context.Context, config GitStoreConfig) (*GitStore, error)
 	if err != nil || resolved != root {
 		return nil, ErrStore
 	}
-	s := &GitStore{root: root, git: gitBinary, ref: ref, rootInfo: info, organization: config.Organization, repository: config.RecordRepository}
+	s := &GitStore{root: root, git: gitBinary, ref: ref, rootInfo: info, organization: config.Organization, repository: config.RecordRepository, gitSHA256: config.GitSHA256}
 	if _, err := s.run(ctx, nil, nil, 4096, "check-ref-format", ref); err != nil {
 		return nil, ErrStore
 	}
@@ -139,6 +142,9 @@ func (b *boundedOutput) Write(p []byte) (int, error) {
 	return b.data.Write(p)
 }
 func (s *GitStore) run(ctx context.Context, env []string, input []byte, limit int, args ...string) ([]byte, error) {
+	if err := s.verifyGit(); err != nil {
+		return nil, err
+	}
 	ctx, cancel := context.WithTimeout(ctx, 30*time.Second)
 	defer cancel()
 	cmd := s.command(ctx, env, args...)
@@ -151,6 +157,15 @@ func (s *GitStore) run(ctx context.Context, env []string, input []byte, limit in
 	}
 	return bytes.Clone(out.data.Bytes()), nil
 }
+
+func (s *GitStore) verifyGit() error {
+	// Legacy library callers retain explicit trusted configuration. The daemon
+	// loader requires this pin; every command revalidates it before execution.
+	if s.gitSHA256 != "" && seatprofile.ValidateExecutable(seatprofile.FileReference{Path: s.git, SHA256: s.gitSHA256}) != nil {
+		return ErrStore
+	}
+	return nil
+}
 func (s *GitStore) head(ctx context.Context) (string, error) {
 	if s.control != "" {
 		dir, err := s.run(ctx, nil, nil, 4096, "rev-parse", "--absolute-git-dir")
@@ -546,6 +561,9 @@ func (s *GitStore) withLaneIndex(ctx context.Context, head string, scope Scope,
 }
 
 func (s *GitStore) walkTree(ctx context.Context, head, dir string, visit func(string, string) error) error {
+	if err := s.verifyGit(); err != nil {
+		return err
+	}
 	ctx, cancel := context.WithCancel(ctx)
 	defer cancel()
 	cmd := s.command(ctx, nil, "ls-tree", "-rz", head, "--", dir)

```

## read-routing-followup.md

```text
# Next implementation: authenticated, audited ledger reads

Source review while qualification runs; no read API implemented by this checkpoint.

The adopted #719 work-ledger design explicitly permits and logs cross-lane reads. Do not reuse the write grant's exact-lane predicate to silently forbid them. Authenticate current managed peer, endpoint/run and exact current bound work session as for writes, then derive the admitted organization and record repository from canonical work admission. Target lane is a selector, never caller-supplied authority. Cross-organization reads need separate explicit policy; the requirement only establishes intra-organization visibility.

Current QueryChain validates full history and pins cursor to a snapshot, but embeds complete Record.Document bytes in a 4 MiB page. JSON base64 expansion and metadata can exceed the 1 MiB socket frame even at one record. A metadata page plus an exact-digest/snapshot document-chunk read can preserve all bytes and pointers with a bounded wire response. Verify the final encoded envelope budget, not just raw chunk size or record count. Cursor/offset locators do not grant access. Fresh clones must continue to read without runtime audit sidecars.

Read audit should retain canonical reader/session/binding, target scope, exact snapshot/query/record range, and outcome without secrets or duplicating raw documents. Audit before returning data, refuse when audit retention fails; stable operation identity must bind request/result for unknown responses and retries. Do not turn audit failures into best-effort unaudited reads. Keep authority recheck after checkout waits/history work and immediately before durable audit/response. Avoid lock inversion: provider transition -> lifecycle admission/run -> organization binding/ownership -> checkout, preserving existing ordering.

Tests must use the actual managed child socket fixture, include cross-lane allowed+logged, foreign organization refused, forged/expired/rebound session refused, audit write failure refusal, replay/cursor mismatch and records large enough to exceed the old frame representation. Reconstructed document bytes must equal the offline committed record hash. Broader lane/blocked/rulings/project projections still need the remaining event kinds.

```
