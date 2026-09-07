## Self-contained implementation packet — Part 09/14

Snapshot: `aae7fb06ce0f774e843da521619ed60a3a16caf0`. All source and evidence in this comment are inline; repository access is unnecessary to read them. Source identifiers locate files in the issue-body index. Older comments are historical; the updated issue body defines the current review scope.

### S042 — `internal/service/recovery_test.go` — lines 1–250, segment 1/3

Full-file SHA-256: `f88b862e78d1fe521d17275fcfcfc38a089e0c38643aaa033bc582906f8a4c6b`. Classification: unchanged context. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package service

import (
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"log/slog"
	"os"
	"os/exec"
	"path/filepath"
	"runtime"
	"strings"
	"sync"
	"syscall"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/domain"
	"github.com/zeroemployeeorg/zero-employee/internal/providers"
	"github.com/zeroemployeeorg/zero-employee/internal/providers/fake"
	"github.com/zeroemployeeorg/zero-employee/internal/store"
)

var (
	buildOnce sync.Once
	zeoBinary string
	buildErr  error
)

type gatedRuntime struct {
	gate <-chan struct{}
}

func (r gatedRuntime) Probe(context.Context) (providers.Capabilities, error) {
	return providers.Capabilities{Runtime: "gated-fake", RuntimeVersion: "1", Streaming: true}, nil
}

func (r gatedRuntime) Start(_ context.Context, request providers.TurnRequest, emit providers.EventSink) (providers.TurnHandle, error) {
	if err := emit(providers.Event{Kind: "gated.started"}); err != nil {
		return providers.TurnHandle{}, err
	}
	return providers.TurnHandle{
		RuntimeID: domain.RuntimeID(domain.MustNewID(domain.RuntimePrefix)),
		TurnID:    request.TurnID,
	}, nil
}

func (r gatedRuntime) Resume(context.Context, providers.ResumeRequest, providers.EventSink) (providers.TurnHandle, error) {
	return providers.TurnHandle{}, errors.New("resume unsupported")
}

func (r gatedRuntime) Cancel(context.Context, providers.TurnHandle) error { return nil }

func (r gatedRuntime) Wait(ctx context.Context, _ providers.TurnHandle) (providers.TurnResult, error) {
	select {
	case <-r.gate:
		return providers.TurnResult{Completed: true}, nil
	case <-ctx.Done():
		return providers.TurnResult{}, ctx.Err()
	}
}

func testBinary(t *testing.T) string {
	t.Helper()
	if configured := os.Getenv("ZEO_TEST_BINARY"); configured != "" {
		return configured
	}
	buildOnce.Do(func() {
		dir, err := os.MkdirTemp("", "zeo-unit1-binary-*")
		if err != nil {
			buildErr = err
			return
		}
		zeoBinary = filepath.Join(dir, "zeo")
		command := exec.Command("go", "build", "-o", zeoBinary, "../../cmd/zeo")
		command.Env = os.Environ()
		output, err := command.CombinedOutput()
		if err != nil {
			buildErr = errors.New(string(output))
		}
	})
	if buildErr != nil {
		t.Fatal(buildErr)
	}
	return zeoBinary
}

func shortTempDir(t *testing.T) string {
	t.Helper()
	dir, err := os.MkdirTemp("/tmp", "zeo-u1-*")
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = os.RemoveAll(dir) })
	return dir
}

func startCoordinator(t *testing.T, binary, root string) *exec.Cmd {
	t.Helper()
	command := exec.Command(binary, "daemon", "run", "--runtime-root", root, "--debug")
	logFile, err := os.OpenFile(filepath.Join(root, "coordinator-test.log"), os.O_CREATE|os.O_APPEND|os.O_WRONLY, 0o600)
	if err != nil {
		t.Fatal(err)
	}
	command.Stdout = logFile
	command.Stderr = logFile
	if err := command.Start(); err != nil {
		logFile.Close()
		t.Fatal(err)
	}
	t.Cleanup(func() { logFile.Close() })
	waitReady(t, root)
	return command
}

func waitReady(t *testing.T, root string) {
	t.Helper()
	socket := filepath.Join(root, "service", "zeo.sock")
	deadline := time.Now().Add(5 * time.Second)
	for time.Now().Before(deadline) {
		response, err := Call(context.Background(), socket, RequestEnvelope{APIVersion: APIVersion, RequestID: "test_status", Method: "status"})
		if err == nil && response.Error == nil {
			return
		}
		time.Sleep(20 * time.Millisecond)
	}
	logData, _ := os.ReadFile(filepath.Join(root, "coordinator-test.log"))
	t.Fatalf("coordinator did not become ready at %s; log=%s", socket, logData)
}

