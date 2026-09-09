## Self-contained implementation packet — Part 02/14

Snapshot: `aae7fb06ce0f774e843da521619ed60a3a16caf0`. All source and evidence in this comment are inline; repository access is unnecessary to read them. Source identifiers locate files in the issue-body index. Older comments are historical; the updated issue body defines the current review scope.

### S008 — `internal/service/terminal_live_test.go` — lines 1–250, segment 1/2

Full-file SHA-256: `e2b8a0a16b0be9e24a23d53ac4094a997a4d6f22e93a37663d2f261d80fb0cb8`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package service

import (
	"bufio"
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"syscall"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
)

// Requires an explicitly selected clean runtime binary, pinned private tmux and
// an operator-provided profile. Only the generated root/socket/repository are
// mutated; the probe is an interactive process, never a coding agent.
func TestLiveConsoleLaunchAndCoordinatorCrash(t *testing.T) {
	if os.Getenv("ZEO_RUN_CONSOLE_TEST") != "1" {
		t.Skip("explicit host profile and isolated tmux opt-in required")
	}
	binary, tmux, profilePath := os.Getenv("ZEO_TEST_BINARY"), os.Getenv("ZEO_TEST_TMUX"), os.Getenv("ZEO_TEST_PROFILE")
	if !filepath.IsAbs(binary) || !filepath.IsAbs(tmux) || !filepath.IsAbs(profilePath) {
		t.Fatal("explicit absolute canary inputs required")
	}
	preservedSocket, preservedPane := os.Getenv("ZEO_TEST_PRESERVE_SOCKET"), os.Getenv("ZEO_TEST_PRESERVE_PANE")
	if preservedSocket != "" || preservedPane != "" {
		if !filepath.IsAbs(preservedSocket) || !strings.HasPrefix(preservedPane, "%") {
			t.Fatal("explicit preservation pair required")
		}
		observe := func() processidentity.Identity {
			t.Helper()
			output, err := exec.Command(tmux, "-S", preservedSocket, "display-message", "-p", "-t", preservedPane, "#{pane_pid}").Output()
			if err != nil {
				t.Fatal("preserved pane unavailable")
			}
			var pid int
			if _, err := fmt.Sscan(string(output), &pid); err != nil {
				t.Fatal("preserved pane PID invalid")
			}
			identity, err := processidentity.Observe(pid)
			if err != nil {
				t.Fatal("preserved pane identity unavailable")
			}
			return identity
		}
		original := observe()
		defer func() {
			if observe() != original {
				t.Error("protected existing pane changed during canary")
			}
		}()
	}
	root, err := os.MkdirTemp("/tmp", "zeo-console-")
	if err != nil {
		t.Fatal(err)
	}
	root, err = filepath.EvalSymlinks(root)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { os.RemoveAll(root) })
	profile, err := seatprofile.Load(profilePath)
	if err != nil {
		t.Fatal(err)
	}
	work := filepath.Join(root, "work")
	if err := os.Mkdir(work, 0700); err != nil {
		t.Fatal(err)
	}
	ctx := context.Background()
	runner := seatprofile.ExecRunner{}
	for _, args := range [][]string{{"init", "-b", "canary/console"}, {"commit", "--allow-empty", "-m", "Console canary"}} {
		if result := runner.Run(ctx, profile.Profile.Git.Path, args, profile.Profile.Environment(), work); result.Code != 0 {
			t.Fatal("canary repository preparation failed")
		}
	}
	snapshot, err := profile.Profile.CaptureWorkspace(ctx, runner, seatprofile.Workspace{Path: work, Branch: "canary/console"}, true)
	if err != nil {
		t.Fatal(err)
	}
	reference := func(path string) seatprofile.FileReference {
		t.Helper()
		data, err := os.ReadFile(path)
		if err != nil {
			t.Fatal(err)
		}
		hash := sha256.Sum256(data)
		return seatprofile.FileReference{Path: path, SHA256: hex.EncodeToString(hash[:])}
	}
	provider := filepath.Join(root, "consoleprobe")
	build := exec.Command("go", "build", "-o", provider, "./testdata/consoleprobe")
	if output, err := build.CombinedOutput(); err != nil {
		t.Fatalf("canary probe build failed: %s %v", output, err)
	}
	spec := terminalactivation.ConsoleSpec{Schema: "zeo.operator-console-spec/v2", ID: "console-canary", Mode: "OPERATOR_CONSOLE", Session: "console-canary", ProfileFile: profilePath, ProfileDigest: profile.Digest, Workspace: snapshot, Tmux: reference(tmux), Provider: reference(provider), Arguments: []string{}}
	specFile := filepath.Join(root, "console.json")
	data, _ := json.Marshal(spec)
	if err := os.WriteFile(specFile, data, 0600); err != nil {
		t.Fatal(err)
	}
	coordinator := startCoordinator(t, binary, root)
	defer func() {
		if coordinator != nil {
			stopProcess(t, coordinator, syscall.SIGTERM)
		}
	}()
	call := func(method string, params TerminalRequest) ResponseEnvelope {
		t.Helper()
		data, _ := json.Marshal(params)
		response, err := Call(ctx, filepath.Join(root, "service", "zeo.sock"), RequestEnvelope{APIVersion: APIVersion, Method: method, Params: data})
		if err != nil {
			t.Fatal("canary RPC transport failed", err)
		}
		if response.Error != nil {
			t.Fatalf("canary %s refused: %s", method, response.Error.Code)
		}
		return response
	}
	call("terminal.launch", TerminalRequest{SpecFile: specFile})
	// Every destructive cleanup below is confined to this recorded canary server.
	journal, err := terminalactivation.NewStore(filepath.Join(root, "terminal-activation"))
	if err != nil {
		t.Fatal(err)
	}
	defer journal.Close()
	recorded, err := journal.Status(spec.ID)
	if err != nil {
		t.Fatal(err)
	}
	if recorded.State != terminalactivation.ChildStarted && recorded.State != terminalactivation.Activated && recorded.State != terminalactivation.ProviderStarted {
		t.Fatalf("unexpected launch state %s", recorded.State)
	}
	server := recorded.Binding.Server
	defer func() {
		if processidentity.Verify(server) == nil {
			command := exec.Command(tmux, "-S", filepath.Join(root, "terminal.sock"), "kill-server")
			if err := command.Run(); err != nil {
				t.Error("owned canary cleanup failed")
			}
		}
	}()
	status := func() TerminalStatus {
		t.Helper()
		response := call("terminal.status", TerminalRequest{ID: spec.ID})
		data, _ := json.Marshal(response.Result)
		var result TerminalStatus
		if err := json.Unmarshal(data, &result); err != nil {
			t.Fatal(err)
		}
		return result
	}
	deadline := time.Now().Add(40 * time.Second)
	var current TerminalStatus
	for time.Now().Before(deadline) {
		current = status()
		if current.Process == "VERIFIED_RUNNING" {
			break
		}
		time.Sleep(100 * time.Millisecond)
	}
	if current.Process != "VERIFIED_RUNNING" || current.Authority != "NONE" {
		t.Fatalf("provider never verified: %+v", current)
	}
	// Kernel exec is not application readiness. Wait for the fixture's own
	// acknowledgement before exercising attachment and terminal input.
	deadline = time.Now().Add(5 * time.Second)
	ready := false
	for time.Now().Before(deadline) {
		output, err := exec.Command(tmux, "-S", current.Socket, "capture-pane", "-p", "-J", "-S", "-100", "-t", spec.Session).Output()
		if err != nil {
			t.Fatal("probe startup capture unavailable")
		}
		if strings.Contains(string(output), "nonce_and_ambient_tokens_absent=false") {
			t.Fatal("provider inherited unsafe activation environment")
		}
		if strings.Contains(string(output), "nonce_and_ambient_tokens_absent=true") {
			ready = true
			break
		}
		time.Sleep(50 * time.Millisecond)
	}
	if !ready {
		t.Fatal("probe did not produce its startup acknowledgement")
	}
	// A real control-mode client attaches, then exits on EOF without owning the
	// server-backed process lifetime. Only this disposable client is closed.
	client := exec.Command(tmux, "-S", current.Socket, "-C", "attach-session", "-t", current.Session)
	stdin, err := client.StdinPipe()
	if err != nil {
		t.Fatal(err)
	}
	stdout, err := client.StdoutPipe()
	if err != nil {
		t.Fatal(err)
	}
	if err := client.Start(); err != nil {
		t.Fatal("canary client attach failed")
	}
	attached := make(chan struct{}, 1)
	drained := make(chan struct{})
	go func() {
		defer close(drained)
		scanner := bufio.NewScanner(stdout)
		for scanner.Scan() {
			if strings.HasPrefix(scanner.Text(), "%session-changed ") && strings.HasSuffix(scanner.Text(), " "+current.Session) {
				select {
				case attached <- struct{}{}:
				default:
				}
			}
		}
	}()
	select {
	case <-attached:
	case <-time.After(5 * time.Second):
		client.Process.Kill()
		client.Wait()
		t.Fatal("client did not confirm attachment")
	}
	stdin.Close()
	if err := client.Wait(); err != nil {
		t.Fatal("canary client detach failed")
	}
	<-drained
	if got := status(); got.Process != "VERIFIED_RUNNING" {
		t.Fatal("closing client lost provider")
	}
	before, err := journal.Status(spec.ID)
	if err != nil {
		t.Fatal(err)
	}
	if before.Provider.PID != before.Binding.Child.PID || before.Provider.Birth != before.Binding.Child.Birth {
		t.Fatal("exec lost process identity")
	}
	command := exec.Command(tmux, "-S", current.Socket, "display-message", "-p", "-t", before.Binding.PaneID, "#{pane_start_command}")
	metadata, err := command.Output()
	if err != nil {
		t.Fatal("tmux metadata read failed")
	}
	if strings.Contains(string(metadata), "--nonce") {
		t.Fatal("challenge exposed through retained tmux command")
```

### S008 — `internal/service/terminal_live_test.go` — lines 251–317, segment 2/2

Full-file SHA-256: `e2b8a0a16b0be9e24a23d53ac4094a997a4d6f22e93a37663d2f261d80fb0cb8`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
	}
	// Send only to this newly recorded canary, then inspect the actual terminal.
	command = exec.Command(tmux, "-S", current.Socket, "send-keys", "-t", before.Binding.PaneID, "zeo-console-canary-marker", "Enter")
	if err := command.Run(); err != nil {
		t.Fatal("canary terminal input failed")
	}
	time.Sleep(100 * time.Millisecond)
	command = exec.Command(tmux, "-S", current.Socket, "capture-pane", "-p", "-J", "-S", "-100", "-t", before.Binding.PaneID)
	screen, err := command.Output()
	if err != nil || !strings.Contains(string(screen), "zeo-console-canary-marker") {
		t.Fatal("interactive canary did not display input")
	}

	command = exec.Command(tmux, "-S", current.Socket, "send-keys", "-t", before.Binding.PaneID, "git-check", "Enter")
	if err := command.Run(); err != nil {
		t.Fatal("canary git trigger failed")
	}
	deadline = time.Now().Add(15 * time.Second)
	for time.Now().Before(deadline) {
		command = exec.Command(tmux, "-S", current.Socket, "capture-pane", "-p", "-J", "-S", "-100", "-t", before.Binding.PaneID)
		screen, err = command.Output()
		if err != nil {
			t.Fatal("canary git output unavailable")
		}
		if strings.Contains(string(screen), "CANARY_OVERRIDE_REFUSED=true") {
			break
		}
		time.Sleep(100 * time.Millisecond)
	}
	if !strings.Contains(string(screen), "CANARY_GIT_COMMIT ok=true") || !strings.Contains(string(screen), profile.Profile.AuthorName) || !strings.Contains(string(screen), "CANARY_OVERRIDE_REFUSED=true") {
		t.Fatal("guarded Git canary failed")
	}
	stopProcess(t, coordinator, syscall.SIGKILL)
	coordinator = nil
	if processidentity.Verify(before.Provider) != nil {
		t.Fatal("provider died with coordinator")
	}
	coordinator = startCoordinator(t, binary, root)
	if got := status(); got.Process != "VERIFIED_RUNNING" {
		t.Fatalf("restart lost exact provider: %+v", got)
	}
	call("terminal.launch", TerminalRequest{SpecFile: specFile})
	after, err := journal.Status(spec.ID)
	if err != nil || after.Provider != before.Provider {
		t.Fatal("retry replaced provider", err)
	}
	// A lost owned tmux server is unavailable, never silently re-created.
	if processidentity.Verify(server) != nil {
		t.Fatal("canary server replaced before loss test")
	}
	command = exec.Command(tmux, "-S", current.Socket, "kill-server")
	if err := command.Run(); err != nil {
		t.Fatal("owned canary server loss failed")
	}
	if got := status(); got.Process != "UNAVAILABLE_OR_REPLACED" {
		t.Fatalf("server loss mislabeled: %+v", got)
	}
	call("terminal.launch", TerminalRequest{SpecFile: specFile})
	if processidentity.Verify(server) == nil {
		t.Fatal("server unexpectedly alive")
	}
	after, err = journal.Status(spec.ID)
	if err != nil || after.Provider != before.Provider {
		t.Fatal("server loss retry changed binding")
	}
	t.Log("real console input, single birth across exec and coordinator SIGKILL, repeat launch, and server-loss no-respawn passed")
}
```

### S009 — `internal/service/terminal_test.go` — lines 1–130, segment 1/1

Full-file SHA-256: `074fafbf92db0b44297ad453143aff228695fec8de088a1de9b015f51a11eeef`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package service

import (
	"context"
	"encoding/json"
	"os"
	"path/filepath"
	"strings"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
)

func TestTerminalAPIAuthenticatesKernelPeerAndRejectsClaimedIdentity(t *testing.T) {
	root, err := os.MkdirTemp("/tmp", "zeo-console-api-")
	if err != nil {
		t.Fatal(err)
	}
	root, err = filepath.EvalSymlinks(root)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = os.RemoveAll(root) })
	coordinator := &Coordinator{RuntimeRoot: root}
	if err := strictTerminalRequest([]byte(`{"id":"unknown"} {}`), new(TerminalRequest)); err == nil {
		t.Fatal("trailing JSON accepted")
	}
	direct := coordinator.handle(context.Background(), RequestEnvelope{Method: "terminal.status", Params: json.RawMessage(`{"id":"unknown"}`)})
	if direct.Error == nil || direct.Error.Code != "terminal.authenticated_peer_required" {
		t.Fatalf("unauthenticated direct handler accepted: %+v", direct)
	}
	server := NewAPIServer(root, coordinator.handle)
	if err := server.Listen(); err != nil {
		t.Fatal(err)
	}
	ctx, cancel := context.WithCancel(context.Background())
	done := make(chan error, 1)
	go func() { done <- server.Serve(ctx) }()
	defer func() { cancel(); server.Close(); <-done }()
	for _, test := range []struct{ params, code string }{
		{`{"id":"unknown","peer":{"pid":1}}`, "terminal.request_invalid"},
		{`{"id":"../escape"}`, "activation.id_invalid"},
		{`{"id":"unknown"}`, "activation.intent_missing"},
	} {
		response, err := Call(ctx, server.SocketPath(), RequestEnvelope{APIVersion: APIVersion, Method: "terminal.status", Params: json.RawMessage(test.params)})
		if err != nil || response.Error == nil || response.Error.Code != test.code {
			t.Fatalf("expected %s, got %+v %v", test.code, response, err)
		}
	}
	entries, err := os.ReadDir(root)
	if err != nil {
		t.Fatal(err)
	}
	for _, entry := range entries {
		if entry.Name() != "terminal-activation" && entry.Name() != "service" {
			t.Fatalf("terminal request wrote nonterminal state: %s", entry.Name())
		}
	}
}

