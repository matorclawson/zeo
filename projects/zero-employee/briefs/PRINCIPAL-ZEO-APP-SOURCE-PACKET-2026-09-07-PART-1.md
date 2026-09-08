## PR 90 exact-source packet — part 1 of 3

Created 2026-09-07. Historical merged baseline `91da4f8401501b47197769e7177ce7bbbbd1b674`; identical tree to reviewed head `f5a6b077561507de8aa1d064c25d946764d8da76`. These bytes are supplied for inspection, not endorsed as defect-free. Postmerge adversarial tests have now confirmed two defects in this baseline: expired admissions poison the roster, and promoted `bytes.Buffer.ReadFrom` bypasses the output cap. The follow-up patch and RED/GREEN evidence will be supplied separately. Configured admission does not validate organizational authority.

### `internal/consoleview/view.go`

SHA-256: `4d422bf09651de6831465ea3a52443fd895e02f8919d5dbd03d00476fe330916`. Complete file at merge.

```go
// Package consoleview exposes explicitly admitted, read-only tmux snapshots.
// It never launches actors, sends input, changes geometry, or attaches a tmux
// client. Admissions are local Operator configuration, not seat authority.
package consoleview

import (
	"bytes"
	"context"
	"crypto/rand"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"sort"
	"strconv"
	"strings"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
)

const MaxSnapshot = 256 << 10

var idPattern = regexp.MustCompile(`^view_[0-9a-f]{32}$`)
var panePattern = regexp.MustCompile(`^%[0-9]+$`)

type Admission struct {
	ID           string                   `json:"id"`
	Organization string                   `json:"organization"`
	Project      string                   `json:"project"`
	Seat         string                   `json:"seat"`
	Evidence     string                   `json:"evidence"`
	Entitlement  string                   `json:"entitlement"`
	Tmux         string                   `json:"tmux"`
	Socket       string                   `json:"socket"`
	Pane         string                   `json:"pane"`
	Server       processidentity.Identity `json:"server"`
	Process      processidentity.Identity `json:"process"`
	ExpiresAt    time.Time                `json:"expires_at"`
}

type Row struct {
	ID           string    `json:"id"`
	Organization string    `json:"organization"`
	Project      string    `json:"project"`
	Seat         string    `json:"seat"`
	ExpiresAt    time.Time `json:"expires_at"`
	Access       string    `json:"access"`
}

type Snapshot struct {
	ID         string    `json:"id"`
	ObservedAt time.Time `json:"observed_at"`
	Columns    int       `json:"columns"`
	Rows       int       `json:"rows"`
	CursorX    int       `json:"cursor_x"`
	CursorY    int       `json:"cursor_y"`
	Screen     []byte    `json:"screen"`
}

type Store struct{ Root string }

func (s Store) dir() string { return filepath.Join(s.Root, "console-view") }

func (a Admission) validate() error {
	if !idPattern.MatchString(a.ID) || !panePattern.MatchString(a.Pane) || !filepath.IsAbs(a.Socket) || !filepath.IsAbs(a.Tmux) || a.ExpiresAt.IsZero() || a.Server.PID < 1 || a.Process.PID < 1 {
		return errors.New("console.invalid_admission")
	}
	for _, value := range []string{a.Organization, a.Project, a.Seat, a.Evidence, a.Entitlement} {
		if strings.TrimSpace(value) == "" || len(value) > 1024 || strings.ContainsAny(value, "\x00\r\n") {
			return errors.New("console.invalid_admission")
		}
	}
	return nil
}

// Admit captures kernel process births before writing an immutable mapping.
// The caller must already have independently established data entitlement.
func (s Store) Admit(ctx context.Context, a Admission) (Admission, error) {
	if !filepath.IsAbs(s.Root) || !a.ExpiresAt.After(time.Now()) || a.ExpiresAt.After(time.Now().Add(24*time.Hour)) {
		return Admission{}, errors.New("console.invalid_expiry_or_root")
	}
	canonicalRoot, err := filepath.EvalSymlinks(s.Root)
	if err != nil || canonicalRoot != s.Root {
		return Admission{}, errors.New("console.canonical_existing_root_required")
	}
	key := make([]byte, 16)
	if _, err := rand.Read(key); err != nil {
		return Admission{}, err
	}
	a.ID = "view_" + hex.EncodeToString(key)
	if !filepath.IsAbs(a.Tmux) || !filepath.IsAbs(a.Socket) || !panePattern.MatchString(a.Pane) {
		return Admission{}, errors.New("console.invalid_target")
	}
	current, err := inspect(ctx, a)
	if err != nil {
		return Admission{}, err
	}
	a.Server, a.Process = current.server, current.process
	if err := a.validate(); err != nil {
		return Admission{}, err
	}
	if err := os.MkdirAll(s.dir(), 0o700); err != nil {
		return Admission{}, err
	}
	if err := privateDir(s.dir()); err != nil {
		return Admission{}, err
	}
	data, err := json.Marshal(a)
	if err != nil {
		return Admission{}, err
	}
	file, err := os.OpenFile(filepath.Join(s.dir(), a.ID+".json"), os.O_WRONLY|os.O_CREATE|os.O_EXCL, 0o600)
	if err != nil {
		return Admission{}, err
	}
	_, writeErr := file.Write(data)
	syncErr := file.Sync()
	closeErr := file.Close()
	return a, errors.Join(writeErr, syncErr, closeErr)
}

func privateDir(path string) error {
	info, err := os.Lstat(path)
	if err != nil || !info.IsDir() || info.Mode().Perm()&0o077 != 0 {
		return errors.New("console.unsafe_store")
	}
	return nil
}

func (s Store) Load(id string) (Admission, error) {
	if !idPattern.MatchString(id) {
		return Admission{}, errors.New("console.invalid_id")
	}
	if err := privateDir(s.dir()); err != nil {
		return Admission{}, err
	}
	data, err := seatprofile.ReadPrivateDocument(filepath.Join(s.dir(), id+".json"))
	if err != nil {
		return Admission{}, errors.New("console.admission_unavailable")
	}
	var a Admission
	d := json.NewDecoder(bytes.NewReader(data))
	d.DisallowUnknownFields()
	if d.Decode(&a) != nil || d.Decode(new(any)) != io.EOF || a.ID != id || a.validate() != nil {
		return Admission{}, errors.New("console.invalid_admission")
	}
	if !time.Now().Before(a.ExpiresAt) {
		return Admission{}, errors.New("console.admission_expired")
	}
	return a, nil
}

func (s Store) List() ([]Row, error) {
	rows := []Row{}
	entries, err := os.ReadDir(s.dir())
	if errors.Is(err, os.ErrNotExist) {
		return rows, nil
	}
	if err != nil || privateDir(s.dir()) != nil {
		return nil, errors.New("console.unsafe_store")
	}
	for _, entry := range entries {
		if !strings.HasSuffix(entry.Name(), ".json") {
			continue
		}
		a, err := s.Load(strings.TrimSuffix(entry.Name(), ".json"))
		if err != nil {
			return nil, err // A corrupt or expired admission is never silently omitted.
		}
		rows = append(rows, Row{a.ID, a.Organization, a.Project, a.Seat, a.ExpiresAt, "READ_ONLY_SNAPSHOT"})
	}
	sort.Slice(rows, func(i, j int) bool { return rows[i].ID < rows[j].ID })
	return rows, nil
}

type observation struct {
	server, process processidentity.Identity
	columns, rows   int
	x, y            int
}

func inspect(ctx context.Context, a Admission) (observation, error) {
	data, err := command(ctx, a, "display-message", "-p", "-t", a.Pane, "#{pid}|#{pane_id}|#{pane_pid}|#{pane_dead}|#{pane_width}|#{pane_height}|#{cursor_x}|#{cursor_y}")
	if err != nil {
		return observation{}, err
	}
	fields := strings.Split(strings.TrimSpace(string(data)), "|")
	if len(fields) != 8 || fields[1] != a.Pane || fields[3] != "0" {
		return observation{}, errors.New("console.pane_unavailable")
	}
	values := make([]int, 8)
	for _, i := range []int{0, 2, 4, 5, 6, 7} {
		values[i], err = strconv.Atoi(fields[i])
		if err != nil || values[i] < 0 {
			return observation{}, errors.New("console.geometry_invalid")
		}
	}
	if values[4] < 1 || values[5] < 1 || values[4] > 1000 || values[5] > 500 || values[6] >= values[4] || values[7] >= values[5] {
		return observation{}, errors.New("console.geometry_invalid")
	}
	server, err := processidentity.Observe(values[0])
	if err != nil {
		return observation{}, errors.New("console.server_unavailable")
	}
	process, err := processidentity.Observe(values[2])
	if err != nil || server.UID != uint32(os.Getuid()) || process.UID != server.UID {
		return observation{}, errors.New("console.process_unavailable")
	}
	return observation{server, process, values[4], values[5], values[6], values[7]}, nil
}

func (s Store) Capture(ctx context.Context, id string) (Snapshot, error) {
	a, err := s.Load(id)
	if err != nil {
		return Snapshot{}, err
	}
	before, err := inspect(ctx, a)
	if err != nil || before.server != a.Server || before.process != a.Process {
		return Snapshot{}, errors.New("console.endpoint_changed")
	}
	// Screen only: no global pane enumeration, no user buffer, and no control-mode
	// subscription to sibling panes. -e retains SGR, not arbitrary OSC content.
	data, err := command(ctx, a, "capture-pane", "-p", "-e", "-N", "-t", a.Pane)
	if err != nil {
		return Snapshot{}, err
	}
	after, err := inspect(ctx, a)
	if err != nil || after.server != a.Server || after.process != a.Process {
		return Snapshot{}, errors.New("console.endpoint_changed")
	}
	if after.columns != before.columns || after.rows != before.rows {
		return Snapshot{}, errors.New("console.geometry_changed")
	}
	// Revalidate withdrawal/expiry after subprocess work, before returning content.
	confirmed, err := s.Load(id)
	if err != nil || confirmed != a {
		return Snapshot{}, errors.New("console.admission_changed")
	}
	return Snapshot{id, time.Now().UTC(), after.columns, after.rows, after.x, after.y, data}, nil
}

type limitedBuffer struct{ bytes.Buffer }

func (b *limitedBuffer) Write(p []byte) (int, error) {
	if b.Len()+len(p) > MaxSnapshot {
		return 0, errors.New("console.output_limit")
	}
	return b.Buffer.Write(p)
}

func command(ctx context.Context, a Admission, args ...string) ([]byte, error) {
	ctx, cancel := context.WithTimeout(ctx, 2*time.Second)
	defer cancel()
	cmd := exec.CommandContext(ctx, a.Tmux, append([]string{"-N", "-S", a.Socket}, args...)...)
	cmd.Env = []string{"PATH=/usr/bin:/bin", "LC_ALL=C.UTF-8"}
	var output limitedBuffer
	cmd.Stdout = &output
	// Never reflect raw process errors or pane content through diagnostics.
	if err := cmd.Run(); err != nil {
		return nil, fmt.Errorf("console.capture_unavailable")
	}
	return output.Bytes(), nil
}

```

