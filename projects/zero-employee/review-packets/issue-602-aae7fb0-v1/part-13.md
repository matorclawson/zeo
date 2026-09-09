## Self-contained implementation packet — Part 13/14

Snapshot: `aae7fb06ce0f774e843da521619ed60a3a16caf0`. All source and evidence in this comment are inline; repository access is unnecessary to read them. Source identifiers locate files in the issue-body index. Older comments are historical; the updated issue body defines the current review scope.

### Exact patch for modified existing files — diff lines 301–600

New files are included in full in the source sections; this patch records all modifications to pre-existing files. Segments are consecutive and unabridged.

````diff
         "dead": { "type": "boolean" },
         "pane_pid": { "type": "integer", "minimum": 1 },
-        "pane_created_at": { "type": "string", "format": "date-time" },
+        "pane_process_started_at": { "type": "string", "format": "date-time" },
         "pane_tty": { "type": "string", "minLength": 1 },
         "current_command": { "type": "string", "minLength": 1 },
         "current_path": { "type": "string", "pattern": "^/", "minLength": 1 }
       },
       "additionalProperties": false
     }
   },
   "additionalProperties": false
 }
diff --git a/docs/terminal-adoption.md b/docs/terminal-adoption.md
index 223745d..ad715e6 100644
--- a/docs/terminal-adoption.md
+++ b/docs/terminal-adoption.md
@@ -4,30 +4,36 @@
 tmux topology before the runtime has provider, credential, or lifecycle proof.
 It deliberately does not import or write lifecycle or organization state.
 
 The production inspector receives a runner and one canonical tmux socket. It
 prefixes every invocation with `tmux -S <socket>`, derives the server PID and
 server start time from that same server, and obtains its clean runtime release
 SHA through `internal/buildidentity.ExecutableSource` (with a test-injectable
 source). It never accepts a caller-asserted PID or arbitrary SHA as inspection
 truth. Pure parsing and journal replay still accept and validate historical
 identity fields; that syntax-validation path is not a live inspection.
 The inspector invokes only read-only `display-message`, `list-sessions`, and
 `list-panes` commands. The resulting
-`zeo.terminal-observation/v1` record binds session, window, and pane identifiers
-and the window name to the pane PID, pane creation time, terminal, current command, and current
-working directory that tmux reported. Those fields are observations, not
-provider attestations.
+`zeo.terminal-observation/v2` record binds session, window, and pane identifiers
+and the window name to the pane PID, OS process start time, terminal, current command,
+and current working directory. tmux does not expose the `pane_created` format
+assumed by the original v1 inspector. The v2 inspector obtains each pane process's
+start time from the OS through `/bin/ps`, with a fixed UTC locale, and repeats both
+the tmux snapshot and process observations to reject changes during collection.
+The timestamp has second precision and is observation evidence, not an activation
+or authority fence. The v1 schemas/fixtures remain archived; existing v1 records
+are preserved and must be re-observed as v2 before current planning. No historical
+timestamp is silently relabeled as OS evidence.
 
-`zeo.terminal-adoption-plan/v1` compares a fresh observation with an expected
+`zeo.terminal-adoption-plan/v2` compares a fresh observation with an expected
 session and four-role topology. Every expected slot receives exactly one of:
 
 - `ADOPT`: one live pane has observable PID and pane-start identity;
 - `CREATE_REQUIRED`: a fresh observation has no pane for the expected slot;
 - `CONFLICT`: duplicated, reused, extra, or unexpected identity was observed;
 - `UNVERIFIABLE`: the observation is stale or the pane is dead/incomplete.
 
 An observed `@zeo_seat` value is marked `OBSERVED_METADATA`; it is never a seat
 binding. Every plan fixes the inherited process disposition to `PRESERVE` and
 both credential and control knowledge to `UNKNOWN`.
 
 Each expected session must contain its four tagged roles in exactly one shared
@@ -50,27 +56,35 @@ binding, allocation, assignment, credential claim, or authority.
 
 JSON Schema validates the structural wire format. Cross-record uniqueness,
 cross-session window identity conflicts, pane/process alias refusal, canonical
 ordering, filename/content ID equality, continuity, and current-state freshness
 are semantic checks enforced by the Go validator and store.
 
 The repository has no shared portable UID/owner validation contract for these
 journals. This increment therefore enforces canonical nonsymlink paths and
 private modes on newly created directories/files, but does not invent a
 platform-specific owner rule. Establishing such a policy remains an explicit
 store-hardening follow-on.
 
-There is intentionally no CLI or coordinator wiring in this increment. A later
-reviewed increment may expose read-only inspect/plan/status operations. Any
-promotion into managed lifecycle state remains a separate admission with its
-own provider, credential, binding, and control evidence.
+The Go CLI exposes `terminal inspect --socket <canonical absolute socket>`.
+Add `--runtime-root <canonical absolute root>` to persist the observation.
+`terminal plan --socket <socket> --runtime-root <root> --sessions <name,name>`
+observes fresh state and persists its observation and plan before printing the
+plan. `--max-age 30s` sets the whole-second observation freshness window.
+`terminal status --socket <socket> --runtime-root <root> --plan <plan_id>`
+validates a recorded plan against another live observation before printing it.
+All operations require a clean executable build identity; use a built binary
+from a clean commit. There is no implicit socket, inferred session list, or
+coordinator registration. These commands never mutate tmux. Promotion into
+managed lifecycle state remains a separate admission with its own provider,
+credential, binding, and control evidence.
 
 Continuity validation rejects both pane-ID reuse with a changed PID/start
 identity and disappearance of any previously observed pane. Reading current
 status requires a caller-supplied fresh observation and validation time, and
 refuses server generation, runtime provenance, pane liveness, seat tag, TTY,
 command, path, identity, or topology drift. Canonical session lists are also
 continuity evidence: adding, removing, or remapping even a pane-less session
 is refused. Historical plans cannot remain
 `ADOPT` merely because their journal bytes are valid. This does not
 change first-observation planning: a desired slot absent from a fresh initial
 observation remains `CREATE_REQUIRED`.
