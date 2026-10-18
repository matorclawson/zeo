## qualification-summary.md

````
# #717/#719 learning-record qualification

Head dd56c28ed9ca5511b4e99ffdadb271267cf95d27, base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b.
PR https://github.com/rodriveracom/zero-employee/pull/138

The managed-peer ledger socket now supports distill through existing endpoint, binding, session and lane admission. The caller supplies kind, lesson and exact source references; the runtime derives attribution, date, ordering and ground. Canonical learnings records retain full source locators and follow the global EVENT chain without replacing SOW revisions. Every source must be an existing CLOSEOUT snapshot with no open questions. Historical closeouts remain valid after reopen. Doctrine candidates remain data.

Existing durable intent, private index, checkout locking and Git compare-and-swap preserve replay. Full read validation now follows learning source edges, including referenced history outside the selected page. Tests cover offline clones, replay after reopen, multiple lanes, malformed/missing/unclosed/foreign sources, corruption outside the page, four concurrent processes, child exit before/after Git publication, and managed-socket creation/replay/refusal/document readback.

The first e4d4f875 run failed because two socket-fixture pagination expectations still counted the pre-learning history. Signed failed evidence is retained. The corrected head changes those counts and checks the learning predecessor; no timeout was increased.

Full isolated zeoci PASSED 2026-09-22T09:48:08.134586Z–10:05:27.948764Z. Request b5791a038af3de27f57c0053652689b88ac6e9a8fe27fc8b7bfb0f576ac21621; plan ci-review-dd56c28e-v1 digest 7263e81d2ff95c7d1fa515702d1f786ee1d69313d1df829f9198f19c13a46c06. Source SHA256 b69a90528dcbc516c09ee7daf2f44e9a11c9144d8332ceb375dfeda4663b52eb. Output 28755 bytes, SHA256 3c91dbe237978a98760f9c7ec0edae586ad056d140f85f992ddcddd73e205951.

Learning tests passed 9.231s; actual socket fixture 7.556s; five automatic ruling-completion repetitions 70.562s. All focused suites, 13 race-test packages, six Darwin cross-compiles and make verify GREEN passed. Cross-compilation is not native execution acceptance.

Fresh preflight capacity/clock/capability/pins passed. Qualified receipt signature and source/log hashes/sizes verified. External guest archive SHA256 d7c070f0f19bf74a5d69bde9a981bd329de12132cd806e1489fd526b3bc60149; source exact, outcome0, archived worker28175 bytes exact signed-output suffix. Post-clock10:06:31Z NTP synchronized, clock capability absent, venue idle. Qualified retirement10:06:31.972378Z retained host evidence.

Receipt-bound publication completed, receipt digest sha256:e87ff8ca2ca22ee74ace3f0b9ef30e9bdcdb85ffabb48b7bdb4cb64af104842d. Independent GitHub ref equals dd56c28e. Authenticated Woodpecker readback now confirms pipeline89 RUNNING for this exact head; GitHub independently reports pending ci/woodpecker/pr/runtime-go-v1. Provider success and current-head App attestation are not yet established.
https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/89/1