### `internal/service/console_view.go`

SHA-256: `f1fc4ce738b5d14344ce26332a745c4e2bcceb7dd19b0d5bacb50e5df2331ee7`. Complete file at merge.

```go
package service

import (
	"context"
	"github.com/zeroemployeeorg/zero-employee/internal/consoleview"
)

func (c *Coordinator) handleConsoleView(ctx context.Context, request RequestEnvelope) ResponseEnvelope {
	var params struct {
		ID string `json:"id"`
	}
	if err := strictTerminalRequest(request.Params, &params); err != nil {
		return responseError("console.invalid_request", err)
	}
	s := consoleview.Store{Root: c.RuntimeRoot}
	switch request.Method {
	case "console.list":
		if params.ID != "" {
			return ResponseEnvelope{Error: &ErrorEnvelope{Code: "console.invalid_request", Message: "An ID is not accepted for list."}}
		}
		rows, err := s.List()
		if err != nil {
			return responseError("console.unavailable", err)
		}
		return ResponseEnvelope{Result: rows}
	case "console.snapshot":
		snapshot, err := s.Capture(ctx, params.ID)
		if err != nil {
			return responseError("console.unavailable", err)
		}
		return ResponseEnvelope{Result: snapshot}
	default:
		return ResponseEnvelope{Error: &ErrorEnvelope{Code: "console.read_only", Message: "Only admitted read-only snapshots are available."}}
	}
}

```