func seed(t *testing.T, root string, state domain.ExecutionState, spawn bool) domain.ExecutionID {
	t.Helper()
	params, _ := json.Marshal(map[string]any{
		"state":       state,
		"spawn_child": spawn,
		"seed_secret": "ZEO_TEST_SECRET_NEVER_PERSIST",
	})
	response, err := Call(context.Background(), filepath.Join(root, "service", "zeo.sock"), RequestEnvelope{
		APIVersion: APIVersion,
		RequestID:  "test_seed",
		Method:     "debug.seed",
		Params:     params,
	})
	if err != nil {
		t.Fatal(err)
	}
	if response.Error != nil {
		t.Fatalf("seed failed: %+v", response.Error)
	}
	data, _ := json.Marshal(response.Result)
	var result struct {
		ExecutionID domain.ExecutionID `json:"execution_id"`
	}
	if err := json.Unmarshal(data, &result); err != nil {
		t.Fatal(err)
	}
	return result.ExecutionID
}

func executeDebug(t *testing.T, root, mode string) domain.ExecutionID {
	t.Helper()
	params, _ := json.Marshal(map[string]any{"mode": mode})
	response, err := Call(context.Background(), filepath.Join(root, "service", "zeo.sock"), RequestEnvelope{
		APIVersion: APIVersion,
		RequestID:  "test_execute",
		Method:     "debug.execute",
		Params:     params,
	})
	if err != nil {
		t.Fatal(err)
	}
	if response.Error != nil {
		t.Fatalf("execute failed: %+v", response.Error)
	}
	data, _ := json.Marshal(response.Result)
	var result struct {
		ExecutionID domain.ExecutionID `json:"execution_id"`
	}
	if err := json.Unmarshal(data, &result); err != nil {
		t.Fatal(err)
	}
	return result.ExecutionID
}

func stopProcess(t *testing.T, command *exec.Cmd, signal os.Signal) {
	t.Helper()
	if err := command.Process.Signal(signal); err != nil && !errors.Is(err, os.ErrProcessDone) {
		t.Fatal(err)
	}
	if err := command.Wait(); err != nil {
		var exit *exec.ExitError
		if !errors.As(err, &exit) {
			t.Fatal(err)
		}
	}
}

