# Authenticated fixed ledger writes over the private socket

Head 871ce016d6d61662ce6c1afeb6e93ebe27832588 supersedes failed c662e1f393b92390f36574407c33ee261c773cea and includes unpublished e0f1d9b8 (provider peer custody) and66114ea7 (fixed commands/canonical endpoint admission), both separately full-gate PASSED. Current head requires its own complete receipt. Published branch remains12db2ac5 until qualification and receipt-bound publication.

Service adds ledger.open/transition/claim/bind/find/close, a dedicated kernel peer context, strict envelope/params decoding, a30s handler context/40s client deadline, and fixed refusal codes. Params are endpoint/session/operation selectors, exact scope and bounded typed command; no caller seat/capsule/subject/root/binary/ref. A protected startup Coordinator.WorkLedgerStores map selects the preinstalled GitStore by canonical organization; no default store or socket configuration mutation. The route refuses operator-seat writers and unknown verbs.

Authority chain: actual kernel peer -> existing managed PeerSessionDriver.WithPeerSession -> current lifecycle.Store.WithPeerEndpoint -> NEWorganization.WithBoundWorkLedgerSession -> GitStore.AppendGuardedCommand. Current controller instance, canonical endpoint scope, binding root, exact binding ID/provider session, seat and packet grant must agree. Existing binding and ownership locks remain held. New bound-session guard closes the stale endpoint/session-selector gap even if capsule/subject persist across reassignment. Shared canonical-work helper now supplies a pure retained-binding lease check; existing review callers retain their previous API.

Writer invokes supplied authority guard after checkout acquisition, after history validation before intent/recovery sidecar writes, for offline replay return and before commit work. Guard checks context, retained binding lease, canonical endpoint lease and current process custody. The durable intent is the operation's admission point; completing an admitted local transaction is not a new provider call. A later refusal preserves its intent for a newly admitted exact retry and does not discard unknown work. No prepare-only guard bypass on replay. Existing library APIs remain for trusted admitted callers; production socket uses the guarded path.

Tests added: bound-session exact/mismatched/empty binding/provider selectors, actual lease expiry after initial admission, guard refusals before and after intent with stable one-record recovery and guarded replay. Real service socket fixture starts an actual managed Claude protocol-helper child through the actual driver, sets canonical organization binding/work packet/session and lifecycle endpoint/run, installs a fixture GitStore, and performs open/exact-replay/transition/out-of-lane refusal/close over Unix sockets. The unrelated same-UID parent is refused despite correct selectors. Fresh local clone reads the three-record attributed chain with no GitHub call. This is a deterministic protocol helper, not a paid model/provider test or live organization charter. The route has six SOW verbs only, not the full asks/rulings/messages/learnings/mirror workflow.

Limits: protected startup config/policy loader and live installation are not implemented; map injection is trusted runtime setup used by the integration fixture. No ledger read socket or cross-lane read audit yet; internal4MiB QueryChain cannot be forwarded through1MiB frames. Durable index reuse, nonSOWkinds, mirror/projection/distillation, full717/719 operational/nativeacceptance remain. Timeouts cause future guard refusal but do not prove all existing lock APIs return within a wall-clock bound. Runtime UID is trusted, not hostile same-UID containment. No live controller/worker/owner/credential/act9/nativeexecution.

Gate current plan13targetedraces+SIXDarwincompiles(addservice)+fullmakeverify, nobody on existingzeoci.

