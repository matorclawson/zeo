
## qualification-summary.md

````
# #717/#719 exact attempt measurement binding

Head6bee84b2ffacd8338a46dd80ccbd8bd8762b6387, base9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b, PR https://github.com/rodriveracom/zero-employee/pull/138.

Full isolated zeoci PASSED 2026-09-22T07:09:58.574128Z–07:25:24.226353Z. Request786112517cddc94d546e27458310b105279a5cfad863787d8a04abef161deadd; plan ci-review-6bee84b2-v1 digestda13138febe2dba6c1126be4ea736d6e5332d938c81fb3632516eb16a33f8133. SourceSHA256a433eb220c37298a61cbe39fd064fc3952c276fe531a823a7b013eadbb960f1b; output27858bytes SHA256c6c47c2ede020af1424940a4cd93099380fa4b9a0083dd7316a80145de1fa974. Qualified CLI verified signed receipt; independent retained hashes and size matched.

New exact measurement/attempt binding and custody tests passed, along with budget/recovery/source/queue/ledger/provider/socket suites, five actual-socket automatic ruling completion repetitions, all13 race packages, six Darwin cross-compiles and full make verify GREEN. Candidate ran as nobody in the admitted pinned venue. Native macOS execution is not claimed.

Preflight07:09:29Z: host10607248KiB/root1315204/docker23680732 above admitted floors; NTP synchronized, lima-guestagent lacked CAP_SYS_TIME, idle venue and all binary/image pins matched. Terminal archive retained-78611251/guest.tar.gz SHAfc95669340307e1dc77ed874eb5843d73f1875dc264690fcf2bb94505d092445: archived source exact, outcome0, worker27278bytes exact signed-output suffix. Post07:26:38Z clock/capability/idle checks passed. Qualified retirement07:26:50.601368Z preserved host evidence.

Receipt-bound PUBLISHED sha256:0dd98ce2b11eaf04fc584778d53864a94123109ebf308247cb9e7ddcc4ea98d2. Independent GitHub remote ref matched exact head. Woodpecker85 is RUNNING on exact6bee (pipeline998/workflow204/agent4; clone995SUCCESS/fullgate996RUNNING), authenticated HTTP200. GitHub independently pending, no current-head App check. https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/85/1. This is not terminal provider success.

First qualification9d689a49/request04c88c9e FAILED the positive test fixture at private-directory custody. Production creates0700; the fixture did not. Corrected fixture explicitlychmods0700 and adds public-directory refusal; production checks unchanged. Failed signed receipt/log/source/archive verified, archivedworker4816bytes at signed-output offset580, outcome1. FailedarchiveSHA5ddb073a0d581774f4205d8f5a0cf9b945b7270d811aff93cf92dcdde70fda29. Qualified retired07:09:09.203406Z; never published failedhead. Full corrected gate above is independent.

User delegation covers existing-zeoci qualification and receipt-bound publication including fixes. Both issues remain incomplete. This change binds generation evidence to one measurement/attempt; it does not authorize settlement or refund held usage. Production observer/queue/retry/worker integration, panels/cost/author-fix, ledger/mirror/distillation/retention and native/recovery/operator gates remain. No merge, activation, controller retry, credential/ruleset, owner, act9, DuckTyper or new-venue act occurred. Original operator checkout untouched.

````

## implementation-notes.md

````
# Exact attempt binding for review usage evidence

Candidate 6bee84b2ffacd8338a46dd80ccbd8bd8762b6387 adds production measurement binding (9d689a49) and corrects fixture directory custody (6bee84b2). Full isolated qualification PASSED 2026-09-22T07:09:58.574128Z–07:25:24.226353Z. Signed receipt and terminal evidence verified; guest job retired preserving evidence.

Problem: identical wire requests and profiles can occur in distinct attempts. Request/profile hashes alone are insufficient to connect retained generation usage to one job/attempt. The production review path now reads the exact prompt measurement and includes its SHA256 in both generation intent and result. That measurement contains the job, grant, attempt, canonical input, wire request, profile and registered engine identity.

Source:
- internal/lifecycle/evidence_usage.go:38 opens only prompt-budget.json via private directory handle and openat; no backend credential is read. Requires directory0700, file0600/regular/currentuid/single-link/size1..8192, no symlink, canonical compact JSON and exact binding/time/count/policy fields.
- internal/lifecycle/evidence_request.go:52 requires this measurement before production review admission/backend dispatch.
- internal/lifecycle/evidence_worker.go:393 reloads the registered job after measurement so validation sees the engine rather than the pre-launch snapshot. Existing current-authority admission callback remains.
- internal/lifecycle/evidence_generation.go:80,132,151 retains MeasurementSHA256 in both durable generation records; malformed supplied digest refuses.
- internal/lifecycle/review_generation.go:31 carries the digest through review validation.
- internal/lifecycle/evidence_usage_test.go:61 proves exact digest retention, distinct same-request attempts, foreign-attempt refusal, and pre-admission refusal for missing/symlink/hardlink/public-file/public-directory/duplicate-JSON/changed-engine/expired-window/changed-wire/directory-symlink records. Nil backend in refusal tests ensures no backend call occurs.

The first qualification failed the positive fixture because t.TempDir child permissions did not match production's explicit0700 execution directory. The correction makes fixture custody explicit and adds a public-directory rejection; production privacy checks were not relaxed. Failed signed receipt/output/archive and qualified retirement are retained in qualification-9d689a49/retained-04c88c9e. Only the corrected head is eligible for a new complete gate.

Current qualification evidence: focused new binding/usage tests PASS1.062s, budget/launch/recovery1.881s, five automatic ruling completion repetitions63.912s, ledger/contracts/provider/socket passed. All13 race packages passed, including lifecycle71.995s and service93.932s; six Darwin cross-compiles and full make verify GREEN passed. Cross-compilation is not native execution.

