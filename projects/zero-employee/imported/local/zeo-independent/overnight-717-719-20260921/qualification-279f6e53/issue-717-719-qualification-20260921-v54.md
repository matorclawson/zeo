
## qualification-summary.md

````
# #717/#719 retained review usage qualification

Head279f6e53a9249fc408d4df6aa743e774839fa6a1, base9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b, PR https://github.com/rodriveracom/zero-employee/pull/138.

Full isolated zeoci PASSED 2026-09-22T07:45:35.100351Z–08:02:26.650183Z. Request6cece685fd5c27356ace7bc74ca55ccd0dfaafcfd4df310a86fdeec9106c623c; plan ci-review-279f6e53-v1 digeste510adfa711d9897b0000d8f45072e08eb8a2341442c5a355d75629e8c6f9b49. SourceSHA2568a8f1a848850ee9cd32aa9d3652dacc6db64745b8f1b62f99a69996b102b0d98; output28110bytes SHA25685cb6b53495dcc572bffc40844c37afcc1562b513d7b0ca059529706d8596fd2. Qualified CLI verified signature; retained source/output hashes and size matched.

New usage-reader/prompt/generation tests passed1.159s, budget/recovery1.912s, five automatic ruling-completion repetitions63.017s; source/queue/ledger/provider/socket suites, all13 race packages, six Darwin cross-compiles and full make verify GREEN passed. Lifecycle72.397s/service94.379s in full race. Candidate ran as nobody in admitted pinned zeoci. Cross-compilation does not qualify native macOS execution.

Preflight07:44:58Z: host9749616KiB/root1315200/docker23680720 above admitted floors; NTP synchronized/lima-guestagent lacked CAP_SYS_TIME/idle/all pins matched. Terminal archive retained-6cece685/guest.tar.gz SHAcf2b2f86c2c355cdb51d53a1c230527b9dc9920b1fd3ee2f7859a1cb81348786; archived source exact,outcome0,worker27530bytes exact signed-output suffix. Post08:03:57Z clock/capability/idle checks passed. Qualified retirement08:04:16.450707Z retained host evidence.

Receipt-bound PUBLISHED sha256:1c09e7e18902fb283cbbc8a56e657af88e78081d12897b9176d96a6934068b70; independent remote matched. Woodpecker86 RUNNING exacthead,pipeline1002/workflow205/agent4,clone997SUCCESS/fullgate998RUNNING,authenticatedHTTP200; GitHubpending/noAppcheck. https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/86/1. This is not terminal provider success.

Explicit user delegation covers existing-zeoci qualification and receipt-bound publication including fixes. Both issues remain incomplete. The reader preserves attributed historical usage after actor revocation without changing accounting. Authenticated usage-only settlement, correction lineage, whole-job time, pricing/panels/retry integration and broader production observer/queue/worker, ledger/mirror/distillation/retention and native/recovery/operator acceptance remain. No merge, activation, controller retry, credential/ruleset, owner, act9, DuckTyper or new-venue act occurred. Original operator checkout untouched.

````

## implementation-notes.md

````
# Retained review usage after operational recovery

Candidate279f6e53a9249fc408d4df6aa743e774839fa6a1. Full isolated qualification PASSED 2026-09-22T07:45:35.100351Z–08:02:26.650183Z. Qualified signed receipt/source/output/archive verified; guest retired preserving evidence.

Store.ReviewUsage(jobID,profile) is an internal trusted runtime read without an actor route or accounting effect. It requires an operationally closed review job, an absent registered engine, protected grant/job/profile/source agreement, explicit review budget and a single-call profile. It reads historical source admission through organization.ReadReviewRequest. Revoked actor grants remain historical evidence; the live execution ReviewInput checks were not weakened.

The reader opens only request.json, prompt-budget.json, generation-01-intent.json and generation-01-result.json. Private directory/file checks require0700/0600,currentuid,regular single-link files,bounded sizes,no symlinks and canonical compact JSON. It does not enumerate execution files or open backend-key. Rebuilt historical request bytes must match retained wire bytes.

Measurement job/grant/attempt/input/request/profile/engine/count/limits/time bind to the frozen job. Both generation records require that exact measurement digest, request/profile/output policy, ordinal1, phase and matching start time. Intent cannot contain result/finish/failure fields. Result timestamps, elapsed sign, content hash and optional token count consistency are checked. Legacy unbound records refuse.

ReviewUsageObservation retains job revision, provenance hashes, observed time, measured prompt, optional provider input/output/total counts and generation-only elapsed nanoseconds. Transport failure leaves provider counts nil; explicit zero remains explicit. Transport-valid invalid/truncated findings can still have usage. Counts do not imply monetary cost, whole-job duration, settlement authority or refund.

TestReviewUsageSurvivesActorRevocationWithoutSettling uses a real historical source/protected grant, owned child, mocked generation and a seeded launched snapshot with real accounting operations. It kills/joins the child, performs real independent recovery and reads usage after actor revocation. Live/open jobs refuse, ReviewInput still refuses revoked execution, repeat observations match and the entire accounting aggregate is unchanged. Cases cover transport unknown, absent counts, explicit zero, mismatched measurement, legacy unbound record, request/profile/start/finish/elapsed/hash/count contradictions, duplicate JSON, symlink/hardlink/public file. This fixture isolates reader/recovery behavior; it is not native backend or production admission qualification.

Focused usage/prompt/generation tests passed1.159s; budget/recovery1.912s; five socket ruling completion repetitions63.017s; ledger/provider/socket checks passed. All13 race packages passed, including lifecycle72.397s and service94.379s. Six Darwin cross-compiles and full make verify GREEN passed. Cross-compilation is not native execution.