### `cmd/zeo/console_view.go`

SHA-256: `e1965172ed658a64c79dad6df557db559ce9a6947a1bd245f2d469c776e9d331`. Complete file at merge.

```go
package main

import (
	"context"
	"errors"
	"flag"
	"github.com/zeroemployeeorg/zero-employee/internal/consoleview"
	"time"
)

func consoleViewCommand(args []string) error {
	if len(args) == 0 || args[0] != "admit" {
		return errors.New("usage: zeo console-view admit --runtime-root PATH --tmux PATH --socket PATH --pane %ID --organization ID --project ID --seat LABEL --evidence REFERENCE --entitlement REFERENCE --expires RFC3339")
	}
	f := flag.NewFlagSet("console-view admit", flag.ContinueOnError)
	var a consoleview.Admission
	root := f.String("runtime-root", "", "exact runtime root")
	f.StringVar(&a.Tmux, "tmux", "", "absolute tmux executable")
	f.StringVar(&a.Socket, "socket", "", "exact existing server socket")
	f.StringVar(&a.Pane, "pane", "", "exact existing pane ID")
	f.StringVar(&a.Organization, "organization", "", "admitted organization")
	f.StringVar(&a.Project, "project", "", "admitted project")
	f.StringVar(&a.Seat, "seat", "", "display label; not seat authority")
	f.StringVar(&a.Evidence, "evidence", "", "independent evidence of endpoint organization")
	f.StringVar(&a.Entitlement, "entitlement", "", "existing operator data entitlement reference")
	expires := f.String("expires", "", "expiry RFC3339, at most 24 hours")
	if err := f.Parse(args[1:]); err != nil {
		return err
	}
	if f.NArg() != 0 {
		return errors.New("console.unexpected_arguments")
	}
	var err error
	a.ExpiresAt, err = time.Parse(time.RFC3339, *expires)
	if err != nil {
		return errors.New("console.invalid_expiry")
	}
	a, err = (consoleview.Store{Root: *root}).Admit(context.Background(), a)
	if err != nil {
		return err
	}
	return writeBufferedJSON(a)
}

```

### `internal/consoleview/view_test.go`

SHA-256: `1e827dce1c55075de7d5d44be06919bbe600c4ef7f9a1770a80aef6090c3cd29`. Complete file at merge.

