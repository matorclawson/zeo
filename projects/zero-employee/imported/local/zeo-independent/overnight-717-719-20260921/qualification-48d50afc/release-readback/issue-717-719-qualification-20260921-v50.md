
## qualification-summary.md

````
# #717/#719 attributed usage evidence qualification

Head 48d50afc193356a5872f81ffe16d3d8cbd48c30b, base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b, PR https://github.com/rodriveracom/zero-employee/pull/138.

Full isolated zeoci PASS 2026-09-22T06:31:50.126347Z–06:47:11.278089Z. Request cdac5e7533f5f569673dae81a276217da35f5569bf74faf797f8ed017b987e5e; plan ci-review-48d50afc-v1 digest cd4ce6aeb1ffda0a6befb65fd9dca816d6ce562a3d9cbf7b551a7890dd7b5bf2. Source SHA256 0468b1feec498363c744b6648ffed87c366b48083585bea9bbea28e9e7732279. Qualified CLI verified receipt signature; retained source and output matched. Output27810bytes SHA256e6481c5ca66be5318529e7a77dd89d51f5ecb59199af8f2a677cc7f345106d1a.

New adapter usage and immutable prompt/generation evidence tests, expanded budget/recovery regressions, source/queue/ledger/provider/socket tests, five automatic ruling-completion repetitions, 13 full race packages, six Darwin cross-compiles and full make verify GREEN. Candidate ran as nobody in pinned admitted zeoci. Cross-compilation does not qualify native macOS execution.

Preflight06:31:11Z host12377056KiB/root1315212KiB/docker23680756KiB exceeded admitted floors; CLI/colima/worker/image pins matched, NTP synchronized, lima-guestagent lacked CAP_SYS_TIME, venue idle. Terminal archive retained-cdac5e75/guest.tar.gz SHA28297c9ae6165f1ec8e0d80d2aadfa74fefa05201039096132714b2e43e16666: source matched, outcome0, archived worker27230bytes exact signed-output suffix. Post06:47:47Z clock/capability/idle checks passed. Qualified retirement06:48:10.002554Z preserved host evidence.

Receipt-bound publication PUBLISHED sha256:90adf075472dfaf2bdac37986ddd1c62b69e0d5a20b6c21308cdd4287f694762. Independent remote exact48d. Woodpecker84 RUNNING on exact head (pipeline994/workflow203/agent4; clone993SUCCESS/fullgate994RUNNING), authenticated HTTP200; GitHub pending/no App check. https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/84/1. This is a running snapshot, not terminal provider success.

Explicit user delegation covers existing-zeoci qualification and receipt-bound publication including fixes. Both issues remain incomplete. This change preserves attributed usage evidence; it does not implement authenticated usage settlement or refund token/time reservations. Production observer/queue/retry/worker integration, panels/cost/author-fix, ledger/distillation/retention and native/recovery/operator acceptance remain. No merge, activation, controller retry, credential/ruleset, owner, act9, DuckTyper or new venue act occurred. Original operator checkout untouched.

````

## implementation-notes.md

````
# Attributed usage evidence: 48d50afc (qualification passed)

The adapter preserves optional provider prompt/total token counts as nullable values, distinct from explicit zero and the worker's measured prompt count. Supplied counts must be nonnegative integers with exact field names and no duplicates; total must cover output and agree with input when both are supplied. Total-only telemetry never manufactures input. Other nested telemetry remains opaque. Retained invalid/truncated review output keeps transport-valid usage; failed transport does not become observed zero.

Generation intent and result now carry schema1, exact wire-request SHA256 and profile SHA256. They preserve the same start identity and retain result hashes. The worker now writes an exclusive immutable prompt measurement bound to job/grant/generation attempt, canonical input, wire request, profile, engine incarnation and measured time. It rechecks the engine incarnation after authenticated measurement. Repeated or changed counts cannot overwrite existing evidence; a dead incarnation cannot publish a measurement.

This is evidence preparation, not usage settlement or refund authority. Token/time reservations remain held. Later settlement must authenticate these records together against the retained job/source/call and independent authority. Generation elapsed time is not full execution time including readiness; no whole-job refund can be inferred from it. Missing/ambiguous pricing stays unknown. Production worker containment and all broader #717/#719 scope remain open.

Full isolated qualification PASSED from 2026-09-22T06:31:50.126347Z to 06:47:11.278089Z. Focused new evidence tests, prior regressions, five ruling-completion repetitions, ledger/provider/socket checks, all13race packages, six Darwin cross-compilations and full make verify passed. Signed receipt and exact source/log/archive verified; native execution not claimed.

Settlement-reader implementation constraints confirmed from source: generation/measurement files use compact json.Marshal bytes, whereas lifecycle canonicalJSON is indented with newline. A strict reader must validate the actual writer format, not assume all lifecycle artifacts share one encoding. ReadReviewRequest is historical source/packet admission evidence, not current actor authority; missing source after cleanup may prevent settlement while independent physical recovery must remain available. The usage reader must never read or dump backend-key from the execution directory.