func TestChallengeRequiresExactLiveChildAndCannotReplayOrSurviveCoordinatorLoss(t *testing.T) {
	root, err := filepath.EvalSymlinks(t.TempDir())
	if err != nil {
		t.Fatal(err)
	}
	if err := os.Chmod(root, 0700); err != nil {
		t.Fatal(err)
	}
	store, err := terminalactivation.NewStore(root)
	if err != nil {
		t.Fatal(err)
	}
	defer store.Close()
	child, err := processidentity.Observe(os.Getpid())
	if err != nil {
		t.Fatal(err)
	}
	parent, err := processidentity.Observe(os.Getppid())
	if err != nil {
		t.Fatal(err)
	}
	nonce, nonceHash, err := terminalactivation.Nonce()
	if err != nil {
		t.Fatal(err)
	}
	now := time.Now().UTC()
	intent := terminalactivation.Intent{ID: "challenge-test", Target: "isolated:target", WorkspaceIdentity: "private-workspace", SpecDigest: strings.Repeat("a", 64), ProfileDigest: strings.Repeat("b", 64), RuntimeReleaseSHA: strings.Repeat("c", 40), NonceHash: nonceHash, ExpiresAt: now.Add(time.Minute)}
	if _, err := store.Begin(intent, now); err != nil {
		t.Fatal(err)
	}
	if _, err := store.Advance(intent.ID, terminalactivation.Intended, terminalactivation.Reserved, terminalactivation.Binding{}, now); err != nil {
		t.Fatal(err)
	}
	binding := terminalactivation.Binding{Server: parent, Child: child, PaneID: "%0"}
	if _, err := store.Advance(intent.ID, terminalactivation.Reserved, terminalactivation.ChildStarted, binding, now); err != nil {
		t.Fatal(err)
	}
	coordinator := &Coordinator{terminalNonces: map[string]string{intent.ID: nonce}}
	wrong := child
	wrong.Birth += "-reused"
	if _, err := coordinator.consoleChallenge(store, intent.ID, wrong); err == nil {
		t.Fatal("wrong process obtained challenge")
	}
	reply, err := coordinator.consoleChallenge(store, intent.ID, child)
	if err != nil || reply["nonce"] != nonce {
		t.Fatal("bound child could not obtain challenge", err)
	}
	if _, err := coordinator.consoleChallenge(store, intent.ID, child); err == nil {
		t.Fatal("challenge replay accepted")
	}
	restarted := &Coordinator{}
	if _, err := restarted.consoleChallenge(store, intent.ID, child); err == nil {
		t.Fatal("coordinator restart minted replacement challenge")
	}
	files, err := os.ReadDir(root)
	if err != nil {
		t.Fatal(err)
	}
	for _, file := range files {
		data, err := os.ReadFile(filepath.Join(root, file.Name()))
		if err != nil {
			t.Fatal(err)
		}
		if strings.Contains(string(data), nonce) {
			t.Fatal("raw nonce reached disk")
		}
	}
}
```

### S010 — `internal/processidentity/identity.go` — lines 1–38, segment 1/1

Full-file SHA-256: `5b952fb7cfb331855327102eba4082e54af3bcad2483d95d1ec1cc5a25cb810c`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
// Package processidentity obtains process birth and peer identity from the kernel.
// A process identity is an execution fence, not organizational authorization.
package processidentity

import (
	"errors"
	"net"
)

type Identity struct {
	PID        int    `json:"pid"`
	UID        uint32 `json:"uid"`
	ParentPID  int    `json:"parent_pid"`
	Birth      string `json:"birth"`
	Executable string `json:"executable"`
}

// Peer observes the kernel-authenticated connecting process, not a PID supplied
// in a request, then checks that the observed process has the socket's owner UID.
func Peer(conn *net.UnixConn) (Identity, error) {
	pid, uid, err := peerCredentials(conn)
	if err != nil {
		return Identity{}, errors.New("processidentity.peer_unavailable")
	}
	identity, err := Observe(pid)
	if err != nil || identity.UID != uid {
		return Identity{}, errors.New("processidentity.peer_changed")
	}
	return identity, nil
}

func Verify(expected Identity) error {
	current, err := Observe(expected.PID)
	if err != nil || current != expected {
		return errors.New("processidentity.incarnation_changed")
	}
	return nil
}
```

