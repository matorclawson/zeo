## qualification-summary.md

````
# #717/#719 admitted lane-read qualification

Head9dddc2085744b206b5bedfd63fd4da26ce6cf37b, base9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b.
https://github.com/rodriveracom/zero-employee/pull/138

ledger.lane now returns one exact admitted charter scope at one verified Git snapshot: original charter, current SOW, latest global record, attributed status, exact oldest-first open Architect rulings, and up to eight newest learning locators with explicit overflow. All locators remain readable offline through exact document queries. The service derives the lane from canonical reader admission and refuses another scope presented as the caller's own.

The query shares one checkout lock, immutable head and complete validated index with pending-ruling selection. Corruption outside the returned records refuses the whole response. Raw document bodies are absent from the bounded 512KiB metadata response. Existing peer/endpoint/binding/session guards and durable disclosure audit remain mandatory. Cross-lane chain/document reads remain separately admitted and audited. Status and locators are attributed data, not gate proof or authority.

Full isolated zeoci PASSED2026-09-22T10:10:28.228226Z–10:30:45.83368Z. Request64d2d7aa1da0593abfe596b7bf829ad6088bc8b867ce838b790f9395401a6d8b; plan ci-review-9dddc208-v1 digest8461dde42ad31cf45dd62ff7fc4105ca71ee3639a82a1306f719a158845aa9cd. SourceSHA25656032bb01525ee211af28e8ac14026189fe123b6f23fa64cf5d37253444af3c2; output28808bytes SHA2564d2266bb31870917c57f66ddca9cd690da9c09ed2aec86e37da8f078b77df3d2.

Focused learning/lane tests22.709s, actual managed socket7.858s. Tests cover raw-history growth without response growth, explicit learning overflow, original closeout pointers, offline clone equality, unselected-history corruption, pending-ruling resolution, old snapshot locators, concurrent append, cancellation, empty lane and refusal of foreign/unsafe-audit reads. All other focused suites, repeated automatic ruling completion,13race packages,sixDarwin cross-compiles and make verify GREEN passed. No native execution acceptance is claimed.

Fresh capacity/clock/capability/pin preflight passed. Qualified receipt signature and exact source/log hashes/sizes verified. External archive retained-64d2d7aa/guest.tar.gz SHA256ad4233a9876b7e6d0ba41789766a8949108ac8349ccfd3cf92581d1f6cf851bb; source exact,outcome0,worker28228 bytes exact signed-output suffix. Post10:31:44Z NTP synchronized/no clock capability/idle; qualified retirement10:31:44.42732Z.

Receipt-bound PUBLISHED sha256:4509ee85ee194eeca4c8d8873c2234cd744f87841e9de0c2abebf16e9e8fea1f. Independent remote ref exact. Authenticated Woodpecker listing confirms pipeline90 RUNNING for this head:
https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/90/1
Provider terminal success and current-head App attestation remain unproven.