diff --git a/internal/service/api.go b/internal/service/api.go
index 69f3b3f..1f42423 100644
--- a/internal/service/api.go
+++ b/internal/service/api.go
@@ -1,25 +1,28 @@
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
+	"strings"
 	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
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
@@ -116,38 +119,53 @@ func (s *APIServer) serveConn(ctx context.Context, conn *net.UnixConn) {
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
+	if strings.HasPrefix(request.Method, "terminal.") {
+		peer, err := processidentity.Peer(conn)
+		if err != nil {
+			_ = writeFrame(conn, mustJSON(ResponseEnvelope{APIVersion: APIVersion, RequestID: request.RequestID, Error: &ErrorEnvelope{Code: "terminal.peer_unavailable", Message: "kernel peer identity unavailable"}}))
+			return
+		}
+		ctx = context.WithValue(ctx, terminalPeerKey{}, peer)
+	}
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
+	if request.Method == "terminal.activate" || request.Method == "terminal.challenge" {
+		server, err := processidentity.Peer(conn)
+		executable, exeErr := os.Executable()
+		if err != nil || exeErr != nil || server.UID != uint32(os.Getuid()) || server.Executable != executable {
+			return ResponseEnvelope{}, errors.New("terminal.coordinator_identity_mismatch")
+		}
+	}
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
diff --git a/internal/service/coordinator.go b/internal/service/coordinator.go
index 1705df7..605e314 100644
--- a/internal/service/coordinator.go
+++ b/internal/service/coordinator.go
@@ -48,24 +48,26 @@ type Coordinator struct {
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
+	terminalNonceMu         sync.Mutex
+	terminalNonces          map[string]string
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
@@ -226,24 +228,27 @@ func (c *Coordinator) Recover() error {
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
+	if strings.HasPrefix(request.Method, "terminal.") {
+		return c.handleTerminal(ctx, request)
+	}
 	switch request.Method {
 	case "status":
 		identity := c.servingBuildIdentity()
 		return ResponseEnvelope{Result: map[string]any{"ready": true, "debug": c.Debug, "runtime_release_sha": identity.Revision, "build_identity_available": identity.Available, "build_identity_modified": identity.Modified}}
 	case "repair.index":
 		rows, err := c.repairIndex()
 		if err != nil {
 			return responseError("repair_failed", err)
 		}
 		return ResponseEnvelope{Result: map[string]any{"executions": len(rows)}}
 	case "lifecycle.endpoint.register":
 		var endpoint lifecycle.ActorEndpoint
diff --git a/internal/terminal/inventory.go b/internal/terminal/inventory.go
index 75c80db..2857282 100644
--- a/internal/terminal/inventory.go
+++ b/internal/terminal/inventory.go
@@ -1,45 +1,67 @@
 package terminal
 
 import (
+	"bytes"
 	"context"
 	"errors"
 	"fmt"
 	"os/exec"
 	"sort"
 	"strconv"
 	"strings"
 	"time"
 
 	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
 )
 
 const separator = "\x1f"
 
 const (
 	serverFormat  = "#{pid}" + separator + "#{start_time}"
 	sessionFormat = "#{session_id}" + separator + "#{session_name}"
-	paneFormat    = "#{session_id}" + separator + "#{session_name}" + separator + "#{window_id}" + separator + "#{pane_id}" + separator + "#{@zeo_seat}" + separator + "#{pane_dead}" + separator + "#{pane_pid}" + separator + "#{pane_created}" + separator + "#{pane_tty}" + separator + "#{pane_current_command}" + separator + "#{pane_current_path}" + separator + "#{window_name}"
+	paneFormat    = "#{session_id}" + separator + "#{session_name}" + separator + "#{window_id}" + separator + "#{pane_id}" + separator + "#{@zeo_seat}" + separator + "#{pane_dead}" + separator + "#{pane_pid}" + separator + separator + "#{pane_tty}" + separator + "#{pane_current_command}" + separator + "#{pane_current_path}" + separator + "#{window_name}"
 )
 
 type Runner interface {
 	Run(context.Context, string, ...string) ([]byte, error)
 }
 
 type ExecRunner struct{}
 
 func (ExecRunner) Run(ctx context.Context, name string, args ...string) ([]byte, error) {
 	return exec.CommandContext(ctx, name, args...).Output()
 }
 
+type ProcessStartSource interface {
+	ProcessStartedAt(context.Context, int) (time.Time, error)
+}
+
+func (ExecRunner) ProcessStartedAt(ctx context.Context, pid int) (time.Time, error) {
+	if pid < 1 {
+		return time.Time{}, errors.New("terminal.process_pid_invalid")
+	}
+	command := exec.CommandContext(ctx, "/bin/ps", "-p", strconv.Itoa(pid), "-o", "lstart=")
+	command.Env = []string{"PATH=/usr/bin:/bin", "LC_ALL=C", "TZ=UTC"}
+	data, err := command.Output()
+	if err != nil {
+		return time.Time{}, errors.New("terminal.process_start_unavailable")
+	}
+	started, err := time.Parse(time.ANSIC, strings.Join(strings.Fields(string(data)), " "))
````

### Exact patch for modified existing files — diff lines 601–900

New files are included in full in the source sections; this patch records all modifications to pre-existing files. Segments are consecutive and unabridged.

````diff
+	if err != nil {
+		return time.Time{}, errors.New("terminal.process_start_invalid")
+	}
+	return started.UTC(), nil
+}
+
 type Inspector struct {
 	Runner              Runner
 	Socket              string
 	BuildIdentitySource buildidentity.Source
 	Now                 func() time.Time
 }
 
 func (i Inspector) Inspect(ctx context.Context) (Observation, error) {
 	if i.Runner == nil || i.Now == nil {
 		return Observation{}, errors.New("terminal.inspector_unavailable")
 	}
 	if err := validateSocket(i.Socket); err != nil {
@@ -60,25 +82,76 @@ func (i Inspector) Inspect(ctx context.Context) (Observation, error) {
 	source, err := parseServerIdentity(i.Socket, serverBytes)
 	if err != nil {
 		return Observation{}, err
 	}
 	sessions, err := i.Runner.Run(ctx, "tmux", "-S", i.Socket, "list-sessions", "-F", sessionFormat)
 	if err != nil {
 		return Observation{}, fmt.Errorf("terminal.tmux_list_sessions_failed: %w", err)
 	}
 	panes, err := i.Runner.Run(ctx, "tmux", "-S", i.Socket, "list-panes", "-a", "-F", paneFormat)
 	if err != nil {
 		return Observation{}, fmt.Errorf("terminal.tmux_list_panes_failed: %w", err)
 	}
-	return ParseObservation(source, identity.Revision, i.Now().UTC(), sessions, panes)
+	processes, ok := i.Runner.(ProcessStartSource)
+	if !ok {
+		return Observation{}, errors.New("terminal.process_start_source_unavailable")
+	}
+	enriched, err := enrichProcessStarts(ctx, processes, panes, i.Now().UTC())
+	if err != nil {
+		return Observation{}, err
+	}
+	// Bracket the OS queries with the same selected-server snapshot. Metadata
+	// changes during collection invalidate the observation, never get blended.
+	for _, query := range []struct {
+		args   []string
+		before []byte
+	}{
+		{[]string{"display-message", "-p", serverFormat}, serverBytes},
+		{[]string{"list-sessions", "-F", sessionFormat}, sessions},
+		{[]string{"list-panes", "-a", "-F", paneFormat}, panes},
+	} {
+		after, err := i.Runner.Run(ctx, "tmux", append([]string{"-S", i.Socket}, query.args...)...)
+		if err != nil || !bytes.Equal(query.before, after) {
+			return Observation{}, errors.New("terminal.snapshot_changed_during_inspection")
+		}
+	}
+	confirmed, err := enrichProcessStarts(ctx, processes, panes, i.Now().UTC())
+	if err != nil || !bytes.Equal(enriched, confirmed) {
+		return Observation{}, errors.New("terminal.process_changed_during_inspection")
+	}
+	return ParseObservation(source, identity.Revision, i.Now().UTC(), sessions, enriched)
+}
+
+func enrichProcessStarts(ctx context.Context, source ProcessStartSource, panes []byte, now time.Time) ([]byte, error) {
+	lines, err := records(panes)
+	if err != nil {
+		return nil, err
+	}
+	for index, line := range lines {
+		fields := strings.Split(line, separator)
+		if len(fields) != 12 || fields[7] != "" {
+			return nil, errors.New("terminal.raw_pane_fields_invalid")
+		}
+		pid, err := strconv.Atoi(fields[6])
+		if err != nil || pid < 1 {
+			return nil, errors.New("terminal.process_pid_invalid")
+		}
+		started, err := source.ProcessStartedAt(ctx, pid)
+		if err != nil || started.IsZero() || started.After(now) {
+			return nil, errors.New("terminal.process_start_unavailable")
+		}
+		fields[7] = strconv.FormatInt(started.Unix(), 10)
+		lines[index] = strings.Join(fields, separator)
+	}
+	return []byte(strings.Join(lines, "\n") + "\n"), nil
 }
 
 func parseServerIdentity(socket string, data []byte) (ServerIdentity, error) {
 	lines, err := records(data)
 	if err != nil || len(lines) != 1 {
 		return ServerIdentity{}, errors.New("terminal.tmux_server_identity_invalid")
 	}
 	fields := strings.Split(lines[0], separator)
 	if len(fields) != 2 {
 		return ServerIdentity{}, errors.New("terminal.tmux_server_identity_invalid")
 	}
 	pid, err := strconv.Atoi(fields[0])
@@ -122,29 +195,29 @@ func ParseObservation(source ServerIdentity, observingRuntimeReleaseSHA string,
 			return Observation{}, errors.New("terminal.tmux_pane_field_count_invalid")
 		}
 		dead, err := parseBool(fields[5])
 		if err != nil {
 			return Observation{}, err
 		}
 		pid, err := strconv.Atoi(fields[6])
 		if err != nil {
 			return Observation{}, errors.New("terminal.tmux_pane_pid_invalid")
 		}
 		created, err := strconv.ParseInt(fields[7], 10, 64)
 		if err != nil || created < 1 {
-			return Observation{}, errors.New("terminal.tmux_pane_created_invalid")
+			return Observation{}, errors.New("terminal.pane_process_start_invalid")
 		}
 		observation.Panes = append(observation.Panes, PaneObservation{
 			SessionID: fields[0], SessionName: fields[1], WindowID: fields[2], PaneID: fields[3], SeatTag: fields[4], Dead: dead,
-			PanePID: pid, PaneCreatedAt: time.Unix(created, 0).UTC(), PaneTTY: fields[8], CurrentCommand: fields[9], CurrentPath: fields[10], WindowName: fields[11],
+			PanePID: pid, PaneProcessStartedAt: time.Unix(created, 0).UTC(), PaneTTY: fields[8], CurrentCommand: fields[9], CurrentPath: fields[10], WindowName: fields[11],
 		})
 	}
 	sort.Slice(observation.Sessions, func(a, b int) bool { return sessionKey(observation.Sessions[a]) < sessionKey(observation.Sessions[b]) })
 	sort.Slice(observation.Panes, func(a, b int) bool { return paneKey(observation.Panes[a]) < paneKey(observation.Panes[b]) })
 	identity, err := observationIdentityBytes(observation)
 	if err != nil {
 		return Observation{}, err
 	}
 	observation.ObservationID, err = derivedID("observation", identity)
 	if err != nil {
 		return Observation{}, err
 	}
diff --git a/internal/terminal/plan.go b/internal/terminal/plan.go
index 79f9717..c79f0d5 100644
--- a/internal/terminal/plan.go
+++ b/internal/terminal/plan.go
@@ -105,25 +105,25 @@ func ValidateContinuity(previous, current Observation) error {
 	}
 	if !reflect.DeepEqual(previous.Sessions, current.Sessions) {
 		return errors.New("terminal.session_topology_changed")
 	}
 	prior := map[string]PaneObservation{}
 	for _, pane := range previous.Panes {
 		prior[pane.PaneID] = pane
 	}
 	seen := map[string]bool{}
 	for _, pane := range current.Panes {
 		if before, ok := prior[pane.PaneID]; ok {
 			seen[pane.PaneID] = true
-			if before.PanePID != pane.PanePID || !before.PaneCreatedAt.Equal(pane.PaneCreatedAt) || before.SessionID != pane.SessionID || before.SessionName != pane.SessionName || before.WindowID != pane.WindowID || before.WindowName != pane.WindowName || before.SeatTag != pane.SeatTag || before.PaneTTY != pane.PaneTTY || before.CurrentCommand != pane.CurrentCommand || before.CurrentPath != pane.CurrentPath || pane.Dead {
+			if before.PanePID != pane.PanePID || !before.PaneProcessStartedAt.Equal(pane.PaneProcessStartedAt) || before.SessionID != pane.SessionID || before.SessionName != pane.SessionName || before.WindowID != pane.WindowID || before.WindowName != pane.WindowName || before.SeatTag != pane.SeatTag || before.PaneTTY != pane.PaneTTY || before.CurrentCommand != pane.CurrentCommand || before.CurrentPath != pane.CurrentPath || pane.Dead {
 				return fmt.Errorf("%w: %s", ErrPaneIdentityChanged, pane.PaneID)
 			}
 		}
 	}
 	for _, pane := range previous.Panes {
 		if !seen[pane.PaneID] {
 			return fmt.Errorf("%w: %s", ErrPaneMissing, pane.PaneID)
 		}
 	}
 	return nil
 }
 
@@ -187,32 +187,32 @@ func matchingPanes(panes []PaneObservation, session, seat string) []PaneObservat
 			matches = append(matches, pane)
 		}
 	}
 	return matches
 }
 
 func newEntry(session, seat string, panes []PaneObservation) AdoptionPlanEntry {
 	entry := AdoptionPlanEntry{
 		SessionName: session, SeatTag: seat, SeatTagAuthority: SeatTagMetadata, Panes: []PaneReference{}, LifecycleState: ObservedUnmanaged,
 		IdentityAssurance: TmuxReferenceOnly, CredentialState: CredentialUnknown, ControlState: ControlUnknown,
 	}
 	for _, pane := range panes {
-		entry.Panes = append(entry.Panes, PaneReference{SessionID: pane.SessionID, WindowID: pane.WindowID, WindowName: pane.WindowName, PaneID: pane.PaneID, PanePID: pane.PanePID, PaneCreatedAt: pane.PaneCreatedAt, PaneTTY: pane.PaneTTY})
+		entry.Panes = append(entry.Panes, PaneReference{SessionID: pane.SessionID, WindowID: pane.WindowID, WindowName: pane.WindowName, PaneID: pane.PaneID, PanePID: pane.PanePID, PaneProcessStartedAt: pane.PaneProcessStartedAt, PaneTTY: pane.PaneTTY})
 	}
 	sort.Slice(entry.Panes, func(i, j int) bool { return entry.Panes[i].PaneID < entry.Panes[j].PaneID })
 	return entry
 }
 
 func paneVerifiable(pane PaneObservation) bool {
-	return !pane.Dead && pane.PanePID > 0 && !pane.PaneCreatedAt.IsZero() && pane.PaneTTY != "" && pane.CurrentCommand != "" && pane.CurrentPath != ""
+	return !pane.Dead && pane.PanePID > 0 && !pane.PaneProcessStartedAt.IsZero() && pane.PaneTTY != "" && pane.CurrentCommand != "" && pane.CurrentPath != ""
 }
 
 func isExpectedSeat(seat string) bool {
 	for _, expected := range expectedSeatTags {
 		if seat == expected {
 			return true
 		}
 	}
 	return false
 }
 
 func sessionWindowConflict(panes []PaneObservation, session string) bool {
diff --git a/internal/terminal/terminal_test.go b/internal/terminal/terminal_test.go
index c0367d0..165ec17 100644
--- a/internal/terminal/terminal_test.go
+++ b/internal/terminal/terminal_test.go
@@ -30,37 +30,49 @@ type fakeRunner struct {
 func (r *fakeRunner) Run(_ context.Context, name string, args ...string) ([]byte, error) {
 	r.calls = append(r.calls, append([]string{name}, args...))
 	if name != "tmux" {
 		return nil, errors.New("unexpected executable")
 	}
 	if reflect.DeepEqual(args, []string{"-S", testServer().Socket, "display-message", "-p", serverFormat}) {
 		return r.server, nil
 	}
 	if reflect.DeepEqual(args, []string{"-S", testServer().Socket, "list-sessions", "-F", sessionFormat}) {
 		return r.sessions, nil
 	}
 	if reflect.DeepEqual(args, []string{"-S", testServer().Socket, "list-panes", "-a", "-F", paneFormat}) {
-		return r.panes, nil
+		lines := strings.Split(strings.TrimSuffix(string(r.panes), "\n"), "\n")
+		for n, line := range lines {
+			fields := strings.Split(line, separator)
+			if len(fields) == 12 {
+				fields[7] = ""
+				lines[n] = strings.Join(fields, separator)
+			}
+		}
+		return []byte(strings.Join(lines, "\n") + "\n"), nil
 	}
 	return nil, fmt.Errorf("unexpected arguments: %v", args)
 }
 
+func (r *fakeRunner) ProcessStartedAt(_ context.Context, _ int) (time.Time, error) {
+	return testNow.Add(-time.Hour), nil
+}
+
 func TestInspectorBuildsSixteenByFourProviderFreeInventory(t *testing.T) {
 	sessions, panes, names := inventoryFixture(16, nil)
 	runner := &fakeRunner{server: serverFixture(), sessions: sessions, panes: panes}
 	observation, err := (Inspector{Runner: runner, Socket: testServer().Socket, BuildIdentitySource: cleanBuildIdentitySource(), Now: func() time.Time { return testNow }}).Inspect(context.Background())
 	if err != nil {
 		t.Fatal(err)
 	}
-	if len(runner.calls) != 3 {
+	if len(runner.calls) != 6 {
 		t.Fatalf("unexpected runner calls: %v", runner.calls)
 	}
 	for _, call := range runner.calls {
 		if len(call) < 4 || call[0] != "tmux" || call[1] != "-S" || call[2] != testServer().Socket {
 			t.Fatalf("ambient tmux command admitted: %v", call)
 		}
 	}
 	if observation.Source != testServer() {
 		t.Fatalf("server identity was not derived from selected server: %+v", observation.Source)
 	}
 	if len(observation.Sessions) != 16 || len(observation.Panes) != 64 {
 		t.Fatalf("sessions=%d panes=%d", len(observation.Sessions), len(observation.Panes))
@@ -591,48 +603,48 @@ func TestStoreRefusesEqualContentSymlinkAsIdempotentRecord(t *testing.T) {
 	if err := os.Rename(path, target); err != nil {
 		t.Fatal(err)
 	}
 	if err := os.Symlink(target, path); err != nil {
 		t.Fatal(err)
 	}
 	if _, err := store.PersistObservation(observation); err == nil || !strings.Contains(err.Error(), "record_path_unsafe") {
 		t.Fatalf("equal-content symlink admitted as idempotent: %v", err)
 	}
 }
 
 func TestContractFixturesCarryExactDerivedIdentities(t *testing.T) {
-	observationData, err := os.ReadFile("../../contracts/fixtures/terminal-observation-v1.json")
+	observationData, err := os.ReadFile("../../contracts/fixtures/terminal-observation-v2.json")
 	if err != nil {
 		t.Fatal(err)
 	}
 	var observation Observation
 	if err := json.Unmarshal(observationData, &observation); err != nil {
 		t.Fatal(err)
 	}
 	identity, err := observationIdentityBytes(observation)
 	if err != nil {
 		t.Fatal(err)
 	}
 	wantObservation, err := derivedID("observation", identity)
 	if err != nil {
 		t.Fatal(err)
 	}
 	if observation.ObservationID != wantObservation {
 		t.Fatalf("observation fixture id=%s want=%s", observation.ObservationID, wantObservation)
 	}
 	if err := observation.Validate(); err != nil {
 		t.Fatal(err)
 	}
 
-	planData, err := os.ReadFile("../../contracts/fixtures/terminal-adoption-plan-v1.json")
+	planData, err := os.ReadFile("../../contracts/fixtures/terminal-adoption-plan-v2.json")
 	if err != nil {
 		t.Fatal(err)
 	}
 	var plan AdoptionPlan
 	if err := json.Unmarshal(planData, &plan); err != nil {
 		t.Fatal(err)
 	}
 	identity, err = adoptionPlanIdentityBytes(plan)
 	if err != nil {
 		t.Fatal(err)
 	}
````

### Exact patch for modified existing files — diff lines 901–1102

New files are included in full in the source sections; this patch records all modifications to pre-existing files. Segments are consecutive and unabridged.

````diff
 	wantPlan, err := derivedID("adoptionplan", identity)
diff --git a/internal/terminal/types.go b/internal/terminal/types.go
index 46b4431..022d9ac 100644
--- a/internal/terminal/types.go
+++ b/internal/terminal/types.go
@@ -8,32 +8,32 @@ import (
 	"encoding/hex"
 	"encoding/json"
 	"errors"
 	"fmt"
 	"path/filepath"
 	"regexp"
 	"sort"
 	"strings"
 	"time"
 )
 
 const (
-	ObservationSchema  = "zeo.terminal-observation/v1"
-	AdoptionPlanSchema = "zeo.terminal-adoption-plan/v1"
+	ObservationSchema  = "zeo.terminal-observation/v2"
+	AdoptionPlanSchema = "zeo.terminal-adoption-plan/v2"
 
 	CredentialUnknown = "UNKNOWN"
 	ControlUnknown    = "UNKNOWN"
 	ProcessPreserve   = "PRESERVE"
 	ObservedUnmanaged = "OBSERVED_UNMANAGED"
-	TmuxReferenceOnly = "TMUX_PANE_PID_AND_START"
+	TmuxReferenceOnly = "TMUX_PANE_PID_AND_OS_START_SECONDS"
 	SeatTagMetadata   = "OBSERVED_METADATA"
 )
 
 type Disposition string
 
 const (
 	DispositionAdopt        Disposition = "ADOPT"
 	DispositionCreateNeeded Disposition = "CREATE_REQUIRED"
 	DispositionConflict     Disposition = "CONFLICT"
 	DispositionUnverifiable Disposition = "UNVERIFIABLE"
 )
 
@@ -45,56 +45,56 @@ var expectedSeatTags = []string{"master", "principal", "sparring", "steward"}
 type ServerIdentity struct {
 	Socket          string    `json:"socket"`
 	PID             int       `json:"pid"`
 	ServerStartedAt time.Time `json:"server_started_at"`
 }
 
 type SessionObservation struct {
 	SessionID   string `json:"session_id"`
 	SessionName string `json:"session_name"`
 }
 
 type PaneObservation struct {
-	SessionID      string    `json:"session_id"`
-	SessionName    string    `json:"session_name"`
-	WindowID       string    `json:"window_id"`
-	WindowName     string    `json:"window_name"`
-	PaneID         string    `json:"pane_id"`
-	SeatTag        string    `json:"seat_tag"`
-	Dead           bool      `json:"dead"`
-	PanePID        int       `json:"pane_pid"`
-	PaneCreatedAt  time.Time `json:"pane_created_at"`
-	PaneTTY        string    `json:"pane_tty"`
-	CurrentCommand string    `json:"current_command"`
-	CurrentPath    string    `json:"current_path"`
+	SessionID            string    `json:"session_id"`
+	SessionName          string    `json:"session_name"`
+	WindowID             string    `json:"window_id"`
+	WindowName           string    `json:"window_name"`
+	PaneID               string    `json:"pane_id"`
+	SeatTag              string    `json:"seat_tag"`
+	Dead                 bool      `json:"dead"`
+	PanePID              int       `json:"pane_pid"`
+	PaneProcessStartedAt time.Time `json:"pane_process_started_at"`
+	PaneTTY              string    `json:"pane_tty"`
+	CurrentCommand       string    `json:"current_command"`
+	CurrentPath          string    `json:"current_path"`
 }
 
 type Observation struct {
 	Schema                     string               `json:"schema"`
 	ObservationID              string               `json:"observation_id"`
 	ObservingRuntimeReleaseSHA string               `json:"observing_runtime_release_sha"`
 	ObservedAt                 time.Time            `json:"observed_at"`
 	Source                     ServerIdentity       `json:"source"`
 	Sessions                   []SessionObservation `json:"sessions"`
 	Panes                      []PaneObservation    `json:"panes"`
 }
 
 type PaneReference struct {
-	SessionID     string    `json:"session_id"`
-	WindowID      string    `json:"window_id"`
-	WindowName    string    `json:"window_name"`
-	PaneID        string    `json:"pane_id"`
-	PanePID       int       `json:"pane_pid"`
-	PaneCreatedAt time.Time `json:"pane_created_at"`
-	PaneTTY       string    `json:"pane_tty"`
+	SessionID            string    `json:"session_id"`
+	WindowID             string    `json:"window_id"`
+	WindowName           string    `json:"window_name"`
+	PaneID               string    `json:"pane_id"`
+	PanePID              int       `json:"pane_pid"`
+	PaneProcessStartedAt time.Time `json:"pane_process_started_at"`
+	PaneTTY              string    `json:"pane_tty"`
 }
 
 type AdoptionPlanEntry struct {
 	SessionName       string          `json:"session_name"`
 	SeatTag           string          `json:"seat_tag"`
 	SeatTagAuthority  string          `json:"seat_tag_authority"`
 	Disposition       Disposition     `json:"disposition"`
 	Reason            string          `json:"reason"`
 	Panes             []PaneReference `json:"panes"`
 	LifecycleState    string          `json:"lifecycle_state"`
 	IdentityAssurance string          `json:"identity_assurance"`
 	CredentialState   string          `json:"credential_state"`
@@ -141,28 +141,28 @@ func (o Observation) Validate() error {
 	sessionNames := map[string]string{}
 	windowSessions := map[string]string{}
 	paneIDs := map[string]bool{}
 	processIdentities := map[string]bool{}
 	for _, session := range o.Sessions {
 		if !opaqueID(session.SessionID, '$') || !safeName(session.SessionName) || sessionIDs[session.SessionID] != "" || sessionNames[session.SessionName] != "" {
 			return errors.New("terminal.observation_session_invalid")
 		}
 		sessionIDs[session.SessionID] = session.SessionName
 		sessionNames[session.SessionName] = session.SessionID
 	}
 	for _, pane := range o.Panes {
-		if sessionIDs[pane.SessionID] != pane.SessionName || !opaqueID(pane.WindowID, '@') || !opaqueID(pane.PaneID, '%') || pane.PanePID < 1 || pane.PaneCreatedAt.IsZero() || pane.PaneCreatedAt.Location() != time.UTC || !safeOptionalText(pane.SeatTag) || !safeOptionalText(pane.WindowName) || !safeText(pane.PaneTTY) || !safeText(pane.CurrentCommand) || !filepath.IsAbs(pane.CurrentPath) {
+		if sessionIDs[pane.SessionID] != pane.SessionName || !opaqueID(pane.WindowID, '@') || !opaqueID(pane.PaneID, '%') || pane.PanePID < 1 || pane.PaneProcessStartedAt.IsZero() || pane.PaneProcessStartedAt.Location() != time.UTC || !safeOptionalText(pane.SeatTag) || !safeOptionalText(pane.WindowName) || !safeText(pane.PaneTTY) || !safeText(pane.CurrentCommand) || !filepath.IsAbs(pane.CurrentPath) {
 			return errors.New("terminal.observation_pane_invalid")
 		}
-		processIdentity := fmt.Sprintf("%d\x00%s\x00%s", pane.PanePID, pane.PaneCreatedAt.Format(time.RFC3339Nano), pane.PaneTTY)
+		processIdentity := fmt.Sprintf("%d\x00%s\x00%s", pane.PanePID, pane.PaneProcessStartedAt.Format(time.RFC3339Nano), pane.PaneTTY)
 		windowSession := pane.SessionID + "\x00" + pane.SessionName
 		if existing := windowSessions[pane.WindowID]; existing != "" && existing != windowSession {
 			return errors.New("terminal.observation_window_identity_conflict")
 		}
 		if paneIDs[pane.PaneID] || processIdentities[processIdentity] {
 			return errors.New("terminal.observation_pane_identity_aliased")
 		}
 		windowSessions[pane.WindowID] = windowSession
 		paneIDs[pane.PaneID] = true
 		processIdentities[processIdentity] = true
 	}
 	identity, err := observationIdentityBytes(o)
@@ -203,25 +203,25 @@ func (p AdoptionPlan) Validate() error {
 		case DispositionCreateNeeded:
 			if len(entry.Panes) != 0 {
 				return errors.New("terminal.adoption_plan_create_identity_invalid")
 			}
 		case DispositionConflict, DispositionUnverifiable:
 		default:
 			return errors.New("terminal.adoption_plan_disposition_invalid")
 		}
 		if entry.SeatTag == "" && entry.Disposition != DispositionConflict {
 			return errors.New("terminal.adoption_plan_entry_invalid")
 		}
 		for _, pane := range entry.Panes {
-			if !opaqueID(pane.SessionID, '$') || !opaqueID(pane.WindowID, '@') || !safeOptionalText(pane.WindowName) || !opaqueID(pane.PaneID, '%') || pane.PanePID < 1 || pane.PaneCreatedAt.IsZero() || pane.PaneCreatedAt.Location() != time.UTC || !safeText(pane.PaneTTY) {
+			if !opaqueID(pane.SessionID, '$') || !opaqueID(pane.WindowID, '@') || !safeOptionalText(pane.WindowName) || !opaqueID(pane.PaneID, '%') || pane.PanePID < 1 || pane.PaneProcessStartedAt.IsZero() || pane.PaneProcessStartedAt.Location() != time.UTC || !safeText(pane.PaneTTY) {
 				return errors.New("terminal.adoption_plan_pane_invalid")
 			}
 		}
 	}
 	identity, err := adoptionPlanIdentityBytes(p)
 	if err != nil {
 		return errors.New("terminal.adoption_plan_digest_invalid")
 	}
 	want, err := derivedID("adoptionplan", identity)
 	if err != nil || !recordID.MatchString(p.PlanID) || p.PlanID != want {
 		return errors.New("terminal.adoption_plan_digest_invalid")
 	}
@@ -251,25 +251,25 @@ func adoptionPlanIdentityBytes(p AdoptionPlan) ([]byte, error) {
 	p.PlanID = ""
 	return json.Marshal(p)
 }
 
 func derivedID(prefix string, data []byte) (string, error) {
 	digest := sha256.Sum256(data)
 	return prefix + "_" + hex.EncodeToString(digest[:]), nil
 }
 
 func sessionKey(s SessionObservation) string { return s.SessionName + "\x00" + s.SessionID }
 
 func paneKey(p PaneObservation) string {
-	return strings.Join([]string{p.SessionName, p.SeatTag, p.PaneID, fmt.Sprint(p.PanePID), p.PaneCreatedAt.Format(time.RFC3339Nano)}, "\x00")
+	return strings.Join([]string{p.SessionName, p.SeatTag, p.PaneID, fmt.Sprint(p.PanePID), p.PaneProcessStartedAt.Format(time.RFC3339Nano)}, "\x00")
 }
 
 func planEntryKey(e AdoptionPlanEntry) string {
 	return e.SessionName + "\x00" + e.SeatTag + "\x00" + string(e.Disposition)
 }
 
 func safeName(value string) bool {
 	return safeText(value) && value != "." && value != ".." && !strings.ContainsAny(value, "/\\")
 }
 
 func safeText(value string) bool {
 	return value != "" && strings.TrimSpace(value) == value && !strings.ContainsAny(value, "\x00\n\r")
````

### Actual operator-run log: `terminal-commit-options-verify-01.log`

Original SHA-256: `682dfd8b0d38d0b4dc0d01eb92a19bedd3b5e633be05205a9d7d9f24907f0ec9`. ANSI terminal escapes removed for display; no result lines omitted. This is implementer-provided evidence, not an independent run.

````text
project registry valid
  zeo-runtime: ACTIVE (verify-runtime, verify-projects)
  zeo-app: PLANNED (verify-app)
Running Python doctrine gate...

[1/5] format-check
Checking formatting with ruff...
169 files already formatted

[2/5] lint
Running ruff linter...
All checks passed!

[3/5] release-fragment
release-fragment: minor covers 14 public path(s)

[4/5] test
Running pytest suite via uv...
........................................................................ [  6%]
........................................................................ [ 12%]
........................................................................ [ 18%]
........................................................................ [ 24%]
...s.................................................................... [ 31%]
........................................................................ [ 37%]
........................................................................ [ 43%]
........................................................................ [ 49%]
........................................................................ [ 56%]
........................................................................ [ 62%]
........................................................................ [ 68%]
........................................................................ [ 74%]
........................................................................ [ 80%]
........................................................................ [ 87%]
........................................................................ [ 93%]
........................................................................ [ 99%]
.....                                                                    [100%]
=========================== short test summary info ============================
SKIPPED [1] tests/test_digest_item4.py:187: sibling org repo's tools/hooks/zeo-digest.sh not found - structural tests above still cover the port
1156 passed, 1 skipped in 59.52s

[5/5] Python distribution coexistence
Building source distribution...
Building wheel from source distribution...
Successfully built /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-zm94652e/dist/zero_employee-0.12.0.tar.gz
Successfully built /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-zm94652e/dist/zero_employee-0.12.0-py3-none-any.whl
Using CPython 3.12.13
Creating virtual environment at: /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-zm94652e/venv
Activate with: source /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-zm94652e/venv/bin/activate
Using Python 3.12.13 environment at: /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-zm94652e/venv
Resolved 21 packages in 60ms
Prepared 1 package in 5ms
Installed 21 packages in 30ms
 + annotated-doc==0.0.5
 + annotated-types==0.8.0
 + certifi==2026.7.22
 + charset-normalizer==3.5.1
 + idna==3.19
 + markdown-it-py==4.2.0
 + mdurl==0.1.2
 + pydantic==2.13.5
 + pydantic-core==2.46.5
 + pygments==2.21.0
 + pyyaml==6.0.3
 + regex==2026.9.3
 + requests==2.34.2
 + rich==15.0.0
 + shellingham==1.5.4
 + tiktoken==0.14.0
 + typer==0.27.2
 + typing-extensions==4.16.0
 + typing-inspection==0.4.4
 + urllib3==2.7.0
 + zero-employee==0.12.0 (from file:///var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/zeo-python-dist-zm94652e/dist/zero_employee-0.12.0-py3-none-any.whl)
0.12.0
python-distribution: wheel/sdist isolated; installed zeo entry point works

=== make verify-python GREEN ===
Running Go Unit 1 gate...
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	2.888s
ok  	github.com/zeroemployeeorg/zero-employee/contracts	(cached)
ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	(cached)
ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	(cached)
ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	(cached)
ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	(cached)
ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	(cached)
ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	(cached)
ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	(cached)
ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	(cached)
ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	(cached)
ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	(cached)
ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	(cached)
ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	(cached)
ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	(cached)
ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	(cached)
?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	(cached)
ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	(cached)
ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	3.845s
ok  	github.com/zeroemployeeorg/zero-employee/internal/service	(cached)
ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	(cached)
ok  	github.com/zeroemployeeorg/zero-employee/internal/store	(cached)
ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	(cached)
ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	1.760s
=== make verify-go GREEN ===

=== make verify GREEN (registry + active projects) ===
````