### S011 — `internal/processidentity/identity_darwin.go` — lines 1–75, segment 1/1

Full-file SHA-256: `b89cbd4b78b1312ad5c9d60cc9e2e3b0f3815452b2ba1b5e64f7433e0d50c92a`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
//go:build darwin

package processidentity

import (
	"bytes"
	"errors"
	"fmt"
	"net"
	"path/filepath"
	"strings"

	"golang.org/x/sys/unix"
)

func Observe(pid int) (Identity, error) {
	if pid < 1 {
		return Identity{}, errors.New("processidentity.pid_invalid")
	}
	before, err := unix.SysctlKinfoProc("kern.proc.pid", pid)
	if err != nil || before.Proc.P_pid != int32(pid) || before.Proc.P_starttime.Sec <= 0 {
		return Identity{}, errors.New("processidentity.process_unavailable")
	}
	boot, err := unix.Sysctl("kern.bootsessionuuid")
	if err != nil || strings.TrimSpace(boot) == "" {
		return Identity{}, errors.New("processidentity.boot_unavailable")
	}
	// KERN_PROCARGS2 starts with argc, then the kernel executable path. Remaining
	// argv/environment bytes may contain secrets and are never exposed or logged.
	args, err := unix.SysctlRaw("kern.procargs2", pid)
	if err != nil || len(args) < 5 {
		return Identity{}, errors.New("processidentity.executable_unavailable")
	}
	end := bytes.IndexByte(args[4:], 0)
	if end <= 0 {
		return Identity{}, errors.New("processidentity.executable_unavailable")
	}
	path := string(args[4 : 4+end])
	if !filepath.IsAbs(path) {
		return Identity{}, errors.New("processidentity.executable_unavailable")
	}
	after, err := unix.SysctlKinfoProc("kern.proc.pid", pid)
	if err != nil || before.Proc.P_pid != after.Proc.P_pid || before.Proc.P_starttime != after.Proc.P_starttime || before.Eproc.Ucred.Uid != after.Eproc.Ucred.Uid || before.Eproc.Ppid != after.Eproc.Ppid {
		return Identity{}, errors.New("processidentity.process_changed")
	}
	return Identity{PID: pid, UID: before.Eproc.Ucred.Uid, ParentPID: int(before.Eproc.Ppid), Birth: fmt.Sprintf("darwin:%s:%d:%d", boot, before.Proc.P_starttime.Sec, before.Proc.P_starttime.Usec), Executable: path}, nil
}