```go
package consoleview

import (
	"context"
	"encoding/json"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"testing"
	"time"
)

func TestEmptyAndUnknownAreClosed(t *testing.T) {
	s := Store{Root: t.TempDir()}
	rows, err := s.List()
	if err != nil || rows == nil || len(rows) != 0 {
		t.Fatalf("empty roster: %v %v", rows, err)
	}
	for _, id := range []string{"", "../../secret", "view_00000000000000000000000000000000"} {
		if _, err := s.Capture(context.Background(), id); err == nil {
			t.Fatal("unmapped capture admitted")
		}
	}
	var output limitedBuffer
	if _, err := output.Write(make([]byte, MaxSnapshot+1)); err == nil || output.Len() != 0 {
		t.Fatal("unbounded output")
	}
}

func TestLivePaneSnapshots(t *testing.T) {
	if os.Getenv("ZEO_RUN_CONSOLE_VIEW_TEST") != "1" {
		t.Skip("isolated real tmux fixture requires ZEO_RUN_CONSOLE_VIEW_TEST=1")
	}
	tmux, err := exec.LookPath("tmux")
	if err != nil {
		t.Fatal(err)
	}
	short, err := os.MkdirTemp("/tmp", "zeo-view-")
	if err != nil {
		t.Fatal(err)
	}
	root, err := filepath.EvalSymlinks(short)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { os.RemoveAll(root) })
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	socket := filepath.Join(root, "fixture.sock")
	run := func(args ...string) string {
		t.Helper()
		data, err := exec.CommandContext(ctx, tmux, append([]string{"-S", socket, "-f", "/dev/null"}, args...)...).CombinedOutput()
		if err != nil {
			t.Fatalf("fixture tmux: %v %s", err, data)
		}
		return strings.TrimSpace(string(data))
	}
	// Only test-owned processes on a dedicated server. No provider invocation.
	pane := run("new-session", "-d", "-s", "fixture", "-x", "90", "-y", "30", "-P", "-F", "#{pane_id}", "/bin/sh", "-c", "printf '\033[32mADMITTED-CANARY λ\033[0m\\n'; exec /bin/sleep 120")
	server := run("display-message", "-p", "#{pid}:#{start_time}")
	t.Cleanup(func() {
		current, err := exec.Command(tmux, "-S", socket, "display-message", "-p", "#{pid}:#{start_time}").Output()
		if err == nil && strings.TrimSpace(string(current)) == server {
			_ = exec.Command(tmux, "-S", socket, "kill-server").Run()
		}
	})
	run("split-window", "-d", "-t", pane, "/bin/sh", "-c", "printf 'UNMAPPED-SECRET\\n'; exec /bin/sleep 120")
	time.Sleep(100 * time.Millisecond)
	s := Store{Root: root}
	a, err := s.Admit(ctx, Admission{Organization: "synthetic-org", Project: "synthetic-project", Seat: "fixture-seat", Evidence: "test-created pane", Entitlement: "test-owned data", Tmux: tmux, Socket: socket, Pane: pane, ExpiresAt: time.Now().UTC().Add(time.Hour)})
	if err != nil {
		t.Fatal(err)
	}
	rows, err := s.List()
	if err != nil || len(rows) != 1 {
		t.Fatalf("roster: %v %v", rows, err)
	}
	start := time.Now()
	for i := 0; i < 10; i++ {
		// A new Store models disconnect/reopen and runtime reconstruction: only
		// immutable admission survives. There is no attachment or write lease.
		snapshot, err := (Store{Root: root}).Capture(ctx, a.ID)
		if err != nil {
			t.Fatal(err)
		}
		if !strings.Contains(string(snapshot.Screen), "ADMITTED-CANARY") || strings.Contains(string(snapshot.Screen), "UNMAPPED-SECRET") {
			t.Fatal("pane scope violated")
		}
		if snapshot.Columns != 90 || snapshot.Rows < 1 || snapshot.ID != a.ID {
			t.Fatal("incorrect snapshot identity/geometry")
		}
	}
	t.Logf("10 fresh captures: %s; mean %s", time.Since(start), time.Since(start)/10)
	if clients := run("list-clients", "-F", "#{client_name}"); clients != "" {
		t.Fatal("snapshot created an attached client")
	}
	if err := processStillSame(a, ctx); err != nil {
		t.Fatal(err)
	}
	// Same pane ID, replacement process: old admission must not show successor.
	run("respawn-pane", "-k", "-t", pane, "/bin/sleep", "120")
	if _, err := s.Capture(ctx, a.ID); err == nil {
		t.Fatal("replacement inherited old view")
	}
	// Revocation and expiry stop content delivery without terminating actors.
	path := filepath.Join(s.dir(), a.ID+".json")
	a.ExpiresAt = time.Now().Add(-time.Second)
	data, _ := json.Marshal(a)
	if err := os.WriteFile(path, data, 0o600); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Load(a.ID); err == nil {
		t.Fatal("expired admission loaded")
	}
	if err := os.Remove(path); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Capture(ctx, a.ID); err == nil {
		t.Fatal("withdrawn admission captured")
	}
	if run("display-message", "-p", "-t", pane, "#{pane_dead}") != "0" {
		t.Fatal("view close stopped fixture")
	}
}

func processStillSame(a Admission, ctx context.Context) error {
	o, err := inspect(ctx, a)
	if err != nil {
		return err
	}
	if o.server != a.Server || o.process != a.Process {
		return os.ErrInvalid
	}
	return nil
}

```

