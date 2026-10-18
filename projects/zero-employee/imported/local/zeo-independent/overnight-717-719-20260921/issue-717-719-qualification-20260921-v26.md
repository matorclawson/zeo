# Qualification checkpoint v26 — recoverable SOW append transaction

# Recoverable SOW append transaction

Prepared implementation uses runtime-installed GitStoreConfig (canonical checkout, Git binary, branch, organization and record repository), exact origin/ref/top-level/gitdir readback, and an inode-bound process lock on the checkout. AppendSOW must be called inside WithWorkLedgerSession; it receives canonical scope/seat and a complete fixed-verb payload plus a pure local SOW transformation. It is not exposed over a socket yet and does not issue grants or role policy.

A request digest binds full scope, seat, operation ID/kind/payload. The writer derives sequence, predecessor, revision and timestamp under the checkout lock. A retained active intent precedes any Git ref update and an immutable per-operation intent retains the complete record and request. An unfinished operation blocks other writes; exact retry validates the retained intent and its original Git predecessor without rerunning preparation. Completed intents require a valid receipt and exact committed-object/ancestry proof. A copied offline repository can reconcile old operations from record request digests even without runtime sidecars.

Git blobs/trees/commits are built through a private temporary index, with fixed identity and commit encoding, no hooks, signing or filters, and a compare-and-swap ref update. The original/current staged tree is checked before index advancement; unrelated staged or moved-ref state is preserved and refused. Records are materialized without replacement using file+directory fsync and a named staging hard link whose exact interrupted pair can be reconciled. The active slot clears only after the immutable receipt. Receipt timestamps and commit identity remain stable on replay. Records and Git are authoritative; a disposable on-disk SQLite index validates full-chain sequence/predecessor/revision/time and operation uniqueness without retaining all bodies or imposing a history-count cap. This still rebuilds linearly; paged queries and a reusable derived index remain work.

Tests exercise two independent writer processes and two actual organization-admitted seat processes, each producing two ordered records and two Git commits with no conflicts; offline fresh-clone readback; old-operation replay after clone; process exit after intent/ref/record/receipt; pending-operation refusal; immutable receipt replay; changed payload/receipt refusal; foreign index/ref preservation; canonical predecessor and input-copy boundaries; symlink refusal; named-stage recovery and arbitrary-hardlink refusal; disabled hooks/filters/ambient Git identity; escaped SQLite paths; and bounded Git output without io.Copy fast-path bypass.

First run 7f4fbf15/request0b6f5f29 FAILED: index INSERT had nine placeholders for eight columns, so first open succeeded but following scans failed. The corrected 0a55039f run is retained separately. Review during that run identified Git lazy-fetch transport as another boundary: successor52757020 explicitly sets GIT_NO_LAZY_FETCH=1 and an empty GIT_ALLOW_PROTOCOL, with negative/positive local-helper controls for explicit transport and missing-object lazy fetch. Official semantics: https://git-scm.com/docs/git . The 0a55039f receipt does not authorize publishing the successor.

Limitations: Linux process-exit fixtures are not native execution or power-loss proof. Runtime UID and runtime-installed executable/configuration remain trusted. No live org checkout/charter was written. No socket verbs, bounded query projection, non-SOW record kinds, mirror, distillation, explicit cross-binding recovery policy, or live/native #717/#719 acceptance is claimed. Application-level capability and role policy must surround the writer. Final exact-head qualification/publication is recorded in its own packet.

Final head52757020 passed the complete gate. Earlier intermediate receipts are retained below and were not used to publish this head.

## Exact-head plan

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
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-52757020-v1",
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

## Verified signed receipt

```json
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"00608ae1802bf39449855dc3ba1619151e594d1d146d625a0a150160aa51533b","plan_id":"ci-review-52757020-v1","plan_digest":"50dca39baa18a1c5d4512807a8196d3a17c732b575024278907c30c4012f381a","repository":"rodriveracom/zero-employee","head_sha":"52757020b9681de7752a418476db8f026c8a5184","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"be7614ee1a5c1ed9585f1ddf334851a1077c52d622100fdaa91fc8f91d8f0faa","generation":"ledgergit3","created_at":"2026-09-21T15:08:01.270677Z"},"plan_digest":"50dca39baa18a1c5d4512807a8196d3a17c732b575024278907c30c4012f381a","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-21T15:09:00.104315Z","completed_at":"2026-09-21T15:16:27.018886Z","log_digest":"7147e899fa61933b219855a66006f3a6d205e68881aeebff807b8840bd1462e0","log_bytes":23586,"signature":"7EXp2w2xCsBgNaSrYpG4WSUwU/L4JjiOt88sXtaoL1MlKBXiIa+e2NrUcdTn8szgmf1SiojSliCRCnlFEn9hDg=="}

```

## Receipt-bound source publication

```json
{"receipt_digest":"sha256:158646c4a6359965e6e2f4d82a2870be5799590e58fb66a95bde19e0a675ea6d","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"00608ae1802bf39449855dc3ba1619151e594d1d146d625a0a150160aa51533b","sha":"52757020b9681de7752a418476db8f026c8a5184","state":"PUBLISHED"}

```

## Earlier failed index-insertion run

```json
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"0b6f5f2933a5573556bcd2114dbc4359c1cb8254ade89d2433d7ab9b6bd5b9f2","plan_id":"ci-review-7f4fbf15-v1","plan_digest":"e9439be8a24c3adff1d3bad4b34bfdb85a6d03f493f3fb3c6b4d76fbd33739a1","repository":"rodriveracom/zero-employee","head_sha":"7f4fbf15c2dcf69f4a79de75c942b6bfe460da54","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"4c0cee5a4906288928d802d9149b999a3c75a5c59c662b46e2add4e3f2047c68","generation":"ledgergit1","created_at":"2026-09-21T14:52:01.184029Z"},"plan_digest":"e9439be8a24c3adff1d3bad4b34bfdb85a6d03f493f3fb3c6b4d76fbd33739a1","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"FAILED","exit_code":1,"started_at":"2026-09-21T14:52:11.496557Z","completed_at":"2026-09-21T14:54:19.19919Z","log_digest":"2462ce93cf42d5fadd20984944ace4fa51716ddd0750c1c5db054a0ac3c750d8","log_bytes":7815,"signature":"goS+fINL+YevA1LvCyd0TpXAzzdUx9PWyWYdRrn0RshjPFKEuhKRCM7d0hnMvI0Dn8duqzLZW2YQp4ggQBsZDg=="}

```

## Earlier pass before transport restriction

```json
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"948893a4b572bd78d849f5dbf9ffe0393e2301eccbe315d69854fe3de59aeb5e","plan_id":"ci-review-0a55039f-v1","plan_digest":"7b4a6b1e008cb0386cefff6abff8f9fd5ca7d23c4335b1c1e097ea4621fd3d42","repository":"rodriveracom/zero-employee","head_sha":"0a55039fedb3bcfc7106ceb6f89eaa0d7c87b304","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"c9bca1d7c34ee7ae80c37a65eb54d2648cae98b18e0e691ac3e801976692d641","generation":"ledgergit2","created_at":"2026-09-21T14:57:11.532947Z"},"plan_digest":"7b4a6b1e008cb0386cefff6abff8f9fd5ca7d23c4335b1c1e097ea4621fd3d42","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-21T14:57:35.456754Z","completed_at":"2026-09-21T15:05:02.435244Z","log_digest":"f98cf236dcfecea40d34a1418f49f20fcdf54738f89729f5b1e2eecbf5e67b6f","log_bytes":23586,"signature":"bCQBCHyQ+d0qJtnHMPYPWKtvlxgs7R7fPDzMArrygCGD9hofuJKf/smg5YaxTRWZS3jWMPp2AZa9M2OWABxJDw=="}

```

## Capacity and clock

```text
Mon Sep 21 15:08:01 UTC 2026
Filesystem     1K-blocks     Used Available Use% Mounted on
/dev/root       19221248 17889376   1315488  94% /
/dev/vdb1       40971488 15176560  23681496  40% /var/lib/docker
576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6  /home/rodbot.guest/.local/bin/woodpecker-cli
CLOCK_AND_CAPACITY_PASS
Mon Sep 21 15:17:42 UTC 2026
CLOCK_PASS_NO_CONTAINERS

```

Terminal guest runs 7ba70147, 0b6f5f29 and 948893a4 were archived and signed-receipt/source/log/outcome identities verified before qualified retirement. Host source bundles, receipts and logs remain retained. Host free space exceeded 3 GiB at admission. No candidate code executed on the host.

## Complete source and test delta