func peerCredentials(conn *net.UnixConn) (int, uint32, error) {
	if conn == nil {
		return 0, 0, errors.New("processidentity.peer_unavailable")
	}
	raw, err := conn.SyscallConn()
	if err != nil {
		return 0, 0, err
	}
	var pid int
	var uid uint32
	var socketErr error
	err = raw.Control(func(fd uintptr) {
		pid, socketErr = unix.GetsockoptInt(int(fd), unix.SOL_LOCAL, unix.LOCAL_PEERPID)
		if socketErr != nil {
			return
		}
		var credential *unix.Xucred
		credential, socketErr = unix.GetsockoptXucred(int(fd), unix.SOL_LOCAL, unix.LOCAL_PEERCRED)
		if socketErr == nil {
			uid = credential.Uid
		}
	})
	if err != nil {
		return 0, 0, err
	}
	return pid, uid, socketErr
}
```

### S012 — `internal/processidentity/identity_linux.go` — lines 1–91, segment 1/1

Full-file SHA-256: `a9a2cc944b7c871d0588e0d9930112f15cf0f1c4ceae3dd0e5fdd4a1e1cddefb`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
//go:build linux

package processidentity

import (
	"errors"
	"net"
	"os"
	"strconv"
	"strings"
	"syscall"

	"golang.org/x/sys/unix"
)

func Observe(pid int) (Identity, error) {
	if pid < 1 {
		return Identity{}, errors.New("processidentity.pid_invalid")
	}
	root := "/proc/" + strconv.Itoa(pid)
	read := func() (string, int, error) {
		data, err := os.ReadFile(root + "/stat")
		if err != nil {
			return "", 0, errors.New("processidentity.process_unavailable")
		}
		// comm is parenthesized and may itself contain spaces and parentheses.
		end := strings.LastIndexByte(string(data), ')')
		if end < 0 {
			return "", 0, errors.New("processidentity.stat_invalid")
		}
		fields := strings.Fields(string(data[end+1:]))
		if len(fields) < 20 {
			return "", 0, errors.New("processidentity.stat_invalid")
		}
		parent, err := strconv.Atoi(fields[1])
		if err != nil {
			return "", 0, errors.New("processidentity.stat_invalid")
		}
		if _, err := strconv.ParseUint(fields[19], 10, 64); err != nil {
			return "", 0, errors.New("processidentity.stat_invalid")
		}
		return fields[19], parent, nil
	}
	start, parent, err := read()
	if err != nil {
		return Identity{}, err
	}
	boot, err := os.ReadFile("/proc/sys/kernel/random/boot_id")
	if err != nil || strings.TrimSpace(string(boot)) == "" {
		return Identity{}, errors.New("processidentity.boot_unavailable")
	}
	info, err := os.Stat(root)
	if err != nil {
		return Identity{}, errors.New("processidentity.process_unavailable")
	}
	stat, ok := info.Sys().(*syscall.Stat_t)
	if !ok {
		return Identity{}, errors.New("processidentity.owner_unavailable")
	}
	path, err := os.Readlink(root + "/exe")
	if err != nil || strings.HasSuffix(path, " (deleted)") {
		return Identity{}, errors.New("processidentity.executable_unavailable")
	}
	confirmed, confirmedParent, err := read()
	if err != nil || start != confirmed || parent != confirmedParent {
		return Identity{}, errors.New("processidentity.process_changed")
	}
	return Identity{PID: pid, UID: stat.Uid, ParentPID: parent, Birth: "linux:" + strings.TrimSpace(string(boot)) + ":" + start, Executable: path}, nil
}

func peerCredentials(conn *net.UnixConn) (int, uint32, error) {
	if conn == nil {
		return 0, 0, errors.New("processidentity.peer_unavailable")
	}
	raw, err := conn.SyscallConn()
	if err != nil {
		return 0, 0, err
	}
	var credentials *unix.Ucred
	var socketErr error
	err = raw.Control(func(fd uintptr) {
		credentials, socketErr = unix.GetsockoptUcred(int(fd), unix.SOL_SOCKET, unix.SO_PEERCRED)
	})
	if err != nil {
		return 0, 0, err
	}
	if socketErr != nil {
		return 0, 0, socketErr
	}
	return int(credentials.Pid), credentials.Uid, nil
}
```