### `internal/service/console_view_test.go`

SHA-256: `a1bc2b068d70a7120ca4ca54eff885654a1901b15d43b8ebbcb7bf1f9d3d657c`. Complete file at merge.

```go
package service

import (
	"context"
	"encoding/json"
	"os"
	"testing"
	"time"
)

func TestConsoleSocketHasNoWriteCapability(t *testing.T) {
	root, err := os.MkdirTemp("/tmp", "zeo-console-api-")
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = os.RemoveAll(root) })
	c := &Coordinator{RuntimeRoot: root}
	s := NewAPIServer(root, c.handle)
	if err := s.Listen(); err != nil {
		t.Fatal(err)
	}
	ctx, cancel := context.WithCancel(context.Background())
	done := make(chan error, 1)
	go func() { done <- s.Serve(ctx) }()
	t.Cleanup(func() { cancel(); s.Close(); <-done })
	call := func(method, params string) ResponseEnvelope {
		t.Helper()
		bounded, stop := context.WithTimeout(ctx, time.Second)
		defer stop()
		r, err := Call(bounded, s.SocketPath(), RequestEnvelope{APIVersion: 1, RequestID: "test", Method: method, Params: json.RawMessage(params)})
		if err != nil {
			t.Fatal(err)
		}
		return r
	}
	r := call("console.list", "{}")
	if r.Error != nil {
		t.Fatal(r.Error)
	}
	data, _ := json.Marshal(r.Result)
	if string(data) != "[]" {
		t.Fatalf("empty roster must be real empty array: %s", data)
	}
	for _, method := range []string{"console.input", "console.resize", "console.launch", "console.lease", "console.stop"} {
		if r := call(method, "{}"); r.Error == nil || r.Error.Code != "console.read_only" {
			t.Fatalf("effect route admitted: %s %+v", method, r)
		}
	}
	for _, params := range []string{`{"id":"../../secret"}`, `{"id":"view_00000000000000000000000000000000"}`, `{"command":"echo bad"}`} {
		if r := call("console.snapshot", params); r.Error == nil {
			t.Fatal("invalid snapshot admitted")
		}
	}
}

```

### `internal/processidentity/identity.go`

SHA-256: `5b952fb7cfb331855327102eba4082e54af3bcad2483d95d1ec1cc5a25cb810c`. Complete file at merge.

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

### `internal/processidentity/identity_darwin.go`

SHA-256: `b89cbd4b78b1312ad5c9d60cc9e2e3b0f3815452b2ba1b5e64f7433e0d50c92a`. Complete file at merge.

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

### `internal/seatprofile/profile.go`

SHA-256: `1aa0160cbde4083951717597cbe7a1d2bcd5f87da4a2354d4542d572d6b39b51`. Complete file at merge.