Both #717/#719 remain incomplete. Next is the separately authorized usage-only journal writer, preserving closed job/outbox and historical admission with exact replay and correction lineage. Whole-job time, pricing, panels/synthesis/retry costs and production observer/queue/worker integration remain. Ledger/mirror/distillation/retention and native/recovery/operator acceptance remain. No merge, activation, controller retry or reserved operator act occurred. Original operator checkout untouched.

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
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run \"TestEvidencePromptMeasurement|TestReviewGenerationRetains|TestReviewGenerationBindsExactPromptMeasurement|TestReviewUsage\" -count=1; go test -race ./internal/lifecycle -run \"TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure\" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run \"TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission\" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./internal/service -run TestReviewSource -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run \"TestPreparedTransaction|TestRuling|TestTransactionIdentity\" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run \"TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket\" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-279f6e53-v1",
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
{"schema":"zeo.ci-request/v1","id":"6cece685fd5c27356ace7bc74ca55ccd0dfaafcfd4df310a86fdeec9106c623c","plan_id":"ci-review-279f6e53-v1","plan_digest":"e510adfa711d9897b0000d8f45072e08eb8a2341442c5a355d75629e8c6f9b49","repository":"rodriveracom/zero-employee","head_sha":"279f6e53a9249fc408d4df6aa743e774839fa6a1","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"8a8f1a848850ee9cd32aa9d3652dacc6db64745b8f1b62f99a69996b102b0d98","generation":"reviewusagereader1","created_at":"2026-09-22T07:45:24.232908Z"}

````

## preflight.txt

````
Tue Sep 22 07:44:58 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1K-blocks     Used Available Use% Mounted on
/dev/root       19221248 17889664   1315200  94% /
/dev/vdb1       40971488 15177336  23680720  40% /var/lib/docker
576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6  /home/rodbot.guest/.local/bin/woodpecker-cli
sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a

````

## host-capacity.txt

````
Filesystem   1024-blocks      Used Available Capacity iused    ifree %iused  Mounted on
/dev/disk3s5   482797652 449428620   9749616    98% 4001262 97496160    4%   /System/Volumes/Data

````

## receipt.json

````
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"6cece685fd5c27356ace7bc74ca55ccd0dfaafcfd4df310a86fdeec9106c623c","plan_id":"ci-review-279f6e53-v1","plan_digest":"e510adfa711d9897b0000d8f45072e08eb8a2341442c5a355d75629e8c6f9b49","repository":"rodriveracom/zero-employee","head_sha":"279f6e53a9249fc408d4df6aa743e774839fa6a1","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"8a8f1a848850ee9cd32aa9d3652dacc6db64745b8f1b62f99a69996b102b0d98","generation":"reviewusagereader1","created_at":"2026-09-22T07:45:24.232908Z"},"plan_digest":"e510adfa711d9897b0000d8f45072e08eb8a2341442c5a355d75629e8c6f9b49","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-22T07:45:35.100351Z","completed_at":"2026-09-22T08:02:26.650183Z","log_digest":"85cb6b53495dcc572bffc40844c37afcc1562b513d7b0ca059529706d8596fd2","log_bytes":28110,"signature":"8Wd2rHvuaZ4gnVMwl9VOS9HKbffILFjoXGxolFYCoy/rXnPtY7dL2XTRoh7IDCwghxYA2vY/Dvd5twokkdZXBA=="}

````

## output.log

````
Note: switching to '279f6e53a9249fc408d4df6aa743e774839fa6a1'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "279f6e53a9249fc408d4df6aa743e774839fa6a1"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run "TestEvidencePromptMeasurement|TestReviewGenerationRetains|TestReviewGenerationBindsExactPromptMeasurement|TestReviewUsage" -count=1; go test -race ./internal/lifecycle -run "TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run "TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./internal/service -run TestReviewSource -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:22s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.055s
[verification:L10:22s] go: downloading modernc.org/sqlite v1.57.0
[verification:L11:22s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L12:24s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L13:35s] go: downloading github.com/google/uuid v1.6.0
[verification:L14:116s] go: downloading modernc.org/libc v1.74.4
[verification:L15:120s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L16:120s] go: downloading modernc.org/mathutil v1.7.1
[verification:L17:120s] go: downloading modernc.org/memory v1.11.0
[verification:L18:121s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L19:136s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.159s
[verification:L20:138s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.912s
[verification:L21:139s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.010s
[verification:L22:149s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	8.240s
[verification:L23:154s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	4.564s
[verification:L24:155s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	1.162s
[verification:L25:157s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.262s
[verification:L26:164s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	1.363s
[verification:L27:228s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	63.017s
[verification:L28:272s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	43.677s
[verification:L29:272s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L30:272s] go: downloading golang.org/x/text v0.14.0
[verification:L31:278s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.322s
[verification:L32:297s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	18.835s
[verification:L33:340s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	42.926s
[verification:L34:342s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.239s
[verification:L35:344s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.368s
[verification:L36:394s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	49.906s
[verification:L37:396s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.026s
[verification:L38:396s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.347s
[verification:L39:473s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	76.950s
[verification:L40:473s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.100s
[verification:L41:473s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.383s
[verification:L42:473s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.033s
[verification:L43:473s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.331s
[verification:L44:473s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.821s
[verification:L45:473s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.038s
[verification:L46:475s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	49.799s
[verification:L47:546s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	72.397s
[verification:L48:546s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.096s
[verification:L49:571s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	94.379s
[verification:L50:581s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L51:596s] project registry valid
[verification:L52:596s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L53:596s]   zeo-app: PLANNED (verify-app)
[verification:L54:596s] [34mRunning Go Unit 1 gate...(B[m
[verification:L55:642s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.285s
[verification:L56:642s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.010s
[verification:L57:642s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.021s
[verification:L58:642s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.020s
[verification:L59:642s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L60:642s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L61:642s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L62:642s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.054s
[verification:L63:642s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L64:642s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.018s
[verification:L65:642s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L66:642s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.015s
[verification:L67:642s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L68:642s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.333s
[verification:L69:642s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.333s
[verification:L70:642s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.123s
[verification:L71:642s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.590s
[verification:L72:642s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.036s
[verification:L73:642s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.118s
[verification:L74:642s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.036s
[verification:L75:643s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.330s
[verification:L76:648s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.719s
[verification:L77:648s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.008s
[verification:L78:648s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.011s
[verification:L79:648s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.608s
[verification:L80:648s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L81:686s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	38.418s
[verification:L82:686s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	2.955s
[verification:L83:686s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.041s
[verification:L84:686s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.006s
[verification:L85:686s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.028s
[verification:L86:686s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.123s
[verification:L87:686s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.684s
[verification:L88:686s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.239s
[verification:L89:686s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	11.020s
[verification:L90:687s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.584s
[verification:L91:687s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.042s
[verification:L92:688s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.013s
[verification:L93:689s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.014s
[verification:L94:692s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	3.008s
[verification:L95:692s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.021s
[verification:L96:692s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.104s
[verification:L97:692s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.005s
[verification:L98:753s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	61.507s
[verification:L99:753s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.595s
[verification:L100:753s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.026s
[verification:L101:753s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.284s
[verification:L102:753s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.005s
[verification:L103:753s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	46.046s
[verification:L104:878s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	124.288s
[verification:L105:878s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.963s
[verification:L106:878s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.635s
[verification:L107:878s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.239s
[verification:L108:878s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.936s
[verification:L109:878s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.096s
[verification:L110:878s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	48.681s
[verification:L111:878s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.016s
[verification:L112:878s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.395s
[verification:L113:878s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.020s
[verification:L114:878s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.030s
[verification:L115:878s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.092s
[verification:L116:878s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.061s
[verification:L117:878s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.007s
[verification:L118:878s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.016s
[verification:L119:878s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L120:878s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.008s
[verification:L121:878s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.521s
[verification:L122:878s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.005s
[verification:L123:878s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.657s
[verification:L124:878s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.081s
[verification:L125:878s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.209s
[verification:L126:878s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.041s
[verification:L127:878s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.402s
[verification:L128:878s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.369s
[verification:L129:878s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.142s
[verification:L130:937s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	71.161s
[verification:L131:937s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.118s
[verification:L132:937s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.801s
[verification:L133:937s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.023s
[verification:L134:937s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.807s
[verification:L135:937s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.076s
[verification:L136:937s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.098s
[verification:L137:937s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	18.045s
[verification:L138:937s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.474s
[verification:L139:938s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.243s
[verification:L140:1009s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	72.206s
[verification:L141:1009s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.184s
[verification:L142:1009s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.881s
[verification:L143:1009s] [32m=== make verify-go GREEN ===(B[m
[verification:L144:1009s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L145:1009s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L146:1009s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L147:1009s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L148:1009s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L149:1009s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L150:1009s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L151:1009s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L152:1009s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L153:1009s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L154:1009s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L155:1009s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L156:1009s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L157:1009s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L158:1009s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L159:1009s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L160:1009s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L161:1009s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L162:1009s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L163:1009s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L164:1009s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L165:1009s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:371: process-handle signal; verify test owns the child
[verification:L166:1009s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:377: process-handle signal; verify test owns the child
[verification:L167:1009s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_usage_test.go:52: process-handle signal; verify test owns the child
[verification:L168:1009s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L169:1009s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L170:1009s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L171:1009s] ADVISORY /woodpecker/src/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
[verification:L172:1009s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L173:1009s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L174:1009s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L175:1009s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L176:1009s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L177:1009s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L178:1009s] ADVISORY /woodpecker/src/internal/lifecycle/review_usage_test.go:87: process-handle signal; verify test owns the child
[verification:L179:1009s] ADVISORY /woodpecker/src/internal/organization/ruling_finalization_process_test.go:132: self-scoped signal; verify child-test guard
[verification:L180:1009s] ADVISORY /woodpecker/src/internal/organization/ruling_observation_process_test.go:185: self-scoped signal; verify child-test guard
[verification:L181:1009s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L182:1009s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L183:1009s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L184:1009s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
[verification:L185:1009s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L186:1009s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L187:1009s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L188:1009s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L189:1009s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L190:1009s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L191:1009s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L192:1009s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L193:1009s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L194:1009s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L195:1009s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L196:1009s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L197:1009s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L198:1009s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L199:1009s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L200:1009s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L201:1009s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L202:1009s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L203:1009s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L204:1009s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L205:1009s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L206:1009s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L207:1009s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L208:1009s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L209:1009s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L210:1009s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L211:1009s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L212:1009s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L213:1009s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L214:1009s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L215:1009s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L216:1009s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L217:1010s] 
[verification:L218:1010s] [32m=== make verify GREEN (registry + active projects) ===(B[m


````

## archive.sha256

````
cf2b2f86c2c355cdb51d53a1c230527b9dc9920b1fd3ee2f7859a1cb81348786  /Volumes/AIPEMedia1/zeo-independent/overnight-717-719-20260921/retained-6cece685/guest.tar.gz

````

## post-clock.txt

````
Tue Sep 22 08:03:57 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1K-blocks     Used Available Use% Mounted on
/dev/root       19221248 17971872   1232992  94% /
/dev/vdb1       40971488 15177348  23680708  40% /var/lib/docker

````

## retirement.json

````
{"request_id":"6cece685fd5c27356ace7bc74ca55ccd0dfaafcfd4df310a86fdeec9106c623c","receipt_digest":"1c09e7e18902fb283cbbc8a56e657af88e78081d12897b9176d96a6934068b70","retired_at":"2026-09-22T08:04:16.450707Z","retirement_helper":{"binary":"/home/rodbot.guest/.local/lib/zeo-ci-guest/7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455/zeo-ci-guest","sha256":"7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455"}}

````

## publication.json

````
{"receipt_digest":"sha256:1c09e7e18902fb283cbbc8a56e657af88e78081d12897b9176d96a6934068b70","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"6cece685fd5c27356ace7bc74ca55ccd0dfaafcfd4df310a86fdeec9106c623c","sha":"279f6e53a9249fc408d4df6aa743e774839fa6a1","state":"PUBLISHED"}

````

## remote-ref.json

````
{"ref":"refs/heads/principal/ci-review-reliability-20260921","node_id":"REF_kwDOTyiKvdoAM3JlZnMvaGVhZHMvcHJpbmNpcGFsL2NpLXJldmlldy1yZWxpYWJpbGl0eS0yMDI2MDkyMQ","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/ci-review-reliability-20260921","object":{"sha":"279f6e53a9249fc408d4df6aa743e774839fa6a1","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/279f6e53a9249fc408d4df6aa743e774839fa6a1"}}
````

## github-status.json

````
{"state":"pending","statuses":[{"url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/279f6e53a9249fc408d4df6aa743e774839fa6a1","avatar_url":"https://avatars.githubusercontent.com/oa/3856991?v=4","id":54647250063,"node_id":"SC_kwDOTyiKvc8AAAAMuTrcjw","state":"pending","description":"Pipeline is running","target_url":"https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/86/1","context":"ci/woodpecker/pr/runtime-go-v1","created_at":"2026-09-22T08:04:57Z","updated_at":"2026-09-22T08:04:57Z"}],"sha":"279f6e53a9249fc408d4df6aa743e774839fa6a1","total_count":1,"repository":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments"},"commit_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/279f6e53a9249fc408d4df6aa743e774839fa6a1","url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/279f6e53a9249fc408d4df6aa743e774839fa6a1/status"}
````

## github-check-runs.json

````
{"total_count":0,"check_runs":[]}
````

## woodpecker-86-latest.json

````
{"id":1002,"number":86,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"running","errors":null,"created":1790064294,"updated":1790064296,"started":1790064296,"finished":0,"deploy_to":"","deploy_task":"","commit":"279f6e53a9249fc408d4df6aa743e774839fa6a1","branch":"main","rerun_count":0,"ref":"refs/pull/138/merge","refspec":"principal/ci-review-reliability-20260921:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/138","reviewed_by":"","reviewed":0,"workflows":[{"id":205,"pipeline_id":1002,"pid":1,"name":"runtime-go-v1","state":"running","started":1790064296,"agent_id":4,"children":[{"id":997,"uuid":"01M342AZG3CQYNM1VW3K30B3XW","pipeline_id":1002,"pid":2,"ppid":1,"name":"git","state":"success","exit_code":0,"started":1790064298,"finished":1790064305,"type":"clone"},{"id":998,"uuid":"01M342AZG3CQYNM1VW3KKNADBP","pipeline_id":1002,"pid":3,"ppid":1,"name":"runtime-full-go-gate","state":"running","exit_code":0,"started":1790064305,"type":"commands"}]}],"changed_files":[".release/ci-review-reliability-717-719.md","Makefile","app/Operator/OperatorRuntimeObservation.swift","app/Operator/OperatorRuntimeStatusView.swift","app/Operator/OperatorWorkspaceViews.swift","app/OperatorTests/OperatorClientTests.swift","cmd/zeo/ci_local.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","cmd/zeo/delivery_policy.go","cmd/zeo/main.go","cmd/zeo/work_ledger_flags_test.go","contracts/organization_attempt.schema.json","contracts/organization_review_test.go","contracts/organization_work_packet.schema.json","contracts/ruling_admission_test.go","contracts/work_ledger_test.go","docs/ci-review-reliability-20260921.md","docs/operator-review-reconciliation-719.md","docs/work-ledger-runtime.md","docs/worker-custody-recovery-717.md","internal/authorityjson/decode.go","internal/authorityjson/decode_test.go","internal/contextledger/integrity_test.go","internal/contextledger/ledger.go","internal/contextledger/storage.go","internal/corpus/lint.go","internal/corpus/relations.go","internal/corpus/relations_revision_test.go","internal/delivery/authority_store.go","internal/delivery/authority_store_test.go","internal/delivery/github_client.go","internal/delivery/lifecycle_diagnostic.go","internal/delivery/local_ci.go","internal/delivery/local_ci_test.go","internal/delivery/provider_diagnostic_test.go","internal/delivery/review_budget_directory_test.go","internal/delivery/review_github.go","internal/delivery/review_github_comment.go","internal/delivery/review_github_comment_test.go","internal/delivery/review_github_credentials.go","internal/delivery/review_github_credentials_test.go","internal/delivery/review_github_lazy_test.go","internal/delivery/review_github_pagination.go","internal/delivery/review_github_pagination_test.go","internal/delivery/review_github_source.go","internal/delivery/review_github_source_test.go","internal/delivery/review_github_test.go","internal/delivery/review_github_transport.go","internal/delivery/review_github_transport_test.go","internal/delivery/review_publication.go","internal/delivery/review_publication_adapter_integration_test.go","internal/delivery/review_publication_budget.go","internal/delivery/review_publication_budget_inspect.go","internal/delivery/review_publication_budget_test.go","internal/delivery/review_publication_execution.go","internal/delivery/review_publication_execution_test.go","internal/delivery/review_publication_inspect.go","internal/delivery/review_publication_inspect_test.go","internal/delivery/review_publication_policy.go","internal/delivery/review_publication_policy_test.go","internal/delivery/review_publication_reconcile_test.go","internal/delivery/review_publication_render.go","internal/delivery/review_publication_render_test.go","internal/delivery/review_publication_test.go","internal/delivery/review_publisher_selection_test.go","internal/delivery/server_discovery_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_projection.go","internal/delivery/server_projection_pinned.go","internal/delivery/server_projection_test.go","internal/delivery/server_source.go","internal/delivery/server_source_report_test.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/inferenceadapter/adapter.go","internal/inferenceadapter/response.go","internal/inferenceadapter/response_test.go","internal/inferenceadapter/review.go","internal/inferenceadapter/review_test.go","internal/lifecycle/claude.go","internal/lifecycle/claude_test.go","internal/lifecycle/codex.go","internal/lifecycle/codex_test.go","internal/lifecycle/controller.go","internal/lifecycle/endpoint_state_fence_test.go","internal/lifecycle/evidence_assignment.go","internal/lifecycle/evidence_assignment_test.go","internal/lifecycle/evidence_capability_test.go","internal/lifecycle/evidence_delivery.go","internal/lifecycle/evidence_generation.go","internal/lifecycle/evidence_generation_admission_test.go","internal/lifecycle/evidence_map.go","internal/lifecycle/evidence_outcome.go","internal/lifecycle/evidence_outcome_test.go","internal/lifecycle/evidence_ownership.go","internal/lifecycle/evidence_request.go","internal/lifecycle/evidence_request_test.go","internal/lifecycle/evidence_resources.go","internal/lifecycle/evidence_schedule.go","internal/lifecycle/evidence_transaction.go","internal/lifecycle/evidence_transaction_test.go","internal/lifecycle/evidence_usage.go","internal/lifecycle/evidence_usage_test.go","internal/lifecycle/evidence_work.go","internal/lifecycle/evidence_worker.go","internal/lifecycle/exceptional_recovery.go","internal/lifecycle/exceptional_recovery_test.go","internal/lifecycle/peer_admission.go","internal/lifecycle/peer_admission_test.go","internal/lifecycle/provider_operations.go","internal/lifecycle/provider_operations_test.go","internal/lifecycle/provider_peer.go","internal/lifecycle/provider_peer_test.go","internal/lifecycle/provider_transition.go","internal/lifecycle/provider_transition_poll_test.go","internal/lifecycle/review_admission.go","internal/lifecycle/review_admission_test.go","internal/lifecycle/review_assignment.go","internal/lifecycle/review_assignment_test.go","internal/lifecycle/review_budget.go","internal/lifecycle/review_budget_test.go","internal/lifecycle/review_delivery.go","internal/lifecycle/review_delivery_test.go","internal/lifecycle/review_execution_binding.go","internal/lifecycle/review_execution_binding_test.go","internal/lifecycle/review_generation.go","internal/lifecycle/review_generation_admission.go","internal/lifecycle/review_generation_admission_test.go","internal/lifecycle/review_generation_test.go","internal/lifecycle/review_input.go","internal/lifecycle/review_input_test.go","internal/lifecycle/review_launch_test.go","internal/lifecycle/review_profile.go","internal/lifecycle/review_profile_test.go","internal/lifecycle/review_publication_material.go","internal/lifecycle/review_publication_source.go","internal/lifecycle/review_recovery_test.go","internal/lifecycle/review_result.go","internal/lifecycle/review_result_test.go","internal/lifecycle/review_selection.go","internal/lifecycle/review_selection_integration_test.go","internal/lifecycle/review_selection_test.go","internal/lifecycle/review_source_admission.go","internal/lifecycle/review_transaction_fence.go","internal/lifecycle/review_transaction_fence_test.go","internal/lifecycle/review_usage.go","internal/lifecycle/review_usage_test.go","internal/lifecycle/ruling_completion.go","internal/lifecycle/ruling_completion_test.go","internal/lifecycle/ruling_delivery.go","internal/lifecycle/ruling_delivery_test.go","internal/lifecycle/store.go","internal/localci/authority_decode_test.go","internal/localci/external_storage.go","internal/localci/model.go","internal/localci/runner.go","internal/localci/server_policy.go","internal/localci/server_range_test.go","internal/localci/storage_observation.go","internal/localci/storage_observation_test.go","internal/localci/store.go","internal/localci/worker_admission.go","internal/localci/worker_admission_custody.go","internal/localci/worker_admission_custody_test.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_control_root_test.go","internal/localci/worker_custodian.go","internal/localci/worker_custodian_test.go","internal/localci/worker_custody_identity.go","internal/localci/worker_custody_identity_test.go","internal/localci/worker_custody_lifetime_test.go","internal/localci/worker_custody_observation.go","internal/localci/worker_custody_observation_test.go","internal/localci/worker_custody_reservation_test.go","internal/localci/worker_drain_active.go","internal/localci/worker_drain_active_test.go","internal/localci/worker_drain_episode.go","internal/localci/worker_drain_episode_test.go","internal/localci/worker_drain_observation.go","internal/localci/worker_drain_observation_test.go","internal/localci/worker_hold_connections_test.go","internal/localci/worker_install_test.go","internal/localci/worker_inventory.go","internal/localci/worker_inventory_test.go","internal/localci/worker_launchd.go","internal/localci/worker_launchd_test.go","internal/localci/worker_live_preconditions_test.go","internal/localci/worker_migration_host_test.go","internal/localci/worker_owner_ambiguity_test.go","internal/localci/worker_owner_release.go","internal/localci/worker_owner_release_inspect.go","internal/localci/worker_owner_release_inspect_test.go","internal/localci/worker_owner_release_test.go","internal/localci/worker_owner_rename_darwin.go","internal/localci/worker_owner_rename_linux.go","internal/localci/worker_owner_rename_other.go","internal/localci/worker_owner_retirement_test.go","internal/localci/worker_park_drained.go","internal/localci/worker_park_drained_test.go","internal/localci/worker_reconcile_next.go","internal/localci/worker_reconcile_next_host_test.go","internal/localci/worker_reconcile_next_test.go","internal/localci/worker_reconciliation_completion.go","internal/localci/worker_reconciliation_completion_test.go","internal/localci/worker_scheduling_hold.go","internal/localci/worker_scheduling_hold_test.go","internal/localci/worker_ssh_diagnostic.go","internal/localci/worker_ssh_diagnostic_test.go","internal/localci/worker_supervisor_client.go","internal/localci/worker_supervisor_client_test.go","internal/localci/worker_supervisor_control.go","internal/localci/worker_supervisor_control_test.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_host_test.go","internal/localci/worker_transport_child.go","internal/localci/worker_transport_child_test.go","internal/localci/worker_transport_gate.go","internal/localci/worker_transport_gate_integration_test.go","internal/localci/worker_transport_gate_test.go","internal/localci/worker_transport_recovery.go","internal/localci/worker_transport_recovery_test.go","internal/localci/worker_transport_session.go","internal/localci/worker_transport_session_test.go","internal/operator/review_reconcile_test.go","internal/operator/store.go","internal/organization/analysis_work.go","internal/organization/inspect_review.go","internal/organization/inspect_review_test.go","internal/organization/occupancy_fence_test.go","internal/organization/ownership.go","internal/organization/review_attempt.go","internal/organization/review_attempt_test.go","internal/organization/review_call_intent.go","internal/organization/review_call_intent_test.go","internal/organization/review_disposition.go","internal/organization/review_disposition_test.go","internal/organization/review_execution.go","internal/organization/review_execution_test.go","internal/organization/review_findings.go","internal/organization/review_findings_test.go","internal/organization/review_observation.go","internal/organization/review_observation_result.go","internal/organization/review_observation_result_test.go","internal/organization/review_observation_test.go","internal/organization/review_observed_call.go","internal/organization/review_observed_call_test.go","internal/organization/review_occupancy.go","internal/organization/review_occupancy_test.go","internal/organization/review_queue.go","internal/organization/review_queue_claim.go","internal/organization/review_queue_claim_test.go","internal/organization/review_queue_supersession.go","internal/organization/review_queue_supersession_test.go","internal/organization/review_queue_test.go","internal/organization/review_request.go","internal/organization/review_request_test.go","internal/organization/review_runtime_admission_test.go","internal/organization/review_writer_custody_test.go","internal/organization/ruling_delivery.go","internal/organization/ruling_delivery_inventory.go","internal/organization/ruling_delivery_inventory_test.go","internal/organization/ruling_delivery_test.go","internal/organization/ruling_finalization.go","internal/organization/ruling_finalization_process_test.go","internal/organization/ruling_finalization_test.go","internal/organization/ruling_inventory.go","internal/organization/ruling_inventory_test.go","internal/organization/ruling_observation.go","internal/organization/ruling_observation_process_test.go","internal/organization/ruling_observation_test.go","internal/organization/ruling_request_authorization.go","internal/organization/ruling_request_authorization_test.go","internal/organization/work.go","internal/organization/work_ledger.go","internal/organization/work_ledger_git_test.go","internal/organization/work_ledger_read.go","internal/organization/work_ledger_read_test.go","internal/organization/work_ledger_ruling.go","internal/organization/work_ledger_ruling_test.go","internal/organization/work_ledger_test.go","internal/processidentity/identity_test.go","internal/processidentity/tree.go","internal/processidentity/tree_test.go","internal/reviewartifact/admission.go","internal/reviewartifact/findings.go","internal/reviewartifact/findings_test.go","internal/reviewartifact/git_source.go","internal/reviewartifact/git_source_test.go","internal/reviewartifact/request.go","internal/reviewartifact/request_test.go","internal/reviewartifact/scheduling.go","internal/reviewartifact/scheduling_test.go","internal/reviewartifact/source.go","internal/reviewartifact/source_test.go","internal/reviewartifact/synthesis.go","internal/reviewartifact/synthesis_test.go","internal/service/api.go","internal/service/architect_test.go","internal/service/architect_visibility.go","internal/service/ci_observation.go","internal/service/ci_observation_test.go","internal/service/coordinator.go","internal/service/operator.go","internal/service/operator_review_reconcile.go","internal/service/operator_review_reconcile_test.go","internal/service/operator_review_socket_test.go","internal/service/operator_runtime_observation.go","internal/service/operator_runtime_observation_test.go","internal/service/review_disposition_visibility_test.go","internal/service/review_publication.go","internal/service/review_publication_integration_test.go","internal/service/review_publication_sweep.go","internal/service/review_publication_sweep_test.go","internal/service/review_publication_test.go","internal/service/review_publication_visibility.go","internal/service/review_source.go","internal/service/review_source_test.go","internal/service/ruling_completion.go","internal/service/ruling_delivery.go","internal/service/ruling_delivery_test.go","internal/service/ruling_observation.go","internal/service/ruling_sources.go","internal/service/ruling_sources_test.go","internal/service/standing_recovery.go","internal/service/supervisor_isolation.go","internal/service/work_ledger.go","internal/service/work_ledger_config.go","internal/service/work_ledger_config_test.go","internal/service/work_ledger_read.go","internal/service/work_ledger_rule.go","internal/service/work_ledger_socket_test.go","internal/workledger/admission.go","internal/workledger/admission_test.go","internal/workledger/command.go","internal/workledger/command_guard_test.go","internal/workledger/command_test.go","internal/workledger/git_store.go","internal/workledger/git_store_files.go","internal/workledger/git_store_files_other.go","internal/workledger/git_store_test.go","internal/workledger/git_transaction_test.go","internal/workledger/message_process_test.go","internal/workledger/message_record.go","internal/workledger/message_record_test.go","internal/workledger/message_replay_test.go","internal/workledger/mixed_append.go","internal/workledger/mixed_append_test.go","internal/workledger/mixed_history_test.go","internal/workledger/query.go","internal/workledger/query_test.go","internal/workledger/read_audit.go","internal/workledger/read_audit_test.go","internal/workledger/record.go","internal/workledger/record_reader.go","internal/workledger/record_reader_test.go","internal/workledger/record_test.go","internal/workledger/reference_closure.go","internal/workledger/reference_closure_test.go","internal/workledger/ruling_admission.go","internal/workledger/ruling_answer_origin.go","internal/workledger/ruling_answer_origin_test.go","internal/workledger/ruling_append.go","internal/workledger/ruling_append_test.go","internal/workledger/ruling_closure.go","internal/workledger/ruling_closure_test.go","internal/workledger/ruling_history.go","internal/workledger/ruling_history_test.go","internal/workledger/ruling_intent.go","internal/workledger/ruling_intent_test.go","internal/workledger/ruling_number.go","internal/workledger/ruling_number_test.go","internal/workledger/ruling_origin.go","internal/workledger/ruling_origin_test.go","internal/workledger/ruling_pending.go","internal/workledger/ruling_pending_test.go","internal/workledger/ruling_process_test.go","internal/workledger/ruling_record.go","internal/workledger/ruling_record_test.go","internal/workledger/ruling_request.go","internal/workledger/ruling_request_identity.go","internal/workledger/ruling_request_test.go","internal/workledger/say_command.go","internal/workledger/say_command_test.go","internal/workledger/transaction_identity.go","internal/workledger/transaction_identity_test.go","internal/workledger/wire_query.go","internal/workledger/wire_query_test.go"],"pr_draft":true,"version":"3.18.1","title":"Prepare durable worker custody, reviews, and work history (#717/#719)","message":"Prepare durable worker custody, reviews, and work history (#717/#719)","timestamp":0,"sender":"matorclawson","author_email":""}
````

## source-delta.patch

````
diff --git a/internal/lifecycle/review_usage.go b/internal/lifecycle/review_usage.go
new file mode 100644
index 00000000..51712262
--- /dev/null
+++ b/internal/lifecycle/review_usage.go
@@ -0,0 +1,183 @@
+package lifecycle
+
+import (
+	"bytes"
+	"crypto/sha256"
+	"encoding/hex"
+	"encoding/json"
+	"io"
+	"os"
+	"path/filepath"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/organization"
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+	"golang.org/x/sys/unix"
+)
+
+// ReviewUsageObservation is retained evidence, not a settlement receipt or a
+// grant. Missing provider counts stay nil. Generation elapsed time is not the
+// whole execution lifetime, and no price or reclaimable balance is inferred.
+type ReviewUsageObservation struct {
+	SchemaVersion                int       `json:"schema_version"`
+	JobID                        string    `json:"job_id"`
+	JobRevision                  uint64    `json:"job_revision"`
+	GrantID                      string    `json:"grant_id"`
+	AttemptID                    string    `json:"attempt_id"`
+	InputSHA256                  string    `json:"input_sha256"`
+	ProfileSHA256                string    `json:"profile_sha256"`
+	RequestSHA256                string    `json:"request_sha256"`
+	MeasurementSHA256            string    `json:"measurement_sha256"`
+	IntentSHA256                 string    `json:"intent_sha256"`
+	ResultRecordSHA256           string    `json:"result_record_sha256"`
+	ObservedAt                   time.Time `json:"observed_at"`
+	MeasuredPromptTokens         int       `json:"measured_prompt_tokens"`
+	ProviderInputTokens          *int      `json:"provider_input_tokens,omitempty"`
+	ProviderOutputTokens         *int      `json:"provider_output_tokens,omitempty"`
+	ProviderTotalTokens          *int      `json:"provider_total_tokens,omitempty"`
+	GenerationElapsedNanoseconds int64     `json:"generation_elapsed_nanoseconds"`
+}
+
+// ReviewUsage reads historical evidence for an operationally closed job. This
+// trusted runtime read has no actor route and never mutates accounting. Actor
+// revocation does not erase history; a later settlement writer must independently
+// authorize its own effect. ReviewInput retains its live execution checks.
+func (s *Store) ReviewUsage(jobID string, profile EvidenceProfile) (ReviewUsageObservation, error) {
+	var zero ReviewUsageObservation
+	if !validEvidenceJobID(jobID) {
+		return zero, ErrEvidenceInvalid
+	}
+	state, err := s.readEvidenceState()
+	if err != nil {
+		return zero, err
+	}
+	j, ok := state.Jobs[jobID]
+	if !ok || !j.AccountingClosed || j.Capability != ReviewFindingsCapability || j.Execution == nil || j.Ownership == nil || j.Ownership.Engine == nil || j.Ownership.LaunchAborted || !evidenceIncarnationAbsent(*j.Ownership.Engine) {
+		return zero, ErrEvidenceAuthority
+	}
+	g, err := s.readEvidenceGrant(j.Ownership.GrantID)
+	if err != nil || g.Assignment == nil || g.Assignment.Capability != ReviewFindingsCapability || g.Assignment.ReviewInput == nil || g.Resources == nil || g.ReviewBudget == nil || g.ID != j.Ownership.GrantID || g.OrganizationID != j.OrganizationID || g.AssignmentID != j.AssignmentID || g.EndpointID != j.EndpointID || g.Generation != j.Generation || g.Assignment.InputSHA256 != j.RequestSHA256 || g.Resources.ProfileSHA256 != j.Execution.ProfileSHA256 || profile.Digest() != j.Execution.ProfileSHA256 || evidenceGenerationCalls(profile.GenerationCalls) != 1 {
+		return zero, ErrEvidenceAuthority
+	}
+	request, err := (organization.Store{Root: g.Assignment.BindingRoot}).ReadReviewRequest(g.Assignment.WorkAttemptID)
+	if err != nil {
+		return zero, ErrEvidenceAuthority
+	}
+	digest, err := request.Digest()
+	if err != nil || digest != "sha256:"+j.RequestSHA256 || request.Input != *g.Assignment.ReviewInput || profile.ReviewModelID != request.Input.ModelID {
+		return zero, ErrEvidenceAuthority
+	}
+	wire, err := reviewartifact.BuildWithOutputLimit(request, profile.outputTokenLimit())
+	if err != nil {
+		return zero, err
+	}
+	parent := filepath.Join(s.Root, "evidence-executions")
+	if seatprofile.ValidatePrivateDirectory(parent) != nil {
+		return zero, ErrEvidenceAuthority
+	}
+	d, err := os.OpenFile(filepath.Join(parent, j.ID), os.O_RDONLY|unix.O_DIRECTORY|unix.O_NOFOLLOW|unix.O_NONBLOCK, 0)
+	if err != nil {
+		return zero, err
+	}
+	defer d.Close()
+	var st unix.Stat_t
+	if unix.Fstat(int(d.Fd()), &st) != nil || st.Mode&unix.S_IFMT != unix.S_IFDIR || st.Mode&0777 != 0700 || st.Uid != uint32(os.Geteuid()) {
+		return zero, ErrEvidenceAuthority
+	}
+	retainedWire, err := readReviewUsageFile(d, "request.json", 1<<20, nil)
+	if err != nil || !bytes.Equal(wire, retainedWire) {
+		return zero, ErrEvidenceAuthority
+	}
+	var m evidencePromptMeasurement
+	measurement, err := readReviewUsageFile(d, "prompt-budget.json", 8192, &m)
+	if err != nil {
+		return zero, err
+	}
+	var intent, result evidenceGenerationRecord
+	intentBytes, err := readReviewUsageFile(d, "generation-01-intent.json", 8192, &intent)
+	if err != nil {
+		return zero, err
+	}
+	resultBytes, err := readReviewUsageFile(d, "generation-01-result.json", 1<<20, &result)
+	if err != nil {
+		return zero, err
+	}
+	return validateReviewUsage(j, profile, wire, m, measurement, intent, intentBytes, result, resultBytes, s.now())
+}
+
+func reviewUsageSHA(raw []byte) string { sum := sha256.Sum256(raw); return hex.EncodeToString(sum[:]) }
+
+// Only fixed accounting filenames supplied above are opened; execution secrets
+// are never enumerated or read. Canonical encoding matches the compact writer.
+func readReviewUsageFile(dir *os.File, name string, maximum int64, target any) ([]byte, error) {
+	fd, err := unix.Openat(int(dir.Fd()), name, unix.O_RDONLY|unix.O_NOFOLLOW|unix.O_NONBLOCK|unix.O_CLOEXEC, 0)
+	if err != nil {
+		return nil, err
+	}
+	f := os.NewFile(uintptr(fd), name)
+	defer f.Close()
+	var st unix.Stat_t
+	if unix.Fstat(fd, &st) != nil || st.Mode&unix.S_IFMT != unix.S_IFREG || st.Mode&0777 != 0600 || st.Uid != uint32(os.Geteuid()) || st.Nlink != 1 || st.Size < 1 || st.Size > maximum {
+		return nil, ErrEvidenceAuthority
+	}
+	raw, err := io.ReadAll(io.LimitReader(f, maximum+1))
+	if err != nil || int64(len(raw)) > maximum {
+		return nil, ErrEvidenceInvalid
+	}
+	if target != nil {
+		if json.Unmarshal(raw, target) != nil {
+			return nil, ErrEvidenceInvalid
+		}
+		canonical, err := json.Marshal(target)
+		if err != nil || !bytes.Equal(raw, canonical) {
+			return nil, ErrEvidenceInvalid
+		}
+	}
+	return raw, nil
+}
+
+func validateReviewUsage(j EvidenceJob, p EvidenceProfile, wire []byte, m evidencePromptMeasurement, measurement []byte, intent evidenceGenerationRecord, intentBytes []byte, result evidenceGenerationRecord, resultBytes []byte, now time.Time) (ReviewUsageObservation, error) {
+	var zero ReviewUsageObservation
+	if j.Ownership == nil || j.Ownership.Engine == nil || j.Execution == nil {
+		return zero, ErrEvidenceAuthority
+	}
+	wireHash, measurementHash := reviewUsageSHA(wire), reviewUsageSHA(measurement)
+	if m.SchemaVersion != 1 || m.JobID != j.ID || m.GrantID != j.Ownership.GrantID || m.AttemptID != j.Ownership.AttemptID || m.InputSHA256 != j.RequestSHA256 || m.RequestSHA256 != wireHash || m.ProfileSHA256 != p.Digest() || m.Engine != *j.Ownership.Engine || m.MeasuredAt.IsZero() || m.MeasuredAt.Before(j.Execution.AdmittedAt) || !m.MeasuredAt.Before(j.Execution.Deadline) || m.Tokens < 1 || m.Tokens > 6144 || m.Limit != 6144 || m.OutputLimit != p.outputTokenLimit() {
+		return zero, ErrEvidenceAuthority
+	}
+	for _, r := range []evidenceGenerationRecord{intent, result} {
+		if r.SchemaVersion != 1 || r.MeasurementSHA256 != measurementHash || r.RequestSHA256 != wireHash || r.ProfileSHA256 != m.ProfileSHA256 || r.Ordinal != 1 || r.Phase != "first-after-ready" || r.OutputLimit != m.OutputLimit || r.StartedAt.Before(m.MeasuredAt) || !r.StartedAt.Before(j.Execution.Deadline) {
+			return zero, ErrEvidenceAuthority
+		}
+	}
+	if !intent.StartedAt.Equal(result.StartedAt) || !intent.FinishedAt.IsZero() || intent.ElapsedNanoseconds != 0 || intent.Result != nil || intent.ResultSHA256 != "" || intent.StructurallyValid || intent.Failure != "" || result.FinishedAt.Before(result.StartedAt) || result.FinishedAt.After(now) || result.ElapsedNanoseconds < 0 {
+		return zero, ErrEvidenceInvalid
+	}
+	observed := ReviewUsageObservation{SchemaVersion: 1, JobID: j.ID, JobRevision: j.Revision, GrantID: m.GrantID, AttemptID: m.AttemptID, InputSHA256: j.RequestSHA256, ProfileSHA256: m.ProfileSHA256, RequestSHA256: wireHash, MeasurementSHA256: measurementHash, IntentSHA256: reviewUsageSHA(intentBytes), ResultRecordSHA256: reviewUsageSHA(resultBytes), ObservedAt: result.FinishedAt, MeasuredPromptTokens: m.Tokens, GenerationElapsedNanoseconds: result.ElapsedNanoseconds}
+	if result.Result == nil {
+		if result.ResultSHA256 != "" || result.StructurallyValid || result.Failure == "" {
+			return zero, ErrEvidenceInvalid
+		}
+		return observed, nil // Unknown transport usage must not become zero.
+	}
+	r := result.Result
+	raw, err := json.Marshal(r)
+	if err != nil || reviewUsageSHA(raw) != result.ResultSHA256 || r.OutputTokens < 0 || r.OutputTokens > result.OutputLimit || (result.StructurallyValid && result.Failure != "") || (!result.StructurallyValid && result.Failure == "") {
+		return zero, ErrEvidenceInvalid
+	}
+	if r.InputTokens != nil && *r.InputTokens < 0 || r.TotalTokens != nil && (*r.TotalTokens < r.OutputTokens || r.InputTokens != nil && *r.TotalTokens-r.OutputTokens != *r.InputTokens) {
+		return zero, ErrEvidenceInvalid
+	}
+	output := r.OutputTokens
+	observed.ProviderOutputTokens = &output
+	if r.InputTokens != nil {
+		value := *r.InputTokens
+		observed.ProviderInputTokens = &value
+	}
+	if r.TotalTokens != nil {
+		value := *r.TotalTokens
+		observed.ProviderTotalTokens = &value
+	}
+	return observed, nil
+}
diff --git a/internal/lifecycle/review_usage_test.go b/internal/lifecycle/review_usage_test.go
new file mode 100644
index 00000000..c67cd019
--- /dev/null
+++ b/internal/lifecycle/review_usage_test.go
@@ -0,0 +1,219 @@
+package lifecycle
+
+import (
+	"context"
+	"encoding/json"
+	"os"
+	"path/filepath"
+	"reflect"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter"
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
+	"github.com/zeroemployeeorg/zero-employee/internal/reviewartifact"
+)
+
+func TestReviewUsageSurvivesActorRevocationWithoutSettling(t *testing.T) {
+	s, g, journal, work := assignedReviewFixture(t, true)
+	p := EvidenceProfile{ReviewModelID: "fixture-model", OutputTokens: 512}
+	g.Resources.ProfileSHA256 = p.Digest()
+	if err := s.ProvisionReviewAssignment(g); err != nil {
+		t.Fatal(err)
+	}
+	g, err := s.readEvidenceGrant(g.ID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	request, err := journal.ReadReviewRequest(work.Attempt.AttemptID)
+	if err != nil {
+		t.Fatal(err)
+	}
+	wire, err := reviewartifact.BuildWithOutputLimit(request, p.outputTokenLimit())
+	if err != nil {
+		t.Fatal(err)
+	}
+	child := ownedChild(t)
+	identity, err := processidentity.Observe(child.Process.Pid)
+	if err != nil {
+		t.Fatal(err)
+	}
+	now := time.Now().UTC()
+	j := EvidenceJob{ID: "usage-reader-job", Capability: ReviewFindingsCapability, OrganizationID: g.OrganizationID, AssignmentID: g.AssignmentID, EndpointID: g.EndpointID, Generation: g.Generation, Revision: 3, RequestSHA256: g.Assignment.InputSHA256, Ownership: &EvidenceOwnership{GrantID: g.ID, AttemptID: "usage-generation", Engine: &identity}, Execution: &EvidenceExecution{ProfileSHA256: p.Digest(), AdmittedAt: now, Deadline: now.Add(time.Minute)}}
+	dir := filepath.Join(s.Root, "evidence-executions", j.ID)
+	if err := os.MkdirAll(dir, 0700); err != nil {
+		t.Fatal(err)
+	}
+	if err := writeImmutable(filepath.Join(dir, "request.json"), wire); err != nil {
+		t.Fatal(err)
+	}
+	if err := retainEvidencePromptMeasurement(dir, j, p, wire, 29); err != nil {
+		t.Fatal(err)
+	}
+	measurementDigest, err := readEvidencePromptMeasurementDigest(dir, j, p, wire)
+	if err != nil {
+		t.Fatal(err)
+	}
+	input, total := 29, 130
+	generated := inferenceadapter.Result{Content: "{}", OutputTokens: 101, InputTokens: &input, TotalTokens: &total, FinishReason: "stop"}
+	_, err = runMeasuredReviewGeneration(context.Background(), request, "sha256:"+j.RequestSHA256, dir, p, measurementDigest, func(commit func() error) error { return commit() }, func(context.Context, []byte, int) (inferenceadapter.Result, error) { return generated, nil })
+	if err == nil {
+		t.Fatal("invalid findings accepted")
+	}
+	// Seed a launched snapshot to isolate observation/recovery from admission and
+	// backend qualification. Real journal operations derive every held balance.
+	ops, err := (&evidenceJournalAuthority{store: s}).chargedResources(EvidenceTransaction{Job: j, Resources: evidenceAdmissionResources(g, j.ID)})
+	if err != nil {
+		t.Fatal(err)
+	}
+	resources, err := ApplyStaffingResources(g.envelopes(), nil, ops)
+	if err != nil {
+		t.Fatal(err)
+	}
+	state, err := s.readEvidenceState()
+	if err != nil {
+		t.Fatal(err)
+	}
+	state.Jobs[j.ID], state.Postings = j, resources.Postings
+	if err := atomicJSON(filepath.Join(s.Root, "evidence-work-state.json"), state); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.ReviewUsage(j.ID, p); err == nil {
+		t.Fatal("live/open job exposed terminal observation")
+	}
+	if err := s.RevokeEvidenceActor(g.ID); err != nil {
+		t.Fatal(err)
+	}
+	if err := child.Process.Kill(); err != nil {
+		t.Fatal(err)
+	}
+	_ = child.Wait()
+	if _, err := s.RecoverOwnedEvidence(j.ID, j.Ownership.AttemptID, g.RecoveryID, j.Revision); err != nil {
+		t.Fatal(err)
+	}
+	before, err := s.readEvidenceState()
+	if err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.ReviewInput(before.Jobs[j.ID]); err == nil {
+		t.Fatal("execution reader ignored revoked actor")
+	}
+	observed, err := s.ReviewUsage(j.ID, p)
+	if err != nil || observed.ProviderInputTokens == nil || *observed.ProviderInputTokens != 29 || observed.ProviderOutputTokens == nil || *observed.ProviderOutputTokens != 101 || observed.ProviderTotalTokens == nil || *observed.ProviderTotalTokens != 130 || observed.MeasuredPromptTokens != 29 || observed.MeasurementSHA256 != measurementDigest {
+		t.Fatal("rejected output usage lost", observed, err)
+	}
+	again, err := s.ReviewUsage(j.ID, p)
+	if err != nil || !reflect.DeepEqual(observed, again) {
+		t.Fatal("observation replay drift", err)
+	}
+	path := filepath.Join(dir, "generation-01-result.json")
+	original, err := os.ReadFile(path)
+	if err != nil {
+		t.Fatal(err)
+	}
+	for _, mode := range []string{"transport-unknown", "missing-input-total", "explicit-zero", "measurement-mismatch", "legacy-unbound", "wrong-request", "wrong-profile", "wrong-start", "future-finish", "negative-elapsed", "result-hash", "contradictory-total", "duplicate-json", "symlink", "hardlink", "public"} {
+		t.Run(mode, func(t *testing.T) {
+			var record evidenceGenerationRecord
+			if err := json.Unmarshal(original, &record); err != nil {
+				t.Fatal(err)
+			}
+			known := false
+			switch mode {
+			case "transport-unknown":
+				record.Result = nil
+				record.ResultSHA256 = ""
+				record.Failure = inferenceadapter.ErrBackend.Error()
+				known = true
+			case "missing-input-total":
+				record.Result.InputTokens = nil
+				record.Result.TotalTokens = nil
+				known = true
+			case "explicit-zero":
+				zero := 0
+				record.Result.InputTokens = &zero
+				record.Result.OutputTokens = 0
+				record.Result.TotalTokens = &zero
+				known = true
+			case "measurement-mismatch":
+				record.MeasurementSHA256 = reviewUsageSHA([]byte("foreign measurement"))
+			case "legacy-unbound":
+				record.MeasurementSHA256 = ""
+			case "wrong-request":
+				record.RequestSHA256 = reviewUsageSHA([]byte("different wire"))
+			case "wrong-profile":
+				record.ProfileSHA256 = reviewUsageSHA([]byte("different profile"))
+			case "wrong-start":
+				record.StartedAt = record.StartedAt.Add(time.Millisecond)
+			case "future-finish":
+				record.FinishedAt = time.Now().Add(time.Hour)
+			case "negative-elapsed":
+				record.ElapsedNanoseconds = -1
+			case "result-hash":
+				record.ResultSHA256 = reviewUsageSHA([]byte("wrong result"))
+			case "contradictory-total":
+				value := 102
+				record.Result.TotalTokens = &value
+			}
+			if (known || mode == "contradictory-total") && record.Result != nil {
+				raw, _ := json.Marshal(record.Result)
+				record.ResultSHA256 = reviewUsageSHA(raw)
+			}
+			raw, err := json.Marshal(record)
+			if err != nil {
+				t.Fatal(err)
+			}
+			if mode == "duplicate-json" {
+				raw = append([]byte(`{"ordinal":1,`), raw[1:]...)
+			}
+			if err := os.WriteFile(path, raw, 0600); err != nil {
+				t.Fatal(err)
+			}
+			if mode == "symlink" {
+				if err := os.Remove(path); err != nil {
+					t.Fatal(err)
+				}
+				if err := os.Symlink(filepath.Join(dir, "generation-01-intent.json"), path); err != nil {
+					t.Fatal(err)
+				}
+			}
+			if mode == "hardlink" {
+				if err := os.Link(path, filepath.Join(dir, "result-alias")); err != nil {
+					t.Fatal(err)
+				}
+			}
+			if mode == "public" {
+				if err := os.Chmod(path, 0644); err != nil {
+					t.Fatal(err)
+				}
+			}
+			got, err := s.ReviewUsage(j.ID, p)
+			if known && err != nil || !known && err == nil {
+				t.Fatal("usage acceptance", mode, got, err)
+			}
+			if mode == "transport-unknown" && (got.ProviderOutputTokens != nil || got.ProviderInputTokens != nil || got.ProviderTotalTokens != nil) {
+				t.Fatal("unknown became zero")
+			}
+			if mode == "missing-input-total" && (got.ProviderInputTokens != nil || got.ProviderTotalTokens != nil || got.ProviderOutputTokens == nil) {
+				t.Fatal("missing counts invented")
+			}
+			if mode == "explicit-zero" && (got.ProviderInputTokens == nil || got.ProviderTotalTokens == nil || got.ProviderOutputTokens == nil || *got.ProviderOutputTokens != 0) {
+				t.Fatal("explicit zero lost")
+			}
+			if mode == "hardlink" {
+				if err := os.Remove(filepath.Join(dir, "result-alias")); err != nil {
+					t.Fatal(err)
+				}
+			}
+			if err := os.Remove(path); err != nil {
+				t.Fatal(err)
+			}
+			if err := os.WriteFile(path, original, 0600); err != nil {
+				t.Fatal(err)
+			}
+		})
+	}
+	after, err := s.readEvidenceState()
+	if err != nil || !reflect.DeepEqual(before, after) {
+		t.Fatal("usage observation changed accounting", err)
+	}
+}

````
