# #717/#719 delegated qualification and receipt-bound publication

Exact source: 5542a86e188f9270d56d0014a07e38a8b72540e6
Base: 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
Draft PR: https://github.com/rodriveracom/zero-employee/pull/138
Published ref: refs/heads/principal/ci-review-reliability-20260921

The operator explicitly delegated existing-zeoci qualification and receipt-bound
publication in reply to the named venue request. The isolated Linux gate PASSED:
nine targeted race packages (contracts, authorityjson, localci, delivery,
reviewartifact, organization, lifecycle, inferenceadapter, service), followed by
full make verify: project registry, Go format/vet/all-package race tests,
release fragment, test-host safety and no-Python checks. Safety advisories remain
advisories, not behavioral proof. The signed gate ran 11:40:40–11:47:42 UTC.

Qualified host tool SHA256:
54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1
Colima SHA256: 55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf
Pinned worker/image are included in the receipt and plan below.

Capacity, idle-container, pinned-executor and clock checks preceded dispatch.
The inactive host Go cache was preserved on the external evidence volume; only
verified terminal qualification checkouts were archived and retired using the
pinned helper. Signed host receipts, source bundles and logs remain retained.
Post-gate NTP was synchronized, lima-guestagent retained no CAP_SYS_TIME, and no
container remained active. The earlier 900-second clock trace hashes were also
verified as historical evidence, not a new continuous observation.

Qualification iterations:
- b5e520ca / fcab6772: FAILED; fixed storage probing before ownership rejection,
  plus private-root fixture setup in delivery, organization and lifecycle.
- b7f7c586 / 2dce4cf8: FAILED; corrected a stale fixture expecting invalid review
  capability instead of missing execution authority.
- 1467e56d / a893d0e5: all targeted races passed, full gate FAILED only contracts;
  added missing JSON review fields and positive/negative schema fixtures.
- 5542a86e / 29161609: PASSED targeted races and full make verify.

The qualified publisher verified the required plan and signed receipt, published
this exact SHA, and an independent GitHub read verified the ref. The draft PR's
head, base and body were independently read back. Its Woodpecker pipeline 57 was
PENDING at readback; local qualification is not a fresh App CI attestation.

Both issues remain incomplete. This evidence does not establish native macOS or
window behavior, actual model/provider behavior, live C1 recovery, final
reconciliation crash completion, act9, full work-ledger orchestration, or the
remaining operational requirements. No controller/worker activation, live owner
operation, bootstrap revocation or credential-policy mutation was performed.

## Signed receipt
```json
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"2916160902466ee643d3e7d2ae5430090c904b153982ccae41e35c7f8f0d3022","plan_id":"ci-review-5542a86e-v1","plan_digest":"2740613cf1a1457ccb59dc60f636365a6019bc74c1863fdea9e1d060ecdfe35c","repository":"rodriveracom/zero-employee","head_sha":"5542a86e188f9270d56d0014a07e38a8b72540e6","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"58e7dd0c471a0a3f34d719d6c74fac6da4f8420430a1923b5ca1ba6e497939c7","generation":"overnight4","created_at":"2026-09-21T11:37:45.042484Z"},"plan_digest":"2740613cf1a1457ccb59dc60f636365a6019bc74c1863fdea9e1d060ecdfe35c","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-21T11:40:40.002163Z","completed_at":"2026-09-21T11:47:42.020556Z","log_digest":"ee96b83541955d67461e749c245c330b358c9051c6d03e82001b347a1e144564","log_bytes":22570,"signature":"ofKOw1QILzNlBtgcQyDyZWxdQPREEQryH3utOGxqc3a37rByoo2rTEdT7qHUok3AXPwdQjc7MMTZCkQr28I1Aw=="}
```