Both issues remain incomplete. Scheduled distillation, boot consumption, doctrine, mirror, remaining ledger queries/projection, production review integration, cost correction/time/pricing/panels/retries, native/recovery/operator acceptance and current-head App attestation remain. A separate admitted lane-query change is prepared at9dddc208, unqualified and unpublished. Explicit delegation covers this existing-venue qualification and receipt-bound publication; no merge, activation, reserved operator act or original-checkout mutation occurred.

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
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger -run TestLearning -count=1; go test -race ./internal/service -run TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline -count=1; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run \"TestEvidencePromptMeasurement|TestReviewGenerationRetains|TestReviewGenerationBindsExactPromptMeasurement|TestReviewUsage|TestReviewTokenSettlement\" -count=1; go test -race ./internal/lifecycle -run \"TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure\" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run \"TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission\" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./cmd/zeo -run TestReviewSettlementConfiguration -count=1; go test -race ./internal/service -run \"TestReviewSource|TestReviewSettlement\" -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run \"TestPreparedTransaction|TestRuling|TestTransactionIdentity\" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run \"TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket\" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-dd56c28e-v1",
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
{"schema":"zeo.ci-request/v1","id":"b5791a038af3de27f57c0053652689b88ac6e9a8fe27fc8b7bfb0f576ac21621","plan_id":"ci-review-dd56c28e-v1","plan_digest":"7263e81d2ff95c7d1fa515702d1f786ee1d69313d1df829f9198f19c13a46c06","repository":"rodriveracom/zero-employee","head_sha":"dd56c28ed9ca5511b4e99ffdadb271267cf95d27","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"b69a90528dcbc516c09ee7daf2f44e9a11c9144d8332ceb375dfeda4663b52eb","generation":"ledgerdistill2","created_at":"2026-09-22T09:48:00.388484Z"}

````

## receipt.json

````
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"b5791a038af3de27f57c0053652689b88ac6e9a8fe27fc8b7bfb0f576ac21621","plan_id":"ci-review-dd56c28e-v1","plan_digest":"7263e81d2ff95c7d1fa515702d1f786ee1d69313d1df829f9198f19c13a46c06","repository":"rodriveracom/zero-employee","head_sha":"dd56c28ed9ca5511b4e99ffdadb271267cf95d27","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"b69a90528dcbc516c09ee7daf2f44e9a11c9144d8332ceb375dfeda4663b52eb","generation":"ledgerdistill2","created_at":"2026-09-22T09:48:00.388484Z"},"plan_digest":"7263e81d2ff95c7d1fa515702d1f786ee1d69313d1df829f9198f19c13a46c06","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-22T09:48:08.134586Z","completed_at":"2026-09-22T10:05:27.948764Z","log_digest":"3c91dbe237978a98760f9c7ec0edae586ad056d140f85f992ddcddd73e205951","log_bytes":28755,"signature":"woU/UPfpmMX6Wcb2oRQBikb3DYeSMuIjWz2vCrkgSgzDbz14FB/+FhCpaLlhYeOPCWEvBlImOfGWjMsP9lBzAg=="}

````

## output.log

````
Note: switching to 'dd56c28ed9ca5511b4e99ffdadb271267cf95d27'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "dd56c28ed9ca5511b4e99ffdadb271267cf95d27"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger -run TestLearning -count=1; go test -race ./internal/service -run TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline -count=1; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run "TestEvidencePromptMeasurement|TestReviewGenerationRetains|TestReviewGenerationBindsExactPromptMeasurement|TestReviewUsage|TestReviewTokenSettlement" -count=1; go test -race ./internal/lifecycle -run "TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run "TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./cmd/zeo -run TestReviewSettlementConfiguration -count=1; go test -race ./internal/service -run "TestReviewSource|TestReviewSettlement" -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L10:4s] go: downloading modernc.org/sqlite v1.57.0
[verification:L11:4s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:6s] go: downloading github.com/google/uuid v1.6.0
[verification:L13:51s] go: downloading modernc.org/libc v1.74.4
[verification:L14:63s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L15:63s] go: downloading modernc.org/mathutil v1.7.1
[verification:L16:63s] go: downloading modernc.org/memory v1.11.0
[verification:L17:63s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L18:95s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	9.231s
[verification:L19:110s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	7.556s
[verification:L20:112s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.057s
[verification:L21:117s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	2.719s
[verification:L22:120s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	2.015s
[verification:L23:121s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.018s
[verification:L24:131s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	8.449s
[verification:L25:136s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	4.594s
[verification:L26:137s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	1.181s
[verification:L27:139s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.306s
[verification:L28:139s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L29:139s] go: downloading github.com/mattn/go-isatty v0.0.24
[verification:L30:140s] go: downloading golang.org/x/text v0.14.0
[verification:L31:153s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	1.048s
[verification:L32:154s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	1.434s
[verification:L33:225s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	70.562s
[verification:L34:271s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	45.558s
[verification:L35:273s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.322s
[verification:L36:292s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	19.060s
[verification:L37:337s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	44.700s
[verification:L38:339s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.238s
[verification:L39:340s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.347s
[verification:L40:393s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	51.995s
[verification:L41:395s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.014s
[verification:L42:395s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.354s
[verification:L43:482s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	86.778s
[verification:L44:482s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.119s
[verification:L45:482s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.381s
[verification:L46:482s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.035s
[verification:L47:482s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.167s
[verification:L48:482s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.593s
[verification:L49:482s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.040s
[verification:L50:482s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	49.871s
[verification:L51:549s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	75.185s
[verification:L52:549s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.102s
[verification:L53:583s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	98.892s
[verification:L54:593s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L55:610s] project registry valid
[verification:L56:610s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L57:610s]   zeo-app: PLANNED (verify-app)
[verification:L58:610s] [34mRunning Go Unit 1 gate...(B[m
[verification:L59:654s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.466s
[verification:L60:654s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.008s
[verification:L61:654s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.014s
[verification:L62:654s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.017s
[verification:L63:654s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L64:654s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L65:654s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L66:654s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.050s
[verification:L67:654s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L68:654s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.015s
[verification:L69:654s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L70:654s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.016s
[verification:L71:654s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L72:654s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.341s
[verification:L73:654s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.398s
[verification:L74:654s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.242s
[verification:L75:654s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.568s
[verification:L76:654s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.025s
[verification:L77:654s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.168s
[verification:L78:654s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.044s
[verification:L79:656s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.399s
[verification:L80:660s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.736s
[verification:L81:660s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.008s
[verification:L82:660s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.007s
[verification:L83:661s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.571s
[verification:L84:661s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L85:699s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	38.843s
[verification:L86:699s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	3.548s
[verification:L87:699s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.027s
[verification:L88:699s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.014s
[verification:L89:699s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.027s
[verification:L90:699s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.097s
[verification:L91:699s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.780s
[verification:L92:699s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.267s
[verification:L93:699s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	10.917s
[verification:L94:701s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.847s
[verification:L95:701s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.044s
[verification:L96:701s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.009s
[verification:L97:702s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.014s
[verification:L98:705s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	3.066s
[verification:L99:705s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.022s
[verification:L100:705s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.126s
[verification:L101:706s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.005s
[verification:L102:770s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	64.594s
[verification:L103:770s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.007s
[verification:L104:770s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.030s
[verification:L105:770s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.316s
[verification:L106:770s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.005s
[verification:L107:770s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	46.680s
[verification:L108:896s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	127.379s
[verification:L109:896s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	3.024s
[verification:L110:896s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.656s
[verification:L111:896s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.253s
[verification:L112:896s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.968s
[verification:L113:896s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.100s
[verification:L114:896s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	48.996s
[verification:L115:896s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.014s
[verification:L116:896s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.402s
[verification:L117:896s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.022s
[verification:L118:896s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.029s
[verification:L119:896s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.102s
[verification:L120:896s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.063s
[verification:L121:896s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.007s
[verification:L122:896s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.017s
[verification:L123:896s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L124:896s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.008s
[verification:L125:896s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.521s
[verification:L126:896s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.007s
[verification:L127:896s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.703s
[verification:L128:896s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.099s
[verification:L129:896s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.208s
[verification:L130:896s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.043s
[verification:L131:896s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.445s
[verification:L132:896s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.375s
[verification:L133:896s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.220s
[verification:L134:956s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	73.630s
[verification:L135:956s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.119s
[verification:L136:956s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.940s
[verification:L137:956s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.023s
[verification:L138:956s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.791s
[verification:L139:956s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.082s
[verification:L140:956s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.086s
[verification:L141:956s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	18.113s
[verification:L142:956s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.456s
[verification:L143:956s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.230s
[verification:L144:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	81.560s
[verification:L145:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.214s
[verification:L146:1037s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.921s
[verification:L147:1037s] [32m=== make verify-go GREEN ===(B[m
[verification:L148:1037s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L149:1037s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L150:1037s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L151:1037s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L152:1037s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L153:1037s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L154:1037s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L155:1037s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L156:1037s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L157:1037s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L158:1037s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L159:1037s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L160:1037s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L161:1037s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L162:1037s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L163:1037s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L164:1037s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L165:1037s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L166:1037s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L167:1037s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L168:1037s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L169:1037s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:371: process-handle signal; verify test owns the child
[verification:L170:1037s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:377: process-handle signal; verify test owns the child
[verification:L171:1037s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_usage_test.go:52: process-handle signal; verify test owns the child
[verification:L172:1037s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L173:1037s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L174:1037s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L175:1037s] ADVISORY /woodpecker/src/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
[verification:L176:1037s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L177:1037s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L178:1037s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L179:1037s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L180:1037s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L181:1037s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L182:1037s] ADVISORY /woodpecker/src/internal/lifecycle/review_usage_test.go:92: process-handle signal; verify test owns the child
[verification:L183:1037s] ADVISORY /woodpecker/src/internal/organization/ruling_finalization_process_test.go:132: self-scoped signal; verify child-test guard
[verification:L184:1037s] ADVISORY /woodpecker/src/internal/organization/ruling_observation_process_test.go:185: self-scoped signal; verify child-test guard
[verification:L185:1037s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L186:1037s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L187:1037s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L188:1037s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
[verification:L189:1037s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L190:1037s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L191:1037s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L192:1037s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L193:1037s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L194:1037s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L195:1037s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L196:1037s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L197:1037s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L198:1037s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L199:1037s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L200:1037s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L201:1037s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L202:1037s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L203:1037s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L204:1037s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L205:1037s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L206:1037s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L207:1037s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L208:1037s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L209:1037s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L210:1037s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L211:1037s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L212:1037s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L213:1037s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L214:1037s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L215:1037s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L216:1037s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L217:1037s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L218:1037s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L219:1037s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L220:1037s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L221:1038s] 
[verification:L222:1038s] [32m=== make verify GREEN (registry + active projects) ===(B[m


````

## archive.sha256

````
d7c070f0f19bf74a5d69bde9a981bd329de12132cd806e1489fd526b3bc60149  /Volumes/AIPEMedia1/zeo-independent/overnight-717-719-20260921/retained-b5791a03/guest.tar.gz

````

## post-clock.txt

````
Tue Sep 22 10:06:31 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17972156   1232708      94% /
/dev/vdb1         40971488 15177424  23680632      40% /var/lib/docker

````

## retirement.json

````
{"request_id":"b5791a038af3de27f57c0053652689b88ac6e9a8fe27fc8b7bfb0f576ac21621","receipt_digest":"e87ff8ca2ca22ee74ace3f0b9ef30e9bdcdb85ffabb48b7bdb4cb64af104842d","retired_at":"2026-09-22T10:06:31.972378Z","retirement_helper":{"binary":"/home/rodbot.guest/.local/lib/zeo-ci-guest/7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455/zeo-ci-guest","sha256":"7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455"}}

````

## publication.json

````
{"receipt_digest":"sha256:e87ff8ca2ca22ee74ace3f0b9ef30e9bdcdb85ffabb48b7bdb4cb64af104842d","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"b5791a038af3de27f57c0053652689b88ac6e9a8fe27fc8b7bfb0f576ac21621","sha":"dd56c28ed9ca5511b4e99ffdadb271267cf95d27","state":"PUBLISHED"}

````

## remote-ref.json

````
{"ref":"refs/heads/principal/ci-review-reliability-20260921","node_id":"REF_kwDOTyiKvdoAM3JlZnMvaGVhZHMvcHJpbmNpcGFsL2NpLXJldmlldy1yZWxpYWJpbGl0eS0yMDI2MDkyMQ","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/ci-review-reliability-20260921","object":{"sha":"dd56c28ed9ca5511b4e99ffdadb271267cf95d27","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/dd56c28ed9ca5511b4e99ffdadb271267cf95d27"}}
````

## github-status.json

````
{"state":"pending","statuses":[{"url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/dd56c28ed9ca5511b4e99ffdadb271267cf95d27","avatar_url":"https://avatars.githubusercontent.com/oa/3856991?v=4","id":54654529789,"node_id":"SC_kwDOTyiKvc8AAAAMuanw_Q","state":"pending","description":"Pipeline is running","target_url":"https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/89/1","context":"ci/woodpecker/pr/runtime-go-v1","created_at":"2026-09-22T10:07:34Z","updated_at":"2026-09-22T10:07:34Z"}],"sha":"dd56c28ed9ca5511b4e99ffdadb271267cf95d27","total_count":1,"repository":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments"},"commit_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/dd56c28ed9ca5511b4e99ffdadb271267cf95d27","url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/dd56c28ed9ca5511b4e99ffdadb271267cf95d27/status"}
````

## woodpecker-observation.json

````
{
  "matching": [
    {
      "id": 1018,
      "number": 89,
      "status": "running",
      "commit": "dd56c28ed9ca5511b4e99ffdadb271267cf95d27",
      "started": 1790071651,
      "finished": 0
    }
  ],
  "latest": {
    "id": 1018,
    "number": 89,
    "status": "running",
    "commit": "dd56c28ed9ca5511b4e99ffdadb271267cf95d27"
  }
}

````

## host-capacity.txt

````
Filesystem   1024-blocks      Used Available Capacity  Mounted on
/dev/disk3s5   482797652 450317440   8860796    99%    /System/Volumes/Data

````

## preflight.txt

````
Tue Sep 22 09:48:00 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17889688   1315176      94% /
/dev/vdb1         40971488 15177412  23680644      40% /var/lib/docker
576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6  /home/rodbot.guest/.local/bin/woodpecker-cli
sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a

````

## source-delta.patch

````
diff --git a/docs/work-ledger-distillation.md b/docs/work-ledger-distillation.md
new file mode 100644
index 00000000..1a8d9f4b
--- /dev/null
+++ b/docs/work-ledger-distillation.md
@@ -0,0 +1,46 @@
+# Work-ledger learning records
+
+`ledger.distill` appends one attributed learning to an existing work lane. The
+managed peer must have that lane's explicit `distill` admission, current session,
+binding and held ownership. Humans, provider text and a source locator do not
+supply this authority. Runtime attribution and dates come from the existing
+fenced ledger writer.
+
+The command contains `kind`, `lesson` and `sources`. Kinds use the existing
+learnings vocabulary: `craft`, `gotcha`, `doctrine-candidate`. The lesson is
+nonempty and at most 4096 bytes. One to 128 unique sources are required; each
+contains the full ledger `scope` and exact content `digest`. Command size remains
+bounded by the existing ledger request limit.
+
+Every source must resolve in the same organization's record repository to a
+retained `CLOSEOUT` record with no unresolved questions. A charter, finding,
+message, `HANDOVER`, missing record or foreign organization cannot stand in for
+closed work. A learning describes those exact historical closeout snapshots;
+later reopening a work item does not erase its earlier learning or change replay.
+Cross-lane references are allowed within the organization. Validation reads
+source records internally and returns no source body; explicit document reads
+still use the normal disclosure audit.
+
+The record has kind `learning`, frontmatter genre `learnings`, and the canonical
+diary body fields `date`, `stream`, `kind`, `lesson`, `ground`. The runtime derives
+the date, stream and digest-based ground, while structured source references in
+frontmatter retain full scope. The existing corpus linter validates the learning
+shape. A doctrine candidate is data, not authority to edit or promote doctrine.
+
+Learning records share the global event sequence, previous-record link, durable
+intent and Git compare-and-swap commit with other ledger writes. They do not
+increment the SOW revision or replace its prose. The next SOW revision retains
+its separate SOW predecessor. Exact retry, restart and a fresh offline clone use
+the original operation identity and receipt. Changed content under the same
+operation is refused.
+
+Source validation runs both before append and during complete-history reads,
+including records outside the requested page. The existing bounded reference
+graph follows cross-lane sources and checks existence, ordering and closeout
+status. An incomplete or corrupt referenced history refuses the whole read.
+Exceeding the traversal bound refuses rather than returning truncated success.
+
+This verb is one part of #719. Scheduled distillation work packages, learning
+selection for bounded boot reads, doctrine promotion and the outbound/inbound
+mirror remain separate requirements. Source qualification does not activate a
+live ledger charter or confer production publication authority.
diff --git a/internal/service/work_ledger.go b/internal/service/work_ledger.go
index 44c79e69..c2916cf1 100644
--- a/internal/service/work_ledger.go
+++ b/internal/service/work_ledger.go
@@ -37,7 +37,7 @@ func (c *Coordinator) handleWorkLedger(ctx context.Context, request RequestEnvel
 		return c.handleWorkLedgerRule(ctx, request)
 	case "chain", "since", "document", "rulings":
 		return c.handleWorkLedgerRead(ctx, request)
-	case "open", "transition", "claim", "bind", "find", "close", "say", "ask":
+	case "open", "transition", "claim", "bind", "find", "close", "say", "ask", "distill":
 	default:
 		return responseError("ledger.method_refused", errWorkLedgerRefused)
 	}
diff --git a/internal/service/work_ledger_socket_test.go b/internal/service/work_ledger_socket_test.go
index a81e8186..191b3005 100644
--- a/internal/service/work_ledger_socket_test.go
+++ b/internal/service/work_ledger_socket_test.go
@@ -2,6 +2,7 @@ package service
 
 import (
 	"bufio"
+	"bytes"
 	"context"
 	"encoding/json"
 	"fmt"
@@ -237,6 +238,18 @@ func TestLedgerSocketProviderHelper(t *testing.T) {
 		call("say", "bad-source", badSource, false)
 		call("say", "foreign-message", message, true)
 		call("close", "close", workledger.StateCommand{Status: "CLOSEOUT", Reason: "Retain the fixture source chain.", Evidence: []string{receipt.RecordDigest}}, false)
+		var closeReceipt workledger.AppendReceipt
+		closeRaw, _ := json.Marshal(result.Replies[len(result.Replies)-1].Result)
+		if json.Unmarshal(closeRaw, &closeReceipt) != nil {
+			t.Fatal("closeout receipt unavailable")
+		}
+		learning := workledger.DistillCommand{Kind: "gotcha", Lesson: "Keep closed source pointers in the offline record.", Sources: []workledger.RecordReference{{Scope: fixture.Input.Scope, Digest: closeReceipt.RecordDigest}}}
+		call("distill", "learning", learning, false)
+		call("distill", "learning", learning, false)
+		badLearning := learning
+		badLearning.Sources = []workledger.RecordReference{reference}
+		call("distill", "open-source-learning", badLearning, false)
+		call("distill", "foreign-learning", learning, true)
 		read := func(method string, scope workledger.Scope, query any) ResponseEnvelope {
 			q, _ := json.Marshal(query)
 			params, _ := json.Marshal(workLedgerReadRequest{EndpointID: fixture.Input.EndpointID, SessionID: fixture.Input.SessionID, Scope: scope, Query: q})
@@ -254,7 +267,7 @@ func TestLedgerSocketProviderHelper(t *testing.T) {
 		r := read("chain", fixture.Input.Scope, workledger.ChainQuery{Limit: 64})
 		data, _ := json.Marshal(r.Result)
 		var page workledger.SummaryPage
-		if json.Unmarshal(data, &page) == nil && len(page.Records) == 4 {
+		if json.Unmarshal(data, &page) == nil && len(page.Records) == 5 {
 			read("document", fixture.Input.Scope, workledger.DocumentQuery{Commit: page.Commit, Digest: page.Records[0].Digest, Limit: workledger.MaxChunkBytes})
 		}
 		other := fixture.Input.Scope
@@ -278,7 +291,7 @@ func TestLedgerSocketProviderHelper(t *testing.T) {
 		resumed := read("since", fixture.Input.Scope, workledger.ChainQuery{Limit: 64, Cursor: delta.Next})
 		data, _ = json.Marshal(resumed.Result)
 		var tail workledger.SummaryPage
-		if json.Unmarshal(data, &tail) != nil || len(tail.Records) != 2 || tail.Next != nil || tail.Commit != delta.Commit || tail.Records[0].Envelope.Sequence != delta.Records[0].Envelope.Sequence+1 || tail.Records[0].Envelope.Kind != "message" {
+		if json.Unmarshal(data, &tail) != nil || len(tail.Records) != 3 || tail.Next != nil || tail.Commit != delta.Commit || tail.Records[0].Envelope.Sequence != delta.Records[0].Envelope.Sequence+1 || tail.Records[0].Envelope.Kind != "message" || tail.Records[2].Envelope.Kind != "learning" || tail.Records[2].Envelope.Previous != tail.Records[1].Digest {
 			t.Fatal("delta snapshot failed to resume")
 		}
 		large := read("chain", fixture.LargeScope, workledger.ChainQuery{Limit: 1})
@@ -422,7 +435,7 @@ func testManagedLedgerSocketMode(t *testing.T, ask, rule bool, automatic ...stri
 		}
 	}
 	check(journal.Bind(project, binding))
-	packet := organization.WorkPacket{SchemaVersion: 1, PacketID: "packet-ledger", Organization: scope.Organization, ProjectID: scope.Project, OwnerSeat: binding.Seat, MandateRefs: []string{"fixture-mandate"}, Scope: []string{"ledger"}, AcceptanceRefs: []string{"offline-chain"}, Baselines: []string{"charter"}, OwnershipKey: "ledger-work", AuthorizationID: "fixture-admission", WorkLedgerAdmission: &workledger.Admission{Schema: "zeo.work-ledger-admission/v1", Scope: scope, Verbs: []string{"ask", "close", "open", "say", "transition"}}}
+	packet := organization.WorkPacket{SchemaVersion: 1, PacketID: "packet-ledger", Organization: scope.Organization, ProjectID: scope.Project, OwnerSeat: binding.Seat, MandateRefs: []string{"fixture-mandate"}, Scope: []string{"ledger"}, AcceptanceRefs: []string{"offline-chain"}, Baselines: []string{"charter"}, OwnershipKey: "ledger-work", AuthorizationID: "fixture-admission", WorkLedgerAdmission: &workledger.Admission{Schema: "zeo.work-ledger-admission/v1", Scope: scope, Verbs: []string{"ask", "close", "distill", "open", "say", "transition"}}}
 	if rule {
 		packet.ProjectID, packet.WorkLedgerAdmission, packet.WorkLedgerRulingAdmission = project.ProjectID, nil, rulingGrant
 	}
@@ -674,11 +687,11 @@ func testManagedLedgerSocketMode(t *testing.T, ask, rule bool, automatic ...stri
 		}
 		return
 	}
-	if outcome.Error != "" || len(outcome.Replies) != 10 {
+	if outcome.Error != "" || len(outcome.Replies) != 14 {
 		t.Fatalf("socket outcome %+v", outcome)
 	}
 	for i, r := range outcome.Replies {
-		if (r.Error != nil) != (i == 3 || i == 6 || i == 7 || i == 8) {
+		if (r.Error != nil) != (i == 3 || i == 6 || i == 7 || i == 8 || i == 12 || i == 13) {
 			t.Fatalf("unexpected reply %d: %+v", i, r)
 		}
 	}
@@ -688,6 +701,9 @@ func testManagedLedgerSocketMode(t *testing.T, ask, rule bool, automatic ...stri
 	if !reflect.DeepEqual(outcome.Replies[4].Result, outcome.Replies[5].Result) {
 		t.Fatal("message replay changed receipt")
 	}
+	if !reflect.DeepEqual(outcome.Replies[10].Result, outcome.Replies[11].Result) {
+		t.Fatal("learning replay changed receipt")
+	}
 	if len(outcome.Reads) != 12 {
 		t.Fatalf("missing socket reads: %+v", outcome)
 	}
@@ -723,7 +739,7 @@ func testManagedLedgerSocketMode(t *testing.T, ask, rule bool, automatic ...stri
 		t.Fatal(err)
 	}
 	page, err := offline.QueryChain(ctx, scope, workledger.ChainQuery{Limit: 64})
-	if err != nil || len(page.Records) != 4 {
+	if err != nil || len(page.Records) != 5 {
 		t.Fatal("offline chain incomplete", err, len(page.Records))
 	}
 	for i, r := range page.Records {
@@ -734,6 +750,9 @@ func testManagedLedgerSocketMode(t *testing.T, ask, rule bool, automatic ...stri
 	if page.Records[2].Envelope.Kind != "message" || page.Records[3].Envelope.SOWPrevious != page.Records[1].Digest {
 		t.Fatal("message replaced SOW lineage")
 	}
+	if page.Records[4].Envelope.Kind != "learning" || page.Records[4].Envelope.Previous != page.Records[3].Digest || !bytes.Contains(page.Records[4].Document, []byte(page.Records[3].Digest)) {
+		t.Fatal("offline learning lost exact closeout source")
+	}
 	encoded, _ = json.Marshal(outcome.Reads[1].Result)
 	var chunk workledger.DocumentChunk
 	if json.Unmarshal(encoded, &chunk) != nil || !reflect.DeepEqual(chunk.Data, page.Records[0].Document) || chunk.Digest != page.Records[0].Digest {
diff --git a/internal/workledger/command.go b/internal/workledger/command.go
index b4086746..f3b83e0a 100644
--- a/internal/workledger/command.go
+++ b/internal/workledger/command.go
@@ -71,6 +71,13 @@ func (s *GitStore) AppendGuardedCommand(ctx context.Context, scope Scope, seat,
 		return AppendReceipt{}, ErrCommand
 	}
 	payload = bytes.Clone(payload)
+	if verb == "distill" {
+		command, err := DecodeDistillCommand(payload)
+		if err != nil {
+			return AppendReceipt{}, err
+		}
+		return s.appendLearning(ctx, scope, seat, requestedBy, operation, command, guard)
+	}
 	var open OpenCommand
 	var state StateCommand
 	var claim ClaimCommand
diff --git a/internal/workledger/git_store.go b/internal/workledger/git_store.go
index 9ff3d08f..6bbb8ec5 100644
--- a/internal/workledger/git_store.go
+++ b/internal/workledger/git_store.go
@@ -235,7 +235,7 @@ func (s *GitStore) appendSOW(ctx context.Context, scope Scope, seat string, op S
 	scope.Issues = append([]int(nil), scope.Issues...)
 	op.Payload = bytes.Clone(op.Payload)
 	switch op.Kind {
-	case "charter", "transition", "claim", "bind", "finding", "closeout", "ruling-request", "message":
+	case "charter", "transition", "claim", "bind", "finding", "closeout", "ruling-request", "message", "learning":
 	default:
 		return AppendReceipt{}, ErrStore
 	}
@@ -359,7 +359,7 @@ func (s *GitStore) appendSOW(ctx context.Context, scope Scope, seat string, op S
 			}
 			// A fresh clone has no private intent to validate. Resolve the
 			// existing message's references before acknowledging its replay.
-			if existing.Envelope.Kind == "message" {
+			if existing.Envelope.Kind == "message" || existing.Envelope.Kind == "learning" {
 				if err := s.validatePreparedRecord(ctx, head, scope, *existing); err != nil {
 					return AppendReceipt{}, err
 				}
diff --git a/internal/workledger/learning_append.go b/internal/workledger/learning_append.go
new file mode 100644
index 00000000..e6a7d216
--- /dev/null
+++ b/internal/workledger/learning_append.go
@@ -0,0 +1,91 @@
+package workledger
+
+import (
+	"bytes"
+	"context"
+	"database/sql"
+	"encoding/json"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
+)
+
+func (s *GitStore) appendLearning(ctx context.Context, scope Scope, seat, session, operation string, command DistillCommand, guard func() error) (AppendReceipt, error) {
+	if command.validate() != nil {
+		return AppendReceipt{}, ErrCommand
+	}
+	raw, err := json.Marshal(command)
+	if err != nil {
+		return AppendReceipt{}, ErrCommand
+	}
+	op := commandOperation(session, operation, "distill", "learning", raw)
+	return s.appendSOW(ctx, scope, seat, op, func(*Record) ([]byte, error) { return bytes.Clone(raw), nil }, guard)
+}
+
+func recordReferences(record Record) ([]RecordReference, error) {
+	fields, _, err := corpus.ParseFrontmatter(record.Document)
+	if err != nil {
+		return nil, ErrRecord
+	}
+	switch record.Envelope.Kind {
+	case "message":
+		raw, err := json.Marshal(fields["message"])
+		var metadata MessageMetadata
+		if err != nil || authorityjson.Decode(raw, &metadata) != nil {
+			return nil, ErrRecord
+		}
+		refs := append([]RecordReference(nil), metadata.Sources...)
+		if metadata.ReplyTo != nil {
+			refs = append(refs, *metadata.ReplyTo)
+		}
+		return refs, nil
+	case "learning":
+		raw, err := json.Marshal(fields["learning"])
+		var metadata LearningMetadata
+		if err != nil || authorityjson.Decode(raw, &metadata) != nil || metadata.validate() != nil {
+			return nil, ErrRecord
+		}
+		return metadata.Sources, nil
+	default:
+		return nil, ErrRecord
+	}
+}
+
+func closedLearningSource(record Record) bool {
+	if record.Envelope.Kind != "closeout" {
+		return false
+	}
+	fields, _, err := corpus.ParseFrontmatter(record.Document)
+	return err == nil && corpus.String(fields["status"]) == "CLOSEOUT" && !hasOpenQuestions(fields)
+}
+
+func (s *GitStore) validateLearningSources(ctx context.Context, head string, record Record) error {
+	refs, err := recordReferences(record)
+	if err != nil {
+		return err
+	}
+	for _, ref := range refs {
+		if ref.Scope.Organization != s.organization || ref.Scope.RecordRepository != s.repository {
+			return ErrScope
+		}
+		_, _, err := s.withLaneIndex(ctx, head, ref.Scope, func(db *sql.DB, _ int64) (*Record, *Record, error) {
+			var path string
+			if err := db.QueryRowContext(ctx, `SELECT path FROM records WHERE digest=?`, ref.Digest).Scan(&path); err != nil {
+				return nil, nil, ErrRecord
+			}
+			raw, err := s.object(ctx, head, path)
+			if err != nil {
+				return nil, nil, err
+			}
+			source, err := ReadRecord(s.root, ref.Scope, path, raw)
+			if err != nil || !closedLearningSource(source) || source.Envelope.RecordedAt.After(record.Envelope.RecordedAt) || (source.Envelope.Scope.Stream == record.Envelope.Scope.Stream && source.Envelope.Scope.Project == record.Envelope.Scope.Project && source.Envelope.Scope.Number == record.Envelope.Scope.Number && source.Envelope.Sequence >= record.Envelope.Sequence) {
+				return nil, nil, ErrRecord
+			}
+			return nil, nil, nil
+		})
+		if err != nil {
+			return err
+		}
+	}
+	return nil
+}
diff --git a/internal/workledger/learning_process_test.go b/internal/workledger/learning_process_test.go
new file mode 100644
index 00000000..0d7e5a55
--- /dev/null
+++ b/internal/workledger/learning_process_test.go
@@ -0,0 +1,91 @@
+package workledger
+
+import (
+	"context"
+	"encoding/json"
+	"errors"
+	"fmt"
+	"os"
+	"os/exec"
+	"reflect"
+	"testing"
+	"time"
+)
+
+func TestLearningProcessChild(t *testing.T) {
+	root := os.Getenv("ZEO_LEARNING_TEST_ROOT")
+	if root == "" {
+		return
+	}
+	var scope Scope
+	var command DistillCommand
+	if json.Unmarshal([]byte(os.Getenv("ZEO_LEARNING_TEST_SCOPE")), &scope) != nil || json.Unmarshal([]byte(os.Getenv("ZEO_LEARNING_TEST_COMMAND")), &command) != nil {
+		t.Fatal("invalid fixture")
+	}
+	git, err := exec.LookPath("git")
+	if err != nil {
+		t.Fatal(err)
+	}
+	s, err := NewGitStore(context.Background(), GitStoreConfig{Root: root, GitBinary: git, Ref: "refs/heads/ledger", Organization: scope.Organization, RecordRepository: scope.RecordRepository})
+	if err != nil {
+		t.Fatal(err)
+	}
+	s.after = func(stage string) {
+		if stage == os.Getenv("ZEO_LEARNING_TEST_EXIT") {
+			os.Exit(42)
+		}
+	}
+	if _, err := s.AppendCommand(context.Background(), scope, "master", "session", os.Getenv("ZEO_LEARNING_TEST_OPERATION"), "distill", commandJSON(t, command)); err != nil {
+		t.Fatal(err)
+	}
+}
+
+func learningChild(ctx context.Context, s *GitStore, scope Scope, command DistillCommand, operation, phase string) *exec.Cmd {
+	scopeRaw, _ := json.Marshal(scope)
+	commandRaw, _ := json.Marshal(command)
+	child := exec.CommandContext(ctx, os.Args[0], "-test.run=^TestLearningProcessChild$")
+	child.Env = append(os.Environ(), "ZEO_LEARNING_TEST_ROOT="+s.root, "ZEO_LEARNING_TEST_SCOPE="+string(scopeRaw), "ZEO_LEARNING_TEST_COMMAND="+string(commandRaw), "ZEO_LEARNING_TEST_OPERATION="+operation, "ZEO_LEARNING_TEST_EXIT="+phase)
+	return child
+}
+
+func TestLearningConcurrentProcessesAndLostResponse(t *testing.T) {
+	s, scope, _, command := learningFixture(t, "CLOSEOUT")
+	ctx, cancel := context.WithTimeout(context.Background(), 45*time.Second)
+	defer cancel()
+	children := make([]*exec.Cmd, 4)
+	for i := range children {
+		children[i] = learningChild(ctx, s, scope, command, fmt.Sprintf("learning-%d", i), "")
+		if err := children[i].Start(); err != nil {
+			t.Fatal(err)
+		}
+	}
+	for _, child := range children {
+		if err := child.Wait(); err != nil {
+			t.Fatal("concurrent learning write failed", err)
+		}
+	}
+	page, err := s.QueryChain(ctx, scope, ChainQuery{Limit: 64})
+	if err != nil || len(page.Records) != 6 {
+		t.Fatal("concurrent records collided", err)
+	}
+	for _, phase := range []string{"intent", "git-ref"} {
+		child := learningChild(ctx, s, scope, command, "exit-"+phase, phase)
+		output, err := child.CombinedOutput()
+		var exit *exec.ExitError
+		if !errors.As(err, &exit) || exit.ExitCode() != 42 {
+			t.Fatalf("missing process interruption: %v %s", err, output)
+		}
+		receipt, err := s.AppendCommand(ctx, scope, "master", "session", "exit-"+phase, "distill", commandJSON(t, command))
+		if err != nil {
+			t.Fatal("learning intent recovery failed", err)
+		}
+		replay, err := s.AppendCommand(ctx, scope, "master", "session", "exit-"+phase, "distill", commandJSON(t, command))
+		if err != nil || !reflect.DeepEqual(receipt, replay) {
+			t.Fatal("lost response changed learning receipt", err)
+		}
+	}
+	page, err = s.QueryChain(ctx, scope, ChainQuery{Limit: 64})
+	if err != nil || len(page.Records) != 8 {
+		t.Fatal("process recovery lost or duplicated learning", err)
+	}
+}
diff --git a/internal/workledger/learning_record.go b/internal/workledger/learning_record.go
new file mode 100644
index 00000000..09b2c5b7
--- /dev/null
+++ b/internal/workledger/learning_record.go
@@ -0,0 +1,179 @@
+package workledger
+
+import (
+	"bytes"
+	"encoding/json"
+	"fmt"
+	"path/filepath"
+	"reflect"
+	"strings"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
+	"gopkg.in/yaml.v3"
+)
+
+type LearningMetadata struct {
+	Sources []RecordReference `json:"sources"`
+}
+
+// The caller supplies a lesson and exact source locators, never attribution,
+// dates, runtime lineage or a replacement charter. A doctrine candidate remains
+// attributed data; this operation cannot promote doctrine.
+type DistillCommand struct {
+	Kind    string            `json:"kind"`
+	Lesson  string            `json:"lesson"`
+	Sources []RecordReference `json:"sources"`
+}
+
+type learningEntry struct {
+	Date   string `yaml:"date"`
+	Stream string `yaml:"stream"`
+	Kind   string `yaml:"kind"`
+	Lesson string `yaml:"lesson"`
+	Ground string `yaml:"ground"`
+}
+
+func (m LearningMetadata) validate() error {
+	if len(m.Sources) == 0 || len(m.Sources) > 128 {
+		return ErrRecord
+	}
+	seen := map[string]bool{}
+	for _, source := range m.Sources {
+		if source.Scope.Validate() != nil || !hash.MatchString(source.Digest) {
+			return ErrRecord
+		}
+		raw, _ := json.Marshal(source)
+		if seen[string(raw)] {
+			return ErrRecord
+		}
+		seen[string(raw)] = true
+	}
+	return nil
+}
+
+func (c DistillCommand) validate() error {
+	if c.Kind != "craft" && c.Kind != "gotcha" && c.Kind != "doctrine-candidate" {
+		return ErrCommand
+	}
+	if !commandText(c.Lesson, 4096) || (LearningMetadata{Sources: c.Sources}).validate() != nil {
+		return ErrCommand
+	}
+	return nil
+}
+
+func DecodeDistillCommand(raw []byte) (DistillCommand, error) {
+	var command DistillCommand
+	if len(raw) == 0 || len(raw) > MaxCommandBytes || authorityjson.Decode(raw, &command) != nil || command.validate() != nil {
+		return DistillCommand{}, ErrCommand
+	}
+	return command, nil
+}
+
+func learningRecordPath(e Envelope, d string) string {
+	name := fmt.Sprintf("%s-EVENT-%02d-learning-%020d-%s.md", e.Scope.Stream, e.Scope.Number, e.Sequence, strings.TrimPrefix(d, "sha256:"))
+	return filepath.ToSlash(filepath.Join("projects", e.Scope.Project, "sow", e.Scope.Stream, name))
+}
+
+func learningBody(e Envelope, command DistillCommand) ([]byte, error) {
+	grounds := make([]string, len(command.Sources))
+	for i, source := range command.Sources {
+		grounds[i] = source.Digest
+	}
+	return yaml.Marshal([]learningEntry{{Date: e.RecordedAt.UTC().Format("2006-01-02"), Stream: e.Scope.Stream, Kind: command.Kind, Lesson: command.Lesson, Ground: strings.Join(grounds, " ")}})
+}
+
+func learningMap(value any) (map[string]any, error) {
+	raw, err := json.Marshal(value)
+	if err != nil {
+		return nil, err
+	}
+	fields, _, err := corpus.ParseFrontmatter(append(append([]byte("---\n"), raw...), []byte("\n---\n")...))
+	return fields, err
+}
+
+// BuildLearningRecord is a pure codec. The writer must verify that every source
+// is an existing CLOSEOUT snapshot, under the checkout lock, before append.
+func BuildLearningRecord(root string, e Envelope, command DistillCommand) (Record, error) {
+	if !filepath.IsAbs(root) || e.Kind != "learning" || e.Sequence < 2 || e.SourceDigest != "" || e.SOWPrevious != "" || command.validate() != nil {
+		return Record{}, ErrRecord
+	}
+	metadata, err := learningMap(LearningMetadata{Sources: command.Sources})
+	if err != nil {
+		return Record{}, ErrRecord
+	}
+	body, err := learningBody(e, command)
+	if err != nil {
+		return Record{}, ErrRecord
+	}
+	day := e.RecordedAt.UTC().Format("2006-01-02")
+	fields := map[string]any{"genre": "learnings", "created": day, "updated": day, "learning": metadata}
+	source, err := corpus.RenderFrontmatter(fields, body)
+	if err != nil {
+		return Record{}, ErrRecord
+	}
+	e.SourceDigest = digest(source)
+	if e.validateIdentity() != nil {
+		return Record{}, ErrRecord
+	}
+	fields[envelopeField], err = learningMap(e)
+	if err != nil {
+		return Record{}, ErrRecord
+	}
+	raw, err := corpus.RenderFrontmatter(fields, body)
+	if err != nil {
+		return Record{}, ErrRecord
+	}
+	return ReadLearningRecord(root, e.Scope, learningRecordPath(e, digest(raw)), raw)
+}
+
+func ReadLearningRecord(root string, scope Scope, path string, raw []byte) (Record, error) {
+	if !filepath.IsAbs(root) || scope.Validate() != nil || len(raw) == 0 || len(raw) > MaxRecordBytes {
+		return Record{}, ErrRecord
+	}
+	fields, body, err := corpus.ParseFrontmatter(raw)
+	if err != nil || !unambiguousFields(fields) || len(body) == 0 || len(body) > MaxCommandBytes {
+		return Record{}, ErrRecord
+	}
+	var document struct {
+		Genre    string           `json:"genre"`
+		Created  string           `json:"created"`
+		Updated  string           `json:"updated"`
+		Envelope Envelope         `json:"work_ledger_record"`
+		Learning LearningMetadata `json:"learning"`
+	}
+	encoded, err := json.Marshal(fields)
+	if err != nil || authorityjson.Decode(encoded, &document) != nil {
+		return Record{}, ErrRecord
+	}
+	e := document.Envelope
+	if e.validateIdentity() != nil || e.Kind != "learning" || e.Sequence < 2 || e.SOWPrevious != "" || !reflect.DeepEqual(e.Scope, scope) || document.Learning.validate() != nil {
+		return Record{}, ErrRecord
+	}
+	day := e.RecordedAt.UTC().Format("2006-01-02")
+	if document.Genre != "learnings" || document.Created != day || document.Updated != day {
+		return Record{}, ErrRecord
+	}
+	var entries []learningEntry
+	decoder := yaml.NewDecoder(bytes.NewReader(body))
+	decoder.KnownFields(true)
+	if decoder.Decode(&entries) != nil || len(entries) != 1 {
+		return Record{}, ErrRecord
+	}
+	command := DistillCommand{Kind: entries[0].Kind, Lesson: entries[0].Lesson, Sources: document.Learning.Sources}
+	canonicalBody, err := learningBody(e, command)
+	if err != nil || command.validate() != nil || !bytes.Equal(body, canonicalBody) {
+		return Record{}, ErrRecord
+	}
+	d := digest(raw)
+	canonical, err := corpus.RenderFrontmatter(fields, body)
+	if err != nil || !bytes.Equal(raw, canonical) || path != learningRecordPath(e, d) {
+		return Record{}, ErrRecord
+	}
+	delete(fields, envelopeField)
+	source, err := corpus.RenderFrontmatter(fields, body)
+	if err != nil || digest(source) != e.SourceDigest || corpus.LintBytes(filepath.Join(root, filepath.FromSlash(path)), raw, corpus.Options{Root: root, CommitMode: true}).Status == "FAIL" {
+		return Record{}, ErrRecord
+	}
+	return Record{Envelope: e, Digest: d, RelativePath: path, Document: bytes.Clone(raw)}, nil
+}
diff --git a/internal/workledger/learning_test.go b/internal/workledger/learning_test.go
new file mode 100644
index 00000000..071bfeee
--- /dev/null
+++ b/internal/workledger/learning_test.go
@@ -0,0 +1,221 @@
+package workledger
+
+import (
+	"context"
+	"encoding/json"
+	"os"
+	"path/filepath"
+	"reflect"
+	"strings"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
+)
+
+func learningFixture(t *testing.T, status string) (*GitStore, Scope, AppendReceipt, DistillCommand) {
+	t.Helper()
+	s, scope, source := storeFixture(t)
+	first := openFixture(t, s, scope, source)
+	closed, err := s.AppendCommand(context.Background(), scope, "master", "session", "close", "close", commandJSON(t, StateCommand{Status: status, Reason: "Retain the closed snapshot.", Evidence: []string{first.RecordDigest}}))
+	if err != nil {
+		t.Fatal(err)
+	}
+	return s, scope, closed, DistillCommand{Kind: "gotcha", Lesson: "Retain source pointers across interruption.", Sources: []RecordReference{{Scope: scope, Digest: closed.RecordDigest}}}
+}
+
+func TestLearningReplayOfflineAndIndependentSOWLineage(t *testing.T) {
+	s, scope, closed, command := learningFixture(t, "CLOSEOUT")
+	ctx := context.Background()
+	raw := commandJSON(t, command)
+	first, err := s.AppendCommand(ctx, scope, "master", "session", "distill", "distill", raw)
+	if err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.AppendCommand(ctx, scope, "master", "session", "resume", "transition", commandJSON(t, StateCommand{Status: "PROGRESS", Reason: "A new phase preserves the prior closeout."})); err != nil {
+		t.Fatal(err)
+	}
+	replay, err := s.AppendCommand(ctx, scope, "master", "session", "distill", "distill", raw)
+	if err != nil || !reflect.DeepEqual(first, replay) {
+		t.Fatal("historical learning replay changed", err)
+	}
+	clone := filepath.Join(t.TempDir(), "clone")
+	storeGit(t, s.root, "clone", "--no-local", s.root, clone)
+	storeGit(t, clone, "remote", "set-url", "origin", "https://github.com/owner/org.git")
+	clone, err = filepath.EvalSymlinks(clone)
+	if err != nil {
+		t.Fatal(err)
+	}
+	reader, err := NewGitStore(ctx, GitStoreConfig{Root: clone, GitBinary: s.git, Ref: s.ref, Organization: scope.Organization, RecordRepository: scope.RecordRepository})
+	if err != nil {
+		t.Fatal(err)
+	}
+	page, err := reader.QueryChain(ctx, scope, ChainQuery{Limit: 64})
+	if err != nil || len(page.Records) != 4 {
+		t.Fatal("offline chain incomplete", err)
+	}
+	learning, resumed := page.Records[2], page.Records[3]
+	fields, _, err := corpus.ParseFrontmatter(learning.Document)
+	if err != nil || fields["genre"] != "learnings" || fields["rev"] != nil || fields["sow"] != nil || learning.Envelope.Kind != "learning" || learning.Envelope.Previous != closed.RecordDigest || resumed.Envelope.Previous != learning.Digest || resumed.Envelope.SOWPrevious != closed.RecordDigest {
+		t.Fatal("learning replaced SOW revision or source chain", err)
+	}
+	refs, err := recordReferences(learning)
+	if err != nil || !reflect.DeepEqual(refs, command.Sources) {
+		t.Fatal("offline source pointers lost", err)
+	}
+	replay, err = reader.AppendCommand(ctx, scope, "master", "session", "distill", "distill", raw)
+	if err != nil || !reflect.DeepEqual(first, replay) {
+		t.Fatal("fresh clone duplicated learning", err)
+	}
+	command.Lesson = "Different lesson under the same operation."
+	if _, err := reader.AppendCommand(ctx, scope, "master", "session", "distill", "distill", commandJSON(t, command)); err == nil {
+		t.Fatal("changed replay accepted")
+	}
+}
+
+func TestLearningRefusesUnclosedMissingAndForeignSources(t *testing.T) {
+	for _, mode := range []string{"handover", "missing", "open", "foreign", "duplicate", "no-source", "unknown-kind"} {
+		t.Run(mode, func(t *testing.T) {
+			status := "CLOSEOUT"
+			if mode == "handover" {
+				status = "HANDOVER"
+			}
+			s, scope, _, command := learningFixture(t, status)
+			switch mode {
+			case "missing":
+				command.Sources[0].Digest = "sha256:" + strings.Repeat("0", 64)
+			case "open":
+				page, err := s.QueryChain(context.Background(), scope, ChainQuery{Limit: 1})
+				if err != nil {
+					t.Fatal(err)
+				}
+				command.Sources[0].Digest = page.Records[0].Digest
+			case "foreign":
+				command.Sources[0].Scope.Organization = "other-org"
+			case "duplicate":
+				command.Sources = append(command.Sources, command.Sources[0])
+			case "no-source":
+				command.Sources = nil
+			case "unknown-kind":
+				command.Kind = "automatic-doctrine"
+			}
+			before := storeGit(t, s.root, "rev-parse", "HEAD")
+			if _, err := s.AppendCommand(context.Background(), scope, "master", "session", "distill", "distill", commandJSON(t, command)); err == nil {
+				t.Fatal("unverified source accepted")
+			}
+			if storeGit(t, s.root, "rev-parse", "HEAD") != before {
+				t.Fatal("refusal wrote a record")
+			}
+		})
+	}
+}
+
+func TestLearningRetainsMultipleClosedLanesAndDetectsSourceCorruption(t *testing.T) {
+	s, scope, _, command := learningFixture(t, "CLOSEOUT")
+	other := scope
+	other.Stream = "another-closed-lane"
+	ctx := context.Background()
+	opened, err := s.AppendCommand(ctx, other, "principal", "other-session", "other-open", "open", commandJSON(t, OpenCommand{Title: "Other work", DoneWhen: "Its closeout is retained.", Body: "# Other charter\n"}))
+	if err != nil {
+		t.Fatal(err)
+	}
+	closed, err := s.AppendCommand(ctx, other, "principal", "other-session", "other-close", "close", commandJSON(t, StateCommand{Status: "CLOSEOUT", Reason: "Closed other lane.", Evidence: []string{opened.RecordDigest}}))
+	if err != nil {
+		t.Fatal(err)
+	}
+	command.Sources = append(command.Sources, RecordReference{Scope: other, Digest: closed.RecordDigest})
+	if _, err := s.AppendCommand(ctx, scope, "master", "session", "distill-many", "distill", commandJSON(t, command)); err != nil {
+		t.Fatal("multiple closed lanes refused", err)
+	}
+	page, err := s.QueryChain(ctx, scope, ChainQuery{Limit: 64})
+	if err != nil || len(page.Records) != 3 {
+		t.Fatal("cross-lane learning unreadable", err)
+	}
+	refs, err := recordReferences(page.Records[2])
+	if err != nil || !reflect.DeepEqual(refs, command.Sources) {
+		t.Fatal("distillation dropped a source lane", err)
+	}
+	path := filepath.Join(s.root, closed.RecordPath)
+	raw, err := os.ReadFile(path)
+	if err != nil {
+		t.Fatal(err)
+	}
+	if err := os.WriteFile(path, append(raw, []byte("corrupt retained source\n")...), 0644); err != nil {
+		t.Fatal(err)
+	}
+	storeGit(t, s.root, "add", closed.RecordPath)
+	storeGit(t, s.root, "commit", "-m", "Corrupt a referenced source fixture")
+	if page, err := s.QueryChain(ctx, scope, ChainQuery{Limit: 1}); err == nil || len(page.Records) != 0 {
+		t.Fatal("cross-lane source corruption hidden outside page")
+	}
+}
+
+func TestLearningOfflineValidationRejectsInvalidSourceOutsidePage(t *testing.T) {
+	for _, mode := range []string{"open", "missing", "handover"} {
+		t.Run(mode, func(t *testing.T) {
+			status := "CLOSEOUT"
+			if mode == "handover" {
+				status = "HANDOVER"
+			}
+			s, scope, _, command := learningFixture(t, status)
+			page, err := s.QueryChain(context.Background(), scope, ChainQuery{Limit: 64})
+			if err != nil {
+				t.Fatal(err)
+			}
+			if mode == "open" {
+				command.Sources[0].Digest = page.Records[0].Digest
+			}
+			if mode == "missing" {
+				command.Sources[0].Digest = "sha256:" + strings.Repeat("0", 64)
+			}
+			e := page.Records[1].Envelope
+			e.Kind, e.Sequence, e.Previous, e.SOWPrevious, e.SourceDigest, e.OperationID = "learning", 3, page.Records[1].Digest, "", "", "imported-learning"
+			e.RecordedAt = e.RecordedAt.Add(time.Second)
+			e.RequestDigest = digest([]byte("imported-learning"))
+			record, err := BuildLearningRecord(s.root, e, command)
+			if err != nil {
+				t.Fatal("codec should defer source existence to full history", err)
+			}
+			if err := os.WriteFile(filepath.Join(s.root, record.RelativePath), record.Document, 0644); err != nil {
+				t.Fatal(err)
+			}
+			storeGit(t, s.root, "add", record.RelativePath)
+			storeGit(t, s.root, "commit", "-m", "Import canonical record with invalid provenance")
+			if result, err := s.QueryChain(context.Background(), scope, ChainQuery{Limit: 1}); err == nil || len(result.Records) != 0 {
+				t.Fatal("unreturned invalid learning hidden by page boundary")
+			}
+		})
+	}
+}
+
+func TestLearningCodecRejectsForgedFieldsAndGround(t *testing.T) {
+	s, scope, _, command := learningFixture(t, "CLOSEOUT")
+	r, err := s.AppendCommand(context.Background(), scope, "master", "session", "distill", "distill", commandJSON(t, command))
+	if err != nil {
+		t.Fatal(err)
+	}
+	raw, err := os.ReadFile(filepath.Join(s.root, r.RecordPath))
+	if err != nil {
+		t.Fatal(err)
+	}
+	for _, mode := range []string{"ground", "date", "unknown-field", "body-field"} {
+		fields, body, _ := corpus.ParseFrontmatter(raw)
+		switch mode {
+		case "ground":
+			body = []byte(strings.ReplaceAll(string(body), command.Sources[0].Digest, "invented"))
+		case "date":
+			fields["created"] = "1999-01-01"
+		case "unknown-field":
+			fields["authority"] = "forged"
+		case "body-field":
+			body = append(body, []byte("  authority: forged\n")...)
+		}
+		changed, _ := corpus.RenderFrontmatter(fields, body)
+		var e Envelope
+		encoded, _ := json.Marshal(fields[envelopeField])
+		_ = json.Unmarshal(encoded, &e)
+		if _, err := ReadLearningRecord(s.root, scope, learningRecordPath(e, digest(changed)), changed); err == nil {
+			t.Fatal("forged learning accepted", mode)
+		}
+	}
+}
diff --git a/internal/workledger/mixed_append.go b/internal/workledger/mixed_append.go
index 21003058..8ba30202 100644
--- a/internal/workledger/mixed_append.go
+++ b/internal/workledger/mixed_append.go
@@ -58,6 +58,9 @@ func (s *GitStore) latestSOW(ctx context.Context, head string, scope Scope) (*Re
 }
 
 func (s *GitStore) validatePreparedRecord(ctx context.Context, head string, scope Scope, record Record) error {
+	if record.Envelope.Kind == "learning" {
+		return s.validateLearningSources(ctx, head, record)
+	}
 	if record.Envelope.Kind == "message" {
 		fields, _, err := corpus.ParseFrontmatter(record.Document)
 		if err != nil {
@@ -128,6 +131,21 @@ func (s *GitStore) buildAppendRecord(ctx context.Context, head string, scope Sco
 		e.Sequence = tip.Envelope.Sequence + 1
 		e.Previous = tip.Digest
 	}
+	if op.Kind == "learning" {
+		raw, err := prepare(nil)
+		if err != nil {
+			return Record{}, err
+		}
+		command, err := DecodeDistillCommand(raw)
+		if err != nil {
+			return Record{}, err
+		}
+		record, err := BuildLearningRecord(s.root, e, command)
+		if err != nil {
+			return Record{}, err
+		}
+		return record, s.validatePreparedRecord(ctx, head, scope, record)
+	}
 	if op.Kind == "message" {
 		raw, err := prepare(nil)
 		if err != nil {
diff --git a/internal/workledger/record.go b/internal/workledger/record.go
index 21b1a9c5..8678fc24 100644
--- a/internal/workledger/record.go
+++ b/internal/workledger/record.go
@@ -102,7 +102,7 @@ func (e Envelope) validateIdentity() error {
 	if validateTransactionPart(e) != nil {
 		return ErrRecord
 	}
-	if e.SOWPrevious != "" && (!hash.MatchString(e.SOWPrevious) || e.Sequence < 2 || e.Kind == "message") {
+	if e.SOWPrevious != "" && (!hash.MatchString(e.SOWPrevious) || e.Sequence < 2 || e.Kind == "message" || e.Kind == "learning") {
 		return ErrRecord
 	}
 	if e.RequestDigest != "" && !hash.MatchString(e.RequestDigest) {
diff --git a/internal/workledger/record_reader.go b/internal/workledger/record_reader.go
index 3f7c0b48..3ec37a5c 100644
--- a/internal/workledger/record_reader.go
+++ b/internal/workledger/record_reader.go
@@ -26,6 +26,8 @@ func ReadRecord(root string, scope Scope, path string, data []byte) (Record, err
 		return Record{}, ErrRecord
 	}
 	switch envelope.Kind {
+	case "learning":
+		return ReadLearningRecord(root, scope, path, data)
 	case "ruling":
 		return ReadRulingRecord(root, scope, path, data)
 	case "message":
diff --git a/internal/workledger/reference_closure.go b/internal/workledger/reference_closure.go
index dfc8e830..aa65bdaf 100644
--- a/internal/workledger/reference_closure.go
+++ b/internal/workledger/reference_closure.go
@@ -6,9 +6,6 @@ import (
 	"encoding/json"
 	"net/url"
 	"os"
-
-	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
-	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
 )
 
 // MaxReferenceLanes bounds the in-memory traversal frontier. Exceeding the
@@ -21,7 +18,7 @@ const MaxReferenceLanes = 256
 // so corruption outside the requested page cannot be hidden behind a locator.
 func (s *GitStore) validateReferenceClosure(ctx context.Context, head string, scope Scope, initial *sql.DB) error {
 	var messages int64
-	if err := initial.QueryRowContext(ctx, `SELECT count(*) FROM records WHERE kind='message'`).Scan(&messages); err != nil {
+	if err := initial.QueryRowContext(ctx, `SELECT count(*) FROM records WHERE kind IN ('message','learning')`).Scan(&messages); err != nil {
 		return ErrStore
 	}
 	if messages == 0 {
@@ -40,7 +37,7 @@ func (s *GitStore) validateReferenceClosure(ctx context.Context, head string, sc
 	}
 	defer graph.Close()
 	graph.SetMaxOpenConns(1)
-	if _, err = graph.ExecContext(ctx, `CREATE TABLE nodes(lane TEXT NOT NULL,digest TEXT NOT NULL,seq INTEGER NOT NULL,seconds INTEGER NOT NULL,nanos INTEGER NOT NULL,PRIMARY KEY(lane,digest)); CREATE TABLE edges(lane TEXT NOT NULL,seq INTEGER NOT NULL,seconds INTEGER NOT NULL,nanos INTEGER NOT NULL,target_lane TEXT NOT NULL,target_digest TEXT NOT NULL)`); err != nil {
+	if _, err = graph.ExecContext(ctx, `CREATE TABLE nodes(lane TEXT NOT NULL,digest TEXT NOT NULL,seq INTEGER NOT NULL,seconds INTEGER NOT NULL,nanos INTEGER NOT NULL,closed INTEGER NOT NULL,PRIMARY KEY(lane,digest)); CREATE TABLE edges(lane TEXT NOT NULL,seq INTEGER NOT NULL,seconds INTEGER NOT NULL,nanos INTEGER NOT NULL,target_lane TEXT NOT NULL,target_digest TEXT NOT NULL,require_closed INTEGER NOT NULL)`); err != nil {
 		return ErrStore
 	}
 	tx, err := graph.BeginTx(ctx, nil)
@@ -64,28 +61,34 @@ func (s *GitStore) validateReferenceClosure(ctx context.Context, head string, sc
 			if rows.Scan(&seq, &digest, &seconds, &nanos, &path, &kind) != nil {
 				return ErrStore
 			}
-			if _, err := tx.ExecContext(ctx, `INSERT INTO nodes VALUES(?,?,?,?,?)`, key, digest, seq, seconds, nanos); err != nil {
+			var record Record
+			closed := 0
+			if kind == "closeout" || kind == "message" || kind == "learning" {
+				data, err := s.object(ctx, head, path)
+				if err != nil {
+					return err
+				}
+				record, err = ReadRecord(s.root, lane, path, data)
+				if err != nil {
+					return err
+				}
+				if closedLearningSource(record) {
+					closed = 1
+				}
+			}
+			if _, err := tx.ExecContext(ctx, `INSERT INTO nodes VALUES(?,?,?,?,?,?)`, key, digest, seq, seconds, nanos, closed); err != nil {
 				return ErrStore
 			}
-			if kind != "message" {
+			if kind != "message" && kind != "learning" {
 				continue
 			}
-			data, err := s.object(ctx, head, path)
+			refs, err := recordReferences(record)
 			if err != nil {
 				return err
 			}
-			fields, _, err := corpus.ParseFrontmatter(data)
-			if err != nil {
-				return ErrRecord
-			}
-			raw, err := json.Marshal(fields["message"])
-			var metadata MessageMetadata
-			if err != nil || authorityjson.Decode(raw, &metadata) != nil {
-				return ErrRecord
-			}
-			refs := append([]RecordReference(nil), metadata.Sources...)
-			if metadata.ReplyTo != nil {
-				refs = append(refs, *metadata.ReplyTo)
+			requireClosed := 0
+			if kind == "learning" {
+				requireClosed = 1
 			}
 			for _, ref := range refs {
 				if ref.Scope.Organization != s.organization || ref.Scope.RecordRepository != s.repository {
@@ -99,7 +102,7 @@ func (s *GitStore) validateReferenceClosure(ctx context.Context, head string, sc
 					seen[target] = true
 					queue = append(queue, ref.Scope)
 				}
-				if _, err := tx.ExecContext(ctx, `INSERT INTO edges VALUES(?,?,?,?,?,?)`, key, seq, seconds, nanos, target, ref.Digest); err != nil {
+				if _, err := tx.ExecContext(ctx, `INSERT INTO edges VALUES(?,?,?,?,?,?,?)`, key, seq, seconds, nanos, target, ref.Digest, requireClosed); err != nil {
 					return ErrStore
 				}
 			}
@@ -117,7 +120,7 @@ func (s *GitStore) validateReferenceClosure(ctx context.Context, head string, sc
 		}
 	}
 	var bad int
-	if err := tx.QueryRowContext(ctx, `SELECT count(*) FROM edges e LEFT JOIN nodes n ON n.lane=e.target_lane AND n.digest=e.target_digest WHERE n.digest IS NULL OR (e.lane=e.target_lane AND n.seq>=e.seq) OR n.seconds>e.seconds OR (n.seconds=e.seconds AND n.nanos>e.nanos)`).Scan(&bad); err != nil || bad != 0 {
+	if err := tx.QueryRowContext(ctx, `SELECT count(*) FROM edges e LEFT JOIN nodes n ON n.lane=e.target_lane AND n.digest=e.target_digest WHERE n.digest IS NULL OR (e.lane=e.target_lane AND n.seq>=e.seq) OR n.seconds>e.seconds OR (n.seconds=e.seconds AND n.nanos>e.nanos) OR (e.require_closed=1 AND n.closed!=1)`).Scan(&bad); err != nil || bad != 0 {
 		return ErrRecord
 	}
 	return nil

````

## Prior failed run: receipt-readback.json

````
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"7ba311123a1e956b61d5752b9da2c64097bc7be6097482b486524cd6785a336e","plan_id":"ci-review-e4d4f875-v1","plan_digest":"d0dad8eed18da55c6405e2f9933881e0551d4b6b00fa32b9200bad9c3d3a1e00","repository":"rodriveracom/zero-employee","head_sha":"e4d4f87595e944516ca32b8681c6c1b6ed7d387e","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"a1518e3b144e33cc18001952952123923a04aa5a8c805f7fdc34f9c1ebbfdb16","generation":"ledgerdistill1","created_at":"2026-09-22T09:38:20.861435Z"},"plan_digest":"d0dad8eed18da55c6405e2f9933881e0551d4b6b00fa32b9200bad9c3d3a1e00","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"FAILED","exit_code":1,"started_at":"2026-09-22T09:38:30.119655Z","completed_at":"2026-09-22T09:40:30.155287Z","log_digest":"1e5a6f3a5d3196b3173019821593fa89bb8f54b6d760569806a34e7343db52b5","log_bytes":5727,"signature":"Lp3tqbf5wOA/LxWL53vIqIu08EVfbl1CHWNeTTzI8Mk7JOT5K4JBDxC0lKVfGc9y3gSIDlmwfVn4mfb/eYs/CQ=="}

````

## Prior failed run: output.log

````
Note: switching to 'e4d4f87595e944516ca32b8681c6c1b6ed7d387e'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "e4d4f87595e944516ca32b8681c6c1b6ed7d387e"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger -run TestLearning -count=1; go test -race ./internal/service -run TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline -count=1; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run "TestEvidencePromptMeasurement|TestReviewGenerationRetains|TestReviewGenerationBindsExactPromptMeasurement|TestReviewUsage|TestReviewTokenSettlement" -count=1; go test -race ./internal/lifecycle -run "TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run "TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./cmd/zeo -run TestReviewSettlementConfiguration -count=1; go test -race ./internal/service -run "TestReviewSource|TestReviewSettlement" -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L10:3s] go: downloading modernc.org/sqlite v1.57.0
[verification:L11:4s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:6s] go: downloading github.com/google/uuid v1.6.0
[verification:L13:40s] go: downloading modernc.org/libc v1.74.4
[verification:L14:55s] go: downloading modernc.org/mathutil v1.7.1
[verification:L15:55s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L16:55s] go: downloading modernc.org/memory v1.11.0
[verification:L17:55s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L18:86s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	8.671s
[verification:L19:118s] --- FAIL: TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline (25.65s)
[verification:L20:118s]     work_ledger_socket_test.go:365: provider socket fixture did not finish
[verification:L21:118s] FAIL
[verification:L22:118s] FAIL	github.com/zeroemployeeorg/zero-employee/internal/service	25.677s
[verification:L23:118s] FAIL
uuid=01M347PB9QRZDCZN45JW5RQSR8: exit code 1

{"level":"fatal","error":"uuid=01M347PB9QRZDCZN45JW5RQSR8: exit code 1","time":"2026-09-22T10:40:30+01:00","message":"error running cli"}

````

## Prior failed run: archive.sha256

````
b91c0b72d5aabb770c3bf377c44580f16539011d93bcebbc48c7ca0c4aa8ad8b  /Volumes/AIPEMedia1/zeo-independent/overnight-717-719-20260921/retained-7ba31112/guest.tar.gz

````

## Prior failed run: post-clock.txt

````
Tue Sep 22 09:47:13 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17939212   1265652      94% /
/dev/vdb1         40971488 15177412  23680644      40% /var/lib/docker

````

## Prior failed run: retirement.json

````
{"request_id":"7ba311123a1e956b61d5752b9da2c64097bc7be6097482b486524cd6785a336e","receipt_digest":"3ce42bd37fd279d02c0214c6b23e254d70408b2a4092a938221d754edf49baff","retired_at":"2026-09-22T09:47:30.890988Z","retirement_helper":{"binary":"/home/rodbot.guest/.local/lib/zeo-ci-guest/7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455/zeo-ci-guest","sha256":"7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455"}}

````