### S013 — `internal/processidentity/identity_other.go` — lines 1–15, segment 1/1

Full-file SHA-256: `465e7b40154efa0bab64c3f2c88dccc6e9bb00be3e84a5592b5794619d4290b6`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
//go:build !darwin && !linux

package processidentity

import (
	"errors"
	"net"
)

func Observe(int) (Identity, error) {
	return Identity{}, errors.New("processidentity.platform_unsupported")
}
func peerCredentials(*net.UnixConn) (int, uint32, error) {
	return 0, 0, errors.New("processidentity.platform_unsupported")
}
```

### S014 — `internal/processidentity/identity_test.go` — lines 1–91, segment 1/1

Full-file SHA-256: `f386b4a68c880f2a624925217e15c12ce3fabf537001db742126122cb27a1583`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
//go:build darwin || linux

package processidentity

import (
	"net"
	"os"
	"os/exec"
	"path/filepath"
	"testing"
	"time"
)

func TestKernelProcessIdentityAndBirthRefusal(t *testing.T) {
	identity, err := Observe(os.Getpid())
	if err != nil {
		t.Fatal(err)
	}
	if identity.PID != os.Getpid() || identity.UID != uint32(os.Getuid()) || identity.Birth == "" || !filepath.IsAbs(identity.Executable) || identity.ParentPID != os.Getppid() {
		t.Fatalf("incorrect kernel identity: %+v", identity)
	}
	if err := Verify(identity); err != nil {
		t.Fatal(err)
	}
	identity.Birth += "-different"
	if Verify(identity) == nil {
		t.Fatal("changed process birth accepted")
	}
	if _, err := Observe(-1); err == nil {
		t.Fatal("invalid pid accepted")
	}
}

func TestUnixPeerIdentityComesFromConnectingChild(t *testing.T) {
	root, err := os.MkdirTemp("/tmp", "zeo-peer-")
	if err != nil {
		t.Fatal(err)
	}
	defer os.RemoveAll(root)
	socket := filepath.Join(root, "peer.sock")
	listener, err := net.ListenUnix("unix", &net.UnixAddr{Name: socket, Net: "unix"})
	if err != nil {
		t.Fatal(err)
	}
	defer listener.Close()
	if err := listener.SetDeadline(time.Now().Add(10 * time.Second)); err != nil {
		t.Fatal(err)
	}
	child := exec.Command(os.Args[0], "-test.run=^TestProcessPeerChild$")
	child.Env = []string{"ZEO_TEST_PROCESS_PEER=" + socket}
	if err := child.Start(); err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = child.Process.Kill() })
	conn, err := listener.AcceptUnix()
	if err != nil {
		t.Fatal(err)
	}
	identity, err := Peer(conn)
	if err != nil {
		conn.Close()
		t.Fatal(err)
	}
	if identity.PID != child.Process.Pid || identity.PID == os.Getpid() || identity.UID != uint32(os.Getuid()) || identity.ParentPID != os.Getpid() {
		conn.Close()
		t.Fatalf("peer was not connecting child: %+v", identity)
	}
	conn.Close()
	if err := child.Wait(); err != nil {
		t.Fatal(err)
	}
	if Verify(identity) == nil {
		t.Fatal("dead peer still verified")
	}
}

func TestProcessPeerChild(t *testing.T) {
	socket := os.Getenv("ZEO_TEST_PROCESS_PEER")
	if socket == "" {
		return
	}
	conn, err := net.DialUnix("unix", nil, &net.UnixAddr{Name: socket, Net: "unix"})
	if err != nil {
		t.Fatal(err)
	}
	defer conn.Close()
	if err := conn.SetReadDeadline(time.Now().Add(10 * time.Second)); err != nil {
		t.Fatal(err)
	}
	_, _ = conn.Read(make([]byte, 1))
}
```