```go
// Package seatprofile verifies host-owned credential references and constructs
// process-local Git identity. Authentication evidence grants no actor authority.
package seatprofile

import (
	"bytes"
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"io"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"sort"
	"strconv"
	"strings"
	"syscall"
	"time"
)

const Schema = "zeo.seat-profile/v1"

// ValidatePrivateDirectory is shared by host activation stores. It never creates
// or chmods an existing directory to make a failed ownership check pass.
func ValidatePrivateDirectory(path string) error {
	return validatePath(path, true, true, false)
}

var digestPattern = regexp.MustCompile(`^[0-9a-f]{64}$`)
var namePattern = regexp.MustCompile(`^[a-zA-Z0-9][a-zA-Z0-9_-]{0,63}$`)

// FileReference contains host-local paths only. Never serialize a Profile into
// corpus documents, prompts, verification receipts or diagnostic errors.
type FileReference struct {
	Path   string `json:"path"`
	SHA256 string `json:"sha256"`
}

type Profile struct {
	Schema        string          `json:"schema"`
	ID            string          `json:"id"`
	Seat          string          `json:"seat"`
	Enabled       bool            `json:"enabled"`
	Account       string          `json:"account"`
	AccountID     int64           `json:"account_id"`
	Home          string          `json:"home"`
	GHDirectory   string          `json:"gh_directory"`
	GHFiles       []FileReference `json:"gh_files"`
	GH            FileReference   `json:"gh"`
	Git           FileReference   `json:"git"`
	SSH           FileReference   `json:"ssh"`
	SSHKey        FileReference   `json:"ssh_key"`
	KnownHosts    FileReference   `json:"known_hosts"`
	SSHRemoteHost string          `json:"ssh_remote_host"`
	AuthorName    string          `json:"author_name"`
	AuthorEmail   string          `json:"author_email"`
	MaximumAge    int64           `json:"maximum_age_seconds"`
}

type Loaded struct {
	Profile Profile
	Digest  string
}

// Load returns only bounded error codes, never paths, file contents or subprocess
// output. Digests pin executable and provider-owned configuration bytes at use.
func Load(path string) (Loaded, error) {
	data, err := privateRead(path, true, false)
	if err != nil {
		return Loaded{}, errors.New("seatprofile.manifest_unsafe")
	}
	var p Profile
	decoder := json.NewDecoder(bytes.NewReader(data))
	decoder.DisallowUnknownFields()
	if err := decoder.Decode(&p); err != nil {
		return Loaded{}, errors.New("seatprofile.manifest_invalid")
	}
	if err := decoder.Decode(new(any)); err != io.EOF {
		return Loaded{}, errors.New("seatprofile.manifest_invalid")
	}
	if err := p.Validate(); err != nil {
		return Loaded{}, err
	}
	return Loaded{Profile: p, Digest: digest(data)}, nil
}

func (p Profile) Validate() error {
	if p.Schema != Schema || !namePattern.MatchString(p.ID) || !namePattern.MatchString(p.Seat) {
		return errors.New("seatprofile.identity_invalid")
	}
	if !p.Enabled {
		return errors.New("seatprofile.disabled")
	}
	if !namePattern.MatchString(p.Account) || p.AccountID < 1 || p.MaximumAge < 1 || p.MaximumAge > 300 || !singleLine(p.AuthorName) || !singleLine(p.AuthorEmail) || !strings.Contains(p.AuthorEmail, "@") || !namePattern.MatchString(p.SSHRemoteHost) {
		return errors.New("seatprofile.policy_invalid")
	}
	// The canonical GitHub hostname contains dots; SSHRemoteHost is an optional
	// host alias used in existing Git remotes, not a network destination.
	if err := validatePath(p.Home, true, false, false); err != nil {
		return errors.New("seatprofile.home_unsafe")
	}
	if err := validatePath(p.GHDirectory, true, true, false); err != nil {
		return errors.New("seatprofile.provider_store_unsafe")
	}
	if len(p.GHFiles) != 2 {
		return errors.New("seatprofile.provider_store_unpinned")
	}
	wanted := map[string]bool{"hosts.yml": true, "config.yml": true}
	for _, ref := range p.GHFiles {
		if filepath.Dir(ref.Path) != p.GHDirectory || !wanted[filepath.Base(ref.Path)] {
			return errors.New("seatprofile.provider_store_unpinned")
		}
		delete(wanted, filepath.Base(ref.Path))
		if err := checkReference(ref, true, false); err != nil {
			return errors.New("seatprofile.provider_store_changed")
		}
	}
	for _, ref := range []FileReference{p.GH, p.Git, p.SSH} {
		if err := checkReference(ref, false, true); err != nil {
			return errors.New("seatprofile.executable_changed")
		}
	}
	if err := checkReference(p.SSHKey, true, false); err != nil {
		return errors.New("seatprofile.ssh_key_changed")
	}
	if err := checkReference(p.KnownHosts, false, false); err != nil {
		return errors.New("seatprofile.known_hosts_changed")
	}
	for _, path := range []string{p.SSHKey.Path, p.KnownHosts.Path} {
		// OpenSSH expands tokens and parses option values after argv handling.
		// Refuse paths whose interpretation could differ from the pinned file.
		if strings.ContainsAny(path, "%$\"'\\ \t\r\n") {
			return errors.New("seatprofile.ssh_path_syntax_unsupported")
		}
	}
	return nil
}

func (p Profile) Environment() []string {
	// Deliberately do not copy os.Environ: tokens, askpass, SSH agents, dynamic
	// loaders, shell startup files and GIT_CONFIG_* cannot cross this boundary.
	values := map[string]string{
		"HOME": p.Home, "PATH": "/usr/bin:/bin", "LANG": "en_US.UTF-8",
		"GH_CONFIG_DIR": p.GHDirectory, "GH_HOST": "github.com", "GH_PROMPT_DISABLED": "1",
		"GIT_CONFIG_NOSYSTEM": "1", "GIT_CONFIG_SYSTEM": "/dev/null", "GIT_CONFIG_GLOBAL": "/dev/null",
		"GIT_TERMINAL_PROMPT": "0", "GIT_SSH_VARIANT": "ssh", "GIT_ALLOW_PROTOCOL": "file:https:ssh",
		"GIT_AUTHOR_NAME": p.AuthorName, "GIT_COMMITTER_NAME": p.AuthorName,
		"GIT_AUTHOR_EMAIL": p.AuthorEmail, "GIT_COMMITTER_EMAIL": p.AuthorEmail,
	}
	values["GIT_SSH_COMMAND"] = shellJoin(append([]string{p.SSH.Path}, p.sshOptions()...))
	pairs := [][2]string{
		{"user.name", p.AuthorName}, {"user.email", p.AuthorEmail},
		{"credential.helper", ""}, {"credential.https://github.com.helper", "!" + shellJoin([]string{p.GH.Path, "auth", "git-credential"})},
		{"credential.interactive", "false"}, {"http.extraHeader", ""},
		{"http.followRedirects", "false"}, {"http.sslVerify", "true"},
		{"core.fsmonitor", "false"},
	}
	values["GIT_CONFIG_COUNT"] = strconv.Itoa(len(pairs))
	for n, pair := range pairs {
		values["GIT_CONFIG_KEY_"+strconv.Itoa(n)] = pair[0]
		values["GIT_CONFIG_VALUE_"+strconv.Itoa(n)] = pair[1]
	}
	keys := make([]string, 0, len(values))
	for key := range values {
		keys = append(keys, key)
	}
	sort.Strings(keys)
	env := make([]string, 0, len(keys))
	for _, key := range keys {
		env = append(env, key+"="+values[key])
	}
	return env
}

func (p Profile) sshOptions() []string {
	return []string{"-F", "/dev/null", "-i", p.SSHKey.Path,
		"-o", "HostName=github.com", "-o", "User=git", "-o", "IdentitiesOnly=yes",
		"-o", "IdentityAgent=none", "-o", "BatchMode=yes", "-o", "ConnectTimeout=10",
		"-o", "IgnoreUnknown=UseKeychain", "-o", "UseKeychain=yes",
		"-o", "StrictHostKeyChecking=yes", "-o", "UserKnownHostsFile=" + p.KnownHosts.Path,
		"-o", "GlobalKnownHostsFile=/dev/null"}
}

type Result struct {
	Stdout []byte
	Stderr []byte
	Code   int
}

type Runner interface {
	Run(context.Context, string, []string, []string, string) Result
}

type ExecRunner struct{}

func (ExecRunner) Run(ctx context.Context, path string, args, env []string, cwd string) Result {
	command := exec.CommandContext(ctx, path, args...)
	command.Env, command.Dir = env, cwd
	var stdout, stderr bytes.Buffer
	command.Stdout, command.Stderr = &stdout, &stderr
	err := command.Run()
	code := 0
	if err != nil {
		code = -1
		var exit *exec.ExitError
		if errors.As(err, &exit) {
			code = exit.ExitCode()
		}
	}
	return Result{Stdout: stdout.Bytes(), Stderr: stderr.Bytes(), Code: code}
}

type Verification struct {
	Schema        string    `json:"schema"`
	ProfileID     string    `json:"profile_id"`
	ProfileDigest string    `json:"profile_digest"`
	Seat          string    `json:"seat"`
	Account       string    `json:"account"`
	AccountID     int64     `json:"account_id"`
	ObservedAt    time.Time `json:"observed_at"`
	ExpiresAt     time.Time `json:"expires_at"`
	API           string    `json:"api"`
	SSH           string    `json:"ssh"`
	HTTPS         string    `json:"https"`
	Authorship    string    `json:"authorship"`
	Authority     string    `json:"authority"`
}

func (l Loaded) Verify(ctx context.Context, runner Runner, now time.Time) (Verification, error) {
	p := l.Profile
	if err := p.Validate(); err != nil {
		return Verification{}, err
	}
	if runner == nil || now.IsZero() || !digestPattern.MatchString(l.Digest) {
		return Verification{}, errors.New("seatprofile.verifier_invalid")
	}
	env := p.Environment()
	api := runner.Run(ctx, p.GH.Path, []string{"api", "--hostname", "github.com", "user"}, env, p.Home)
	if api.Code != 0 {
		return Verification{}, errors.New("seatprofile.api_unavailable")
	}
	var user struct {
		Login string `json:"login"`
		ID    int64  `json:"id"`
	}
	if json.Unmarshal(api.Stdout, &user) != nil || user.Login != p.Account || user.ID != p.AccountID {
		return Verification{}, errors.New("seatprofile.api_identity_mismatch")
	}
	ssh := runner.Run(ctx, p.SSH.Path, append(p.sshOptions(), "-T", "git@github.com"), env, p.Home)
	greeting := string(ssh.Stdout) + string(ssh.Stderr)
	if ssh.Code != 1 || !strings.Contains(greeting, "Hi "+p.Account+"! You've successfully authenticated, but GitHub does not provide shell access.") {
		return Verification{}, errors.New("seatprofile.ssh_identity_unverified")
	}
	// Detect configuration/executable changes during the observations too.
	if err := p.Validate(); err != nil {
		return Verification{}, err
	}
	return Verification{
		Schema: "zeo.seat-profile-verification/v1", ProfileID: p.ID, ProfileDigest: l.Digest,
		Seat: p.Seat, Account: user.Login, AccountID: user.ID, ObservedAt: now.UTC(),
		ExpiresAt: now.UTC().Add(time.Duration(p.MaximumAge) * time.Second),
		API:       "AUTHENTICATED", SSH: "AUTHENTICATED", HTTPS: "UNVERIFIED",
		Authorship: "CONFIGURED_UNVERIFIED", Authority: "NONE",
	}, nil
}

func checkReference(ref FileReference, private, executable bool) error {
	if !digestPattern.MatchString(ref.SHA256) {
		return errors.New("seatprofile.digest_invalid")
	}
	if err := validatePath(ref.Path, false, private, executable); err != nil {
		return errors.New("seatprofile.reference_unsafe")
	}
	before, err := os.Lstat(ref.Path)
	if err != nil {
		return errors.New("seatprofile.reference_unavailable")
	}
	file, err := os.Open(ref.Path)
	if err != nil {
		return errors.New("seatprofile.reference_unavailable")
	}
	defer file.Close()
	opened, err := file.Stat()
	if err != nil || !os.SameFile(before, opened) {
		return errors.New("seatprofile.reference_changed")
	}
	hasher := sha256.New()
	n, err := io.Copy(hasher, io.LimitReader(file, 1024*1024*1024+1))
	if err != nil || n > 1024*1024*1024 || hex.EncodeToString(hasher.Sum(nil)) != ref.SHA256 {
		return errors.New("seatprofile.reference_changed")
	}
	after, err := os.Lstat(ref.Path)
	if err != nil || !os.SameFile(before, after) || before.Size() != after.Size() || !before.ModTime().Equal(after.ModTime()) || before.Mode() != after.Mode() {
		return errors.New("seatprofile.reference_changed")
	}
	return nil
}

func ValidateExecutable(ref FileReference) error { return checkReference(ref, false, true) }

// ReadPrivateDocument is for host manifests only. Callers must decode a bounded,
// strict schema and must never log these bytes or a decoder's raw error context.
func ReadPrivateDocument(path string) ([]byte, error) {
	data, err := privateRead(path, true, false)
	if err != nil || len(data) > 1024*1024 {
		return nil, errors.New("seatprofile.document_unavailable")
	}
	return data, nil
}

func privateRead(path string, private, executable bool) ([]byte, error) {
	if err := validatePath(path, false, private, executable); err != nil {
		return nil, err
	}
	before, err := os.Lstat(path)
	if err != nil {
		return nil, errors.New("seatprofile.file_unavailable")
	}
	file, err := os.Open(path)
	if err != nil {
		return nil, errors.New("seatprofile.file_unavailable")
	}
	defer file.Close()
	opened, err := file.Stat()
	if err != nil || !os.SameFile(before, opened) {
		return nil, errors.New("seatprofile.file_changed")
	}
	data, err := io.ReadAll(io.LimitReader(file, 256*1024*1024+1))
	if err != nil || len(data) > 256*1024*1024 {
		return nil, errors.New("seatprofile.file_read_failed")
	}
	after, err := os.Lstat(path)
	if err != nil || !os.SameFile(before, after) || before.Size() != after.Size() || !before.ModTime().Equal(after.ModTime()) {
		return nil, errors.New("seatprofile.file_changed")
	}
	return data, nil
}

func validatePath(path string, directory, private, executable bool) error {
	if !filepath.IsAbs(path) || filepath.Clean(path) != path {
		return errors.New("seatprofile.path_invalid")
	}
	for current := path; ; current = filepath.Dir(current) {
		info, err := os.Lstat(current)
		if err != nil || info.Mode()&os.ModeSymlink != 0 {
			return errors.New("seatprofile.path_unsafe")
		}
		stat, ok := info.Sys().(*syscall.Stat_t)
		if !ok || (stat.Uid != 0 && int(stat.Uid) != os.Getuid()) {
			return errors.New("seatprofile.owner_unsafe")
		}
		if info.Mode().Perm()&0o022 != 0 && !(info.IsDir() && info.Mode()&os.ModeSticky != 0 && stat.Uid == 0) {
			return errors.New("seatprofile.permissions_unsafe")
		}
		if current == path {
			if info.IsDir() != directory || (!directory && !info.Mode().IsRegular()) || (private && (int(stat.Uid) != os.Getuid() || info.Mode().Perm()&0o077 != 0)) || (executable && info.Mode().Perm()&0o111 == 0) {
				return errors.New("seatprofile.file_type_or_mode_unsafe")
			}
		} else if !info.IsDir() {
			return errors.New("seatprofile.ancestor_invalid")
		}
		if current == filepath.Dir(current) {
			break
		}
	}
	return nil
}

func singleLine(value string) bool {
	return value != "" && strings.TrimSpace(value) == value && !strings.ContainsFunc(value, func(r rune) bool { return r < 32 || r == 127 })
}

func digest(data []byte) string {
	value := sha256.Sum256(data)
	return hex.EncodeToString(value[:])
}

func shellJoin(args []string) string {
	quoted := make([]string, len(args))
	for n, arg := range args {
		quoted[n] = "'" + strings.ReplaceAll(arg, "'", "'\\''") + "'"
	}
	return strings.Join(quoted, " ")
}

```