Both issues remain incomplete. This one-scope lane view does not replace global blocked-work discovery, the complete runtime lifecycle projection, CLI/UI integration, scheduled distillation, boot consumption, doctrine or mirror. Broader review/cost/native/recovery/operator work remains. Separate state-origin sourcecbe64e50 is prepared but unqualified/unpublished. No merge, activation or reserved operator act occurred.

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
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger -run \"TestLearning|TestLaneQuery\" -count=1; go test -race ./internal/service -run TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline -count=1; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run \"TestEvidencePromptMeasurement|TestReviewGenerationRetains|TestReviewGenerationBindsExactPromptMeasurement|TestReviewUsage|TestReviewTokenSettlement\" -count=1; go test -race ./internal/lifecycle -run \"TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure\" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run \"TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission\" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./cmd/zeo -run TestReviewSettlementConfiguration -count=1; go test -race ./internal/service -run \"TestReviewSource|TestReviewSettlement\" -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run \"TestPreparedTransaction|TestRuling|TestTransactionIdentity\" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run \"TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket\" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-9dddc208-v1",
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
{"schema":"zeo.ci-request/v1","id":"64d2d7aa1da0593abfe596b7bf829ad6088bc8b867ce838b790f9395401a6d8b","plan_id":"ci-review-9dddc208-v1","plan_digest":"8461dde42ad31cf45dd62ff7fc4105ca71ee3639a82a1306f719a158845aa9cd","repository":"rodriveracom/zero-employee","head_sha":"9dddc2085744b206b5bedfd63fd4da26ce6cf37b","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"56032bb01525ee211af28e8ac14026189fe123b6f23fa64cf5d37253444af3c2","generation":"ledgerlane1","created_at":"2026-09-22T10:10:16.035332Z"}

````

## receipt.json

````
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"64d2d7aa1da0593abfe596b7bf829ad6088bc8b867ce838b790f9395401a6d8b","plan_id":"ci-review-9dddc208-v1","plan_digest":"8461dde42ad31cf45dd62ff7fc4105ca71ee3639a82a1306f719a158845aa9cd","repository":"rodriveracom/zero-employee","head_sha":"9dddc2085744b206b5bedfd63fd4da26ce6cf37b","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"56032bb01525ee211af28e8ac14026189fe123b6f23fa64cf5d37253444af3c2","generation":"ledgerlane1","created_at":"2026-09-22T10:10:16.035332Z"},"plan_digest":"8461dde42ad31cf45dd62ff7fc4105ca71ee3639a82a1306f719a158845aa9cd","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-22T10:10:28.228226Z","completed_at":"2026-09-22T10:30:45.83368Z","log_digest":"4d2266bb31870917c57f66ddca9cd690da9c09ed2aec86e37da8f078b77df3d2","log_bytes":28808,"signature":"tGREChxyiOP+YQYTs1Ex0u18m6mWqNggRgUPHx0/lqFzQjsl4fM03CSviyBOXEcO6tvpbOYpIJr7ubyUPrcCCA=="}

````

## output.log

````
Note: switching to '9dddc2085744b206b5bedfd63fd4da26ce6cf37b'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "9dddc2085744b206b5bedfd63fd4da26ce6cf37b"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger -run "TestLearning|TestLaneQuery" -count=1; go test -race ./internal/service -run TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline -count=1; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run "TestEvidencePromptMeasurement|TestReviewGenerationRetains|TestReviewGenerationBindsExactPromptMeasurement|TestReviewUsage|TestReviewTokenSettlement" -count=1; go test -race ./internal/lifecycle -run "TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run "TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./cmd/zeo -run TestReviewSettlementConfiguration -count=1; go test -race ./internal/service -run "TestReviewSource|TestReviewSettlement" -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L10:4s] go: downloading modernc.org/sqlite v1.57.0
[verification:L11:4s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:8s] go: downloading github.com/google/uuid v1.6.0
[verification:L13:38s] go: downloading modernc.org/libc v1.74.4
[verification:L14:50s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L15:50s] go: downloading modernc.org/mathutil v1.7.1
[verification:L16:50s] go: downloading modernc.org/memory v1.11.0
[verification:L17:51s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L18:98s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	22.709s
[verification:L19:113s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	7.858s
[verification:L20:114s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.061s
[verification:L21:120s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	2.670s
[verification:L22:122s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.994s
[verification:L23:123s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.010s
[verification:L24:133s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	8.377s
[verification:L25:138s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	4.543s
[verification:L26:139s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	1.159s
[verification:L27:141s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.284s
[verification:L28:141s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L29:141s] go: downloading github.com/mattn/go-isatty v0.0.24
[verification:L30:143s] go: downloading golang.org/x/text v0.14.0
[verification:L31:300s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	1.043s
[verification:L32:302s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	1.436s
[verification:L33:375s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	72.509s
[verification:L34:423s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	48.172s
[verification:L35:425s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.344s
[verification:L36:444s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	19.427s
[verification:L37:491s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	46.439s
[verification:L38:493s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.253s
[verification:L39:494s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.328s
[verification:L40:549s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	54.229s
[verification:L41:551s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.024s
[verification:L42:551s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.359s
[verification:L43:659s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	107.711s
[verification:L44:659s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.101s
[verification:L45:659s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.373s
[verification:L46:659s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.034s
[verification:L47:659s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.566s
[verification:L48:659s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	8.306s
[verification:L49:659s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.036s
[verification:L50:659s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	50.664s
[verification:L51:704s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	71.571s
[verification:L52:704s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.093s
[verification:L53:754s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	92.809s
[verification:L54:764s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L55:780s] project registry valid
[verification:L56:780s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L57:780s]   zeo-app: PLANNED (verify-app)
[verification:L58:780s] [34mRunning Go Unit 1 gate...(B[m
[verification:L59:824s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.334s
[verification:L60:824s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.015s
[verification:L61:824s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.015s
[verification:L62:824s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.013s
[verification:L63:824s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L64:824s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L65:824s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L66:824s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.047s
[verification:L67:824s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L68:824s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.024s
[verification:L69:824s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L70:824s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.014s
[verification:L71:824s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L72:824s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.334s
[verification:L73:824s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.330s
[verification:L74:824s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.157s
[verification:L75:824s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.558s
[verification:L76:824s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.024s
[verification:L77:824s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.184s
[verification:L78:824s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.038s
[verification:L79:826s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.363s
[verification:L80:830s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.816s
[verification:L81:830s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.009s
[verification:L82:830s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.009s
[verification:L83:830s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.569s
[verification:L84:830s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L85:869s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	38.595s
[verification:L86:869s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	2.887s
[verification:L87:869s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.032s
[verification:L88:869s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.017s
[verification:L89:869s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.032s
[verification:L90:869s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.119s
[verification:L91:869s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.672s
[verification:L92:869s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.244s
[verification:L93:869s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	10.928s
[verification:L94:870s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.904s
[verification:L95:870s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.040s
[verification:L96:871s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.012s
[verification:L97:871s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.012s
[verification:L98:874s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.946s
[verification:L99:874s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.021s
[verification:L100:874s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.106s
[verification:L101:875s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.005s
[verification:L102:937s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	62.780s
[verification:L103:937s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.648s
[verification:L104:937s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.030s
[verification:L105:937s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.308s
[verification:L106:937s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.009s
[verification:L107:937s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	46.014s
[verification:L108:1060s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	124.047s
[verification:L109:1060s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.958s
[verification:L110:1060s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.645s
[verification:L111:1060s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.247s
[verification:L112:1060s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.923s
[verification:L113:1060s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.099s
[verification:L114:1060s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	48.660s
[verification:L115:1060s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.013s
[verification:L116:1060s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.394s
[verification:L117:1060s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.020s
[verification:L118:1060s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.031s
[verification:L119:1060s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.088s
[verification:L120:1060s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.061s
[verification:L121:1060s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.006s
[verification:L122:1060s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.014s
[verification:L123:1060s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L124:1060s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.007s
[verification:L125:1060s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.498s
[verification:L126:1060s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.010s
[verification:L127:1060s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.721s
[verification:L128:1060s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.066s
[verification:L129:1060s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.199s
[verification:L130:1060s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.038s
[verification:L131:1060s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.361s
[verification:L132:1060s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.361s
[verification:L133:1060s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.125s
[verification:L134:1122s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	72.937s
[verification:L135:1122s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.122s
[verification:L136:1122s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.810s
[verification:L137:1122s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.022s
[verification:L138:1122s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.757s
[verification:L139:1122s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.085s
[verification:L140:1122s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.086s
[verification:L141:1122s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	18.107s
[verification:L142:1122s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.472s
[verification:L143:1122s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.224s
[verification:L144:1215s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	94.686s
[verification:L145:1215s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.180s
[verification:L146:1215s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.905s
[verification:L147:1215s] [32m=== make verify-go GREEN ===(B[m
[verification:L148:1215s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L149:1215s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L150:1215s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L151:1215s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L152:1215s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L153:1215s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L154:1215s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L155:1215s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L156:1215s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L157:1215s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L158:1215s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L159:1215s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L160:1215s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L161:1215s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L162:1215s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L163:1215s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L164:1215s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L165:1215s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L166:1215s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L167:1215s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L168:1215s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L169:1215s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:371: process-handle signal; verify test owns the child
[verification:L170:1215s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:377: process-handle signal; verify test owns the child
[verification:L171:1215s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_usage_test.go:52: process-handle signal; verify test owns the child
[verification:L172:1215s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L173:1215s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L174:1215s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L175:1215s] ADVISORY /woodpecker/src/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
[verification:L176:1215s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L177:1215s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L178:1215s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L179:1215s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L180:1215s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L181:1215s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L182:1215s] ADVISORY /woodpecker/src/internal/lifecycle/review_usage_test.go:92: process-handle signal; verify test owns the child
[verification:L183:1215s] ADVISORY /woodpecker/src/internal/organization/ruling_finalization_process_test.go:132: self-scoped signal; verify child-test guard
[verification:L184:1215s] ADVISORY /woodpecker/src/internal/organization/ruling_observation_process_test.go:185: self-scoped signal; verify child-test guard
[verification:L185:1215s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L186:1215s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L187:1215s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L188:1215s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
[verification:L189:1215s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L190:1215s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L191:1215s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L192:1215s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L193:1215s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L194:1215s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L195:1215s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L196:1215s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L197:1215s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L198:1215s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L199:1215s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L200:1215s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L201:1215s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L202:1215s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L203:1215s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L204:1215s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L205:1215s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L206:1215s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L207:1215s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L208:1215s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L209:1215s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L210:1215s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L211:1215s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L212:1215s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L213:1215s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L214:1215s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L215:1215s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L216:1215s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L217:1215s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L218:1215s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L219:1215s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L220:1215s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L221:1216s] 
[verification:L222:1216s] [32m=== make verify GREEN (registry + active projects) ===(B[m


````

## archive.sha256

````
ad4233a9876b7e6d0ba41789766a8949108ac8349ccfd3cf92581d1f6cf851bb  /Volumes/AIPEMedia1/zeo-independent/overnight-717-719-20260921/retained-64d2d7aa/guest.tar.gz

````

## post-clock.txt

````
Tue Sep 22 10:31:44 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17972200   1232664      94% /
/dev/vdb1         40971488 15177436  23680620      40% /var/lib/docker

````

## retirement.json

````
{"request_id":"64d2d7aa1da0593abfe596b7bf829ad6088bc8b867ce838b790f9395401a6d8b","receipt_digest":"4509ee85ee194eeca4c8d8873c2234cd744f87841e9de0c2abebf16e9e8fea1f","retired_at":"2026-09-22T10:31:44.42732Z","retirement_helper":{"binary":"/home/rodbot.guest/.local/lib/zeo-ci-guest/7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455/zeo-ci-guest","sha256":"7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455"}}

````

## publication.json

````
{"receipt_digest":"sha256:4509ee85ee194eeca4c8d8873c2234cd744f87841e9de0c2abebf16e9e8fea1f","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"64d2d7aa1da0593abfe596b7bf829ad6088bc8b867ce838b790f9395401a6d8b","sha":"9dddc2085744b206b5bedfd63fd4da26ce6cf37b","state":"PUBLISHED"}

````

## remote-ref.json

````
{"ref":"refs/heads/principal/ci-review-reliability-20260921","node_id":"REF_kwDOTyiKvdoAM3JlZnMvaGVhZHMvcHJpbmNpcGFsL2NpLXJldmlldy1yZWxpYWJpbGl0eS0yMDI2MDkyMQ","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/ci-review-reliability-20260921","object":{"sha":"9dddc2085744b206b5bedfd63fd4da26ce6cf37b","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/9dddc2085744b206b5bedfd63fd4da26ce6cf37b"}}
````

## github-status-published.json

````
{"state":"pending","statuses":[{"url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/9dddc2085744b206b5bedfd63fd4da26ce6cf37b","avatar_url":"https://avatars.githubusercontent.com/oa/3856991?v=4","id":54656045879,"node_id":"SC_kwDOTyiKvc8AAAAMucETNw","state":"pending","description":"Pipeline is running","target_url":"https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/90/1","context":"ci/woodpecker/pr/runtime-go-v1","created_at":"2026-09-22T10:32:33Z","updated_at":"2026-09-22T10:32:33Z"}],"sha":"9dddc2085744b206b5bedfd63fd4da26ce6cf37b","total_count":1,"repository":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments"},"commit_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/9dddc2085744b206b5bedfd63fd4da26ce6cf37b","url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/9dddc2085744b206b5bedfd63fd4da26ce6cf37b/status"}
````

## woodpecker-observation.json

````
{
  "matching": [
    {
      "id": 1022,
      "number": 90,
      "status": "running",
      "commit": "9dddc2085744b206b5bedfd63fd4da26ce6cf37b",
      "started": 1790073150,
      "finished": 0
    }
  ],
  "latest": {
    "id": 1022,
    "number": 90,
    "status": "running",
    "commit": "9dddc2085744b206b5bedfd63fd4da26ce6cf37b"
  }
}

````

## host-capacity.txt

````
Filesystem   1024-blocks      Used Available Capacity  Mounted on
/dev/disk3s5   482797652 450494580   8683656    99%    /System/Volumes/Data

````

## preflight.txt

````
Tue Sep 22 10:10:16 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17889692   1315172      94% /
/dev/vdb1         40971488 15177424  23680632      40% /var/lib/docker
576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6  /home/rodbot.guest/.local/bin/woodpecker-cli
sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a

````

## source-delta.patch

````
diff --git a/docs/work-ledger-lane-query.md b/docs/work-ledger-lane-query.md
new file mode 100644
index 00000000..3e4f694f
--- /dev/null
+++ b/docs/work-ledger-lane-query.md
@@ -0,0 +1,37 @@
+# Admitted lane read
+
+A managed seat can call ledger.lane with its usual endpoint, session and scope
+and an empty query object. The service derives the lane from canonical reader
+admission and requires the supplied scope to match it exactly. Cross-lane
+chain/document reads remain separately admitted and audited; they cannot be
+presented as the caller's own lane.
+
+The response describes one exact charter scope at one immutable Git commit:
+
+- Original charter, current SOW and latest global record summaries.
+- Attributed current SOW status.
+- Exact open Architect ruling request locators, oldest first.
+- Up to eight newest learning summaries, newest first, and an explicit
+  more_learnings flag.
+
+Every locator can be followed through ledger.document at the returned commit.
+The latest global digest starts a fresh ledger.since query. The complete raw
+history remains available through chain/since; selection does not delete it.
+Documents and claims remain attributed data. A status of SHIPPED does not
+establish a passed gate, execution, current authority or merge permission.
+
+The store validates the complete lane and reference closure before returning
+any selection. Charter/current/latest, pending rulings and learnings share one
+checkout lock, Git head and disposable index. Corruption in history outside the
+selected records refuses the entire response. An empty scope produces an
+explicit empty view; it does not invent a charter.
+
+The response contains bounded metadata, not raw document bodies, and must fit
+the existing 512 KiB wire budget. Disclosure is audited before returning through
+the existing peer, endpoint, session and binding guards. Audit refusal prevents
+disclosure. The runtime does not grant authority through these locators.
+
+This is one charter's lane view, not organization-wide discovery, a blocked-work
+query or the final lifecycle projection. The runtime boot consumer, scheduled
+distillation packages, doctrine selection and measured complete boot-read bound
+remain separate work. Bounded metadata alone does not prove those requirements.
diff --git a/internal/service/work_ledger.go b/internal/service/work_ledger.go
index c2916cf1..d4436c07 100644
--- a/internal/service/work_ledger.go
+++ b/internal/service/work_ledger.go
@@ -35,7 +35,7 @@ func (c *Coordinator) handleWorkLedger(ctx context.Context, request RequestEnvel
 	switch verb {
 	case "rule":
 		return c.handleWorkLedgerRule(ctx, request)
-	case "chain", "since", "document", "rulings":
+	case "chain", "since", "document", "rulings", "lane":
 		return c.handleWorkLedgerRead(ctx, request)
 	case "open", "transition", "claim", "bind", "find", "close", "say", "ask", "distill":
 	default:
diff --git a/internal/service/work_ledger_read.go b/internal/service/work_ledger_read.go
index 7a34095e..0a548dfc 100644
--- a/internal/service/work_ledger_read.go
+++ b/internal/service/work_ledger_read.go
@@ -3,6 +3,7 @@ package service
 import (
 	"context"
 	"encoding/json"
+	"reflect"
 	"strings"
 
 	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
@@ -37,7 +38,7 @@ func (c *Coordinator) handleWorkLedgerRead(ctx context.Context, request RequestE
 		if authorityjson.Decode(input.Query, &chain) != nil || (method == "since" && chain.Since == "" && chain.Cursor == nil) {
 			return responseError("ledger.request_invalid", errWorkLedgerRefused)
 		}
-	case "rulings":
+	case "rulings", "lane":
 		var empty struct{}
 		if authorityjson.Decode(input.Query, &empty) != nil {
 			return responseError("ledger.request_invalid", errWorkLedgerRefused)
@@ -83,6 +84,9 @@ func (c *Coordinator) handleWorkLedgerRead(ctx context.Context, request RequestE
 				if reader.Seat != endpoint.Seat {
 					return errWorkLedgerRefused
 				}
+				if method == "lane" && !reflect.DeepEqual(reader.Lane, input.Scope) {
+					return errWorkLedgerRefused
+				}
 				guard := func() error {
 					if err := ctx.Err(); err != nil {
 						return err
@@ -100,7 +104,13 @@ func (c *Coordinator) handleWorkLedgerRead(ctx context.Context, request RequestE
 				}
 				var value any
 				var commit string
-				if method == "rulings" {
+				if method == "lane" {
+					page, err := store.QueryLane(ctx, reader.Lane)
+					if err != nil {
+						return err
+					}
+					value, commit = page, page.Commit
+				} else if method == "rulings" {
 					page, err := store.QueryPendingRulings(ctx, input.Scope)
 					if err != nil {
 						return err
diff --git a/internal/service/work_ledger_socket_test.go b/internal/service/work_ledger_socket_test.go
index 191b3005..669e9151 100644
--- a/internal/service/work_ledger_socket_test.go
+++ b/internal/service/work_ledger_socket_test.go
@@ -319,6 +319,19 @@ func TestLedgerSocketProviderHelper(t *testing.T) {
 			}
 			offset = *chunk.NextOffset
 		}
+		read("lane", fixture.Input.Scope, struct{}{})
+		other = fixture.Input.Scope
+		other.Stream = "another-lane"
+		read("lane", other, struct{}{})
+		other.Organization = "foreign"
+		read("lane", other, struct{}{})
+		if err := os.Chmod(fixture.AuditDirectory, 0777); err != nil {
+			t.Fatal(err)
+		}
+		read("lane", fixture.Input.Scope, struct{}{})
+		if err := os.Chmod(fixture.AuditDirectory, 0700); err != nil {
+			t.Fatal(err)
+		}
 	}
 	finish()
 }
@@ -704,16 +717,16 @@ func testManagedLedgerSocketMode(t *testing.T, ask, rule bool, automatic ...stri
 	if !reflect.DeepEqual(outcome.Replies[10].Result, outcome.Replies[11].Result) {
 		t.Fatal("learning replay changed receipt")
 	}
-	if len(outcome.Reads) != 12 {
+	if len(outcome.Reads) != 16 {
 		t.Fatalf("missing socket reads: %+v", outcome)
 	}
 	for i, r := range outcome.Reads {
-		if (r.Error != nil) != (i == 3 || i == 4) {
+		if (r.Error != nil) != (i == 3 || i == 4 || i >= 13) {
 			t.Fatalf("read %d: %+v", i, r)
 		}
 	}
 	audits, err := filepath.Glob(filepath.Join(recordRoot, ".git", "zeo-work-ledger", "reads", "*", "*.json"))
-	if err != nil || len(audits) != 10 {
+	if err != nil || len(audits) != 11 {
 		t.Fatalf("unaudited disclosure: %v %v", audits, err)
 	}
 	crossLane := false
@@ -753,6 +766,15 @@ func testManagedLedgerSocketMode(t *testing.T, ask, rule bool, automatic ...stri
 	if page.Records[4].Envelope.Kind != "learning" || page.Records[4].Envelope.Previous != page.Records[3].Digest || !bytes.Contains(page.Records[4].Document, []byte(page.Records[3].Digest)) {
 		t.Fatal("offline learning lost exact closeout source")
 	}
+	var socketLane workledger.LanePage
+	encoded, _ = json.Marshal(outcome.Reads[12].Result)
+	if json.Unmarshal(encoded, &socketLane) != nil {
+		t.Fatal("socket lane response invalid")
+	}
+	offlineLane, err := offline.QueryLane(ctx, scope)
+	if err != nil || !reflect.DeepEqual(socketLane, offlineLane) || socketLane.Status != "CLOSEOUT" || socketLane.Latest == nil || socketLane.Latest.Digest != page.Records[4].Digest || len(socketLane.Learnings) != 1 {
+		t.Fatal("socket lane differs from verified offline snapshot", err)
+	}
 	encoded, _ = json.Marshal(outcome.Reads[1].Result)
 	var chunk workledger.DocumentChunk
 	if json.Unmarshal(encoded, &chunk) != nil || !reflect.DeepEqual(chunk.Data, page.Records[0].Document) || chunk.Digest != page.Records[0].Digest {
diff --git a/internal/workledger/lane_query.go b/internal/workledger/lane_query.go
new file mode 100644
index 00000000..9922b418
--- /dev/null
+++ b/internal/workledger/lane_query.go
@@ -0,0 +1,133 @@
+package workledger
+
+import (
+	"context"
+	"database/sql"
+	"encoding/json"
+	"errors"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
+)
+
+const MaxLaneLearnings = 8
+
+// LanePage describes one exact charter scope at one verified Git snapshot.
+// Status is attributed SOW data, not proof of execution or current authority.
+// Latest.Digest is the starting point for a fresh since query. Documents remain
+// available through separately audited document reads at Commit.
+type LanePage struct {
+	Schema               string          `json:"schema"`
+	Scope                Scope           `json:"scope"`
+	Commit               string          `json:"commit"`
+	Charter              *RecordSummary  `json:"charter,omitempty"`
+	Current              *RecordSummary  `json:"current,omitempty"`
+	Latest               *RecordSummary  `json:"latest,omitempty"`
+	Status               string          `json:"status,omitempty"`
+	OpenArchitectRulings []PendingRuling `json:"open_architect_rulings"`
+	Learnings            []RecordSummary `json:"learnings"`
+	MoreLearnings        bool            `json:"more_learnings"`
+}
+
+// QueryLane validates the complete lane and referenced history before selecting
+// a bounded view. It does not enumerate all organization lanes or read document
+// bodies into the response. Runtime callers must derive the scope from admitted
+// reader authority and durably audit the disclosure.
+func (s *GitStore) QueryLane(ctx context.Context, scope Scope) (LanePage, error) {
+	if scope.Validate() != nil || scope.Organization != s.organization || scope.RecordRepository != s.repository {
+		return LanePage{}, ErrScope
+	}
+	if err := ctx.Err(); err != nil {
+		return LanePage{}, err
+	}
+	scope.Issues = append([]int(nil), scope.Issues...)
+	unlock, err := lockCheckout(ctx, s.root, s.rootInfo)
+	if err != nil {
+		return LanePage{}, err
+	}
+	defer unlock()
+	head, err := s.head(ctx)
+	if err != nil {
+		return LanePage{}, err
+	}
+	if err = privateDirectory(s.control); err != nil {
+		return LanePage{}, err
+	}
+	page := LanePage{Schema: "zeo.work-ledger-lane/v1", Scope: scope, Commit: head, OpenArchitectRulings: []PendingRuling{}, Learnings: []RecordSummary{}}
+	_, _, err = s.withLaneIndex(ctx, head, scope, func(db *sql.DB, _ int64) (*Record, *Record, error) {
+		read := func(path string) (*RecordSummary, *Record, error) {
+			raw, err := s.object(ctx, head, path)
+			if err != nil {
+				return nil, nil, err
+			}
+			record, err := ReadRecord(s.root, scope, path, raw)
+			if err != nil {
+				return nil, nil, err
+			}
+			return &RecordSummary{Envelope: record.Envelope, Digest: record.Digest, Path: path, Bytes: len(raw)}, &record, nil
+		}
+		for _, selection := range []struct {
+			query  string
+			target **RecordSummary
+		}{
+			{`SELECT path FROM records WHERE rev=1 ORDER BY seq LIMIT 1`, &page.Charter},
+			{`SELECT path FROM records WHERE rev>0 ORDER BY seq DESC LIMIT 1`, &page.Current},
+			{`SELECT path FROM records ORDER BY seq DESC LIMIT 1`, &page.Latest},
+		} {
+			var path string
+			if err := db.QueryRowContext(ctx, selection.query).Scan(&path); errors.Is(err, sql.ErrNoRows) {
+				continue
+			} else if err != nil {
+				return nil, nil, ErrStore
+			}
+			summary, record, err := read(path)
+			if err != nil {
+				return nil, nil, err
+			}
+			*selection.target = summary
+			if selection.target == &page.Current {
+				fields, _, err := corpus.ParseFrontmatter(record.Document)
+				if err != nil {
+					return nil, nil, ErrRecord
+				}
+				page.Status = corpus.String(fields["status"])
+			}
+		}
+		pending := PendingRulings{Commit: head, Requests: []PendingRuling{}}
+		if _, _, err := s.pendingRulingsAt(ctx, head, scope, db, &pending); err != nil {
+			return nil, nil, err
+		}
+		page.OpenArchitectRulings = pending.Requests
+		rows, err := db.QueryContext(ctx, `SELECT path FROM records WHERE kind='learning' ORDER BY seq DESC LIMIT ?`, MaxLaneLearnings+1)
+		if err != nil {
+			return nil, nil, ErrStore
+		}
+		defer rows.Close()
+		for rows.Next() {
+			if len(page.Learnings) == MaxLaneLearnings {
+				page.MoreLearnings = true
+				break
+			}
+			var path string
+			if rows.Scan(&path) != nil {
+				return nil, nil, ErrStore
+			}
+			summary, _, err := read(path)
+			if err != nil {
+				return nil, nil, err
+			}
+			page.Learnings = append(page.Learnings, *summary)
+		}
+		return nil, nil, rows.Err()
+	})
+	if err != nil {
+		return LanePage{}, err
+	}
+	if err := ctx.Err(); err != nil {
+		return LanePage{}, err
+	}
+	raw, err := json.Marshal(page)
+	if err != nil || len(raw) > MaxWireBytes {
+		return LanePage{}, ErrStore
+	}
+	return page, nil
+}
diff --git a/internal/workledger/lane_query_test.go b/internal/workledger/lane_query_test.go
new file mode 100644
index 00000000..f10b83ab
--- /dev/null
+++ b/internal/workledger/lane_query_test.go
@@ -0,0 +1,173 @@
+package workledger
+
+import (
+	"context"
+	"encoding/json"
+	"errors"
+	"fmt"
+	"os"
+	"path/filepath"
+	"reflect"
+	"strings"
+	"testing"
+	"time"
+)
+
+func TestLaneQueryBoundsRawGrowthAndRetainsOfflineSources(t *testing.T) {
+	s, scope, closed, command := learningFixture(t, "CLOSEOUT")
+	ctx := context.Background()
+	for i := 0; i < MaxLaneLearnings+2; i++ {
+		if _, err := s.AppendCommand(ctx, scope, "master", "session", fmt.Sprintf("learning-%d", i), "distill", commandJSON(t, command)); err != nil {
+			t.Fatal(err)
+		}
+	}
+	before, err := s.QueryLane(ctx, scope)
+	if err != nil || before.Charter == nil || before.Current == nil || before.Latest == nil || before.Current.Digest != closed.RecordDigest || before.Status != "CLOSEOUT" || len(before.Learnings) != MaxLaneLearnings || !before.MoreLearnings || len(before.OpenArchitectRulings) != 0 {
+		t.Fatal("incomplete bounded lane", before, err)
+	}
+	for i, record := range before.Learnings {
+		if record.Envelope.Kind != "learning" || (i > 0 && record.Envelope.Sequence >= before.Learnings[i-1].Envelope.Sequence) {
+			t.Fatal("learning order changed")
+		}
+	}
+	initial, _ := json.Marshal(before)
+	content := MessageContent{Metadata: MessageMetadata{Recipients: []string{"principal"}, Sources: []RecordReference{{Scope: scope, Digest: closed.RecordDigest}}}, Body: []byte(strings.Repeat("Raw text remains outside the boot locator view.\n", 1000))}
+	for i := 0; i < 12; i++ {
+		if _, err := s.AppendGuardedMessage(ctx, scope, "master", "session", fmt.Sprintf("raw-%d", i), content, func() error { return nil }); err != nil {
+			t.Fatal(err)
+		}
+	}
+	after, err := s.QueryLane(ctx, scope)
+	raw, encodeErr := json.Marshal(after)
+	if err != nil || encodeErr != nil || len(raw) > MaxWireBytes || len(raw) > len(initial)+1024 || strings.Contains(string(raw), "Raw text remains") || !reflect.DeepEqual(after.Learnings, before.Learnings) || !reflect.DeepEqual(after.Current, before.Current) || after.Latest.Envelope.Kind != "message" || after.Latest.Envelope.Sequence != before.Latest.Envelope.Sequence+12 {
+		t.Fatal("raw growth changed bounded selection", len(initial), len(raw), err)
+	}
+	clone := filepath.Join(t.TempDir(), "clone")
+	storeGit(t, s.root, "clone", "--no-local", s.root, clone)
+	clone, err = filepath.EvalSymlinks(clone)
+	if err != nil {
+		t.Fatal(err)
+	}
+	storeGit(t, clone, "remote", "set-url", "origin", "https://github.com/owner/org.git")
+	reader, err := NewGitStore(ctx, GitStoreConfig{Root: clone, GitBinary: s.git, Ref: s.ref, Organization: s.organization, RecordRepository: s.repository})
+	if err != nil {
+		t.Fatal(err)
+	}
+	offline, err := reader.QueryLane(ctx, scope)
+	if err != nil || !reflect.DeepEqual(after, offline) {
+		t.Fatal("offline lane changed", err)
+	}
+	chunk, err := reader.QueryDocument(ctx, scope, DocumentQuery{Commit: offline.Commit, Digest: offline.Learnings[0].Digest, Limit: MaxChunkBytes})
+	if err != nil || !strings.Contains(string(chunk.Data), closed.RecordDigest) {
+		t.Fatal("learning source unreachable offline", err)
+	}
+
+	// An old learning outside the bounded selection still participates in full
+	// history validation. Removing it must refuse the entire lane response.
+	history, err := reader.QueryChain(ctx, scope, ChainQuery{Limit: 4})
+	if err != nil {
+		t.Fatal(err)
+	}
+	storeGit(t, clone, "rm", history.Records[2].RelativePath)
+	storeGit(t, clone, "commit", "-m", "corrupt unselected learning history")
+	bad, err := reader.QueryLane(ctx, scope)
+	if err == nil || !reflect.DeepEqual(bad, LanePage{}) {
+		t.Fatal("partial disclosure from corrupt history", err)
+	}
+}
+
+func TestLaneQuerySharesPendingRulingSnapshot(t *testing.T) {
+	s, intent := rulingIntentFixture(t)
+	ctx := context.Background()
+	pending, err := s.QueryPendingRulings(ctx, intent.Scope)
+	if err != nil {
+		t.Fatal(err)
+	}
+	page, err := s.QueryLane(ctx, intent.Scope)
+	if err != nil || page.Current == nil || page.Latest == nil || page.Commit != pending.Commit || page.Current.Digest != pending.Current || !reflect.DeepEqual(page.OpenArchitectRulings, pending.Requests) {
+		t.Fatal("ruling projection differs", page, err)
+	}
+	var payload rulingPayload
+	if json.Unmarshal(intent.Operation.Payload, &payload) != nil {
+		t.Fatal("fixture payload")
+	}
+	if _, err := s.AppendGuardedRuling(ctx, payload.Admission, payload.Session, intent.Operation.ID, payload.Command, func() error { return nil }); err != nil {
+		t.Fatal(err)
+	}
+	after, err := s.QueryLane(ctx, intent.Scope)
+	if err != nil || len(after.OpenArchitectRulings) != 0 || after.Commit == page.Commit {
+		t.Fatal("resolved ruling retained", err)
+	}
+	// The old page's locators retain their original bytes after advancement.
+	chunk, err := s.QueryDocument(ctx, intent.Scope, DocumentQuery{Commit: page.Commit, Digest: page.Current.Digest, Limit: MaxChunkBytes})
+	if err != nil || chunk.Digest != page.Current.Digest {
+		t.Fatal("old snapshot locator changed", err)
+	}
+}
+
+func TestLaneQueryEmptyCancellationAndAuditAuthority(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	ctx := context.Background()
+	page, err := s.QueryLane(ctx, scope)
+	if err != nil || page.Charter != nil || page.Current != nil || page.Latest != nil || page.Status != "" || len(page.Learnings) != 0 || len(page.OpenArchitectRulings) != 0 {
+		t.Fatal("empty scope invented state", err)
+	}
+	first := openFixture(t, s, scope, source)
+	canceled, cancel := context.WithCancel(ctx)
+	cancel()
+	if _, err := s.QueryLane(canceled, scope); !errors.Is(err, context.Canceled) {
+		t.Fatal("canceled query accepted", err)
+	}
+	reader := ReadIdentity{SessionID: "session", PacketID: "packet", Seat: "master", BindingID: "binding", ProviderSessionID: "provider", Lane: scope}
+	if _, err := s.AuditRead(ctx, reader, scope, "lane", first.Commit, []byte("{}"), []byte("{}"), func() error { return nil }); err != nil {
+		t.Fatal(err)
+	}
+	reader.Lane.Stream = "foreign-lane"
+	if _, err := s.AuditRead(ctx, reader, scope, "lane", first.Commit, []byte("{}"), []byte("{}"), func() error { return nil }); !errors.Is(err, ErrScope) {
+		t.Fatal("foreign lane called mine", err)
+	}
+	// Audit failure cannot become permission for disclosure.
+	if err := os.Chmod(filepath.Join(s.control, "reads"), 0777); err != nil {
+		t.Fatal(err)
+	}
+	reader.Lane = scope
+	if _, err := s.AuditRead(ctx, reader, scope, "lane", first.Commit, []byte("{}"), []byte("{}"), func() error { return nil }); err == nil {
+		t.Fatal("unsafe audit accepted")
+	}
+}
+
+func TestLaneQueryConcurrentAppendKeepsOneSnapshot(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	first := openFixture(t, s, scope, source)
+	ctx, cancel := context.WithTimeout(context.Background(), 20*time.Second)
+	defer cancel()
+	command := commandJSON(t, StateCommand{Status: "PROGRESS", Reason: "Advance concurrently with the read."})
+	start := make(chan struct{})
+	done := make(chan error, 1)
+	go func() {
+		<-start
+		_, err := s.AppendCommand(ctx, scope, "master", "session", "advance", "transition", command)
+		done <- err
+	}()
+	close(start)
+	page, err := s.QueryLane(ctx, scope)
+	if err != nil {
+		t.Fatal(err)
+	}
+	if err := <-done; err != nil {
+		t.Fatal(err)
+	}
+	if page.Charter == nil || page.Current == nil || page.Latest == nil || page.Charter.Digest != first.RecordDigest || page.Current.Digest != page.Latest.Digest {
+		t.Fatal("mixed lane snapshot", page)
+	}
+	for _, record := range []*RecordSummary{page.Charter, page.Current, page.Latest} {
+		chunk, err := s.QueryDocument(ctx, scope, DocumentQuery{Commit: page.Commit, Digest: record.Digest, Limit: MaxChunkBytes})
+		if err != nil || chunk.Total != record.Bytes {
+			t.Fatal("locator absent from selected commit", err)
+		}
+	}
+	latest, err := s.QueryLane(ctx, scope)
+	if err != nil || latest.Status != "PROGRESS" || latest.Latest.Envelope.Sequence != 2 {
+		t.Fatal("committed advance lost", err)
+	}
+}
diff --git a/internal/workledger/read_audit.go b/internal/workledger/read_audit.go
index c5244b09..810b6a0a 100644
--- a/internal/workledger/read_audit.go
+++ b/internal/workledger/read_audit.go
@@ -47,7 +47,10 @@ func (s *GitStore) AuditRead(ctx context.Context, reader ReadIdentity, target Sc
 			return ReadAudit{}, ErrScope
 		}
 	}
-	if method != "chain" && method != "since" && method != "document" && method != "rulings" {
+	if method != "chain" && method != "since" && method != "document" && method != "rulings" && method != "lane" {
+		return ReadAudit{}, ErrScope
+	}
+	if method == "lane" && !reflect.DeepEqual(reader.Lane, target) {
 		return ReadAudit{}, ErrScope
 	}
 	if reader.RulingAdmission != nil {
diff --git a/internal/workledger/ruling_pending.go b/internal/workledger/ruling_pending.go
index cda1dd1d..aa2aba06 100644
--- a/internal/workledger/ruling_pending.go
+++ b/internal/workledger/ruling_pending.go
@@ -48,121 +48,126 @@ func (s *GitStore) QueryPendingRulings(ctx context.Context, scope Scope) (Pendin
 	}
 	result := PendingRulings{Schema: "zeo.work-ledger-pending-rulings/v1", Commit: head, Requests: []PendingRuling{}}
 	_, _, err = s.withLaneIndex(ctx, head, scope, func(db *sql.DB, _ int64) (*Record, *Record, error) {
-		var path string
-		err := db.QueryRowContext(ctx, `SELECT path FROM records WHERE rev>0 ORDER BY seq DESC LIMIT 1`).Scan(&path)
-		if errors.Is(err, sql.ErrNoRows) {
-			return nil, nil, nil
-		}
+		return s.pendingRulingsAt(ctx, head, scope, db, &result)
+	})
+	if err != nil {
+		return PendingRulings{}, err
+	}
+	raw, err := json.Marshal(result)
+	if err != nil || len(raw) > 512<<10 {
+		return PendingRulings{}, ErrRecord
+	}
+	return result, nil
+}
+
+// pendingRulingsAt uses the callers verified, locked snapshot and disposable index.
+func (s *GitStore) pendingRulingsAt(ctx context.Context, head string, scope Scope, db *sql.DB, result *PendingRulings) (*Record, *Record, error) {
+	var path string
+	err := db.QueryRowContext(ctx, `SELECT path FROM records WHERE rev>0 ORDER BY seq DESC LIMIT 1`).Scan(&path)
+	if errors.Is(err, sql.ErrNoRows) {
+		return nil, nil, nil
+	}
+	if err != nil {
+		return nil, nil, ErrStore
+	}
+	read := func(path string) (Record, map[string]any, error) {
+		raw, err := s.object(ctx, head, path)
 		if err != nil {
-			return nil, nil, ErrStore
+			return Record{}, nil, err
 		}
-		read := func(path string) (Record, map[string]any, error) {
-			raw, err := s.object(ctx, head, path)
-			if err != nil {
-				return Record{}, nil, err
-			}
-			record, err := ReadSOWRecord(s.root, scope, path, raw)
-			if err != nil {
-				return Record{}, nil, err
-			}
-			fields, _, err := corpus.ParseFrontmatter(record.Document)
-			return record, fields, err
-		}
-		current, fields, err := read(path)
+		record, err := ReadSOWRecord(s.root, scope, path, raw)
 		if err != nil {
-			return nil, nil, err
+			return Record{}, nil, err
 		}
-		result.Current = current.Digest
-		switch corpus.String(fields["status"]) {
-		case "SHIPPED", "CLOSEOUT", "SUPERSEDED", "VOIDED", "STALE":
-			return nil, nil, nil
+		fields, _, err := corpus.ParseFrontmatter(record.Document)
+		return record, fields, err
+	}
+	current, fields, err := read(path)
+	if err != nil {
+		return nil, nil, err
+	}
+	result.Current = current.Digest
+	switch corpus.String(fields["status"]) {
+	case "SHIPPED", "CLOSEOUT", "SUPERSEDED", "VOIDED", "STALE":
+		return nil, nil, nil
+	}
+	rows, ok := fields["open_questions"].([]any)
+	if fields["open_questions"] != nil && !ok || len(rows) > 128 {
+		return nil, nil, ErrRecord
+	}
+	targets := map[string]map[string]any{}
+	order := []string{}
+	seen := map[string]bool{}
+	for _, value := range rows {
+		row, ok := value.(map[string]any)
+		if !ok {
+			return nil, nil, ErrRecord
 		}
-		rows, ok := fields["open_questions"].([]any)
-		if fields["open_questions"] != nil && !ok || len(rows) > 128 {
+		id := corpus.String(row["id"])
+		if !questionID.MatchString(id) || seen[id] {
 			return nil, nil, ErrRecord
 		}
-		targets := map[string]map[string]any{}
-		order := []string{}
-		seen := map[string]bool{}
-		for _, value := range rows {
-			row, ok := value.(map[string]any)
-			if !ok {
-				return nil, nil, ErrRecord
-			}
-			id := corpus.String(row["id"])
-			if !questionID.MatchString(id) || seen[id] {
-				return nil, nil, ErrRecord
-			}
-			seen[id] = true
-			if corpus.String(row["status"]) == "OPEN" && corpus.String(row["requested_from"]) == "architect" {
-				targets[id] = row
-				order = append(order, id)
-			}
+		seen[id] = true
+		if corpus.String(row["status"]) == "OPEN" && corpus.String(row["requested_from"]) == "architect" {
+			targets[id] = row
+			order = append(order, id)
 		}
-		if len(targets) == 0 {
-			return nil, nil, nil
+	}
+	if len(targets) == 0 {
+		return nil, nil, nil
+	}
+	history, err := db.QueryContext(ctx, `SELECT path FROM records WHERE rev>0 ORDER BY seq`)
+	if err != nil {
+		return nil, nil, ErrStore
+	}
+	defer history.Close()
+	origins := map[string]string{}
+	originSequence := map[string]uint64{}
+	for history.Next() {
+		var path string
+		if history.Scan(&path) != nil {
+			return nil, nil, ErrStore
 		}
-		history, err := db.QueryContext(ctx, `SELECT path FROM records WHERE rev>0 ORDER BY seq`)
+		record, fields, err := read(path)
 		if err != nil {
-			return nil, nil, ErrStore
+			return nil, nil, err
 		}
-		defer history.Close()
-		origins := map[string]string{}
-		originSequence := map[string]uint64{}
-		for history.Next() {
-			var path string
-			if history.Scan(&path) != nil {
-				return nil, nil, ErrStore
+		questions, _ := fields["open_questions"].([]any)
+		for _, value := range questions {
+			row, ok := value.(map[string]any)
+			if !ok {
+				return nil, nil, ErrRecord
 			}
-			record, fields, err := read(path)
-			if err != nil {
-				return nil, nil, err
+			id := corpus.String(row["id"])
+			target, wanted := targets[id]
+			if !wanted || origins[id] != "" {
+				continue
 			}
-			questions, _ := fields["open_questions"].([]any)
-			for _, value := range questions {
-				row, ok := value.(map[string]any)
-				if !ok {
-					return nil, nil, ErrRecord
-				}
-				id := corpus.String(row["id"])
-				target, wanted := targets[id]
-				if !wanted || origins[id] != "" {
-					continue
-				}
-				// The earliest occurrence must itself introduce the exact question in a
-				// ruling request. Later requests copying that row are not new deliveries.
-				if record.Envelope.Kind != "ruling-request" || !reflect.DeepEqual(row, target) {
-					return nil, nil, ErrOperationConflict
-				}
-				origins[id] = record.Digest
-				originSequence[id] = record.Envelope.Sequence
+			// The earliest occurrence must itself introduce the exact question in a
+			// ruling request. Later requests copying that row are not new deliveries.
+			if record.Envelope.Kind != "ruling-request" || !reflect.DeepEqual(row, target) {
+				return nil, nil, ErrOperationConflict
 			}
+			origins[id] = record.Digest
+			originSequence[id] = record.Envelope.Sequence
 		}
-		if err := history.Err(); err != nil {
-			return nil, nil, err
-		}
-		sort.Slice(order, func(i, j int) bool {
-			if originSequence[order[i]] == originSequence[order[j]] {
-				return order[i] < order[j]
-			}
-			return originSequence[order[i]] < originSequence[order[j]]
-		})
-		for _, id := range order {
-			if origins[id] == "" {
-				return nil, nil, ErrRecord
-			}
-			copied := scope
-			copied.Issues = append([]int(nil), scope.Issues...)
-			result.Requests = append(result.Requests, PendingRuling{Request: RecordReference{Scope: copied, Digest: origins[id]}, QuestionID: id})
+	}
+	if err := history.Err(); err != nil {
+		return nil, nil, err
+	}
+	sort.Slice(order, func(i, j int) bool {
+		if originSequence[order[i]] == originSequence[order[j]] {
+			return order[i] < order[j]
 		}
-		return nil, nil, nil
+		return originSequence[order[i]] < originSequence[order[j]]
 	})
-	if err != nil {
-		return PendingRulings{}, err
-	}
-	raw, err := json.Marshal(result)
-	if err != nil || len(raw) > 512<<10 {
-		return PendingRulings{}, ErrRecord
+	for _, id := range order {
+		if origins[id] == "" {
+			return nil, nil, ErrRecord
+		}
+		copied := scope
+		copied.Issues = append([]int(nil), scope.Issues...)
+		result.Requests = append(result.Requests, PendingRuling{Request: RecordReference{Scope: copied, Digest: origins[id]}, QuestionID: id})
 	}
-	return result, nil
+	return nil, nil, nil
 }

````

## workflow-trigger-source.txt

````
.github/workflows/ci.yml:4:on:
.github/workflows/ci.yml:5:  workflow_dispatch:
.github/workflows/runtime-release-publish-v1.yml:4:on:
.github/workflows/runtime-release-publish-v1.yml:5:  workflow_dispatch:
.github/workflows/ci-policy-release-v1.yml:4:on:
.github/workflows/ci-policy-release-v1.yml:5:  workflow_dispatch:
.github/workflows/runtime-native.yml:4:on:
.github/workflows/runtime-native.yml:5:  workflow_dispatch:
.github/workflows/operator-native.yml:4:on:
.github/workflows/operator-native.yml:5:  workflow_dispatch:
.github/workflows/zeo.yml:4:on:
.github/workflows/zeo.yml:5:  workflow_dispatch:
.github/workflows/inference-native-engine-v2.yml:4:on:
.github/workflows/inference-native-engine-v2.yml:5:  workflow_dispatch:
.github/workflows/inference-native-engine-v1.yml:4:on:
.github/workflows/inference-native-engine-v1.yml:5:  workflow_dispatch:
.github/workflows/publish.yml:5:on:
.github/workflows/publish.yml:6:  workflow_dispatch:

````