### S015 — `internal/terminalactivation/spec.go` — lines 1–84, segment 1/1

Full-file SHA-256: `51adc9a49f28ef049e3ad16cc6fc9dff03804cfdc43c13c658aba1083b2b4ab3`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package terminalactivation

import (
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"io"
	"path/filepath"
	"strings"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
)

// ConsoleSpec is private host launch configuration. Its seat is presentation and
// credential selection; an operator console is not an admitted ActorEndpoint.
type ConsoleSpec struct {
	Schema        string                        `json:"schema"`
	ID            string                        `json:"id"`
	Mode          string                        `json:"mode"`
	Session       string                        `json:"session"`
	ProfileFile   string                        `json:"profile_file"`
	ProfileDigest string                        `json:"profile_digest"`
	Workspace     seatprofile.WorkspaceSnapshot `json:"workspace"`
	Tmux          seatprofile.FileReference     `json:"tmux"`
	Provider      seatprofile.FileReference     `json:"provider"`
	Arguments     []string                      `json:"arguments"`
}

func LoadSpec(path string) (ConsoleSpec, string, error) {
	data, err := seatprofile.ReadPrivateDocument(path)
	if err != nil {
		return ConsoleSpec{}, "", errors.New("activation.spec_unavailable")
	}
	var spec ConsoleSpec
	decoder := json.NewDecoder(bytes.NewReader(data))
	decoder.DisallowUnknownFields()
	if decoder.Decode(&spec) != nil || decoder.Decode(new(any)) != io.EOF {
		return ConsoleSpec{}, "", errors.New("activation.spec_invalid")
	}
	if err := spec.Validate(); err != nil {
		return ConsoleSpec{}, "", err
	}
	return spec, hash(data), nil
}

func (s ConsoleSpec) Validate() error {
	if s.Schema != "zeo.operator-console-spec/v2" || s.Mode != "OPERATOR_CONSOLE" || !identifier.MatchString(s.ID) || !identifier.MatchString(s.Session) || !filepath.IsAbs(s.ProfileFile) || !digestPattern.MatchString(s.ProfileDigest) || len(s.Arguments) > 64 || s.Workspace.Worktree.Inode == 0 || s.Workspace.Repository.Inode == 0 || s.Workspace.Registration.Inode == 0 || s.Workspace.Branch == "" || s.Workspace.Head == "" || !digestPattern.MatchString(s.Workspace.StatusDigest) || !digestPattern.MatchString(s.Workspace.RoutingDigest) {
		return errors.New("activation.spec_invalid")
	}
	for _, arg := range s.Arguments {
		if strings.ContainsAny(arg, "\x00\r\n") || len(arg) > 16384 {
			return errors.New("activation.provider_arguments_invalid")
		}
	}
	return nil
}

