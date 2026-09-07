## Self-contained implementation packet — Part 07/14

Snapshot: `aae7fb06ce0f774e843da521619ed60a3a16caf0`. All source and evidence in this comment are inline; repository access is unnecessary to read them. Source identifiers locate files in the issue-body index. Older comments are historical; the updated issue body defines the current review scope.

### S033 — `cmd/zeo/main.go` — lines 501–666, segment 3/3

Full-file SHA-256: `25891c50c4d7001b13203457589c9d8a1d5b3cef2a4ff4823286890c6a2ab5d9`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
		}
		result, err := migrate.CollectGenerations(migrate.GCOptions{TargetRoot: *target})
		if err != nil {
			return err
		}
		data, err := json.MarshalIndent(result, "", "  ")
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	default:
		return fmt.Errorf("unknown migrate command %q", args[0])
	}
}

func daemon(args []string) error {
	if len(args) == 0 {
		return errors.New("usage: zeo daemon <run|install|start|stop|status>")
	}
	action := args[0]
	flags := flag.NewFlagSet("daemon "+action, flag.ContinueOnError)
	root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
	label := flags.String("label", "org.zeroemployee.zeo", "launchd service label")
	plist := flags.String("plist", "", "launchd plist path")
	debugMode := flags.Bool("debug", false, "enable experimental debug RPCs")
	claudePermissionMode := flags.String("claude-permission-mode", "", "explicit Claude Code permission mode for managed endpoints")
	if err := flags.Parse(args[1:]); err != nil {
		return err
	}
	executable, err := os.Executable()
	if err != nil {
		return err
	}
	config := launchd.Config{Label: *label, Executable: executable, RuntimeRoot: *root, PlistPath: *plist, Debug: *debugMode, SearchPath: os.Getenv("PATH"), ClaudePermissionMode: *claudePermissionMode}
	manager := launchd.New(config)
	switch action {
	case "run":
		ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
		defer cancel()
		return (&service.Coordinator{RuntimeRoot: *root, Debug: *debugMode, Executable: executable, ClaudePermissionMode: *claudePermissionMode}).Run(ctx)
	case "install":
		return manager.Install()
	case "start":
		return manager.Start(context.Background())
	case "stop":
		return manager.Stop(context.Background())
	case "status":
		status, err := manager.Status(context.Background())
		if err != nil {
			return err
		}
		data, _ := json.Marshal(status)
		fmt.Println(string(data))
		return nil
	default:
		return fmt.Errorf("unknown daemon command %q", action)
	}
}

