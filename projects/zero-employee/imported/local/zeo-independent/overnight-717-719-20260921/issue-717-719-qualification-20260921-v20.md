# #717/#719 atomic worker retirement qualification

Exact source: fd2d8b47fe17d2f95c4d7d78808fca4a97869582
Base: 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
Draft PR: https://github.com/rodriveracom/zero-employee/pull/138
Published ref: refs/heads/principal/ci-review-reliability-20260921

The existing-zeoci qualification and receipt-bound publication delegation remains
in force. This checkpoint adds generation-bound reconciliation finalization and
atomic version 2 owner retirement. The exact owner file is renamed, without
replacement, to a retired record in the same storage directory. Finalization can
recover a missing release-completion receipt from that exact record after syncing
the directory, under the actual reservation and unchanged installed policy pins.
It does not infer completion from absence, overwrite a collision, repeat fencing,
load provider credentials or remove another owner. Reconciliation outcome replay
preserves its timestamp and observation filename. Read-only release status exposes
owner retirement separately from completion. Legacy v1 custody is not migrated.

The intermediate finalization source fa2604be passed focused local CI and CLI
race tests (request ab3d836b). Its source was not published using that narrow gate.
This complete checkpoint PASSED nine targeted race packages, Darwin arm64 localci
cross-compilation and full make verify, including Go vet, the full Go race suite,
release-fragment, registry, host-safety and no-Python checks. The signed gate ran
12:11:46.821777–12:19:04.490265 UTC on 2026-09-21. Qualified host tool SHA256:
54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1.

Tests cover rename-before-parent-sync recovery, preserved owner inode and bytes,
non-overwrite collisions, missing/foreign retirement proof, malformed completion
refusal, cancellation, policy changes and stable outcome replay. These are scratch
filesystem boundary tests, not actual process-kill/power-loss or provider tests.
Darwin cross-compilation proves compilation, not native execution.

Source and log digests and the signed receipt were checked before qualified
publication. Fresh main and old branch refs matched, the push was a normal fast
forward, and independent GitHub readback confirmed the exact new SHA. Current
capacity/clock checks preceded the gate; post-gate NTP was synchronized, the guest
agent still lacked CAP_SYS_TIME, and no container remained active. The prior
completed focused checkout was archived and verified before pinned retirement;
its signed host receipt/source/log remain retained.

Both issues remain incomplete: native macOS/window and actual model/provider
behavior, live C1 recovery and power-loss verification, act9, broader operational
work and full work-ledger orchestration remain. No controller/worker activation,
bootstrap revocation, live owner operation or credential-policy mutation occurred.
This local signed result does not substitute for the required GitHub App attestation.

## Signed receipt
```json
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"6e8d9c655a90f1d414b40f924bfbb639bd54881498268760d7a5012c8da704b7","plan_id":"ci-review-fd2d8b47-v1","plan_digest":"f43a96d2724799230073fdc139b197dd5203f5bbab3835d1dc0c96233d16a519","repository":"rodriveracom/zero-employee","head_sha":"fd2d8b47fe17d2f95c4d7d78808fca4a97869582","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"6bd7a3e2aefe8beb171033d1c4b274faa609918f38ac86f3adec6a6e3c5bf730","generation":"retirement1","created_at":"2026-09-21T12:11:16.904692Z"},"plan_digest":"f43a96d2724799230073fdc139b197dd5203f5bbab3835d1dc0c96233d16a519","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-21T12:11:46.821777Z","completed_at":"2026-09-21T12:19:04.490265Z","log_digest":"9739131c47eab62333a7cd6a0ef8f062a2497bad2ebd01d88e13cfdbe993d3a1","log_bytes":22685,"signature":"KiEZrF5ik61Lmye3ommmWSgeS8pf+1fLKZ/AiHFuIVDgJwp6IAm8gN/YHEGw/sZuU1u7PNMj8K5wRrzillNJAQ=="}
```