func (s ConsoleSpec) Verify(ctx context.Context) (seatprofile.Loaded, seatprofile.Verification, error) {
	if err := s.Validate(); err != nil {
		return seatprofile.Loaded{}, seatprofile.Verification{}, err
	}
	profile, err := seatprofile.Load(s.ProfileFile)
	if err != nil || profile.Digest != s.ProfileDigest {
		return seatprofile.Loaded{}, seatprofile.Verification{}, errors.New("activation.profile_changed")
	}
	for _, ref := range []seatprofile.FileReference{s.Tmux, s.Provider} {
		if seatprofile.ValidateExecutable(ref) != nil {
			return seatprofile.Loaded{}, seatprofile.Verification{}, errors.New("activation.executable_changed")
		}
	}
	workspace := seatprofile.Workspace{Path: s.Workspace.Worktree.Path, Branch: s.Workspace.Branch, Head: s.Workspace.Head}
	current, err := profile.Profile.CaptureWorkspace(ctx, seatprofile.ExecRunner{}, workspace, true)
	if err != nil || current != s.Workspace {
		return seatprofile.Loaded{}, seatprofile.Verification{}, errors.New("activation.workspace_changed")
	}
	verification, err := profile.Verify(ctx, seatprofile.ExecRunner{}, time.Now().UTC())
	if err != nil {
		return seatprofile.Loaded{}, seatprofile.Verification{}, err
	}
	verification.Authorship = "GIT_IDENT_VERIFIED"
	return profile, verification, nil
}
```

### S016 — `internal/terminalactivation/spec_test.go` — lines 1–48, segment 1/1

Full-file SHA-256: `4abaa336e932f772340fa995476d42e87a9adc369bf1c6d89d9dfb0ca0ecdd0f`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package terminalactivation

import (
	"encoding/json"
	"os"
	"path/filepath"
	"strings"
	"testing"

	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
)

func TestConsoleSpecStrictPrivateAndNonauthoritative(t *testing.T) {
	root, err := filepath.EvalSymlinks(t.TempDir())
	if err != nil {
		t.Fatal(err)
	}
	if err := os.Chmod(root, 0700); err != nil {
		t.Fatal(err)
	}
	directory := seatprofile.DirectoryIdentity{Path: root, Device: 1, Inode: 2}
	spec := ConsoleSpec{Schema: "zeo.operator-console-spec/v2", ID: "test", Mode: "OPERATOR_CONSOLE", Session: "test", ProfileFile: filepath.Join(root, "profile"), ProfileDigest: strings.Repeat("a", 64), Workspace: seatprofile.WorkspaceSnapshot{Worktree: directory, Repository: directory, Registration: directory, Branch: "seat/test", Head: strings.Repeat("a", 40), StatusDigest: strings.Repeat("b", 64), RoutingDigest: strings.Repeat("c", 64)}}
	data, _ := json.Marshal(spec)
	path := filepath.Join(root, "spec")
	if err := os.WriteFile(path, data, 0600); err != nil {
		t.Fatal(err)
	}
	if _, _, err := LoadSpec(path); err != nil {
		t.Fatal(err)
	}
	for _, bad := range []string{string(data) + " {}", strings.TrimSuffix(string(data), "}") + `,"authority":"ADMITTED"}`, strings.Replace(string(data), "OPERATOR_CONSOLE", "MANAGED_ACTOR", 1)} {
		if err := os.WriteFile(path, []byte(bad), 0600); err != nil {
			t.Fatal(err)
		}
		if _, _, err := LoadSpec(path); err == nil {
			t.Fatal("ambiguous or authority-bearing spec accepted")
		}
	}
	if err := os.WriteFile(path, data, 0600); err != nil {
		t.Fatal(err)
	}
	if err := os.Chmod(path, 0644); err != nil {
		t.Fatal(err)
	}
	if _, _, err := LoadSpec(path); err == nil {
		t.Fatal("public host profile accepted")
	}
}
```

### S017 — `internal/terminalactivation/store.go` — lines 1–250, segment 1/2

Full-file SHA-256: `6578ff582dfa002aa52c1fc983f03791034667e40eecdbca39f6d55403dfa684`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
// Package terminalactivation journals launcher activation separately from actor
// admission. No state in this package grants organizational or effect authority.
package terminalactivation

import (
	"bytes"
	"crypto/rand"
	"crypto/sha256"
	"crypto/subtle"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"os"
	"regexp"
	"sort"
	"strings"
	"sync"
	"syscall"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"golang.org/x/sys/unix"
)

type State string

const (
	Intended         State = "INTENDED"
	Reserved         State = "TARGET_RESERVED"
	ChildStarted     State = "CHILD_STARTED"
	Activated        State = "ACTIVATED"
	ProviderStarted  State = "PROVIDER_STARTED"
	RecoveryRequired State = "RECOVERY_REQUIRED"
	Stopped          State = "STOPPED"
)

var identifier = regexp.MustCompile(`^[a-z][a-z0-9_-]{0,95}$`)
var digestPattern = regexp.MustCompile(`^[0-9a-f]{64}$`)
var paneIdentifier = regexp.MustCompile(`^%[0-9]+$`)
var releasePattern = regexp.MustCompile(`^[0-9a-f]{40}$`)

type Intent struct {
	ID                string    `json:"id"`
	Target            string    `json:"target"`
	WorkspaceIdentity string    `json:"workspace_identity"`
	SpecDigest        string    `json:"spec_digest"`
	ProfileDigest     string    `json:"profile_digest"`
	RuntimeReleaseSHA string    `json:"runtime_release_sha"`
	NonceHash         string    `json:"nonce_hash"`
	ExpiresAt         time.Time `json:"expires_at"`
}

type Binding struct {
	Server processidentity.Identity `json:"server"`
	PaneID string                   `json:"pane_id"`
	Child  processidentity.Identity `json:"child"`
}

type Event struct {
	Schema         string                   `json:"schema"`
	Intent         Intent                   `json:"intent"`
	Sequence       int                      `json:"sequence"`
	PreviousDigest string                   `json:"previous_digest"`
	State          State                    `json:"state"`
	Binding        Binding                  `json:"binding"`
	Provider       processidentity.Identity `json:"provider"`
	Verification   seatprofile.Verification `json:"verification"`
	RecordedAt     time.Time                `json:"recorded_at"`
	Authority      string                   `json:"authority"`
}

type Store struct {
	root     *os.Root
	identity os.FileInfo
	path     string
	mu       sync.Mutex
	// Tests inject interruption at write/sync/link boundaries; a post-link error
	// is ambiguous to the caller and must be reconciled by reading the journal.
	fault func(string) error
}

func NewStore(path string) (*Store, error) {
	if err := seatprofile.ValidatePrivateDirectory(path); err != nil {
		return nil, errors.New("activation.root_unsafe")
	}
	root, err := os.OpenRoot(path)
	if err != nil {
		return nil, errors.New("activation.root_unavailable")
	}
	identity, err := root.Stat(".")
	if err != nil {
		root.Close()
		return nil, errors.New("activation.root_unavailable")
	}
	return &Store{root: root, identity: identity, path: path}, nil
}

func (s *Store) Close() error { return s.root.Close() }

