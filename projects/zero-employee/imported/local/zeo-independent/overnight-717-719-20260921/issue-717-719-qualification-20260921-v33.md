This prepares runtime changes for [org issue #717](https://github.com/rodriveracom/org-zeroemployeeorg/issues/717) and [#719](https://github.com/rodriveracom/org-zeroemployeeorg/issues/719). Both retain implementation and operational work; this remains a draft review checkpoint.

The review path binds admitted source, policy, model and prompt identities to execution ownership, retained findings and organization-journal delivery. Informational GitHub publication uses immutable intent, bounded durable attempts and independent readback. Unknown responses reconcile without repeating a POST or model invocation. Canonical service/effect tests cover restart, accepted-write/lost-reply recovery, unchanged findings, authentication holds and changed-outbox refusal. Findings and publication receipts confer no approval, merge authority or CI success.

Worker changes add generation-bound custody and transport evidence, supervised scheduling hold/drain behavior, and retained ownership when outcomes remain unknown. Version 2 release atomically renames the owner into a generation-specific retired record without overwriting a destination. Explicit finalization can recover from that exact retained owner under the storage reservation without repeating fencing or deleting another owner. Replay preserves timestamps and observation identity; legacy v1 custody is not implicitly migrated.

The context ledger validates scope before IO, serializes writers across processes and verifies records against filenames, scope and exact source links. Immutable writes cannot overwrite history. Summaries require complete source intervals; cursors refuse regression or conflicting replay. Corrupt or aliased evidence is refused with bounded records and inventories.

The work ledger appends attributed, immutable SOW records using schema revision 17 and existing SOW/corpus validators. A packet grant binds lane and verbs. Durable operation intent precedes Git changes; exact retry reconciles the original record and deterministic commit. Private-index Git operations and compare-and-swap refs preserve unrelated staged work and moved refs. Hooks, filters, signing, ambient identity, transport and lazy fetch are excluded. Independently admitted seat processes produce ordered records; fresh local clones retain history offline. Private pinned startup configuration validates every mapping before installation and pins the Git executable before every command.

SOW and message socket verbs require a kernel-authenticated peer in the current managed provider process tree, canonical endpoint/run custody, exact session binding and packet admission. The runtime supplies attribution and lineage, rechecks authority after contention, and retains unknown operation intent. A managed protocol-helper fixture exercises writes, replay, unrelated-parent/foreign-lane refusal and offline clone reads.

Read routes now expose chain/since metadata pages and exact document chunks capped at 256 KiB, with encoded results capped at 512 KiB. Snapshot cursors and complete-history validation prevent changed or corrupt history from yielding partial success. Canonical current reader admission permits cross-lane/project reads within the admitted organization record repository and refuses foreign custody or repositories. Before disclosure, the runtime durably records reader/target identity, snapshot, method, exact request/result hashes and result size in a private audit. No raw document body is copied into that audit. Audit failure refuses the response. Every read attempt has a separate audit ID; the audit does not claim successful socket delivery.

The actual managed-helper socket fixture verifies summaries, document bytes equal to a fresh clone, cross-lane allowed-and-logged behavior, foreign-organization refusal, and refusal when the audit directory is unsafe. The actual socket fixture also reconstructs an approximately 870 KiB Unicode record in four bounded chunks and compares it with a fresh clone; it asserts that the complete record JSON would exceed one frame. Since-query pagination resumes the same snapshot, and an unrelated same-UID parent is refused on reads. Locator misuse and corrupt unreturned history are tested at the storage API. Ruling relationships select a unique highest SOW revision; ambiguous tips and foreign-project receipts refuse. Scoped runtime observations and a prepared native project-status sheet cover part of the visibility work.

SOW command snapshots now retain original charter prose and the current machine event, with earlier events available through immutable predecessor records. A closed, hash-checked marker identifies only the exact prior runtime event suffix. Legacy unmarked prose is preserved in full. Codec validation refuses changed or malformed markers. Regression coverage writes six long reasons, bounds current snapshot size, and verifies every historical reason remains readable. This removes copied-event accumulation; it does not bound a growing claim list or implement distillation.

An existing asynchronous-provider fixture could expire its 100 ms command during store setup, before dispatch, and incorrectly report zero injections as a duplicate-injection failure. It now holds lifecycle time until the provider has entered the stalled call and its real call deadline has elapsed, then advances lifecycle time. The one-injection, responsiveness, inspection and independent-seat assertions remain. Production provider logic is unchanged.

Messages now share the durable append transaction and global hash chain with SOW records. The reader validates both global event continuity and independent SOW revision ancestry; a message between SOW changes does not replace the latest SOW. Optional SOW predecessor metadata preserves old record bytes when no message intervenes. Message source/reply references are checked against committed records before new append and retained-intent recovery.

`ledger.say` uses the same canonical managed-peer/session/packet admission as SOW writes. Recipients must be declared project seats and cannot be the operator. Strict command decoding refuses supplied authority fields and ambiguous recipients. The actual socket fixture verifies message replay, undeclared-recipient and missing-source refusal, foreign-lane refusal, mixed since-query pagination, and SOW closeout after a message. A fresh offline clone verifies the four-record chain and separate SOW ancestry. Messages remain stored data; this does not inject providers or mirror to GitHub.

Message recovery now has real child-process exits at intent, Git-ref, working-record and receipt boundaries. Tests require pending-operation fencing, one recovery commit, stable receipts, clean checkout, SOW continuation, and fresh-clone replay without private journals. Changed body, seat or session conflicts. Separate processes race messages and SOW transitions and retain both records. These are storage fixtures; canonical session admission remains separately tested through the actual socket.

Historical reference validation now traverses referenced lanes iteratively at one Git snapshot, using a temporary disk index for records and references. Every referenced lane's complete history is validated before disclosure, including records outside the requested page. Missing/foreign targets, same-lane forward references and newer target timestamps refuse. A 256-lane memory bound refuses the whole operation when exceeded. Valid reciprocal lane references are covered. Imported message replay resolves references too. Indexes still rebuild per operation.

`ledger.ask` writes a SOW revision of kind `ruling-request`, using the existing `open_questions` shape and `RULING-REQUESTED` status. Exact replay is stable; duplicate IDs refuse. SHIPPED/CLOSEOUT commands refuse unresolved questions, while HANDOVER preserves them. An additional actual managed-socket fixture verifies these behaviors and reads the request and unresolved handover from a fresh clone.

A separate ruling grant binds a v2 organization-scoped Architect packet to one exact request record and question ID. Its admission callback retains canonical session, binding/provider and ownership fences without relaxing ordinary project write scope. Operator/project/legacy/foreign-organization grants refuse. Architect reads retain the exact grant in durable disclosure audits and stay within its record repository. Tests cover changed selectors/identities, closed sessions, grant-copy isolation and durable audit readback. This prepares answer authority; `ledger.rule`, answer records, linked SOW closure and provider routing are not implemented yet.

The exported work-packet contract now includes the closed ruling grant and request-reference definitions, with Architect/@organization constraints. Regression checks cover Go/schema parity and invalid owner, project, digest, question, missing reference and unknown nested fields.

Validation: exact head `265ef0db125563599b5367e455afb35b7432ae72`, base `9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b`, PASSED on the explicitly delegated existing zeoci venue. All contract tests, focused ruling admission/audit/request tests, five provider-stall repetitions, actual managed request socket tests, 13 targeted race packages, six Darwin arm64 test compilation checks and full `make verify` passed. Signed request `326cc2ae26c4dfe813b4f4d080f24f8963dbeafa4afa42fa6442cf89fdfc9dc5`; plan digest `cf1f0a066077381e31986b1746275782bbe37aee1f6e4abb8b3dcae844ec4fe9`. Run: 2026-09-21 19:01:08–19:09:33 UTC. Source/log hashes and post-run clock/custody checks verified. Publication receipt: `sha256:130fcf06cf5f0605ff84e9be6d962e3d8fd8bcae116ec21d23effd0426e7a3e6`.

Two preceding exact-head runs failed: the first exposed missing exported schema parity; the second exposed a compile error in the new contract test. Both were corrected, and both signed failures and logs are retained with the passing evidence. Older passing receipts do not qualify this head.

Remaining: atomic RULING and linked SOW closure, managed Architect answer socket routing, delivery to the Architect, further event kinds and lane/blocked/ruling/project projections, outbound/inbound mirrors, distillation, reusable indexes, and the broader #717/#719 review orchestration and operational acceptance work. The current request writer does not produce answers. Architect admission and audit tests do not establish live provider behavior or actual Architect socket answer execution. A model finding or ledger status grants no execution, approval or merge authority. No live store/charter, controller/worker activation, credential/live owner operation or act9 is included. Linux qualification and Darwin compilation do not establish native macOS/window behavior, containment or power-loss recovery. Both issues remain incomplete and this PR remains a draft checkpoint.

## qualification-notes.md

````text
The initial integrated grant gate failed because the exported work-packet JSON schema lacked the new Go field. Its other targeted race packages passed, but later stages were not reached. The schema fix adds closed definitions for the exact request reference and ruling grant, with Architect/@organization constraints when the grant is present. Its first new contract test had an err redeclaration compile error; the final correction changes that assignment. Both signed failures and logs are retained here. The current exact-head gate runs all contracts first, then focused role/request/audit/socket tests, the targeted race packages, Darwin compilation and full make verify. Older passing request/reference receipts are historical evidence only and cannot qualify this newer head.

Capacity admission stopped before execution while host free space was below 3 GiB. After completed jobs had been archived and retired and no zeoci containers were running, installed fstrim discarded unused blocks only from the existing zeoci root and data filesystems. No files, images, volumes or evidence were deleted; no venue was resized or started. Host available space rose to about 21.6 GiB. The subsequent fresh preflight retained unchanged guest capacities, NTP synchronization and absence of guest-agent CAP_SYS_TIME. This was capacity maintenance, not a native or power-loss qualification result.

````

## receipt.json

````text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"326cc2ae26c4dfe813b4f4d080f24f8963dbeafa4afa42fa6442cf89fdfc9dc5","plan_id":"ci-review-265ef0db-v1","plan_digest":"cf1f0a066077381e31986b1746275782bbe37aee1f6e4abb8b3dcae844ec4fe9","repository":"rodriveracom/zero-employee","head_sha":"265ef0db125563599b5367e455afb35b7432ae72","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"c227349ca3b2503e3150a076da03ccfacabee499fe52bdfd3d20ff0e544222ad","generation":"rulingcontract2","created_at":"2026-09-21T19:00:59.904167Z"},"plan_digest":"cf1f0a066077381e31986b1746275782bbe37aee1f6e4abb8b3dcae844ec4fe9","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-21T19:01:08.211962Z","completed_at":"2026-09-21T19:09:33.732059Z","log_digest":"e2f436abd0f4a40d600b87f067ffc8f3d8f326c0454e31a9567f8d29f213f1c1","log_bytes":24927,"signature":"4d43JvlTqstO1DocoOfRVF6wA7Bj21dzu9MHaxnv/0CuvR3KMOmetowEm75o+WhuPEpXUF+OFx6zzytDQvnUCg=="}

````

## publication.json

````text
{"receipt_digest":"sha256:130fcf06cf5f0605ff84e9be6d962e3d8fd8bcae116ec21d23effd0426e7a3e6","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"326cc2ae26c4dfe813b4f4d080f24f8963dbeafa4afa42fa6442cf89fdfc9dc5","sha":"265ef0db125563599b5367e455afb35b7432ae72","state":"PUBLISHED"}

````

## gate-plan.json

````text
{
  "check_name": "ci/zeo/runtime",
  "colima": {
    "path": "/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima",
    "sha256": "55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf"
  },
  "commands": [
    "mkdir -m 0777 /tmp/zeo-publication",
    "chown -R nobody:$(id -g nobody) /woodpecker/src",
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocket -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-265ef0db-v1",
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

## preflight.txt

````text
Mon Sep 21 19:00:59 UTC 2026
Filesystem     1K-blocks     Used Available Use% Mounted on
/dev/root       19221248 17889456   1315408  94% /
/dev/vdb1       40971488 15176808  23681248  40% /var/lib/docker
synchronized-no-containers-no-CAP_SYS_TIME

````

## host-capacity.txt

````text
Filesystem   1024-blocks      Used Available Capacity iused     ifree %iused  Mounted on
/dev/disk3s5   482797652 438231168  20942544    96% 3845314 209425440    2%   /System/Volumes/Data

````

## post-clock.txt

````text
Mon Sep 21 19:13:21 UTC 2026
yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1K-blocks     Used Available Use% Mounted on
/dev/root       19221248 17970164   1234700  94% /
/dev/vdb1       40971488 15176820  23681236  40% /var/lib/docker

````

## failed-schema-receipt.json

````text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"4fba4a024655bf6826169500ea9ef78a55b625596288aec3643b27f119757fcc","plan_id":"ci-review-e5f75e4f-v1","plan_digest":"23813fa30419908bd40416d8c6bea730b700399c20e900b6edf282299ccd3bb1","repository":"rodriveracom/zero-employee","head_sha":"e5f75e4f5159aa629a9ebd179037365ab2e09882","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"01fbf49c2c79d38fa8188c072c3d7dbaa12f30f47ad491225adf76d45ccd6f06","generation":"rulingauthority1","created_at":"2026-09-21T18:51:54.638994Z"},"plan_digest":"23813fa30419908bd40416d8c6bea730b700399c20e900b6edf282299ccd3bb1","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"FAILED","exit_code":1,"started_at":"2026-09-21T18:52:02.369395Z","completed_at":"2026-09-21T18:54:34.370524Z","log_digest":"679c983f86171d49a423bf18595c43505fd4bc75d8b441e799685ca8d984dfb5","log_bytes":5720,"signature":"bXyB2XDZDIR8FWzy2jqO53j29z4gsLxFBStC7yWNVLBtqmbB0oQoRMZHySEsXDymrtr9aZUQIU+2021h3e3iBQ=="}

````

## failed-schema.log

````text
Note: switching to 'e5f75e4f5159aa629a9ebd179037365ab2e09882'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "e5f75e4f5159aa629a9ebd179037365ab2e09882"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocket -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading modernc.org/sqlite v1.57.0
[verification:L10:0s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L11:0s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:1s] go: downloading github.com/google/uuid v1.6.0
[verification:L13:5s] go: downloading modernc.org/libc v1.74.4
[verification:L14:8s] go: downloading modernc.org/mathutil v1.7.1
[verification:L15:8s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L16:8s] go: downloading modernc.org/memory v1.11.0
[verification:L17:8s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L18:31s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	1.113s
[verification:L19:34s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	2.412s
[verification:L20:38s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.248s
[verification:L21:46s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	2.519s
[verification:L22:46s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L23:47s] go: downloading golang.org/x/text v0.14.0
[verification:L24:51s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.029s
[verification:L25:51s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.341s
[verification:L26:82s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	30.474s
[verification:L27:82s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.121s
[verification:L28:82s] --- FAIL: TestGoJSONFieldsMatchSchemaProperties (0.00s)
[verification:L29:82s]     contracts_test.go:300: organization_work_packet.schema.json lacks property for Go field work_ledger_ruling_admission
[verification:L30:82s] FAIL
[verification:L31:82s] FAIL	github.com/zeroemployeeorg/zero-employee/contracts	0.296s
[verification:L32:82s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.023s
[verification:L33:82s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.897s
[verification:L34:82s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.723s
[verification:L35:82s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.032s
[verification:L36:104s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	23.062s
[verification:L37:150s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	68.306s
[verification:L38:150s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.102s
[verification:L39:150s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	41.149s
[verification:L40:150s] FAIL
uuid=01M32MZ649B5HGHTB8E7A9CA64: exit code 1

{"level":"fatal","error":"uuid=01M32MZ649B5HGHTB8E7A9CA64: exit code 1","time":"2026-09-21T19:54:34+01:00","message":"error running cli"}

````

## failed-contract-fixture-receipt.json

````text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"94fc39d06937270583d0d76f7385385265a8ad3ebfc02ce49bc472be7ae2cfa6","plan_id":"ci-review-1d5f481e-v1","plan_digest":"4b9f542d7b31c3e64c3dc316075d55c567795c27417466c10acf4b45e3fa0181","repository":"rodriveracom/zero-employee","head_sha":"1d5f481e041cbd0b02031b67bacb0c2a601371b8","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"5bb76af22a119352c5b50f3efd8563f644b7746722c437b4d5c7fae416ce2c83","generation":"rulingcontract1","created_at":"2026-09-21T18:58:43.466903Z"},"plan_digest":"4b9f542d7b31c3e64c3dc316075d55c567795c27417466c10acf4b45e3fa0181","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"FAILED","exit_code":1,"started_at":"2026-09-21T18:58:52.63658Z","completed_at":"2026-09-21T18:59:29.758395Z","log_digest":"d9a8ab8e816751ca3dc7dda8ba7260d14ce8a77b26ffcc5dbeafdf7465d7f2c7","log_bytes":4196,"signature":"OZG5jFG2Bxacq8t4P5AZX3DYHhu/dGMd02WzzHwN7uFzvzaRC+ai6EwT2aczq4YJVEx9/ZfnGSfvtuLGKBJVDw=="}

````

## failed-contract-fixture.log

````text
Note: switching to '1d5f481e041cbd0b02031b67bacb0c2a601371b8'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "1d5f481e041cbd0b02031b67bacb0c2a601371b8"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocket -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L9:0s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L10:0s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L11:0s] go: downloading modernc.org/sqlite v1.57.0
[verification:L12:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L13:1s] go: downloading golang.org/x/text v0.14.0
[verification:L14:3s] go: downloading github.com/google/uuid v1.6.0
[verification:L15:7s] go: downloading modernc.org/libc v1.74.4
[verification:L16:11s] go: downloading modernc.org/mathutil v1.7.1
[verification:L17:11s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L18:11s] go: downloading modernc.org/memory v1.11.0
[verification:L19:11s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L20:33s] # github.com/zeroemployeeorg/zero-employee/contracts [github.com/zeroemployeeorg/zero-employee/contracts.test]
[verification:L21:33s] contracts/ruling_admission_test.go:67:8: no new variables on left side of :=
[verification:L22:35s] FAIL	github.com/zeroemployeeorg/zero-employee/contracts [build failed]
[verification:L23:35s] FAIL
uuid=01M32NBPQZXC47M8VTQ77GK7JX: exit code 1

{"level":"fatal","error":"uuid=01M32NBPQZXC47M8VTQ77GK7JX: exit code 1","time":"2026-09-21T19:59:29+01:00","message":"error running cli"}

````

## prior-reference-receipt.json

````text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"7bc974a6c29e6b36abd4d27248d57cef5e99bb6f96c3ccc1066a9badbb6a0c56","plan_id":"ci-review-30639bbf-v1","plan_digest":"f22116ef094aab5d4a43222d224ed5dcf5863383c17d66f68b8a0745fe1ff29e","repository":"rodriveracom/zero-employee","head_sha":"30639bbf5e776346addcc2bd90a39bd9d92bb671","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"daece8cbbf2b7f3ce5cf1299fbaf27e469b80663a4d71516453b0d32a4f2132d","generation":"referenceclosure1","created_at":"2026-09-21T18:28:41.791522Z"},"plan_digest":"f22116ef094aab5d4a43222d224ed5dcf5863383c17d66f68b8a0745fe1ff29e","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-21T18:28:49.634903Z","completed_at":"2026-09-21T18:37:16.999001Z","log_digest":"609ee26ce0d17dea9d5c845ddf22acf7e80f2c115b2e29b3fcda32d7fa0d6634","log_bytes":24707,"signature":"PqhgbCdCVgD0B96yAQGGF7F0+7HYBIlcf0x/m1XLbo39JNBub+MK6uSt99Nd+/BiCRIZTqEv00ZeiugNiUm6Dg=="}

````

## prior-request-receipt.json

````text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"b77f6905e251f8eccd78eea0c3af7018e80527340954ff476e438ddfa94a8080","plan_id":"ci-review-ae845935-v1","plan_digest":"0df84822cdba6cb2b4bab5ee602ce35c4a97005bf8e523ac9ed887ff516815d2","repository":"rodriveracom/zero-employee","head_sha":"ae8459351bbf080dca04cc53e30044f6e2c2fb79","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"2c777ae7d56222cb56372c8008af881a367cb9795013ea40de972ae0ac65a6d0","generation":"rulingrequest1","created_at":"2026-09-21T18:39:20.066193Z"},"plan_digest":"0df84822cdba6cb2b4bab5ee602ce35c4a97005bf8e523ac9ed887ff516815d2","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-21T18:39:36.476Z","completed_at":"2026-09-21T18:48:26.985522Z","log_digest":"26010de7732d12da1816928052bfafd16b8ff48f229c3e96c8d43d61067ad985","log_bytes":24653,"signature":"s3qqWGSr+zJk2dxiyou85p3oMe+1FMUCgbGtX3tS3iNZte+rHkCYD5o+2UdB1kPauR50sIFCiCFmYtAEKcqIBA=="}

````

## verified-full-gate.log

````text
Note: switching to '265ef0db125563599b5367e455afb35b7432ae72'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "265ef0db125563599b5367e455afb35b7432ae72"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocket -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L9:0s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L10:0s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L11:0s] go: downloading modernc.org/sqlite v1.57.0
[verification:L12:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L13:0s] go: downloading golang.org/x/text v0.14.0
[verification:L14:2s] go: downloading github.com/google/uuid v1.6.0
[verification:L15:5s] go: downloading modernc.org/libc v1.74.4
[verification:L16:9s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L17:9s] go: downloading modernc.org/mathutil v1.7.1
[verification:L18:9s] go: downloading modernc.org/memory v1.11.0
[verification:L19:9s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L20:36s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.328s
[verification:L21:38s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	1.088s
[verification:L22:41s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	2.298s
[verification:L23:44s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.257s
[verification:L24:49s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	2.501s
[verification:L25:51s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.019s
[verification:L26:51s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.336s
[verification:L27:82s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	30.394s
[verification:L28:82s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.119s
[verification:L29:82s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.367s
[verification:L30:82s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.024s
[verification:L31:82s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.957s
[verification:L32:82s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.645s
[verification:L33:82s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.034s
[verification:L34:103s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	23.107s
[verification:L35:151s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	68.584s
[verification:L36:151s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.120s
[verification:L37:151s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	41.403s
[verification:L38:161s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L39:175s] project registry valid
[verification:L40:175s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L41:175s]   zeo-app: PLANNED (verify-app)
[verification:L42:175s] [34mRunning Go Unit 1 gate...(B[m
[verification:L43:221s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	35.951s
[verification:L44:221s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.007s
[verification:L45:221s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.018s
[verification:L46:221s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.011s
[verification:L47:221s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L48:221s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L49:221s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L50:221s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.053s
[verification:L51:221s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L52:221s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.018s
[verification:L53:221s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L54:221s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.015s
[verification:L55:221s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L56:221s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.330s
[verification:L57:221s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.324s
[verification:L58:221s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.208s
[verification:L59:221s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.528s
[verification:L60:221s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.034s
[verification:L61:221s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.127s
[verification:L62:221s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.048s
[verification:L63:222s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.330s
[verification:L64:227s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.760s
[verification:L65:227s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.007s
[verification:L66:227s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.007s
[verification:L67:227s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.614s
[verification:L68:227s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L69:266s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	38.785s
[verification:L70:266s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	3.147s
[verification:L71:266s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.023s
[verification:L72:266s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.009s
[verification:L73:266s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.037s
[verification:L74:266s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.124s
[verification:L75:266s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.483s
[verification:L76:266s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.353s
[verification:L77:266s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	11.300s
[verification:L78:266s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.751s
[verification:L79:267s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.038s
[verification:L80:267s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.016s
[verification:L81:268s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.012s
[verification:L82:271s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.967s
[verification:L83:271s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.020s
[verification:L84:271s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.135s
[verification:L85:272s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.005s
[verification:L86:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	66.501s
[verification:L87:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.318s
[verification:L88:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.041s
[verification:L89:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	3.717s
[verification:L90:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.006s
[verification:L91:338s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	46.616s
[verification:L92:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	127.250s
[verification:L93:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	3.046s
[verification:L94:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.670s
[verification:L95:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.269s
[verification:L96:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.943s
[verification:L97:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.109s
[verification:L98:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	23.165s
[verification:L99:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.015s
[verification:L100:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.407s
[verification:L101:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.022s
[verification:L102:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.037s
[verification:L103:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.098s
[verification:L104:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.079s
[verification:L105:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.006s
[verification:L106:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.016s
[verification:L107:465s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L108:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.006s
[verification:L109:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.501s
[verification:L110:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.007s
[verification:L111:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.700s
[verification:L112:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.073s
[verification:L113:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.207s
[verification:L114:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.041s
[verification:L115:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.481s
[verification:L116:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.365s
[verification:L117:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.439s
[verification:L118:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	19.000s
[verification:L119:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.120s
[verification:L120:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.771s
[verification:L121:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.026s
[verification:L122:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.549s
[verification:L123:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.059s
[verification:L124:465s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.093s
[verification:L125:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	16.448s
[verification:L126:474s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.462s
[verification:L127:492s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.248s
[verification:L128:503s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	28.694s
[verification:L129:503s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.158s
[verification:L130:503s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.865s
[verification:L131:503s] [32m=== make verify-go GREEN ===(B[m
[verification:L132:503s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L133:503s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L134:503s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L135:503s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L136:503s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L137:503s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L138:503s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L139:503s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L140:503s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L141:503s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L142:503s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L143:503s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L144:503s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L145:503s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L146:503s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L147:503s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L148:503s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L149:503s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L150:503s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L151:503s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L152:503s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L153:503s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
[verification:L154:503s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
[verification:L155:503s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L156:503s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L157:503s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L158:503s] ADVISORY /woodpecker/src/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
[verification:L159:503s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L160:503s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L161:503s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L162:503s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L163:503s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L164:503s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L165:503s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L166:503s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L167:503s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L168:503s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
[verification:L169:503s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L170:503s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L171:503s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L172:503s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L173:503s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L174:503s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L175:503s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L176:503s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L177:503s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L178:503s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L179:503s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L180:503s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L181:503s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L182:503s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L183:503s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L184:503s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L185:503s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L186:503s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L187:503s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L188:503s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L189:503s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L190:503s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L191:503s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L192:503s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L193:503s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L194:503s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L195:503s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L196:503s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L197:503s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L198:503s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L199:503s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L200:503s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L201:504s] 
[verification:L202:504s] [32m=== make verify GREEN (registry + active projects) ===(B[m


````

## source-delta.diff

````text
diff --git a/contracts/organization_work_packet.schema.json b/contracts/organization_work_packet.schema.json
index e12acfb0..b55c9eb4 100644
--- a/contracts/organization_work_packet.schema.json
+++ b/contracts/organization_work_packet.schema.json
@@ -1 +1 @@
-{"$id":"https://zeroemployee.org/contracts/organization_work_packet.schema.json","type":"object","additionalProperties":false,"required":["schema_version","packet_id","organization","project_id","mandate_refs","owner_seat","scope","non_goals","dependencies","acceptance_refs","targets","baselines","ownership_key","authorization_id"],"properties":{"schema_version":{"const":1},"packet_id":{"type":"string","minLength":1},"organization":{"type":"string","minLength":1},"project_id":{"type":"string","minLength":1},"mandate_refs":{"type":"array","minItems":1,"items":{"type":"string"}},"owner_seat":{"enum":["operator","principal","master","sparring"]},"scope":{"type":"array","minItems":1,"items":{"type":"string"}},"non_goals":{"type":"array","items":{"type":"string"}},"dependencies":{"type":"array","items":{"type":"string"}},"acceptance_refs":{"type":"array","minItems":1,"items":{"type":"string"}},"targets":{"type":"array","items":{"type":"string"}},"baselines":{"type":"array","minItems":1,"items":{"type":"string"}},"ownership_key":{"type":"string","minLength":1},"authorization_id":{"type":"string","minLength":1},"review_disposition_targets":{"type":"array","maxItems":128,"uniqueItems":true,"items":{"type":"string","pattern":"^review-[a-f0-9]{64}$"}},"review_admission":{"$ref":"#/$defs/review_admission"},"work_ledger_admission":{"$ref":"#/$defs/work_ledger_admission"}},"$defs":{"review_admission":{"type":"object","additionalProperties":false,"required":["repository","review_policy_digest","reviewer_role","model_id","prompt_digest","pull_requests"],"properties":{"repository":{"type":"string","maxLength":200,"pattern":"^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$"},"review_policy_digest":{"type":"string","pattern":"^sha256:[a-f0-9]{64}$"},"reviewer_role":{"type":"string","pattern":"^([A-Za-z0-9][A-Za-z0-9._-]{0,127}|master:[a-z][a-z0-9_-]{0,63})$"},"model_id":{"type":"string","pattern":"^[A-Za-z0-9][A-Za-z0-9._-]{0,127}$"},"prompt_digest":{"type":"string","pattern":"^sha256:[a-f0-9]{64}$"},"pull_requests":{"type":"array","minItems":1,"maxItems":128,"uniqueItems":true,"items":{"type":"integer","minimum":1}}}},"work_ledger_admission":{"type":"object","additionalProperties":false,"required":["schema","scope","verbs"],"properties":{"schema":{"const":"zeo.work-ledger-admission/v1"},"scope":{"$ref":"#/$defs/work_ledger_scope"},"verbs":{"type":"array","minItems":1,"maxItems":10,"uniqueItems":true,"items":{"enum":["open","transition","claim","bind","say","ask","rule","find","distill","close"]}}}},"work_ledger_scope":{"type":"object","additionalProperties":false,"required":["organization","project","stream","number","work_repository","record_repository","issues"],"properties":{"organization":{"type":"string","pattern":"^[A-Za-z0-9][A-Za-z0-9_.:-]{0,127}$"},"project":{"type":"string","maxLength":64,"pattern":"^[a-z0-9]+(?:-[a-z0-9]+)*$"},"stream":{"type":"string","maxLength":64,"pattern":"^[a-z0-9]+(?:-[a-z0-9]+)*$"},"number":{"type":"integer","minimum":1,"maximum":999999},"work_repository":{"type":"string","pattern":"^[A-Za-z0-9][A-Za-z0-9_.-]{0,127}/[A-Za-z0-9][A-Za-z0-9_.-]{0,127}$"},"record_repository":{"type":"string","pattern":"^[A-Za-z0-9][A-Za-z0-9_.-]{0,127}/[A-Za-z0-9][A-Za-z0-9_.-]{0,127}$"},"issues":{"type":"array","minItems":1,"maxItems":128,"uniqueItems":true,"items":{"type":"integer","minimum":1}}}}}}
+{"$id":"https://zeroemployee.org/contracts/organization_work_packet.schema.json","type":"object","additionalProperties":false,"required":["schema_version","packet_id","organization","project_id","mandate_refs","owner_seat","scope","non_goals","dependencies","acceptance_refs","targets","baselines","ownership_key","authorization_id"],"properties":{"schema_version":{"const":1},"packet_id":{"type":"string","minLength":1},"organization":{"type":"string","minLength":1},"project_id":{"type":"string","minLength":1},"mandate_refs":{"type":"array","minItems":1,"items":{"type":"string"}},"owner_seat":{"enum":["operator","principal","master","sparring","architect"]},"scope":{"type":"array","minItems":1,"items":{"type":"string"}},"non_goals":{"type":"array","items":{"type":"string"}},"dependencies":{"type":"array","items":{"type":"string"}},"acceptance_refs":{"type":"array","minItems":1,"items":{"type":"string"}},"targets":{"type":"array","items":{"type":"string"}},"baselines":{"type":"array","minItems":1,"items":{"type":"string"}},"ownership_key":{"type":"string","minLength":1},"authorization_id":{"type":"string","minLength":1},"review_disposition_targets":{"type":"array","maxItems":128,"uniqueItems":true,"items":{"type":"string","pattern":"^review-[a-f0-9]{64}$"}},"review_admission":{"$ref":"#/$defs/review_admission"},"work_ledger_admission":{"$ref":"#/$defs/work_ledger_admission"},"work_ledger_ruling_admission":{"$ref":"#/$defs/work_ledger_ruling_admission"}},"$defs":{"review_admission":{"type":"object","additionalProperties":false,"required":["repository","review_policy_digest","reviewer_role","model_id","prompt_digest","pull_requests"],"properties":{"repository":{"type":"string","maxLength":200,"pattern":"^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$"},"review_policy_digest":{"type":"string","pattern":"^sha256:[a-f0-9]{64}$"},"reviewer_role":{"type":"string","pattern":"^([A-Za-z0-9][A-Za-z0-9._-]{0,127}|master:[a-z][a-z0-9_-]{0,63})$"},"model_id":{"type":"string","pattern":"^[A-Za-z0-9][A-Za-z0-9._-]{0,127}$"},"prompt_digest":{"type":"string","pattern":"^sha256:[a-f0-9]{64}$"},"pull_requests":{"type":"array","minItems":1,"maxItems":128,"uniqueItems":true,"items":{"type":"integer","minimum":1}}}},"work_ledger_admission":{"type":"object","additionalProperties":false,"required":["schema","scope","verbs"],"properties":{"schema":{"const":"zeo.work-ledger-admission/v1"},"scope":{"$ref":"#/$defs/work_ledger_scope"},"verbs":{"type":"array","minItems":1,"maxItems":10,"uniqueItems":true,"items":{"enum":["open","transition","claim","bind","say","ask","rule","find","distill","close"]}}}},"work_ledger_scope":{"type":"object","additionalProperties":false,"required":["organization","project","stream","number","work_repository","record_repository","issues"],"properties":{"organization":{"type":"string","pattern":"^[A-Za-z0-9][A-Za-z0-9_.:-]{0,127}$"},"project":{"type":"string","maxLength":64,"pattern":"^[a-z0-9]+(?:-[a-z0-9]+)*$"},"stream":{"type":"string","maxLength":64,"pattern":"^[a-z0-9]+(?:-[a-z0-9]+)*$"},"number":{"type":"integer","minimum":1,"maximum":999999},"work_repository":{"type":"string","pattern":"^[A-Za-z0-9][A-Za-z0-9_.-]{0,127}/[A-Za-z0-9][A-Za-z0-9_.-]{0,127}$"},"record_repository":{"type":"string","pattern":"^[A-Za-z0-9][A-Za-z0-9_.-]{0,127}/[A-Za-z0-9][A-Za-z0-9_.-]{0,127}$"},"issues":{"type":"array","minItems":1,"maxItems":128,"uniqueItems":true,"items":{"type":"integer","minimum":1}}}},"work_ledger_reference":{"type":"object","additionalProperties":false,"required":["scope","digest"],"properties":{"scope":{"$ref":"#/$defs/work_ledger_scope"},"digest":{"type":"string","pattern":"^sha256:[a-f0-9]{64}$"}}},"work_ledger_ruling_admission":{"type":"object","additionalProperties":false,"required":["schema","request","question_id"],"properties":{"schema":{"const":"zeo.work-ledger-ruling-admission/v1"},"request":{"$ref":"#/$defs/work_ledger_reference"},"question_id":{"type":"string","pattern":"^[A-Za-z0-9][A-Za-z0-9_-]{0,63}$"}}}},"allOf":[{"if":{"required":["work_ledger_ruling_admission"]},"then":{"properties":{"owner_seat":{"const":"architect"},"project_id":{"const":"@organization"}}}}]}
diff --git a/contracts/ruling_admission_test.go b/contracts/ruling_admission_test.go
new file mode 100644
index 00000000..ae1e67d9
--- /dev/null
+++ b/contracts/ruling_admission_test.go
@@ -0,0 +1,73 @@
+package contracts
+
+import (
+	"encoding/json"
+	"os"
+	"strings"
+	"testing"
+
+	"github.com/santhosh-tekuri/jsonschema/v6"
+	"github.com/zeroemployeeorg/zero-employee/internal/workledger"
+)
+
+func TestWorkLedgerRulingAdmissionContract(t *testing.T) {
+	const path = "organization_work_packet.schema.json"
+	assertSchemaDefinitionFields(t, path, "work_ledger_ruling_admission", workledger.RulingAdmission{})
+	assertSchemaDefinitionFields(t, path, "work_ledger_reference", workledger.RecordReference{})
+	raw, err := os.ReadFile(path)
+	if err != nil {
+		t.Fatal(err)
+	}
+	var document any
+	if err := json.Unmarshal(raw, &document); err != nil {
+		t.Fatal(err)
+	}
+	compiler := jsonschema.NewCompiler()
+	if err := compiler.AddResource(path, document); err != nil {
+		t.Fatal(err)
+	}
+	schema, err := compiler.Compile(path)
+	if err != nil {
+		t.Fatal(err)
+	}
+	for _, mode := range []string{"valid", "owner", "project", "digest", "question", "missing-request", "unknown-grant", "unknown-reference", "unknown-scope"} {
+		t.Run(mode, func(t *testing.T) {
+			raw, err := os.ReadFile("fixtures/organization-work-packet-v1.json")
+			if err != nil {
+				t.Fatal(err)
+			}
+			var packet map[string]any
+			if err := json.Unmarshal(raw, &packet); err != nil {
+				t.Fatal(err)
+			}
+			scope := map[string]any{"organization": "zeroemployeeorg", "project": "zero-employee", "stream": "work-ledger", "number": float64(1), "work_repository": "owner/runtime", "record_repository": "owner/org", "issues": []any{float64(717)}}
+			reference := map[string]any{"scope": scope, "digest": "sha256:" + strings.Repeat("a", 64)}
+			grant := map[string]any{"schema": "zeo.work-ledger-ruling-admission/v1", "request": reference, "question_id": "capacity"}
+			packet["owner_seat"] = "architect"
+			packet["project_id"] = "@organization"
+			packet["work_ledger_ruling_admission"] = grant
+			switch mode {
+			case "owner":
+				packet["owner_seat"] = "operator"
+			case "project":
+				packet["project_id"] = "zero-employee"
+			case "digest":
+				reference["digest"] = "unbound"
+			case "question":
+				grant["question_id"] = "bad#id"
+			case "missing-request":
+				delete(grant, "request")
+			case "unknown-grant":
+				grant["all_projects"] = true
+			case "unknown-reference":
+				reference["path"] = "/tmp/foreign"
+			case "unknown-scope":
+				scope["role"] = "operator"
+			}
+			err = schema.Validate(packet)
+			if (err == nil) != (mode == "valid") {
+				t.Fatal("ruling contract boundary", mode, err)
+			}
+		})
+	}
+}
diff --git a/docs/work-ledger-runtime.md b/docs/work-ledger-runtime.md
index 38826eaa..08a03127 100644
--- a/docs/work-ledger-runtime.md
+++ b/docs/work-ledger-runtime.md
@@ -1,9 +1,10 @@
 # Runtime work ledger
 
 The ledger writes attributed, immutable SOW records to an existing organization
-record checkout. Git remains authoritative; SQLite indexes are disposable. Six
+record checkout. Git remains authoritative; SQLite indexes are disposable. Eight
 private-socket write methods are implemented: `ledger.open`, `ledger.transition`,
-`ledger.claim`, `ledger.bind`, `ledger.find`, and `ledger.close`. Other ledger kinds
+`ledger.claim`, `ledger.bind`, `ledger.find`, `ledger.close`, `ledger.say`, and
+`ledger.ask`. Other ledger kinds
 and mirrors remain unfinished.
 
 ## Protected startup configuration
@@ -60,8 +61,54 @@ interruption never discards that intent. An exact retry needs current admission
 and reconciles the same record/commit; a changed request conflicts. Cross-binding
 administrative recovery policy remains to be implemented.
 
+## Messages and mixed history
+
+`ledger.say` accepts a body, sorted unique recipient seat IDs, optional same-lane
+reply reference and scoped source references. The canonical project must declare
+each recipient; operator recipients are refused. Declaration does not establish
+current provider occupancy. A message is stored data, not provider injection or
+GitHub publication. Source locators convey no authority.
+
+Messages have a closed frontmatter schema and content-addressed `EVENT` filenames.
+This is an explicit runtime extension; existing SOW records still use schema 17
+and SOW/corpus validation. All records share one sequence and predecessor chain.
+SOW revisions also retain a separate predecessor when a message intervenes. A
+transition transforms the latest SOW, never the message body. Legacy serialized
+SOW records remain unchanged when no message intervenes.
+
+Message append, retained-intent recovery and fresh-clone operation replay resolve source/reply references in
+committed configured-repository content under the checkout lock. Historical reads
+also validate the complete histories of referenced lanes at the same Git snapshot,
+including references in records outside the requested page. An iterative traversal
+uses a disposable disk index for nodes and edges and visits each lane once. Missing
+or foreign targets, same-lane forward references and targets dated after their
+source refuse the whole operation. The in-memory frontier is capped at 256 lanes;
+exceeding this resource budget refuses without returning a truncated result. The
+index is still rebuilt for each operation; reusable indexes remain unfinished.
+
 ## Read routing and audit
 
+`ledger.ask` appends a `ruling-request` SOW revision with status
+`RULING-REQUESTED` and an `OPEN` entry in the existing `open_questions` shape.
+The caller supplies a question ID, question, reason and evidence references;
+the runtime fixes `requested_from` to `architect`. IDs cannot be reused within
+the retained question list. The request follows the same canonical session and
+packet admission, exact replay and SOW lineage rules as other writes. SHIPPED and
+CLOSEOUT commands refuse while questions remain open; HANDOVER preserves them.
+This records an obligation, not proof of Architect delivery or an answer. Runtime
+routing and `ledger.rule` remain unfinished. The socket fixture separately tests request replay/refusal and an
+offline clone retaining the unresolved question through handover.
+
+An organization-scoped Architect work packet can retain an exact ruling grant:
+one request record (complete lane and content digest) and question ID. Ordinary
+project grants remain project-scoped. The separate admission callback checks the
+v2 organization topology, Architect identity, exact session/binding/provider and
+held work ownership before exposing the canonical grant to a writer. Operator
+and project-seat grants refuse. The writer still must validate the request's open
+question and produce a valid answer; no answer socket method is enabled yet.
+Reads admitted through this grant retain it in the durable disclosure audit and
+allow the usual audited cross-lane reads within the same record repository.
+
 `ledger.chain` and `ledger.since` return metadata pages using the existing
 snapshot cursor. `ledger.document` returns exact document bytes in chunks of
 at most 256 KiB; its locator is an exact commit, record digest, offset and limit.
@@ -89,13 +136,25 @@ are runtime evidence and are not required for reading an offline Git clone.
 
 The isolated Linux fixture loads a pinned private configuration, launches an
 actual managed protocol-helper process, writes through Unix sockets and reads
-three resulting records from a fresh local clone without a GitHub call. It tests
-stable retry and refusal of an unrelated same-UID parent and a foreign lane.
+four resulting records, including a message, from a fresh local clone without a
+GitHub call. It tests stable retry, undeclared recipients, missing sources, and
+refusal of an unrelated same-UID parent and a foreign lane.
 It is not a paid provider/model test or a live organization charter. Darwin
 cross-compilation does not establish native runtime or window behavior.
 
+Storage fixtures terminate message child processes at intent, Git-ref, working
+record and receipt boundaries. They require a competing operation to wait for
+exact recovery, retain one commit and stable receipts, then continue the SOW.
+A fresh clone without private journals must replay the same message receipt and
+refuse a changed body, seat or session. Separate child processes race two messages
+and a message against a SOW transition, checking both bodies and revision lineage.
+These storage children use trusted fixture admission; canonical session/peer
+authorization is tested separately through the managed socket fixture. Process
+exit coverage is not power-loss qualification. Imported-message replay also checks
+valid, missing and foreign source references without changing Git history.
+
 The internal full-document chain API retains its 4 MiB page limit; socket routes
 use metadata and bounded document chunks instead. Reusable indexes, lane/blocked/
-ruling/project projections, rulings/messages/learnings/mirrors and distillation
+ruling/project projections, rulings/learnings/mirrors and distillation
 remain outstanding. Loading storage configuration alone does not complete either
 issue #717 or #719.
diff --git a/internal/organization/work.go b/internal/organization/work.go
index 60f7250b..b10b16a5 100644
--- a/internal/organization/work.go
+++ b/internal/organization/work.go
@@ -16,23 +16,24 @@ import (
 
 // WorkPacket is immutable authorized work; amendments are later records, never edits.
 type WorkPacket struct {
-	WorkLedgerAdmission      *workledger.Admission     `json:"work_ledger_admission,omitempty"`
-	ReviewDispositionTargets []string                  `json:"review_disposition_targets,omitempty"`
-	ReviewAdmission          *reviewartifact.Admission `json:"review_admission,omitempty"`
-	SchemaVersion            int                       `json:"schema_version"`
-	PacketID                 string                    `json:"packet_id"`
-	Organization             string                    `json:"organization"`
-	ProjectID                string                    `json:"project_id"`
-	MandateRefs              []string                  `json:"mandate_refs"`
-	OwnerSeat                string                    `json:"owner_seat"`
-	Scope                    []string                  `json:"scope"`
-	NonGoals                 []string                  `json:"non_goals"`
-	Dependencies             []string                  `json:"dependencies"`
-	AcceptanceRefs           []string                  `json:"acceptance_refs"`
-	Targets                  []string                  `json:"targets"`
-	Baselines                []string                  `json:"baselines"`
-	OwnershipKey             string                    `json:"ownership_key"`
-	AuthorizationID          string                    `json:"authorization_id"`
+	WorkLedgerAdmission       *workledger.Admission       `json:"work_ledger_admission,omitempty"`
+	WorkLedgerRulingAdmission *workledger.RulingAdmission `json:"work_ledger_ruling_admission,omitempty"`
+	ReviewDispositionTargets  []string                    `json:"review_disposition_targets,omitempty"`
+	ReviewAdmission           *reviewartifact.Admission   `json:"review_admission,omitempty"`
+	SchemaVersion             int                         `json:"schema_version"`
+	PacketID                  string                      `json:"packet_id"`
+	Organization              string                      `json:"organization"`
+	ProjectID                 string                      `json:"project_id"`
+	MandateRefs               []string                    `json:"mandate_refs"`
+	OwnerSeat                 string                      `json:"owner_seat"`
+	Scope                     []string                    `json:"scope"`
+	NonGoals                  []string                    `json:"non_goals"`
+	Dependencies              []string                    `json:"dependencies"`
+	AcceptanceRefs            []string                    `json:"acceptance_refs"`
+	Targets                   []string                    `json:"targets"`
+	Baselines                 []string                    `json:"baselines"`
+	OwnershipKey              string                      `json:"ownership_key"`
+	AuthorizationID           string                      `json:"authorization_id"`
 }
 type DeliverySession struct {
 	SchemaVersion     int    `json:"schema_version"`
@@ -86,6 +87,9 @@ type WorkStatus struct {
 }
 
 func (p WorkPacket) Validate(project Project) error {
+	if p.WorkLedgerRulingAdmission != nil && (p.WorkLedgerRulingAdmission.Validate() != nil || ValidateProject(project) != nil || project.SchemaVersion != 2 || project.ProjectID != OrganizationScope || p.OwnerSeat != "architect" || p.WorkLedgerRulingAdmission.Request.Scope.Organization != p.Organization) {
+		return errors.New("organization.work_ledger_ruling_admission_invalid")
+	}
 	if p.WorkLedgerAdmission != nil && (p.WorkLedgerAdmission.Validate() != nil || p.WorkLedgerAdmission.Scope.Organization != p.Organization || p.WorkLedgerAdmission.Scope.Project != p.ProjectID) {
 		return errors.New("organization.work_ledger_admission_invalid")
 	}
diff --git a/internal/organization/work_ledger_read.go b/internal/organization/work_ledger_read.go
index 2a763613..91e80771 100644
--- a/internal/organization/work_ledger_read.go
+++ b/internal/organization/work_ledger_read.go
@@ -11,12 +11,13 @@ import (
 // Target lanes may differ from Lane within this organization record repository;
 // the adopted ledger policy permits cross-lane reads and requires their audit.
 type LedgerReader struct {
-	SessionID         string           `json:"session_id"`
-	PacketID          string           `json:"packet_id"`
-	Seat              string           `json:"seat"`
-	BindingID         string           `json:"binding_id"`
-	ProviderSessionID string           `json:"provider_session_id"`
-	Lane              workledger.Scope `json:"lane"`
+	SessionID         string                      `json:"session_id"`
+	PacketID          string                      `json:"packet_id"`
+	Seat              string                      `json:"seat"`
+	BindingID         string                      `json:"binding_id"`
+	ProviderSessionID string                      `json:"provider_session_id"`
+	Lane              workledger.Scope            `json:"lane"`
+	RulingAdmission   *workledger.RulingAdmission `json:"ruling_admission,omitempty"`
 }
 
 // WithBoundWorkLedgerRead holds canonical binding/ownership fences while the
@@ -31,14 +32,22 @@ func (s Store) WithBoundWorkLedgerRead(project Project, sessionID string, target
 		if session.BindingEventID != bindingID || session.ProviderSessionID != providerSessionID {
 			return errors.New("organization.work_ledger_read_actor_mismatch")
 		}
-		if packet.WorkLedgerAdmission == nil {
+		var lane workledger.Scope
+		var ruling *workledger.RulingAdmission
+		if packet.WorkLedgerAdmission != nil {
+			lane = packet.WorkLedgerAdmission.Scope
+		} else if packet.WorkLedgerRulingAdmission != nil && session.Seat == "architect" && project.ProjectID == OrganizationScope {
+			copy := *packet.WorkLedgerRulingAdmission
+			copy.Request.Scope.Issues = slices.Clone(copy.Request.Scope.Issues)
+			ruling = &copy
+			lane = copy.Request.Scope
+		} else {
 			return errors.New("organization.work_ledger_read_scope_refused")
 		}
-		lane := packet.WorkLedgerAdmission.Scope
 		if lane.Organization != target.Organization || lane.RecordRepository != target.RecordRepository {
 			return errors.New("organization.work_ledger_read_scope_refused")
 		}
 		lane.Issues = slices.Clone(lane.Issues)
-		return readAndAudit(LedgerReader{SessionID: session.SessionID, PacketID: packet.PacketID, Seat: session.Seat, BindingID: session.BindingEventID, ProviderSessionID: session.ProviderSessionID, Lane: lane}, recheck)
+		return readAndAudit(LedgerReader{SessionID: session.SessionID, PacketID: packet.PacketID, Seat: session.Seat, BindingID: session.BindingEventID, ProviderSessionID: session.ProviderSessionID, Lane: lane, RulingAdmission: ruling}, recheck)
 	})
 }
diff --git a/internal/organization/work_ledger_ruling.go b/internal/organization/work_ledger_ruling.go
new file mode 100644
index 00000000..96db1b29
--- /dev/null
+++ b/internal/organization/work_ledger_ruling.go
@@ -0,0 +1,28 @@
+package organization
+
+import (
+	"errors"
+	"slices"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/workledger"
+)
+
+// WithBoundWorkLedgerRulingSession permits one project-lane answer from the
+// organization Architect. It does not relax ordinary project write admission.
+// Exact process/provider custody must already be fenced by the runtime caller.
+func (s Store) WithBoundWorkLedgerRulingSession(project Project, sessionID string, request workledger.RecordReference, question, capsule string, subject int64, bindingID, providerSessionID string, commit func(workledger.RulingAdmission, string, func() error) error) (Receipt, error) {
+	if commit == nil || ValidateProject(project) != nil || project.SchemaVersion != 2 || project.ProjectID != OrganizationScope || bindingID == "" || providerSessionID == "" {
+		return refused(sessionID, errors.New("organization.work_ledger_ruling_request_invalid")), nil
+	}
+	return s.withGuardedCanonicalWorkSession(project, sessionID, capsule, subject, "work_ledger_ruling", func(packet WorkPacket, session DeliverySession, recheck func() error) error {
+		if session.Seat != "architect" || session.BindingEventID != bindingID || session.ProviderSessionID != providerSessionID {
+			return errors.New("organization.work_ledger_ruling_actor_mismatch")
+		}
+		if packet.WorkLedgerRulingAdmission == nil || !packet.WorkLedgerRulingAdmission.Allows(request, question) {
+			return errors.New("organization.work_ledger_ruling_scope_refused")
+		}
+		canonical := *packet.WorkLedgerRulingAdmission
+		canonical.Request.Scope.Issues = slices.Clone(canonical.Request.Scope.Issues)
+		return commit(canonical, session.Seat, recheck)
+	})
+}
diff --git a/internal/organization/work_ledger_ruling_test.go b/internal/organization/work_ledger_ruling_test.go
new file mode 100644
index 00000000..a5b86d4a
--- /dev/null
+++ b/internal/organization/work_ledger_ruling_test.go
@@ -0,0 +1,145 @@
+package organization
+
+import (
+	"reflect"
+	"strings"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/workledger"
+)
+
+func rulingSessionFixture(t *testing.T) (Store, Project, BindingEvent, WorkPacket, DeliverySession) {
+	t.Helper()
+	s := Store{Root: t.TempDir()}
+	p := Project{SchemaVersion: 2, OrganizationID: "zeroemployeeorg", ProjectID: OrganizationScope, Seats: []string{"operator", "architect"}}
+	b := binding("architect-binding", "architect", "architect-capsule", 103)
+	b.ProjectID = OrganizationScope
+	if r, err := s.Bind(p, b); err != nil || r.Decision != "AUTHORIZED" {
+		t.Fatal("architect binding", r, err)
+	}
+	grant := &workledger.RulingAdmission{Schema: "zeo.work-ledger-ruling-admission/v1", Request: workledger.RecordReference{Scope: workledger.Scope{Organization: p.OrganizationID, Project: "zero-employee", Stream: "work-ledger", Number: 1, WorkRepository: "owner/runtime", RecordRepository: "owner/org", Issues: []int{717, 719}}, Digest: "sha256:" + strings.Repeat("a", 64)}, QuestionID: "capacity"}
+	packet := WorkPacket{SchemaVersion: 1, PacketID: "ruling-packet", Organization: p.OrganizationID, ProjectID: p.ProjectID, OwnerSeat: "architect", MandateRefs: []string{"ruling-mandate"}, Scope: []string{"answer-one-question"}, AcceptanceRefs: []string{"request-resolved"}, Baselines: []string{grant.Request.Digest}, OwnershipKey: "ruling-work", AuthorizationID: "ruling-admission", WorkLedgerRulingAdmission: grant}
+	if r, err := s.AdmitPacket(p, packet, b.CapsuleID, b.GitHubSubjectID); err != nil || r.Decision != "AUTHORIZED" {
+		t.Fatal("ruling packet", r, err)
+	}
+	session := DeliverySession{SchemaVersion: 1, SessionID: "ruling-session", PacketID: packet.PacketID, Seat: b.Seat, BindingEventID: b.EventID, ProviderSessionID: b.ProviderSessionID, OpenedAt: time.Now().UTC().Format(time.RFC3339Nano)}
+	if r, err := s.OpenSession(p, packet, session, b.CapsuleID, b.GitHubSubjectID); err != nil || r.Decision != "AUTHORIZED" {
+		t.Fatal("ruling session", r, err)
+	}
+	return s, p, b, packet, session
+}
+
+func TestRulingAdmissionBindsArchitectAndExactRequest(t *testing.T) {
+	for _, mode := range []string{"valid", "digest", "question", "lane", "repository", "binding", "provider", "capsule", "subject", "closed-session"} {
+		t.Run(mode, func(t *testing.T) {
+			s, p, b, packet, session := rulingSessionFixture(t)
+			request := packet.WorkLedgerRulingAdmission.Request
+			question := packet.WorkLedgerRulingAdmission.QuestionID
+			bindingID, provider, capsule, subject := b.EventID, b.ProviderSessionID, b.CapsuleID, b.GitHubSubjectID
+			switch mode {
+			case "digest":
+				request.Digest = "sha256:" + strings.Repeat("b", 64)
+			case "question":
+				question = "another"
+			case "lane":
+				request.Scope.Stream = "another"
+			case "repository":
+				request.Scope.RecordRepository = "foreign/org"
+			case "binding":
+				bindingID = "replacement"
+			case "provider":
+				provider = "replacement"
+			case "capsule":
+				capsule = "foreign"
+			case "subject":
+				subject++
+			case "closed-session":
+				claim, ok, err := s.OwnershipStatusFor(packet.OwnershipKey)
+				if err != nil || !ok {
+					t.Fatal(err)
+				}
+				if r, err := s.CloseSession(p, packet, session, claim.Epoch, b.CapsuleID, b.GitHubSubjectID, time.Now().UTC().Format(time.RFC3339Nano)); err != nil || r.Decision != "AUTHORIZED" {
+					t.Fatal(r, err)
+				}
+			}
+			calls := 0
+			receipt, err := s.WithBoundWorkLedgerRulingSession(p, session.SessionID, request, question, capsule, subject, bindingID, provider, func(grant workledger.RulingAdmission, seat string, recheck func() error) error {
+				calls++
+				if seat != "architect" || !reflect.DeepEqual(grant, *packet.WorkLedgerRulingAdmission) {
+					t.Fatal("caller controlled ruling authority")
+				}
+				grant.Request.Scope.Issues[0] = 999
+				return recheck()
+			})
+			if mode == "valid" {
+				if err != nil || receipt.Decision != "AUTHORIZED" || calls != 1 {
+					t.Fatal(receipt, err, calls)
+				}
+			} else if calls != 0 || (err == nil && receipt.Decision != "REFUSED") {
+				t.Fatal("ruling admission bypass", receipt, err, calls)
+			}
+			var retained WorkPacket
+			if err := s.readAnalysisWork("packets", packet.PacketID, &retained); err != nil || !reflect.DeepEqual(retained, packet) {
+				t.Fatal("ruling grant mutated", err)
+			}
+		})
+	}
+}
+
+func TestRulingGrantCannotBecomeProjectOrOperatorAuthority(t *testing.T) {
+	_, p, _, packet, _ := rulingSessionFixture(t)
+	for _, mode := range []string{"operator", "project", "legacy", "foreign-organization"} {
+		t.Run(mode, func(t *testing.T) {
+			altered, project := packet, p
+			grant := *packet.WorkLedgerRulingAdmission
+			altered.WorkLedgerRulingAdmission = &grant
+			switch mode {
+			case "operator":
+				altered.OwnerSeat = "operator"
+			case "project":
+				project = Project{SchemaVersion: 2, OrganizationID: p.OrganizationID, ProjectID: "zero-employee", Seats: []string{"principal", "steward", "sparring", "master:build"}}
+				altered.ProjectID = project.ProjectID
+				altered.OwnerSeat = "master:build"
+			case "legacy":
+				project.SchemaVersion = 1
+			case "foreign-organization":
+				grant.Request.Scope.Organization = "foreign"
+			}
+			if altered.Validate(project) == nil {
+				t.Fatal("invalid ruling authority accepted")
+			}
+		})
+	}
+}
+
+func TestArchitectRulingReadRetainsGrantAndRepositoryBoundary(t *testing.T) {
+	s, p, b, packet, session := rulingSessionFixture(t)
+	for _, foreign := range []bool{false, true} {
+		target := packet.WorkLedgerRulingAdmission.Request.Scope
+		target.Stream = "evidence-lane"
+		if foreign {
+			target.RecordRepository = "foreign/org"
+		}
+		calls := 0
+		receipt, err := s.WithBoundWorkLedgerRead(p, session.SessionID, target, b.CapsuleID, b.GitHubSubjectID, b.EventID, b.ProviderSessionID, func(reader LedgerReader, recheck func() error) error {
+			calls++
+			if reader.Seat != "architect" || !reflect.DeepEqual(reader.RulingAdmission, packet.WorkLedgerRulingAdmission) || !reflect.DeepEqual(reader.Lane, packet.WorkLedgerRulingAdmission.Request.Scope) {
+				t.Fatal("ruling read lost canonical grant")
+			}
+			reader.RulingAdmission.Request.Scope.Issues[0] = 999
+			return recheck()
+		})
+		if foreign {
+			if calls != 0 || (err == nil && receipt.Decision != "REFUSED") {
+				t.Fatal("foreign ruling read admitted", receipt, err)
+			}
+		} else if err != nil || receipt.Decision != "AUTHORIZED" || calls != 1 {
+			t.Fatal(receipt, err, calls)
+		}
+	}
+	var retained WorkPacket
+	if err := s.readAnalysisWork("packets", packet.PacketID, &retained); err != nil || !reflect.DeepEqual(retained, packet) {
+		t.Fatal("read mutated ruling grant", err)
+	}
+}
diff --git a/internal/service/work_ledger.go b/internal/service/work_ledger.go
index b39da125..44f0f55e 100644
--- a/internal/service/work_ledger.go
+++ b/internal/service/work_ledger.go
@@ -35,7 +35,7 @@ func (c *Coordinator) handleWorkLedger(ctx context.Context, request RequestEnvel
 	switch verb {
 	case "chain", "since", "document":
 		return c.handleWorkLedgerRead(ctx, request)
-	case "open", "transition", "claim", "bind", "find", "close", "say":
+	case "open", "transition", "claim", "bind", "find", "close", "say", "ask":
 	default:
 		return responseError("ledger.method_refused", errWorkLedgerRefused)
 	}
diff --git a/internal/service/work_ledger_read.go b/internal/service/work_ledger_read.go
index aae3ed36..679f2bbf 100644
--- a/internal/service/work_ledger_read.go
+++ b/internal/service/work_ledger_read.go
@@ -112,7 +112,7 @@ func (c *Coordinator) handleWorkLedgerRead(ctx context.Context, request RequestE
 				if err != nil || len(encoded) > workledger.MaxWireBytes {
 					return errWorkLedgerRefused
 				}
-				identity := workledger.ReadIdentity{SessionID: reader.SessionID, PacketID: reader.PacketID, Seat: reader.Seat, BindingID: reader.BindingID, ProviderSessionID: reader.ProviderSessionID, Lane: reader.Lane}
+				identity := workledger.ReadIdentity{SessionID: reader.SessionID, PacketID: reader.PacketID, Seat: reader.Seat, BindingID: reader.BindingID, ProviderSessionID: reader.ProviderSessionID, Lane: reader.Lane, RulingAdmission: reader.RulingAdmission}
 				if _, err := store.AuditRead(ctx, identity, input.Scope, method, commit, request.Params, encoded, guard); err != nil {
 					return err
 				}
diff --git a/internal/service/work_ledger_socket_test.go b/internal/service/work_ledger_socket_test.go
index 9ad4592a..c89f6bbb 100644
--- a/internal/service/work_ledger_socket_test.go
+++ b/internal/service/work_ledger_socket_test.go
@@ -13,6 +13,7 @@ import (
 	"time"
 
 	"github.com/zeroemployeeorg/zero-employee/internal/authoring"
+	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
 	"github.com/zeroemployeeorg/zero-employee/internal/domain"
 	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
 	"github.com/zeroemployeeorg/zero-employee/internal/organization"
@@ -24,6 +25,7 @@ type ledgerSocketFixture struct {
 	AuditDirectory string
 	Input          workLedgerRequest
 	LargeScope     workledger.Scope
+	Ask            bool
 }
 type ledgerSocketOutcome struct {
 	Replies       []ResponseEnvelope
@@ -67,6 +69,27 @@ func TestLedgerSocketProviderHelper(t *testing.T) {
 		return true
 	}
 	open := workledger.OpenCommand{Title: "Socket work", DoneWhen: "A managed seat writes a complete offline chain.", Body: "# Socket charter\n"}
+	finish := func() {
+		encoded, _ := json.Marshal(result)
+		if err := os.WriteFile(fixture.Result, encoded, 0600); err != nil {
+			t.Fatal(err)
+		}
+		// Keep this managed provider alive through response/readback.
+		scanner.Scan()
+	}
+	if fixture.Ask {
+		ask := workledger.AskCommand{ID: "capacity", Question: "Which capacity is admitted?", Reason: "Retain the unresolved obligation."}
+		call("open", "open", open, false)
+		call("ask", "ask", ask, false)
+		call("ask", "ask", ask, false)
+		call("ask", "duplicate", ask, false)
+		call("ask", "foreign", ask, true)
+		call("transition", "ship", workledger.StateCommand{Status: "SHIPPED", Reason: "Must refuse while the question is open."}, false)
+		call("close", "close", workledger.StateCommand{Status: "CLOSEOUT", Reason: "Must refuse unresolved closeout.", Evidence: []string{"fixture"}}, false)
+		call("close", "handover", workledger.StateCommand{Status: "HANDOVER", Reason: "Preserve the question for a successor.", Evidence: []string{"fixture"}}, false)
+		finish()
+		return
+	}
 	ok := call("open", "open", open, false) && call("open", "open", open, false) && call("transition", "progress", workledger.StateCommand{Status: "PROGRESS", Reason: "Work via the private socket."}, false) && call("transition", "foreign", workledger.StateCommand{Status: "PROGRESS", Reason: "Must refuse another lane."}, true)
 	if ok {
 		encoded, _ := json.Marshal(result.Replies[0].Result)
@@ -154,12 +177,7 @@ func TestLedgerSocketProviderHelper(t *testing.T) {
 			offset = *chunk.NextOffset
 		}
 	}
-	encoded, _ := json.Marshal(result)
-	if err := os.WriteFile(fixture.Result, encoded, 0600); err != nil {
-		t.Fatal(err)
-	}
-	// Keep this managed provider alive through every response/readback.
-	scanner.Scan()
+	finish()
 }
 
 func ledgerSocketGit(t *testing.T, root string, args ...string) string {
@@ -179,6 +197,15 @@ func ledgerSocketGit(t *testing.T, root string, args ...string) string {
 	return strings.TrimSpace(string(out))
 }
 func TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline(t *testing.T) {
+	testManagedLedgerSocket(t, false)
+}
+
+func TestManagedSeatRequestsRulingOverActualSocket(t *testing.T) {
+	testManagedLedgerSocket(t, true)
+}
+
+func testManagedLedgerSocket(t *testing.T, ask bool) {
+	t.Helper()
 	root, err := os.MkdirTemp("/tmp", "zeo-ledger-")
 	if err != nil {
 		t.Fatal(err)
@@ -222,7 +249,7 @@ func TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline(t *testing.
 		}
 	}
 	check(journal.Bind(project, binding))
-	packet := organization.WorkPacket{SchemaVersion: 1, PacketID: "packet-ledger", Organization: scope.Organization, ProjectID: scope.Project, OwnerSeat: binding.Seat, MandateRefs: []string{"fixture-mandate"}, Scope: []string{"ledger"}, AcceptanceRefs: []string{"offline-chain"}, Baselines: []string{"charter"}, OwnershipKey: "ledger-work", AuthorizationID: "fixture-admission", WorkLedgerAdmission: &workledger.Admission{Schema: "zeo.work-ledger-admission/v1", Scope: scope, Verbs: []string{"close", "open", "say", "transition"}}}
+	packet := organization.WorkPacket{SchemaVersion: 1, PacketID: "packet-ledger", Organization: scope.Organization, ProjectID: scope.Project, OwnerSeat: binding.Seat, MandateRefs: []string{"fixture-mandate"}, Scope: []string{"ledger"}, AcceptanceRefs: []string{"offline-chain"}, Baselines: []string{"charter"}, OwnershipKey: "ledger-work", AuthorizationID: "fixture-admission", WorkLedgerAdmission: &workledger.Admission{Schema: "zeo.work-ledger-admission/v1", Scope: scope, Verbs: []string{"ask", "close", "open", "say", "transition"}}}
 	check(journal.AdmitPacket(project, packet, binding.CapsuleID, binding.GitHubSubjectID))
 	session := organization.DeliverySession{SchemaVersion: 1, SessionID: "session-ledger", PacketID: packet.PacketID, Seat: binding.Seat, BindingEventID: binding.EventID, ProviderSessionID: binding.ProviderSessionID, OpenedAt: now.Format(time.RFC3339Nano)}
 	check(journal.OpenSession(project, packet, session, binding.CapsuleID, binding.GitHubSubjectID))
@@ -273,7 +300,7 @@ func TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline(t *testing.
 	served := make(chan error, 1)
 	go func() { served <- api.Serve(ctx) }()
 	defer func() { cancel(); api.Close(); <-served }()
-	fixture := ledgerSocketFixture{Socket: api.SocketPath(), Result: filepath.Join(root, "result.json"), AuditDirectory: filepath.Join(recordRoot, ".git", "zeo-work-ledger", "reads"), Input: workLedgerRequest{EndpointID: ep.EndpointID, SessionID: session.SessionID, Scope: scope}, LargeScope: largeScope}
+	fixture := ledgerSocketFixture{Socket: api.SocketPath(), Result: filepath.Join(root, "result.json"), AuditDirectory: filepath.Join(recordRoot, ".git", "zeo-work-ledger", "reads"), Input: workLedgerRequest{EndpointID: ep.EndpointID, SessionID: session.SessionID, Scope: scope}, LargeScope: largeScope, Ask: ask}
 	encoded, _ := json.Marshal(fixture)
 	fixturePath := filepath.Join(root, "fixture.json")
 	if err := os.WriteFile(fixturePath, encoded, 0600); err != nil {
@@ -314,6 +341,45 @@ func TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline(t *testing.
 		}
 		time.Sleep(10 * time.Millisecond)
 	}
+	if ask {
+		if outcome.Error != "" || len(outcome.Replies) != 8 {
+			t.Fatalf("ruling socket outcome %+v", outcome)
+		}
+		for i, reply := range outcome.Replies {
+			if (reply.Error != nil) != (i >= 3 && i <= 6) {
+				t.Fatalf("unexpected ruling reply %d: %+v", i, reply)
+			}
+		}
+		if !reflect.DeepEqual(outcome.Replies[1].Result, outcome.Replies[2].Result) {
+			t.Fatal("ruling request replay changed")
+		}
+		clone := filepath.Join(root, "clone")
+		ledgerSocketGit(t, recordRoot, "clone", "--no-hardlinks", recordRoot, clone)
+		ledgerSocketGit(t, clone, "remote", "set-url", "origin", "https://github.com/owner/org.git")
+		config.Root = clone
+		offline, err := workledger.NewGitStore(ctx, config)
+		if err != nil {
+			t.Fatal(err)
+		}
+		page, err := offline.QueryChain(ctx, scope, workledger.ChainQuery{Limit: 64})
+		if err != nil || len(page.Records) != 3 || page.Records[1].Envelope.Kind != "ruling-request" {
+			t.Fatal("offline ruling request chain", err)
+		}
+		for i, record := range page.Records {
+			if record.Envelope.Seat != "master" || record.Envelope.Sequence != uint64(i+1) {
+				t.Fatal("request lost canonical attribution")
+			}
+		}
+		fields, _, err := corpus.ParseFrontmatter(page.Records[2].Document)
+		if err != nil || fields["status"] != "HANDOVER" {
+			t.Fatal("handover lost request", err)
+		}
+		questions, ok := fields["open_questions"].([]any)
+		if !ok || len(questions) != 1 || questions[0].(map[string]any)["status"] != "OPEN" || questions[0].(map[string]any)["requested_from"] != "architect" {
+			t.Fatal("handover resolved or misrouted the request")
+		}
+		return
+	}
 	if outcome.Error != "" || len(outcome.Replies) != 10 {
 		t.Fatalf("socket outcome %+v", outcome)
 	}
diff --git a/internal/workledger/command.go b/internal/workledger/command.go
index b0b06ea5..81f6220d 100644
--- a/internal/workledger/command.go
+++ b/internal/workledger/command.go
@@ -74,8 +74,14 @@ func (s *GitStore) AppendGuardedCommand(ctx context.Context, scope Scope, seat,
 	var open OpenCommand
 	var state StateCommand
 	var claim ClaimCommand
+	var ask AskCommand
 	kind := ""
 	switch verb {
+	case "ask":
+		kind = "ruling-request"
+		if authorityjson.Decode(payload, &ask) != nil || !questionID.MatchString(ask.ID) || !commandText(ask.Question, 8192) || !commandText(ask.Reason, 16384) || !commandEvidence(ask.Evidence) {
+			return AppendReceipt{}, ErrCommand
+		}
 	case "open":
 		kind = "charter"
 		if authorityjson.Decode(payload, &open) != nil || !commandText(open.Title, 256) || !commandText(open.DoneWhen, 8192) || !commandText(open.Body, 49152) {
@@ -139,7 +145,14 @@ func (s *GitStore) AppendGuardedCommand(ctx context.Context, scope Scope, seat,
 		}
 		delete(fields, envelopeField)
 		switch verb {
+		case "ask":
+			if err := appendRulingQuestion(fields, ask); err != nil {
+				return nil, err
+			}
 		case "transition", "find", "close":
+			if (state.Status == "SHIPPED" || state.Status == "CLOSEOUT") && hasOpenQuestions(fields) {
+				return nil, ErrCommand
+			}
 			fields["status"] = state.Status
 			if verb == "find" {
 				fields["lifecycle"] = "RECON"
diff --git a/internal/workledger/git_store.go b/internal/workledger/git_store.go
index 01b779e6..3aaa9db3 100644
--- a/internal/workledger/git_store.go
+++ b/internal/workledger/git_store.go
@@ -235,7 +235,7 @@ func (s *GitStore) appendSOW(ctx context.Context, scope Scope, seat string, op S
 	scope.Issues = append([]int(nil), scope.Issues...)
 	op.Payload = bytes.Clone(op.Payload)
 	switch op.Kind {
-	case "charter", "transition", "claim", "bind", "finding", "closeout", "message":
+	case "charter", "transition", "claim", "bind", "finding", "closeout", "ruling-request", "message":
 	default:
 		return AppendReceipt{}, ErrStore
 	}
@@ -357,6 +357,13 @@ func (s *GitStore) appendSOW(ctx context.Context, scope Scope, seat string, op S
 			if existing.Envelope.RequestDigest != want || existing.Envelope.Seat != seat || existing.Envelope.Kind != op.Kind {
 				return AppendReceipt{}, ErrOperationConflict
 			}
+			// A fresh clone has no private intent to validate. Resolve the
+			// existing message's references before acknowledging its replay.
+			if existing.Envelope.Kind == "message" {
+				if err := s.validatePreparedRecord(ctx, head, scope, *existing); err != nil {
+					return AppendReceipt{}, err
+				}
+			}
 			commit, err := s.run(ctx, nil, nil, 4096, "log", "-1", "--format=%H", head, "--", existing.RelativePath)
 			if err != nil {
 				return AppendReceipt{}, err
@@ -449,6 +456,17 @@ func (s *GitStore) scanLane(ctx context.Context, head string, scope Scope, opera
 }
 
 func (s *GitStore) withLaneIndex(ctx context.Context, head string, scope Scope, use func(*sql.DB, int64) (*Record, *Record, error)) (*Record, *Record, error) {
+	return s.withLaneIndexRaw(ctx, head, scope, func(db *sql.DB, maxSeq int64) (*Record, *Record, error) {
+		if err := s.validateReferenceClosure(ctx, head, scope, db); err != nil {
+			return nil, nil, err
+		}
+		return use(db, maxSeq)
+	})
+}
+
+// withLaneIndexRaw validates record bytes and both lineages. Only the closure
+// validator may use this without also resolving the lane's message references.
+func (s *GitStore) withLaneIndexRaw(ctx context.Context, head string, scope Scope, use func(*sql.DB, int64) (*Record, *Record, error)) (*Record, *Record, error) {
 	temp, err := os.CreateTemp(s.control, "scan-*.sqlite")
 	if err != nil {
 		return nil, nil, ErrStore
diff --git a/internal/workledger/git_store_test.go b/internal/workledger/git_store_test.go
index d537f703..327d6a3e 100644
--- a/internal/workledger/git_store_test.go
+++ b/internal/workledger/git_store_test.go
@@ -162,7 +162,16 @@ func TestGitStoreProcessHelper(t *testing.T) {
 	}
 	id := os.Getenv("ZEO_WORK_LEDGER_TEST_ID")
 	seat := os.Getenv("ZEO_WORK_LEDGER_TEST_SEAT")
-	result, err := s.AppendSOW(context.Background(), scope, seat, transition(id), appendMarker(id))
+	var result AppendReceipt
+	if raw := os.Getenv("ZEO_WORK_LEDGER_TEST_MESSAGE"); raw != "" {
+		var message MessageContent
+		if err := json.Unmarshal([]byte(raw), &message); err != nil {
+			t.Fatal(err)
+		}
+		result, err = s.AppendGuardedMessage(context.Background(), scope, seat, "runtime-session:"+seat, id, message, func() error { return nil })
+	} else {
+		result, err = s.AppendSOW(context.Background(), scope, seat, transition(id), appendMarker(id))
+	}
 	if err != nil {
 		t.Fatal(err)
 	}
diff --git a/internal/workledger/message_process_test.go b/internal/workledger/message_process_test.go
new file mode 100644
index 00000000..0c3c2c12
--- /dev/null
+++ b/internal/workledger/message_process_test.go
@@ -0,0 +1,198 @@
+package workledger
+
+import (
+	"bytes"
+	"context"
+	"encoding/json"
+	"errors"
+	"fmt"
+	"os"
+	"os/exec"
+	"path/filepath"
+	"reflect"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
+)
+
+func messageChild(t *testing.T, ctx context.Context, s *GitStore, id, seat, crash string, content MessageContent) *exec.Cmd {
+	t.Helper()
+	raw, err := json.Marshal(content)
+	if err != nil {
+		t.Fatal(err)
+	}
+	cmd := storeChild(ctx, s, id, seat, crash)
+	cmd.Env = append(cmd.Env, "ZEO_WORK_LEDGER_TEST_MESSAGE="+string(raw))
+	return cmd
+}
+
+func fixtureMessage(scope Scope, first AppendReceipt, body string) MessageContent {
+	ref := RecordReference{Scope: scope, Digest: first.RecordDigest}
+	return MessageContent{Metadata: MessageMetadata{Recipients: []string{"master"}, ReplyTo: &ref, Sources: []RecordReference{ref}}, Body: []byte(body)}
+}
+
+func TestMessageProcessDeathAndOfflineReplay(t *testing.T) {
+	for _, stage := range []string{"intent", "git-ref", "record", "receipt"} {
+		t.Run(stage, func(t *testing.T) {
+			s, scope, source := storeFixture(t)
+			first := openFixture(t, s, scope, source)
+			ctx, cancel := context.WithTimeout(context.Background(), time.Minute)
+			defer cancel()
+			id := "message-" + stage
+			message := fixtureMessage(scope, first, "Retain exact message across process death: "+stage)
+			raw, err := messageChild(t, ctx, s, id, "sparring", stage, message).CombinedOutput()
+			var exited *exec.ExitError
+			if !errors.As(err, &exited) || exited.ExitCode() != 17 {
+				t.Fatalf("missing crash boundary: %v %s", err, raw)
+			}
+			guard := func() error { return nil }
+			if _, err := s.AppendGuardedMessage(ctx, scope, "master", "runtime-session:master", "other", message, guard); !errors.Is(err, ErrPendingOperation) {
+				t.Fatal("pending message bypassed", err)
+			}
+			receipt, err := s.AppendGuardedMessage(ctx, scope, "sparring", "runtime-session:sparring", id, message, guard)
+			if err != nil {
+				t.Fatal("message recovery", err)
+			}
+			again, err := s.AppendGuardedMessage(ctx, scope, "sparring", "runtime-session:sparring", id, message, guard)
+			if err != nil || !reflect.DeepEqual(receipt, again) {
+				t.Fatal("unstable recovery receipt", err)
+			}
+			if count := storeGit(t, s.root, "rev-list", "--count", first.Commit+"..HEAD"); count != "1" {
+				t.Fatal("duplicate recovery commit", count)
+			}
+			if storeGit(t, s.root, "status", "--porcelain") != "" {
+				t.Fatal("partial recovery checkout")
+			}
+			if _, err := os.Stat(filepath.Join(s.control, "active.json")); !os.IsNotExist(err) {
+				t.Fatal("active intent remains", err)
+			}
+			transitionReceipt, err := s.AppendCommand(ctx, scope, "master", "runtime-session:master", "progress", "transition", commandJSON(t, StateCommand{Status: "PROGRESS", Reason: "Continue SOW after recovered message."}))
+			if err != nil {
+				t.Fatal(err)
+			}
+
+			clone := filepath.Join(t.TempDir(), "offline-clone")
+			storeGit(t, s.root, "clone", "--no-local", s.root, clone)
+			clone, err = filepath.EvalSymlinks(clone)
+			if err != nil {
+				t.Fatal(err)
+			}
+			storeGit(t, clone, "remote", "set-url", "origin", "https://github.com/owner/org.git")
+			reopened, err := NewGitStore(ctx, GitStoreConfig{Root: clone, GitBinary: s.git, Ref: s.ref, Organization: scope.Organization, RecordRepository: scope.RecordRepository})
+			if err != nil {
+				t.Fatal(err)
+			}
+			replay, err := reopened.AppendGuardedMessage(ctx, scope, "sparring", "runtime-session:sparring", id, message, guard)
+			if err != nil || !reflect.DeepEqual(receipt, replay) {
+				t.Fatal("offline clone lost operation receipt", replay, err)
+			}
+			for _, change := range []string{"body", "seat", "session"} {
+				altered, seat, session := message, "sparring", "runtime-session:sparring"
+				switch change {
+				case "body":
+					altered.Body = []byte("changed")
+				case "seat":
+					seat = "master"
+				case "session":
+					session = "runtime-session:different"
+				}
+				if _, err := reopened.AppendGuardedMessage(ctx, scope, seat, session, id, altered, guard); !errors.Is(err, ErrOperationConflict) {
+					t.Fatal("changed offline replay accepted", change, err)
+				}
+			}
+			page, err := reopened.QueryChain(ctx, scope, ChainQuery{Limit: 64})
+			if err != nil || len(page.Records) != 3 {
+				t.Fatal("offline chain", err)
+			}
+			_, body, err := corpus.ParseFrontmatter(page.Records[1].Document)
+			if err != nil || !bytes.Equal(body, message.Body) {
+				t.Fatal("message body lost", err)
+			}
+			last := page.Records[2]
+			fields, _, err := corpus.ParseFrontmatter(last.Document)
+			if err != nil || fields["rev"] != 2 || last.Envelope.Previous != receipt.RecordDigest || last.Envelope.SOWPrevious != first.RecordDigest {
+				t.Fatal("SOW recovery lineage", err)
+			}
+			if storeGit(t, clone, "rev-parse", "HEAD") != transitionReceipt.Commit || storeGit(t, clone, "status", "--porcelain") != "" {
+				t.Fatal("offline replay mutated Git")
+			}
+		})
+	}
+}
+
+func TestConcurrentMessageProcessesKeepBothKinds(t *testing.T) {
+	for _, mixed := range []bool{false, true} {
+		t.Run(fmt.Sprint("mixed-", mixed), func(t *testing.T) {
+			s, scope, source := storeFixture(t)
+			first := openFixture(t, s, scope, source)
+			ctx, cancel := context.WithTimeout(context.Background(), time.Minute)
+			defer cancel()
+			message := fixtureMessage(scope, first, "Concurrent message body")
+			children := []*exec.Cmd{messageChild(t, ctx, s, "message-a", "sparring", "", message), messageChild(t, ctx, s, "message-b", "master", "", message)}
+			if mixed {
+				children[1] = storeChild(ctx, s, "state-b", "master", "")
+			}
+			type result struct {
+				raw []byte
+				err error
+			}
+			done := make(chan result, 2)
+			for _, child := range children {
+				go func(cmd *exec.Cmd) { raw, err := cmd.CombinedOutput(); done <- result{raw, err} }(child)
+			}
+			receipts := map[string]AppendReceipt{}
+			for range children {
+				out := <-done
+				if out.err != nil {
+					t.Fatalf("child: %v %s", out.err, out.raw)
+				}
+				var receipt AppendReceipt
+				if json.Unmarshal(bytes.TrimSpace(out.raw), &receipt) != nil {
+					t.Fatalf("bad receipt: %s", out.raw)
+				}
+				receipts[receipt.RecordDigest] = receipt
+			}
+			if len(receipts) != 2 || storeGit(t, s.root, "rev-list", "--count", first.Commit+"..HEAD") != "2" {
+				t.Fatal("concurrent operations collapsed")
+			}
+			page, err := s.QueryChain(ctx, scope, ChainQuery{Limit: 64})
+			if err != nil || len(page.Records) != 3 {
+				t.Fatal("concurrent chain", err)
+			}
+			messages, states := 0, 0
+			for i, record := range page.Records[1:] {
+				if record.Envelope.Sequence != uint64(i+2) || record.Envelope.Previous != page.Records[i].Digest {
+					t.Fatal("global ordering lost")
+				}
+				if _, ok := receipts[record.Digest]; !ok {
+					t.Fatal("unacknowledged record")
+				}
+				fields, body, err := corpus.ParseFrontmatter(record.Document)
+				if err != nil {
+					t.Fatal(err)
+				}
+				switch record.Envelope.Kind {
+				case "message":
+					messages++
+					if !bytes.Equal(body, message.Body) {
+						t.Fatal("message body changed")
+					}
+				case "transition":
+					states++
+					if fields["rev"] != 2 || record.Envelope.sowPredecessor() != first.RecordDigest {
+						t.Fatal("SOW revision changed by message")
+					}
+				default:
+					t.Fatal("unexpected record kind")
+				}
+			}
+			if (mixed && (messages != 1 || states != 1)) || (!mixed && messages != 2) {
+				t.Fatal("lost record kind", messages, states)
+			}
+			if storeGit(t, s.root, "status", "--porcelain") != "" {
+				t.Fatal("concurrent writes left conflicts")
+			}
+		})
+	}
+}
diff --git a/internal/workledger/message_replay_test.go b/internal/workledger/message_replay_test.go
new file mode 100644
index 00000000..6ae6ee50
--- /dev/null
+++ b/internal/workledger/message_replay_test.go
@@ -0,0 +1,87 @@
+package workledger
+
+import (
+	"context"
+	"encoding/json"
+	"errors"
+	"os"
+	"path/filepath"
+	"strings"
+	"testing"
+	"time"
+)
+
+// Imported Git records have no local intent. A matching operation digest must
+// not turn a message with a missing/foreign source into a successful replay.
+func TestImportedMessageReplayResolvesReferences(t *testing.T) {
+	for _, mode := range []string{"valid", "missing", "foreign"} {
+		t.Run(mode, func(t *testing.T) {
+			s, scope, source := storeFixture(t)
+			first := openFixture(t, s, scope, source)
+			ctx := context.Background()
+			data, err := s.object(ctx, first.Commit, first.RecordPath)
+			if err != nil {
+				t.Fatal(err)
+			}
+			prior, err := ReadRecord(s.root, scope, first.RecordPath, data)
+			if err != nil {
+				t.Fatal(err)
+			}
+			content := fixtureMessage(scope, first, "Imported attributed message")
+			if mode == "missing" {
+				content.Metadata.Sources[0].Digest = "sha256:" + strings.Repeat("0", 64)
+			}
+			if mode == "foreign" {
+				content.Metadata.Sources[0].Scope.Organization = "foreign"
+			}
+			raw, err := json.Marshal(content)
+			if err != nil {
+				t.Fatal(err)
+			}
+			payload, err := json.Marshal(struct {
+				Session string          `json:"session"`
+				Message json.RawMessage `json:"message"`
+			}{"runtime-session:sparring", raw})
+			if err != nil {
+				t.Fatal(err)
+			}
+			op := SOWOperation{ID: "imported", Kind: "message", Payload: payload}
+			e := prior.Envelope
+			e.Kind = "message"
+			e.Sequence = 2
+			e.Previous = prior.Digest
+			e.OperationID = op.ID
+			e.Seat = "sparring"
+			e.RecordedAt = e.RecordedAt.Add(time.Second)
+			e.SourceDigest = ""
+			e.RequestDigest = requestDigest(scope, e.Seat, op)
+			record, err := BuildMessageRecord(s.root, e, content)
+			if err != nil {
+				t.Fatal(err)
+			}
+			if err := os.WriteFile(filepath.Join(s.root, record.RelativePath), record.Document, 0644); err != nil {
+				t.Fatal(err)
+			}
+			storeGit(t, s.root, "add", record.RelativePath)
+			storeGit(t, s.root, "commit", "-m", "Import message without private intent")
+			before := storeGit(t, s.root, "rev-parse", "HEAD")
+			receipt, err := s.AppendGuardedMessage(ctx, scope, "sparring", "runtime-session:sparring", op.ID, content, func() error { return nil })
+			if mode == "valid" {
+				if err != nil || receipt.RecordDigest != record.Digest || receipt.Commit != before {
+					t.Fatal("valid imported replay refused", receipt, err)
+				}
+			} else {
+				expected := ErrRecord
+				if mode == "foreign" {
+					expected = ErrScope
+				}
+				if !errors.Is(err, expected) || receipt.RecordDigest != "" {
+					t.Fatal("invalid reference acknowledged", receipt, err)
+				}
+			}
+			if storeGit(t, s.root, "rev-parse", "HEAD") != before || storeGit(t, s.root, "status", "--porcelain") != "" {
+				t.Fatal("replay changed imported history")
+			}
+		})
+	}
+}
diff --git a/internal/workledger/mixed_append.go b/internal/workledger/mixed_append.go
index fb4da779..a35a5fed 100644
--- a/internal/workledger/mixed_append.go
+++ b/internal/workledger/mixed_append.go
@@ -77,8 +77,8 @@ func (s *GitStore) validatePreparedRecord(ctx context.Context, head string, scop
 				return ErrScope
 			}
 			_, _, err := s.withLaneIndex(ctx, head, ref.Scope, func(db *sql.DB, _ int64) (*Record, *Record, error) {
-				var count int
-				if err := db.QueryRowContext(ctx, `SELECT count(*) FROM records WHERE digest=?`, ref.Digest).Scan(&count); err != nil || count != 1 {
+				var seconds, nanos int64
+				if err := db.QueryRowContext(ctx, `SELECT seconds,nanos FROM records WHERE digest=?`, ref.Digest).Scan(&seconds, &nanos); err != nil || seconds > record.Envelope.RecordedAt.Unix() || (seconds == record.Envelope.RecordedAt.Unix() && nanos > int64(record.Envelope.RecordedAt.Nanosecond())) {
 					return nil, nil, ErrRecord
 				}
 				return nil, nil, nil
diff --git a/internal/workledger/read_audit.go b/internal/workledger/read_audit.go
index 7ab008de..6b85068b 100644
--- a/internal/workledger/read_audit.go
+++ b/internal/workledger/read_audit.go
@@ -6,18 +6,20 @@ import (
 	"encoding/hex"
 	"encoding/json"
 	"path/filepath"
+	"reflect"
 	"time"
 )
 
 // ReadIdentity is supplied by canonical runtime admission, never by the peer.
 // Lane identifies the reader's charter, distinct from the requested target lane.
 type ReadIdentity struct {
-	SessionID         string `json:"session_id"`
-	PacketID          string `json:"packet_id"`
-	Seat              string `json:"seat"`
-	BindingID         string `json:"binding_id"`
-	ProviderSessionID string `json:"provider_session_id"`
-	Lane              Scope  `json:"lane"`
+	SessionID         string           `json:"session_id"`
+	PacketID          string           `json:"packet_id"`
+	Seat              string           `json:"seat"`
+	BindingID         string           `json:"binding_id"`
+	ProviderSessionID string           `json:"provider_session_id"`
+	Lane              Scope            `json:"lane"`
+	RulingAdmission   *RulingAdmission `json:"ruling_admission,omitempty"`
 }
 type ReadAudit struct {
 	Schema         string       `json:"schema"`
@@ -48,6 +50,14 @@ func (s *GitStore) AuditRead(ctx context.Context, reader ReadIdentity, target Sc
 	if method != "chain" && method != "since" && method != "document" {
 		return ReadAudit{}, ErrScope
 	}
+	if reader.RulingAdmission != nil {
+		if reader.Seat != "architect" || reader.RulingAdmission.Validate() != nil || !reflect.DeepEqual(reader.RulingAdmission.Request.Scope, reader.Lane) {
+			return ReadAudit{}, ErrScope
+		}
+		grant := *reader.RulingAdmission
+		grant.Request.Scope.Issues = append([]int(nil), grant.Request.Scope.Issues...)
+		reader.RulingAdmission = &grant
+	}
 	reader.Lane.Issues = append([]int(nil), reader.Lane.Issues...)
 	target.Issues = append([]int(nil), target.Issues...)
 	unlock, err := lockCheckout(ctx, s.root, s.rootInfo)
diff --git a/internal/workledger/read_audit_test.go b/internal/workledger/read_audit_test.go
index d618a697..61554b19 100644
--- a/internal/workledger/read_audit_test.go
+++ b/internal/workledger/read_audit_test.go
@@ -55,3 +55,39 @@ func TestReadAuditRetainsAttributionAndHashesBeforeDisclosure(t *testing.T) {
 		t.Fatal("unsafe audit destination accepted")
 	}
 }
+
+func TestRulingReadAuditRetainsExactGrant(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	first := openFixture(t, s, scope, source)
+	grant := RulingAdmission{Schema: "zeo.work-ledger-ruling-admission/v1", Request: RecordReference{Scope: scope, Digest: first.RecordDigest}, QuestionID: "capacity"}
+	reader := ReadIdentity{SessionID: "architect-session", PacketID: "ruling-packet", Seat: "architect", BindingID: "architect-binding", ProviderSessionID: "architect-provider", Lane: scope, RulingAdmission: &grant}
+	audit, err := s.AuditRead(context.Background(), reader, scope, "chain", first.Commit, []byte(`{"limit":1}`), []byte(`{"records":[]}`), func() error { return nil })
+	if err != nil || !reflect.DeepEqual(audit.Reader.RulingAdmission, &grant) {
+		t.Fatal("audit lost exact ruling grant", err)
+	}
+	data, err := os.ReadFile(filepath.Join(s.control, "reads", audit.RecordedAt.Format("2006-01-02"), audit.ID+".json"))
+	var retained ReadAudit
+	if err != nil || json.Unmarshal(data, &retained) != nil || !reflect.DeepEqual(retained.Reader.RulingAdmission, &grant) {
+		t.Fatal("durable audit lost ruling provenance", err)
+	}
+	for _, mode := range []string{"seat", "lane", "question"} {
+		bad := reader
+		altered := grant
+		bad.RulingAdmission = &altered
+		switch mode {
+		case "seat":
+			bad.Seat = "master"
+		case "lane":
+			altered.Request.Scope.Stream = "foreign"
+		case "question":
+			altered.QuestionID = "bad#id"
+		}
+		if _, err := s.AuditRead(context.Background(), bad, scope, "chain", first.Commit, []byte("request"), []byte("response"), func() error { return nil }); !errors.Is(err, ErrScope) {
+			t.Fatal("invalid ruling provenance accepted", mode, err)
+		}
+	}
+	grant.Request.Scope.Issues[0] = 999
+	if audit.Reader.RulingAdmission.Request.Scope.Issues[0] == 999 {
+		t.Fatal("audit aliases caller grant")
+	}
+}
diff --git a/internal/workledger/record.go b/internal/workledger/record.go
index 8252a1e7..540c672a 100644
--- a/internal/workledger/record.go
+++ b/internal/workledger/record.go
@@ -90,7 +90,7 @@ func (e Envelope) validate() error {
 		return err
 	}
 	switch e.Kind {
-	case "charter", "transition", "claim", "bind", "finding", "closeout":
+	case "charter", "transition", "claim", "bind", "finding", "closeout", "ruling-request":
 	default:
 		return ErrRecord
 	}
@@ -156,6 +156,10 @@ func documentScope(fm map[string]any, e Envelope) error {
 	// The existing SOW validator owns the status vocabulary. These restrictions
 	// bind the envelope kind to its document, not to evidence of actual success.
 	switch e.Kind {
+	case "ruling-request":
+		if status != "RULING-REQUESTED" || !hasOpenQuestions(fm) {
+			return ErrRecord
+		}
 	case "charter":
 		if status != "DRAFT" && status != "DESIGN" {
 			return ErrRecord
diff --git a/internal/workledger/record_reader.go b/internal/workledger/record_reader.go
index b1b1b68b..13961eff 100644
--- a/internal/workledger/record_reader.go
+++ b/internal/workledger/record_reader.go
@@ -28,7 +28,7 @@ func ReadRecord(root string, scope Scope, path string, data []byte) (Record, err
 	switch envelope.Kind {
 	case "message":
 		return ReadMessageRecord(root, scope, path, data)
-	case "charter", "transition", "claim", "bind", "finding", "closeout":
+	case "charter", "transition", "claim", "bind", "finding", "closeout", "ruling-request":
 		return ReadSOWRecord(root, scope, path, data)
 	default:
 		return Record{}, ErrRecord
diff --git a/internal/workledger/reference_closure.go b/internal/workledger/reference_closure.go
new file mode 100644
index 00000000..dfc8e830
--- /dev/null
+++ b/internal/workledger/reference_closure.go
@@ -0,0 +1,124 @@
+package workledger
+
+import (
+	"context"
+	"database/sql"
+	"encoding/json"
+	"net/url"
+	"os"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
+)
+
+// MaxReferenceLanes bounds the in-memory traversal frontier. Exceeding the
+// budget refuses the entire operation; it never returns a truncated success.
+const MaxReferenceLanes = 256
+
+// validateReferenceClosure walks lanes iteratively, once each, at one Git
+// snapshot. Nodes and edges live in a disposable disk index, not in memory.
+// Validating referenced lanes includes their complete histories and references,
+// so corruption outside the requested page cannot be hidden behind a locator.
+func (s *GitStore) validateReferenceClosure(ctx context.Context, head string, scope Scope, initial *sql.DB) error {
+	var messages int64
+	if err := initial.QueryRowContext(ctx, `SELECT count(*) FROM records WHERE kind='message'`).Scan(&messages); err != nil {
+		return ErrStore
+	}
+	if messages == 0 {
+		return nil
+	}
+	file, err := os.CreateTemp(s.control, "references-*.sqlite")
+	if err != nil {
+		return ErrStore
+	}
+	name := file.Name()
+	file.Close()
+	defer os.Remove(name)
+	graph, err := sql.Open("sqlite", (&url.URL{Scheme: "file", Path: name}).String())
+	if err != nil {
+		return ErrStore
+	}
+	defer graph.Close()
+	graph.SetMaxOpenConns(1)
+	if _, err = graph.ExecContext(ctx, `CREATE TABLE nodes(lane TEXT NOT NULL,digest TEXT NOT NULL,seq INTEGER NOT NULL,seconds INTEGER NOT NULL,nanos INTEGER NOT NULL,PRIMARY KEY(lane,digest)); CREATE TABLE edges(lane TEXT NOT NULL,seq INTEGER NOT NULL,seconds INTEGER NOT NULL,nanos INTEGER NOT NULL,target_lane TEXT NOT NULL,target_digest TEXT NOT NULL)`); err != nil {
+		return ErrStore
+	}
+	tx, err := graph.BeginTx(ctx, nil)
+	if err != nil {
+		return ErrStore
+	}
+	defer tx.Rollback()
+	encode := func(scope Scope) string { raw, _ := json.Marshal(scope); return string(raw) }
+	queue := []Scope{scope}
+	seen := map[string]bool{encode(scope): true}
+	ingest := func(lane Scope, index *sql.DB) error {
+		key := encode(lane)
+		rows, err := index.QueryContext(ctx, `SELECT seq,digest,seconds,nanos,path,kind FROM records ORDER BY seq`)
+		if err != nil {
+			return ErrStore
+		}
+		defer rows.Close()
+		for rows.Next() {
+			var seq, seconds, nanos int64
+			var digest, path, kind string
+			if rows.Scan(&seq, &digest, &seconds, &nanos, &path, &kind) != nil {
+				return ErrStore
+			}
+			if _, err := tx.ExecContext(ctx, `INSERT INTO nodes VALUES(?,?,?,?,?)`, key, digest, seq, seconds, nanos); err != nil {
+				return ErrStore
+			}
+			if kind != "message" {
+				continue
+			}
+			data, err := s.object(ctx, head, path)
+			if err != nil {
+				return err
+			}
+			fields, _, err := corpus.ParseFrontmatter(data)
+			if err != nil {
+				return ErrRecord
+			}
+			raw, err := json.Marshal(fields["message"])
+			var metadata MessageMetadata
+			if err != nil || authorityjson.Decode(raw, &metadata) != nil {
+				return ErrRecord
+			}
+			refs := append([]RecordReference(nil), metadata.Sources...)
+			if metadata.ReplyTo != nil {
+				refs = append(refs, *metadata.ReplyTo)
+			}
+			for _, ref := range refs {
+				if ref.Scope.Organization != s.organization || ref.Scope.RecordRepository != s.repository {
+					return ErrScope
+				}
+				target := encode(ref.Scope)
+				if !seen[target] {
+					if len(queue) >= MaxReferenceLanes {
+						return ErrStore
+					}
+					seen[target] = true
+					queue = append(queue, ref.Scope)
+				}
+				if _, err := tx.ExecContext(ctx, `INSERT INTO edges VALUES(?,?,?,?,?,?)`, key, seq, seconds, nanos, target, ref.Digest); err != nil {
+					return ErrStore
+				}
+			}
+		}
+		return rows.Err()
+	}
+	if err := ingest(scope, initial); err != nil {
+		return err
+	}
+	for i := 1; i < len(queue); i++ {
+		lane := queue[i]
+		_, _, err := s.withLaneIndexRaw(ctx, head, lane, func(index *sql.DB, _ int64) (*Record, *Record, error) { return nil, nil, ingest(lane, index) })
+		if err != nil {
+			return err
+		}
+	}
+	var bad int
+	if err := tx.QueryRowContext(ctx, `SELECT count(*) FROM edges e LEFT JOIN nodes n ON n.lane=e.target_lane AND n.digest=e.target_digest WHERE n.digest IS NULL OR (e.lane=e.target_lane AND n.seq>=e.seq) OR n.seconds>e.seconds OR (n.seconds=e.seconds AND n.nanos>e.nanos)`).Scan(&bad); err != nil || bad != 0 {
+		return ErrRecord
+	}
+	return nil
+}
diff --git a/internal/workledger/reference_closure_test.go b/internal/workledger/reference_closure_test.go
new file mode 100644
index 00000000..fb4db2ef
--- /dev/null
+++ b/internal/workledger/reference_closure_test.go
@@ -0,0 +1,142 @@
+package workledger
+
+import (
+	"context"
+	"errors"
+	"os"
+	"path/filepath"
+	"strings"
+	"testing"
+	"time"
+)
+
+func TestHistoricalReferencesValidateBeyondPageAndAcrossLanes(t *testing.T) {
+	for _, mode := range []string{"valid", "missing-transitive", "future-target"} {
+		t.Run(mode, func(t *testing.T) {
+			s, scope, source := storeFixture(t)
+			first := openFixture(t, s, scope, source)
+			ctx := context.Background()
+			data, err := s.object(ctx, first.Commit, first.RecordPath)
+			if err != nil {
+				t.Fatal(err)
+			}
+			prior, err := ReadRecord(s.root, scope, first.RecordPath, data)
+			if err != nil {
+				t.Fatal(err)
+			}
+			other := scope
+			other.Stream = "other"
+			otherSource := modify(t, prior.Document, func(fm map[string]any) { delete(fm, envelopeField); fm["sow"] = "other" })
+			e := prior.Envelope
+			e.Scope = other
+			e.SourceDigest = ""
+			e.RequestDigest = digest([]byte("other-charter"))
+			e.OperationID = "other-charter"
+			e.RecordedAt = e.RecordedAt.Add(time.Second)
+			otherFirst, err := BuildSOWRecord(s.root, e, otherSource)
+			if err != nil {
+				t.Fatal(err)
+			}
+			e.Kind = "message"
+			e.Sequence = 2
+			e.Previous = otherFirst.Digest
+			e.SourceDigest = ""
+			e.OperationID = "other-message"
+			e.RequestDigest = digest([]byte("other-message"))
+			e.RecordedAt = e.RecordedAt.Add(time.Second)
+			reference := RecordReference{Scope: other, Digest: otherFirst.Digest}
+			if mode == "missing-transitive" {
+				reference.Digest = "sha256:" + strings.Repeat("0", 64)
+			}
+			otherMessage, err := BuildMessageRecord(s.root, e, MessageContent{Metadata: MessageMetadata{Recipients: []string{"master"}, Sources: []RecordReference{reference, {Scope: scope, Digest: first.RecordDigest}}}, Body: []byte("Referenced message with its own source.")})
+			if err != nil {
+				t.Fatal(err)
+			}
+			e.Scope = scope
+			e.Previous = prior.Digest
+			e.OperationID = "root-message"
+			e.SourceDigest = ""
+			e.RequestDigest = digest([]byte("root-message"))
+			e.RecordedAt = e.RecordedAt.Add(time.Second)
+			if mode == "future-target" {
+				e.RecordedAt = prior.Envelope.RecordedAt.Add(time.Millisecond)
+			}
+			message, err := BuildMessageRecord(s.root, e, MessageContent{Metadata: MessageMetadata{Recipients: []string{"master"}, Sources: []RecordReference{{Scope: other, Digest: otherMessage.Digest}}}, Body: []byte("Root points to another lane.")})
+			if err != nil {
+				t.Fatal(err)
+			}
+			for _, record := range []Record{otherFirst, otherMessage, message} {
+				path := filepath.Join(s.root, record.RelativePath)
+				if err := os.MkdirAll(filepath.Dir(path), 0755); err != nil {
+					t.Fatal(err)
+				}
+				if err := os.WriteFile(path, record.Document, 0644); err != nil {
+					t.Fatal(err)
+				}
+				storeGit(t, s.root, "add", record.RelativePath)
+			}
+			storeGit(t, s.root, "commit", "-m", "Import cross-lane reference graph")
+			head := storeGit(t, s.root, "rev-parse", "HEAD")
+			page, err := s.QueryChain(ctx, scope, ChainQuery{Limit: 1})
+			if mode == "valid" {
+				if err != nil || len(page.Records) != 1 || page.Next == nil {
+					t.Fatal("valid closure refused", err)
+				}
+			} else if err == nil || len(page.Records) != 0 {
+				t.Fatal("invalid unreturned reference disclosed", err)
+			}
+			chunk, err := s.QueryDocument(ctx, scope, DocumentQuery{Commit: head, Digest: first.RecordDigest, Limit: MaxChunkBytes})
+			if mode == "valid" {
+				if err != nil || len(chunk.Data) == 0 {
+					t.Fatal("valid document refused", err)
+				}
+			} else if err == nil || len(chunk.Data) != 0 {
+				t.Fatal("document bypassed reference closure", err)
+			}
+		})
+	}
+}
+
+func TestReferenceClosureRefusesLaneBudgetBeforeDisclosure(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	first := openFixture(t, s, scope, source)
+	ctx := context.Background()
+	data, err := s.object(ctx, first.Commit, first.RecordPath)
+	if err != nil {
+		t.Fatal(err)
+	}
+	previous, err := ReadRecord(s.root, scope, first.RecordPath, data)
+	if err != nil {
+		t.Fatal(err)
+	}
+	for batch := 0; batch < 2; batch++ {
+		refs := make([]RecordReference, 128)
+		for i := range refs {
+			other := scope
+			other.Number = 2 + batch*128 + i
+			refs[i] = RecordReference{Scope: other, Digest: first.RecordDigest}
+		}
+		e := previous.Envelope
+		e.Kind = "message"
+		e.Sequence++
+		e.Previous = previous.Digest
+		e.SourceDigest = ""
+		e.OperationID = []string{"fanout-a", "fanout-b"}[batch]
+		e.RequestDigest = digest([]byte(e.OperationID))
+		e.RecordedAt = e.RecordedAt.Add(time.Second)
+		record, err := BuildMessageRecord(s.root, e, MessageContent{Metadata: MessageMetadata{Recipients: []string{"master"}, Sources: refs}, Body: []byte("Too many referenced lanes must refuse, never truncate.")})
+		if err != nil {
+			t.Fatal(err)
+		}
+		if err := os.WriteFile(filepath.Join(s.root, record.RelativePath), record.Document, 0644); err != nil {
+			t.Fatal(err)
+		}
+		storeGit(t, s.root, "add", record.RelativePath)
+		previous = record
+	}
+	storeGit(t, s.root, "commit", "-m", "Import reference fanout beyond traversal budget")
+	page, err := s.QueryChain(ctx, scope, ChainQuery{Limit: 1})
+	if !errors.Is(err, ErrStore) || len(page.Records) != 0 {
+		t.Fatal("reference budget did not refuse entire page", err)
+	}
+}
diff --git a/internal/workledger/ruling_admission.go b/internal/workledger/ruling_admission.go
new file mode 100644
index 00000000..1dbca14f
--- /dev/null
+++ b/internal/workledger/ruling_admission.go
@@ -0,0 +1,24 @@
+package workledger
+
+import "reflect"
+
+// RulingAdmission is an exact-target grant retained in an organization-scoped
+// Architect work packet. A supplied locator or seat name grants no authority.
+// The writer must still verify that the referenced request contains this open
+// question and that the answer does not replace an already resolved question.
+type RulingAdmission struct {
+	Schema     string          `json:"schema"`
+	Request    RecordReference `json:"request"`
+	QuestionID string          `json:"question_id"`
+}
+
+func (a RulingAdmission) Validate() error {
+	if a.Schema != "zeo.work-ledger-ruling-admission/v1" || a.Request.Scope.Validate() != nil || !hash.MatchString(a.Request.Digest) || !questionID.MatchString(a.QuestionID) {
+		return ErrScope
+	}
+	return nil
+}
+
+func (a RulingAdmission) Allows(request RecordReference, question string) bool {
+	return a.Validate() == nil && a.QuestionID == question && reflect.DeepEqual(a.Request, request)
+}
diff --git a/internal/workledger/ruling_request.go b/internal/workledger/ruling_request.go
new file mode 100644
index 00000000..c92b80b8
--- /dev/null
+++ b/internal/workledger/ruling_request.go
@@ -0,0 +1,57 @@
+package workledger
+
+import (
+	"regexp"
+	"strings"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
+)
+
+var questionID = regexp.MustCompile(`^[A-Za-z0-9][A-Za-z0-9_-]{0,63}$`)
+
+type AskCommand struct {
+	ID       string   `json:"id"`
+	Question string   `json:"question"`
+	Reason   string   `json:"reason"`
+	Evidence []string `json:"evidence"`
+}
+
+func hasOpenQuestions(fields map[string]any) bool {
+	rows, _ := fields["open_questions"].([]any)
+	for _, row := range rows {
+		q, ok := row.(map[string]any)
+		if ok && strings.EqualFold(corpus.String(q["status"]), "OPEN") {
+			return true
+		}
+	}
+	return false
+}
+
+// A request remains an ordinary SOW revision using the existing question shape.
+// The fixed architect destination is data for runtime routing, not a grant to
+// answer, an operator instruction, or proof that a provider received the request.
+func appendRulingQuestion(fields map[string]any, ask AskCommand) error {
+	switch corpus.String(fields["status"]) {
+	case "SHIPPED", "CLOSEOUT", "SUPERSEDED", "VOIDED", "STALE":
+		return ErrCommand
+	}
+	rows, ok := fields["open_questions"].([]any)
+	if fields["open_questions"] != nil && !ok {
+		return ErrRecord
+	}
+	if len(rows) >= 128 {
+		return ErrCommand
+	}
+	for _, row := range rows {
+		q, ok := row.(map[string]any)
+		if !ok {
+			return ErrRecord
+		}
+		if corpus.String(q["id"]) == ask.ID {
+			return ErrCommand
+		}
+	}
+	fields["open_questions"] = append(rows, map[string]any{"id": ask.ID, "claim": ask.Question, "status": "OPEN", "reason": ask.Reason, "evidence": ask.Evidence, "requested_from": "architect"})
+	fields["status"] = "RULING-REQUESTED"
+	return nil
+}
diff --git a/internal/workledger/ruling_request_test.go b/internal/workledger/ruling_request_test.go
new file mode 100644
index 00000000..6cbc62b7
--- /dev/null
+++ b/internal/workledger/ruling_request_test.go
@@ -0,0 +1,89 @@
+package workledger
+
+import (
+	"context"
+	"errors"
+	"reflect"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
+)
+
+func TestRulingRequestRetainsQuestionsAndRefusesPrematureClosure(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	first := openFixture(t, s, scope, source)
+	ctx := context.Background()
+	ask := AskCommand{ID: "capacity-bound", Question: "Which admitted capacity applies?", Reason: "The two plans disagree.", Evidence: []string{first.RecordDigest}}
+	receipt, err := s.AppendCommand(ctx, scope, "sparring", "canonical-session", "ask", "ask", commandJSON(t, ask))
+	if err != nil {
+		t.Fatal(err)
+	}
+	replay, err := s.AppendCommand(ctx, scope, "sparring", "canonical-session", "ask", "ask", commandJSON(t, ask))
+	if err != nil || !reflect.DeepEqual(receipt, replay) {
+		t.Fatal("request replay changed", err)
+	}
+	before := storeGit(t, s.root, "rev-parse", "HEAD")
+	if _, err := s.AppendCommand(ctx, scope, "sparring", "canonical-session", "duplicate", "ask", commandJSON(t, ask)); !errors.Is(err, ErrCommand) {
+		t.Fatal("question id reused", err)
+	}
+	for _, status := range []string{"SHIPPED", "CLOSEOUT"} {
+		verb := "transition"
+		if status == "CLOSEOUT" {
+			verb = "close"
+		}
+		if _, err := s.AppendCommand(ctx, scope, "master", "canonical-session", status, verb, commandJSON(t, StateCommand{Status: status, Reason: "Cannot drop an open question.", Evidence: []string{receipt.RecordDigest}})); !errors.Is(err, ErrCommand) {
+			t.Fatal("unresolved question closed", status, err)
+		}
+	}
+	if storeGit(t, s.root, "rev-parse", "HEAD") != before {
+		t.Fatal("refusal changed history")
+	}
+	message := fixtureMessage(scope, first, "Keep the question while discussing it.")
+	messageReceipt, err := s.AppendGuardedMessage(ctx, scope, "master", "canonical-session", "message", message, func() error { return nil })
+	if err != nil {
+		t.Fatal(err)
+	}
+	second := ask
+	second.ID = "second-question"
+	second.Question = "Who owns the next action?"
+	if _, err := s.AppendCommand(ctx, scope, "sparring", "canonical-session", "second", "ask", commandJSON(t, second)); err != nil {
+		t.Fatal(err)
+	}
+	page, err := s.QueryChain(ctx, scope, ChainQuery{Limit: 64})
+	if err != nil || len(page.Records) != 4 {
+		t.Fatal("request history", err)
+	}
+	record := page.Records[3]
+	fields, _, err := corpus.ParseFrontmatter(record.Document)
+	if err != nil || fields["status"] != "RULING-REQUESTED" || fields["rev"] != 3 || record.Envelope.Kind != "ruling-request" || record.Envelope.Previous != messageReceipt.RecordDigest || record.Envelope.SOWPrevious != receipt.RecordDigest {
+		t.Fatal("request lineage", err)
+	}
+	questions, ok := fields["open_questions"].([]any)
+	if !ok || len(questions) != 2 {
+		t.Fatal("lost questions")
+	}
+	firstQuestion := questions[0].(map[string]any)
+	if firstQuestion["id"] != ask.ID || firstQuestion["claim"] != ask.Question || firstQuestion["status"] != "OPEN" || firstQuestion["requested_from"] != "architect" {
+		t.Fatal("question mutated", firstQuestion)
+	}
+	// HANDOVER preserves unresolved obligations; it does not mark them resolved.
+	if _, err := s.AppendCommand(ctx, scope, "master", "canonical-session", "handover", "close", commandJSON(t, StateCommand{Status: "HANDOVER", Reason: "Retain both questions for the successor.", Evidence: []string{record.Digest}})); err != nil {
+		t.Fatal("handover refused", err)
+	}
+}
+
+func TestRulingRequestRejectsCallerAuthorityAndUnresolvableIDs(t *testing.T) {
+	for _, raw := range []string{
+		`{"id":"bad#id","question":"Q","reason":"R"}`,
+		`{"id":"good","question":"Q","reason":"R","requested_from":"operator"}`,
+		`{"id":"good","question":"Q","reason":"R","status":"RESOLVED"}`,
+		`{"id":"good","question":"Q","question":"other","reason":"R"}`,
+		`{"id":"good","question":"","reason":"R"}`,
+	} {
+		s, scope, source := storeFixture(t)
+		openFixture(t, s, scope, source)
+		if _, err := s.AppendCommand(context.Background(), scope, "sparring", "canonical-session", "invalid", "ask", []byte(raw)); !errors.Is(err, ErrCommand) {
+			t.Fatal("invalid request accepted", raw, err)
+		}
+	}
+}

````

## answer-transaction-review.md

````text
Answer transaction review — design notes, not implemented or qualified

Observed current constraints:
- appendIntent v1 retains one Record, one immutable operation intent and active slot.
- commitRecord creates one deterministic tree/commit, CASes once, materializes one
  file and reconciles the exact old/current index before completing its receipt.
- lane index UNIQUE(operation), scanLane(operation) returns one record, and
  VerifyRecordLink forbids adjacent identical operation IDs.
- corpus rulingFileRE accepts RULING-<three digits>-. Existing relation validation
  requires requested_by stream#n, resolves stream#n#question, and a latest SOW
  resolved_by citation. A ruling plus request closure therefore spans two records.
- existing authoring nextRuling scans working trees and fetches remote refs; it must
  not be called inside the isolated no-network Git writer. Runtime allocation must
  use committed configured-ref evidence under its checkout lock, with collision
  refusal and an explicit namespace bound (no accidental four-digit schema change).

Required implementation direction:
1. Preserve v1 serialized intents, envelopes, receipts and replay. Add a closed
   batch-intent/receipt version for the coupled answer and SOW closure, sharing the
   same active slot and lock. Unknown or mixed intents refuse; no implicit rewrite.
2. Give both records explicit operation-part identity (or an equally unambiguous
   modeled operation linkage). Do not simply remove UNIQUE(operation) or duplicate
   the same ID without validating exact part count, ordering, request hash and
   attribution. Existing single-record replay must not mistake a batch part for
   completion. Validate complete batch membership before any page is returned.
3. One private Git index, one deterministic commit, one compare-and-swap for both
   immutable blobs. Retained intent fixes allocation, timestamps, bodies and hashes.
   No re-running ruling selection after interrupted effects. Materialization may
   be partial; exact recovery completes only matching bytes and preserves unrelated
   index/ref changes. Final receipt/active-slot clearing follow both records.
4. Ruling uses existing frontmatter/relationship shape and a recognizable RULING
   filename, while retaining content-addressed identity and target request pointer.
   Its location must be included in lane indexing explicitly; current index scans
   only the target stream's SOW/EVENT directory. Imported legacy files must not be
   silently reclassified as runtime-authorized records.
5. Exact Architect grant supplies target lane/request digest/question. Writer
   resolves actual request kind and OPEN question, verifies current question remains
   unresolved and unchanged, and closes only that obligation. Existing request and
   evidence stay immutable. Preserve other questions, claims and charter prose.
6. Service ledger.rule must use the separate organization-scoped grant callback;
   normal project grants containing the verb rule must not authorize answers. The
   canonical managed-peer/provider/endpoint guards remain held and rechecked.
7. Test actual process exits before/after the single Git CAS and between individual
   file materializations, after receipt and before active clearing; exact replay,
   conflicting second answers, concurrent requests/answers, stale target and grant,
   foreign index/ref preservation, fresh clone reconstruction and real managed
   Architect socket admission. No claim of native execution or power-loss proof.

Do this after current integrated e5f75e4f qualification/publication checkpoint.

````