Exact-head references: internal/inferenceadapter/adapter.go:97 retains nullable provider counts; response.go:55 validates optional counts and consistency; response_test.go:89 covers missing/zero/malformed/contradictory counts. internal/lifecycle/evidence_generation.go:80,143 retains schema/request/profile identity. evidence_usage.go:33 verifies incarnation and exclusively retains attributed measurement; evidence_worker.go:378 wires it to authenticated prompt measurement. evidence_usage_test.go:15 exercises exact attribution, unchanged bytes on replay/replacement, and absent-incarnation refusal. review_generation_test.go verifies intent/result binding and retained usage for rejected output.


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
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run \"TestEvidencePromptMeasurement|TestReviewGenerationRetains\" -count=1; go test -race ./internal/lifecycle -run \"TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure\" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run \"TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission\" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./internal/service -run TestReviewSource -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run \"TestPreparedTransaction|TestRuling|TestTransactionIdentity\" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run \"TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket\" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-48d50afc-v1",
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
{"schema":"zeo.ci-request/v1","id":"cdac5e7533f5f569673dae81a276217da35f5569bf74faf797f8ed017b987e5e","plan_id":"ci-review-48d50afc-v1","plan_digest":"cd4ce6aeb1ffda0a6befb65fd9dca816d6ce562a3d9cbf7b551a7890dd7b5bf2","repository":"rodriveracom/zero-employee","head_sha":"48d50afc193356a5872f81ffe16d3d8cbd48c30b","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"0468b1feec498363c744b6648ffed87c366b48083585bea9bbea28e9e7732279","generation":"reviewusageevidence1","created_at":"2026-09-22T06:31:39.313215Z"}
````

## preflight.txt

````
Tue Sep 22 06:31:11 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17889652   1315212      94% /
/dev/vdb1         40971488 15177300  23680756      40% /var/lib/docker
576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6  /home/rodbot.guest/.local/bin/woodpecker-cli
sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a

````

## host-capacity.txt

````
Filesystem   1024-blocks      Used Available Capacity  Mounted on
/dev/disk3s5   482797652 446801184  12377056    98%    /System/Volumes/Data
/dev/disk4s1   976760032 428625364 548134668    44%    /Volumes/AIPEMedia1

````

## receipt.json

````
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"cdac5e7533f5f569673dae81a276217da35f5569bf74faf797f8ed017b987e5e","plan_id":"ci-review-48d50afc-v1","plan_digest":"cd4ce6aeb1ffda0a6befb65fd9dca816d6ce562a3d9cbf7b551a7890dd7b5bf2","repository":"rodriveracom/zero-employee","head_sha":"48d50afc193356a5872f81ffe16d3d8cbd48c30b","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"0468b1feec498363c744b6648ffed87c366b48083585bea9bbea28e9e7732279","generation":"reviewusageevidence1","created_at":"2026-09-22T06:31:39.313215Z"},"plan_digest":"cd4ce6aeb1ffda0a6befb65fd9dca816d6ce562a3d9cbf7b551a7890dd7b5bf2","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-22T06:31:50.126347Z","completed_at":"2026-09-22T06:47:11.278089Z","log_digest":"e6481c5ca66be5318529e7a77dd89d51f5ecb59199af8f2a677cc7f345106d1a","log_bytes":27810,"signature":"KwTjBj8QQu0T2bUYKxqVtBIMb5E1Ndrkf+VP1DQwzcol6vOEKiQf+CUR6vZf60YmjgS50G0l3h5MYXspJoDPBw=="}

````

## output.log

````
Note: switching to '48d50afc193356a5872f81ffe16d3d8cbd48c30b'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "48d50afc193356a5872f81ffe16d3d8cbd48c30b"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run "TestEvidencePromptMeasurement|TestReviewGenerationRetains" -count=1; go test -race ./internal/lifecycle -run "TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run "TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./internal/service -run TestReviewSource -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:13s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.068s
[verification:L10:13s] go: downloading modernc.org/sqlite v1.57.0
[verification:L11:13s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L12:14s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L13:15s] go: downloading github.com/google/uuid v1.6.0
[verification:L14:22s] go: downloading modernc.org/libc v1.74.4
[verification:L15:26s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L16:26s] go: downloading modernc.org/mathutil v1.7.1
[verification:L17:26s] go: downloading modernc.org/memory v1.11.0
[verification:L18:26s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L19:41s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.046s
[verification:L20:43s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.906s
[verification:L21:44s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.015s
[verification:L22:54s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	8.253s
[verification:L23:59s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	4.583s
[verification:L24:60s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	1.162s
[verification:L25:62s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.259s
[verification:L26:69s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	1.383s
[verification:L27:133s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	63.121s
[verification:L28:177s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	43.674s
[verification:L29:177s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L30:178s] go: downloading golang.org/x/text v0.14.0
[verification:L31:184s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.314s
[verification:L32:203s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	18.707s
[verification:L33:246s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	42.967s
[verification:L34:248s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.247s
[verification:L35:249s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.376s
[verification:L36:300s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	49.782s
[verification:L37:302s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.020s
[verification:L38:302s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.321s
[verification:L39:379s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	76.953s
[verification:L40:379s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.132s
[verification:L41:379s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.372s
[verification:L42:379s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.039s
[verification:L43:379s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.262s
[verification:L44:379s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.809s
[verification:L45:379s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.050s
[verification:L46:381s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	49.825s
[verification:L47:451s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	71.711s
[verification:L48:451s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.088s
[verification:L49:480s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	97.385s
[verification:L50:489s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L51:506s] project registry valid
[verification:L52:506s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L53:506s]   zeo-app: PLANNED (verify-app)
[verification:L54:506s] [34mRunning Go Unit 1 gate...(B[m
[verification:L55:552s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.364s
[verification:L56:552s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.014s
[verification:L57:552s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.022s
[verification:L58:552s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.013s
[verification:L59:552s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L60:552s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L61:552s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L62:552s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.057s
[verification:L63:552s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L64:552s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.017s
[verification:L65:552s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L66:552s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.018s
[verification:L67:552s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L68:552s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.338s
[verification:L69:552s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.335s
[verification:L70:552s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.124s
[verification:L71:552s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.537s
[verification:L72:552s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.030s
[verification:L73:552s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.111s
[verification:L74:552s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.039s
[verification:L75:553s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.359s
[verification:L76:558s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.746s
[verification:L77:558s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.006s
[verification:L78:558s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.011s
[verification:L79:558s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.587s
[verification:L80:558s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L81:597s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	38.590s
[verification:L82:597s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	2.865s
[verification:L83:597s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.027s
[verification:L84:597s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.019s
[verification:L85:597s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.041s
[verification:L86:597s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.092s
[verification:L87:597s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.459s
[verification:L88:597s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.290s
[verification:L89:597s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	10.876s
[verification:L90:597s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.440s
[verification:L91:598s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.042s
[verification:L92:598s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.010s
[verification:L93:599s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.013s
[verification:L94:601s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.855s
[verification:L95:601s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.029s
[verification:L96:601s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.095s
[verification:L97:602s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.015s
[verification:L98:662s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	60.873s
[verification:L99:662s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.500s
[verification:L100:662s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.029s
[verification:L101:662s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.289s
[verification:L102:662s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.005s
[verification:L103:663s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	46.003s
[verification:L104:787s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	123.804s
[verification:L105:787s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.941s
[verification:L106:787s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.639s
[verification:L107:787s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.240s
[verification:L108:787s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.942s
[verification:L109:787s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.092s
[verification:L110:787s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	48.578s
[verification:L111:787s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.014s
[verification:L112:787s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.393s
[verification:L113:787s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.019s
[verification:L114:787s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.029s
[verification:L115:787s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.100s
[verification:L116:787s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.059s
[verification:L117:787s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.006s
[verification:L118:787s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.018s
[verification:L119:787s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L120:787s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.006s
[verification:L121:787s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.474s
[verification:L122:787s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.006s
[verification:L123:787s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.696s
[verification:L124:787s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.085s
[verification:L125:787s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.174s
[verification:L126:787s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.040s
[verification:L127:787s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.442s
[verification:L128:787s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.348s
[verification:L129:787s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.201s
[verification:L130:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	71.232s
[verification:L131:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.119s
[verification:L132:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.767s
[verification:L133:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.021s
[verification:L134:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.941s
[verification:L135:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.062s
[verification:L136:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.087s
[verification:L137:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	17.981s
[verification:L138:846s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.463s
[verification:L139:847s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.254s
[verification:L140:918s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	72.474s
[verification:L141:918s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.181s
[verification:L142:918s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.875s
[verification:L143:919s] [32m=== make verify-go GREEN ===(B[m
[verification:L144:919s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L145:919s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L146:919s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L147:919s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L148:919s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L149:919s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L150:919s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L151:919s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L152:919s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L153:919s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L154:919s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L155:919s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L156:919s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L157:919s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L158:919s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L159:919s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L160:919s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L161:919s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L162:919s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L163:919s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L164:919s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L165:919s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:371: process-handle signal; verify test owns the child
[verification:L166:919s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:377: process-handle signal; verify test owns the child
[verification:L167:919s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_usage_test.go:48: process-handle signal; verify test owns the child
[verification:L168:919s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L169:919s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L170:919s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L171:919s] ADVISORY /woodpecker/src/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
[verification:L172:919s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L173:919s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L174:919s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L175:919s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L176:919s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L177:919s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L178:919s] ADVISORY /woodpecker/src/internal/organization/ruling_finalization_process_test.go:132: self-scoped signal; verify child-test guard
[verification:L179:919s] ADVISORY /woodpecker/src/internal/organization/ruling_observation_process_test.go:185: self-scoped signal; verify child-test guard
[verification:L180:919s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L181:919s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L182:919s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L183:919s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
[verification:L184:919s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L185:919s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L186:919s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L187:919s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L188:919s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L189:919s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L190:919s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L191:919s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L192:919s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L193:919s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L194:919s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L195:919s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L196:919s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L197:919s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L198:919s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L199:919s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L200:919s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L201:919s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L202:919s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L203:919s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L204:919s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L205:919s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L206:919s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L207:919s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L208:919s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L209:919s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L210:919s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L211:919s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L212:919s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L213:919s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L214:919s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L215:919s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L216:919s] 
[verification:L217:919s] [32m=== make verify GREEN (registry + active projects) ===(B[m


````

## archive.sha256

````
28297c9ae6165f1ec8e0d80d2aadfa74fefa05201039096132714b2e43e16666  /Volumes/AIPEMedia1/zeo-independent/overnight-717-719-20260921/retained-cdac5e75/guest.tar.gz

````

## post-clock.txt

````
Tue Sep 22 06:47:47 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1024-blocks     Used Available Capacity Mounted on
/dev/root         19221248 17971812   1233052      94% /
/dev/vdb1         40971488 15177312  23680744      40% /var/lib/docker

````

## retirement.json

````
{"request_id":"cdac5e7533f5f569673dae81a276217da35f5569bf74faf797f8ed017b987e5e","receipt_digest":"90adf075472dfaf2bdac37986ddd1c62b69e0d5a20b6c21308cdd4287f694762","retired_at":"2026-09-22T06:48:10.002554Z","retirement_helper":{"binary":"/home/rodbot.guest/.local/lib/zeo-ci-guest/7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455/zeo-ci-guest","sha256":"7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455"}}

````

## publication.json

````
{"receipt_digest":"sha256:90adf075472dfaf2bdac37986ddd1c62b69e0d5a20b6c21308cdd4287f694762","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"cdac5e7533f5f569673dae81a276217da35f5569bf74faf797f8ed017b987e5e","sha":"48d50afc193356a5872f81ffe16d3d8cbd48c30b","state":"PUBLISHED"}

````

## remote-ref.json

````
{"ref":"refs/heads/principal/ci-review-reliability-20260921","node_id":"REF_kwDOTyiKvdoAM3JlZnMvaGVhZHMvcHJpbmNpcGFsL2NpLXJldmlldy1yZWxpYWJpbGl0eS0yMDI2MDkyMQ","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/ci-review-reliability-20260921","object":{"sha":"48d50afc193356a5872f81ffe16d3d8cbd48c30b","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/48d50afc193356a5872f81ffe16d3d8cbd48c30b"}}
````

## github-status.json

````
{"state":"pending","statuses":[{"url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/48d50afc193356a5872f81ffe16d3d8cbd48c30b","avatar_url":"https://avatars.githubusercontent.com/oa/3856991?v=4","id":54643415452,"node_id":"SC_kwDOTyiKvc8AAAAMuQBZnA","state":"pending","description":"Pipeline is running","target_url":"https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/84/1","context":"ci/woodpecker/pr/runtime-go-v1","created_at":"2026-09-22T06:48:55Z","updated_at":"2026-09-22T06:48:55Z"}],"sha":"48d50afc193356a5872f81ffe16d3d8cbd48c30b","total_count":1,"repository":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments"},"commit_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/48d50afc193356a5872f81ffe16d3d8cbd48c30b","url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/48d50afc193356a5872f81ffe16d3d8cbd48c30b/status"}
````

## github-check-runs.json

````
{"total_count":0,"check_runs":[]}
````

## woodpecker-84-latest.json

````
{"id":994,"number":84,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"running","errors":null,"created":1790059730,"updated":1790059734,"started":1790059734,"finished":0,"deploy_to":"","deploy_task":"","commit":"48d50afc193356a5872f81ffe16d3d8cbd48c30b","branch":"main","rerun_count":0,"ref":"refs/pull/138/merge","refspec":"principal/ci-review-reliability-20260921:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/138","reviewed_by":"","reviewed":0,"workflows":[{"id":203,"pipeline_id":994,"pid":1,"name":"runtime-go-v1","state":"running","started":1790059734,"agent_id":4,"children":[{"id":993,"uuid":"01M33XZPW7910ZCJCFFMRCNAXD","pipeline_id":994,"pid":2,"ppid":1,"name":"git","state":"success","exit_code":0,"started":1790059735,"finished":1790059743,"type":"clone"},{"id":994,"uuid":"01M33XZPW7910ZCJCFFN3VNWAS","pipeline_id":994,"pid":3,"ppid":1,"name":"runtime-full-go-gate","state":"running","exit_code":0,"started":1790059743,"type":"commands"}]}],"changed_files":[".release/ci-review-reliability-717-719.md","Makefile","app/Operator/OperatorRuntimeObservation.swift","app/Operator/OperatorRuntimeStatusView.swift","app/Operator/OperatorWorkspaceViews.swift","app/OperatorTests/OperatorClientTests.swift","cmd/zeo/ci_local.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","cmd/zeo/delivery_policy.go","cmd/zeo/main.go","cmd/zeo/work_ledger_flags_test.go","contracts/organization_attempt.schema.json","contracts/organization_review_test.go","contracts/organization_work_packet.schema.json","contracts/ruling_admission_test.go","contracts/work_ledger_test.go","docs/ci-review-reliability-20260921.md","docs/operator-review-reconciliation-719.md","docs/work-ledger-runtime.md","docs/worker-custody-recovery-717.md","internal/authorityjson/decode.go","internal/authorityjson/decode_test.go","internal/contextledger/integrity_test.go","internal/contextledger/ledger.go","internal/contextledger/storage.go","internal/corpus/lint.go","internal/corpus/relations.go","internal/corpus/relations_revision_test.go","internal/delivery/authority_store.go","internal/delivery/authority_store_test.go","internal/delivery/github_client.go","internal/delivery/lifecycle_diagnostic.go","internal/delivery/local_ci.go","internal/delivery/local_ci_test.go","internal/delivery/provider_diagnostic_test.go","internal/delivery/review_budget_directory_test.go","internal/delivery/review_github.go","internal/delivery/review_github_comment.go","internal/delivery/review_github_comment_test.go","internal/delivery/review_github_credentials.go","internal/delivery/review_github_credentials_test.go","internal/delivery/review_github_lazy_test.go","internal/delivery/review_github_pagination.go","internal/delivery/review_github_pagination_test.go","internal/delivery/review_github_source.go","internal/delivery/review_github_source_test.go","internal/delivery/review_github_test.go","internal/delivery/review_github_transport.go","internal/delivery/review_github_transport_test.go","internal/delivery/review_publication.go","internal/delivery/review_publication_adapter_integration_test.go","internal/delivery/review_publication_budget.go","internal/delivery/review_publication_budget_inspect.go","internal/delivery/review_publication_budget_test.go","internal/delivery/review_publication_execution.go","internal/delivery/review_publication_execution_test.go","internal/delivery/review_publication_inspect.go","internal/delivery/review_publication_inspect_test.go","internal/delivery/review_publication_policy.go","internal/delivery/review_publication_policy_test.go","internal/delivery/review_publication_reconcile_test.go","internal/delivery/review_publication_render.go","internal/delivery/review_publication_render_test.go","internal/delivery/review_publication_test.go","internal/delivery/review_publisher_selection_test.go","internal/delivery/server_discovery_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_projection.go","internal/delivery/server_projection_pinned.go","internal/delivery/server_projection_test.go","internal/delivery/server_source.go","internal/delivery/server_source_report_test.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/inferenceadapter/adapter.go","internal/inferenceadapter/response.go","internal/inferenceadapter/response_test.go","internal/inferenceadapter/review.go","internal/inferenceadapter/review_test.go","internal/lifecycle/claude.go","internal/lifecycle/claude_test.go","internal/lifecycle/codex.go","internal/lifecycle/codex_test.go","internal/lifecycle/controller.go","internal/lifecycle/endpoint_state_fence_test.go","internal/lifecycle/evidence_assignment.go","internal/lifecycle/evidence_assignment_test.go","internal/lifecycle/evidence_capability_test.go","internal/lifecycle/evidence_delivery.go","internal/lifecycle/evidence_generation.go","internal/lifecycle/evidence_generation_admission_test.go","internal/lifecycle/evidence_map.go","internal/lifecycle/evidence_outcome.go","internal/lifecycle/evidence_outcome_test.go","internal/lifecycle/evidence_ownership.go","internal/lifecycle/evidence_request.go","internal/lifecycle/evidence_request_test.go","internal/lifecycle/evidence_resources.go","internal/lifecycle/evidence_schedule.go","internal/lifecycle/evidence_transaction.go","internal/lifecycle/evidence_transaction_test.go","internal/lifecycle/evidence_usage.go","internal/lifecycle/evidence_usage_test.go","internal/lifecycle/evidence_work.go","internal/lifecycle/evidence_worker.go","internal/lifecycle/exceptional_recovery.go","internal/lifecycle/exceptional_recovery_test.go","internal/lifecycle/peer_admission.go","internal/lifecycle/peer_admission_test.go","internal/lifecycle/provider_operations.go","internal/lifecycle/provider_operations_test.go","internal/lifecycle/provider_peer.go","internal/lifecycle/provider_peer_test.go","internal/lifecycle/provider_transition.go","internal/lifecycle/provider_transition_poll_test.go","internal/lifecycle/review_admission.go","internal/lifecycle/review_admission_test.go","internal/lifecycle/review_assignment.go","internal/lifecycle/review_assignment_test.go","internal/lifecycle/review_budget.go","internal/lifecycle/review_budget_test.go","internal/lifecycle/review_delivery.go","internal/lifecycle/review_delivery_test.go","internal/lifecycle/review_execution_binding.go","internal/lifecycle/review_execution_binding_test.go","internal/lifecycle/review_generation.go","internal/lifecycle/review_generation_admission.go","internal/lifecycle/review_generation_admission_test.go","internal/lifecycle/review_generation_test.go","internal/lifecycle/review_input.go","internal/lifecycle/review_input_test.go","internal/lifecycle/review_launch_test.go","internal/lifecycle/review_profile.go","internal/lifecycle/review_profile_test.go","internal/lifecycle/review_publication_material.go","internal/lifecycle/review_publication_source.go","internal/lifecycle/review_recovery_test.go","internal/lifecycle/review_result.go","internal/lifecycle/review_result_test.go","internal/lifecycle/review_selection.go","internal/lifecycle/review_selection_integration_test.go","internal/lifecycle/review_selection_test.go","internal/lifecycle/review_source_admission.go","internal/lifecycle/review_transaction_fence.go","internal/lifecycle/review_transaction_fence_test.go","internal/lifecycle/ruling_completion.go","internal/lifecycle/ruling_completion_test.go","internal/lifecycle/ruling_delivery.go","internal/lifecycle/ruling_delivery_test.go","internal/lifecycle/store.go","internal/localci/authority_decode_test.go","internal/localci/external_storage.go","internal/localci/model.go","internal/localci/runner.go","internal/localci/server_policy.go","internal/localci/server_range_test.go","internal/localci/storage_observation.go","internal/localci/storage_observation_test.go","internal/localci/store.go","internal/localci/worker_admission.go","internal/localci/worker_admission_custody.go","internal/localci/worker_admission_custody_test.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_control_root_test.go","internal/localci/worker_custodian.go","internal/localci/worker_custodian_test.go","internal/localci/worker_custody_identity.go","internal/localci/worker_custody_identity_test.go","internal/localci/worker_custody_lifetime_test.go","internal/localci/worker_custody_observation.go","internal/localci/worker_custody_observation_test.go","internal/localci/worker_custody_reservation_test.go","internal/localci/worker_drain_active.go","internal/localci/worker_drain_active_test.go","internal/localci/worker_drain_episode.go","internal/localci/worker_drain_episode_test.go","internal/localci/worker_drain_observation.go","internal/localci/worker_drain_observation_test.go","internal/localci/worker_hold_connections_test.go","internal/localci/worker_install_test.go","internal/localci/worker_inventory.go","internal/localci/worker_inventory_test.go","internal/localci/worker_launchd.go","internal/localci/worker_launchd_test.go","internal/localci/worker_live_preconditions_test.go","internal/localci/worker_migration_host_test.go","internal/localci/worker_owner_ambiguity_test.go","internal/localci/worker_owner_release.go","internal/localci/worker_owner_release_inspect.go","internal/localci/worker_owner_release_inspect_test.go","internal/localci/worker_owner_release_test.go","internal/localci/worker_owner_rename_darwin.go","internal/localci/worker_owner_rename_linux.go","internal/localci/worker_owner_rename_other.go","internal/localci/worker_owner_retirement_test.go","internal/localci/worker_park_drained.go","internal/localci/worker_park_drained_test.go","internal/localci/worker_reconcile_next.go","internal/localci/worker_reconcile_next_host_test.go","internal/localci/worker_reconcile_next_test.go","internal/localci/worker_reconciliation_completion.go","internal/localci/worker_reconciliation_completion_test.go","internal/localci/worker_scheduling_hold.go","internal/localci/worker_scheduling_hold_test.go","internal/localci/worker_ssh_diagnostic.go","internal/localci/worker_ssh_diagnostic_test.go","internal/localci/worker_supervisor_client.go","internal/localci/worker_supervisor_client_test.go","internal/localci/worker_supervisor_control.go","internal/localci/worker_supervisor_control_test.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_host_test.go","internal/localci/worker_transport_child.go","internal/localci/worker_transport_child_test.go","internal/localci/worker_transport_gate.go","internal/localci/worker_transport_gate_integration_test.go","internal/localci/worker_transport_gate_test.go","internal/localci/worker_transport_recovery.go","internal/localci/worker_transport_recovery_test.go","internal/localci/worker_transport_session.go","internal/localci/worker_transport_session_test.go","internal/operator/review_reconcile_test.go","internal/operator/store.go","internal/organization/analysis_work.go","internal/organization/inspect_review.go","internal/organization/inspect_review_test.go","internal/organization/occupancy_fence_test.go","internal/organization/ownership.go","internal/organization/review_attempt.go","internal/organization/review_attempt_test.go","internal/organization/review_call_intent.go","internal/organization/review_call_intent_test.go","internal/organization/review_disposition.go","internal/organization/review_disposition_test.go","internal/organization/review_execution.go","internal/organization/review_execution_test.go","internal/organization/review_findings.go","internal/organization/review_findings_test.go","internal/organization/review_observation.go","internal/organization/review_observation_result.go","internal/organization/review_observation_result_test.go","internal/organization/review_observation_test.go","internal/organization/review_observed_call.go","internal/organization/review_observed_call_test.go","internal/organization/review_occupancy.go","internal/organization/review_occupancy_test.go","internal/organization/review_queue.go","internal/organization/review_queue_claim.go","internal/organization/review_queue_claim_test.go","internal/organization/review_queue_supersession.go","internal/organization/review_queue_supersession_test.go","internal/organization/review_queue_test.go","internal/organization/review_request.go","internal/organization/review_request_test.go","internal/organization/review_runtime_admission_test.go","internal/organization/review_writer_custody_test.go","internal/organization/ruling_delivery.go","internal/organization/ruling_delivery_inventory.go","internal/organization/ruling_delivery_inventory_test.go","internal/organization/ruling_delivery_test.go","internal/organization/ruling_finalization.go","internal/organization/ruling_finalization_process_test.go","internal/organization/ruling_finalization_test.go","internal/organization/ruling_inventory.go","internal/organization/ruling_inventory_test.go","internal/organization/ruling_observation.go","internal/organization/ruling_observation_process_test.go","internal/organization/ruling_observation_test.go","internal/organization/ruling_request_authorization.go","internal/organization/ruling_request_authorization_test.go","internal/organization/work.go","internal/organization/work_ledger.go","internal/organization/work_ledger_git_test.go","internal/organization/work_ledger_read.go","internal/organization/work_ledger_read_test.go","internal/organization/work_ledger_ruling.go","internal/organization/work_ledger_ruling_test.go","internal/organization/work_ledger_test.go","internal/processidentity/identity_test.go","internal/processidentity/tree.go","internal/processidentity/tree_test.go","internal/reviewartifact/admission.go","internal/reviewartifact/findings.go","internal/reviewartifact/findings_test.go","internal/reviewartifact/git_source.go","internal/reviewartifact/git_source_test.go","internal/reviewartifact/request.go","internal/reviewartifact/request_test.go","internal/reviewartifact/scheduling.go","internal/reviewartifact/scheduling_test.go","internal/reviewartifact/source.go","internal/reviewartifact/source_test.go","internal/reviewartifact/synthesis.go","internal/reviewartifact/synthesis_test.go","internal/service/api.go","internal/service/architect_test.go","internal/service/architect_visibility.go","internal/service/ci_observation.go","internal/service/ci_observation_test.go","internal/service/coordinator.go","internal/service/operator.go","internal/service/operator_review_reconcile.go","internal/service/operator_review_reconcile_test.go","internal/service/operator_review_socket_test.go","internal/service/operator_runtime_observation.go","internal/service/operator_runtime_observation_test.go","internal/service/review_disposition_visibility_test.go","internal/service/review_publication.go","internal/service/review_publication_integration_test.go","internal/service/review_publication_sweep.go","internal/service/review_publication_sweep_test.go","internal/service/review_publication_test.go","internal/service/review_publication_visibility.go","internal/service/review_source.go","internal/service/review_source_test.go","internal/service/ruling_completion.go","internal/service/ruling_delivery.go","internal/service/ruling_delivery_test.go","internal/service/ruling_observation.go","internal/service/ruling_sources.go","internal/service/ruling_sources_test.go","internal/service/standing_recovery.go","internal/service/supervisor_isolation.go","internal/service/work_ledger.go","internal/service/work_ledger_config.go","internal/service/work_ledger_config_test.go","internal/service/work_ledger_read.go","internal/service/work_ledger_rule.go","internal/service/work_ledger_socket_test.go","internal/workledger/admission.go","internal/workledger/admission_test.go","internal/workledger/command.go","internal/workledger/command_guard_test.go","internal/workledger/command_test.go","internal/workledger/git_store.go","internal/workledger/git_store_files.go","internal/workledger/git_store_files_other.go","internal/workledger/git_store_test.go","internal/workledger/git_transaction_test.go","internal/workledger/message_process_test.go","internal/workledger/message_record.go","internal/workledger/message_record_test.go","internal/workledger/message_replay_test.go","internal/workledger/mixed_append.go","internal/workledger/mixed_append_test.go","internal/workledger/mixed_history_test.go","internal/workledger/query.go","internal/workledger/query_test.go","internal/workledger/read_audit.go","internal/workledger/read_audit_test.go","internal/workledger/record.go","internal/workledger/record_reader.go","internal/workledger/record_reader_test.go","internal/workledger/record_test.go","internal/workledger/reference_closure.go","internal/workledger/reference_closure_test.go","internal/workledger/ruling_admission.go","internal/workledger/ruling_answer_origin.go","internal/workledger/ruling_answer_origin_test.go","internal/workledger/ruling_append.go","internal/workledger/ruling_append_test.go","internal/workledger/ruling_closure.go","internal/workledger/ruling_closure_test.go","internal/workledger/ruling_history.go","internal/workledger/ruling_history_test.go","internal/workledger/ruling_intent.go","internal/workledger/ruling_intent_test.go","internal/workledger/ruling_number.go","internal/workledger/ruling_number_test.go","internal/workledger/ruling_origin.go","internal/workledger/ruling_origin_test.go","internal/workledger/ruling_pending.go","internal/workledger/ruling_pending_test.go","internal/workledger/ruling_process_test.go","internal/workledger/ruling_record.go","internal/workledger/ruling_record_test.go","internal/workledger/ruling_request.go","internal/workledger/ruling_request_identity.go","internal/workledger/ruling_request_test.go","internal/workledger/say_command.go","internal/workledger/say_command_test.go","internal/workledger/transaction_identity.go","internal/workledger/transaction_identity_test.go","internal/workledger/wire_query.go","internal/workledger/wire_query_test.go"],"pr_draft":true,"version":"3.18.1","title":"Prepare durable worker custody, reviews, and work history (#717/#719)","message":"Prepare durable worker custody, reviews, and work history (#717/#719)","timestamp":0,"sender":"matorclawson","author_email":""}
````

## source-delta.patch

````
diff --git a/internal/inferenceadapter/adapter.go b/internal/inferenceadapter/adapter.go
index 1d5b9464..294d5770 100644
--- a/internal/inferenceadapter/adapter.go
+++ b/internal/inferenceadapter/adapter.go
@@ -92,6 +92,10 @@ func (a *Adapter) Close() { a.client.CloseIdleConnections() }
 type Result struct {
 	Content      string
 	OutputTokens int
+	// Optional provider-reported counts. Nil is unknown, distinct from an
+	// explicit zero and from the worker's independently measured prompt count.
+	InputTokens  *int `json:",omitempty"`
+	TotalTokens  *int `json:",omitempty"`
 	FinishReason string
 	// Private generation custody only; never part of a selected evidence map.
 	Reasoning string `json:",omitempty"`
diff --git a/internal/inferenceadapter/response.go b/internal/inferenceadapter/response.go
index 1a8b35f0..42e94665 100644
--- a/internal/inferenceadapter/response.go
+++ b/internal/inferenceadapter/response.go
@@ -6,8 +6,8 @@ import (
 )
 
 // decodeResponse validates every object on the consumed path with exact names,
-// duplicate detection and required fields. Only the listed optional telemetry
-// envelopes are accepted; their JSON values are discarded without interpretation.
+// duplicate detection and required fields. Optional input/total token counts
+// retain explicit absence. Other listed telemetry envelopes remain opaque.
 // In particular, token counts hidden inside telemetry cannot replace usage's
 // required completion_tokens. Unknown fields fail closed at consumed objects.
 func decodeResponse(raw []byte, limit int, credential string) (Result, error) {
@@ -52,7 +52,22 @@ func decodeEvidenceResponse(raw []byte, limit int, credential string, reasoningE
 		tokens < 1 || tokens > limit {
 		return Result{}, ErrBackend
 	}
+	var inputTokens, totalTokens *int
+	for name, target := range map[string]**int{"prompt_tokens": &inputTokens, "total_tokens": &totalTokens} {
+		if raw, present := usage[name]; present {
+			var count int
+			if !integer(raw, &count) || count < 0 {
+				return Result{}, ErrBackend
+			}
+			*target = &count
+		}
+	}
+	// Subtraction avoids overflowing when checking a provider-supplied sum.
+	// Total-only telemetry does not manufacture a measured/reported input count.
+	if totalTokens != nil && (*totalTokens < tokens || (inputTokens != nil && *totalTokens-tokens != *inputTokens)) {
+		return Result{}, ErrBackend
+	}
 	// Preserve nonempty content byte-for-byte, including surrounding whitespace.
 	// Empty/whitespace-only content is a refusal, not an ordinary successful result.
-	return Result{Content: content, OutputTokens: tokens, FinishReason: finish, Reasoning: reasoning}, nil
+	return Result{Content: content, OutputTokens: tokens, InputTokens: inputTokens, TotalTokens: totalTokens, FinishReason: finish, Reasoning: reasoning}, nil
 }
diff --git a/internal/inferenceadapter/response_test.go b/internal/inferenceadapter/response_test.go
index 7174259e..a0fbc669 100644
--- a/internal/inferenceadapter/response_test.go
+++ b/internal/inferenceadapter/response_test.go
@@ -75,14 +75,32 @@ func TestResponseConsumedFieldsAreExactAndPresent(t *testing.T) {
 func TestResponsePermittedTelemetryCannotChangeResult(t *testing.T) {
 	for _, finish := range []string{"stop", "length"} {
 		t.Run(finish, func(t *testing.T) {
-			// Optional telemetry is opaque and discarded, including embedded names
-			// that resemble consumed fields. Only usage's exact count is consumed.
+			// Nested telemetry cannot override the exact top-level usage counts.
 			response := `{"id":"test","object":"chat.completion","created":1,"model":"candidate","system_fingerprint":"pin","timings":{"completion_tokens":2000},"choices":[{"index":0,"logprobs":null,"message":{"role":"assistant","content":"  evidence\n"},"finish_reason":"` + finish + `"}],"usage":{"completion_tokens":1,"prompt_tokens":36,"total_tokens":37,"prompt_tokens_details":{"cached_tokens":0},"completion_tokens_details":{"reasoning_tokens":0}}}`
 			a, _ := fixture(t, func(w http.ResponseWriter, _ *http.Request) { io.WriteString(w, response) })
 			r, err := a.Generate(context.Background(), []byte(validInput), 16)
-			if err != nil || r.Content != "  evidence\n" || r.OutputTokens != 1 || r.FinishReason != finish {
+			if err != nil || r.Content != "  evidence\n" || r.OutputTokens != 1 || r.FinishReason != finish || r.InputTokens == nil || *r.InputTokens != 36 || r.TotalTokens == nil || *r.TotalTokens != 37 {
 				t.Fatal(r, err)
 			}
 		})
 	}
 }
+
+func TestResponseUsagePreservesMissingAndExplicitCounts(t *testing.T) {
+	for _, counts := range []string{"", `,"prompt_tokens":0`, `,"total_tokens":10`, `,"prompt_tokens":9,"total_tokens":10`} {
+		response := strings.Replace(validResponse, `"completion_tokens":1`, `"completion_tokens":1`+counts, 1)
+		result, err := decodeResponse([]byte(response), 16, "secret")
+		if err != nil {
+			t.Fatal(err)
+		}
+		if (result.InputTokens != nil) != strings.Contains(counts, "prompt_tokens") || (result.TotalTokens != nil) != strings.Contains(counts, "total_tokens") {
+			t.Fatal("missing usage became an inferred count", result)
+		}
+		if counts == `,"prompt_tokens":0` && *result.InputTokens != 0 {
+			t.Fatal("explicit zero lost")
+		}
+	}
+	for _, counts := range []string{`,"prompt_tokens":null`, `,"prompt_tokens":-1`, `,"prompt_tokens":1.5`, `,"prompt_tokens":"2"`, `,"total_tokens":0`, `,"total_tokens":null`, `,"prompt_tokens":9,"total_tokens":9`, `,"prompt_tokens":9,"prompt_tokens":0`, `,"Prompt_Tokens":9`, `,"total_tokens":99999999999999999999999999`} {
+		assertResponseRefused(t, strings.Replace(validResponse, `"completion_tokens":1`, `"completion_tokens":1`+counts, 1))
+	}
+}
diff --git a/internal/lifecycle/evidence_generation.go b/internal/lifecycle/evidence_generation.go
index e6b2b3ce..b7a67a38 100644
--- a/internal/lifecycle/evidence_generation.go
+++ b/internal/lifecycle/evidence_generation.go
@@ -77,6 +77,9 @@ func (w *EvidenceWorker) authorizeGeneration(j EvidenceJob) error {
 }
 
 type evidenceGenerationRecord struct {
+	SchemaVersion      int                      `json:"schema_version,omitempty"`
+	RequestSHA256      string                   `json:"request_sha256,omitempty"`
+	ProfileSHA256      string                   `json:"profile_sha256,omitempty"`
 	Ordinal            int                      `json:"ordinal"`
 	Phase              string                   `json:"phase"`
 	StartedAt          time.Time                `json:"started_at"`
@@ -136,7 +139,8 @@ func runRetainedGenerationsWithAdmission(ctx context.Context, request []byte, di
 			phase = "warm-after-prior-generation"
 		}
 		var start time.Time
-		record := evidenceGenerationRecord{Ordinal: ordinal, Phase: phase, OutputLimit: profile.outputTokenLimit()}
+		requestSum := sha256.Sum256(request)
+		record := evidenceGenerationRecord{SchemaVersion: 1, RequestSHA256: hex.EncodeToString(requestSum[:]), ProfileSHA256: profile.Digest(), Ordinal: ordinal, Phase: phase, OutputLimit: profile.outputTokenLimit()}
 		name := fmt.Sprintf("generation-%02d", ordinal)
 		commits := 0
 		var intentErr error
diff --git a/internal/lifecycle/evidence_usage.go b/internal/lifecycle/evidence_usage.go
new file mode 100644
index 00000000..d01397c0
--- /dev/null
+++ b/internal/lifecycle/evidence_usage.go
@@ -0,0 +1,44 @@
+package lifecycle
+
+import (
+	"crypto/sha256"
+	"encoding/hex"
+	"encoding/json"
+	"path/filepath"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
+)
+
+// This is a measured input count from the owned pinned engine, not provider
+// billing telemetry or a settlement receipt. It never authorizes a refund.
+type evidencePromptMeasurement struct {
+	SchemaVersion int                      `json:"schema_version"`
+	JobID         string                   `json:"job_id"`
+	GrantID       string                   `json:"grant_id"`
+	AttemptID     string                   `json:"attempt_id"`
+	InputSHA256   string                   `json:"input_sha256"`
+	RequestSHA256 string                   `json:"request_sha256"`
+	ProfileSHA256 string                   `json:"profile_sha256"`
+	Engine        processidentity.Identity `json:"engine"`
+	MeasuredAt    time.Time                `json:"measured_at"`
+	Tokens        int                      `json:"tokens"`
+	Limit         int                      `json:"limit"`
+	OutputLimit   int                      `json:"output_limit"`
+}
+
+// The worker calls this only after authenticated template/token measurement.
+// Recheck the exact retained incarnation before making the measurement durable.
+// Exclusive publication prevents a later count from replacing old evidence.
+func retainEvidencePromptMeasurement(dir string, job EvidenceJob, profile EvidenceProfile, request []byte, count int) error {
+	if !validEvidenceJobID(job.ID) || job.AccountingClosed || job.Ownership == nil || job.Ownership.Engine == nil || job.Execution == nil || job.Execution.ProfileSHA256 != profile.Digest() || !validEvidenceDigest(job.RequestSHA256) || count < 1 || count > 6144 || len(request) == 0 || processidentity.Verify(*job.Ownership.Engine) != nil {
+		return ErrEvidenceAuthority
+	}
+	sum := sha256.Sum256(request)
+	record := evidencePromptMeasurement{SchemaVersion: 1, JobID: job.ID, GrantID: job.Ownership.GrantID, AttemptID: job.Ownership.AttemptID, InputSHA256: job.RequestSHA256, RequestSHA256: hex.EncodeToString(sum[:]), ProfileSHA256: job.Execution.ProfileSHA256, Engine: *job.Ownership.Engine, MeasuredAt: time.Now().UTC(), Tokens: count, Limit: 6144, OutputLimit: profile.outputTokenLimit()}
+	raw, err := json.Marshal(record)
+	if err != nil {
+		return err
+	}
+	return writeEvidenceGenerationIntent(filepath.Join(dir, "prompt-budget.json"), raw)
+}
diff --git a/internal/lifecycle/evidence_usage_test.go b/internal/lifecycle/evidence_usage_test.go
new file mode 100644
index 00000000..da7232dd
--- /dev/null
+++ b/internal/lifecycle/evidence_usage_test.go
@@ -0,0 +1,55 @@
+package lifecycle
+
+import (
+	"bytes"
+	"crypto/sha256"
+	"encoding/json"
+	"fmt"
+	"os"
+	"path/filepath"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
+)
+
+func TestEvidencePromptMeasurementPreservesExactAttemptAndRefusesReplacement(t *testing.T) {
+	child := ownedChild(t)
+	identity, err := processidentity.Observe(child.Process.Pid)
+	if err != nil {
+		t.Fatal(err)
+	}
+	profile := EvidenceProfile{OutputTokens: 512}
+	job := ownedJob("measured-job")
+	job.Execution = &EvidenceExecution{ProfileSHA256: profile.Digest()}
+	job.Ownership = &EvidenceOwnership{GrantID: "grant-one", AttemptID: "attempt-one", Engine: &identity}
+	dir := t.TempDir()
+	wire := []byte("exact admitted request bytes")
+	if err := retainEvidencePromptMeasurement(dir, job, profile, wire, 123); err != nil {
+		t.Fatal(err)
+	}
+	path := filepath.Join(dir, "prompt-budget.json")
+	before, err := os.ReadFile(path)
+	if err != nil {
+		t.Fatal(err)
+	}
+	var record evidencePromptMeasurement
+	if json.Unmarshal(before, &record) != nil || record.JobID != job.ID || record.AttemptID != job.Ownership.AttemptID || record.GrantID != job.Ownership.GrantID || record.Engine != identity || record.Tokens != 123 || record.InputSHA256 != job.RequestSHA256 || record.RequestSHA256 != fmt.Sprintf("%x", sha256.Sum256(wire)) || record.ProfileSHA256 != profile.Digest() || record.MeasuredAt.IsZero() {
+		t.Fatal("measurement attribution lost", record)
+	}
+	for _, count := range []int{123, 124, 0, 6145} {
+		if err := retainEvidencePromptMeasurement(dir, job, profile, wire, count); err == nil {
+			t.Fatal("retained measurement replaced", count)
+		}
+	}
+	after, err := os.ReadFile(path)
+	if err != nil || !bytes.Equal(before, after) {
+		t.Fatal("refusal changed measurement", err)
+	}
+	if err := child.Process.Kill(); err != nil {
+		t.Fatal(err)
+	}
+	_ = child.Wait()
+	if err := retainEvidencePromptMeasurement(t.TempDir(), job, profile, wire, 123); err == nil {
+		t.Fatal("absent incarnation produced measurement")
+	}
+}
diff --git a/internal/lifecycle/evidence_worker.go b/internal/lifecycle/evidence_worker.go
index 43811bd2..aaa98999 100644
--- a/internal/lifecycle/evidence_worker.go
+++ b/internal/lifecycle/evidence_worker.go
@@ -375,7 +375,7 @@ func (w *EvidenceWorker) execute(parent context.Context, j EvidenceJob) (resultE
 		}
 		count, err := adapter.PromptTokens(ctx, request, 6144)
 		if err == nil {
-			if err := atomicJSON(filepath.Join(dir, "prompt-budget.json"), map[string]int{"tokens": count, "limit": 6144, "output_limit": w.Profile.outputTokenLimit()}); err != nil {
+			if err := retainEvidencePromptMeasurement(dir, jobs[j.ID], w.Profile, request, count); err != nil {
 				return err
 			}
 			break
diff --git a/internal/lifecycle/review_generation_test.go b/internal/lifecycle/review_generation_test.go
index 74e2afa0..77e44829 100644
--- a/internal/lifecycle/review_generation_test.go
+++ b/internal/lifecycle/review_generation_test.go
@@ -8,6 +8,7 @@ import (
 	"fmt"
 	"os"
 	"path/filepath"
+	"reflect"
 	"strings"
 	"testing"
 
@@ -41,6 +42,10 @@ func TestReviewGenerationRetainsRejectedOutputAndNeverReplaysIntent(t *testing.T
 				generationErr = inferenceadapter.ErrBackend
 				errorWant = generationErr
 			}
+			if mode != "transport-failure" {
+				inputTokens, totalTokens := 29, 130
+				generated.InputTokens, generated.TotalTokens = &inputTokens, &totalTokens
+			}
 			dir := t.TempDir()
 			digest, _ := input.Digest()
 			calls := 0
@@ -67,11 +72,24 @@ func TestReviewGenerationRetainsRejectedOutputAndNeverReplaysIntent(t *testing.T
 			if err := json.Unmarshal(data, &retained); err != nil {
 				t.Fatal(err)
 			}
+			profile := EvidenceProfile{ReviewModelID: input.Input.ModelID, OutputTokens: 512}
+			wire, err := reviewartifact.BuildWithOutputLimit(input, profile.outputTokenLimit())
+			if err != nil {
+				t.Fatal(err)
+			}
+			intentBytes, err := os.ReadFile(filepath.Join(dir, "generation-01-intent.json"))
+			if err != nil {
+				t.Fatal(err)
+			}
+			var intent evidenceGenerationRecord
+			if json.Unmarshal(intentBytes, &intent) != nil || retained.SchemaVersion != 1 || retained.RequestSHA256 != fmt.Sprintf("%x", sha256.Sum256(wire)) || retained.ProfileSHA256 != profile.Digest() || intent.RequestSHA256 != retained.RequestSHA256 || intent.ProfileSHA256 != retained.ProfileSHA256 || !intent.StartedAt.Equal(retained.StartedAt) {
+				t.Fatal("generation lost request/profile binding")
+			}
 			if mode == "transport-failure" {
 				if retained.Result != nil || retained.ResultSHA256 != "" {
 					t.Fatal("unknown transport response became observed zero usage", retained)
 				}
-			} else if retained.Result == nil || *retained.Result != generated || retained.ResultSHA256 == "" {
+			} else if retained.Result == nil || !reflect.DeepEqual(*retained.Result, generated) || retained.ResultSHA256 == "" {
 				t.Fatal("rejected generation evidence lost", retained)
 			}
 			if retained.StructurallyValid != (mode == "unable") {

````