## Exact qualification plan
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
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-5542a86e-v1",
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
{"receipt_digest":"sha256:a3fce5ef531f04a8200fd9c155b28326113155920db55205b65c142324454c00","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"2916160902466ee643d3e7d2ae5430090c904b153982ccae41e35c7f8f0d3022","sha":"5542a86e188f9270d56d0014a07e38a8b72540e6","state":"PUBLISHED"}
```

## Retained gate log
The bytes below derive from the independently hashed 22570-byte retained log.
SHA256: ee96b83541955d67461e749c245c330b358c9051c6d03e82001b347a1e144564
```text
Note: switching to '5542a86e188f9270d56d0014a07e38a8b72540e6'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "5542a86e188f9270d56d0014a07e38a8b72540e6"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L10:0s] go: downloading modernc.org/sqlite v1.57.0
[verification:L11:0s] go: downloading golang.org/x/text v0.14.0
[verification:L12:2s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L13:2s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L14:7s] go: downloading modernc.org/libc v1.74.4
[verification:L15:10s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L16:10s] go: downloading github.com/google/uuid v1.6.0
[verification:L17:10s] go: downloading modernc.org/mathutil v1.7.1
[verification:L18:10s] go: downloading modernc.org/memory v1.11.0
[verification:L19:10s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L20:35s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.272s
[verification:L21:35s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.035s
[verification:L22:47s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.896s
[verification:L23:47s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.336s
[verification:L24:47s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.043s
[verification:L25:60s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	13.271s
[verification:L26:120s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	70.110s
[verification:L27:120s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.138s
[verification:L28:120s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	34.956s
[verification:L29:120s] project registry valid
[verification:L30:120s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L31:120s]   zeo-app: PLANNED (verify-app)
[verification:L32:120s] [34mRunning Go Unit 1 gate...(B[m
[verification:L33:167s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.302s
[verification:L34:167s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.010s
[verification:L35:167s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.020s
[verification:L36:167s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.009s
[verification:L37:167s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L38:167s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L39:167s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L40:167s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.056s
[verification:L41:167s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L42:167s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.009s
[verification:L43:167s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L44:167s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.021s
[verification:L45:167s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L46:167s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.258s
[verification:L47:167s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.308s
[verification:L48:167s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.136s
[verification:L49:167s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.563s
[verification:L50:167s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.033s
[verification:L51:167s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.106s
[verification:L52:167s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.035s
[verification:L53:168s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.392s
[verification:L54:173s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.702s
[verification:L55:173s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.007s
[verification:L56:173s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.010s
[verification:L57:173s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.552s
[verification:L58:173s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L59:210s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	37.948s
[verification:L60:210s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	2.918s
[verification:L61:210s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.023s
[verification:L62:210s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.013s
[verification:L63:210s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	5.981s
[verification:L64:210s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	1.011s
[verification:L65:210s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.502s
[verification:L66:210s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.243s
[verification:L67:210s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	10.817s
[verification:L68:210s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.253s
[verification:L69:212s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.031s
[verification:L70:212s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.006s
[verification:L71:213s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.012s
[verification:L72:215s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.830s
[verification:L73:215s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.020s
[verification:L74:215s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.091s
[verification:L75:216s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.012s
[verification:L76:276s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	60.463s
[verification:L77:276s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.265s
[verification:L78:276s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.029s
[verification:L79:276s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.266s
[verification:L80:276s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.005s
[verification:L81:276s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	45.825s
[verification:L82:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	123.766s
[verification:L83:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.921s
[verification:L84:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.628s
[verification:L85:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.224s
[verification:L86:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.910s
[verification:L87:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.089s
[verification:L88:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	13.188s
[verification:L89:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.013s
[verification:L90:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.394s
[verification:L91:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.022s
[verification:L92:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.029s
[verification:L93:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.104s
[verification:L94:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.060s
[verification:L95:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.008s
[verification:L96:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.015s
[verification:L97:400s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L98:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.014s
[verification:L99:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.504s
[verification:L100:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.005s
[verification:L101:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.674s
[verification:L102:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.072s
[verification:L103:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.187s
[verification:L104:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.038s
[verification:L105:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.425s
[verification:L106:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.355s
[verification:L107:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.021s
[verification:L108:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	10.358s
[verification:L109:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.123s
[verification:L110:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.751s
[verification:L111:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.022s
[verification:L112:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.575s
[verification:L113:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.058s
[verification:L114:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.097s
[verification:L115:400s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	17.436s
[verification:L116:402s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.432s
[verification:L117:420s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.566s
[verification:L118:420s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.137s
[verification:L119:420s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.824s
[verification:L120:420s] [32m=== make verify-go GREEN ===(B[m
[verification:L121:420s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L122:420s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L123:420s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L124:420s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L125:420s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L126:420s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L127:420s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L128:420s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L129:420s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L130:420s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L131:420s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L132:420s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L133:420s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L134:420s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L135:420s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L136:420s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L137:420s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L138:420s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L139:420s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L140:420s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L141:420s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L142:420s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
[verification:L143:420s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
[verification:L144:420s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L145:420s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L146:420s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L147:420s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L148:420s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L149:420s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L150:420s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L151:420s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L152:420s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L153:420s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L154:420s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L155:420s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L156:420s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:54: process-handle signal; verify test owns the child
[verification:L157:420s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L158:420s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L159:420s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L160:420s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L161:420s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L162:420s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L163:420s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L164:420s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L165:420s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L166:420s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L167:420s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L168:420s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L169:420s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L170:420s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L171:420s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L172:420s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L173:420s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L174:420s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L175:420s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L176:420s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L177:420s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L178:420s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L179:420s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L180:420s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L181:420s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L182:420s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L183:420s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L184:420s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L185:420s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L186:420s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L187:420s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L188:420s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L189:420s] 
[verification:L190:420s] [32m=== make verify GREEN (registry + active projects) ===(B[m

```