Correction871ce016: first combined gate c662e1f3 FAILED in fixture setup (organization.project_invalid) before the socket path. Schema-v1 projects require all four canonical seats; the fixture omitted operator. Added that required topology entry and explicit ValidateProject precondition. The route still refuses operator-seat writers. Fresh plan runs the failing end-to-end test first, then all13targetedracepackages/sixDarwincompiles/fullmakeverify. Priorfailedsignedreceipt and full log retained; no authority or validator weakened.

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
  "id": "ci-review-871ce016-v1",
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
{"schema":"zeo.ci-request/v1","id":"9bbc75b1c93b4c30341b5810db7b07c077497fe6ff6452b4fd6c0bd38aac76e6","plan_id":"ci-review-871ce016-v1","plan_digest":"51ca19d2a01cd3a9f80462509304b1d06abd55033810d87553ba672750f003b5","repository":"rodriveracom/zero-employee","head_sha":"871ce016d6d61662ce6c1afeb6e93ebe27832588","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"2984c85f4e02c5a5ae4009709cc8a3456336657e712612353876f0102013a2e8","generation":"ledgersocket2","created_at":"2026-09-21T16:14:33.619107Z"}

```

## receipt.json

```text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"9bbc75b1c93b4c30341b5810db7b07c077497fe6ff6452b4fd6c0bd38aac76e6","plan_id":"ci-review-871ce016-v1","plan_digest":"51ca19d2a01cd3a9f80462509304b1d06abd55033810d87553ba672750f003b5","repository":"rodriveracom/zero-employee","head_sha":"871ce016d6d61662ce6c1afeb6e93ebe27832588","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"2984c85f4e02c5a5ae4009709cc8a3456336657e712612353876f0102013a2e8","generation":"ledgersocket2","created_at":"2026-09-21T16:14:33.619107Z"},"plan_digest":"51ca19d2a01cd3a9f80462509304b1d06abd55033810d87553ba672750f003b5","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-21T16:14:43.671745Z","completed_at":"2026-09-21T16:22:37.297982Z","log_digest":"f39990e557f7d990ed2a8716b64733d73ad58d284bfbf667bb5b722dcbc9fc56","log_bytes":24297,"signature":"UQ3gEAyuzpEYioQl81HUknCGiByYkMDU0yu6qR5vbwoIvM90huCvmhDfKupw+s/5gG6L/UwuaCbxDgFoOb6EDA=="}

```

## source-publication.json

```text
{"receipt_digest":"sha256:dab5d5143ef1fdd737d9294b1ebffc687d28cd759dc37e90bfe33675149ecffc","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"9bbc75b1c93b4c30341b5810db7b07c077497fe6ff6452b4fd6c0bd38aac76e6","sha":"871ce016d6d61662ce6c1afeb6e93ebe27832588","state":"PUBLISHED"}

```

## published-ref.json

```text
{"ref":"refs/heads/principal/ci-review-reliability-20260921","node_id":"REF_kwDOTyiKvdoAM3JlZnMvaGVhZHMvcHJpbmNpcGFsL2NpLXJldmlldy1yZWxpYWJpbGl0eS0yMDI2MDkyMQ","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/ci-review-reliability-20260921","object":{"sha":"871ce016d6d61662ce6c1afeb6e93ebe27832588","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/871ce016d6d61662ce6c1afeb6e93ebe27832588"}}
```

## preflight.txt

```text
Filesystem     1K-blocks     Used Available Use% Mounted on
/dev/root       19221248 17889412   1315452  94% /
/dev/vdb1       40971488 15176624  23681432  40% /var/lib/docker
Mon Sep 21 16:14:21 UTC 2026

```

## clock-after.txt

```text
Mon Sep 21 16:22:59 UTC 2026
clock-and-custody-passed

```

## provider-peer-receipt.json

```text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"3cb2eae373ec854a50fcca71a261d13d57969633538b1fece0feb6c08a18f482","plan_id":"ci-review-e0f1d9b8-v1","plan_digest":"5bc1627eaeeeeda25a8def111acdbb561c31faa3c4f99d91f5897b9aeedc1a97","repository":"rodriveracom/zero-employee","head_sha":"e0f1d9b86ea5e0f0577c6da30c9facc67bb0fbd2","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"af67adf907021680d8945f856d8bfc6dc212d8cc569d25c9be84c0d7289de52f","generation":"ledgerpeer1","created_at":"2026-09-21T15:48:49.222627Z"},"plan_digest":"5bc1627eaeeeeda25a8def111acdbb561c31faa3c4f99d91f5897b9aeedc1a97","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-21T15:49:00.085867Z","completed_at":"2026-09-21T15:56:30.078431Z","log_digest":"2c484f93d68e210894459991fd98c59060845b1653310a939fb5ecd3ba70b8ca","log_bytes":23975,"signature":"hhENhaQ+zWx436mC14HJib3h8RlXDBu/FiblOrPowvPfhfEicwXfE1OpmdiC3TB+gSfgYRRrW8Ek9efxTyzlCg=="}

```

## fixed-command-receipt.json

```text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"f8e6bf187c110ffa1e00715fcb5c36c62c5174432383d4c0243d20283e185107","plan_id":"ci-review-66114ea7-v1","plan_digest":"b91c7b4bda4014764ab540382aee4272b4664bf786dbdbaecb5924ff81914a74","repository":"rodriveracom/zero-employee","head_sha":"66114ea70fa53fb4d089e61ae9e93fffee77ab94","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"ef80b39fdf64b00c0da83662eb236848a2a5ac735738968074703d254792e6ea","generation":"ledgercommands1","created_at":"2026-09-21T15:59:32.107583Z"},"plan_digest":"b91c7b4bda4014764ab540382aee4272b4664bf786dbdbaecb5924ff81914a74","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-21T15:59:43.896643Z","completed_at":"2026-09-21T16:07:20.762106Z","log_digest":"29832adef85b5baedf510228be51379ecbd2975ae35c244be74bf57729fcfd6b","log_bytes":23975,"signature":"82/xCFW8rEtMiX1dPBvvLcxGAAGoEvDqO6WBjP/bmG/VsDvf8oX/GN7pMjLT+ItrON/Bgj5JNdqR0lA5mTJ4Dw=="}

```

## failed-socket-receipt.json

```text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"3b772eb14a662aa5d49032b9d6af8a3d7983b8fff63b4d73863225ddea3de091","plan_id":"ci-review-c662e1f3-v1","plan_digest":"89dfbf6c7bbb0c88d080016c4b77f04dfc6e3265b39d464e5ac2deefaa6fe63d","repository":"rodriveracom/zero-employee","head_sha":"c662e1f393b92390f36574407c33ee261c773cea","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"70d5f75e122170033f5d7f16ff8987954f08347787a5851815ce7bbdc5463ea8","generation":"ledgersocket1","created_at":"2026-09-21T16:09:59.902001Z"},"plan_digest":"89dfbf6c7bbb0c88d080016c4b77f04dfc6e3265b39d464e5ac2deefaa6fe63d","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"FAILED","exit_code":1,"started_at":"2026-09-21T16:10:11.897053Z","completed_at":"2026-09-21T16:12:29.645349Z","log_digest":"3d0166908dafeb360ff19613b14977f8f23537ac973599eb1c78089d31caa26a","log_bytes":5808,"signature":"Zh8OdLzdv/NeAwEFGWxieIXVdRLe+++06Qag3V/5d0H5Cj4EiLrkYjGiQ8JXgCpE/HsJ2myw0IGFRGaZl7ZRDg=="}

```

## failed-socket.log

```text
Note: switching to 'c662e1f393b92390f36574407c33ee261c773cea'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "c662e1f393b92390f36574407c33ee261c773cea"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L10:0s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L11:0s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L12:0s] go: downloading modernc.org/sqlite v1.57.0
[verification:L13:1s] go: downloading github.com/google/uuid v1.6.0
[verification:L14:1s] go: downloading golang.org/x/text v0.14.0
[verification:L15:6s] go: downloading modernc.org/libc v1.74.4
[verification:L16:9s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L17:9s] go: downloading modernc.org/mathutil v1.7.1
[verification:L18:9s] go: downloading modernc.org/memory v1.11.0
[verification:L19:9s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L20:18s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.016s
[verification:L21:25s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.433s
[verification:L22:43s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	9.568s
[verification:L23:43s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.141s
[verification:L24:43s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.360s
[verification:L25:44s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.026s
[verification:L26:61s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	15.628s
[verification:L27:61s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	13.349s
[verification:L28:61s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.048s
[verification:L29:83s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	21.042s
[verification:L30:136s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	71.972s
[verification:L31:136s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.098s
[verification:L32:136s] 2026/09/21 16:11:42 ERROR restore Codex lifecycle endpoint failed endpoint_id=endpoint_restore error="test startup failed"
[verification:L33:136s] 2026/09/21 16:11:42 ERROR local CI held request=aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa error=ci.recovery_outcome_unavailable
[verification:L34:136s] {"time":"2026-09-21T16:12:17.9212071Z","level":"INFO","msg":"coordinator ready","socket":"/tmp/zeo-boot-576279536/service/zeo.sock"}
[verification:L35:136s] {"time":"2026-09-21T16:12:18.025630265Z","level":"ERROR","msg":"restore Codex lifecycle endpoint failed","endpoint_id":"blocked","error":"context canceled"}
[verification:L36:136s] 2026/09/21 16:12:18 ERROR restore Codex lifecycle endpoint failed endpoint_id=endpoint_fixture error="synthetic unrestorable seat"
[verification:L37:136s] --- FAIL: TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline (0.01s)
[verification:L38:136s]     work_ledger_socket_test.go:140: {0    []} organization.project_invalid
[verification:L39:136s] FAIL
[verification:L40:136s] FAIL	github.com/zeroemployeeorg/zero-employee/internal/service	38.554s
[verification:L41:136s] FAIL
uuid=01M32BPV8GKC47WCB1K1KEW8YT: exit code 1

{"level":"fatal","error":"uuid=01M32BPV8GKC47WCB1K1KEW8YT: exit code 1","time":"2026-09-21T17:12:29+01:00","message":"error running cli"}

```

## source-delta.diff

```text
diff --git a/internal/lifecycle/claude.go b/internal/lifecycle/claude.go
index 8946d296..0e0283d5 100644
--- a/internal/lifecycle/claude.go
+++ b/internal/lifecycle/claude.go
@@ -16,6 +16,7 @@ import (
 	"time"
 
 	"github.com/zeroemployeeorg/zero-employee/internal/domain"
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
 )
 
 var providerTurnPattern = regexp.MustCompile(`providerturn_[0-9a-z]{16,}`)
@@ -31,6 +32,7 @@ type ClaudeDriver struct {
 }
 
 type claudeSession struct {
+	kernelRoot    processidentity.Identity // immutable launch observation; zero refuses seat socket access
 	stopRequested atomic.Bool
 	endpoint      ActorEndpoint
 	command       *exec.Cmd
@@ -145,6 +147,7 @@ func (d *ClaudeDriver) start(ctx context.Context, endpoint ActorEndpoint, resume
 		return err
 	}
 	session := &claudeSession{endpoint: endpoint, command: command, stdin: stdin, pending: map[string]*claudePending{}, closed: make(chan struct{})}
+	session.kernelRoot, _ = processidentity.Observe(command.Process.Pid)
 	d.mu.Lock()
 	d.sessions[endpoint.EndpointID] = session
 	d.mu.Unlock()
diff --git a/internal/lifecycle/claude_test.go b/internal/lifecycle/claude_test.go
index 163b8a7c..5081c0cc 100644
--- a/internal/lifecycle/claude_test.go
+++ b/internal/lifecycle/claude_test.go
@@ -18,6 +18,8 @@ func TestClaudeManagedStreamInjectionAndReceipt(t *testing.T) {
 	}
 	now := time.Now().UTC()
 	endpoint := endpointAt(now)
+	endpoint.ControllerInstanceID = "controller-peer-fixture"
+	endpoint.ProcessIncarnation = 1
 	endpoint.ProviderSessionID = "00000000-0000-4000-8000-000000000001"
 	endpoint.Worktree = t.TempDir()
 	driver := NewClaudeDriver(os.Args[0], "-test.run=TestClaudeManagedStreamInjectionAndReceipt")
@@ -28,6 +30,7 @@ func TestClaudeManagedStreamInjectionAndReceipt(t *testing.T) {
 		t.Fatal(err)
 	}
 	defer driver.Close(endpoint.EndpointID)
+	assertLaunchedProviderPeer(t, driver, endpoint, driver.sessions[endpoint.EndpointID].command.Process.Pid)
 	command := NewCommand(endpoint, CommandStatusProbe, "decision", "report status", now)
 	injection, err := driver.Inject(context.Background(), endpoint, command, RenderControlPrompt(command, endpoint, false, 0))
 	if err != nil {
diff --git a/internal/lifecycle/codex.go b/internal/lifecycle/codex.go
index 24f6ac47..58ef3918 100644
--- a/internal/lifecycle/codex.go
+++ b/internal/lifecycle/codex.go
@@ -14,6 +14,8 @@ import (
 	"sync/atomic"
 	"syscall"
 	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
 )
 
 type CodexDriver struct {
@@ -42,6 +44,7 @@ type capacityNotice struct {
 }
 
 type codexSession struct {
+	kernelRoot       processidentity.Identity // immutable launch observation; zero refuses seat socket access
 	stopRequested    atomic.Bool
 	capacityOnce     sync.Once
 	capacityQueue    chan capacityNotice
@@ -313,6 +316,7 @@ func (d *CodexDriver) openOwned(ctx context.Context, endpoint ActorEndpoint, own
 		return nil, err
 	}
 	session := &codexSession{capacityObserver: d.CapacityObserver, endpoint: endpoint, command: command, stdin: stdin, nextID: 1, responses: map[int64]chan rpcResponse{}, turnText: map[string]string{}, results: map[string]*ProviderResult{}, closed: make(chan struct{})}
+	session.kernelRoot, _ = processidentity.Observe(command.Process.Pid)
 	if owned != nil {
 		owned(session)
 	}
diff --git a/internal/lifecycle/codex_test.go b/internal/lifecycle/codex_test.go
index 8574c066..206c3acd 100644
--- a/internal/lifecycle/codex_test.go
+++ b/internal/lifecycle/codex_test.go
@@ -17,6 +17,8 @@ func TestCodexAppServerInjectionAndReceipt(t *testing.T) {
 	}
 	now := time.Now().UTC()
 	endpoint := endpointAt(now)
+	endpoint.ControllerInstanceID = "controller-peer-fixture"
+	endpoint.ProcessIncarnation = 1
 	endpoint.Provider = ProviderCodex
 	endpoint.ProviderSessionID = "thread_exact"
 	endpoint.Model = "gpt-6"
@@ -30,6 +32,7 @@ func TestCodexAppServerInjectionAndReceipt(t *testing.T) {
 		t.Fatal(err)
 	}
 	defer driver.Close(endpoint.EndpointID)
+	assertLaunchedProviderPeer(t, driver, endpoint, driver.sessions[endpoint.EndpointID].command.Process.Pid)
 	command := NewCommand(endpoint, CommandStatusProbe, "decision", "report status", now)
 	injection, err := driver.Inject(context.Background(), endpoint, command, RenderControlPrompt(command, endpoint, false, 0))
 	if err != nil {
diff --git a/internal/lifecycle/peer_admission.go b/internal/lifecycle/peer_admission.go
new file mode 100644
index 00000000..2e0b7d32
--- /dev/null
+++ b/internal/lifecycle/peer_admission.go
@@ -0,0 +1,72 @@
+package lifecycle
+
+import (
+	"bytes"
+	"context"
+	"errors"
+)
+
+var ErrPeerAdmission = errors.New("lifecycle.peer_admission_refused")
+
+// WithPeerEndpoint fences canonical endpoint state and its exact claimed run.
+// expected must come from PeerSessionDriver's owned session, never a request.
+// The callback still needs canonical work-packet/binding/ownership admission.
+// Lock order is provider transition -> lifecycle admission -> endpoint run ->
+// organization binding -> organization ownership -> local ledger checkout.
+// No provider/network call, endpoint mutation or lifecycle reentry is permitted.
+// Invoke recheck after subsequent lock waits, immediately before local intent.
+func (s *Store) WithPeerEndpoint(ctx context.Context, expected ActorEndpoint, commit func(ActorEndpoint, func() error) error) error {
+	if commit == nil || expected.EndpointID == "" || expected.ControllerInstanceID == "" || expected.ProcessIncarnation == 0 {
+		return ErrPeerAdmission
+	}
+	release, err := s.lockAdmissionTransaction()
+	if err != nil {
+		return err
+	}
+	defer release()
+	releaseRun, err := s.lockEndpointRun(expected.EndpointID)
+	if err != nil {
+		return err
+	}
+	defer releaseRun()
+	current, err := s.Endpoint(expected.EndpointID)
+	if err != nil || current.State != EndpointActive {
+		return ErrPeerAdmission
+	}
+	events, err := s.endpointRunEventsUnlocked(expected.EndpointID)
+	if err != nil || len(events) == 0 {
+		return ErrPeerAdmission
+	}
+	run := events[len(events)-1]
+	if run.State != EndpointRunClaimed || run.ControllerID != expected.ControllerID || run.ControllerInstanceID != expected.ControllerInstanceID || run.ProcessIncarnation != expected.ProcessIncarnation || run.ProviderSessionID != expected.ProviderSessionID {
+		return ErrPeerAdmission
+	}
+	// Mutable state and lease renewal come from the canonical record under lock;
+	// all assignment identity and policy fields must still match the owned launch.
+	a, b := current, expected
+	a.ControllerInstanceID, b.ControllerInstanceID = "", ""
+	a.ProcessIncarnation, b.ProcessIncarnation = 0, 0
+	b.State = a.State
+	b.OwnershipExpiresAt = a.OwnershipExpiresAt
+	actual, err := canonicalJSON(a)
+	if err != nil {
+		return ErrPeerAdmission
+	}
+	retained, err := canonicalJSON(b)
+	if err != nil || !bytes.Equal(actual, retained) {
+		return ErrPeerAdmission
+	}
+	check := func() error {
+		if ctx.Err() != nil {
+			return ctx.Err()
+		}
+		if current.OwnershipExpiresAt.IsZero() || !s.now().Before(current.OwnershipExpiresAt) {
+			return ErrPeerAdmission
+		}
+		return nil
+	}
+	if err := check(); err != nil {
+		return err
+	}
+	return commit(current, check)
+}
diff --git a/internal/lifecycle/peer_admission_test.go b/internal/lifecycle/peer_admission_test.go
new file mode 100644
index 00000000..81077852
--- /dev/null
+++ b/internal/lifecycle/peer_admission_test.go
@@ -0,0 +1,81 @@
+package lifecycle
+
+import (
+	"context"
+	"errors"
+	"testing"
+	"time"
+)
+
+func TestPeerEndpointAdmissionFencesStateRunAndExpiry(t *testing.T) {
+	for _, mode := range []string{"current", "released", "changed-run", "changed-capsule", "changed-root", "inactive", "expired", "expiry-after-wait", "canceled"} {
+		t.Run(mode, func(t *testing.T) {
+			now := time.Now().UTC()
+			s, err := NewStore(t.TempDir())
+			if err != nil {
+				t.Fatal(err)
+			}
+			s.now = func() time.Time { return now }
+			ep := endpointAt(now)
+			ep.State = EndpointActive
+			ep.OwnershipExpiresAt = now.Add(time.Minute)
+			if mode == "inactive" {
+				ep.State = EndpointDisconnected
+			}
+			if mode == "expired" {
+				ep.OwnershipExpiresAt = now.Add(-time.Second)
+			}
+			if err := s.PutEndpoint(ep); err != nil {
+				t.Fatal(err)
+			}
+			run, err := s.ClaimEndpointRun(ep, "controller-peer")
+			if err != nil {
+				t.Fatal(err)
+			}
+			owned := ep
+			owned.ControllerInstanceID = run.ControllerInstanceID
+			owned.ProcessIncarnation = run.ProcessIncarnation
+			switch mode {
+			case "released":
+				if err := s.ReleaseEndpointRun(ep.EndpointID, run.ControllerInstanceID, run.ProcessIncarnation); err != nil {
+					t.Fatal(err)
+				}
+			case "changed-run":
+				owned.ProcessIncarnation++
+			case "changed-capsule":
+				owned.CapsuleID += "-foreign"
+			case "changed-root":
+				owned.BindingRoot += "-foreign"
+			}
+			ctx, cancel := context.WithCancel(context.Background())
+			defer cancel()
+			if mode == "canceled" {
+				cancel()
+			}
+			calls := 0
+			err = s.WithPeerEndpoint(ctx, owned, func(current ActorEndpoint, recheck func() error) error {
+				calls++
+				if current.EndpointID != ep.EndpointID || current.CapsuleID != ep.CapsuleID {
+					t.Fatal("canonical attribution changed")
+				}
+				if release, err := s.lockEndpointRun(ep.EndpointID); err == nil {
+					release()
+					t.Fatal("endpoint run not fenced")
+				} else if !errors.Is(err, ErrEndpointRunBusy) {
+					t.Fatal(err)
+				}
+				if mode == "expiry-after-wait" {
+					now = now.Add(2 * time.Minute)
+				}
+				return recheck()
+			})
+			wantCalls := mode == "current" || mode == "expiry-after-wait"
+			if (calls == 1) != wantCalls {
+				t.Fatalf("calls=%d error=%v", calls, err)
+			}
+			if (err == nil) != (mode == "current") {
+				t.Fatalf("admission result: %v", err)
+			}
+		})
+	}
+}
diff --git a/internal/lifecycle/provider_peer.go b/internal/lifecycle/provider_peer.go
new file mode 100644
index 00000000..c4b3304d
--- /dev/null
+++ b/internal/lifecycle/provider_peer.go
@@ -0,0 +1,103 @@
+package lifecycle
+
+import (
+	"context"
+	"errors"
+	"os"
+	"slices"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
+)
+
+var ErrProviderPeer = errors.New("lifecycle.provider_peer_refused")
+
+// PeerSessionDriver resolves a kernel-authenticated socket peer to a provider
+// session held by this runtime. EndpointID is a selector, never authority.
+// The callback must separately admit the canonical work session and invoke
+// recheck after its lock waits and immediately before journaling a local effect.
+// It may not invoke a provider or start/stop/rebind an endpoint. No root identity,
+// capsule, seat or provider-session identity comes from socket request fields.
+type PeerSessionDriver interface {
+	WithPeerSession(context.Context, string, processidentity.Identity, func(ActorEndpoint, func() error) error) error
+}
+
+func (d *ClaudeDriver) WithPeerSession(ctx context.Context, id string, peer processidentity.Identity, commit func(ActorEndpoint, func() error) error) error {
+	if id == "" || commit == nil {
+		return ErrProviderPeer
+	}
+	finish, err := d.transitions.begin(id)
+	if err != nil {
+		return ErrProviderPeer
+	}
+	defer finish()
+	d.mu.Lock()
+	session := d.sessions[id]
+	if session == nil {
+		d.mu.Unlock()
+		return ErrProviderPeer
+	}
+	ep := session.endpoint
+	ep.DeclaredSeats = slices.Clone(ep.DeclaredSeats)
+	d.mu.Unlock()
+	if ep.EndpointID != id || ep.Provider != ProviderClaude || ep.Mode != ModeManagedStdio || ep.ControllerInstanceID == "" || ep.ProcessIncarnation == 0 {
+		return ErrProviderPeer
+	}
+	check := func() error {
+		if session.command == nil || session.command.Process == nil || session.command.Process.Pid != session.kernelRoot.PID || session.stopRequested.Load() {
+			return ErrProviderPeer
+		}
+		return checkProviderPeer(ctx, peer, session.kernelRoot, session.closed)
+	}
+	if err := check(); err != nil {
+		return err
+	}
+	return commit(ep, check)
+}
+
+func (d *CodexDriver) WithPeerSession(ctx context.Context, id string, peer processidentity.Identity, commit func(ActorEndpoint, func() error) error) error {
+	if id == "" || commit == nil {
+		return ErrProviderPeer
+	}
+	finish, err := d.transitions.begin(id)
+	if err != nil {
+		return ErrProviderPeer
+	}
+	defer finish()
+	d.mu.Lock()
+	session := d.sessions[id]
+	if session == nil || session.startFailed {
+		d.mu.Unlock()
+		return ErrProviderPeer
+	}
+	ep := session.endpoint
+	ep.DeclaredSeats = slices.Clone(ep.DeclaredSeats)
+	d.mu.Unlock()
+	if ep.EndpointID != id || ep.Provider != ProviderCodex || ep.Mode != ModeManagedStdio || ep.ControllerInstanceID == "" || ep.ProcessIncarnation == 0 {
+		return ErrProviderPeer
+	}
+	check := func() error {
+		if session.command == nil || session.command.Process == nil || session.command.Process.Pid != session.kernelRoot.PID || session.stopRequested.Load() {
+			return ErrProviderPeer
+		}
+		return checkProviderPeer(ctx, peer, session.kernelRoot, session.closed)
+	}
+	if err := check(); err != nil {
+		return err
+	}
+	return commit(ep, check)
+}
+
+func checkProviderPeer(ctx context.Context, peer, root processidentity.Identity, closed <-chan struct{}) error {
+	if closed == nil || root.ParentPID != os.Getpid() || root.UID != uint32(os.Geteuid()) {
+		return ErrProviderPeer
+	}
+	select {
+	case <-closed:
+		return ErrProviderPeer
+	default:
+	}
+	if err := processidentity.VerifyTree(ctx, peer, root); err != nil {
+		return ErrProviderPeer
+	}
+	return nil
+}
diff --git a/internal/lifecycle/provider_peer_test.go b/internal/lifecycle/provider_peer_test.go
new file mode 100644
index 00000000..0bf6126c
--- /dev/null
+++ b/internal/lifecycle/provider_peer_test.go
@@ -0,0 +1,124 @@
+package lifecycle
+
+import (
+	"context"
+	"errors"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
+)
+
+func assertLaunchedProviderPeer(t *testing.T, driver PeerSessionDriver, endpoint ActorEndpoint, pid int) {
+	t.Helper()
+	peer, err := processidentity.Observe(pid)
+	if err != nil {
+		t.Fatal(err)
+	}
+	calls := 0
+	err = driver.WithPeerSession(context.Background(), endpoint.EndpointID, peer, func(canonical ActorEndpoint, recheck func() error) error {
+		calls++
+		if !sameProviderFence(canonical, endpoint) {
+			t.Fatal("launched provider attribution changed")
+		}
+		return recheck()
+	})
+	if err != nil || calls != 1 {
+		t.Fatalf("launched provider peer not admitted: %v, calls=%d", err, calls)
+	}
+}
+
+func TestProviderPeerRequiresOwnedLiveIncarnationAndRetainsTransitionFence(t *testing.T) {
+	for _, provider := range []Provider{ProviderClaude, ProviderCodex} {
+		for _, mode := range []string{"authorized", "foreign-peer", "reused-root", "closed", "stopping", "missing", "unfenced", "recheck-stopped", "recheck-exited"} {
+			t.Run(string(provider)+"/"+mode, func(t *testing.T) {
+				child := ownedChild(t)
+				root, err := processidentity.Observe(child.Process.Pid)
+				if err != nil {
+					t.Fatal(err)
+				}
+				peer := root
+				if mode == "foreign-peer" {
+					other := ownedChild(t)
+					peer, err = processidentity.Observe(other.Process.Pid)
+					if err != nil {
+						t.Fatal(err)
+					}
+				}
+				ep := ActorEndpoint{EndpointID: "endpoint-ledger", Provider: provider, Mode: ModeManagedStdio, ControllerInstanceID: "controller-live", ProcessIncarnation: 1, Seat: "master", DeclaredSeats: []string{"master", "sparring"}}
+				if mode == "unfenced" {
+					ep.ProcessIncarnation = 0
+				}
+				closed := make(chan struct{})
+				if mode == "closed" {
+					close(closed)
+				}
+				if mode == "reused-root" {
+					root.Birth += "-different"
+				}
+				var driver PeerSessionDriver
+				var stop func()
+				var closeEndpoint func() error
+				var original func() ActorEndpoint
+				if provider == ProviderClaude {
+					d := NewClaudeDriver("unused")
+					s := &claudeSession{endpoint: ep, command: child, kernelRoot: root, closed: closed}
+					if mode != "missing" {
+						d.sessions[ep.EndpointID] = s
+					}
+					stop = func() { s.stopRequested.Store(true) }
+					driver = d
+					closeEndpoint = func() error { return d.Close(ep.EndpointID) }
+					original = func() ActorEndpoint { return s.endpoint }
+				} else {
+					d := NewCodexDriver("unused")
+					s := &codexSession{endpoint: ep, command: child, kernelRoot: root, closed: closed}
+					if mode != "missing" {
+						d.sessions[ep.EndpointID] = s
+					}
+					stop = func() { s.stopRequested.Store(true) }
+					driver = d
+					closeEndpoint = func() error { return d.Close(ep.EndpointID) }
+					original = func() ActorEndpoint { return s.endpoint }
+				}
+				if mode == "stopping" {
+					stop()
+				}
+				calls := 0
+				err = driver.WithPeerSession(context.Background(), ep.EndpointID, peer, func(canonical ActorEndpoint, recheck func() error) error {
+					calls++
+					if canonical.Seat != "master" {
+						t.Fatal("wrong canonical attribution")
+					}
+					canonical.DeclaredSeats[0] = "forged"
+					if original().DeclaredSeats[0] != "master" {
+						t.Fatal("callback aliased custody")
+					}
+					if closeEndpoint() == nil {
+						t.Fatal("provider transition was not fenced")
+					}
+					if mode == "recheck-stopped" {
+						stop()
+					}
+					if mode == "recheck-exited" {
+						if err := child.Process.Kill(); err != nil {
+							t.Fatal(err)
+						}
+						_ = child.Wait()
+					}
+					return recheck()
+				})
+				entered := mode == "authorized" || mode == "recheck-stopped" || mode == "recheck-exited"
+				if (calls == 1) != entered {
+					t.Fatalf("callback count %d error %v", calls, err)
+				}
+				if mode == "authorized" {
+					if err != nil {
+						t.Fatal(err)
+					}
+				} else if !errors.Is(err, ErrProviderPeer) {
+					t.Fatalf("unexpected admission result: %v", err)
+				}
+			})
+		}
+	}
+}
diff --git a/internal/organization/review_attempt.go b/internal/organization/review_attempt.go
index a7edb33f..b3072662 100644
--- a/internal/organization/review_attempt.go
+++ b/internal/organization/review_attempt.go
@@ -152,6 +152,15 @@ func (s Store) withReviewSession(project Project, sessionID, capsule string, sub
 }
 
 func (s Store) withCanonicalWorkSession(project Project, sessionID, capsule string, subject int64, diagnostic string, commit func(WorkPacket, DeliverySession) error) (Receipt, error) {
+	if commit == nil {
+		return refused(sessionID, errors.New("organization."+diagnostic+"_commit_missing")), nil
+	}
+	return s.withGuardedCanonicalWorkSession(project, sessionID, capsule, subject, diagnostic, func(packet WorkPacket, session DeliverySession, _ func() error) error {
+		return commit(packet, session)
+	})
+}
+
+func (s Store) withGuardedCanonicalWorkSession(project Project, sessionID, capsule string, subject int64, diagnostic string, commit func(WorkPacket, DeliverySession, func() error) error) (Receipt, error) {
 	failure := func(suffix string) error { return errors.New("organization." + diagnostic + "_" + suffix) }
 	if commit == nil {
 		return refused(sessionID, failure("commit_missing")), nil
@@ -199,7 +208,7 @@ func (s Store) withCanonicalWorkSession(project Project, sessionID, capsule stri
 			if err := reviewWriterBindingCurrent(expected); err != nil {
 				return err
 			}
-			return commit(packet, session)
+			return commit(packet, session, func() error { return reviewWriterBindingCurrent(expected) })
 		})
 	})
 	return permission, err
diff --git a/internal/organization/work_ledger.go b/internal/organization/work_ledger.go
index cb5f1ee8..6af1ee8c 100644
--- a/internal/organization/work_ledger.go
+++ b/internal/organization/work_ledger.go
@@ -7,6 +7,28 @@ import (
 	"github.com/zeroemployeeorg/zero-employee/internal/workledger"
 )
 
+// WithBoundWorkLedgerSession ties the session selector to the exact binding and
+// provider session obtained from runtime-owned process custody. Matching capsule
+// or subject alone cannot authorize a session from a replacement provider.
+// commit must pass recheck into the guarded writer so lease expiry is checked
+// after checkout contention and history validation. Existing locks remain held.
+func (s Store) WithBoundWorkLedgerSession(project Project, sessionID string, scope workledger.Scope, verb, capsule string, subject int64, bindingID, providerSessionID string, commit func(workledger.Scope, string, func() error) error) (Receipt, error) {
+	if commit == nil || scope.Validate() != nil || bindingID == "" || providerSessionID == "" {
+		return refused(sessionID, errors.New("organization.work_ledger_request_invalid")), nil
+	}
+	return s.withGuardedCanonicalWorkSession(project, sessionID, capsule, subject, "work_ledger", func(packet WorkPacket, session DeliverySession, recheck func() error) error {
+		if session.BindingEventID != bindingID || session.ProviderSessionID != providerSessionID {
+			return errors.New("organization.work_ledger_actor_mismatch")
+		}
+		if packet.WorkLedgerAdmission == nil || !packet.WorkLedgerAdmission.Allows(scope, verb) {
+			return errors.New("organization.work_ledger_scope_refused")
+		}
+		canonical := packet.WorkLedgerAdmission.Scope
+		canonical.Issues = slices.Clone(canonical.Issues)
+		return commit(canonical, session.Seat, recheck)
+	})
+}
+
 // WithWorkLedgerSession admits a local ledger commit against the retained work
 // packet and the current seat and ownership fences. The caller supplies the
 // authenticated capsule/subject from runtime custody, never from a payload.
diff --git a/internal/organization/work_ledger_test.go b/internal/organization/work_ledger_test.go
index d2f98e75..1c92cec7 100644
--- a/internal/organization/work_ledger_test.go
+++ b/internal/organization/work_ledger_test.go
@@ -235,3 +235,36 @@ func TestWorkLedgerWriterLeaseExpiresWhileWaitingForOwnership(t *testing.T) {
 		t.Fatal("expired lease produced ledger effect", err)
 	}
 }
+
+func TestBoundWorkLedgerSessionRequiresExactProviderAndBinding(t *testing.T) {
+	s, p, b, packet, session := workLedgerFixture(t, time.Time{})
+	for _, ids := range [][2]string{{b.EventID, b.ProviderSessionID}, {"different-binding", b.ProviderSessionID}, {b.EventID, "different-provider"}, {"", b.ProviderSessionID}} {
+		calls := 0
+		receipt, err := s.WithBoundWorkLedgerSession(p, session.SessionID, packet.WorkLedgerAdmission.Scope, "open", b.CapsuleID, b.GitHubSubjectID, ids[0], ids[1], func(scope workledger.Scope, seat string, recheck func() error) error { calls++; return recheck() })
+		expected := ids[0] == b.EventID && ids[1] == b.ProviderSessionID
+		if expected {
+			if err != nil || receipt.Decision != "AUTHORIZED" || calls != 1 {
+				t.Fatal(receipt, err, calls)
+			}
+		} else if calls != 0 || (err == nil && receipt.Decision != "REFUSED") {
+			t.Fatal("foreign driver session admitted", receipt, err, calls)
+		}
+	}
+}
+
+func TestBoundWorkLedgerRecheckDetectsExpiryAfterAdmission(t *testing.T) {
+	expiry := time.Now().UTC().Add(3 * time.Second)
+	s, p, b, packet, session := workLedgerFixture(t, expiry)
+	calls := 0
+	_, err := s.WithBoundWorkLedgerSession(p, session.SessionID, packet.WorkLedgerAdmission.Scope, "open", b.CapsuleID, b.GitHubSubjectID, b.EventID, b.ProviderSessionID, func(_ workledger.Scope, _ string, recheck func() error) error {
+		calls++
+		if err := recheck(); err != nil {
+			t.Fatal("fixture expired before wait", err)
+		}
+		time.Sleep(time.Until(expiry) + 20*time.Millisecond)
+		return recheck()
+	})
+	if err == nil || calls != 1 {
+		t.Fatalf("expired binding was not refused: %v calls=%d", err, calls)
+	}
+}
diff --git a/internal/processidentity/identity_test.go b/internal/processidentity/identity_test.go
index 619beb56..de217f09 100644
--- a/internal/processidentity/identity_test.go
+++ b/internal/processidentity/identity_test.go
@@ -3,6 +3,7 @@
 package processidentity
 
 import (
+	"context"
 	"net"
 	"os"
 	"os/exec"
@@ -65,6 +66,17 @@ func TestUnixPeerIdentityComesFromConnectingChild(t *testing.T) {
 		conn.Close()
 		t.Fatalf("peer was not connecting child: %+v", identity)
 	}
+	rootIdentity, err := Observe(os.Getpid())
+	if err != nil || VerifyTree(context.Background(), identity, rootIdentity) != nil {
+		conn.Close()
+		t.Fatalf("kernel peer descendant unproven: %v", err)
+	}
+	wrongRoot := rootIdentity
+	wrongRoot.Birth += "-different"
+	if VerifyTree(context.Background(), identity, wrongRoot) == nil {
+		conn.Close()
+		t.Fatal("kernel peer accepted under a reused root")
+	}
 	conn.Close()
 	if err := child.Wait(); err != nil {
 		t.Fatal(err)
diff --git a/internal/processidentity/tree.go b/internal/processidentity/tree.go
new file mode 100644
index 00000000..56513315
--- /dev/null
+++ b/internal/processidentity/tree.go
@@ -0,0 +1,61 @@
+package processidentity
+
+import (
+	"context"
+	"errors"
+)
+
+var ErrTree = errors.New("processidentity.tree_unproven")
+
+// VerifyTree proves the current peer belongs to the retained root incarnation.
+// Root is captured by the launcher, never selected from request data. Exec in
+// the root process is permitted; its PID, birth, UID and parent must stay fixed.
+// Every observed link is checked again before return, including executable
+// identity during this observation. Reparented/orphaned tools are refused.
+// This is a process fence, not a grant of organizational or work authority.
+func VerifyTree(ctx context.Context, peer, root Identity) error {
+	return verifyTree(ctx, peer, root, Observe)
+}
+
+func verifyTree(ctx context.Context, peer, root Identity, observe func(int) (Identity, error)) error {
+	if peer.PID < 1 || root.PID < 1 || peer.Birth == "" || root.Birth == "" || peer.Executable == "" || root.Executable == "" || peer.UID != root.UID {
+		return ErrTree
+	}
+	chain := make([]Identity, 0, 8)
+	seen := make(map[int]bool)
+	pid := peer.PID
+	for len(chain) < 64 {
+		if ctx.Err() != nil {
+			return ctx.Err()
+		}
+		if pid < 1 || seen[pid] {
+			return ErrTree
+		}
+		current, err := observe(pid)
+		if err != nil || current.PID != pid || current.UID != root.UID || current.Birth == "" || current.Executable == "" {
+			return ErrTree
+		}
+		if len(chain) == 0 && current != peer {
+			return ErrTree
+		}
+		seen[pid] = true
+		chain = append(chain, current)
+		if pid == root.PID {
+			if current.Birth != root.Birth || current.ParentPID != root.ParentPID {
+				return ErrTree
+			}
+			for i := len(chain) - 1; i >= 0; i-- {
+				if ctx.Err() != nil {
+					return ctx.Err()
+				}
+				confirmed, err := observe(chain[i].PID)
+				if err != nil || confirmed != chain[i] {
+					return ErrTree
+				}
+			}
+			return nil
+		}
+		pid = current.ParentPID
+	}
+	return ErrTree
+}
diff --git a/internal/processidentity/tree_test.go b/internal/processidentity/tree_test.go
new file mode 100644
index 00000000..ff8d31f5
--- /dev/null
+++ b/internal/processidentity/tree_test.go
@@ -0,0 +1,64 @@
+package processidentity
+
+import (
+	"context"
+	"errors"
+	"fmt"
+	"testing"
+)
+
+func TestTreeRevalidatesEveryIncarnationAndParent(t *testing.T) {
+	root := Identity{PID: 10, UID: 100, ParentPID: 1, Birth: "root", Executable: "/launcher"}
+	middle := Identity{PID: 20, UID: 100, ParentPID: 10, Birth: "middle", Executable: "/tool"}
+	peer := Identity{PID: 30, UID: 100, ParentPID: 20, Birth: "peer", Executable: "/client"}
+	for _, mode := range []string{"valid", "root-exec", "root-reused", "peer-reused", "reparented", "foreign-uid", "cycle", "vanished", "changed-on-recheck", "canceled", "depth"} {
+		t.Run(mode, func(t *testing.T) {
+			ctx, cancel := context.WithCancel(context.Background())
+			defer cancel()
+			processes := map[int]Identity{10: root, 20: middle, 30: peer}
+			mutate := func(pid int, f func(*Identity)) { v := processes[pid]; f(&v); processes[pid] = v }
+			switch mode {
+			case "root-exec":
+				mutate(10, func(v *Identity) { v.Executable = "/engine" })
+			case "root-reused":
+				mutate(10, func(v *Identity) { v.Birth = "other" })
+			case "peer-reused":
+				mutate(30, func(v *Identity) { v.Birth = "other" })
+			case "reparented":
+				mutate(20, func(v *Identity) { v.ParentPID = 1 })
+			case "foreign-uid":
+				mutate(20, func(v *Identity) { v.UID++ })
+			case "cycle":
+				mutate(20, func(v *Identity) { v.ParentPID = 30 })
+			case "vanished":
+				delete(processes, 20)
+			case "canceled":
+				cancel()
+			case "depth":
+				mutate(20, func(v *Identity) { v.ParentPID = 100 })
+				for i := 100; i < 170; i++ {
+					processes[i] = Identity{PID: i, UID: 100, ParentPID: i + 1, Birth: fmt.Sprint(i), Executable: "/tool"}
+				}
+			}
+			calls := map[int]int{}
+			err := verifyTree(ctx, peer, root, func(pid int) (Identity, error) {
+				calls[pid]++
+				v, ok := processes[pid]
+				if !ok {
+					return Identity{}, errors.New("gone")
+				}
+				if mode == "changed-on-recheck" && pid == 20 && calls[pid] == 2 {
+					v.Birth = "reused"
+				}
+				return v, nil
+			})
+			want := mode == "valid" || mode == "root-exec"
+			if (err == nil) != want {
+				t.Fatalf("tree admission: %v", err)
+			}
+			if want && (calls[10] != 2 || calls[20] != 2 || calls[30] != 2) {
+				t.Fatalf("unchecked chain: %v", calls)
+			}
+		})
+	}
+}
diff --git a/internal/service/api.go b/internal/service/api.go
index 66e7f40a..5ad8b9f3 100644
--- a/internal/service/api.go
+++ b/internal/service/api.go
@@ -14,6 +14,7 @@ import (
 	"sync"
 	"time"
 
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
 	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
 )
 
@@ -131,7 +132,11 @@ func (s *APIServer) serveConn(ctx context.Context, conn *net.UnixConn) {
 		_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, RequestID: request.RequestID, Error: &ErrorEnvelope{Code: "unsupported_version", Message: "unsupported api_version"}}))
 		return
 	}
-	if strings.HasPrefix(request.Method, "architect.") || strings.HasPrefix(request.Method, "terminal.") || strings.HasPrefix(request.Method, "console.") || strings.HasPrefix(request.Method, "project.") || request.Method == "operator.request" {
+	if strings.HasPrefix(request.Method, "ledger.") && authorityjson.Decode(payload, &request) != nil {
+		_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, RequestID: request.RequestID, Error: &ErrorEnvelope{Code: "ledger.request_invalid", Message: "invalid ledger envelope"}}))
+		return
+	}
+	if strings.HasPrefix(request.Method, "ledger.") || strings.HasPrefix(request.Method, "architect.") || strings.HasPrefix(request.Method, "terminal.") || strings.HasPrefix(request.Method, "console.") || strings.HasPrefix(request.Method, "project.") || request.Method == "operator.request" {
 		peer, err := processidentity.Peer(conn)
 		if err != nil {
 			prefix := strings.SplitN(request.Method, ".", 2)[0]
@@ -146,11 +151,13 @@ func (s *APIServer) serveConn(ctx context.Context, conn *net.UnixConn) {
 			ctx, cancel = context.WithCancel(ctx)
 			defer cancel()
 			go func() { var extra [1]byte; _, _ = conn.Read(extra[:]); cancel() }()
+		} else if strings.HasPrefix(request.Method, "ledger.") {
+			ctx = context.WithValue(ctx, workLedgerPeerKey{}, peer)
 		} else {
 			ctx = context.WithValue(ctx, terminalPeerKey{}, peer)
 		}
 	}
-	if strings.HasPrefix(request.Method, "terminal.") {
+	if strings.HasPrefix(request.Method, "terminal.") || strings.HasPrefix(request.Method, "ledger.") {
 		budget := 30 * time.Second
 		if request.Method == "terminal.activate" {
 			budget = TerminalActivationHandlerBudget
@@ -191,6 +198,9 @@ func Call(ctx context.Context, socketPath string, request RequestEnvelope) (Resp
 		}
 	}
 	budget := 10 * time.Second
+	if strings.HasPrefix(request.Method, "ledger.") {
+		budget = 40 * time.Second
+	}
 	if request.Method == "operator.request" || strings.HasPrefix(request.Method, "project.") {
 		budget = 3 * time.Minute
 	}
diff --git a/internal/service/coordinator.go b/internal/service/coordinator.go
index 7f786de4..6147605e 100644
--- a/internal/service/coordinator.go
+++ b/internal/service/coordinator.go
@@ -30,9 +30,13 @@ import (
 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
 	"github.com/zeroemployeeorg/zero-employee/internal/standingrecovery"
 	"github.com/zeroemployeeorg/zero-employee/internal/store"
+	"github.com/zeroemployeeorg/zero-employee/internal/workledger"
 )
 
 type Coordinator struct {
+	// WorkLedgerStores is installed by protected runtime startup, keyed by
+	// organization. Socket callers cannot supply or replace store configuration.
+	WorkLedgerStores map[string]*workledger.GitStore
 	// RecoveryScopes is fixed by protected startup configuration after admission.
 	// It is never loaded from provider/worker request parameters.
 	RecoveryScopes         map[string]standingrecovery.Store
@@ -325,6 +329,9 @@ func (c *Coordinator) Recover() error {
 }
 
 func (c *Coordinator) handle(ctx context.Context, request RequestEnvelope) ResponseEnvelope {
+	if strings.HasPrefix(request.Method, "ledger.") {
+		return c.handleWorkLedger(ctx, request)
+	}
 	if strings.HasPrefix(request.Method, "console.") {
 		return c.handleConsoleView(ctx, request)
 	}
diff --git a/internal/service/work_ledger.go b/internal/service/work_ledger.go
new file mode 100644
index 00000000..2e7a73a1
--- /dev/null
+++ b/internal/service/work_ledger.go
@@ -0,0 +1,106 @@
+package service
+
+import (
+	"context"
+	"encoding/json"
+	"errors"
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
+type workLedgerPeerKey struct{}
+type workLedgerRequest struct {
+	EndpointID  string           `json:"endpoint_id"`
+	SessionID   string           `json:"session_id"`
+	OperationID string           `json:"operation_id"`
+	Scope       workledger.Scope `json:"scope"`
+	Command     json.RawMessage  `json:"command"`
+}
+
+var errWorkLedgerRefused = errors.New("ledger.authority_or_command_refused")
+
+func (c *Coordinator) handleWorkLedger(ctx context.Context, request RequestEnvelope) ResponseEnvelope {
+	peer, ok := ctx.Value(workLedgerPeerKey{}).(processidentity.Identity)
+	if !ok {
+		return responseError("ledger.peer_required", errWorkLedgerRefused)
+	}
+	verb := strings.TrimPrefix(request.Method, "ledger.")
+	switch verb {
+	case "open", "transition", "claim", "bind", "find", "close":
+	default:
+		return responseError("ledger.method_refused", errWorkLedgerRefused)
+	}
+	var input workLedgerRequest
+	if authorityjson.Decode(request.Params, &input) != nil || domain.ValidateID(input.EndpointID, "endpoint") != nil || input.SessionID == "" || input.OperationID == "" || input.Scope.Validate() != nil || len(input.Command) > workledger.MaxCommandBytes {
+		return responseError("ledger.request_invalid", errWorkLedgerRefused)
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
+	var result workledger.AppendReceipt
+	err = driver.WithPeerSession(ctx, input.EndpointID, peer, func(owned lifecycle.ActorEndpoint, peerCurrent func() error) error {
+		if owned.ControllerInstanceID != c.controllerInstanceID || owned.Seat == "operator" {
+			return errWorkLedgerRefused
+		}
+		return c.lifecycle.Store.WithPeerEndpoint(ctx, owned, func(endpoint lifecycle.ActorEndpoint, endpointCurrent func() error) error {
+			if endpoint.OrganizationID != input.Scope.Organization || endpoint.ProjectID != input.Scope.Project || endpoint.BindingRoot == "" {
+				return errWorkLedgerRefused
+			}
+			writer := c.WorkLedgerStores[endpoint.OrganizationID]
+			if writer == nil {
+				return errWorkLedgerRefused
+			}
+			version := endpoint.BindingSchemaVersion
+			if version == 0 {
+				version = organization.SchemaVersion
+			}
+			project := organization.Project{SchemaVersion: version, OrganizationID: endpoint.OrganizationID, ProjectID: endpoint.ProjectID, Seats: endpoint.DeclaredSeats}
+			journal := organization.Store{Root: endpoint.BindingRoot}
+			admission, err := journal.WithBoundWorkLedgerSession(project, input.SessionID, input.Scope, verb, endpoint.CapsuleID, endpoint.ExternalSubjectID, endpoint.BindingID, endpoint.ProviderSessionID, func(scope workledger.Scope, seat string, bindingCurrent func() error) error {
+				if seat != endpoint.Seat {
+					return errWorkLedgerRefused
+				}
+				guard := func() error {
+					if ctx.Err() != nil {
+						return ctx.Err()
+					}
+					if err := bindingCurrent(); err != nil {
+						return err
+					}
+					if err := endpointCurrent(); err != nil {
+						return err
+					}
+					return peerCurrent()
+				}
+				var err error
+				result, err = writer.AppendGuardedCommand(ctx, scope, seat, "runtime-session:"+input.SessionID, input.OperationID, verb, input.Command, guard)
+				return err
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
new file mode 100644
index 00000000..435429ca
--- /dev/null
+++ b/internal/service/work_ledger_socket_test.go
@@ -0,0 +1,239 @@
+package service
+
+import (
+	"bufio"
+	"context"
+	"encoding/json"
+	"os"
+	"os/exec"
+	"path/filepath"
+	"reflect"
+	"strings"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/domain"
+	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
+	"github.com/zeroemployeeorg/zero-employee/internal/organization"
+	"github.com/zeroemployeeorg/zero-employee/internal/workledger"
+)
+
+type ledgerSocketFixture struct {
+	Socket, Result string
+	Input          workLedgerRequest
+}
+type ledgerSocketOutcome struct {
+	Replies []ResponseEnvelope
+	Error   string
+}
+
+func TestLedgerSocketProviderHelper(t *testing.T) {
+	path := os.Getenv("ZEO_LEDGER_SOCKET_FIXTURE")
+	if path == "" {
+		return
+	}
+	data, err := os.ReadFile(path)
+	if err != nil {
+		t.Fatal(err)
+	}
+	var fixture ledgerSocketFixture
+	if json.Unmarshal(data, &fixture) != nil {
+		t.Fatal("invalid fixture")
+	}
+	scanner := bufio.NewScanner(os.Stdin)
+	if !scanner.Scan() {
+		t.Fatal("provider trigger missing")
+	}
+	result := ledgerSocketOutcome{}
+	call := func(verb, id string, command any, foreign bool) bool {
+		input := fixture.Input
+		input.OperationID = id
+		input.Command, _ = json.Marshal(command)
+		if foreign {
+			input.Scope.Issues = []int{999}
+		}
+		params, _ := json.Marshal(input)
+		reply, err := Call(context.Background(), fixture.Socket, RequestEnvelope{APIVersion: 1, RequestID: id, Method: "ledger." + verb, Params: params})
+		if err != nil {
+			result.Error = err.Error()
+			return false
+		}
+		result.Replies = append(result.Replies, reply)
+		return true
+	}
+	open := workledger.OpenCommand{Title: "Socket work", DoneWhen: "A managed seat writes a complete offline chain.", Body: "# Socket charter\n"}
+	ok := call("open", "open", open, false) && call("open", "open", open, false) && call("transition", "progress", workledger.StateCommand{Status: "PROGRESS", Reason: "Work via the private socket."}, false) && call("transition", "foreign", workledger.StateCommand{Status: "PROGRESS", Reason: "Must refuse another lane."}, true)
+	if ok {
+		encoded, _ := json.Marshal(result.Replies[0].Result)
+		var receipt workledger.AppendReceipt
+		_ = json.Unmarshal(encoded, &receipt)
+		call("close", "close", workledger.StateCommand{Status: "CLOSEOUT", Reason: "Retain the fixture source chain.", Evidence: []string{receipt.RecordDigest}}, false)
+	}
+	encoded, _ := json.Marshal(result)
+	if err := os.WriteFile(fixture.Result, encoded, 0600); err != nil {
+		t.Fatal(err)
+	}
+	// Keep this managed provider alive through every response/readback.
+	scanner.Scan()
+}
+
+func ledgerSocketGit(t *testing.T, root string, args ...string) string {
+	t.Helper()
+	binary, err := exec.LookPath("git")
+	if err != nil {
+		t.Fatal(err)
+	}
+	ctx, cancel := context.WithTimeout(context.Background(), 20*time.Second)
+	defer cancel()
+	cmd := exec.CommandContext(ctx, binary, append([]string{"-C", root}, args...)...)
+	cmd.Env = []string{"PATH=/usr/bin:/bin", "HOME=/nonexistent", "GIT_CONFIG_NOSYSTEM=1", "GIT_CONFIG_GLOBAL=/dev/null", "GIT_AUTHOR_NAME=Fixture", "GIT_AUTHOR_EMAIL=fixture@example.invalid", "GIT_COMMITTER_NAME=Fixture", "GIT_COMMITTER_EMAIL=fixture@example.invalid"}
+	out, err := cmd.CombinedOutput()
+	if err != nil {
+		t.Fatalf("git fixture %v: %v %s", args, err, out)
+	}
+	return strings.TrimSpace(string(out))
+}
+func TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline(t *testing.T) {
+	root, err := os.MkdirTemp("/tmp", "zeo-ledger-")
+	if err != nil {
+		t.Fatal(err)
+	}
+	defer os.RemoveAll(root)
+	root, err = filepath.EvalSymlinks(root)
+	if err != nil {
+		t.Fatal(err)
+	}
+	recordRoot := filepath.Join(root, "records")
+	if err := os.Mkdir(recordRoot, 0700); err != nil {
+		t.Fatal(err)
+	}
+	ledgerSocketGit(t, recordRoot, "init", "-b", "ledger")
+	if err := os.WriteFile(filepath.Join(recordRoot, "README.md"), []byte("Isolated ledger fixture\n"), 0644); err != nil {
+		t.Fatal(err)
+	}
+	ledgerSocketGit(t, recordRoot, "add", "README.md")
+	ledgerSocketGit(t, recordRoot, "commit", "-m", "Initialize fixture")
+	ledgerSocketGit(t, recordRoot, "remote", "add", "origin", "https://github.com/owner/org.git")
+	scope := workledger.Scope{Organization: "org", Project: "project", Stream: "work-ledger", Number: 1, WorkRepository: "owner/runtime", RecordRepository: "owner/org", Issues: []int{717, 719}}
+	binary, err := exec.LookPath("git")
+	if err != nil {
+		t.Fatal(err)
+	}
+	config := workledger.GitStoreConfig{Root: recordRoot, GitBinary: binary, Ref: "refs/heads/ledger", Organization: scope.Organization, RecordRepository: scope.RecordRepository}
+	writer, err := workledger.NewGitStore(context.Background(), config)
+	if err != nil {
+		t.Fatal(err)
+	}
+	project := organization.Project{SchemaVersion: 1, OrganizationID: scope.Organization, ProjectID: scope.Project, Seats: []string{"operator", "principal", "master", "sparring"}}
+	if err := organization.ValidateProject(project); err != nil {
+		t.Fatal("invalid canonical project fixture", err)
+	}
+	journal := organization.Store{Root: filepath.Join(root, "organization")}
+	if err := os.Mkdir(journal.Root, 0700); err != nil {
+		t.Fatal(err)
+	}
+	now := time.Now().UTC()
+	binding := organization.BindingEvent{SchemaVersion: 1, EventID: "binding-ledger", OrganizationID: scope.Organization, ProjectID: scope.Project, Seat: "master", LeaseEpoch: 1, RuntimeID: "runtime-ledger", ProviderSessionID: "00000000-0000-4000-8000-000000000001", CapsuleID: "capsule-ledger", GitHubSubjectID: 103, RecordedAt: now.Format(time.RFC3339Nano)}
+	check := func(r organization.Receipt, e error) {
+		t.Helper()
+		if e != nil || r.Decision != "AUTHORIZED" {
+			t.Fatal(r, e)
+		}
+	}
+	check(journal.Bind(project, binding))
+	packet := organization.WorkPacket{SchemaVersion: 1, PacketID: "packet-ledger", Organization: scope.Organization, ProjectID: scope.Project, OwnerSeat: binding.Seat, MandateRefs: []string{"fixture-mandate"}, Scope: []string{"ledger"}, AcceptanceRefs: []string{"offline-chain"}, Baselines: []string{"charter"}, OwnershipKey: "ledger-work", AuthorizationID: "fixture-admission", WorkLedgerAdmission: &workledger.Admission{Schema: "zeo.work-ledger-admission/v1", Scope: scope, Verbs: []string{"close", "open", "transition"}}}
+	check(journal.AdmitPacket(project, packet, binding.CapsuleID, binding.GitHubSubjectID))
+	session := organization.DeliverySession{SchemaVersion: 1, SessionID: "session-ledger", PacketID: packet.PacketID, Seat: binding.Seat, BindingEventID: binding.EventID, ProviderSessionID: binding.ProviderSessionID, OpenedAt: now.Format(time.RFC3339Nano)}
+	check(journal.OpenSession(project, packet, session, binding.CapsuleID, binding.GitHubSubjectID))
+	store, err := lifecycle.NewStore(root)
+	if err != nil {
+		t.Fatal(err)
+	}
+	ep := lifecycle.ActorEndpoint{SchemaVersion: 1, EndpointID: domain.MustNewID("endpoint"), OrganizationID: scope.Organization, ProjectID: scope.Project, Seat: binding.Seat, BindingID: binding.EventID, BindingRoot: journal.Root, BindingSchemaVersion: 1, DeclaredSeats: project.Seats, LeaseEpoch: 1, RuntimeID: binding.RuntimeID, CapsuleID: binding.CapsuleID, ExternalSubjectID: binding.GitHubSubjectID, Provider: lifecycle.ProviderClaude, ProviderSessionID: binding.ProviderSessionID, Mode: lifecycle.ModeManagedStdio, ControllerID: "controller-ledger", Generation: 1, Worktree: recordRoot, Model: "sonnet", State: lifecycle.EndpointActive, RegisteredAt: now, OwnershipExpiresAt: now.Add(time.Hour)}
+	if err := store.PutEndpoint(ep); err != nil {
+		t.Fatal(err)
+	}
+	run, err := store.ClaimEndpointRun(ep, "controller-instance-ledger")
+	if err != nil {
+		t.Fatal(err)
+	}
+	ep.ControllerInstanceID = run.ControllerInstanceID
+	ep.ProcessIncarnation = run.ProcessIncarnation
+	driver := lifecycle.NewClaudeDriver(os.Args[0], "-test.run=^TestLedgerSocketProviderHelper$")
+	driver.AcceptanceTimeout = time.Millisecond
+	c := &Coordinator{RuntimeRoot: root, controllerInstanceID: run.ControllerInstanceID, WorkLedgerStores: map[string]*workledger.GitStore{scope.Organization: writer}, lifecycle: &lifecycle.Controller{Store: store, Drivers: map[lifecycle.Provider]lifecycle.Driver{lifecycle.ProviderClaude: driver}}}
+	api := NewAPIServer(root, c.handle)
+	if err := api.Listen(); err != nil {
+		t.Fatal(err)
+	}
+	ctx, cancel := context.WithCancel(context.Background())
+	defer cancel()
+	defer api.Close()
+	served := make(chan error, 1)
+	go func() { served <- api.Serve(ctx) }()
+	defer func() { cancel(); api.Close(); <-served }()
+	fixture := ledgerSocketFixture{Socket: api.SocketPath(), Result: filepath.Join(root, "result.json"), Input: workLedgerRequest{EndpointID: ep.EndpointID, SessionID: session.SessionID, Scope: scope}}
+	encoded, _ := json.Marshal(fixture)
+	fixturePath := filepath.Join(root, "fixture.json")
+	if err := os.WriteFile(fixturePath, encoded, 0600); err != nil {
+		t.Fatal(err)
+	}
+	t.Setenv("ZEO_LEDGER_SOCKET_FIXTURE", fixturePath)
+	if err := driver.Start(ctx, ep); err != nil {
+		t.Fatal(err)
+	}
+	defer driver.Close(ep.EndpointID)
+	// Same UID and correct claimed session do not make this parent the actor.
+	input := fixture.Input
+	input.OperationID = "forged-parent"
+	input.Command = json.RawMessage(`{"title":"forged","done_when":"forged","body":"forged"}`)
+	params, _ := json.Marshal(input)
+	denied, err := Call(ctx, api.SocketPath(), RequestEnvelope{APIVersion: 1, RequestID: "foreign-parent", Method: "ledger.open", Params: params})
+	if err != nil || denied.Error == nil {
+		t.Fatal("unrelated parent admitted", denied, err)
+	}
+	command := lifecycle.NewCommand(ep, lifecycle.CommandStatusProbe, "fixture", "Start socket fixture", now)
+	if _, err := driver.Inject(ctx, ep, command, "Start socket fixture"); err != nil {
+		t.Fatal(err)
+	}
+	var outcome ledgerSocketOutcome
+	deadline := time.Now().Add(25 * time.Second)
+	for {
+		data, e := os.ReadFile(fixture.Result)
+		if e == nil && json.Unmarshal(data, &outcome) == nil {
+			break
+		}
+		if time.Now().After(deadline) {
+			t.Fatal("provider socket fixture did not finish")
+		}
+		time.Sleep(10 * time.Millisecond)
+	}
+	if outcome.Error != "" || len(outcome.Replies) != 5 {
+		t.Fatalf("socket outcome %+v", outcome)
+	}
+	for i, r := range outcome.Replies {
+		if (r.Error != nil) != (i == 3) {
+			t.Fatalf("unexpected reply %d: %+v", i, r)
+		}
+	}
+	if !reflect.DeepEqual(outcome.Replies[0].Result, outcome.Replies[1].Result) {
+		t.Fatal("socket replay changed receipt")
+	}
+	clone := filepath.Join(root, "clone")
+	ledgerSocketGit(t, recordRoot, "clone", "--no-hardlinks", recordRoot, clone)
+	ledgerSocketGit(t, clone, "remote", "set-url", "origin", "https://github.com/owner/org.git")
+	config.Root = clone
+	offline, err := workledger.NewGitStore(ctx, config)
+	if err != nil {
+		t.Fatal(err)
+	}
+	page, err := offline.QueryChain(ctx, scope, workledger.ChainQuery{Limit: 64})
+	if err != nil || len(page.Records) != 3 {
+		t.Fatal("offline chain incomplete", err, len(page.Records))
+	}
+	for i, r := range page.Records {
+		if r.Envelope.Sequence != uint64(i+1) || r.Envelope.Seat != "master" {
+			t.Fatal("lost canonical seat/sequence")
+		}
+	}
+}
diff --git a/internal/workledger/command.go b/internal/workledger/command.go
new file mode 100644
index 00000000..112faa90
--- /dev/null
+++ b/internal/workledger/command.go
@@ -0,0 +1,197 @@
+package workledger
+
+import (
+	"bytes"
+	"context"
+	"encoding/json"
+	"errors"
+	"strings"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authoring"
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
+)
+
+var ErrCommand = errors.New("workledger.command_refused")
+
+const MaxCommandBytes = 64 << 10
+
+type OpenCommand struct {
+	Title    string `json:"title"`
+	DoneWhen string `json:"done_when"`
+	Body     string `json:"body"`
+}
+type StateCommand struct {
+	Status   string   `json:"status"`
+	Reason   string   `json:"reason"`
+	Evidence []string `json:"evidence"`
+}
+type ClaimCommand struct {
+	Claim  string `json:"claim"`
+	State  string `json:"state"`
+	Commit string `json:"commit"`
+	Check  string `json:"check"`
+	Reason string `json:"reason"`
+}
+
+func commandText(v string, limit int) bool {
+	return strings.TrimSpace(v) != "" && len(v) <= limit && !strings.ContainsRune(v, 0)
+}
+func commandEvidence(refs []string) bool {
+	if len(refs) > 128 {
+		return false
+	}
+	seen := map[string]bool{}
+	for _, ref := range refs {
+		if !commandText(ref, 2048) || seen[ref] {
+			return false
+		}
+		seen[ref] = true
+	}
+	return true
+}
+
+// AppendCommand implements fixed SOW verbs. Runtime admission must precede it.
+// requestedBy is the canonical work-session reference, never caller attribution.
+// Requests cannot provide a whole replacement snapshot or runtime lineage.
+// Claimed evidence remains attributed data; this does not attest execution.
+func (s *GitStore) AppendCommand(ctx context.Context, scope Scope, seat, requestedBy, operation, verb string, payload []byte) (AppendReceipt, error) {
+	return s.AppendGuardedCommand(ctx, scope, seat, requestedBy, operation, verb, payload, func() error { return nil })
+}
+
+// AppendGuardedCommand requires a runtime authority recheck, invoked after
+// checkout acquisition, before intent/recovery writes, and before commit work.
+// It must only inspect already-fenced authority; no new locks or provider calls.
+func (s *GitStore) AppendGuardedCommand(ctx context.Context, scope Scope, seat, requestedBy, operation, verb string, payload []byte, guard func() error) (AppendReceipt, error) {
+	if guard == nil {
+		return AppendReceipt{}, ErrCommand
+	}
+	if len(payload) == 0 || len(payload) > MaxCommandBytes || !commandText(requestedBy, 256) {
+		return AppendReceipt{}, ErrCommand
+	}
+	payload = bytes.Clone(payload)
+	var open OpenCommand
+	var state StateCommand
+	var claim ClaimCommand
+	kind := ""
+	switch verb {
+	case "open":
+		kind = "charter"
+		if authorityjson.Decode(payload, &open) != nil || !commandText(open.Title, 256) || !commandText(open.DoneWhen, 8192) || !commandText(open.Body, 49152) {
+			return AppendReceipt{}, ErrCommand
+		}
+	case "transition", "find", "close":
+		kind = "transition"
+		if authorityjson.Decode(payload, &state) != nil || !commandText(state.Status, 64) || state.Status != authoring.NormalizeStatus(state.Status) || !commandText(state.Reason, 16384) || !commandEvidence(state.Evidence) {
+			return AppendReceipt{}, ErrCommand
+		}
+		if verb == "find" {
+			kind = "finding"
+			if state.Status != "FINDING" || len(state.Evidence) == 0 {
+				return AppendReceipt{}, ErrCommand
+			}
+		}
+		if verb == "close" {
+			kind = "closeout"
+			if (state.Status != "CLOSEOUT" && state.Status != "HANDOVER") || len(state.Evidence) == 0 {
+				return AppendReceipt{}, ErrCommand
+			}
+		}
+		if verb == "transition" && (state.Status == "FINDING" || state.Status == "CLOSEOUT" || state.Status == "HANDOVER") {
+			return AppendReceipt{}, ErrCommand
+		}
+	case "claim", "bind":
+		kind = verb
+		if authorityjson.Decode(payload, &claim) != nil || !commandText(claim.Claim, 2048) || !commandText(claim.State, 64) || claim.State != authoring.NormalizeStatus(claim.State) || len(claim.Commit) > 2048 || len(claim.Check) > 8192 || strings.ContainsRune(claim.Commit, 0) || strings.ContainsRune(claim.Check, 0) || !commandText(claim.Reason, 16384) {
+			return AppendReceipt{}, ErrCommand
+		}
+		if verb == "bind" && (!commandText(claim.Commit, 2048) || !commandText(claim.Check, 8192)) {
+			return AppendReceipt{}, ErrCommand
+		}
+	default:
+		return AppendReceipt{}, ErrCommand
+	}
+	// The installed session reference is retained in the exact operation digest,
+	// including on retries; it cannot change silently when a seat is rebound.
+	request, _ := json.Marshal(struct {
+		Verb    string          `json:"verb"`
+		Session string          `json:"session"`
+		Params  json.RawMessage `json:"params"`
+	}{verb, requestedBy, payload})
+	return s.appendSOW(ctx, scope, seat, SOWOperation{ID: operation, Kind: kind, Payload: request}, func(current *Record) ([]byte, error) {
+		if verb == "open" {
+			if current != nil {
+				return nil, ErrCommand
+			}
+			fields, err := authoring.BuildFrontmatter(s.root, authoring.SOWSpec{Project: scope.Project, Stream: scope.Stream, Title: open.Title, Status: "DESIGN", Lifecycle: "DESIGN-MEMO", DoneWhen: open.DoneWhen, RequestedBy: requestedBy, WorkRepo: scope.WorkRepository, SOWRepo: scope.RecordRepository, Today: time.Now().UTC(), Extra: map[string]any{"rev": 1, "supersedes": "none", "title": open.Title}}, scope.Number)
+			if err != nil {
+				return nil, ErrCommand
+			}
+			return corpus.RenderFrontmatter(fields, []byte(open.Body))
+		}
+		if current == nil {
+			return nil, ErrCommand
+		}
+		fields, body, err := corpus.ParseFrontmatter(current.Document)
+		if err != nil {
+			return nil, ErrRecord
+		}
+		delete(fields, envelopeField)
+		switch verb {
+		case "transition", "find", "close":
+			fields["status"] = state.Status
+			if verb == "find" {
+				fields["lifecycle"] = "RECON"
+			}
+			if verb == "close" {
+				fields["lifecycle"] = "CLOSEOUT-RECORD"
+				if state.Status == "HANDOVER" {
+					fields["lifecycle"] = "HANDOVER"
+				}
+			}
+		case "claim", "bind":
+			rows, ok := fields["ledger"].([]any)
+			if fields["ledger"] != nil && !ok {
+				return nil, ErrRecord
+			}
+			found := -1
+			for i, row := range rows {
+				item, ok := row.(map[string]any)
+				if !ok {
+					return nil, ErrRecord
+				}
+				if item["claim"] == claim.Claim {
+					if found != -1 {
+						return nil, ErrRecord
+					}
+					found = i
+				}
+			}
+			if verb == "bind" && found < 0 {
+				return nil, ErrCommand
+			}
+			updated := map[string]any{"claim": claim.Claim, "state": claim.State, "commit": claim.Commit, "check": claim.Check}
+			if found < 0 {
+				rows = append(rows, updated)
+			} else {
+				for key, value := range rows[found].(map[string]any) {
+					if _, replaced := updated[key]; !replaced {
+						updated[key] = value
+					}
+				}
+				rows[found] = updated
+			}
+			fields["ledger"] = rows
+		}
+		// Four-space JSON is inert attributed record data, not a provider instruction.
+		event, _ := json.Marshal(struct {
+			Verb   string          `json:"verb"`
+			Params json.RawMessage `json:"params"`
+		}{verb, payload})
+		body = append(body, []byte("\n\nRuntime ledger event:\n\n    ")...)
+		body = append(body, event...)
+		body = append(body, '\n')
+		return corpus.RenderFrontmatter(fields, body)
+	}, guard)
+}
diff --git a/internal/workledger/command_guard_test.go b/internal/workledger/command_guard_test.go
new file mode 100644
index 00000000..0f02709f
--- /dev/null
+++ b/internal/workledger/command_guard_test.go
@@ -0,0 +1,59 @@
+package workledger
+
+import (
+	"context"
+	"errors"
+	"os"
+	"path/filepath"
+	"reflect"
+	"testing"
+)
+
+func TestGuardedCommandsRefuseBeforeIntentAndRetainRecoverableIntent(t *testing.T) {
+	denied := errors.New("fixture authority expired")
+	for _, refuseAt := range []int{1, 2, 3} {
+		t.Run(string(rune('0'+refuseAt)), func(t *testing.T) {
+			s, scope, _ := storeFixture(t)
+			before := storeGit(t, s.root, "rev-parse", "HEAD")
+			payload := commandJSON(t, OpenCommand{Title: "Guarded charter", DoneWhen: "Authority is current at intent.", Body: "# Fixture\n"})
+			calls := 0
+			_, err := s.AppendGuardedCommand(context.Background(), scope, "master", "session", "open", "open", payload, func() error {
+				calls++
+				if calls >= refuseAt {
+					return denied
+				}
+				return nil
+			})
+			if !errors.Is(err, denied) || calls != refuseAt {
+				t.Fatalf("guard bypass: calls=%d err=%v", calls, err)
+			}
+			if storeGit(t, s.root, "rev-parse", "HEAD") != before {
+				t.Fatal("ref changed after refusal")
+			}
+			_, activeErr := os.Lstat(filepath.Join(s.control, "active.json"))
+			if refuseAt < 3 && !os.IsNotExist(activeErr) {
+				t.Fatal("refusal before intent left an intent")
+			}
+			if refuseAt == 3 && activeErr != nil {
+				t.Fatal("post-intent refusal discarded intent", activeErr)
+			}
+			result, err := s.AppendGuardedCommand(context.Background(), scope, "master", "session", "open", "open", payload, func() error { return nil })
+			if err != nil {
+				t.Fatal(err)
+			}
+			// Exact retry still checks authority; it cannot turn an old receipt into a
+			// means of bypassing current caller admission or recovery fencing.
+			if _, err := s.AppendGuardedCommand(context.Background(), scope, "master", "session", "open", "open", payload, func() error { return denied }); !errors.Is(err, denied) {
+				t.Fatal("retry bypassed guard", err)
+			}
+			again, err := s.AppendGuardedCommand(context.Background(), scope, "master", "session", "open", "open", payload, func() error { return nil })
+			if err != nil || !reflect.DeepEqual(result, again) {
+				t.Fatal("recovery changed stable receipt", err)
+			}
+			page, err := s.QueryChain(context.Background(), scope, ChainQuery{Limit: 64})
+			if err != nil || len(page.Records) != 1 {
+				t.Fatal("guard recovery duplicated record", err)
+			}
+		})
+	}
+}
diff --git a/internal/workledger/command_test.go b/internal/workledger/command_test.go
new file mode 100644
index 00000000..a90e50d8
--- /dev/null
+++ b/internal/workledger/command_test.go
@@ -0,0 +1,104 @@
+package workledger
+
+import (
+	"bytes"
+	"context"
+	"encoding/json"
+	"os"
+	"path/filepath"
+	"reflect"
+	"strings"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
+)
+
+func commandJSON(t *testing.T, v any) []byte {
+	t.Helper()
+	b, e := json.Marshal(v)
+	if e != nil {
+		t.Fatal(e)
+	}
+	return b
+}
+func TestFixedCommandsRetainRuntimeLineageAndPriorWork(t *testing.T) {
+	s, scope, _ := storeFixture(t)
+	ctx := context.Background()
+	open := OpenCommand{Title: "Scoped runtime work", DoneWhen: "Records are readable offline.", Body: "# Original charter\n\nRetain this purpose.\n"}
+	run := func(id, verb string, payload any) AppendReceipt {
+		t.Helper()
+		r, e := s.AppendCommand(ctx, scope, "master", "session-canonical", id, verb, commandJSON(t, payload))
+		if e != nil {
+			t.Fatalf("%s: %v", verb, e)
+		}
+		return r
+	}
+	first := run("open", "open", open)
+	replay := run("open", "open", open)
+	if !reflect.DeepEqual(first, replay) {
+		t.Fatal("open replay changed")
+	}
+	run("claim", "claim", ClaimCommand{Claim: "offline-history", State: "DESIGN", Reason: "Add the acceptance claim."})
+	bound := run("bind", "bind", ClaimCommand{Claim: "offline-history", State: "SHIPPED", Commit: strings.Repeat("a", 40), Check: "none — isolated schema fixture, not execution evidence", Reason: "Retain the attributed fixture binding."})
+	run("progress", "transition", StateCommand{Status: "PROGRESS", Reason: "Record preparation is proceeding.", Evidence: []string{bound.RecordDigest}})
+	final := run("close", "close", StateCommand{Status: "CLOSEOUT", Reason: "Fixture closeout retains its source.", Evidence: []string{bound.RecordDigest}})
+	page, e := s.QueryChain(ctx, scope, ChainQuery{Limit: 64})
+	if e != nil {
+		t.Fatal(e)
+	}
+	if len(page.Records) != 5 || page.Next != nil {
+		t.Fatalf("lost command chain: %+v", page)
+	}
+	last := page.Records[4]
+	fm, body, e := corpus.ParseFrontmatter(last.Document)
+	if e != nil {
+		t.Fatal(e)
+	}
+	if fm["status"] != "CLOSEOUT" || fm["requested_by"] != "session-canonical" || fm["done_when"] != open.DoneWhen || fm["title"] != open.Title || last.Digest != final.RecordDigest {
+		t.Fatal("command replaced unrelated charter fields")
+	}
+	if !bytes.Contains(body, []byte("Retain this purpose.")) || !bytes.Contains(body, []byte(bound.RecordDigest)) {
+		t.Fatal("prior body or source reference lost")
+	}
+	rows := fm["ledger"].([]any)
+	if len(rows) != 1 || rows[0].(map[string]any)["state"] != "SHIPPED" {
+		t.Fatal("binding duplicated/lost the claim")
+	}
+	for i, r := range page.Records {
+		if r.Envelope.Sequence != uint64(i+1) || r.Envelope.Seat != "master" {
+			t.Fatal("caller controlled runtime lineage")
+		}
+	}
+	if _, e := s.AppendCommand(ctx, scope, "master", "different-session", "open", "open", commandJSON(t, open)); e == nil {
+		t.Fatal("retry silently changed session provenance")
+	}
+}
+
+func TestFixedCommandsRejectReplacementSnapshotsAndInvalidVerbs(t *testing.T) {
+	for _, tc := range []struct{ verb, raw string }{
+		{"open", `{"title":"x","done_when":"x","body":"x","seat":"forged"}`},
+		{"open", `{"title":"x","title":"y","done_when":"x","body":"x"}`},
+		{"transition", `{"status":"PROGRESS","reason":"x","rev":999}`},
+		{"transition", `{"status":"CLOSEOUT","reason":"bypass close","evidence":["source"]}`},
+		{"close", `{"status":"CLOSEOUT","reason":"missing source"}`},
+		{"find", `{"status":"PROGRESS","reason":"wrong kind","evidence":["source"]}`},
+		{"bind", `{"claim":"missing","state":"SHIPPED","commit":"abc","check":"none — fixture","reason":"no claim"}`},
+		{"transition", `{"status":"invented","reason":"invalid vocabulary"}`},
+		{"shell", `{"command":"true"}`},
+	} {
+		t.Run(tc.verb+tc.raw, func(t *testing.T) {
+			s, scope, source := storeFixture(t)
+			openFixture(t, s, scope, source)
+			before := storeGit(t, s.root, "rev-parse", "HEAD")
+			if _, err := s.AppendCommand(context.Background(), scope, "master", "session-canonical", "invalid", tc.verb, []byte(tc.raw)); err == nil {
+				t.Fatal("invalid command accepted")
+			}
+			if after := storeGit(t, s.root, "rev-parse", "HEAD"); after != before {
+				t.Fatal("ref changed on refusal")
+			}
+			if _, err := os.Lstat(filepath.Join(s.control, "active.json")); !os.IsNotExist(err) {
+				t.Fatal("invalid command reserved active writer")
+			}
+		})
+	}
+}
diff --git a/internal/workledger/git_store.go b/internal/workledger/git_store.go
index 01ca47cf..899ad9f5 100644
--- a/internal/workledger/git_store.go
+++ b/internal/workledger/git_store.go
@@ -208,6 +208,12 @@ func (s *GitStore) boundary(stage string) {
 // It must not invoke a model/provider or acquire organization custody locks.
 // Scope, seat and verb/role permission must already come from runtime admission.
 func (s *GitStore) AppendSOW(ctx context.Context, scope Scope, seat string, op SOWOperation, prepare func(*Record) ([]byte, error)) (AppendReceipt, error) {
+	return s.appendSOW(ctx, scope, seat, op, prepare, func() error { return nil })
+}
+
+// appendSOW keeps authorization rechecks inside the checkout lock. Expiry never
+// discards an existing intent; recovery requires another admitted exact retry.
+func (s *GitStore) appendSOW(ctx context.Context, scope Scope, seat string, op SOWOperation, prepare func(*Record) ([]byte, error), guard func() error) (AppendReceipt, error) {
 	if scope.Validate() != nil || scope.Organization != s.organization || scope.RecordRepository != s.repository || !opaque.MatchString(seat) || !opaque.MatchString(op.ID) || len(op.Payload) == 0 || len(op.Payload) > MaxRecordBytes || prepare == nil {
 		return AppendReceipt{}, ErrStore
 	}
@@ -223,6 +229,12 @@ func (s *GitStore) AppendSOW(ctx context.Context, scope Scope, seat string, op S
 		return AppendReceipt{}, err
 	}
 	defer lock()
+	if guard == nil {
+		return AppendReceipt{}, ErrStore
+	}
+	if err := guard(); err != nil {
+		return AppendReceipt{}, err
+	}
 	if err := privateDirectory(s.control); err != nil {
 		return AppendReceipt{}, err
 	}
@@ -305,6 +317,9 @@ func (s *GitStore) AppendSOW(ctx context.Context, scope Scope, seat string, op S
 				return AppendReceipt{}, ErrStore
 			}
 		}
+		if err := guard(); err != nil {
+			return AppendReceipt{}, err
+		}
 		if err := writeImmutable(intentPath, data, 0600); err != nil {
 			return AppendReceipt{}, err
 		}
@@ -332,6 +347,9 @@ func (s *GitStore) AppendSOW(ctx context.Context, scope Scope, seat string, op S
 			if !gitObjectID.MatchString(id) {
 				return AppendReceipt{}, ErrStore
 			}
+			if err := guard(); err != nil {
+				return AppendReceipt{}, err
+			}
 			return receiptFor(scope, op.ID, want, *existing, id), nil
 		}
 		var offered *Record
@@ -402,6 +420,9 @@ func (s *GitStore) AppendSOW(ctx context.Context, scope Scope, seat string, op S
 		if err != nil || len(data) > 4*MaxRecordBytes {
 			return AppendReceipt{}, ErrStore
 		}
+		if err := guard(); err != nil {
+			return AppendReceipt{}, err
+		}
 		if err := writeImmutable(activePath, data, 0600); err != nil {
 			return AppendReceipt{}, err
 		}
@@ -410,6 +431,9 @@ func (s *GitStore) AppendSOW(ctx context.Context, scope Scope, seat string, op S
 		}
 		s.boundary("intent")
 	}
+	if err := guard(); err != nil {
+		return AppendReceipt{}, err
+	}
 	commit, err := s.commitRecord(ctx, intent, head)
 	if err != nil {
 		return AppendReceipt{}, err

```

## verified-full-gate.log

```text
Note: switching to '871ce016d6d61662ce6c1afeb6e93ebe27832588'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "871ce016d6d61662ce6c1afeb6e93ebe27832588"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/service -run TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading modernc.org/sqlite v1.57.0
[verification:L10:2s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L11:2s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:2s] go: downloading github.com/google/uuid v1.6.0
[verification:L13:6s] go: downloading modernc.org/libc v1.74.4
[verification:L14:9s] go: downloading modernc.org/mathutil v1.7.1
[verification:L15:9s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L16:9s] go: downloading modernc.org/memory v1.11.0
[verification:L17:9s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L18:37s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	1.344s
[verification:L19:38s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L20:38s] go: downloading golang.org/x/text v0.14.0
[verification:L21:42s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.020s
[verification:L22:42s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.367s
[verification:L23:52s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	9.705s
[verification:L24:52s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.158s
[verification:L25:52s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.361s
[verification:L26:52s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.024s
[verification:L27:62s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.365s
[verification:L28:62s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.655s
[verification:L29:63s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.038s
[verification:L30:84s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	20.813s
[verification:L31:138s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	72.470s
[verification:L32:138s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.138s
[verification:L33:138s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	41.633s
[verification:L34:148s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L35:164s] project registry valid
[verification:L36:164s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L37:164s]   zeo-app: PLANNED (verify-app)
[verification:L38:164s] [34mRunning Go Unit 1 gate...(B[m
[verification:L39:210s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.209s
[verification:L40:210s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.015s
[verification:L41:210s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.023s
[verification:L42:210s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.011s
[verification:L43:210s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L44:210s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L45:210s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L46:210s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.055s
[verification:L47:210s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L48:210s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.015s
[verification:L49:210s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L50:210s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.015s
[verification:L51:210s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L52:210s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.319s
[verification:L53:210s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.366s
[verification:L54:210s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.270s
[verification:L55:210s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.552s
[verification:L56:210s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.027s
[verification:L57:210s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.119s
[verification:L58:210s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.047s
[verification:L59:211s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	10.381s
[verification:L60:216s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.821s
[verification:L61:216s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.008s
[verification:L62:216s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.009s
[verification:L63:216s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.632s
[verification:L64:216s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L65:255s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	39.611s
[verification:L66:255s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	3.212s
[verification:L67:255s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.022s
[verification:L68:255s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.008s
[verification:L69:255s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.023s
[verification:L70:255s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.110s
[verification:L71:255s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.462s
[verification:L72:255s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.396s
[verification:L73:255s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	11.400s
[verification:L74:256s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.773s
[verification:L75:256s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.041s
[verification:L76:257s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.010s
[verification:L77:258s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.013s
[verification:L78:260s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	3.062s
[verification:L79:260s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.021s
[verification:L80:260s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.111s
[verification:L81:261s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.009s
[verification:L82:322s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	61.219s
[verification:L83:322s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.620s
[verification:L84:322s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.031s
[verification:L85:322s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.302s
[verification:L86:322s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.007s
[verification:L87:322s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	46.419s
[verification:L88:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	126.911s
[verification:L89:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.940s
[verification:L90:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.631s
[verification:L91:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.245s
[verification:L92:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.927s
[verification:L93:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.109s
[verification:L94:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	20.669s
[verification:L95:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.013s
[verification:L96:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.464s
[verification:L97:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.021s
[verification:L98:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.033s
[verification:L99:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.130s
[verification:L100:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.073s
[verification:L101:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.007s
[verification:L102:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.016s
[verification:L103:450s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L104:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.007s
[verification:L105:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.555s
[verification:L106:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.006s
[verification:L107:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.699s
[verification:L108:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.084s
[verification:L109:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.204s
[verification:L110:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.035s
[verification:L111:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.536s
[verification:L112:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.363s
[verification:L113:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.278s
[verification:L114:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	11.558s
[verification:L115:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.116s
[verification:L116:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.768s
[verification:L117:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.024s
[verification:L118:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.682s
[verification:L119:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.068s
[verification:L120:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.085s
[verification:L121:450s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	17.862s
[verification:L122:459s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.491s
[verification:L123:469s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.403s
[verification:L124:469s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	8.461s
[verification:L125:469s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.164s
[verification:L126:471s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.845s
[verification:L127:471s] [32m=== make verify-go GREEN ===(B[m
[verification:L128:471s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L129:471s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L130:471s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L131:471s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L132:471s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L133:471s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L134:471s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L135:471s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L136:471s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L137:471s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L138:471s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L139:471s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L140:471s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L141:471s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L142:471s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L143:471s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L144:471s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L145:471s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L146:471s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L147:471s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L148:471s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L149:471s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
[verification:L150:471s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
[verification:L151:471s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L152:471s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L153:471s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L154:471s] ADVISORY /woodpecker/src/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
[verification:L155:471s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L156:471s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L157:471s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L158:471s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L159:471s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L160:471s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L161:471s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L162:471s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L163:471s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L164:471s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
[verification:L165:471s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L166:471s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L167:471s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L168:471s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L169:471s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L170:471s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L171:471s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L172:471s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L173:471s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L174:471s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L175:471s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L176:471s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L177:471s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L178:471s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L179:471s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L180:471s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L181:471s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L182:471s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L183:471s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L184:471s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L185:471s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L186:471s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L187:471s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L188:471s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L189:471s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L190:471s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L191:471s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L192:471s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L193:471s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L194:471s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L195:471s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L196:471s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L197:472s] 
[verification:L198:472s] [32m=== make verify GREEN (registry + active projects) ===(B[m


```