func TestCrashRecoveryMatrix(t *testing.T) {
	if runtime.GOOS == "windows" {
		t.Skip("Unix process and socket gate")
	}
	binary := testBinary(t)
	states := []domain.ExecutionState{
		domain.StateQueued,
		domain.StateAdmitted,
		domain.StatePreparing,
		domain.StateRunning,
		domain.StateWaitingApproval,
		domain.StateVerifying,
		domain.StateCancelling,
	}
	for _, state := range states {
		t.Run(string(state), func(t *testing.T) {
			root := shortTempDir(t)
			first := startCoordinator(t, binary, root)
			id := seed(t, root, state, state == domain.StateRunning)
			recordStore, err := store.New(root)
			if err != nil {
				t.Fatal(err)
			}
			var process domain.ProcessIdentity
			if state == domain.StateRunning {
				process, err = recordStore.LoadProcess(id)
				if err != nil {
					t.Fatal(err)
				}
			}
			stopProcess(t, first, syscall.SIGKILL)

			second := startCoordinator(t, binary, root)
			got, err := recordStore.CurrentState(id)
			if err != nil {
				t.Fatal(err)
			}
			if got != domain.StateQuarantined {
				t.Fatalf("recovered state=%s, want QUARANTINED", got)
			}
			eventsBefore, err := recordStore.Events(id)
			if err != nil {
				t.Fatal(err)
			}
			if state == domain.StateRunning {
				owned, err := (ProcessManager{Executable: binary, Store: recordStore}).ExactOwner(process)
				if err != nil {
					t.Fatal(err)
				}
				if owned {
```

### S042 — `internal/service/recovery_test.go` — lines 251–500, segment 2/3

Full-file SHA-256: `f88b862e78d1fe521d17275fcfcfc38a089e0c38643aaa033bc582906f8a4c6b`. Classification: unchanged context. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
					t.Fatalf("provably owned synthetic child %d leaked", process.PID)
				}
			}
			stopProcess(t, second, syscall.SIGTERM)

			third := startCoordinator(t, binary, root)
			stopProcess(t, third, syscall.SIGTERM)
			eventsAfter, err := recordStore.Events(id)
			if err != nil {
				t.Fatal(err)
			}
			if len(eventsAfter) != len(eventsBefore) {
				t.Fatalf("repeated recovery dispatched or mutated terminal execution: %d -> %d events", len(eventsBefore), len(eventsAfter))
			}
			reasons, err := filepath.Glob(filepath.Join(root, "quarantine", string(id), "*", "reason.json"))
			if err != nil {
				t.Fatal(err)
			}
			if len(reasons) != 1 {
				t.Fatalf("repeated recovery created %d quarantine records, want exactly one", len(reasons))
			}
			assertNoSecret(t, root, "ZEO_TEST_SECRET_NEVER_PERSIST")
		})
	}
}

func TestRecoveryPreservesValidReceiptBytes(t *testing.T) {
	binary := testBinary(t)
	root := shortTempDir(t)
	recordStore, err := store.New(root)
	if err != nil {
		t.Fatal(err)
	}
	request := domain.ExecutionRequest{
		SchemaVersion:  1,
		ExecutionID:    domain.ExecutionID(domain.MustNewID(domain.ExecutionPrefix)),
		OrganizationID: domain.OrganizationID(domain.MustNewID(domain.OrganizationPrefix)),
		TurnID:         domain.TurnID(domain.MustNewID(domain.TurnPrefix)),
		CreatedAt:      time.Now().UTC(),
		Debug:          true,
	}
	requestBytes, err := recordStore.CreateRequest(request)
	if err != nil {
		t.Fatal(err)
	}
	states := []domain.ExecutionState{
		domain.StateQueued,
		domain.StateAdmitted,
		domain.StatePreparing,
		domain.StateRunning,
		domain.StateVerifying,
		domain.StateSucceeded,
	}
	var previous domain.ExecutionState
	for _, state := range states {
		if err := recordStore.AppendEvent(domain.ExecutionEvent{
			SchemaVersion: 1,
			ExecutionID:   request.ExecutionID,
			From:          previous,
			To:            state,
		}); err != nil {
			t.Fatal(err)
		}
		previous = state
	}
	receipt := domain.ExecutionReceipt{
		SchemaVersion: 1,
		ReceiptID:     domain.ReceiptID(domain.MustNewID(domain.ReceiptPrefix)),
		ExecutionID:   request.ExecutionID,
		RequestDigest: domain.Digest(requestBytes),
		State:         domain.StateSucceeded,
		CompletedAt:   time.Now().UTC(),
	}
	if _, err := recordStore.CreateReceipt(receipt, requestBytes); err != nil {
		t.Fatal(err)
	}
	path := filepath.Join(recordStore.ExecutionDir(request.ExecutionID), "receipt.json")
	before, _ := os.ReadFile(path)
	for range 2 {
		process := startCoordinator(t, binary, root)
		stopProcess(t, process, syscall.SIGTERM)
	}
	after, _ := os.ReadFile(path)
	if !bytes.Equal(before, after) {
		t.Fatal("recovery overwrote immutable valid receipt")
	}
}

func TestRecoveryQuarantinesReceiptThatContradictsJournal(t *testing.T) {
	binary := testBinary(t)
	root := shortTempDir(t)
	recordStore, err := store.New(root)
	if err != nil {
		t.Fatal(err)
	}
	request := domain.ExecutionRequest{
		SchemaVersion:  1,
		ExecutionID:    domain.ExecutionID(domain.MustNewID(domain.ExecutionPrefix)),
		OrganizationID: domain.OrganizationID(domain.MustNewID(domain.OrganizationPrefix)),
		TurnID:         domain.TurnID(domain.MustNewID(domain.TurnPrefix)),
		CreatedAt:      time.Now().UTC(),
		Debug:          true,
	}
	requestBytes, err := recordStore.CreateRequest(request)
	if err != nil {
		t.Fatal(err)
	}
	if err := recordStore.AppendEvent(domain.ExecutionEvent{
		SchemaVersion: 1,
		ExecutionID:   request.ExecutionID,
		To:            domain.StateQueued,
	}); err != nil {
		t.Fatal(err)
	}
	contradictory := domain.ExecutionReceipt{
		SchemaVersion: 1,
		ReceiptID:     domain.ReceiptID(domain.MustNewID(domain.ReceiptPrefix)),
		ExecutionID:   request.ExecutionID,
		RequestDigest: domain.Digest(requestBytes),
		State:         domain.StateSucceeded,
		CompletedAt:   time.Now().UTC(),
	}
	data, err := json.MarshalIndent(contradictory, "", "  ")
	if err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(recordStore.ExecutionDir(request.ExecutionID), "receipt.json"), append(data, '\n'), 0o600); err != nil {
		t.Fatal(err)
	}
	process := startCoordinator(t, binary, root)
	stopProcess(t, process, syscall.SIGTERM)
	if state, err := recordStore.CurrentState(request.ExecutionID); err != nil || state != domain.StateQuarantined {
		t.Fatalf("state=%s err=%v, want QUARANTINED", state, err)
	}
	rows, err := recordStore.RepairIndex()
	if err != nil {
		t.Fatal(err)
	}
	if len(rows) != 1 || rows[0].State != domain.StateQuarantined {
		t.Fatalf("contradictory receipt escaped into index: %+v", rows)
	}
}

func TestDebugExecuteRunsFakeRuntimeToTerminalReceipt(t *testing.T) {
	binary := testBinary(t)
	for _, test := range []struct {
		mode string
		want domain.ExecutionState
	}{
		{mode: "complete", want: domain.StateSucceeded},
		{mode: "fail", want: domain.StateFailed},
	} {
		t.Run(test.mode, func(t *testing.T) {
			root := shortTempDir(t)
			first := startCoordinator(t, binary, root)
			id := executeDebug(t, root, test.mode)
			recordStore, err := store.New(root)
			if err != nil {
				t.Fatal(err)
			}
			var receipt domain.ExecutionReceipt
			var requestBytes []byte
			deadline := time.Now().Add(5 * time.Second)
			for time.Now().Before(deadline) {
				_, requestBytes, err = recordStore.LoadRequest(id)
				if err == nil {
					receipt, err = recordStore.LoadAndValidateReceipt(id, requestBytes)
				}
				if err == nil {
					break
				}
				time.Sleep(20 * time.Millisecond)
			}
			if err != nil {
				t.Fatalf("terminal receipt did not appear: %v", err)
			}
			if receipt.State != test.want {
				t.Fatalf("receipt state=%s, want %s", receipt.State, test.want)
			}
			runtimeEvents, err := recordStore.RuntimeEvents(id)
			if err != nil || len(runtimeEvents) != 1 {
				t.Fatalf("runtime events=%d err=%v, want one emitted event", len(runtimeEvents), err)
			}
			receiptPath := filepath.Join(recordStore.ExecutionDir(id), "receipt.json")
			before, err := os.ReadFile(receiptPath)
			if err != nil {
				t.Fatal(err)
			}
			stopProcess(t, first, syscall.SIGKILL)
			second := startCoordinator(t, binary, root)
			stopProcess(t, second, syscall.SIGTERM)
			after, err := os.ReadFile(receiptPath)
			if err != nil {
				t.Fatal(err)
			}
			if !bytes.Equal(before, after) {
				t.Fatal("terminal fake-runtime receipt changed during recovery")
			}
		})
	}
}

func TestDebugExecuteBlockQuarantinesAfterCrash(t *testing.T) {
	binary := testBinary(t)
	root := shortTempDir(t)
	first := startCoordinator(t, binary, root)
	id := executeDebug(t, root, "block")
	recordStore, err := store.New(root)
	if err != nil {
		t.Fatal(err)
	}
	if state, err := recordStore.CurrentState(id); err != nil || state != domain.StateRunning {
		t.Fatalf("state=%s err=%v, want RUNNING", state, err)
	}
	stopProcess(t, first, syscall.SIGKILL)
	second := startCoordinator(t, binary, root)
	defer stopProcess(t, second, syscall.SIGTERM)
	if state, err := recordStore.CurrentState(id); err != nil || state != domain.StateQuarantined {
		t.Fatalf("state=%s err=%v, want QUARANTINED", state, err)
	}
}

func TestConcurrentExecutionCompletionAndIndexRepair(t *testing.T) {
	root := shortTempDir(t)
	recordStore, err := store.New(root)
	if err != nil {
		t.Fatal(err)
	}
	gate := make(chan struct{})
	coordinator := &Coordinator{
		store:  recordStore,
		Logger: slog.New(slog.NewJSONHandler(io.Discard, nil)),
		RuntimeFactory: func(fake.Mode) providers.IntelligenceRuntime {
			return gatedRuntime{gate: gate}
		},
	}
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	const executionCount = 20
	ids := make([]domain.ExecutionID, 0, executionCount)
	for range executionCount {
		id, err := coordinator.execute(ctx, fake.Complete)
		if err != nil {
			t.Fatal(err)
		}
		ids = append(ids, id)
	}

	var wait sync.WaitGroup
	errorsSeen := make(chan error, executionCount)
```

### S042 — `internal/service/recovery_test.go` — lines 501–650, segment 3/3

Full-file SHA-256: `f88b862e78d1fe521d17275fcfcfc38a089e0c38643aaa033bc582906f8a4c6b`. Classification: unchanged context. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
	for index := range executionCount {
		wait.Add(1)
		go func(index int) {
			defer wait.Done()
			response := coordinator.handle(ctx, RequestEnvelope{
				APIVersion: APIVersion,
				RequestID:  fmt.Sprintf("repair_%d", index),
				Method:     "repair.index",
			})
			if response.Error != nil {
				errorsSeen <- errors.New(response.Error.Message)
			}
		}(index)
	}
	close(gate)
	wait.Wait()
	close(errorsSeen)
	for err := range errorsSeen {
		t.Errorf("concurrent repair failed: %v", err)
	}

	deadline := time.Now().Add(5 * time.Second)
	for _, id := range ids {
		for {
			_, requestBytes, requestErr := recordStore.LoadRequest(id)
			if requestErr == nil {
				_, requestErr = recordStore.LoadAndValidateReceipt(id, requestBytes)
			}
			if requestErr == nil {
				break
			}
			if time.Now().After(deadline) {
				t.Fatalf("execution %s did not finish: %v", id, requestErr)
			}
			time.Sleep(10 * time.Millisecond)
		}
	}
	rows, err := coordinator.repairIndex()
	if err != nil {
		t.Fatal(err)
	}
	if len(rows) != executionCount {
		t.Fatalf("index rows=%d, want %d", len(rows), executionCount)
	}
}

func TestRecoveryNeverKillsUnprovableProcessByPID(t *testing.T) {
	binary := testBinary(t)
	root := shortTempDir(t)
	first := startCoordinator(t, binary, root)
	id := seed(t, root, domain.StateRunning, false)
	recordStore, err := store.New(root)
	if err != nil {
		t.Fatal(err)
	}
	unrelated := exec.Command("/bin/sleep", "30")
	if err := unrelated.Start(); err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() {
		_ = unrelated.Process.Kill()
		_, _ = unrelated.Process.Wait()
	})
	identityFile := filepath.Join(recordStore.ExecutionDir(id), "unprovable-identity.json")
	if err := os.WriteFile(identityFile, []byte(`{"token":"different","pid":1}`), 0o600); err != nil {
		t.Fatal(err)
	}
	if err := recordStore.WriteProcess(domain.ProcessIdentity{
		SchemaVersion: 1,
		ExecutionID:   id,
		Token:         "token_0123456789abcdef",
		PID:           unrelated.Process.Pid,
		StartedAt:     time.Now().UTC(),
		Executable:    "/bin/sleep",
		IdentityFile:  identityFile,
	}); err != nil {
		t.Fatal(err)
	}
	stopProcess(t, first, syscall.SIGKILL)
	second := startCoordinator(t, binary, root)
	defer stopProcess(t, second, syscall.SIGTERM)
	if err := unrelated.Process.Signal(syscall.Signal(0)); err != nil {
		t.Fatalf("unprovable process was signaled by PID alone: %v", err)
	}
	state, err := recordStore.CurrentState(id)
	if err != nil || state != domain.StateQuarantined {
		t.Fatalf("state=%s err=%v, want QUARANTINED", state, err)
	}
	matches, err := filepath.Glob(filepath.Join(root, "quarantine", string(id), "*", "reason.json"))
	if err != nil || len(matches) != 1 {
		t.Fatalf("quarantine reason matches=%v err=%v", matches, err)
	}
	reason, err := os.ReadFile(matches[0])
	if err != nil {
		t.Fatal(err)
	}
	if !bytes.Contains(reason, []byte("ownership unprovable")) {
		t.Fatalf("unprovable ownership was not reported: %s", reason)
	}
}

func TestRecoveryPropagatesQuarantineFailure(t *testing.T) {
	root := shortTempDir(t)
	recordStore, err := store.New(root)
	if err != nil {
		t.Fatal(err)
	}
	request := domain.ExecutionRequest{
		SchemaVersion:  1,
		ExecutionID:    domain.ExecutionID(domain.MustNewID(domain.ExecutionPrefix)),
		OrganizationID: domain.OrganizationID(domain.MustNewID(domain.OrganizationPrefix)),
		TurnID:         domain.TurnID(domain.MustNewID(domain.TurnPrefix)),
		CreatedAt:      time.Now().UTC(),
		Debug:          true,
	}
	if _, err := recordStore.CreateRequest(request); err != nil {
		t.Fatal(err)
	}
	requestPath := filepath.Join(recordStore.ExecutionDir(request.ExecutionID), "request.json")
	if err := os.WriteFile(requestPath, []byte("{corrupt"), 0o600); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(root, "quarantine"), []byte("blocks directory creation"), 0o600); err != nil {
		t.Fatal(err)
	}
	coordinator := &Coordinator{store: recordStore, Executable: testBinary(t)}
	if err := coordinator.Recover(); err == nil || !strings.Contains(err.Error(), "inspect quarantine") {
		t.Fatalf("quarantine failure was discarded: %v", err)
	}
}

func assertNoSecret(t *testing.T, root, secret string) {
	t.Helper()
	err := filepath.WalkDir(root, func(path string, entry os.DirEntry, err error) error {
		if err != nil || entry.IsDir() || strings.HasSuffix(path, "index.db") || strings.HasSuffix(path, "index.db-wal") {
			return err
		}
		data, readErr := os.ReadFile(path)
		if readErr != nil {
			return readErr
		}
		if bytes.Contains(data, []byte(secret)) {
			t.Errorf("seeded secret leaked to %s", path)
		}
		return nil
	})
	if err != nil {
		t.Fatal(err)
	}
}
```

### S043 — `internal/service/testdata/consoleprobe/main.go` — lines 1–34, segment 1/1

Full-file SHA-256: `a7fed41402b97f04ab4957e5d94ba26be4fe2b665ad425f77cec4d8e683911a3`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
// Console canary fixture. It performs only named tests in its disposable checkout.
package main

import (
	"bufio"
	"fmt"
	"os"
	"os/exec"
	"strings"
)

func main() {
	clean := true
	for _, value := range append(os.Environ(), os.Args...) {
		if strings.Contains(value, "--nonce") || strings.HasPrefix(value, "GH_TOKEN=") || strings.HasPrefix(value, "GITHUB_TOKEN=") {
			clean = false
		}
	}
	fmt.Printf("CANARY_READY nonce_and_ambient_tokens_absent=%t\n", clean)
	input := bufio.NewScanner(os.Stdin)
	for input.Scan() {
		switch input.Text() {
		case "git-check":
			output, err := exec.Command("git", "var", "GIT_AUTHOR_IDENT").Output()
			fmt.Printf("CANARY_GIT_AUTHOR ok=%t identity=%s", err == nil, output)
			err = exec.Command("git", "commit", "--allow-empty", "-m", "Canary guarded commit").Run()
			fmt.Printf("CANARY_GIT_COMMIT ok=%t\n", err == nil)
			err = exec.Command("git", "-c", "user.name=Foreign", "status").Run()
			fmt.Printf("CANARY_OVERRIDE_REFUSED=%t\n", err != nil)
		default:
			fmt.Println("CANARY_ECHO", input.Text())
		}
	}
}
```

### S044 — `contracts/contracts_test.go` — lines 1–250, segment 1/2

Full-file SHA-256: `b3e7d47892fa4ee9912edba661adbb9daf270bc5da929e8abde0433759ff770c`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package contracts

import (
	"bytes"
	"encoding/json"
	"os"
	"path/filepath"
	"reflect"
	"strings"
	"testing"

	"github.com/santhosh-tekuri/jsonschema/v6"
	"github.com/zeroemployeeorg/zero-employee/internal/domain"
	"github.com/zeroemployeeorg/zero-employee/internal/governance"
	"github.com/zeroemployeeorg/zero-employee/internal/migrate"
	"github.com/zeroemployeeorg/zero-employee/internal/organization"
	"github.com/zeroemployeeorg/zero-employee/internal/providers"
	"github.com/zeroemployeeorg/zero-employee/internal/service"
	"github.com/zeroemployeeorg/zero-employee/internal/terminal"
)

func TestSchemasAndFixturesAreValidJSON(t *testing.T) {
	matches, err := filepath.Glob("*.schema.json")
	if err != nil {
		t.Fatal(err)
	}
	if len(matches) != 35 {
		t.Fatalf("schema count=%d, want 35", len(matches))
	}
	fixtures, err := filepath.Glob("fixtures/*.json")
	if err != nil {
		t.Fatal(err)
	}
	if len(fixtures) != 36 {
		t.Fatalf("fixture count=%d, want 36", len(fixtures))
	}
	for _, path := range append(matches, fixtures...) {
		data, err := os.ReadFile(path)
		if err != nil {
			t.Fatal(err)
		}
		if !json.Valid(data) {
			t.Fatalf("%s is not valid JSON", path)
		}
	}
}

func TestFixturesConformToGoContractSurface(t *testing.T) {
	decodeFixture(t, "execution-request-v1.json", &domain.ExecutionRequest{})
	decodeFixture(t, "execution-receipt-v1.json", &domain.ExecutionReceipt{})
	decodeFixture(t, "capability-probe-v1.json", &providers.Capabilities{})
	decodeFixture(t, "unix-api-request-v1.json", &service.RequestEnvelope{})
	decodeFixture(t, "governance-receipt-v1.json", &governance.Receipt{})
	decodeFixture(t, "governance-session-v1.json", &governance.Session{})
	decodeFixture(t, "governance-policy-v1.json", &governance.Policy{})
	decodeFixture(t, "governance-merge-settings-evidence-v1.json", &governance.MergeSettingsEvidence{})
	decodeFixture(t, "governance-prepare-merge-record-v1.json", &governance.PrepareMergeRecord{})
	decodeFixture(t, "governance-review-evidence-v1.json", &governance.ReviewEvidence{})
	decodeFixture(t, "governance-post-merge-evidence-v1.json", &governance.PostMergeEvidence{})
	decodeFixture(t, "governance-post-merge-record-v1.json", &governance.PostMergeRecord{})
	decodeFixture(t, "governance-authorization-v1.json", &governance.Authorization{})
	decodeFixture(t, "organization-project-v1.json", &organization.Project{})
	decodeFixture(t, "organization-binding-event-v1.json", &organization.BindingEvent{})
	decodeFixture(t, "organization-binding-receipt-v1.json", &organization.Receipt{})
	decodeFixture(t, "organization-cutover-receipt-v1.json", &organization.CutoverReceipt{})
	decodeFixture(t, "organization-work-packet-v1.json", &organization.WorkPacket{})
	decodeFixture(t, "organization-delivery-session-v1.json", &organization.DeliverySession{})
	decodeFixture(t, "organization-attempt-v1.json", &organization.Attempt{})
	decodeFixture(t, "organization-occupancy-event-v1.json", &organization.OccupancyEvent{})
	decodeFixture(t, "terminal-observation-v2.json", &terminal.Observation{})
	decodeFixture(t, "terminal-adoption-plan-v2.json", &terminal.AdoptionPlan{})
}

func TestFixturesValidateAgainstJSONSchemas(t *testing.T) {
	pairs := map[string]string{
		"execution-request.schema.json":                  "execution-request-v1.json",
		"execution-receipt.schema.json":                  "execution-receipt-v1.json",
		"capability-probe.schema.json":                   "capability-probe-v1.json",
		"coordinator-lease.schema.json":                  "coordinator-lease-v1.json",
		"unix-api-envelope.schema.json":                  "unix-api-request-v1.json",
		"migrate_inspect.schema.json":                    "migrate-inspect-ready-v1.json",
		"migrate_apply_result.schema.json":               "migrate-apply-result-v1.json",
		"migrate_rollback_result.schema.json":            "migrate-rollback-result-v1.json",
		"migrate_generation_manifest.schema.json":        "migrate-generation-manifest-v1.json",
		"migrate_generation_receipt.schema.json":         "migrate-generation-receipt-v1.json",
		"migrate_governance_index.schema.json":           "migrate-governance-index-v1.json",
		"migrate_authority_bundle.schema.json":           "migrate-authority-bundle-v1.json",
		"migrate_projection_rebuild_result.schema.json":  "migrate-projection-rebuild-result-v1.json",
		"migrate_gc_result.schema.json":                  "migrate-gc-result-v1.json",
		"governance_receipt.schema.json":                 "governance-receipt-v1.json",
		"governance_session.schema.json":                 "governance-session-v1.json",
		"governance_policy.schema.json":                  "governance-policy-v1.json",
		"governance_merge_settings_evidence.schema.json": "governance-merge-settings-evidence-v1.json",
		"governance_prepare_merge_record.schema.json":    "governance-prepare-merge-record-v1.json",
		"governance_review_evidence.schema.json":         "governance-review-evidence-v1.json",
		"governance_post_merge_evidence.schema.json":     "governance-post-merge-evidence-v1.json",
		"governance_post_merge_record.schema.json":       "governance-post-merge-record-v1.json",
		"governance_authorization.schema.json":           "governance-authorization-v1.json",
		"organization_project.schema.json":               "organization-project-v1.json",
		"organization_binding_event.schema.json":         "organization-binding-event-v1.json",
		"organization_binding_receipt.schema.json":       "organization-binding-receipt-v1.json",
		"organization_cutover_receipt.schema.json":       "organization-cutover-receipt-v1.json",
		"organization_work_packet.schema.json":           "organization-work-packet-v1.json",
		"organization_delivery_session.schema.json":      "organization-delivery-session-v1.json",
		"organization_attempt.schema.json":               "organization-attempt-v1.json",
		"organization_occupancy_event.schema.json":       "organization-occupancy-event-v1.json",
		"terminal_observation.schema.json":               "terminal-observation-v2.json",
		"terminal_adoption_plan.schema.json":             "terminal-adoption-plan-v2.json",
		"terminal_observation_v1.schema.json":            "terminal-observation-v1.json",
		"terminal_adoption_plan_v1.schema.json":          "terminal-adoption-plan-v1.json",
	}
	for schemaPath, fixturePath := range pairs {
		schemaData, err := os.ReadFile(schemaPath)
		if err != nil {
			t.Fatal(err)
		}
		var schemaDocument any
		if err := json.Unmarshal(schemaData, &schemaDocument); err != nil {
			t.Fatal(err)
		}
		compiler := jsonschema.NewCompiler()
		compiler.AssertFormat()
		if err := compiler.AddResource(schemaPath, schemaDocument); err != nil {
			t.Fatalf("add schema %s: %v", schemaPath, err)
		}
		schema, err := compiler.Compile(schemaPath)
		if err != nil {
			t.Fatalf("compile schema %s: %v", schemaPath, err)
		}
		fixtureData, err := os.ReadFile(filepath.Join("fixtures", fixturePath))
		if err != nil {
			t.Fatal(err)
		}
		var fixture any
		if err := json.Unmarshal(fixtureData, &fixture); err != nil {
			t.Fatal(err)
		}
		if err := schema.Validate(fixture); err != nil {
			t.Fatalf("%s does not validate against %s: %v", fixturePath, schemaPath, err)
		}
	}
	for _, fixturePath := range []string{"migrate-inspect-ready-v1.json", "migrate-inspect-blocked-v1.json"} {
		assertFixtureValidates(t, "migrate_inspect.schema.json", fixturePath)
	}
	assertFixtureMutationRejected(t, "migrate_inspect.schema.json", "migrate-inspect-ready-v1.json", func(document map[string]any) {
		document["unexpected"] = true
	})
	assertFixtureMutationRejected(t, "migrate_inspect.schema.json", "migrate-inspect-ready-v1.json", func(document map[string]any) {
		document["readiness"].(map[string]any)["result"] = "MAYBE"
	})
	assertFixtureMutationRejected(t, "migrate_inspect.schema.json", "migrate-inspect-ready-v1.json", func(document map[string]any) {
		document["seats"].([]any)[0].(map[string]any)["unexpected"] = true
	})
	assertFixtureMutationRejected(t, "migrate_apply_result.schema.json", "migrate-apply-result-v1.json", func(document map[string]any) {
		document["target_state"] = "MAYBE"
	})
	assertFixtureMutationRejected(t, "migrate_rollback_result.schema.json", "migrate-rollback-result-v1.json", func(document map[string]any) {
		document["target_state"] = "CURRENT"
	})
	assertFixtureMutationRejected(t, "migrate_generation_receipt.schema.json", "migrate-generation-receipt-v1.json", func(document map[string]any) {
		document["state"] = "CLOSED"
	})
	assertFixtureMutationRejected(t, "migrate_authority_bundle.schema.json", "migrate-authority-bundle-v1.json", func(document map[string]any) {
		document["unexpected"] = true
	})
	assertFixtureMutationRejected(t, "governance_receipt.schema.json", "governance-receipt-v1.json", func(document map[string]any) {
		document["diagnostics"].([]any)[0].(map[string]any)["detail"] = "/Users/operator/secret"
	})
	assertFixtureMutationRejected(t, "governance_session.schema.json", "governance-session-v1.json", func(document map[string]any) {
		document["author"].(map[string]any)["credential_path"] = "/Users/operator/.config/gh"
	})
	assertFixtureMutationRejected(t, "governance_policy.schema.json", "governance-policy-v1.json", func(document map[string]any) {
		document["allow_dirty"] = true
	})
	assertFixtureMutationRejected(t, "governance_review_evidence.schema.json", "governance-review-evidence-v1.json", func(document map[string]any) {
		document["raw_api_payload"] = "token"
	})
	assertFixtureMutationRejected(t, "governance_review_evidence.schema.json", "governance-review-evidence-v1.json", func(document map[string]any) {
		delete(document, "submitted_at")
	})
	assertFixtureMutationRejected(t, "governance_review_evidence.schema.json", "governance-review-evidence-v1.json", func(document map[string]any) {
		document["submitted_at"] = "not-a-timestamp"
	})
	assertFixtureMutationRejected(t, "governance_post_merge_evidence.schema.json", "governance-post-merge-evidence-v1.json", func(document map[string]any) {
		document["default_branch_head"] = "/Users/operator/private"
	})
	assertFixtureMutationRejected(t, "governance_post_merge_record.schema.json", "governance-post-merge-record-v1.json", func(document map[string]any) {
		document["receipt"].(map[string]any)["diagnostics"] = []any{map[string]any{"code": "provider.token"}}
	})
	assertFixtureMutationRejected(t, "governance_authorization.schema.json", "governance-authorization-v1.json", func(document map[string]any) {
		document["git"].(map[string]any)["repository_path"] = "/Users/operator/private"
	})
	assertFixtureMutationRejected(t, "organization_project.schema.json", "organization-project-v1.json", func(document map[string]any) {
		document["seats"].([]any)[0] = "integrator"
	})
	assertFixtureMutationRejected(t, "terminal_observation.schema.json", "terminal-observation-v2.json", func(document map[string]any) {
		document["panes"].([]any)[0].(map[string]any)["provider"] = "codex"
	})
	assertFixtureMutationRejected(t, "terminal_adoption_plan.schema.json", "terminal-adoption-plan-v2.json", func(document map[string]any) {
		document["entries"].([]any)[0].(map[string]any)["credential_state"] = "VERIFIED"
	})
	assertFixtureMutationRejected(t, "governance_authorization.schema.json", "governance-authorization-v1.json", func(document map[string]any) {
		delete(document["review"].(map[string]any), "submitted_at")
	})
	assertFixtureMutationRejected(t, "governance_authorization.schema.json", "governance-authorization-v1.json", func(document map[string]any) {
		document["review"].(map[string]any)["submitted_at"] = "not-a-timestamp"
	})
}

func assertFixtureValidates(t *testing.T, schemaPath string, fixturePath string) {
	t.Helper()
	schemaData, err := os.ReadFile(schemaPath)
	if err != nil {
		t.Fatal(err)
	}
	var schemaDocument any
	if err := json.Unmarshal(schemaData, &schemaDocument); err != nil {
		t.Fatal(err)
	}
	compiler := jsonschema.NewCompiler()
	compiler.AssertFormat()
	if err := compiler.AddResource(schemaPath, schemaDocument); err != nil {
		t.Fatalf("add schema %s: %v", schemaPath, err)
	}
	schema, err := compiler.Compile(schemaPath)
	if err != nil {
		t.Fatalf("compile schema %s: %v", schemaPath, err)
	}
	fixtureData, err := os.ReadFile(filepath.Join("fixtures", fixturePath))
	if err != nil {
		t.Fatal(err)
	}
	var fixture any
	if err := json.Unmarshal(fixtureData, &fixture); err != nil {
		t.Fatal(err)
	}
	if err := schema.Validate(fixture); err != nil {
		t.Fatalf("%s does not validate against %s: %v", fixturePath, schemaPath, err)
	}
}

func assertFixtureMutationRejected(t *testing.T, schemaPath string, fixturePath string, mutate func(map[string]any)) {
	t.Helper()
	schemaData, err := os.ReadFile(schemaPath)
	if err != nil {
		t.Fatal(err)
	}
	var schemaDocument any
	if err := json.Unmarshal(schemaData, &schemaDocument); err != nil {
		t.Fatal(err)
```