```diff
diff --git a/internal/organization/work_ledger_git_test.go b/internal/organization/work_ledger_git_test.go
new file mode 100644
index 00000000..7e5028ef
--- /dev/null
+++ b/internal/organization/work_ledger_git_test.go
@@ -0,0 +1,199 @@
+package organization
+
+import (
+	"bytes"
+	"context"
+	"encoding/json"
+	"fmt"
+	"os"
+	"os/exec"
+	"path/filepath"
+	"strconv"
+	"strings"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authoring"
+	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
+	"github.com/zeroemployeeorg/zero-employee/internal/workledger"
+)
+
+func ledgerGitFixtureCommand(t *testing.T, root string, args ...string) string {
+	t.Helper()
+	git, err := exec.LookPath("git")
+	if err != nil {
+		t.Fatal(err)
+	}
+	ctx, cancel := context.WithTimeout(context.Background(), 20*time.Second)
+	defer cancel()
+	cmd := exec.CommandContext(ctx, git, append([]string{"-C", root}, args...)...)
+	cmd.Env = []string{"PATH=/usr/bin:/bin", "HOME=/nonexistent", "GIT_CONFIG_NOSYSTEM=1", "GIT_CONFIG_GLOBAL=/dev/null", "GIT_AUTHOR_NAME=Fixture", "GIT_AUTHOR_EMAIL=fixture@example.invalid", "GIT_COMMITTER_NAME=Fixture", "GIT_COMMITTER_EMAIL=fixture@example.invalid"}
+	out, err := cmd.CombinedOutput()
+	if err != nil {
+		t.Fatalf("git %v: %v %s", args, err, out)
+	}
+	return strings.TrimSpace(string(out))
+}
+func admittedLedgerScope() workledger.Scope {
+	return workledger.Scope{Organization: "zeroemployeeorg", Project: "zero-employee", Stream: "work-ledger", Number: 1, WorkRepository: "owner/runtime", RecordRepository: "owner/org", Issues: []int{717, 719}}
+}
+func admittedLedgerAppend(ctx context.Context, org Store, root, seat string, subject int64, open bool) (workledger.AppendReceipt, error) {
+	git, err := exec.LookPath("git")
+	if err != nil {
+		return workledger.AppendReceipt{}, err
+	}
+	scope := admittedLedgerScope()
+	writer, err := workledger.NewGitStore(ctx, workledger.GitStoreConfig{Root: root, GitBinary: git, Ref: "refs/heads/ledger", Organization: scope.Organization, RecordRepository: scope.RecordRepository})
+	if err != nil {
+		return workledger.AppendReceipt{}, err
+	}
+	verb, kind := "transition", "transition"
+	if open {
+		verb, kind = "open", "charter"
+	}
+	payload, _ := json.Marshal(map[string]string{"marker": seat, "verb": verb})
+	var result workledger.AppendReceipt
+	admission, err := org.WithWorkLedgerSession(project(), "session-"+seat, scope, verb, "capsule-"+seat, subject, func(canonical workledger.Scope, attributed string) error {
+		var err error
+		result, err = writer.AppendSOW(ctx, canonical, attributed, workledger.SOWOperation{ID: "operation-" + seat, Kind: kind, Payload: payload}, func(current *workledger.Record) ([]byte, error) {
+			if open {
+				if current != nil {
+					return nil, workledger.ErrRecord
+				}
+				fm, err := authoring.BuildFrontmatter(root, authoring.SOWSpec{Project: canonical.Project, Stream: canonical.Stream, Title: "Admitted concurrent work", Status: "DESIGN", Lifecycle: "DESIGN-MEMO", DoneWhen: "Both admitted seat records remain readable offline.", RequestedBy: "retained-fixture-mandate", WorkRepo: canonical.WorkRepository, SOWRepo: canonical.RecordRepository, Today: time.Now().UTC(), Extra: map[string]any{"rev": 1, "supersedes": "none"}}, 1)
+				if err != nil {
+					return nil, err
+				}
+				return authoring.RenderSOW(fm, "# Admitted work\n")
+			}
+			if current == nil {
+				return nil, workledger.ErrRecord
+			}
+			fields, body, err := corpus.ParseFrontmatter(current.Document)
+			if err != nil {
+				return nil, err
+			}
+			delete(fields, "work_ledger_record")
+			return corpus.RenderFrontmatter(fields, append(body, []byte("\nRetained seat: "+attributed+"\n")...))
+		})
+		return err
+	})
+	if err != nil {
+		return result, err
+	}
+	if admission.Decision != "AUTHORIZED" {
+		return result, fmt.Errorf("fixture admission refused: %v", admission.Diagnostics)
+	}
+	return result, nil
+}
+func TestAdmittedLedgerProcessHelper(t *testing.T) {
+	root := os.Getenv("ZEO_ADMITTED_LEDGER_TEST_ROOT")
+	if root == "" {
+		return
+	}
+	subject, err := strconv.ParseInt(os.Getenv("ZEO_ADMITTED_LEDGER_TEST_SUBJECT"), 10, 64)
+	if err != nil {
+		t.Fatal(err)
+	}
+	result, err := admittedLedgerAppend(context.Background(), Store{Root: os.Getenv("ZEO_ADMITTED_LEDGER_TEST_ORG")}, root, os.Getenv("ZEO_ADMITTED_LEDGER_TEST_SEAT"), subject, false)
+	if err != nil {
+		t.Fatal(err)
+	}
+	raw, _ := json.Marshal(result)
+	fmt.Println(string(raw))
+	os.Exit(0)
+}
+func TestTwoAdmittedSeatProcessesAppendOrderedGitRecords(t *testing.T) {
+	org := Store{Root: t.TempDir()}
+	p := project()
+	scope := admittedLedgerScope()
+	root := t.TempDir()
+	root, resolveErr := filepath.EvalSymlinks(root)
+	if resolveErr != nil {
+		t.Fatal(resolveErr)
+	}
+	ledgerGitFixtureCommand(t, root, "init", "-b", "ledger")
+	if err := os.WriteFile(filepath.Join(root, "README.md"), []byte("Record repository fixture\n"), 0644); err != nil {
+		t.Fatal(err)
+	}
+	ledgerGitFixtureCommand(t, root, "add", "README.md")
+	ledgerGitFixtureCommand(t, root, "commit", "-m", "Initialize record repository")
+	ledgerGitFixtureCommand(t, root, "remote", "add", "origin", "https://github.com/owner/org.git")
+	seats := []string{"principal", "master", "sparring"}
+	for i, seat := range seats {
+		subject := int64(200 + i)
+		b := binding("binding-"+seat, seat, "capsule-"+seat, subject)
+		if r, err := org.Bind(p, b); err != nil || r.Decision != "AUTHORIZED" {
+			t.Fatal(r, err)
+		}
+		packet := WorkPacket{SchemaVersion: 1, PacketID: "packet-" + seat, Organization: p.OrganizationID, ProjectID: p.ProjectID, OwnerSeat: seat, MandateRefs: []string{"ledger-fixture-mandate"}, Scope: []string{"ledger"}, AcceptanceRefs: []string{"offline-records"}, Baselines: []string{"initial-head"}, OwnershipKey: "ledger-" + seat, AuthorizationID: "ledger-fixture-admission", WorkLedgerAdmission: &workledger.Admission{Schema: "zeo.work-ledger-admission/v1", Scope: scope, Verbs: []string{"open", "transition"}}}
+		if r, err := org.AdmitPacket(p, packet, b.CapsuleID, subject); err != nil || r.Decision != "AUTHORIZED" {
+			t.Fatal(r, err)
+		}
+		session := DeliverySession{SchemaVersion: 1, SessionID: "session-" + seat, PacketID: packet.PacketID, Seat: seat, BindingEventID: b.EventID, ProviderSessionID: b.ProviderSessionID, OpenedAt: time.Now().UTC().Format(time.RFC3339Nano)}
+		if r, err := org.OpenSession(p, packet, session, b.CapsuleID, subject); err != nil || r.Decision != "AUTHORIZED" {
+			t.Fatal(r, err)
+		}
+	}
+	first, err := admittedLedgerAppend(context.Background(), org, root, "principal", 200, true)
+	if err != nil {
+		t.Fatal(err)
+	}
+	ctx, cancel := context.WithTimeout(context.Background(), time.Minute)
+	defer cancel()
+	type outcome struct {
+		raw []byte
+		err error
+	}
+	done := make(chan outcome, 2)
+	for i, seat := range seats[1:] {
+		go func(i int, seat string) {
+			cmd := exec.CommandContext(ctx, os.Args[0], "-test.run=^TestAdmittedLedgerProcessHelper$")
+			cmd.Env = append(os.Environ(), "ZEO_ADMITTED_LEDGER_TEST_ROOT="+root, "ZEO_ADMITTED_LEDGER_TEST_ORG="+org.Root, "ZEO_ADMITTED_LEDGER_TEST_SEAT="+seat, "ZEO_ADMITTED_LEDGER_TEST_SUBJECT="+strconv.Itoa(201+i))
+			raw, err := cmd.CombinedOutput()
+			done <- outcome{raw, err}
+		}(i, seat)
+	}
+	records := map[uint64]workledger.Record{}
+	for i := 0; i < 2; i++ {
+		result := <-done
+		if result.err != nil {
+			t.Fatalf("admitted child: %v %s", result.err, result.raw)
+		}
+		var receipt workledger.AppendReceipt
+		if json.Unmarshal(bytes.TrimSpace(result.raw), &receipt) != nil {
+			t.Fatalf("receipt: %s", result.raw)
+		}
+		data, err := os.ReadFile(filepath.Join(root, receipt.RecordPath))
+		if err != nil {
+			t.Fatal(err)
+		}
+		record, err := workledger.ReadSOWRecord(root, scope, receipt.RecordPath, data)
+		if err != nil {
+			t.Fatal(err)
+		}
+		records[record.Envelope.Sequence] = record
+	}
+	if len(records) != 2 || records[2].Envelope.Sequence != 2 || records[3].Envelope.Sequence != 3 || records[2].Envelope.Previous != first.RecordDigest || records[3].Envelope.Previous != records[2].Digest {
+		t.Fatal("admitted records not ordered")
+	}
+	for _, seat := range seats[1:] {
+		if !bytes.Contains(records[3].Document, []byte("Retained seat: "+seat)) {
+			t.Fatal("lost seat update", seat)
+		}
+	}
+	if ledgerGitFixtureCommand(t, root, "status", "--porcelain") != "" || ledgerGitFixtureCommand(t, root, "rev-list", "--count", first.Commit+"..HEAD") != "2" {
+		t.Fatal("Git conflicts or duplicate commits")
+	}
+	clone := filepath.Join(t.TempDir(), "offline")
+	ledgerGitFixtureCommand(t, root, "clone", "--no-local", root, clone)
+	for _, record := range records {
+		data, err := os.ReadFile(filepath.Join(clone, record.RelativePath))
+		if err != nil {
+			t.Fatal(err)
+		}
+		if _, err := workledger.ReadSOWRecord(clone, scope, record.RelativePath, data); err != nil {
+			t.Fatal("offline clone incomplete", err)
+		}
+	}
+}
diff --git a/internal/workledger/git_store.go b/internal/workledger/git_store.go
new file mode 100644
index 00000000..7615f91f
--- /dev/null
+++ b/internal/workledger/git_store.go
@@ -0,0 +1,667 @@
+package workledger
+
+import (
+	"bufio"
+	"bytes"
+	"context"
+	"database/sql"
+	"encoding/json"
+	"errors"
+	"fmt"
+	"io"
+	"math"
+	"net/url"
+	"os"
+	"os/exec"
+	"path/filepath"
+	"reflect"
+	"regexp"
+	"strconv"
+	"strings"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authoring"
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
+	_ "modernc.org/sqlite"
+)
+
+var ErrStore = errors.New("workledger.store_refused")
+var ErrOperationConflict = errors.New("workledger.operation_conflict")
+var ErrHeadChanged = errors.New("workledger.git_head_changed")
+var ErrPendingOperation = errors.New("workledger.pending_operation")
+var gitObjectID = regexp.MustCompile(`^(?:[0-9a-f]{40}|[0-9a-f]{64})$`)
+
+// GitStore is installed by the runtime for its exclusively owned record checkout.
+// Paths, executable and ref are configuration, never socket request fields.
+// AppendSOW must run inside the canonical organization admission callback.
+type GitStore struct {
+	root, git, ref, control  string
+	organization, repository string
+	rootInfo                 os.FileInfo
+	after                    func(string) // deterministic interruption boundary for process fixtures
+}
+
+type GitStoreConfig struct {
+	Root             string
+	GitBinary        string
+	Ref              string
+	Organization     string
+	RecordRepository string
+}
+
+type SOWOperation struct {
+	ID      string `json:"id"`
+	Kind    string `json:"kind"`
+	Payload []byte `json:"payload"`
+}
+
+type AppendReceipt struct {
+	Schema        string    `json:"schema"`
+	Scope         Scope     `json:"scope"`
+	OperationID   string    `json:"operation_id"`
+	RequestDigest string    `json:"request_digest"`
+	RecordDigest  string    `json:"record_digest"`
+	RecordPath    string    `json:"record_path"`
+	Commit        string    `json:"commit"`
+	RecordedAt    time.Time `json:"recorded_at"`
+}
+
+type appendIntent struct {
+	Schema        string       `json:"schema"`
+	Scope         Scope        `json:"scope"`
+	Seat          string       `json:"seat"`
+	Operation     SOWOperation `json:"operation"`
+	RequestDigest string       `json:"request_digest"`
+	OldHead       string       `json:"old_head"`
+	Record        Record       `json:"record"`
+}
+
+func NewGitStore(ctx context.Context, config GitStoreConfig) (*GitStore, error) {
+	root, gitBinary, ref := config.Root, config.GitBinary, config.Ref
+	if !opaque.MatchString(config.Organization) || !repository(config.RecordRepository) {
+		return nil, ErrStore
+	}
+	if !filepath.IsAbs(root) || filepath.Clean(root) != root || !filepath.IsAbs(gitBinary) || filepath.Clean(gitBinary) != gitBinary || !strings.HasPrefix(ref, "refs/heads/") {
+		return nil, ErrStore
+	}
+	info, err := os.Lstat(root)
+	if err != nil || !info.IsDir() || info.Mode()&os.ModeSymlink != 0 || !ownedFile(info) || info.Mode().Perm()&0022 != 0 {
+		return nil, ErrStore
+	}
+	resolved, err := filepath.EvalSymlinks(root)
+	if err != nil || resolved != root {
+		return nil, ErrStore
+	}
+	s := &GitStore{root: root, git: gitBinary, ref: ref, rootInfo: info, organization: config.Organization, repository: config.RecordRepository}
+	if _, err := s.run(ctx, nil, nil, 4096, "check-ref-format", ref); err != nil {
+		return nil, ErrStore
+	}
+	top, err := s.run(ctx, nil, nil, 4096, "rev-parse", "--show-toplevel")
+	if err != nil || strings.TrimSpace(string(top)) != root {
+		return nil, ErrStore
+	}
+	gitdir, err := s.run(ctx, nil, nil, 4096, "rev-parse", "--absolute-git-dir")
+	if err != nil {
+		return nil, ErrStore
+	}
+	dir := strings.TrimSpace(string(gitdir))
+	if !filepath.IsAbs(dir) {
+		return nil, ErrStore
+	}
+	resolved, err = filepath.EvalSymlinks(dir)
+	if err != nil || resolved != dir {
+		return nil, ErrStore
+	}
+	s.control = filepath.Join(dir, "zeo-work-ledger")
+	if _, err := s.head(ctx); err != nil {
+		return nil, err
+	}
+	return s, nil
+}
+
+func (s *GitStore) command(ctx context.Context, env []string, args ...string) *exec.Cmd {
+	fixed := []string{"-c", "core.hooksPath=/dev/null", "-c", "core.fsmonitor=false", "-c", "commit.gpgsign=false", "-c", "log.showSignature=false", "-c", "i18n.commitEncoding=UTF-8", "-c", "color.ui=false", "-c", "core.attributesFile=/dev/null", "-c", "core.fsync=all", "-c", "safe.directory=" + s.root, "-C", s.root}
+	cmd := exec.CommandContext(ctx, s.git, append(fixed, args...)...)
+	cmd.Env = append([]string{"PATH=/usr/bin:/bin", "HOME=/nonexistent", "LC_ALL=C", "GIT_CONFIG_NOSYSTEM=1", "GIT_CONFIG_GLOBAL=/dev/null", "GIT_ATTR_NOSYSTEM=1", "GIT_NO_REPLACE_OBJECTS=1", "GIT_NO_LAZY_FETCH=1", "GIT_ALLOW_PROTOCOL=", "GIT_TERMINAL_PROMPT=0"}, env...)
+	return cmd
+}
+
+type boundedOutput struct {
+	data  bytes.Buffer
+	limit int
+}
+
+func (b *boundedOutput) Write(p []byte) (int, error) {
+	if len(p) > b.limit-b.data.Len() {
+		return 0, ErrStore
+	}
+	return b.data.Write(p)
+}
+func (s *GitStore) run(ctx context.Context, env []string, input []byte, limit int, args ...string) ([]byte, error) {
+	ctx, cancel := context.WithTimeout(ctx, 30*time.Second)
+	defer cancel()
+	cmd := s.command(ctx, env, args...)
+	cmd.Stdin = bytes.NewReader(input)
+	out := &boundedOutput{limit: limit}
+	cmd.Stdout = out
+	cmd.Stderr = &boundedOutput{limit: 8192}
+	if err := cmd.Run(); err != nil {
+		return nil, fmt.Errorf("%w: git_%s", ErrStore, args[0])
+	}
+	return bytes.Clone(out.data.Bytes()), nil
+}
+func (s *GitStore) head(ctx context.Context) (string, error) {
+	if s.control != "" {
+		dir, err := s.run(ctx, nil, nil, 4096, "rev-parse", "--absolute-git-dir")
+		if err != nil || strings.TrimSpace(string(dir)) != filepath.Dir(s.control) {
+			return "", ErrStore
+		}
+		top, err := s.run(ctx, nil, nil, 4096, "rev-parse", "--show-toplevel")
+		if err != nil || strings.TrimSpace(string(top)) != s.root {
+			return "", ErrStore
+		}
+	}
+	origin, err := s.run(ctx, nil, nil, 4096, "config", "--local", "--get-all", "remote.origin.url")
+	url := strings.TrimSpace(string(origin))
+	if err != nil || (url != "https://github.com/"+s.repository+".git" && url != "git@github.com:"+s.repository+".git") {
+		return "", ErrStore
+	}
+	ref, err := s.run(ctx, nil, nil, 4096, "symbolic-ref", "--quiet", "HEAD")
+	if err != nil || strings.TrimSpace(string(ref)) != s.ref {
+		return "", ErrHeadChanged
+	}
+	out, err := s.run(ctx, nil, nil, 4096, "rev-parse", "--verify", s.ref+"^{commit}")
+	h := strings.TrimSpace(string(out))
+	if err != nil || !gitObjectID.MatchString(h) {
+		return "", ErrStore
+	}
+	return h, nil
+}
+func (s *GitStore) object(ctx context.Context, head, path string) ([]byte, error) {
+	return s.run(ctx, nil, nil, MaxRecordBytes, "show", head+":"+path)
+}
+func requestDigest(scope Scope, seat string, op SOWOperation) string {
+	data, _ := json.Marshal(struct {
+		Scope     Scope
+		Seat      string
+		Operation SOWOperation
+	}{scope, seat, op})
+	return digest(data)
+}
+func operationKey(scope Scope, id string) string {
+	data, _ := json.Marshal(struct {
+		Scope Scope
+		ID    string
+	}{scope, id})
+	return strings.TrimPrefix(digest(data), "sha256:")
+}
+func (s *GitStore) boundary(stage string) {
+	if s.after != nil {
+		s.after(stage)
+	}
+}
+
+// AppendSOW serializes a pure local transformation of the current SOW. Payload
+// retains the complete fixed-verb request; replay never calls prepare again.
+// prepare receives a verified private copy of the current record (nil at open).
+// It must not invoke a model/provider or acquire organization custody locks.
+// Scope, seat and verb/role permission must already come from runtime admission.
+func (s *GitStore) AppendSOW(ctx context.Context, scope Scope, seat string, op SOWOperation, prepare func(*Record) ([]byte, error)) (AppendReceipt, error) {
+	if scope.Validate() != nil || scope.Organization != s.organization || scope.RecordRepository != s.repository || !opaque.MatchString(seat) || !opaque.MatchString(op.ID) || len(op.Payload) == 0 || len(op.Payload) > MaxRecordBytes || prepare == nil {
+		return AppendReceipt{}, ErrStore
+	}
+	scope.Issues = append([]int(nil), scope.Issues...)
+	op.Payload = bytes.Clone(op.Payload)
+	switch op.Kind {
+	case "charter", "transition", "claim", "bind", "finding", "closeout":
+	default:
+		return AppendReceipt{}, ErrStore
+	}
+	lock, err := lockCheckout(ctx, s.root, s.rootInfo)
+	if err != nil {
+		return AppendReceipt{}, err
+	}
+	defer lock()
+	if err := privateDirectory(s.control); err != nil {
+		return AppendReceipt{}, err
+	}
+	head, err := s.head(ctx)
+	if err != nil {
+		return AppendReceipt{}, err
+	}
+	key := operationKey(scope, op.ID)
+	intentPath := filepath.Join(s.control, key+".intent.json")
+	want := requestDigest(scope, seat, op)
+	var intent appendIntent
+	data, err := readOwned(intentPath, 4*MaxRecordBytes, 0600)
+	activePath := filepath.Join(s.control, "active.json")
+	active, activeErr := readOwned(activePath, 4*MaxRecordBytes, 0600)
+	if activeErr == nil {
+		var pending appendIntent
+		if authorityjson.Decode(active, &pending) != nil || pending.Schema != "zeo.work-ledger-intent/v1" {
+			return AppendReceipt{}, ErrStore
+		}
+		if operationKey(pending.Scope, pending.Operation.ID) != key || pending.RequestDigest != want {
+			return AppendReceipt{}, ErrPendingOperation
+		}
+		if err == nil && !bytes.Equal(data, active) {
+			return AppendReceipt{}, ErrStore
+		}
+		if err != nil && !errors.Is(err, os.ErrNotExist) {
+			return AppendReceipt{}, err
+		}
+		data, err = active, nil
+	} else if !errors.Is(activeErr, os.ErrNotExist) {
+		return AppendReceipt{}, activeErr
+	} else if err == nil {
+		// An archived intent without an active slot must already have completed.
+		// Absence alone cannot authorize recovery of an uncommitted operation.
+		if _, e := readOwned(filepath.Join(s.control, key+".receipt.json"), 65536, 0600); e != nil {
+			return AppendReceipt{}, ErrStore
+		}
+	}
+	if err == nil {
+		if authorityjson.Decode(data, &intent) != nil || intent.Schema != "zeo.work-ledger-intent/v1" || intent.RequestDigest != want || requestDigest(intent.Scope, intent.Seat, intent.Operation) != want || !gitObjectID.MatchString(intent.OldHead) {
+			return AppendReceipt{}, ErrOperationConflict
+		}
+		encoded, _ := json.Marshal(intent)
+		if !bytes.Equal(encoded, data) {
+			return AppendReceipt{}, ErrStore
+		}
+		if !reflect.DeepEqual(intent.Scope, scope) || intent.Seat != seat || !reflect.DeepEqual(intent.Operation, op) {
+			return AppendReceipt{}, ErrOperationConflict
+		}
+		record, e := ReadSOWRecord(s.root, scope, intent.Record.RelativePath, intent.Record.Document)
+		if e != nil || !reflect.DeepEqual(record, intent.Record) || record.Envelope.RequestDigest != want || record.Envelope.OperationID != op.ID || record.Envelope.Seat != seat || record.Envelope.Kind != op.Kind {
+			return AppendReceipt{}, ErrStore
+		}
+		previous, duplicate, e := s.scanLane(ctx, intent.OldHead, scope, op.ID)
+		if e != nil || duplicate != nil {
+			return AppendReceipt{}, ErrStore
+		}
+		if previous == nil {
+			if record.Envelope.Sequence != 1 || record.Envelope.Kind != "charter" {
+				return AppendReceipt{}, ErrStore
+			}
+		} else if VerifySuccessor(s.root, scope, *previous, record) != nil {
+			return AppendReceipt{}, ErrStore
+		}
+		if errors.Is(activeErr, os.ErrNotExist) {
+			retained, e := readOwned(filepath.Join(s.control, key+".receipt.json"), 65536, 0600)
+			var completed AppendReceipt
+			if e != nil || authorityjson.Decode(retained, &completed) != nil || !gitObjectID.MatchString(completed.Commit) || !reflect.DeepEqual(completed, receiptFor(scope, op.ID, want, record, completed.Commit)) {
+				return AppendReceipt{}, ErrStore
+			}
+			encoded, _ := json.Marshal(completed)
+			if !bytes.Equal(encoded, retained) {
+				return AppendReceipt{}, ErrStore
+			}
+			if _, e := s.run(ctx, nil, nil, 4096, "merge-base", "--is-ancestor", completed.Commit, head); e != nil {
+				return AppendReceipt{}, ErrStore
+			}
+			blob, e := s.object(ctx, completed.Commit, record.RelativePath)
+			if e != nil || !bytes.Equal(blob, record.Document) {
+				return AppendReceipt{}, ErrStore
+			}
+		}
+		if err := writeImmutable(intentPath, data, 0600); err != nil {
+			return AppendReceipt{}, err
+		}
+		if activeErr == nil {
+			if err := writeImmutable(activePath, data, 0600); err != nil {
+				return AppendReceipt{}, err
+			}
+		}
+	} else if !errors.Is(err, os.ErrNotExist) {
+		return AppendReceipt{}, err
+	} else {
+		tip, existing, err := s.scanLane(ctx, head, scope, op.ID)
+		if err != nil {
+			return AppendReceipt{}, err
+		}
+		if existing != nil {
+			if existing.Envelope.RequestDigest != want || existing.Envelope.Seat != seat || existing.Envelope.Kind != op.Kind {
+				return AppendReceipt{}, ErrOperationConflict
+			}
+			commit, err := s.run(ctx, nil, nil, 4096, "log", "-1", "--format=%H", head, "--", existing.RelativePath)
+			if err != nil {
+				return AppendReceipt{}, err
+			}
+			id := strings.TrimSpace(string(commit))
+			if !gitObjectID.MatchString(id) {
+				return AppendReceipt{}, ErrStore
+			}
+			return receiptFor(scope, op.ID, want, *existing, id), nil
+		}
+		var offered *Record
+		if tip != nil {
+			copy := *tip
+			copy.Document = bytes.Clone(tip.Document)
+			copy.Envelope.Scope.Issues = append([]int(nil), tip.Envelope.Scope.Issues...)
+			offered = &copy
+		}
+		source, err := prepare(offered)
+		if err != nil {
+			return AppendReceipt{}, err
+		}
+		fm, body, err := corpus.ParseFrontmatter(source)
+		if err != nil || !unambiguousFields(fm) {
+			return AppendReceipt{}, ErrRecord
+		}
+		for k := range fm {
+			if strings.EqualFold(k, envelopeField) {
+				return AppendReceipt{}, ErrRecord
+			}
+		}
+		sequence := uint64(1)
+		previous := ""
+		rev := 1
+		now := time.Now().UTC()
+		if tip != nil {
+			if tip.Envelope.Sequence >= math.MaxInt64 {
+				return AppendReceipt{}, ErrStore
+			}
+			sequence = tip.Envelope.Sequence + 1
+			previous = tip.Digest
+			prior, _, err := corpus.ParseFrontmatter(tip.Document)
+			if err != nil {
+				return AppendReceipt{}, ErrRecord
+			}
+			oldRev, ok := prior["rev"].(int)
+			if !ok || oldRev == math.MaxInt {
+				return AppendReceipt{}, ErrRecord
+			}
+			rev = oldRev + 1
+			if now.Before(tip.Envelope.RecordedAt) {
+				return AppendReceipt{}, ErrStore
+			}
+		}
+		fm["rev"] = rev
+		fm["updated"] = now.Format("2006-01-02")
+		fm["supersedes"] = "none"
+		if previous != "" {
+			fm["supersedes"] = previous
+		}
+		source, err = corpus.RenderFrontmatter(fm, body)
+		if err != nil {
+			return AppendReceipt{}, ErrRecord
+		}
+		record, err := BuildSOWRecord(s.root, Envelope{Schema: "zeo.work-ledger-record/v1", Scope: scope, Kind: op.Kind, Sequence: sequence, Previous: previous, OperationID: op.ID, Seat: seat, RecordedAt: now, RequestDigest: want}, source)
+		if err != nil {
+			return AppendReceipt{}, err
+		}
+		if tip != nil && VerifySuccessor(s.root, scope, *tip, record) != nil {
+			return AppendReceipt{}, ErrRecord
+		}
+		if _, err := authoring.ContainedPath(s.root, filepath.FromSlash(record.RelativePath)); err != nil {
+			return AppendReceipt{}, ErrStore
+		}
+		intent = appendIntent{"zeo.work-ledger-intent/v1", scope, seat, op, want, head, record}
+		data, err = json.Marshal(intent)
+		if err != nil || len(data) > 4*MaxRecordBytes {
+			return AppendReceipt{}, ErrStore
+		}
+		if err := writeImmutable(activePath, data, 0600); err != nil {
+			return AppendReceipt{}, err
+		}
+		if err := writeImmutable(intentPath, data, 0600); err != nil {
+			return AppendReceipt{}, err
+		}
+		s.boundary("intent")
+	}
+	commit, err := s.commitRecord(ctx, intent, head)
+	if err != nil {
+		return AppendReceipt{}, err
+	}
+	receipt := receiptFor(scope, op.ID, want, intent.Record, commit)
+	receiptData, _ := json.Marshal(receipt)
+	if err := writeImmutable(filepath.Join(s.control, key+".receipt.json"), receiptData, 0600); err != nil {
+		return AppendReceipt{}, err
+	}
+	s.boundary("receipt")
+	if err := clearActive(activePath, data); err != nil {
+		return AppendReceipt{}, err
+	}
+	return receipt, nil
+}
+func receiptFor(scope Scope, id, want string, record Record, commit string) AppendReceipt {
+	return AppendReceipt{"zeo.work-ledger-append/v1", scope, id, want, record.Digest, record.RelativePath, commit, record.Envelope.RecordedAt}
+}
+
+// scanLane builds a disposable disk index from Git blobs, not a database of
+// authority. Its uniqueness constraints and joins validate the complete chain
+// without retaining all record bodies or imposing a maximum history length.
+func (s *GitStore) scanLane(ctx context.Context, head string, scope Scope, operation string) (*Record, *Record, error) {
+	temp, err := os.CreateTemp(s.control, "scan-*.sqlite")
+	if err != nil {
+		return nil, nil, ErrStore
+	}
+	name := temp.Name()
+	temp.Close()
+	defer os.Remove(name)
+	db, err := sql.Open("sqlite", (&url.URL{Scheme: "file", Path: name}).String())
+	if err != nil {
+		return nil, nil, ErrStore
+	}
+	defer db.Close()
+	db.SetMaxOpenConns(1)
+	if _, err := db.ExecContext(ctx, `CREATE TABLE records(seq INTEGER PRIMARY KEY CHECK(seq>0), digest TEXT UNIQUE NOT NULL, previous TEXT NOT NULL, operation TEXT UNIQUE NOT NULL, path TEXT NOT NULL, seconds INTEGER NOT NULL, nanos INTEGER NOT NULL, rev INTEGER NOT NULL)`); err != nil {
+		return nil, nil, ErrStore
+	}
+	prefix := fmt.Sprintf("%s-SOW-%02d-", scope.Stream, scope.Number)
+	dir := filepath.ToSlash(filepath.Join("projects", scope.Project, "sow", scope.Stream))
+	err = s.walkTree(ctx, head, dir, func(path, blob string) error {
+		if !strings.HasPrefix(filepath.Base(path), prefix) {
+			return nil
+		}
+		if filepath.ToSlash(filepath.Dir(path)) != dir {
+			return ErrRecord
+		}
+		data, err := s.run(ctx, nil, nil, MaxRecordBytes, "cat-file", "blob", blob)
+		if err != nil {
+			return err
+		}
+		record, err := ReadSOWRecord(s.root, scope, path, data)
+		if err != nil || record.Envelope.RequestDigest == "" || record.Envelope.Sequence > math.MaxInt64 {
+			return ErrRecord
+		}
+		fm, _, err := corpus.ParseFrontmatter(data)
+		if err != nil {
+			return ErrRecord
+		}
+		rev, ok := fm["rev"].(int)
+		if !ok {
+			return ErrRecord
+		}
+		_, err = db.ExecContext(ctx, `INSERT INTO records VALUES(?,?,?,?,?,?,?,?)`, record.Envelope.Sequence, record.Digest, record.Envelope.Previous, record.Envelope.OperationID, path, record.Envelope.RecordedAt.Unix(), record.Envelope.RecordedAt.Nanosecond(), rev)
+		if err != nil {
+			return ErrRecord
+		}
+		return nil
+	})
+	if err != nil {
+		return nil, nil, err
+	}
+	var count, maxSeq int64
+	if err := db.QueryRowContext(ctx, `SELECT count(*),coalesce(max(seq),0) FROM records`).Scan(&count, &maxSeq); err != nil || count != maxSeq {
+		return nil, nil, ErrRecord
+	}
+	var bad int
+	if err := db.QueryRowContext(ctx, `SELECT count(*) FROM records r LEFT JOIN records p ON p.seq=r.seq-1 WHERE (r.seq=1 AND (r.previous!='' OR r.rev!=1)) OR (r.seq>1 AND (p.seq IS NULL OR r.previous!=p.digest OR r.rev!=p.rev+1 OR r.seconds<p.seconds OR (r.seconds=p.seconds AND r.nanos<p.nanos)))`).Scan(&bad); err != nil || bad != 0 {
+		return nil, nil, ErrRecord
+	}
+	load := func(query string, arg any) (*Record, error) {
+		var path string
+		err := db.QueryRowContext(ctx, query, arg).Scan(&path)
+		if errors.Is(err, sql.ErrNoRows) {
+			return nil, nil
+		}
+		if err != nil {
+			return nil, ErrStore
+		}
+		data, err := s.object(ctx, head, path)
+		if err != nil {
+			return nil, err
+		}
+		r, err := ReadSOWRecord(s.root, scope, path, data)
+		return &r, err
+	}
+	tip, err := load(`SELECT path FROM records WHERE seq=?`, maxSeq)
+	if err != nil {
+		return nil, nil, err
+	}
+	existing, err := load(`SELECT path FROM records WHERE operation=?`, operation)
+	return tip, existing, err
+}
+
+func (s *GitStore) walkTree(ctx context.Context, head, dir string, visit func(string, string) error) error {
+	ctx, cancel := context.WithCancel(ctx)
+	defer cancel()
+	cmd := s.command(ctx, nil, "ls-tree", "-rz", head, "--", dir)
+	pipe, err := cmd.StdoutPipe()
+	if err != nil {
+		return ErrStore
+	}
+	cmd.Stderr = &boundedOutput{limit: 8192}
+	if err := cmd.Start(); err != nil {
+		return ErrStore
+	}
+	reader := bufio.NewReaderSize(pipe, 8192)
+	var result error
+	for {
+		row, err := reader.ReadSlice(0)
+		if err == io.EOF {
+			break
+		}
+		if err != nil {
+			result = ErrStore
+			break
+		}
+		fields, path, ok := strings.Cut(string(row[:len(row)-1]), "\t")
+		parts := strings.Fields(fields)
+		if !ok || len(parts) != 3 || parts[0] != "100644" || parts[1] != "blob" || !gitObjectID.MatchString(parts[2]) || !filepath.IsLocal(path) {
+			result = ErrStore
+			break
+		}
+		if err := visit(path, parts[2]); err != nil {
+			result = err
+			break
+		}
+	}
+	if result != nil {
+		cancel()
+	}
+	err = cmd.Wait()
+	if result != nil {
+		return result
+	}
+	if err != nil {
+		return ErrStore
+	}
+	return nil
+}
+
+func (s *GitStore) commitRecord(ctx context.Context, intent appendIntent, head string) (string, error) {
+	record := intent.Record
+	index, err := os.CreateTemp(s.control, "git-index-*")
+	if err != nil {
+		return "", ErrStore
+	}
+	indexPath := index.Name()
+	index.Close()
+	os.Remove(indexPath)
+	defer os.Remove(indexPath)
+	env := []string{"GIT_INDEX_FILE=" + indexPath}
+	if _, err := s.run(ctx, env, nil, 4096, "read-tree", intent.OldHead); err != nil {
+		return "", err
+	}
+	blob, err := s.run(ctx, nil, record.Document, 4096, "hash-object", "-w", "--stdin")
+	if err != nil {
+		return "", err
+	}
+	blobID := strings.TrimSpace(string(blob))
+	if !gitObjectID.MatchString(blobID) {
+		return "", ErrStore
+	}
+	if _, err := s.run(ctx, env, nil, 4096, "update-index", "--add", "--cacheinfo", "100644,"+blobID+","+record.RelativePath); err != nil {
+		return "", err
+	}
+	tree, err := s.run(ctx, env, nil, 4096, "write-tree")
+	if err != nil {
+		return "", err
+	}
+	treeID := strings.TrimSpace(string(tree))
+	if !gitObjectID.MatchString(treeID) {
+		return "", ErrStore
+	}
+	date := strconv.FormatInt(record.Envelope.RecordedAt.Unix(), 10) + " +0000"
+	identity := []string{"GIT_AUTHOR_NAME=Zero Employee Runtime", "GIT_AUTHOR_EMAIL=runtime@zeroemployee.invalid", "GIT_COMMITTER_NAME=Zero Employee Runtime", "GIT_COMMITTER_EMAIL=runtime@zeroemployee.invalid", "GIT_AUTHOR_DATE=" + date, "GIT_COMMITTER_DATE=" + date}
+	next, err := s.run(ctx, identity, []byte("Work ledger "+record.Digest+"\n"), 4096, "commit-tree", treeID, "-p", intent.OldHead)
+	if err != nil {
+		return "", err
+	}
+	commit := strings.TrimSpace(string(next))
+	if !gitObjectID.MatchString(commit) {
+		return "", ErrStore
+	}
+	// A lost ref-update reply is reconciled by exact deterministic commit ancestry.
+	if head != intent.OldHead {
+		if _, err := s.run(ctx, nil, nil, 4096, "merge-base", "--is-ancestor", commit, head); err != nil {
+			return "", ErrHeadChanged
+		}
+	} else {
+		if err := s.checkIndex(ctx, intent.OldHead); err != nil {
+			return "", err
+		}
+		current, err := s.head(ctx)
+		if err != nil || current != head {
+			return "", ErrHeadChanged
+		}
+		if _, err := s.run(ctx, nil, nil, 4096, "update-ref", s.ref, commit, intent.OldHead); err != nil {
+			return "", err
+		}
+		s.boundary("git-ref")
+		head = commit
+	}
+	actual, err := s.object(ctx, head, record.RelativePath)
+	if err != nil || !bytes.Equal(actual, record.Document) {
+		return "", ErrStore
+	}
+	path, err := authoring.ContainedPath(s.root, filepath.FromSlash(record.RelativePath))
+	if err != nil {
+		return "", ErrStore
+	}
+	if err := makeRecordParents(s.root, filepath.Dir(path)); err != nil {
+		return "", err
+	}
+	if err := writeImmutable(path, record.Document, 0644); err != nil {
+		return "", err
+	}
+	s.boundary("record")
+	// Never replace an unrelated staged index. Recovery accepts exactly the old
+	// index or the current committed tree, then advances only the former.
+	if err := s.checkIndex(ctx, head); err != nil {
+		if head != commit || s.checkIndex(ctx, intent.OldHead) != nil {
+			return "", ErrHeadChanged
+		}
+		if _, err := s.run(ctx, nil, nil, 4096, "read-tree", head); err != nil {
+			return "", err
+		}
+	}
+	if current, err := s.head(ctx); err != nil || current != head {
+		return "", ErrHeadChanged
+	}
+	return commit, nil
+}
+func (s *GitStore) checkIndex(ctx context.Context, head string) error {
+	actual, err := s.run(ctx, nil, nil, 4096, "write-tree")
+	if err != nil {
+		return ErrStore
+	}
+	expected, err := s.run(ctx, nil, nil, 4096, "rev-parse", head+"^{tree}")
+	if err != nil || !bytes.Equal(actual, expected) {
+		return ErrHeadChanged
+	}
+	return nil
+}
diff --git a/internal/workledger/git_store_files.go b/internal/workledger/git_store_files.go
new file mode 100644
index 00000000..dbf797b2
--- /dev/null
+++ b/internal/workledger/git_store_files.go
@@ -0,0 +1,239 @@
+//go:build linux || darwin
+
+package workledger
+
+import (
+	"bytes"
+	"context"
+	"errors"
+	"io"
+	"os"
+	"path/filepath"
+	"strings"
+	"syscall"
+	"time"
+
+	"golang.org/x/sys/unix"
+)
+
+func ownedFile(info os.FileInfo) bool {
+	st, ok := info.Sys().(*syscall.Stat_t)
+	return ok && st.Uid == uint32(os.Geteuid())
+}
+func links(info os.FileInfo) uint64 {
+	st, ok := info.Sys().(*syscall.Stat_t)
+	if !ok {
+		return 0
+	}
+	return uint64(st.Nlink)
+}
+func safeDirectory(path string, mode os.FileMode) error {
+	info, err := os.Lstat(path)
+	if err != nil || !info.IsDir() || info.Mode()&os.ModeSymlink != 0 || !ownedFile(info) || info.Mode().Perm()&0022 != 0 {
+		return ErrStore
+	}
+	if mode != 0 && info.Mode().Perm() != mode {
+		return ErrStore
+	}
+	return nil
+}
+func syncDirectory(path string) error {
+	f, err := os.OpenFile(path, os.O_RDONLY|unix.O_DIRECTORY|unix.O_NOFOLLOW, 0)
+	if err != nil {
+		return ErrStore
+	}
+	defer f.Close()
+	if f.Sync() != nil {
+		return ErrStore
+	}
+	return nil
+}
+func privateDirectory(path string) error {
+	if safeDirectory(filepath.Dir(path), 0) != nil {
+		return ErrStore
+	}
+	if err := os.Mkdir(path, 0700); err != nil && !errors.Is(err, os.ErrExist) {
+		return ErrStore
+	}
+	if safeDirectory(path, 0700) != nil {
+		return ErrStore
+	}
+	return syncDirectory(filepath.Dir(path))
+}
+func makeRecordParents(root, dir string) error {
+	relative, err := filepath.Rel(root, dir)
+	if err != nil || !filepath.IsLocal(relative) {
+		return ErrStore
+	}
+	path := root
+	for _, part := range strings.Split(relative, string(filepath.Separator)) {
+		next := filepath.Join(path, part)
+		if err := os.Mkdir(next, 0755); err != nil && !errors.Is(err, os.ErrExist) {
+			return ErrStore
+		}
+		if safeDirectory(next, 0) != nil || syncDirectory(path) != nil {
+			return ErrStore
+		}
+		path = next
+	}
+	return nil
+}
+func lockCheckout(ctx context.Context, path string, expected os.FileInfo) (func(), error) {
+	f, err := os.OpenFile(path, os.O_RDONLY|unix.O_DIRECTORY|unix.O_NOFOLLOW, 0)
+	if err != nil {
+		return nil, ErrStore
+	}
+	fail := func() (func(), error) { f.Close(); return nil, ErrStore }
+	info, err := f.Stat()
+	if err != nil || !os.SameFile(info, expected) || !ownedFile(info) || info.Mode().Perm()&0022 != 0 {
+		return fail()
+	}
+	for {
+		err = unix.Flock(int(f.Fd()), unix.LOCK_EX|unix.LOCK_NB)
+		if err == nil {
+			break
+		}
+		if !errors.Is(err, unix.EWOULDBLOCK) && !errors.Is(err, unix.EAGAIN) {
+			return fail()
+		}
+		select {
+		case <-ctx.Done():
+			return fail()
+		case <-time.After(10 * time.Millisecond):
+		}
+	}
+	actual, err := os.Lstat(path)
+	if err != nil || !os.SameFile(actual, info) {
+		unix.Flock(int(f.Fd()), unix.LOCK_UN)
+		return fail()
+	}
+	return func() { _ = unix.Flock(int(f.Fd()), unix.LOCK_UN); _ = f.Close() }, nil
+}
+
+// readOwned permits a second link only when it is the exact named staging link
+// for this immutable target. Arbitrary hard links and symlink aliases refuse.
+func readOwned(path string, limit int, mode os.FileMode) ([]byte, error) {
+	f, err := os.OpenFile(path, os.O_RDONLY|unix.O_NOFOLLOW|unix.O_NONBLOCK, 0)
+	if err != nil {
+		return nil, err
+	}
+	defer f.Close()
+	info, err := f.Stat()
+	if err != nil || !info.Mode().IsRegular() || !ownedFile(info) || info.Mode().Perm() != mode {
+		return nil, ErrStore
+	}
+	if links(info) == 2 {
+		pending, e := os.Lstat(path + ".pending")
+		if e != nil || !pending.Mode().IsRegular() || !os.SameFile(info, pending) {
+			return nil, ErrStore
+		}
+	} else if links(info) != 1 {
+		return nil, ErrStore
+	}
+	data, err := io.ReadAll(io.LimitReader(f, int64(limit)+1))
+	if err != nil || len(data) > limit {
+		return nil, ErrStore
+	}
+	return data, nil
+}
+
+// writeImmutable retains complete bytes, fsyncs them, links without replacement,
+// and fsyncs the directory. The named stage permits exact recovery after process
+// death between link and unlink. A partial one-link stage is uncommitted scratch.
+func writeImmutable(path string, data []byte, mode os.FileMode) error {
+	if !filepath.IsAbs(path) || filepath.Clean(path) != path || safeDirectory(filepath.Dir(path), 0) != nil {
+		return ErrStore
+	}
+	pending := path + ".pending"
+	existing, err := readOwned(path, len(data), mode)
+	if err == nil {
+		if !bytes.Equal(existing, data) {
+			return ErrOperationConflict
+		}
+		target, err := os.Lstat(path)
+		if err != nil {
+			return ErrStore
+		}
+		stage, err := os.Lstat(pending)
+		if err == nil {
+			if !stage.Mode().IsRegular() || !ownedFile(stage) || !os.SameFile(target, stage) {
+				return ErrStore
+			}
+			if err := os.Remove(pending); err != nil {
+				return ErrStore
+			}
+		} else if !errors.Is(err, os.ErrNotExist) {
+			return ErrStore
+		}
+		return syncDirectory(filepath.Dir(path))
+	}
+	if !errors.Is(err, os.ErrNotExist) {
+		return err
+	}
+	stage, err := readOwned(pending, 4*MaxRecordBytes, mode)
+	if err == nil && !bytes.Equal(stage, data) {
+		info, e := os.Lstat(pending)
+		if e != nil || links(info) != 1 {
+			return ErrStore
+		}
+		if os.Remove(pending) != nil {
+			return ErrStore
+		}
+		err = os.ErrNotExist
+	}
+	if errors.Is(err, os.ErrNotExist) {
+		f, e := os.OpenFile(pending, os.O_CREATE|os.O_EXCL|os.O_WRONLY|unix.O_NOFOLLOW, mode)
+		if e != nil {
+			return ErrStore
+		}
+		if f.Chmod(mode) != nil {
+			f.Close()
+			return ErrStore
+		}
+		_, writeErr := f.Write(data)
+		syncErr := f.Sync()
+		closeErr := f.Close()
+		if writeErr != nil || syncErr != nil || closeErr != nil {
+			return ErrStore
+		}
+	} else if err != nil {
+		return err
+	} else {
+		f, e := os.OpenFile(pending, os.O_RDONLY|unix.O_NOFOLLOW, 0)
+		if e != nil {
+			return ErrStore
+		}
+		e = f.Sync()
+		f.Close()
+		if e != nil {
+			return ErrStore
+		}
+	}
+	if err := os.Link(pending, path); err != nil {
+		return ErrStore
+	}
+	if syncDirectory(filepath.Dir(path)) != nil {
+		return ErrStore
+	}
+	if err := os.Remove(pending); err != nil {
+		return ErrStore
+	}
+	return syncDirectory(filepath.Dir(path))
+}
+
+func clearActive(path string, expected []byte) error {
+	data, err := readOwned(path, 4*MaxRecordBytes, 0600)
+	if errors.Is(err, os.ErrNotExist) {
+		return nil
+	}
+	if err != nil || !bytes.Equal(data, expected) {
+		return ErrStore
+	}
+	if err := writeImmutable(path, data, 0600); err != nil {
+		return err
+	}
+	if err := os.Remove(path); err != nil {
+		return ErrStore
+	}
+	return syncDirectory(filepath.Dir(path))
+}
diff --git a/internal/workledger/git_store_files_other.go b/internal/workledger/git_store_files_other.go
new file mode 100644
index 00000000..0c3c1b1f
--- /dev/null
+++ b/internal/workledger/git_store_files_other.go
@@ -0,0 +1,16 @@
+//go:build !linux && !darwin
+
+package workledger
+
+import (
+	"context"
+	"os"
+)
+
+func ownedFile(os.FileInfo) bool                                        { return false }
+func privateDirectory(string) error                                     { return ErrStore }
+func makeRecordParents(string, string) error                            { return ErrStore }
+func lockCheckout(context.Context, string, os.FileInfo) (func(), error) { return nil, ErrStore }
+func readOwned(string, int, os.FileMode) ([]byte, error)                { return nil, ErrStore }
+func writeImmutable(string, []byte, os.FileMode) error                  { return ErrStore }
+func clearActive(string, []byte) error                                  { return ErrStore }
diff --git a/internal/workledger/git_store_test.go b/internal/workledger/git_store_test.go
new file mode 100644
index 00000000..d537f703
--- /dev/null
+++ b/internal/workledger/git_store_test.go
@@ -0,0 +1,518 @@
+package workledger
+
+import (
+	"bytes"
+	"context"
+	"encoding/json"
+	"errors"
+	"fmt"
+	"io"
+	"os"
+	"os/exec"
+	"path/filepath"
+	"reflect"
+	"strings"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
+)
+
+func storeGit(t *testing.T, root string, args ...string) string {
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
+		t.Fatalf("git %v: %v %s", args, err, out)
+	}
+	return strings.TrimSpace(string(out))
+}
+func storeFixture(t *testing.T) (*GitStore, Scope, []byte) {
+	t.Helper()
+	root, e, source := fixture(t)
+	root, resolveErr := filepath.EvalSymlinks(root)
+	if resolveErr != nil {
+		t.Fatal(resolveErr)
+	}
+	storeGit(t, root, "init", "-b", "ledger")
+	if err := os.WriteFile(filepath.Join(root, "README.md"), []byte("Fixture record repository.\n"), 0644); err != nil {
+		t.Fatal(err)
+	}
+	storeGit(t, root, "add", "README.md")
+	storeGit(t, root, "commit", "-m", "Initialize fixture")
+	storeGit(t, root, "remote", "add", "origin", "https://github.com/owner/org.git")
+	git, err := exec.LookPath("git")
+	if err != nil {
+		t.Fatal(err)
+	}
+	s, err := NewGitStore(context.Background(), GitStoreConfig{Root: root, GitBinary: git, Ref: "refs/heads/ledger", Organization: e.Scope.Organization, RecordRepository: e.Scope.RecordRepository})
+	if err != nil {
+		t.Fatal(err)
+	}
+	return s, e.Scope, source
+}
+func opening() SOWOperation {
+	return SOWOperation{ID: "open", Kind: "charter", Payload: []byte(`{"verb":"open"}`)}
+}
+func transition(id string) SOWOperation {
+	raw, _ := json.Marshal(map[string]string{"verb": "transition", "marker": id})
+	return SOWOperation{ID: id, Kind: "transition", Payload: raw}
+}
+func appendMarker(id string) func(*Record) ([]byte, error) {
+	return func(current *Record) ([]byte, error) {
+		if current == nil {
+			return nil, ErrRecord
+		}
+		fields, body, err := corpus.ParseFrontmatter(current.Document)
+		if err != nil {
+			return nil, err
+		}
+		delete(fields, envelopeField)
+		body = append(body, []byte("\nRetained transition: "+id+"\n")...)
+		return corpus.RenderFrontmatter(fields, body)
+	}
+}
+func openFixture(t *testing.T, s *GitStore, scope Scope, source []byte) AppendReceipt {
+	t.Helper()
+	r, err := s.AppendSOW(context.Background(), scope, "principal", opening(), func(current *Record) ([]byte, error) {
+		if current != nil {
+			return nil, ErrRecord
+		}
+		return source, nil
+	})
+	if err != nil {
+		t.Fatal(err)
+	}
+	return r
+}
+func TestGitStoreAppendReplayAndOfflineClone(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	first := openFixture(t, s, scope, source)
+	second, err := s.AppendSOW(context.Background(), scope, "master", transition("second"), appendMarker("second"))
+	if err != nil {
+		t.Fatal(err)
+	}
+	replay, err := s.AppendSOW(context.Background(), scope, "principal", opening(), func(*Record) ([]byte, error) { t.Fatal("replayed transformation"); return nil, nil })
+	if err != nil || !reflect.DeepEqual(first, replay) {
+		t.Fatal("unstable old-operation replay", replay, err)
+	}
+	if storeGit(t, s.root, "status", "--porcelain") != "" {
+		t.Fatal("writer left a dirty index/worktree")
+	}
+	if got := storeGit(t, s.root, "rev-list", "--count", first.Commit+"..HEAD"); got != "1" {
+		t.Fatal("duplicate commit", got)
+	}
+	clone := filepath.Join(t.TempDir(), "offline-clone")
+	storeGit(t, s.root, "clone", "--no-local", s.root, clone)
+	clone, err = filepath.EvalSymlinks(clone)
+	if err != nil {
+		t.Fatal(err)
+	}
+	data, err := os.ReadFile(filepath.Join(clone, second.RecordPath))
+	if err != nil {
+		t.Fatal(err)
+	}
+	record, err := ReadSOWRecord(clone, scope, second.RecordPath, data)
+	if err != nil || record.Envelope.Sequence != 2 || record.Envelope.Previous != first.RecordDigest || !bytes.Contains(data, []byte("Retained transition: second")) {
+		t.Fatal("offline record incomplete", record.Envelope, err)
+	}
+	storeGit(t, clone, "remote", "set-url", "origin", "https://github.com/owner/org.git")
+	reopened, err := NewGitStore(context.Background(), GitStoreConfig{Root: clone, GitBinary: s.git, Ref: s.ref, Organization: scope.Organization, RecordRepository: scope.RecordRepository})
+	if err != nil {
+		t.Fatal(err)
+	}
+	// .git journal and derived index were not cloned. Git records still identify replay.
+	r, err := reopened.AppendSOW(context.Background(), scope, "master", transition("second"), func(*Record) ([]byte, error) { t.Fatal("clone replay transformed again"); return nil, nil })
+	if err != nil || !reflect.DeepEqual(r, second) {
+		t.Fatal("clone lost operation identity", r, err)
+	}
+	changed := transition("second")
+	changed.Payload = []byte(`{"verb":"transition","marker":"different"}`)
+	if _, err := reopened.AppendSOW(context.Background(), scope, "master", changed, appendMarker("changed")); !errors.Is(err, ErrOperationConflict) {
+		t.Fatal("changed replay accepted", err)
+	}
+}
+
+func TestGitStoreProcessHelper(t *testing.T) {
+	root := os.Getenv("ZEO_WORK_LEDGER_TEST_ROOT")
+	if root == "" {
+		return
+	}
+	git, err := exec.LookPath("git")
+	if err != nil {
+		t.Fatal(err)
+	}
+	scope := Scope{Organization: "org", Project: "project", Stream: "work-ledger", Number: 1, WorkRepository: "owner/runtime", RecordRepository: "owner/org", Issues: []int{717, 719}}
+	s, err := NewGitStore(context.Background(), GitStoreConfig{Root: root, GitBinary: git, Ref: "refs/heads/ledger", Organization: scope.Organization, RecordRepository: scope.RecordRepository})
+	if err != nil {
+		t.Fatal(err)
+	}
+	crash := os.Getenv("ZEO_WORK_LEDGER_TEST_CRASH")
+	s.after = func(stage string) {
+		if stage == crash {
+			os.Exit(17)
+		}
+	}
+	id := os.Getenv("ZEO_WORK_LEDGER_TEST_ID")
+	seat := os.Getenv("ZEO_WORK_LEDGER_TEST_SEAT")
+	result, err := s.AppendSOW(context.Background(), scope, seat, transition(id), appendMarker(id))
+	if err != nil {
+		t.Fatal(err)
+	}
+	data, _ := json.Marshal(result)
+	fmt.Println(string(data))
+	os.Exit(0)
+}
+func storeChild(ctx context.Context, s *GitStore, id, seat, crash string) *exec.Cmd {
+	cmd := exec.CommandContext(ctx, os.Args[0], "-test.run=^TestGitStoreProcessHelper$")
+	cmd.Env = append(os.Environ(), "ZEO_WORK_LEDGER_TEST_ROOT="+s.root, "ZEO_WORK_LEDGER_TEST_ID="+id, "ZEO_WORK_LEDGER_TEST_SEAT="+seat, "ZEO_WORK_LEDGER_TEST_CRASH="+crash)
+	return cmd
+}
+func TestGitStoreConcurrentProcessesRetainBothTransitions(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	first := openFixture(t, s, scope, source)
+	ctx, cancel := context.WithTimeout(context.Background(), time.Minute)
+	defer cancel()
+	type result struct {
+		data []byte
+		err  error
+	}
+	done := make(chan result, 2)
+	for i, seat := range []string{"master", "sparring"} {
+		go func(i int, seat string) {
+			raw, err := storeChild(ctx, s, fmt.Sprintf("seat-%d", i), seat, "").CombinedOutput()
+			done <- result{raw, err}
+		}(i, seat)
+	}
+	receipts := []AppendReceipt{}
+	for i := 0; i < 2; i++ {
+		out := <-done
+		if out.err != nil {
+			t.Fatalf("child: %v %s", out.err, out.data)
+		}
+		var r AppendReceipt
+		if json.Unmarshal(bytes.TrimSpace(out.data), &r) != nil {
+			t.Fatalf("child receipt: %s", out.data)
+		}
+		receipts = append(receipts, r)
+	}
+	if receipts[0].RecordDigest == receipts[1].RecordDigest || receipts[0].Commit == receipts[1].Commit {
+		t.Fatal("collapsed two seat writes")
+	}
+	if count := storeGit(t, s.root, "rev-list", "--count", first.Commit+"..HEAD"); count != "2" {
+		t.Fatal("wrong commit count", count)
+	}
+	head, err := s.head(ctx)
+	if err != nil {
+		t.Fatal(err)
+	}
+	tip, _, err := s.scanLane(ctx, head, scope, "")
+	if err != nil || tip == nil || tip.Envelope.Sequence != 3 {
+		t.Fatal("chain not ordered", err)
+	}
+	for _, id := range []string{"seat-0", "seat-1"} {
+		if !bytes.Contains(tip.Document, []byte("Retained transition: "+id)) {
+			t.Fatal("lost concurrent transition", id)
+		}
+	}
+	if storeGit(t, s.root, "status", "--porcelain") != "" {
+		t.Fatal("concurrent writer left conflicts")
+	}
+}
+func TestGitStoreProcessDeathReconcilesSameOperation(t *testing.T) {
+	for _, stage := range []string{"intent", "git-ref", "record", "receipt"} {
+		t.Run(stage, func(t *testing.T) {
+			s, scope, source := storeFixture(t)
+			first := openFixture(t, s, scope, source)
+			ctx, cancel := context.WithTimeout(context.Background(), time.Minute)
+			defer cancel()
+			id := "recover-" + stage
+			raw, err := storeChild(ctx, s, id, "master", stage).CombinedOutput()
+			var exited *exec.ExitError
+			if !errors.As(err, &exited) || exited.ExitCode() != 17 {
+				t.Fatalf("child did not exit at %s: %v %s", stage, err, raw)
+			}
+			calls := 0
+			_, err = s.AppendSOW(ctx, scope, "sparring", transition("other"), func(*Record) ([]byte, error) { calls++; return nil, nil })
+			if !errors.Is(err, ErrPendingOperation) || calls != 0 {
+				t.Fatal("bypassed unresolved operation", err, calls)
+			}
+			result, err := s.AppendSOW(ctx, scope, "master", transition(id), func(*Record) ([]byte, error) { calls++; return nil, ErrRecord })
+			if err != nil || calls != 0 {
+				t.Fatal("recovery reran preparation", err, calls)
+			}
+			again, err := s.AppendSOW(ctx, scope, "master", transition(id), func(*Record) ([]byte, error) { t.Fatal("reply retry reran preparation"); return nil, nil })
+			if err != nil || !reflect.DeepEqual(result, again) {
+				t.Fatal("recovery receipt changed", err)
+			}
+			if count := storeGit(t, s.root, "rev-list", "--count", first.Commit+"..HEAD"); count != "1" {
+				t.Fatal("recovery duplicated commit", count)
+			}
+			if storeGit(t, s.root, "status", "--porcelain") != "" {
+				t.Fatal("recovery left partial checkout")
+			}
+			if _, err := os.Stat(filepath.Join(s.control, "active.json")); !os.IsNotExist(err) {
+				t.Fatal("completed operation still active", err)
+			}
+		})
+	}
+}
+
+func TestGitStorePreservesForeignIndexAndRef(t *testing.T) {
+	for _, scenario := range []string{"index", "ref"} {
+		t.Run(scenario, func(t *testing.T) {
+			s, scope, source := storeFixture(t)
+			first := openFixture(t, s, scope, source)
+			ctx, cancel := context.WithTimeout(context.Background(), time.Minute)
+			defer cancel()
+			id := "interrupted"
+			raw, err := storeChild(ctx, s, id, "master", "intent").CombinedOutput()
+			var exited *exec.ExitError
+			if !errors.As(err, &exited) || exited.ExitCode() != 17 {
+				t.Fatalf("interruption: %v %s", err, raw)
+			}
+			if scenario == "index" {
+				if err := os.WriteFile(filepath.Join(s.root, "foreign.txt"), []byte("preserve staged work\n"), 0644); err != nil {
+					t.Fatal(err)
+				}
+				storeGit(t, s.root, "add", "foreign.txt")
+			} else {
+				storeGit(t, s.root, "commit", "--allow-empty", "-m", "Foreign head")
+			}
+			head := storeGit(t, s.root, "rev-parse", "HEAD")
+			index := storeGit(t, s.root, "write-tree")
+			_, err = s.AppendSOW(ctx, scope, "master", transition(id), func(*Record) ([]byte, error) { t.Fatal("recovery prepared again"); return nil, nil })
+			if !errors.Is(err, ErrHeadChanged) {
+				t.Fatal("foreign state accepted", err)
+			}
+			if storeGit(t, s.root, "rev-parse", "HEAD") != head || storeGit(t, s.root, "write-tree") != index {
+				t.Fatal("foreign state overwritten")
+			}
+			if scenario == "index" {
+				storeGit(t, s.root, "read-tree", first.Commit)
+				if _, err := s.AppendSOW(ctx, scope, "master", transition(id), appendMarker("must-not-run")); err != nil {
+					t.Fatal("could not reconcile restored index", err)
+				}
+				if data, err := os.ReadFile(filepath.Join(s.root, "foreign.txt")); err != nil || string(data) != "preserve staged work\n" {
+					t.Fatal("unrelated worktree file lost", err)
+				}
+			}
+		})
+	}
+}
+func TestGitStoreDisablesHooksFiltersAndAmbientGitIdentity(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	marker := filepath.Join(t.TempDir(), "forbidden-helper")
+	hooks := t.TempDir()
+	script := []byte("#!/bin/sh\ntouch '" + marker + "'\nexit 1\n")
+	for _, name := range []string{"reference-transaction", "post-commit"} {
+		if err := os.WriteFile(filepath.Join(hooks, name), script, 0700); err != nil {
+			t.Fatal(err)
+		}
+	}
+	if err := os.WriteFile(filepath.Join(s.root, ".gitattributes"), []byte("*.md filter=forbidden\n"), 0644); err != nil {
+		t.Fatal(err)
+	}
+	storeGit(t, s.root, "add", ".gitattributes")
+	storeGit(t, s.root, "commit", "-m", "Attributes fixture")
+	storeGit(t, s.root, "config", "core.hooksPath", hooks)
+	storeGit(t, s.root, "config", "filter.forbidden.clean", "touch '"+marker+"'")
+	storeGit(t, s.root, "config", "filter.forbidden.required", "true")
+	storeGit(t, s.root, "config", "commit.gpgsign", "true")
+	t.Setenv("GIT_DIR", t.TempDir())
+	t.Setenv("GIT_INDEX_FILE", filepath.Join(t.TempDir(), "foreign-index"))
+	t.Setenv("GIT_CONFIG_COUNT", "1")
+	t.Setenv("GIT_CONFIG_KEY_0", "core.hooksPath")
+	t.Setenv("GIT_CONFIG_VALUE_0", hooks)
+	openFixture(t, s, scope, source)
+	if _, err := os.Stat(marker); !os.IsNotExist(err) {
+		t.Fatal("external Git helper executed", err)
+	}
+}
+func TestImmutableStageRecoveryAndAliasRefusal(t *testing.T) {
+	root := t.TempDir()
+	path := filepath.Join(root, "intent.json")
+	data := []byte(`{"retained":true}`)
+	if err := os.WriteFile(path+".pending", []byte("partial"), 0600); err != nil {
+		t.Fatal(err)
+	}
+	if err := writeImmutable(path, data, 0600); err != nil {
+		t.Fatal(err)
+	}
+	if err := os.Link(path, path+".pending"); err != nil {
+		t.Fatal(err)
+	}
+	if err := writeImmutable(path, data, 0600); err != nil {
+		t.Fatal("paired-link recovery failed", err)
+	}
+	if _, err := os.Stat(path + ".pending"); !os.IsNotExist(err) {
+		t.Fatal("staging link retained", err)
+	}
+	before, err := os.ReadFile(path)
+	if err != nil {
+		t.Fatal(err)
+	}
+	if err := writeImmutable(path, []byte("changed"), 0600); err == nil {
+		t.Fatal("immutable target replaced")
+	}
+	after, _ := os.ReadFile(path)
+	if !bytes.Equal(before, after) {
+		t.Fatal("conflict changed target")
+	}
+	if err := os.Link(path, filepath.Join(root, "foreign-link")); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := readOwned(path, 4096, 0600); err == nil {
+		t.Fatal("arbitrary hard link accepted")
+	}
+}
+
+func TestGitStoreKeepsCanonicalPredecessorAcrossTransformation(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	first := openFixture(t, s, scope, source)
+	op := transition("copy-boundary")
+	originalPayload := bytes.Clone(op.Payload)
+	result, err := s.AppendSOW(context.Background(), scope, "master", op, func(current *Record) ([]byte, error) {
+		current.Envelope.Sequence = 900
+		current.Envelope.Scope.Issues[0] = 900
+		op.Payload[0] = 'x'
+		return appendMarker("copy-boundary")(current)
+	})
+	if err != nil {
+		t.Fatal(err)
+	}
+	data, err := os.ReadFile(filepath.Join(s.root, result.RecordPath))
+	if err != nil {
+		t.Fatal(err)
+	}
+	record, err := ReadSOWRecord(s.root, scope, result.RecordPath, data)
+	if err != nil || record.Envelope.Sequence != 2 || record.Envelope.Previous != first.RecordDigest || record.Envelope.Scope.Issues[0] != 717 {
+		t.Fatal("callback altered canonical lineage", err)
+	}
+	op.Payload = originalPayload
+	if replay, err := s.AppendSOW(context.Background(), scope, "master", op, func(*Record) ([]byte, error) { t.Fatal("replay transformed"); return nil, nil }); err != nil || !reflect.DeepEqual(replay, result) {
+		t.Fatal("request alias changed intent", err)
+	}
+}
+func TestGitStoreRefusesCorruptReceiptWithoutNewCommit(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	first := openFixture(t, s, scope, source)
+	path := filepath.Join(s.control, operationKey(scope, opening().ID)+".receipt.json")
+	if err := os.WriteFile(path, []byte(`{"schema":"forged"}`), 0600); err != nil {
+		t.Fatal(err)
+	}
+	if _, err := s.AppendSOW(context.Background(), scope, "principal", opening(), func(*Record) ([]byte, error) { t.Fatal("corrupt replay prepared"); return nil, nil }); err == nil {
+		t.Fatal("corrupt receipt accepted")
+	}
+	if storeGit(t, s.root, "rev-parse", "HEAD") != first.Commit {
+		t.Fatal("corrupt receipt caused a new commit")
+	}
+}
+func TestGitStoreRefusesForeignScopeAndSymlinkBeforeIntent(t *testing.T) {
+	for _, scenario := range []string{"scope", "symlink"} {
+		t.Run(scenario, func(t *testing.T) {
+			s, scope, source := storeFixture(t)
+			if scenario == "scope" {
+				scope.RecordRepository = "owner/foreign"
+			} else {
+				if err := os.Symlink(t.TempDir(), filepath.Join(s.root, "projects")); err != nil {
+					t.Fatal(err)
+				}
+			}
+			head := storeGit(t, s.root, "rev-parse", "HEAD")
+			if _, err := s.AppendSOW(context.Background(), scope, "principal", opening(), func(*Record) ([]byte, error) { return source, nil }); err == nil {
+				t.Fatal("unsafe target admitted")
+			}
+			if storeGit(t, s.root, "rev-parse", "HEAD") != head {
+				t.Fatal("unsafe target changed Git")
+			}
+			if _, err := os.Stat(filepath.Join(s.control, "active.json")); !os.IsNotExist(err) {
+				t.Fatal("unsafe target acquired intent", err)
+			}
+		})
+	}
+}
+
+func TestGitOutputBoundCannotBeBypassedByCopyFastPath(t *testing.T) {
+	out := &boundedOutput{limit: 4}
+	source := struct{ io.Reader }{strings.NewReader("12345")}
+	if _, err := io.Copy(out, source); err == nil || out.data.Len() > 4 {
+		t.Fatal("Git output exceeded bound", out.data.Len(), err)
+	}
+}
+
+func TestGitStorePrivateIndexEscapesCheckoutPath(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	moved := s.root + "?query#fragment"
+	if err := os.Rename(s.root, moved); err != nil {
+		t.Fatal(err)
+	}
+	s, err := NewGitStore(context.Background(), GitStoreConfig{Root: moved, GitBinary: s.git, Ref: s.ref, Organization: scope.Organization, RecordRepository: scope.RecordRepository})
+	if err != nil {
+		t.Fatal(err)
+	}
+	openFixture(t, s, scope, source)
+	if _, err := s.AppendSOW(context.Background(), scope, "master", transition("escaped"), appendMarker("escaped")); err != nil {
+		t.Fatal("checkout path changed index identity", err)
+	}
+}
+
+func TestGitStoreDisablesTransportIncludingLazyObjectFetch(t *testing.T) {
+	for _, lazy := range []bool{false, true} {
+		t.Run(fmt.Sprint(lazy), func(t *testing.T) {
+			s, scope, source := storeFixture(t)
+			first := openFixture(t, s, scope, source)
+			marker := filepath.Join(t.TempDir(), "transport-invoked")
+			helper := filepath.Join(t.TempDir(), "upload-pack")
+			if err := os.WriteFile(helper, []byte("#!/bin/sh\nprintf invoked > '"+marker+"'\nexit 1\n"), 0700); err != nil {
+				t.Fatal(err)
+			}
+			// The control uses only a local fixture transport; it cannot reach GitHub.
+			storeGit(t, s.root, "config", "url.file://"+s.root+".insteadOf", "https://github.com/owner/org.git")
+			storeGit(t, s.root, "config", "protocol.file.allow", "always")
+			storeGit(t, s.root, "config", "remote.origin.uploadpack", helper)
+			args := []string{"ls-remote", "origin"}
+			if lazy {
+				blob := storeGit(t, s.root, "rev-parse", first.Commit+":"+first.RecordPath)
+				if err := os.Remove(filepath.Join(s.root, ".git", "objects", blob[:2], blob[2:])); err != nil {
+					t.Fatal(err)
+				}
+				storeGit(t, s.root, "config", "remote.origin.promisor", "true")
+				storeGit(t, s.root, "config", "remote.origin.partialclonefilter", "blob:none")
+				args = []string{"cat-file", "blob", blob}
+			}
+			ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
+			defer cancel()
+			if _, err := s.run(ctx, nil, nil, MaxRecordBytes, args...); err == nil {
+				t.Fatal("missing object/transport unexpectedly succeeded")
+			}
+			if _, err := os.Stat(marker); !os.IsNotExist(err) {
+				t.Fatal("writer invoked a transport", err)
+			}
+			// Positive control proves that this fixture would invoke the helper without
+			// the two custody controls, rather than passing because the remote is inert.
+			control := s.command(ctx, nil, args...)
+			filtered := []string{}
+			for _, entry := range control.Env {
+				if !strings.HasPrefix(entry, "GIT_ALLOW_PROTOCOL=") && !strings.HasPrefix(entry, "GIT_NO_LAZY_FETCH=") {
+					filtered = append(filtered, entry)
+				}
+			}
+			control.Env = filtered
+			raw, err := control.CombinedOutput()
+			if err == nil {
+				t.Fatal("failing fixture helper unexpectedly succeeded")
+			}
+			if _, err := os.Stat(marker); err != nil {
+				t.Fatalf("transport control did not run: %v %s", err, raw)
+			}
+		})
+	}
+}
diff --git a/internal/workledger/record.go b/internal/workledger/record.go
index b1c3b753..91be7462 100644
--- a/internal/workledger/record.go
+++ b/internal/workledger/record.go
@@ -48,15 +48,16 @@ type Scope struct {
 // SourceDigest binds the SOW document with this envelope removed. The record's
 // own digest is computed over all bytes, so it is not embedded recursively.
 type Envelope struct {
-	Schema       string    `json:"schema"`
-	Scope        Scope     `json:"scope"`
-	Kind         string    `json:"kind"`
-	Sequence     uint64    `json:"sequence"`
-	Previous     string    `json:"previous"`
-	OperationID  string    `json:"operation_id"`
-	Seat         string    `json:"seat"`
-	RecordedAt   time.Time `json:"recorded_at"`
-	SourceDigest string    `json:"source_digest"`
+	Schema        string    `json:"schema"`
+	Scope         Scope     `json:"scope"`
+	Kind          string    `json:"kind"`
+	Sequence      uint64    `json:"sequence"`
+	Previous      string    `json:"previous"`
+	OperationID   string    `json:"operation_id"`
+	Seat          string    `json:"seat"`
+	RecordedAt    time.Time `json:"recorded_at"`
+	SourceDigest  string    `json:"source_digest"`
+	RequestDigest string    `json:"request_digest,omitempty"`
 }
 
 type Record struct {
@@ -84,6 +85,9 @@ func (s Scope) Validate() error {
 	return nil
 }
 func (e Envelope) validate() error {
+	if e.RequestDigest != "" && !hash.MatchString(e.RequestDigest) {
+		return ErrRecord
+	}
 	if e.Schema != "zeo.work-ledger-record/v1" || e.Scope.Validate() != nil || e.Sequence == 0 || !opaque.MatchString(e.OperationID) || !opaque.MatchString(e.Seat) || e.RecordedAt.IsZero() || !hash.MatchString(e.SourceDigest) {
 		return ErrRecord
 	}

```