func (s *Store) PutSpec(id string, data []byte) error {
	if !identifier.MatchString(id) || len(data) > 1024*1024 {
		return errors.New("activation.spec_invalid")
	}
	unlock, err := s.lock()
	if err != nil {
		return err
	}
	defer unlock()
	name := id + ".spec"
	if _, err := s.root.Lstat(name); err == nil {
		file, err := s.root.OpenFile(name, os.O_RDONLY|unix.O_NOFOLLOW, 0)
		if err != nil {
			return errors.New("activation.spec_unsafe")
		}
		defer file.Close()
		info, err := file.Stat()
		if err != nil || !privateFile(info) {
			return errors.New("activation.spec_unsafe")
		}
		existing, err := io.ReadAll(io.LimitReader(file, 1024*1024+1))
		if err != nil || !bytes.Equal(existing, data) {
			return errors.New("activation.spec_conflict")
		}
		return nil
	} else if !errors.Is(err, os.ErrNotExist) {
		return errors.New("activation.spec_unsafe")
	}
	return s.write(name, data)
}

func Nonce() (string, string, error) {
	var value [32]byte
	if _, err := rand.Read(value[:]); err != nil {
		return "", "", errors.New("activation.nonce_unavailable")
	}
	nonce := hex.EncodeToString(value[:])
	return nonce, hash([]byte(nonce)), nil
}

func (s *Store) Begin(intent Intent, now time.Time) (Event, error) {
	if !identifier.MatchString(intent.ID) || !digestPattern.MatchString(intent.SpecDigest) || !digestPattern.MatchString(intent.ProfileDigest) || !releasePattern.MatchString(intent.RuntimeReleaseSHA) || !digestPattern.MatchString(intent.NonceHash) || intent.Target == "" || intent.WorkspaceIdentity == "" || strings.ContainsAny(intent.Target+intent.WorkspaceIdentity, "\x00\r\n") || now.IsZero() || !intent.ExpiresAt.After(now) || intent.ExpiresAt.Sub(now) > 5*time.Minute {
		return Event{}, errors.New("activation.intent_invalid")
	}
	unlock, err := s.lock()
	if err != nil {
		return Event{}, err
	}
	defer unlock()
	latest, err := s.all()
	if err != nil {
		return Event{}, err
	}
	for _, existing := range latest {
		if existing.Intent.ID == intent.ID {
			if existing.Intent != intent {
				return Event{}, errors.New("activation.intent_conflict")
			}
			return existing, nil
		}
		if existing.Intent.Target == intent.Target || existing.Intent.WorkspaceIdentity == intent.WorkspaceIdentity || existing.Intent.NonceHash == intent.NonceHash {
			return Event{}, errors.New("activation.target_or_workspace_reserved")
		}
	}
	event := Event{Schema: "zeo.terminal-activation-event/v1", Intent: intent, State: Intended, RecordedAt: now.UTC(), Authority: "NONE"}
	return event, s.append(event)
}

func (s *Store) Status(id string) (Event, error) {
	unlock, err := s.lock()
	if err != nil {
		return Event{}, err
	}
	defer unlock()
	return s.current(id)
}

func (s *Store) Advance(id string, expected, next State, binding Binding, now time.Time) (Event, error) {
	unlock, err := s.lock()
	if err != nil {
		return Event{}, err
	}
	defer unlock()
	current, err := s.current(id)
	if err != nil {
		return Event{}, err
	}
	if current.State != expected || !allowed(expected, next) || next == Activated || next == ProviderStarted || now.Before(current.RecordedAt) {
		return Event{}, errors.New("activation.transition_refused")
	}
	if (next == Reserved || next == ChildStarted || next == ProviderStarted) && !current.Intent.ExpiresAt.After(now) {
		return Event{}, errors.New("activation.intent_expired")
	}
	if next == ChildStarted {
		if !validBinding(binding) {
			return Event{}, errors.New("activation.child_binding_invalid")
		}
	} else if binding != current.Binding {
		return Event{}, errors.New("activation.binding_changed")
	}
	return s.next(current, next, binding, now)
}

// Redeem requires the authenticated socket peer supplied by the API layer and
// the exact live target re-observed by the controller. Neither comes from JSON.
// A successful redemption is never replayed, even for the same process: a lost
// acknowledgement requires reconciliation and cannot authorize a second exec.
func (s *Store) Redeem(id, nonce, profileDigest string, peer processidentity.Identity, live Binding, now time.Time, proof seatprofile.Verification) (Event, error) {
	unlock, err := s.lock()
	if err != nil {
		return Event{}, err
	}
	defer unlock()
	current, err := s.current(id)
	if err != nil {
		return Event{}, err
	}
	if current.State != ChildStarted || !current.Intent.ExpiresAt.After(now) || now.Before(current.RecordedAt) || subtle.ConstantTimeCompare([]byte(hash([]byte(nonce))), []byte(current.Intent.NonceHash)) != 1 || profileDigest != current.Intent.ProfileDigest || peer != current.Binding.Child || live != current.Binding || !validBinding(live) {
		return Event{}, errors.New("activation.redemption_refused")
	}
	if !validVerification(proof, profileDigest, now) {
		return Event{}, errors.New("activation.verification_refused")
	}
	data, _ := json.Marshal(current)
	event := current
	event.Sequence++
	event.PreviousDigest = hash(data)
	event.State = Activated
	event.Verification = proof
	event.RecordedAt = now.UTC()
	return event, s.append(event)
}

func (s *Store) RecordProvider(id, expectedExecutable string, observed processidentity.Identity, now time.Time) (Event, error) {
	unlock, err := s.lock()
	if err != nil {
		return Event{}, err
	}
	defer unlock()
	current, err := s.current(id)
	if err != nil {
		return Event{}, err
	}
	expected := current.Binding.Child
	expected.Executable = expectedExecutable
	if current.State != Activated || observed != expected || processidentity.Verify(observed) != nil || now.Before(current.RecordedAt) {
		return Event{}, errors.New("activation.provider_identity_refused")
	}
```