This is attribution evidence, not settlement authority. No usage-only accounting commit, refund, whole-job elapsed proof or pricing inference is added. Legacy/internal unmeasured helpers can retain absent digest; future settlement must treat those records as unbound/unknown. Authenticated settlement remains next implementation work, with design constraints in settlement-design-notes.md. Production observer/queue/retry/worker integration, panels/cost/author-fix, ledger/mirror/distillation/retention and native/recovery/operator acceptance remain. Both #717/#719 are incomplete. No reserved operator act, merge, activation or controller retry occurred.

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
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run \"TestEvidencePromptMeasurement|TestReviewGenerationRetains|TestReviewGenerationBindsExactPromptMeasurement\" -count=1; go test -race ./internal/lifecycle -run \"TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure\" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run \"TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission\" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./internal/service -run TestReviewSource -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run \"TestPreparedTransaction|TestRuling|TestTransactionIdentity\" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run \"TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket\" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-6bee84b2-v1",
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
{"schema":"zeo.ci-request/v1","id":"786112517cddc94d546e27458310b105279a5cfad863787d8a04abef161deadd","plan_id":"ci-review-6bee84b2-v1","plan_digest":"da13138febe2dba6c1126be4ea736d6e5332d938c81fb3632516eb16a33f8133","repository":"rodriveracom/zero-employee","head_sha":"6bee84b2ffacd8338a46dd80ccbd8bd8762b6387","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"a433eb220c37298a61cbe39fd064fc3952c276fe531a823a7b013eadbb960f1b","generation":"reviewmeasurementbinding2","created_at":"2026-09-22T07:09:47.303467Z"}

````

## preflight.txt

````
Tue Sep 22 07:09:29 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1K-blocks     Used Available Use% Mounted on
/dev/root       19221248 17889660   1315204  94% /
/dev/vdb1       40971488 15177324  23680732  40% /var/lib/docker
576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6  /home/rodbot.guest/.local/bin/woodpecker-cli
sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a

````

## host-capacity.txt

````
Filesystem   1024-blocks      Used Available Capacity iused     ifree %iused  Mounted on
/dev/disk3s5   482797652 448570992  10607248    98% 4001085 106072480    4%   /System/Volumes/Data

````

## receipt.json

````
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"786112517cddc94d546e27458310b105279a5cfad863787d8a04abef161deadd","plan_id":"ci-review-6bee84b2-v1","plan_digest":"da13138febe2dba6c1126be4ea736d6e5332d938c81fb3632516eb16a33f8133","repository":"rodriveracom/zero-employee","head_sha":"6bee84b2ffacd8338a46dd80ccbd8bd8762b6387","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"a433eb220c37298a61cbe39fd064fc3952c276fe531a823a7b013eadbb960f1b","generation":"reviewmeasurementbinding2","created_at":"2026-09-22T07:09:47.303467Z"},"plan_digest":"da13138febe2dba6c1126be4ea736d6e5332d938c81fb3632516eb16a33f8133","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-22T07:09:58.574128Z","completed_at":"2026-09-22T07:25:24.226353Z","log_digest":"c6c47c2ede020af1424940a4cd93099380fa4b9a0083dd7316a80145de1fa974","log_bytes":27858,"signature":"iN6HA8ArCV1Lex8LqcsN0aY8AS0fJqYlwfV8CWMOSHc+zV4TjrS5J9R7XIfWFXf5zn2pLIvAgofDUvXpjhBgDQ=="}

````

## output.log

````
Note: switching to '6bee84b2ffacd8338a46dd80ccbd8bd8762b6387'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "6bee84b2ffacd8338a46dd80ccbd8bd8762b6387"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run "TestEvidencePromptMeasurement|TestReviewGenerationRetains|TestReviewGenerationBindsExactPromptMeasurement" -count=1; go test -race ./internal/lifecycle -run "TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run "TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./internal/service -run TestReviewSource -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:13s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.046s
[verification:L10:13s] go: downloading modernc.org/sqlite v1.57.0
[verification:L11:13s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L12:14s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L13:15s] go: downloading github.com/google/uuid v1.6.0
[verification:L14:26s] go: downloading modernc.org/libc v1.74.4
[verification:L15:33s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L16:33s] go: downloading modernc.org/mathutil v1.7.1
[verification:L17:33s] go: downloading modernc.org/memory v1.11.0
[verification:L18:33s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L19:49s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.062s
[verification:L20:51s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.881s
[verification:L21:52s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.013s
[verification:L22:62s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	8.218s
[verification:L23:67s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	4.585s
[verification:L24:68s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	1.175s
[verification:L25:70s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.283s
[verification:L26:77s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	1.407s
[verification:L27:142s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	63.912s
[verification:L28:186s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	43.832s
[verification:L29:186s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L30:187s] go: downloading golang.org/x/text v0.14.0
[verification:L31:192s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.319s
[verification:L32:212s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	18.798s
[verification:L33:255s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	43.046s
[verification:L34:256s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.250s
[verification:L35:258s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.361s
[verification:L36:308s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	50.031s
[verification:L37:311s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.021s
[verification:L38:311s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.336s
[verification:L39:388s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	76.971s
[verification:L40:388s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.122s
[verification:L41:388s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.364s
[verification:L42:388s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.026s
[verification:L43:388s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.200s
[verification:L44:388s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.656s
[verification:L45:388s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.036s
[verification:L46:389s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	49.869s
[verification:L47:460s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	71.995s
[verification:L48:460s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.097s
[verification:L49:485s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	93.932s
[verification:L50:495s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L51:510s] project registry valid
[verification:L52:510s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L53:510s]   zeo-app: PLANNED (verify-app)
[verification:L54:510s] [34mRunning Go Unit 1 gate...(B[m
[verification:L55:556s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.152s
[verification:L56:556s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.019s
[verification:L57:556s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.020s
[verification:L58:556s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.008s
[verification:L59:556s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L60:556s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L61:556s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L62:556s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.051s
[verification:L63:556s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L64:556s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.020s
[verification:L65:556s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L66:556s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.016s
[verification:L67:556s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L68:556s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.334s
[verification:L69:556s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.324s
[verification:L70:556s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.115s
[verification:L71:556s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.551s
[verification:L72:556s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.028s
[verification:L73:556s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.122s
[verification:L74:556s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.033s
[verification:L75:557s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.346s
[verification:L76:562s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.825s
[verification:L77:562s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.007s
[verification:L78:562s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.011s
[verification:L79:562s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.626s
[verification:L80:562s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L81:601s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	38.625s
[verification:L82:601s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	2.990s
[verification:L83:601s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.036s
[verification:L84:601s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.015s
[verification:L85:601s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.029s
[verification:L86:601s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.121s
[verification:L87:601s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.613s
[verification:L88:601s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.327s
[verification:L89:601s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	10.977s
[verification:L90:601s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.275s
[verification:L91:602s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.043s
[verification:L92:602s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.013s
[verification:L93:603s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.014s
[verification:L94:605s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.851s
[verification:L95:605s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.030s
[verification:L96:606s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.097s
[verification:L97:606s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.015s
[verification:L98:667s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	61.374s
[verification:L99:667s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.548s
[verification:L100:667s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.032s
[verification:L101:667s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.290s
[verification:L102:667s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.007s
[verification:L103:667s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	46.005s
[verification:L104:792s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	123.768s
[verification:L105:792s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.938s
[verification:L106:792s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.647s
[verification:L107:792s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.227s
[verification:L108:792s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.940s
[verification:L109:792s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.103s
[verification:L110:792s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	48.757s
[verification:L111:792s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.014s
[verification:L112:792s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.406s
[verification:L113:792s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.021s
[verification:L114:792s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.032s
[verification:L115:792s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.097s
[verification:L116:792s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.062s
[verification:L117:792s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.005s
[verification:L118:792s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.012s
[verification:L119:792s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L120:792s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.006s
[verification:L121:792s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.468s
[verification:L122:792s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.007s
[verification:L123:792s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.711s
[verification:L124:792s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.078s
[verification:L125:792s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.200s
[verification:L126:792s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.039s
[verification:L127:792s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.344s
[verification:L128:792s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.358s
[verification:L129:792s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.282s
[verification:L130:850s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	71.124s
[verification:L131:850s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.117s
[verification:L132:851s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.771s
[verification:L133:851s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.023s
[verification:L134:851s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.846s
[verification:L135:851s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.066s
[verification:L136:851s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.084s
[verification:L137:851s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	18.287s
[verification:L138:851s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.460s
[verification:L139:852s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.233s
[verification:L140:923s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	72.349s
[verification:L141:923s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.197s
[verification:L142:923s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.893s
[verification:L143:923s] [32m=== make verify-go GREEN ===(B[m
[verification:L144:923s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L145:923s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L146:923s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L147:923s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L148:923s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L149:923s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L150:923s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L151:923s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L152:923s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L153:923s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L154:923s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L155:923s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L156:923s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L157:923s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L158:923s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L159:923s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L160:923s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L161:923s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L162:923s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L163:923s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L164:923s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L165:923s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:371: process-handle signal; verify test owns the child
[verification:L166:923s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:377: process-handle signal; verify test owns the child
[verification:L167:923s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_usage_test.go:52: process-handle signal; verify test owns the child
[verification:L168:923s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L169:923s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L170:923s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L171:923s] ADVISORY /woodpecker/src/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
[verification:L172:923s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L173:923s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L174:923s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L175:923s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L176:923s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L177:923s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L178:923s] ADVISORY /woodpecker/src/internal/organization/ruling_finalization_process_test.go:132: self-scoped signal; verify child-test guard
[verification:L179:923s] ADVISORY /woodpecker/src/internal/organization/ruling_observation_process_test.go:185: self-scoped signal; verify child-test guard
[verification:L180:923s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L181:923s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L182:923s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L183:923s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
[verification:L184:923s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L185:923s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L186:923s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L187:923s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L188:923s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L189:923s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L190:923s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L191:923s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L192:923s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L193:923s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L194:923s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L195:923s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L196:923s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L197:923s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L198:923s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L199:923s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L200:923s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L201:923s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L202:923s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L203:923s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L204:923s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L205:923s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L206:923s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L207:923s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L208:923s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L209:923s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L210:923s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L211:923s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L212:923s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L213:923s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L214:923s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L215:923s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L216:924s] 
[verification:L217:924s] [32m=== make verify GREEN (registry + active projects) ===(B[m


````

## archive.sha256

````
fc95669340307e1dc77ed874eb5843d73f1875dc264690fcf2bb94505d092445  /Volumes/AIPEMedia1/zeo-independent/overnight-717-719-20260921/retained-78611251/guest.tar.gz

````

## post-clock.txt

````
Tue Sep 22 07:26:38 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1K-blocks     Used Available Use% Mounted on
/dev/root       19221248 17971840   1233024  94% /
/dev/vdb1       40971488 15177336  23680720  40% /var/lib/docker

````

## retirement.json

````
{"request_id":"786112517cddc94d546e27458310b105279a5cfad863787d8a04abef161deadd","receipt_digest":"0dd98ce2b11eaf04fc584778d53864a94123109ebf308247cb9e7ddcc4ea98d2","retired_at":"2026-09-22T07:26:50.601368Z","retirement_helper":{"binary":"/home/rodbot.guest/.local/lib/zeo-ci-guest/7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455/zeo-ci-guest","sha256":"7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455"}}

````

## publication.json

````
{"receipt_digest":"sha256:0dd98ce2b11eaf04fc584778d53864a94123109ebf308247cb9e7ddcc4ea98d2","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"786112517cddc94d546e27458310b105279a5cfad863787d8a04abef161deadd","sha":"6bee84b2ffacd8338a46dd80ccbd8bd8762b6387","state":"PUBLISHED"}

````

## remote-ref.json

````
{"ref":"refs/heads/principal/ci-review-reliability-20260921","node_id":"REF_kwDOTyiKvdoAM3JlZnMvaGVhZHMvcHJpbmNpcGFsL2NpLXJldmlldy1yZWxpYWJpbGl0eS0yMDI2MDkyMQ","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/ci-review-reliability-20260921","object":{"sha":"6bee84b2ffacd8338a46dd80ccbd8bd8762b6387","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/6bee84b2ffacd8338a46dd80ccbd8bd8762b6387"}}
````

## github-status.json

````
{"state":"pending","statuses":[{"url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/6bee84b2ffacd8338a46dd80ccbd8bd8762b6387","avatar_url":"https://avatars.githubusercontent.com/oa/3856991?v=4","id":54645298915,"node_id":"SC_kwDOTyiKvc8AAAAMuR0W4w","state":"pending","description":"Pipeline is running","target_url":"https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/85/1","context":"ci/woodpecker/pr/runtime-go-v1","created_at":"2026-09-22T07:27:30Z","updated_at":"2026-09-22T07:27:30Z"}],"sha":"6bee84b2ffacd8338a46dd80ccbd8bd8762b6387","total_count":1,"repository":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments"},"commit_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/6bee84b2ffacd8338a46dd80ccbd8bd8762b6387","url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/6bee84b2ffacd8338a46dd80ccbd8bd8762b6387/status"}
````

## github-check-runs.json

````
{"total_count":0,"check_runs":[]}
````

## woodpecker-85-latest.json

````
{"id":998,"number":85,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"running","errors":null,"created":1790062046,"updated":1790062049,"started":1790062049,"finished":0,"deploy_to":"","deploy_task":"","commit":"6bee84b2ffacd8338a46dd80ccbd8bd8762b6387","branch":"main","rerun_count":0,"ref":"refs/pull/138/merge","refspec":"principal/ci-review-reliability-20260921:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/138","reviewed_by":"","reviewed":0,"workflows":[{"id":204,"pipeline_id":998,"pid":1,"name":"runtime-go-v1","state":"running","started":1790062049,"agent_id":4,"children":[{"id":995,"uuid":"01M3406CBS02V7ARNBWM9CFWH3","pipeline_id":998,"pid":2,"ppid":1,"name":"git","state":"success","exit_code":0,"started":1790062050,"finished":1790062058,"type":"clone"},{"id":996,"uuid":"01M3406CBTH8WF48ZNG995YKT7","pipeline_id":998,"pid":3,"ppid":1,"name":"runtime-full-go-gate","state":"running","exit_code":0,"started":1790062058,"type":"commands"}]}],"changed_files":[".release/ci-review-reliability-717-719.md","Makefile","app/Operator/OperatorRuntimeObservation.swift","app/Operator/OperatorRuntimeStatusView.swift","app/Operator/OperatorWorkspaceViews.swift","app/OperatorTests/OperatorClientTests.swift","cmd/zeo/ci_local.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","cmd/zeo/delivery_policy.go","cmd/zeo/main.go","cmd/zeo/work_ledger_flags_test.go","contracts/organization_attempt.schema.json","contracts/organization_review_test.go","contracts/organization_work_packet.schema.json","contracts/ruling_admission_test.go","contracts/work_ledger_test.go","docs/ci-review-reliability-20260921.md","docs/operator-review-reconciliation-719.md","docs/work-ledger-runtime.md","docs/worker-custody-recovery-717.md","internal/authorityjson/decode.go","internal/authorityjson/decode_test.go","internal/contextledger/integrity_test.go","internal/contextledger/ledger.go","internal/contextledger/storage.go","internal/corpus/lint.go","internal/corpus/relations.go","internal/corpus/relations_revision_test.go","internal/delivery/authority_store.go","internal/delivery/authority_store_test.go","internal/delivery/github_client.go","internal/delivery/lifecycle_diagnostic.go","internal/delivery/local_ci.go","internal/delivery/local_ci_test.go","internal/delivery/provider_diagnostic_test.go","internal/delivery/review_budget_directory_test.go","internal/delivery/review_github.go","internal/delivery/review_github_comment.go","internal/delivery/review_github_comment_test.go","internal/delivery/review_github_credentials.go","internal/delivery/review_github_credentials_test.go","internal/delivery/review_github_lazy_test.go","internal/delivery/review_github_pagination.go","internal/delivery/review_github_pagination_test.go","internal/delivery/review_github_source.go","internal/delivery/review_github_source_test.go","internal/delivery/review_github_test.go","internal/delivery/review_github_transport.go","internal/delivery/review_github_transport_test.go","internal/delivery/review_publication.go","internal/delivery/review_publication_adapter_integration_test.go","internal/delivery/review_publication_budget.go","internal/delivery/review_publication_budget_inspect.go","internal/delivery/review_publication_budget_test.go","internal/delivery/review_publication_execution.go","internal/delivery/review_publication_execution_test.go","internal/delivery/review_publication_inspect.go","internal/delivery/review_publication_inspect_test.go","internal/delivery/review_publication_policy.go","internal/delivery/review_publication_policy_test.go","internal/delivery/review_publication_reconcile_test.go","internal/delivery/review_publication_render.go","internal/delivery/review_publication_render_test.go","internal/delivery/review_publication_test.go","internal/delivery/review_publisher_selection_test.go","internal/delivery/server_discovery_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_projection.go","internal/delivery/server_projection_pinned.go","internal/delivery/server_projection_test.go","internal/delivery/server_source.go","internal/delivery/server_source_report_test.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/inferenceadapter/adapter.go","internal/inferenceadapter/response.go","internal/inferenceadapter/response_test.go","internal/inferenceadapter/review.go","internal/inferenceadapter/review_test.go","internal/lifecycle/claude.go","internal/lifecycle/claude_test.go","internal/lifecycle/codex.go","internal/lifecycle/codex_test.go","internal/lifecycle/controller.go","internal/lifecycle/endpoint_state_fence_test.go","internal/lifecycle/evidence_assignment.go","internal/lifecycle/evidence_assignment_test.go","internal/lifecycle/evidence_capability_test.go","internal/lifecycle/evidence_delivery.go","internal/lifecycle/evidence_generation.go","internal/lifecycle/evidence_generation_admission_test.go","internal/lifecycle/evidence_map.go","internal/lifecycle/evidence_outcome.go","internal/lifecycle/evidence_outcome_test.go","internal/lifecycle/evidence_ownership.go","internal/lifecycle/evidence_request.go","internal/lifecycle/evidence_request_test.go","internal/lifecycle/evidence_resources.go","internal/lifecycle/evidence_schedule.go","internal/lifecycle/evidence_transaction.go","internal/lifecycle/evidence_transaction_test.go","internal/lifecycle/evidence_usage.go","internal/lifecycle/evidence_usage_test.go","internal/lifecycle/evidence_work.go","internal/lifecycle/evidence_worker.go","internal/lifecycle/exceptional_recovery.go","internal/lifecycle/exceptional_recovery_test.go","internal/lifecycle/peer_admission.go","internal/lifecycle/peer_admission_test.go","internal/lifecycle/provider_operations.go","internal/lifecycle/provider_operations_test.go","internal/lifecycle/provider_peer.go","internal/lifecycle/provider_peer_test.go","internal/lifecycle/provider_transition.go","internal/lifecycle/provider_transition_poll_test.go","internal/lifecycle/review_admission.go","internal/lifecycle/review_admission_test.go","internal/lifecycle/review_assignment.go","internal/lifecycle/review_assignment_test.go","internal/lifecycle/review_budget.go","internal/lifecycle/review_budget_test.go","internal/lifecycle/review_delivery.go","internal/lifecycle/review_delivery_test.go","internal/lifecycle/review_execution_binding.go","internal/lifecycle/review_execution_binding_test.go","internal/lifecycle/review_generation.go","internal/lifecycle/review_generation_admission.go","internal/lifecycle/review_generation_admission_test.go","internal/lifecycle/review_generation_test.go","internal/lifecycle/review_input.go","internal/lifecycle/review_input_test.go","internal/lifecycle/review_launch_test.go","internal/lifecycle/review_profile.go","internal/lifecycle/review_profile_test.go","internal/lifecycle/review_publication_material.go","internal/lifecycle/review_publication_source.go","internal/lifecycle/review_recovery_test.go","internal/lifecycle/review_result.go","internal/lifecycle/review_result_test.go","internal/lifecycle/review_selection.go","internal/lifecycle/review_selection_integration_test.go","internal/lifecycle/review_selection_test.go","internal/lifecycle/review_source_admission.go","internal/lifecycle/review_transaction_fence.go","internal/lifecycle/review_transaction_fence_test.go","internal/lifecycle/ruling_completion.go","internal/lifecycle/ruling_completion_test.go","internal/lifecycle/ruling_delivery.go","internal/lifecycle/ruling_delivery_test.go","internal/lifecycle/store.go","internal/localci/authority_decode_test.go","internal/localci/external_storage.go","internal/localci/model.go","internal/localci/runner.go","internal/localci/server_policy.go","internal/localci/server_range_test.go","internal/localci/storage_observation.go","internal/localci/storage_observation_test.go","internal/localci/store.go","internal/localci/worker_admission.go","internal/localci/worker_admission_custody.go","internal/localci/worker_admission_custody_test.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_control_root_test.go","internal/localci/worker_custodian.go","internal/localci/worker_custodian_test.go","internal/localci/worker_custody_identity.go","internal/localci/worker_custody_identity_test.go","internal/localci/worker_custody_lifetime_test.go","internal/localci/worker_custody_observation.go","internal/localci/worker_custody_observation_test.go","internal/localci/worker_custody_reservation_test.go","internal/localci/worker_drain_active.go","internal/localci/worker_drain_active_test.go","internal/localci/worker_drain_episode.go","internal/localci/worker_drain_episode_test.go","internal/localci/worker_drain_observation.go","internal/localci/worker_drain_observation_test.go","internal/localci/worker_hold_connections_test.go","internal/localci/worker_install_test.go","internal/localci/worker_inventory.go","internal/localci/worker_inventory_test.go","internal/localci/worker_launchd.go","internal/localci/worker_launchd_test.go","internal/localci/worker_live_preconditions_test.go","internal/localci/worker_migration_host_test.go","internal/localci/worker_owner_ambiguity_test.go","internal/localci/worker_owner_release.go","internal/localci/worker_owner_release_inspect.go","internal/localci/worker_owner_release_inspect_test.go","internal/localci/worker_owner_release_test.go","internal/localci/worker_owner_rename_darwin.go","internal/localci/worker_owner_rename_linux.go","internal/localci/worker_owner_rename_other.go","internal/localci/worker_owner_retirement_test.go","internal/localci/worker_park_drained.go","internal/localci/worker_park_drained_test.go","internal/localci/worker_reconcile_next.go","internal/localci/worker_reconcile_next_host_test.go","internal/localci/worker_reconcile_next_test.go","internal/localci/worker_reconciliation_completion.go","internal/localci/worker_reconciliation_completion_test.go","internal/localci/worker_scheduling_hold.go","internal/localci/worker_scheduling_hold_test.go","internal/localci/worker_ssh_diagnostic.go","internal/localci/worker_ssh_diagnostic_test.go","internal/localci/worker_supervisor_client.go","internal/localci/worker_supervisor_client_test.go","internal/localci/worker_supervisor_control.go","internal/localci/worker_supervisor_control_test.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_host_test.go","internal/localci/worker_transport_child.go","internal/localci/worker_transport_child_test.go","internal/localci/worker_transport_gate.go","internal/localci/worker_transport_gate_integration_test.go","internal/localci/worker_transport_gate_test.go","internal/localci/worker_transport_recovery.go","internal/localci/worker_transport_recovery_test.go","internal/localci/worker_transport_session.go","internal/localci/worker_transport_session_test.go","internal/operator/review_reconcile_test.go","internal/operator/store.go","internal/organization/analysis_work.go","internal/organization/inspect_review.go","internal/organization/inspect_review_test.go","internal/organization/occupancy_fence_test.go","internal/organization/ownership.go","internal/organization/review_attempt.go","internal/organization/review_attempt_test.go","internal/organization/review_call_intent.go","internal/organization/review_call_intent_test.go","internal/organization/review_disposition.go","internal/organization/review_disposition_test.go","internal/organization/review_execution.go","internal/organization/review_execution_test.go","internal/organization/review_findings.go","internal/organization/review_findings_test.go","internal/organization/review_observation.go","internal/organization/review_observation_result.go","internal/organization/review_observation_result_test.go","internal/organization/review_observation_test.go","internal/organization/review_observed_call.go","internal/organization/review_observed_call_test.go","internal/organization/review_occupancy.go","internal/organization/review_occupancy_test.go","internal/organization/review_queue.go","internal/organization/review_queue_claim.go","internal/organization/review_queue_claim_test.go","internal/organization/review_queue_supersession.go","internal/organization/review_queue_supersession_test.go","internal/organization/review_queue_test.go","internal/organization/review_request.go","internal/organization/review_request_test.go","internal/organization/review_runtime_admission_test.go","internal/organization/review_writer_custody_test.go","internal/organization/ruling_delivery.go","internal/organization/ruling_delivery_inventory.go","internal/organization/ruling_delivery_inventory_test.go","internal/organization/ruling_delivery_test.go","internal/organization/ruling_finalization.go","internal/organization/ruling_finalization_process_test.go","internal/organization/ruling_finalization_test.go","internal/organization/ruling_inventory.go","internal/organization/ruling_inventory_test.go","internal/organization/ruling_observation.go","internal/organization/ruling_observation_process_test.go","internal/organization/ruling_observation_test.go","internal/organization/ruling_request_authorization.go","internal/organization/ruling_request_authorization_test.go","internal/organization/work.go","internal/organization/work_ledger.go","internal/organization/work_ledger_git_test.go","internal/organization/work_ledger_read.go","internal/organization/work_ledger_read_test.go","internal/organization/work_ledger_ruling.go","internal/organization/work_ledger_ruling_test.go","internal/organization/work_ledger_test.go","internal/processidentity/identity_test.go","internal/processidentity/tree.go","internal/processidentity/tree_test.go","internal/reviewartifact/admission.go","internal/reviewartifact/findings.go","internal/reviewartifact/findings_test.go","internal/reviewartifact/git_source.go","internal/reviewartifact/git_source_test.go","internal/reviewartifact/request.go","internal/reviewartifact/request_test.go","internal/reviewartifact/scheduling.go","internal/reviewartifact/scheduling_test.go","internal/reviewartifact/source.go","internal/reviewartifact/source_test.go","internal/reviewartifact/synthesis.go","internal/reviewartifact/synthesis_test.go","internal/service/api.go","internal/service/architect_test.go","internal/service/architect_visibility.go","internal/service/ci_observation.go","internal/service/ci_observation_test.go","internal/service/coordinator.go","internal/service/operator.go","internal/service/operator_review_reconcile.go","internal/service/operator_review_reconcile_test.go","internal/service/operator_review_socket_test.go","internal/service/operator_runtime_observation.go","internal/service/operator_runtime_observation_test.go","internal/service/review_disposition_visibility_test.go","internal/service/review_publication.go","internal/service/review_publication_integration_test.go","internal/service/review_publication_sweep.go","internal/service/review_publication_sweep_test.go","internal/service/review_publication_test.go","internal/service/review_publication_visibility.go","internal/service/review_source.go","internal/service/review_source_test.go","internal/service/ruling_completion.go","internal/service/ruling_delivery.go","internal/service/ruling_delivery_test.go","internal/service/ruling_observation.go","internal/service/ruling_sources.go","internal/service/ruling_sources_test.go","internal/service/standing_recovery.go","internal/service/supervisor_isolation.go","internal/service/work_ledger.go","internal/service/work_ledger_config.go","internal/service/work_ledger_config_test.go","internal/service/work_ledger_read.go","internal/service/work_ledger_rule.go","internal/service/work_ledger_socket_test.go","internal/workledger/admission.go","internal/workledger/admission_test.go","internal/workledger/command.go","internal/workledger/command_guard_test.go","internal/workledger/command_test.go","internal/workledger/git_store.go","internal/workledger/git_store_files.go","internal/workledger/git_store_files_other.go","internal/workledger/git_store_test.go","internal/workledger/git_transaction_test.go","internal/workledger/message_process_test.go","internal/workledger/message_record.go","internal/workledger/message_record_test.go","internal/workledger/message_replay_test.go","internal/workledger/mixed_append.go","internal/workledger/mixed_append_test.go","internal/workledger/mixed_history_test.go","internal/workledger/query.go","internal/workledger/query_test.go","internal/workledger/read_audit.go","internal/workledger/read_audit_test.go","internal/workledger/record.go","internal/workledger/record_reader.go","internal/workledger/record_reader_test.go","internal/workledger/record_test.go","internal/workledger/reference_closure.go","internal/workledger/reference_closure_test.go","internal/workledger/ruling_admission.go","internal/workledger/ruling_answer_origin.go","internal/workledger/ruling_answer_origin_test.go","internal/workledger/ruling_append.go","internal/workledger/ruling_append_test.go","internal/workledger/ruling_closure.go","internal/workledger/ruling_closure_test.go","internal/workledger/ruling_history.go","internal/workledger/ruling_history_test.go","internal/workledger/ruling_intent.go","internal/workledger/ruling_intent_test.go","internal/workledger/ruling_number.go","internal/workledger/ruling_number_test.go","internal/workledger/ruling_origin.go","internal/workledger/ruling_origin_test.go","internal/workledger/ruling_pending.go","internal/workledger/ruling_pending_test.go","internal/workledger/ruling_process_test.go","internal/workledger/ruling_record.go","internal/workledger/ruling_record_test.go","internal/workledger/ruling_request.go","internal/workledger/ruling_request_identity.go","internal/workledger/ruling_request_test.go","internal/workledger/say_command.go","internal/workledger/say_command_test.go","internal/workledger/transaction_identity.go","internal/workledger/transaction_identity_test.go","internal/workledger/wire_query.go","internal/workledger/wire_query_test.go"],"pr_draft":true,"version":"3.18.1","title":"Prepare durable worker custody, reviews, and work history (#717/#719)","message":"Prepare durable worker custody, reviews, and work history (#717/#719)","timestamp":0,"sender":"matorclawson","author_email":""}
````

## failed-fixture-receipt.json

````
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"04c88c9eecc70bab77dfd9479ae74bf441b2f0f4a4f730effdb0139308a2c1f6","plan_id":"ci-review-9d689a49-v1","plan_digest":"babd2ca4b41fc3e48d2612c3570a8b7ddf535c7a7458797c50234bae47e180f7","repository":"rodriveracom/zero-employee","head_sha":"9d689a49af2d77d01ad707a45b23e86d2330c69d","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"b4dae26f84ffc6adff7ac4327bc0ea1fc8b4b25b383537448f26f1e3c099243e","generation":"reviewmeasurementbinding1","created_at":"2026-09-22T07:06:00.406177Z"},"plan_digest":"babd2ca4b41fc3e48d2612c3570a8b7ddf535c7a7458797c50234bae47e180f7","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"FAILED","exit_code":1,"started_at":"2026-09-22T07:06:10.835918Z","completed_at":"2026-09-22T07:07:01.220288Z","log_digest":"2789717873386b2b8870e746d573a06e7e19016a00683486187b9eaaff204298","log_bytes":5396,"signature":"Yda6mt4XvhFO6GAhZxmJmqZZ0L9IHea6RCalcIMS6emn29n/gtnX38XegZ/7AFVO2ywVQBUd2x2mX/0e/l02DA=="}

````

## failed-fixture-output.log

````
Note: switching to '9d689a49af2d77d01ad707a45b23e86d2330c69d'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "9d689a49af2d77d01ad707a45b23e86d2330c69d"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run "TestEvidencePromptMeasurement|TestReviewGenerationRetains|TestReviewGenerationBindsExactPromptMeasurement" -count=1; go test -race ./internal/lifecycle -run "TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run "TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./internal/service -run TestReviewSource -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:13s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.052s
[verification:L10:13s] go: downloading modernc.org/sqlite v1.57.0
[verification:L11:13s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L12:13s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L13:14s] go: downloading github.com/google/uuid v1.6.0
[verification:L14:28s] go: downloading modernc.org/libc v1.74.4
[verification:L15:34s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L16:34s] go: downloading modernc.org/mathutil v1.7.1
[verification:L17:34s] go: downloading modernc.org/memory v1.11.0
[verification:L18:34s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L19:49s] --- FAIL: TestReviewGenerationBindsExactPromptMeasurement (0.00s)
[verification:L20:49s]     evidence_usage_test.go:85: lifecycle.evidence_authority_required
[verification:L21:49s] FAIL
[verification:L22:49s] FAIL	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	0.042s
[verification:L23:49s] FAIL
uuid=01M33YZE3D3A0MD59ETKRBAJ4S: exit code 1

{"level":"fatal","error":"uuid=01M33YZE3D3A0MD59ETKRBAJ4S: exit code 1","time":"2026-09-22T08:07:01+01:00","message":"error running cli"}

````

## source-delta.patch

````
diff --git a/internal/lifecycle/evidence_generation.go b/internal/lifecycle/evidence_generation.go
index b7a67a38..6ac0f1bd 100644
--- a/internal/lifecycle/evidence_generation.go
+++ b/internal/lifecycle/evidence_generation.go
@@ -77,6 +77,7 @@ func (w *EvidenceWorker) authorizeGeneration(j EvidenceJob) error {
 }
 
 type evidenceGenerationRecord struct {
+	MeasurementSHA256  string                   `json:"measurement_sha256,omitempty"`
 	SchemaVersion      int                      `json:"schema_version,omitempty"`
 	RequestSHA256      string                   `json:"request_sha256,omitempty"`
 	ProfileSHA256      string                   `json:"profile_sha256,omitempty"`
@@ -125,6 +126,13 @@ func runRetainedGenerations(ctx context.Context, request []byte, dir string, pro
 // locks, and releases all locks before returning. No backend call runs inside it.
 // An intent is a spent-or-unknown call after a crash, never a retry permission.
 func runRetainedGenerationsWithAdmission(ctx context.Context, request []byte, dir string, profile EvidenceProfile, admit func(func() error) error, generate func(context.Context, []byte, int) (inferenceadapter.Result, error), validate func(inferenceadapter.Result) error) (inferenceadapter.Result, error) {
+	return runMeasuredGenerationsWithAdmission(ctx, request, dir, profile, "", admit, generate, validate)
+}
+
+func runMeasuredGenerationsWithAdmission(ctx context.Context, request []byte, dir string, profile EvidenceProfile, measurementDigest string, admit func(func() error) error, generate func(context.Context, []byte, int) (inferenceadapter.Result, error), validate func(inferenceadapter.Result) error) (inferenceadapter.Result, error) {
+	if measurementDigest != "" && !validEvidenceDigest(measurementDigest) {
+		return inferenceadapter.Result{}, ErrEvidenceInvalid
+	}
 	if profile.validateGenerationPolicy() != nil || admit == nil || generate == nil || validate == nil {
 		return inferenceadapter.Result{}, ErrEvidenceInvalid
 	}
@@ -140,7 +148,7 @@ func runRetainedGenerationsWithAdmission(ctx context.Context, request []byte, di
 		}
 		var start time.Time
 		requestSum := sha256.Sum256(request)
-		record := evidenceGenerationRecord{SchemaVersion: 1, RequestSHA256: hex.EncodeToString(requestSum[:]), ProfileSHA256: profile.Digest(), Ordinal: ordinal, Phase: phase, OutputLimit: profile.outputTokenLimit()}
+		record := evidenceGenerationRecord{SchemaVersion: 1, MeasurementSHA256: measurementDigest, RequestSHA256: hex.EncodeToString(requestSum[:]), ProfileSHA256: profile.Digest(), Ordinal: ordinal, Phase: phase, OutputLimit: profile.outputTokenLimit()}
 		name := fmt.Sprintf("generation-%02d", ordinal)
 		commits := 0
 		var intentErr error
diff --git a/internal/lifecycle/evidence_request.go b/internal/lifecycle/evidence_request.go
index 89e75514..bd5bbf38 100644
--- a/internal/lifecycle/evidence_request.go
+++ b/internal/lifecycle/evidence_request.go
@@ -49,7 +49,11 @@ func (p preparedEvidenceRequest) generate(ctx context.Context, j EvidenceJob, di
 		if j.Capability != ReviewFindingsCapability || admitReview == nil {
 			return inferenceadapter.Result{}, ErrEvidenceAuthority
 		}
-		return runReviewGenerationWithAdmission(ctx, *p.review, "sha256:"+j.RequestSHA256, dir, profile, admitReview, adapter.Generate)
+		measurementDigest, err := readEvidencePromptMeasurementDigest(dir, j, profile, p.wire)
+		if err != nil {
+			return inferenceadapter.Result{}, err
+		}
+		return runMeasuredReviewGeneration(ctx, *p.review, "sha256:"+j.RequestSHA256, dir, profile, measurementDigest, admitReview, adapter.Generate)
 	}
 	if j.Capability != "" {
 		return inferenceadapter.Result{}, ErrEvidenceAuthority
diff --git a/internal/lifecycle/evidence_usage.go b/internal/lifecycle/evidence_usage.go
index d01397c0..5cf67824 100644
--- a/internal/lifecycle/evidence_usage.go
+++ b/internal/lifecycle/evidence_usage.go
@@ -1,13 +1,17 @@
 package lifecycle
 
 import (
+	"bytes"
 	"crypto/sha256"
 	"encoding/hex"
 	"encoding/json"
+	"io"
+	"os"
 	"path/filepath"
 	"time"
 
 	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
+	"golang.org/x/sys/unix"
 )
 
 // This is a measured input count from the owned pinned engine, not provider
@@ -27,6 +31,46 @@ type evidencePromptMeasurement struct {
 	OutputLimit   int                      `json:"output_limit"`
 }
 
+// Read only the named accounting record through its private directory handle.
+// No backend credential or other execution file is opened. The digest binds
+// generation evidence to this exact measurement/attempt even when another job
+// has identical model, profile and request bytes. This is not settlement authority.
+func readEvidencePromptMeasurementDigest(dir string, job EvidenceJob, profile EvidenceProfile, request []byte) (string, error) {
+	if !validEvidenceJobID(job.ID) || job.AccountingClosed || job.Ownership == nil || job.Ownership.Engine == nil || job.Execution == nil || job.Execution.ProfileSHA256 != profile.Digest() || len(request) == 0 {
+		return "", ErrEvidenceAuthority
+	}
+	d, err := os.OpenFile(dir, os.O_RDONLY|unix.O_DIRECTORY|unix.O_NOFOLLOW|unix.O_NONBLOCK, 0)
+	if err != nil {
+		return "", err
+	}
+	defer d.Close()
+	var st unix.Stat_t
+	if unix.Fstat(int(d.Fd()), &st) != nil || st.Mode&unix.S_IFMT != unix.S_IFDIR || st.Mode&0777 != 0700 || st.Uid != uint32(os.Geteuid()) {
+		return "", ErrEvidenceAuthority
+	}
+	fd, err := unix.Openat(int(d.Fd()), "prompt-budget.json", unix.O_RDONLY|unix.O_NOFOLLOW|unix.O_NONBLOCK|unix.O_CLOEXEC, 0)
+	if err != nil {
+		return "", err
+	}
+	f := os.NewFile(uintptr(fd), "prompt-budget.json")
+	defer f.Close()
+	if unix.Fstat(fd, &st) != nil || st.Mode&unix.S_IFMT != unix.S_IFREG || st.Mode&0777 != 0600 || st.Uid != uint32(os.Geteuid()) || st.Nlink != 1 || st.Size < 1 || st.Size > 8192 {
+		return "", ErrEvidenceAuthority
+	}
+	raw, err := io.ReadAll(io.LimitReader(f, 8193))
+	var m evidencePromptMeasurement
+	if err != nil || len(raw) > 8192 || json.Unmarshal(raw, &m) != nil {
+		return "", ErrEvidenceInvalid
+	}
+	canonical, err := json.Marshal(m)
+	requestSum := sha256.Sum256(request)
+	if err != nil || !bytes.Equal(canonical, raw) || m.SchemaVersion != 1 || m.JobID != job.ID || m.GrantID != job.Ownership.GrantID || m.AttemptID != job.Ownership.AttemptID || m.InputSHA256 != job.RequestSHA256 || m.RequestSHA256 != hex.EncodeToString(requestSum[:]) || m.ProfileSHA256 != profile.Digest() || m.Engine != *job.Ownership.Engine || m.MeasuredAt.IsZero() || m.MeasuredAt.Before(job.Execution.AdmittedAt) || !m.MeasuredAt.Before(job.Execution.Deadline) || m.Tokens < 1 || m.Tokens > 6144 || m.Limit != 6144 || m.OutputLimit != profile.outputTokenLimit() {
+		return "", ErrEvidenceAuthority
+	}
+	sum := sha256.Sum256(raw)
+	return hex.EncodeToString(sum[:]), nil
+}
+
 // The worker calls this only after authenticated template/token measurement.
 // Recheck the exact retained incarnation before making the measurement durable.
 // Exclusive publication prevents a later count from replacing old evidence.
diff --git a/internal/lifecycle/evidence_usage_test.go b/internal/lifecycle/evidence_usage_test.go
index da7232dd..4e7b722c 100644
--- a/internal/lifecycle/evidence_usage_test.go
+++ b/internal/lifecycle/evidence_usage_test.go
@@ -2,14 +2,18 @@ package lifecycle
 
 import (
 	"bytes"
+	"context"
 	"crypto/sha256"
 	"encoding/json"
 	"fmt"
 	"os"
 	"path/filepath"
 	"testing"
+	"time"
 
+	"github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter"
 	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
 )
 
 func TestEvidencePromptMeasurementPreservesExactAttemptAndRefusesReplacement(t *testing.T) {
@@ -53,3 +57,137 @@ func TestEvidencePromptMeasurementPreservesExactAttemptAndRefusesReplacement(t *
 		t.Fatal("absent incarnation produced measurement")
 	}
 }
+
+func TestReviewGenerationBindsExactPromptMeasurement(t *testing.T) {
+	child := ownedChild(t)
+	identity, err := processidentity.Observe(child.Process.Pid)
+	if err != nil {
+		t.Fatal(err)
+	}
+	input, generated := reviewGenerationFixture()
+	profile := EvidenceProfile{ReviewModelID: input.Input.ModelID, OutputTokens: 512}
+	wire, err := reviewartifact.BuildWithOutputLimit(input, profile.outputTokenLimit())
+	if err != nil {
+		t.Fatal(err)
+	}
+	inputDigest, _ := input.Digest()
+	job := ownedJob("usage-job")
+	job.Capability = ReviewFindingsCapability
+	job.RequestSHA256 = inputDigest[len("sha256:"):]
+	job.Execution = &EvidenceExecution{ProfileSHA256: profile.Digest(), AdmittedAt: time.Now().Add(-time.Minute), Deadline: time.Now().Add(time.Minute)}
+	job.Ownership = &EvidenceOwnership{GrantID: "usage-grant", AttemptID: "usage-attempt", Engine: &identity}
+	dir := t.TempDir()
+	if err := os.Chmod(dir, 0700); err != nil {
+		t.Fatal(err)
+	}
+	if err := retainEvidencePromptMeasurement(dir, job, profile, wire, 29); err != nil {
+		t.Fatal(err)
+	}
+	digest, err := readEvidencePromptMeasurementDigest(dir, job, profile, wire)
+	if err != nil {
+		t.Fatal(err)
+	}
+	raw, _ := os.ReadFile(filepath.Join(dir, "prompt-budget.json"))
+	if digest != fmt.Sprintf("%x", sha256.Sum256(raw)) {
+		t.Fatal("not the exact retained measurement digest")
+	}
+	_, err = runMeasuredReviewGeneration(context.Background(), input, inputDigest, dir, profile, digest, func(commit func() error) error { return commit() }, func(context.Context, []byte, int) (inferenceadapter.Result, error) { return generated, nil })
+	if err != nil {
+		t.Fatal(err)
+	}
+	for _, name := range []string{"generation-01-intent.json", "generation-01-result.json"} {
+		b, err := os.ReadFile(filepath.Join(dir, name))
+		var record evidenceGenerationRecord
+		if err != nil || json.Unmarshal(b, &record) != nil || record.MeasurementSHA256 != digest {
+			t.Fatal("generation lost measurement binding", name, err)
+		}
+	}
+	other := job
+	other.ID = "other-job"
+	otherOwnership := *job.Ownership
+	otherOwnership.AttemptID = "other-attempt"
+	other.Ownership = &otherOwnership
+	otherDir := t.TempDir()
+	if err := os.Chmod(otherDir, 0700); err != nil {
+		t.Fatal(err)
+	}
+	if err := retainEvidencePromptMeasurement(otherDir, other, profile, wire, 29); err != nil {
+		t.Fatal(err)
+	}
+	otherDigest, err := readEvidencePromptMeasurementDigest(otherDir, other, profile, wire)
+	if err != nil || otherDigest == digest {
+		t.Fatal("identical requests lost distinct attempt provenance", err)
+	}
+	if _, err := readEvidencePromptMeasurementDigest(otherDir, job, profile, wire); err == nil {
+		t.Fatal("foreign attempt measurement accepted")
+	}
+	prepared := preparedEvidenceRequest{wire: wire, review: &input}
+	for _, mode := range []string{"missing", "symlink", "hardlink", "public", "public-directory", "duplicate", "changed-engine", "expired", "changed-wire", "directory-symlink"} {
+		t.Run(mode, func(t *testing.T) {
+			badDir := t.TempDir()
+			if err := os.Chmod(badDir, 0700); err != nil {
+				t.Fatal(err)
+			}
+			path := filepath.Join(badDir, "prompt-budget.json")
+			if mode != "missing" {
+				if err := os.WriteFile(path, raw, 0600); err != nil {
+					t.Fatal(err)
+				}
+			}
+			badJob, badPrepared := job, prepared
+			switch mode {
+			case "symlink":
+				if err := os.Remove(path); err != nil {
+					t.Fatal(err)
+				}
+				if err := os.Symlink(filepath.Join(dir, "prompt-budget.json"), path); err != nil {
+					t.Fatal(err)
+				}
+			case "hardlink":
+				if err := os.Link(path, filepath.Join(badDir, "alias")); err != nil {
+					t.Fatal(err)
+				}
+			case "public":
+				if err := os.Chmod(path, 0644); err != nil {
+					t.Fatal(err)
+				}
+			case "public-directory":
+				if err := os.Chmod(badDir, 0755); err != nil {
+					t.Fatal(err)
+				}
+			case "duplicate":
+				b := append([]byte(`{"schema_version":1,`), raw[1:]...)
+				if err := os.WriteFile(path, b, 0600); err != nil {
+					t.Fatal(err)
+				}
+			case "changed-engine":
+				o := *job.Ownership
+				i := identity
+				i.PID++
+				o.Engine = &i
+				badJob.Ownership = &o
+			case "expired":
+				e := *job.Execution
+				e.Deadline = e.AdmittedAt
+				badJob.Execution = &e
+			case "changed-wire":
+				badPrepared.wire = []byte("different request")
+			case "directory-symlink":
+				link := filepath.Join(t.TempDir(), "linked")
+				if err := os.Symlink(badDir, link); err != nil {
+					t.Fatal(err)
+				}
+				badDir = link
+			}
+			admitted := false
+			// Nil adapter deliberately proves refusal occurs before generation.
+			_, err := badPrepared.generate(context.Background(), badJob, badDir, profile, nil, func(commit func() error) error { admitted = true; return commit() }, nil)
+			if err == nil || admitted {
+				t.Fatal("invalid measurement reached admission", err)
+			}
+			if _, err := os.Lstat(filepath.Join(badDir, "generation-01-intent.json")); !os.IsNotExist(err) {
+				t.Fatal("refusal wrote intent", err)
+			}
+		})
+	}
+}
diff --git a/internal/lifecycle/evidence_worker.go b/internal/lifecycle/evidence_worker.go
index aaa98999..154c92e7 100644
--- a/internal/lifecycle/evidence_worker.go
+++ b/internal/lifecycle/evidence_worker.go
@@ -389,7 +389,12 @@ func (w *EvidenceWorker) execute(parent context.Context, j EvidenceJob) (resultE
 		case <-time.After(250 * time.Millisecond):
 		}
 	}
-	generated, generationErr := prepared.generate(ctx, j, dir, w.Profile, func() error { return w.authorizeGeneration(j) }, func(commit func() error) error { return w.admitReviewGeneration(ctx, j, commit) }, adapter)
+	// Bind retained measurement to the registered engine, not the pre-launch job.
+	measuredJobs, err := w.Store.EvidenceJobs()
+	if err != nil {
+		return err
+	}
+	generated, generationErr := prepared.generate(ctx, measuredJobs[j.ID], dir, w.Profile, func() error { return w.authorizeGeneration(j) }, func(commit func() error) error { return w.admitReviewGeneration(ctx, j, commit) }, adapter)
 	// Stop and join the observer before releasing its capacity reservation.
 	cancel()
 	<-monitorDone
diff --git a/internal/lifecycle/review_generation.go b/internal/lifecycle/review_generation.go
index ef95a2c1..7cd9d7ec 100644
--- a/internal/lifecycle/review_generation.go
+++ b/internal/lifecycle/review_generation.go
@@ -25,6 +25,10 @@ func runReviewGeneration(ctx context.Context, input reviewartifact.Request, expe
 }
 
 func runReviewGenerationWithAdmission(ctx context.Context, input reviewartifact.Request, expectedDigest string, dir string, profile EvidenceProfile, admit func(func() error) error, generate func(context.Context, []byte, int) (inferenceadapter.Result, error)) (inferenceadapter.Result, error) {
+	return runMeasuredReviewGeneration(ctx, input, expectedDigest, dir, profile, "", admit, generate)
+}
+
+func runMeasuredReviewGeneration(ctx context.Context, input reviewartifact.Request, expectedDigest string, dir string, profile EvidenceProfile, measurementDigest string, admit func(func() error) error, generate func(context.Context, []byte, int) (inferenceadapter.Result, error)) (inferenceadapter.Result, error) {
 	digest, err := input.Digest()
 	if err != nil || digest != expectedDigest || profile.ReviewModelID == "" || profile.ReviewModelID != input.Input.ModelID || profile.validateReviewPolicy() != nil || evidenceGenerationCalls(profile.GenerationCalls) != 1 || profile.Sampling != inferenceadapter.EvidenceSamplingGreedy {
 		return inferenceadapter.Result{}, ErrEvidenceInvalid
@@ -33,7 +37,7 @@ func runReviewGenerationWithAdmission(ctx context.Context, input reviewartifact.
 	if err != nil {
 		return inferenceadapter.Result{}, ErrEvidenceInvalid
 	}
-	return runRetainedGenerationsWithAdmission(ctx, request, dir, profile, admit, generate, func(result inferenceadapter.Result) error {
+	return runMeasuredGenerationsWithAdmission(ctx, request, dir, profile, measurementDigest, admit, generate, func(result inferenceadapter.Result) error {
 		if result.FinishReason != "stop" {
 			return inferenceadapter.ErrReviewTruncated
 		}

````