## Full successful gate log

```text
Note: switching to '52757020b9681de7752a418476db8f026c8a5184'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "52757020b9681de7752a418476db8f026c8a5184"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading modernc.org/sqlite v1.57.0
[verification:L10:1s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L11:1s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:2s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L13:2s] go: downloading golang.org/x/text v0.14.0
[verification:L14:5s] go: downloading github.com/google/uuid v1.6.0
[verification:L15:8s] go: downloading modernc.org/libc v1.74.4
[verification:L16:11s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L17:11s] go: downloading modernc.org/mathutil v1.7.1
[verification:L18:11s] go: downloading modernc.org/memory v1.11.0
[verification:L19:11s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L20:25s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.436s
[verification:L21:40s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	4.347s
[verification:L22:40s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.135s
[verification:L23:43s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.350s
[verification:L24:44s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.022s
[verification:L25:53s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.068s
[verification:L26:53s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.377s
[verification:L27:53s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.041s
[verification:L28:71s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	17.658s
[verification:L29:126s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	70.307s
[verification:L30:126s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.102s
[verification:L31:126s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	35.019s
[verification:L32:136s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L33:144s] project registry valid
[verification:L34:144s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L35:144s]   zeo-app: PLANNED (verify-app)
[verification:L36:144s] [34mRunning Go Unit 1 gate...(B[m
[verification:L37:190s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.115s
[verification:L38:190s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.019s
[verification:L39:190s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.031s
[verification:L40:190s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.008s
[verification:L41:190s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L42:190s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L43:190s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L44:190s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.058s
[verification:L45:190s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L46:190s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.017s
[verification:L47:190s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L48:190s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.021s
[verification:L49:190s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L50:190s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.318s
[verification:L51:190s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.321s
[verification:L52:190s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.135s
[verification:L53:190s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.555s
[verification:L54:190s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.031s
[verification:L55:190s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.115s
[verification:L56:190s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.033s
[verification:L57:191s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.319s
[verification:L58:196s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.762s
[verification:L59:196s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.007s
[verification:L60:196s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.008s
[verification:L61:196s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.623s
[verification:L62:196s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L63:233s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	37.416s
[verification:L64:233s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	2.984s
[verification:L65:233s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.020s
[verification:L66:233s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.012s
[verification:L67:233s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	5.979s
[verification:L68:233s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.100s
[verification:L69:233s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.628s
[verification:L70:233s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.249s
[verification:L71:233s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	10.876s
[verification:L72:235s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.645s
[verification:L73:235s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.044s
[verification:L74:236s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.011s
[verification:L75:236s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.017s
[verification:L76:239s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.904s
[verification:L77:239s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.022s
[verification:L78:239s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.106s
[verification:L79:239s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.004s
[verification:L80:300s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	60.599s
[verification:L81:300s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.653s
[verification:L82:300s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.028s
[verification:L83:300s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.281s
[verification:L84:300s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.007s
[verification:L85:300s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	45.975s
[verification:L86:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	124.770s
[verification:L87:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.927s
[verification:L88:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.679s
[verification:L89:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.249s
[verification:L90:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.929s
[verification:L91:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.091s
[verification:L92:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	17.535s
[verification:L93:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.012s
[verification:L94:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.432s
[verification:L95:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.018s
[verification:L96:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.029s
[verification:L97:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.092s
[verification:L98:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.060s
[verification:L99:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.005s
[verification:L100:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.013s
[verification:L101:425s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L102:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.006s
[verification:L103:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.470s
[verification:L104:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.007s
[verification:L105:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.669s
[verification:L106:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.085s
[verification:L107:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.174s
[verification:L108:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.038s
[verification:L109:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.342s
[verification:L110:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.379s
[verification:L111:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.069s
[verification:L112:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	11.111s
[verification:L113:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.122s
[verification:L114:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.755s
[verification:L115:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.026s
[verification:L116:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.589s
[verification:L117:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.061s
[verification:L118:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.090s
[verification:L119:425s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	17.459s
[verification:L120:432s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.438s
[verification:L121:444s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.475s
[verification:L122:444s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	4.230s
[verification:L123:444s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.164s
[verification:L124:444s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.768s
[verification:L125:444s] [32m=== make verify-go GREEN ===(B[m
[verification:L126:444s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L127:444s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L128:444s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L129:444s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L130:444s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L131:444s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L132:444s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L133:444s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L134:444s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L135:444s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L136:444s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L137:444s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L138:444s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L139:444s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L140:444s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L141:444s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L142:444s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L143:444s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L144:444s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L145:444s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L146:444s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L147:444s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
[verification:L148:444s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
[verification:L149:444s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L150:444s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L151:444s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L152:444s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L153:444s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L154:444s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L155:444s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L156:444s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L157:444s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L158:444s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L159:444s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L160:444s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L161:444s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:54: process-handle signal; verify test owns the child
[verification:L162:444s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L163:444s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L164:444s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L165:444s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L166:444s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L167:444s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L168:444s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L169:444s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L170:444s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L171:444s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L172:444s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L173:444s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L174:444s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L175:444s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L176:444s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L177:444s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L178:444s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L179:444s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L180:444s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L181:444s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L182:444s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L183:444s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L184:444s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L185:444s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L186:444s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L187:444s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L188:444s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L189:444s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L190:444s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L191:444s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L192:444s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L193:444s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L194:445s] 
[verification:L195:445s] [32m=== make verify GREEN (registry + active projects) ===(B[m


```