## Required qualification plan
```json
{
  "check_name": "ci/zeo/runtime",
  "colima": {
    "path": "/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima",
    "sha256": "55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf"
  },
  "commands": [
    "mkdir -m 0777 /tmp/zeo-publication",
    "chown -R nobody:$(id -g nobody) /woodpecker/src",
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-fd2d8b47-v1",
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

## Qualified publication result
```json
{"receipt_digest":"sha256:1ed792a710e0d8384bf9a0b18f589396568684e210558dd0be5557a2b378c795","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"6e8d9c655a90f1d414b40f924bfbb639bd54881498268760d7a5012c8da704b7","sha":"fd2d8b47fe17d2f95c4d7d78808fca4a97869582","state":"PUBLISHED"}
```

## Retained gate log
Exact retained log size: 22685 bytes.
SHA256: 9739131c47eab62333a7cd6a0ef8f062a2497bad2ebd01d88e13cfdbe993d3a1
```text
Note: switching to 'fd2d8b47fe17d2f95c4d7d78808fca4a97869582'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "fd2d8b47fe17d2f95c4d7d78808fca4a97869582"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L9:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L10:1s] go: downloading modernc.org/sqlite v1.57.0
[verification:L11:1s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:1s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L13:1s] go: downloading golang.org/x/text v0.14.0
[verification:L14:7s] go: downloading modernc.org/libc v1.74.4
[verification:L15:10s] go: downloading github.com/google/uuid v1.6.0
[verification:L16:10s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L17:11s] go: downloading modernc.org/memory v1.11.0
[verification:L18:11s] go: downloading modernc.org/mathutil v1.7.1
[verification:L19:11s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L20:37s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.276s
[verification:L21:37s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.038s
[verification:L22:49s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.159s
[verification:L23:49s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.433s
[verification:L24:49s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.049s
[verification:L25:62s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	13.272s
[verification:L26:124s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	72.822s
[verification:L27:124s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.155s
[verification:L28:124s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	37.615s
[verification:L29:135s] project registry valid
[verification:L30:135s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L31:135s]   zeo-app: PLANNED (verify-app)
[verification:L32:135s] [34mRunning Go Unit 1 gate...(B[m
[verification:L33:181s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.108s
[verification:L34:181s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.021s
[verification:L35:181s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.034s
[verification:L36:181s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.011s
[verification:L37:181s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L38:181s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L39:181s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L40:181s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.058s
[verification:L41:181s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L42:181s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.016s
[verification:L43:181s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L44:181s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.020s
[verification:L45:181s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L46:181s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.284s
[verification:L47:181s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.360s
[verification:L48:181s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.183s
[verification:L49:181s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.587s
[verification:L50:181s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.028s
[verification:L51:181s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.114s
[verification:L52:181s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.032s
[verification:L53:183s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.306s
[verification:L54:187s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.750s
[verification:L55:187s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.009s
[verification:L56:187s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.007s
[verification:L57:187s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.622s
[verification:L58:187s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L59:225s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	37.997s
[verification:L60:225s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	3.090s
[verification:L61:225s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.026s
[verification:L62:225s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.020s
[verification:L63:225s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	5.975s
[verification:L64:225s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	1.008s
[verification:L65:225s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.515s
[verification:L66:225s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.283s
[verification:L67:225s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	10.843s
[verification:L68:226s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.656s
[verification:L69:227s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.032s
[verification:L70:227s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.011s
[verification:L71:228s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.012s
[verification:L72:230s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.990s
[verification:L73:230s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.019s
[verification:L74:230s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.121s
[verification:L75:231s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.015s
[verification:L76:291s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	60.370s
[verification:L77:291s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.580s
[verification:L78:291s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.026s
[verification:L79:291s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.260s
[verification:L80:291s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.005s
[verification:L81:292s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	45.969s
[verification:L82:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	124.539s
[verification:L83:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.926s
[verification:L84:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.648s
[verification:L85:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.233s
[verification:L86:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.957s
[verification:L87:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.092s
[verification:L88:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	13.182s
[verification:L89:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.015s
[verification:L90:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.382s
[verification:L91:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.020s
[verification:L92:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.030s
[verification:L93:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.097s
[verification:L94:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.062s
[verification:L95:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.010s
[verification:L96:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.013s
[verification:L97:416s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L98:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.005s
[verification:L99:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.529s
[verification:L100:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.004s
[verification:L101:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.718s
[verification:L102:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.079s
[verification:L103:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.194s
[verification:L104:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.038s
[verification:L105:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.409s
[verification:L106:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.374s
[verification:L107:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.114s
[verification:L108:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	10.437s
[verification:L109:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.119s
[verification:L110:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.689s
[verification:L111:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.023s
[verification:L112:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.595s
[verification:L113:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.066s
[verification:L114:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.090s
[verification:L115:416s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	17.640s
[verification:L116:419s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.461s
[verification:L117:435s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.508s
[verification:L118:435s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.141s
[verification:L119:435s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.781s
[verification:L120:435s] [32m=== make verify-go GREEN ===(B[m
[verification:L121:435s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L122:435s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L123:435s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L124:435s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L125:435s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L126:435s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L127:435s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L128:435s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L129:435s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L130:435s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L131:435s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L132:435s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L133:435s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L134:435s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L135:435s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L136:435s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L137:435s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L138:435s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L139:435s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L140:435s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L141:435s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L142:435s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
[verification:L143:435s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
[verification:L144:435s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L145:435s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L146:435s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L147:435s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L148:435s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L149:435s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L150:435s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L151:435s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L152:435s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L153:435s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L154:435s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L155:435s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L156:435s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:54: process-handle signal; verify test owns the child
[verification:L157:435s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L158:435s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L159:435s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L160:435s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L161:435s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L162:435s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L163:435s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L164:435s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L165:435s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L166:435s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L167:435s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L168:435s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L169:435s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L170:435s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L171:435s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L172:435s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L173:435s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L174:435s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L175:435s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L176:435s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L177:435s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L178:435s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L179:435s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L180:435s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L181:435s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L182:435s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L183:435s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L184:435s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L185:435s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L186:435s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L187:435s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L188:435s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L189:436s] 
[verification:L190:436s] [32m=== make verify GREEN (registry + active projects) ===(B[m

```