func debug(args []string) error {
	if len(args) == 0 {
		return errors.New("debug command required")
	}
	switch args[0] {
	case "child-hold":
		flags := flag.NewFlagSet("debug child-hold", flag.ContinueOnError)
		token := flags.String("token", "", "execution token")
		identity := flags.String("identity", "", "identity file")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if *token == "" || *identity == "" {
			return errors.New("child-hold requires --token and --identity")
		}
		return holdChild(*token, *identity)
	case "seed":
		flags := flag.NewFlagSet("debug seed", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		state := flags.String("state", string(domain.StateRunning), "organizational execution state")
		spawn := flags.Bool("spawn-child", false, "spawn a synthetic child (RUNNING only)")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		params, _ := json.Marshal(map[string]any{"state": *state, "spawn_child": *spawn})
		response, err := service.Call(context.Background(), filepath.Join(*root, "service", "zeo.sock"), service.RequestEnvelope{
			APIVersion: service.APIVersion,
			RequestID:  domain.MustNewID("request"),
			Method:     "debug.seed",
			Params:     params,
		})
		if err != nil {
			return err
		}
		if response.Error != nil {
			return fmt.Errorf("%s: %s", response.Error.Code, response.Error.Message)
		}
		data, _ := json.Marshal(response.Result)
		fmt.Println(string(data))
		return nil
	case "execute":
		flags := flag.NewFlagSet("debug execute", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		mode := flags.String("mode", "complete", "fake runtime mode: complete, fail, or block")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		params, _ := json.Marshal(map[string]any{"mode": *mode})
		response, err := service.Call(context.Background(), filepath.Join(*root, "service", "zeo.sock"), service.RequestEnvelope{
			APIVersion: service.APIVersion,
			RequestID:  domain.MustNewID("request"),
			Method:     "debug.execute",
			Params:     params,
		})
		if err != nil {
			return err
		}
		if response.Error != nil {
			return fmt.Errorf("%s: %s", response.Error.Code, response.Error.Message)
		}
		data, _ := json.Marshal(response.Result)
		fmt.Println(string(data))
		return nil
	default:
		return fmt.Errorf("unknown debug command %q", args[0])
	}
}

func holdChild(token, identityPath string) error {
	if err := os.MkdirAll(filepath.Dir(identityPath), 0o700); err != nil {
		return err
	}
	file, err := os.OpenFile(identityPath, os.O_CREATE|os.O_EXCL|os.O_WRONLY, 0o600)
	if err != nil {
		return err
	}
	data, _ := json.Marshal(map[string]any{
		"schema_version": 1,
		"token":          token,
		"pid":            os.Getpid(),
		"started_at":     time.Now().UTC(),
	})
	if _, err := file.Write(append(data, '\n')); err != nil {
		file.Close()
		return err
	}
	if err := file.Sync(); err != nil {
		file.Close()
		return err
	}
	if err := file.Close(); err != nil {
		return err
	}
	ctx, cancel := signal.NotifyContext(context.Background(), syscall.SIGTERM, syscall.SIGINT)
	defer cancel()
	<-ctx.Done()
	return nil
}

func defaultRuntimeRoot() string {
	home, err := os.UserHomeDir()
	if err != nil {
		home = os.TempDir()
	}
	return filepath.Join(home, "Library", "Application Support", "Zero Employee", "orgs", "org_local000000000000")
}
```

### S034 — `internal/buildidentity/buildidentity.go` — lines 1–85, segment 1/1

Full-file SHA-256: `06097da8819eee9511843edb0b0df99f1403131a3ac2a7e3c9f05de91b09509b`. Classification: unchanged context. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package buildidentity

import (
	"errors"
	"regexp"
	"runtime/debug"
)

var revisionPattern = regexp.MustCompile(`^[0-9a-f]{40}$`)

type Identity struct {
	Revision  string `json:"runtime_release_sha,omitempty"`
	Available bool   `json:"build_identity_available"`
	Modified  bool   `json:"build_identity_modified"`
}

func (i Identity) Validate() error {
	if !i.Available || i.Revision == "" {
		return errors.New("build_identity.unavailable")
	}
	if i.Modified {
		return errors.New("build_identity.dirty")
	}
	if err := ValidateRevision(i.Revision); err != nil {
		return errors.New("build_identity.revision_invalid")
	}
	return nil
}

func ValidateRevision(revision string) error {
	if !revisionPattern.MatchString(revision) {
		return errors.New("build_identity.revision_invalid")
	}
	return nil
}

type Source interface {
	Current() Identity
}

type SourceFunc func() Identity

func (f SourceFunc) Current() Identity {
	if f == nil {
		return Identity{}
	}
	return f()
}

type ExecutableSource struct {
	Read func() (*debug.BuildInfo, bool)
}

func (s ExecutableSource) Current() Identity {
	read := s.Read
	if read == nil {
		read = debug.ReadBuildInfo
	}
	info, ok := read()
	if !ok || info == nil {
		return Identity{}
	}
	var revision, modified string
	var revisionSeen, modifiedSeen bool
	for _, setting := range info.Settings {
		switch setting.Key {
		case "vcs.revision":
			if revisionSeen {
				return Identity{}
			}
			revisionSeen = true
			revision = setting.Value
		case "vcs.modified":
			if modifiedSeen {
				return Identity{}
			}
			modifiedSeen = true
			modified = setting.Value
		}
	}
	if revision == "" || (modified != "true" && modified != "false") {
		return Identity{Revision: revision}
	}
	return Identity{Revision: revision, Available: true, Modified: modified == "true"}
}
```

### S035 — `internal/domain/id.go` — lines 1–62, segment 1/1

Full-file SHA-256: `7e7baca2f4edf93f4dab69a6ef6b9a40faabf1df07523d65c2d1a278fc61225d`. Classification: unchanged context. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package domain

import (
	"crypto/rand"
	"encoding/hex"
	"fmt"
	"regexp"
	"strings"
)

var idPattern = regexp.MustCompile(`^[a-z][a-z0-9]*_[0-9a-z]{16,}$`)

const (
	OrganizationPrefix = "org"
	ExecutionPrefix    = "ex"
	ReceiptPrefix      = "rec"
	LeasePrefix        = "lease"
	TurnPrefix         = "turn"
	RuntimePrefix      = "rt"
)

// ReservedPrefixes is intentionally non-exhaustive. Later units introduce
// typed IDs together with the domain models that own them.
var ReservedPrefixes = []string{
	"out", "msn", "act", "inst", "seat", "cell", "prj", "role", "room",
	"cap", "commitment", "approval", "message", "artifact", "channel", "account",
}

type (
	OrganizationID string
	ExecutionID    string
	ReceiptID      string
	LeaseID        string
	TurnID         string
	RuntimeID      string
)

func ValidateID(value, prefix string) error {
	if !idPattern.MatchString(value) {
		return fmt.Errorf("invalid %s id %q", prefix, value)
	}
	if !strings.HasPrefix(value, prefix+"_") {
		return fmt.Errorf("id %q does not use %s_ prefix", value, prefix)
	}
	return nil
}

func NewID(prefix string) (string, error) {
	var raw [10]byte
	if _, err := rand.Read(raw[:]); err != nil {
		return "", fmt.Errorf("generate %s id: %w", prefix, err)
	}
	return prefix + "_" + hex.EncodeToString(raw[:]), nil
}

func MustNewID(prefix string) string {
	id, err := NewID(prefix)
	if err != nil {
		panic(err)
	}
	return id
}
```

### S036 — `internal/service/api.go` — lines 1–203, segment 1/1

Full-file SHA-256: `a21b06a34d00416f22a5d492ca6695a1fa53625347369b2a7e14701d7dd5e2d1`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package service

import (
	"context"
	"encoding/binary"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"net"
	"os"
	"path/filepath"
	"strings"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
)

const (
	APIVersion   = 1
	MaxFrameSize = 1 << 20
)

type RequestEnvelope struct {
	APIVersion int             `json:"api_version"`
	RequestID  string          `json:"request_id"`
	Method     string          `json:"method"`
	Params     json.RawMessage `json:"params,omitempty"`
}

type ErrorEnvelope struct {
	Code    string `json:"code"`
	Message string `json:"message"`
}

type ResponseEnvelope struct {
	APIVersion int            `json:"api_version"`
	RequestID  string         `json:"request_id"`
	Result     any            `json:"result,omitempty"`
	Error      *ErrorEnvelope `json:"error,omitempty"`
}

type Handler func(context.Context, RequestEnvelope) ResponseEnvelope

type APIServer struct {
	socketPath string
	handler    Handler
	listener   *net.UnixListener
}

func NewAPIServer(runtimeRoot string, handler Handler) *APIServer {
	return &APIServer{socketPath: filepath.Join(runtimeRoot, "service", "zeo.sock"), handler: handler}
}

func (s *APIServer) SocketPath() string { return s.socketPath }

func (s *APIServer) Listen() error {
	if err := os.MkdirAll(filepath.Dir(s.socketPath), 0o700); err != nil {
		return err
	}
	if err := os.Chmod(filepath.Dir(s.socketPath), 0o700); err != nil {
		return err
	}
	// The coordinator fence must already be held, so an existing socket is a
	// stale crash artifact and can be removed safely.
	if err := os.Remove(s.socketPath); err != nil && !errors.Is(err, os.ErrNotExist) {
		return err
	}
	address := &net.UnixAddr{Name: s.socketPath, Net: "unix"}
	listener, err := net.ListenUnix("unix", address)
	if err != nil {
		return err
	}
	if err := os.Chmod(s.socketPath, 0o600); err != nil {
		listener.Close()
		return err
	}
	s.listener = listener
	return nil
}

func (s *APIServer) Serve(ctx context.Context) error {
	if s.listener == nil {
		return errors.New("API server is not listening")
	}
	go func() {
		<-ctx.Done()
		s.listener.Close()
	}()
	for {
		conn, err := s.listener.AcceptUnix()
		if err != nil {
			if ctx.Err() != nil || errors.Is(err, net.ErrClosed) {
				return nil
			}
			return err
		}
		go s.serveConn(ctx, conn)
	}
}

func (s *APIServer) Close() error {
	if s.listener == nil {
		return nil
	}
	err := s.listener.Close()
	_ = os.Remove(s.socketPath)
	return err
}

func (s *APIServer) serveConn(ctx context.Context, conn *net.UnixConn) {
	defer conn.Close()
	if err := verifyPeerOwner(conn); err != nil {
		return
	}
	_ = conn.SetDeadline(time.Now().Add(10 * time.Second))
	payload, err := readFrame(conn)
	if err != nil {
		_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, Error: &ErrorEnvelope{Code: "invalid_frame", Message: err.Error()}}))
		return
	}
	var request RequestEnvelope
	if err := json.Unmarshal(payload, &request); err != nil {
		_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, Error: &ErrorEnvelope{Code: "invalid_json", Message: err.Error()}}))
		return
	}
	if request.APIVersion != APIVersion {
		_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, RequestID: request.RequestID, Error: &ErrorEnvelope{Code: "unsupported_version", Message: "unsupported api_version"}}))
		return
	}
	if strings.HasPrefix(request.Method, "terminal.") {
		peer, err := processidentity.Peer(conn)
		if err != nil {
			_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, RequestID: request.RequestID, Error: &ErrorEnvelope{Code: "terminal.peer_unavailable", Message: "kernel peer identity unavailable"}}))
			return
		}
		ctx = context.WithValue(ctx, terminalPeerKey{}, peer)
	}
	response := s.handler(ctx, request)
	response.APIVersion = APIVersion
	response.RequestID = request.RequestID
	_ = writeFrame(conn, mustJSON(response))
}

func Call(ctx context.Context, socketPath string, request RequestEnvelope) (ResponseEnvelope, error) {
	dialer := net.Dialer{Timeout: 2 * time.Second}
	raw, err := dialer.DialContext(ctx, "unix", socketPath)
	if err != nil {
		return ResponseEnvelope{}, err
	}
	defer raw.Close()
	conn := raw.(*net.UnixConn)
	if request.Method == "terminal.activate" || request.Method == "terminal.challenge" {
		server, err := processidentity.Peer(conn)
		executable, exeErr := os.Executable()
		if err != nil || exeErr != nil || server.UID != uint32(os.Getuid()) || server.Executable != executable {
			return ResponseEnvelope{}, errors.New("terminal.coordinator_identity_mismatch")
		}
	}
	_ = conn.SetDeadline(time.Now().Add(10 * time.Second))
	if err := writeFrame(conn, mustJSON(request)); err != nil {
		return ResponseEnvelope{}, err
	}
	payload, err := readFrame(conn)
	if err != nil {
		return ResponseEnvelope{}, err
	}
	var response ResponseEnvelope
	err = json.Unmarshal(payload, &response)
	return response, err
}

func readFrame(reader io.Reader) ([]byte, error) {
	var length uint32
	if err := binary.Read(reader, binary.BigEndian, &length); err != nil {
		return nil, err
	}
	if length == 0 || length > MaxFrameSize {
		return nil, fmt.Errorf("frame size %d outside 1..%d", length, MaxFrameSize)
	}
	payload := make([]byte, length)
	_, err := io.ReadFull(reader, payload)
	return payload, err
}

func writeFrame(writer io.Writer, payload []byte) error {
	if len(payload) == 0 || len(payload) > MaxFrameSize {
		return fmt.Errorf("frame size %d outside 1..%d", len(payload), MaxFrameSize)
	}
	if err := binary.Write(writer, binary.BigEndian, uint32(len(payload))); err != nil {
		return err
	}
	_, err := writer.Write(payload)
	return err
}

func mustJSON(value any) []byte {
	data, err := json.Marshal(value)
	if err != nil {
		panic(err)
	}
	return data
}
```

### S037 — `internal/service/coordinator.go` — lines 1–250, segment 1/6

Full-file SHA-256: `439640fe32a5170a59c9c06daeb2667baf94c5c808ba423a0982e40394dee7b3`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package service

import (
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"log/slog"
	"os"
	"path/filepath"
	"strings"
	"sync"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/autonomy"
	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/capabilities"
	"github.com/zeroemployeeorg/zero-employee/internal/contextledger"
	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
	"github.com/zeroemployeeorg/zero-employee/internal/domain"
	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
	"github.com/zeroemployeeorg/zero-employee/internal/meetings"
	"github.com/zeroemployeeorg/zero-employee/internal/memory"
	"github.com/zeroemployeeorg/zero-employee/internal/providers"
	"github.com/zeroemployeeorg/zero-employee/internal/providers/fake"
	"github.com/zeroemployeeorg/zero-employee/internal/reconcile"
	"github.com/zeroemployeeorg/zero-employee/internal/store"
)

type Coordinator struct {
	RuntimeRoot            string
	Debug                  bool
	Executable             string
	Logger                 *slog.Logger
	RuntimeFactory         func(fake.Mode) providers.IntelligenceRuntime
	LifecycleTick          time.Duration
	ClaudePermissionMode   string
	BuildIdentitySource    buildidentity.Source
	DocumentChangeProvider delivery.DocumentChangeProvider

	store                   *store.Store
	fence                   *Fence
	api                     *APIServer
	lifecycle               *lifecycle.Controller
	rotation                *lifecycle.RotationController
	supervision             *lifecycle.Supervisor
	autonomy                *autonomy.Engine
	autonomyQueue           *reconcile.Queue
	capabilities            *capabilities.Store
	contexts                *contextledger.Store
	memories                *memory.Store
	meetings                *meetings.Store
	claude                  *lifecycle.ClaudeDriver
	codex                   *lifecycle.CodexDriver
	controllerInstanceID    string
	projectionMu            sync.Mutex
	allocationMu            sync.Mutex
	admissionMu             sync.Mutex
	terminalNonceMu         sync.Mutex
	terminalNonces          map[string]string
	endpointStarter         func(context.Context, lifecycle.ActorEndpoint) error
	afterAdmissionStep      func(string) error
	beforeAdmissionTerminal func(string) error
	afterCodexAllocate      func(lifecycle.CodexAllocationIntent) error
	afterReservationCommit  func()
}

func (c *Coordinator) Run(ctx context.Context) error {
	if c.Logger == nil {
		c.Logger = slog.New(slog.NewJSONHandler(os.Stderr, nil))
	}
	if c.Executable == "" {
		executable, err := os.Executable()
		if err != nil {
			return err
		}
		c.Executable = executable
	}
	if c.RuntimeFactory == nil {
		c.RuntimeFactory = func(mode fake.Mode) providers.IntelligenceRuntime {
			runtime := fake.New(mode)
			runtime.Events = []providers.Event{{Kind: "fake.started", Payload: json.RawMessage(`{"source":"fake"}`)}}
			return runtime
		}
	}
	recordStore, err := store.New(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.store = recordStore
	fence, err := AcquireFence(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.fence = fence
	c.controllerInstanceID = fence.IncarnationID()
	defer fence.Close()
	lifecycleStore, err := lifecycle.NewStore(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.claude = lifecycle.NewClaudeDriver("claude")
	c.claude.PermissionMode = c.ClaudePermissionMode
	c.codex = lifecycle.NewCodexDriver("codex")
	c.lifecycle = &lifecycle.Controller{Store: lifecycleStore, Drivers: map[lifecycle.Provider]lifecycle.Driver{lifecycle.ProviderClaude: c.claude, lifecycle.ProviderCodex: c.codex}, Bindings: lifecycle.OrganizationBindingVerifier{}, Handovers: lifecycle.GitHandoverVerifier{}, ControllerInstanceID: c.controllerInstanceID}
	c.rotation = &lifecycle.RotationController{Store: lifecycleStore, Control: c.lifecycle, Provisioner: c, Cutover: lifecycle.OrganizationCutover{}, Stopper: c}
	c.supervision = &lifecycle.Supervisor{Store: lifecycleStore, Control: c.lifecycle, Rotation: c.rotation}
	autonomyStore, err := autonomy.NewStore(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.capabilities = capabilities.NewStore(c.RuntimeRoot)
	c.meetings, err = meetings.NewStore(c.RuntimeRoot, c.capabilities)
	if err != nil {
		return err
	}
	c.contexts, err = contextledger.NewStore(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.memories, err = memory.NewStore(c.RuntimeRoot)
	if err != nil {
		return err
	}
	c.autonomy = &autonomy.Engine{Store: autonomyStore, Observers: map[string]autonomy.Observer{}, Dispatcher: autonomyDispatcher{lifecycle: c.lifecycle, capabilities: c.capabilities}, Now: func() time.Time { return time.Now().UTC() }}
	c.autonomyQueue, err = reconcile.New(4, time.Second, time.Minute, func(ctx context.Context, key string) error { return c.autonomy.Reconcile(ctx, key) })
	if err != nil {
		return err
	}
	defer c.autonomyQueue.Close()
	if err := c.restoreLifecycleEndpoints(ctx); err != nil {
		return err
	}
	if c.LifecycleTick <= 0 {
		c.LifecycleTick = time.Second
	}
	if err := c.store.CleanupReservations(); err != nil {
		return err
	}
	if err := c.Recover(); err != nil {
		return err
	}
	c.api = NewAPIServer(c.RuntimeRoot, c.handle)
	if err := c.api.Listen(); err != nil {
		return err
	}
	defer c.api.Close()
	defer func() { c.claude.CloseAll(); c.codex.CloseAll(); c.releaseOwnedEndpointRuns() }()
	go c.runLifecycleSupervisor(ctx)
	c.Logger.Info("coordinator ready", "socket", c.api.SocketPath())
	return c.api.Serve(ctx)
}

func (c *Coordinator) Recover() error {
	ids, err := c.store.ExecutionIDs()
	if err != nil {
		return err
	}
	processes := ProcessManager{Executable: c.Executable, Store: c.store}
	for _, id := range ids {
		quarantined, err := c.store.Quarantined(id)
		if err != nil {
			return fmt.Errorf("inspect quarantine for %s: %w", id, err)
		}
		if quarantined {
			continue
		}
		_, requestBytes, err := c.store.LoadRequest(id)
		if err != nil {
			if quarantineErr := c.store.Quarantine(id, "immutable request is corrupt", "request.json"); quarantineErr != nil {
				return errors.Join(fmt.Errorf("load request %s: %w", id, err), fmt.Errorf("quarantine request %s: %w", id, quarantineErr))
			}
			continue
		}
		receiptPath := filepath.Join(c.store.ExecutionDir(id), "receipt.json")
		if _, err := os.Stat(receiptPath); err == nil {
			if _, err := c.store.LoadAndValidateReceipt(id, requestBytes); err != nil {
				if quarantineErr := c.store.Quarantine(id, "existing receipt conflicts with immutable execution", "request.json", "receipt.json"); quarantineErr != nil {
					return errors.Join(fmt.Errorf("validate receipt %s: %w", id, err), fmt.Errorf("quarantine receipt %s: %w", id, quarantineErr))
				}
			}
			// A valid receipt is immutable terminal truth.
			continue
		} else if !errors.Is(err, os.ErrNotExist) {
			return fmt.Errorf("stat receipt for %s: %w", id, err)
		}
		state, err := c.store.CurrentState(id)
		if err != nil {
			if quarantineErr := c.store.Quarantine(id, "state event journal is corrupt", "request.json"); quarantineErr != nil {
				return errors.Join(fmt.Errorf("load events %s: %w", id, err), fmt.Errorf("quarantine events %s: %w", id, quarantineErr))
			}
			continue
		}
		if state == domain.StateQuarantined {
			if quarantineErr := c.store.Quarantine(id, "quarantined journal state was missing its reason record", "request.json"); quarantineErr != nil {
				return fmt.Errorf("restore quarantine reason for %s: %w", id, quarantineErr)
			}
			continue
		}
		if state.Terminal() {
			if quarantineErr := c.store.Quarantine(id, "terminal execution is missing its immutable receipt", "request.json"); quarantineErr != nil {
				return fmt.Errorf("quarantine receiptless terminal execution %s: %w", id, quarantineErr)
			}
			continue
		}
		processIdentity, processErr := c.store.LoadProcess(id)
		reason := "nonterminal execution cannot be resumed by Unit 1"
		if processErr == nil {
			owned, err := processes.ExactOwner(processIdentity)
			if err != nil {
				return err
			}
			if owned {
				if err := processes.TerminateOwned(processIdentity); err != nil {
					return err
				}
				reason += "; provably owned child terminated"
			} else {
				reason += "; child ownership unprovable and process was not signaled"
			}
		} else if !errors.Is(processErr, os.ErrNotExist) {
			if quarantineErr := c.store.Quarantine(id, "persisted process identity is corrupt", "request.json", "process.json"); quarantineErr != nil {
				return errors.Join(fmt.Errorf("load process identity %s: %w", id, processErr), fmt.Errorf("quarantine process identity %s: %w", id, quarantineErr))
			}
			continue
		}
		if err := c.store.Quarantine(id, reason, "request.json", "process.json"); err != nil {
			return err
		}
		if err := c.store.ReplaceState(id, domain.StateQuarantined); err != nil {
			return fmt.Errorf("project quarantined state for %s: %w", id, err)
		}
	}
	_, err = c.repairIndex()
	return err
}

func (c *Coordinator) handle(ctx context.Context, request RequestEnvelope) ResponseEnvelope {
	if strings.HasPrefix(request.Method, "terminal.") {
		return c.handleTerminal(ctx, request)
	}
	switch request.Method {
	case "status":
		identity := c.servingBuildIdentity()
		return ResponseEnvelope{Result: map[string]any{"ready": true, "debug": c.Debug, "runtime_release_sha": identity.Revision, "build_identity_available": identity.Available, "build_identity_modified": identity.Modified}}
	case "repair.index":
		rows, err := c.repairIndex()
		if err != nil {
			return responseError("repair_failed", err)
```

### S037 — `internal/service/coordinator.go` — lines 251–500, segment 2/6

Full-file SHA-256: `439640fe32a5170a59c9c06daeb2667baf94c5c808ba423a0982e40394dee7b3`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
		}
		return ResponseEnvelope{Result: map[string]any{"executions": len(rows)}}
	case "lifecycle.endpoint.register":
		var endpoint lifecycle.ActorEndpoint
		if err := json.Unmarshal(request.Params, &endpoint); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.admitAndStartLifecycleEndpoint(ctx, endpoint); err != nil {
			return responseError("endpoint_launch_failed", err)
		}
		return ResponseEnvelope{Result: endpoint}
	case "lifecycle.admission.reserve":
		request, err := lifecycle.DecodeProductionReservationRequest(bytes.NewReader(request.Params))
		if err != nil {
			return responseError("invalid_params", err)
		}
		if request.RuntimeRoot != c.RuntimeRoot {
			return responseError("production_reservation_failed", errors.New("lifecycle.production_reservation_runtime_root_mismatch"))
		}
		receipt, err := c.lifecycle.Store.ReserveProductionAdmission(request, c.servingBuildIdentity())
		if err != nil {
			return responseError("production_reservation_failed", err)
		}
		if c.afterReservationCommit != nil {
			c.afterReservationCommit()
		}
		return ResponseEnvelope{Result: receipt}
	case "lifecycle.codex.allocate":
		intent, err := lifecycle.DecodeCodexAllocationIntent(request.Params)
		if err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.allocateCodexSession(ctx, intent)
		if err != nil {
			return responseError("codex_allocation_failed", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.admission.apply":
		plan, err := lifecycle.DecodeProductionAdmissionPlan(bytes.NewReader(request.Params))
		if err != nil {
			return responseError("invalid_params", err)
		}
		endpoints, err := c.applyProductionAdmission(ctx, plan)
		if err != nil {
			return responseError("production_admission_failed", err)
		}
		return ResponseEnvelope{Result: endpoints}
	case "lifecycle.endpoint.list":
		endpoints, err := c.lifecycle.Store.Endpoints()
		if err != nil {
			return responseError("endpoint_list_failed", err)
		}
		return ResponseEnvelope{Result: endpoints}
	case "lifecycle.roster":
		roster, err := c.lifecycle.Roster()
		if err != nil {
			return responseError("roster_failed", err)
		}
		return ResponseEnvelope{Result: roster}
	case "lifecycle.context.observe":
		var params struct {
			EndpointID string `json:"endpoint_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		observation, err := c.lifecycle.ObserveContext(ctx, params.EndpointID)
		if err != nil {
			return responseError("context_observation_failed", err)
		}
		return ResponseEnvelope{Result: observation}
	case "lifecycle.control.issue":
		var params struct {
			EndpointID   string                `json:"endpoint_id"`
			Kind         lifecycle.CommandKind `json:"kind"`
			AuthorityRef string                `json:"authority_ref"`
			Instruction  string                `json:"instruction"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		endpoint, err := c.lifecycle.Store.Endpoint(params.EndpointID)
		if err != nil {
			return responseError("endpoint_not_found", err)
		}
		command := lifecycle.NewCommand(endpoint, params.Kind, params.AuthorityRef, params.Instruction, time.Now().UTC())
		status, err := c.lifecycle.Issue(command)
		if err != nil {
			return responseError("control_refused", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.control.status":
		var params struct {
			CommandID string `json:"command_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.lifecycle.Status(params.CommandID)
		if err != nil {
			return responseError("control_not_found", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.control.list":
		statuses, err := c.lifecycle.List()
		if err != nil {
			return responseError("lifecycle_list_failed", err)
		}
		return ResponseEnvelope{Result: statuses}
	case "lifecycle.rotation.create":
		var plan lifecycle.RotationPlan
		if err := json.Unmarshal(request.Params, &plan); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.rotation.Create(plan)
		if err != nil {
			return responseError("rotation_refused", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.rotation.status":
		var params struct {
			RotationID string `json:"rotation_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.rotation.Status(params.RotationID)
		if err != nil {
			return responseError("rotation_not_found", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.rotation.list":
		statuses, err := c.rotation.List()
		if err != nil {
			return responseError("rotation_list_failed", err)
		}
		return ResponseEnvelope{Result: statuses}
	case "lifecycle.supervision.create":
		var policy lifecycle.SupervisionPolicy
		if err := json.Unmarshal(request.Params, &policy); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.supervision.Create(policy)
		if err != nil {
			return responseError("supervision_refused", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.supervision.status":
		var params struct {
			PolicyID string `json:"policy_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		status, err := c.supervision.Status(params.PolicyID)
		if err != nil {
			return responseError("supervision_not_found", err)
		}
		return ResponseEnvelope{Result: status}
	case "lifecycle.supervision.list":
		statuses, err := c.supervision.List()
		if err != nil {
			return responseError("supervision_list_failed", err)
		}
		return ResponseEnvelope{Result: statuses}
	case "autonomy.loop.create":
		var loop autonomy.OutcomeLoop
		if err := json.Unmarshal(request.Params, &loop); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.autonomy.Store.PutLoop(loop); err != nil {
			return responseError("autonomy_loop_refused", err)
		}
		return ResponseEnvelope{Result: loop}
	case "autonomy.loop.list":
		loops, err := c.autonomy.Store.Loops()
		if err != nil {
			return responseError("autonomy_list_failed", err)
		}
		return ResponseEnvelope{Result: loops}
	case "autonomy.loop.status":
		var params struct {
			LoopID string `json:"loop_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		loop, err := c.autonomy.Store.Loop(params.LoopID)
		if err != nil {
			return responseError("autonomy_loop_not_found", err)
		}
		occurrences, err := c.autonomy.Store.Occurrences(params.LoopID)
		if err != nil {
			return responseError("autonomy_status_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"loop": loop, "occurrences": occurrences}}
	case "autonomy.tick":
		if err := c.autonomy.Tick(ctx); err != nil {
			return responseError("autonomy_tick_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"reconciled": true}}
	case "autonomy.attention.list":
		items, err := c.autonomy.Store.Attention()
		if err != nil {
			return responseError("attention_list_failed", err)
		}
		return ResponseEnvelope{Result: items}
	case "capability.lease.create":
		var lease capabilities.Lease
		if err := json.Unmarshal(request.Params, &lease); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.capabilities.Put(lease); err != nil {
			return responseError("capability_lease_refused", err)
		}
		return ResponseEnvelope{Result: lease}
	case "capability.lease.revoke":
		var params struct {
			LeaseID string `json:"lease_id"`
		}
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		if err := c.capabilities.Revoke(params.LeaseID); err != nil {
			return responseError("capability_revoke_failed", err)
		}
		return ResponseEnvelope{Result: map[string]any{"revoked": true}}
	case "meeting.artifact.admit":
		var params meetings.AdmitTranscriptRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		artifact, err := c.meetings.AdmitTranscript(params)
		if err != nil {
			return responseError("meeting_artifact_refused", err)
		}
		return ResponseEnvelope{Result: artifact}
	case "meeting.snapshot":
		var params meetings.SnapshotRequest
		if err := json.Unmarshal(request.Params, &params); err != nil {
			return responseError("invalid_params", err)
		}
		snapshot, err := c.meetings.Snapshot(params)
		if err != nil {
			return responseError("meeting_snapshot_failed", err)
		}
		return ResponseEnvelope{Result: snapshot}
	case "meeting.interpretation.admit":
		var params meetings.MeetingInterpretation
		if err := json.Unmarshal(request.Params, &params); err != nil {
```

