## Self-contained implementation packet — Part 06/14

Snapshot: `aae7fb06ce0f774e843da521619ed60a3a16caf0`. All source and evidence in this comment are inline; repository access is unnecessary to read them. Source identifiers locate files in the issue-body index. Older comments are historical; the updated issue body defines the current review scope.

### S031 — `internal/terminal/terminal_test.go` — lines 501–745, segment 3/3

Full-file SHA-256: `952605077bb22134d33b1e7e0507392a893677839f3888fdc58d1a88ad189231`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
		t.Run(tc.name, func(t *testing.T) {
			source := tc.source
			if source.Socket == "" {
				source = testServer()
			}
			release := tc.release
			if release == "" {
				release = testReleaseSHA
			}
			_, changedPanes, _ := inventoryFixture(1, tc.edit)
			current, parseErr := ParseObservation(source, release, testNow.Add(2*time.Minute), sessions, changedPanes)
			if parseErr != nil {
				t.Fatal(parseErr)
			}
			now := tc.now
			if now.IsZero() {
				now = testNow.Add(3 * time.Minute)
			}
			if _, err := store.Status(plan.PlanID, current, now); err == nil {
				t.Fatal("changed or stale current observation admitted")
			}
		})
	}
}

func TestPlanPersistenceRequiresStoredExactObservation(t *testing.T) {
	root := canonicalTestRoot(t)
	sessions, panes, names := inventoryFixture(1, nil)
	observation, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	plan, err := BuildAdoptionPlan(observation, names, testNow.Add(time.Minute), 5*time.Minute)
	if err != nil {
		t.Fatal(err)
	}
	store := Store{Root: root}
	if _, err := store.PersistPlan(plan); err == nil {
		t.Fatal("plan persisted without its exact observation")
	}
	if _, err := os.Lstat(filepath.Join(root, "terminal")); !errors.Is(err, os.ErrNotExist) {
		t.Fatalf("refusal mutated store: %v", err)
	}
}

func TestStoreRefusesFilenameContentIdentityMismatch(t *testing.T) {
	root := canonicalTestRoot(t)
	sessions, panes, names := inventoryFixture(1, nil)
	observationA, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	observationB, err := ParseObservation(testServer(), testReleaseSHA, testNow.Add(time.Second), sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	planA, err := BuildAdoptionPlan(observationA, names, testNow.Add(time.Minute), 5*time.Minute)
	if err != nil {
		t.Fatal(err)
	}
	planB, err := BuildAdoptionPlan(observationB, names, testNow.Add(time.Minute), 5*time.Minute)
	if err != nil {
		t.Fatal(err)
	}
	store := Store{Root: root}
	if _, err := store.PersistObservation(observationB); err != nil {
		t.Fatal(err)
	}
	if _, err := store.PersistPlan(planB); err != nil {
		t.Fatal(err)
	}
	observationBData, _ := canonicalJSON(observationB)
	observationAPath := filepath.Join(root, "terminal", "observations", observationA.ObservationID+".json")
	if err := os.WriteFile(observationAPath, observationBData, 0o600); err != nil {
		t.Fatal(err)
	}
	if _, err := store.Observation(observationA.ObservationID); err == nil || !strings.Contains(err.Error(), "filename_identity_mismatch") {
		t.Fatalf("observation B at path A admitted: %v", err)
	}
	planBData, _ := canonicalJSON(planB)
	planAPath := filepath.Join(root, "terminal", "adoption-plans", planA.PlanID+".json")
	if err := os.WriteFile(planAPath, planBData, 0o600); err != nil {
		t.Fatal(err)
	}
	if _, err := store.Plan(planA.PlanID); err == nil || !strings.Contains(err.Error(), "filename_identity_mismatch") {
		t.Fatalf("plan B at path A admitted: %v", err)
	}
}

func TestStoreRefusesEqualContentSymlinkAsIdempotentRecord(t *testing.T) {
	root := canonicalTestRoot(t)
	sessions, panes, _ := inventoryFixture(1, nil)
	observation, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	store := Store{Root: root}
	if _, err := store.PersistObservation(observation); err != nil {
		t.Fatal(err)
	}
	path := filepath.Join(root, "terminal", "observations", observation.ObservationID+".json")
	target := filepath.Join(root, "equal-content.json")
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
	observationData, err := os.ReadFile("../../contracts/fixtures/terminal-observation-v2.json")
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

	planData, err := os.ReadFile("../../contracts/fixtures/terminal-adoption-plan-v2.json")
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
	wantPlan, err := derivedID("adoptionplan", identity)
	if err != nil {
		t.Fatal(err)
	}
	if plan.PlanID != wantPlan {
		t.Fatalf("plan fixture id=%s want=%s", plan.PlanID, wantPlan)
	}
	if err := plan.Validate(); err != nil {
		t.Fatal(err)
	}
	if err := plan.ValidateAgainst(observation); err != nil {
		t.Fatal(err)
	}
}

func inventoryFixture(count int, edit func(int, string, []string) []string) ([]byte, []byte, []string) {
	var sessions []string
	var panes []string
	var names []string
	for index := 0; index < count; index++ {
		name := fmt.Sprintf("team-%02d", index)
		names = append(names, name)
		sessions = append(sessions, strings.Join([]string{fmt.Sprintf("$%d", index+1), name}, separator))
		for seatIndex, seat := range expectedSeatTags {
			fields := paneFields(index, seat, seatIndex)
			if edit != nil {
				fields = edit(index, seat, fields)
			}
			if fields != nil {
				panes = append(panes, strings.Join(fields, separator))
			}
		}
	}
	sort.Strings(names)
	return []byte(strings.Join(sessions, "\n") + "\n"), []byte(strings.Join(panes, "\n") + "\n"), names
}

func paneFields(sessionIndex int, seat string, paneOffset int) []string {
	paneNumber := sessionIndex*10 + paneOffset + 1
	return []string{
		fmt.Sprintf("$%d", sessionIndex+1), fmt.Sprintf("team-%02d", sessionIndex), fmt.Sprintf("@%d", sessionIndex+1), fmt.Sprintf("%%%d", paneNumber), seat,
		"0", fmt.Sprint(10000 + paneNumber), fmt.Sprint(testNow.Add(-time.Hour).Unix()), fmt.Sprintf("/dev/ttys%03d", paneNumber), "zsh", fmt.Sprintf("/work/team-%02d", sessionIndex), "team",
	}
}

func testServer() ServerIdentity {
	return ServerIdentity{Socket: "/private/tmp/tmux-501/default", PID: 37351, ServerStartedAt: time.Unix(1780000000, 0).UTC()}
}

func serverFixture() []byte {
	return []byte(fmt.Sprintf("%d%s%d\n", testServer().PID, separator, testServer().ServerStartedAt.Unix()))
}

func cleanBuildIdentitySource() buildidentity.Source {
	return buildidentity.SourceFunc(func() buildidentity.Identity {
		return buildidentity.Identity{Revision: testReleaseSHA, Available: true}
	})
}

func editSeat(wantSeat string, field int, value string) func(int, string, []string) []string {
	return func(_ int, seat string, fields []string) []string {
		if seat == wantSeat {
			fields[field] = value
		}
		return fields
	}
}

func removeSeat(wantSeat string) func(int, string, []string) []string {
	return func(_ int, seat string, fields []string) []string {
		if seat == wantSeat {
			return nil
		}
		return fields
	}
}

func canonicalTestRoot(t *testing.T) string {
	t.Helper()
	root, err := filepath.EvalSymlinks(t.TempDir())
	if err != nil {
		t.Fatal(err)
	}
	return root
}

func findEntry(t *testing.T, plan AdoptionPlan, session, seat string) AdoptionPlanEntry {
	t.Helper()
	for _, entry := range plan.Entries {
		if entry.SessionName == session && entry.SeatTag == seat {
			return entry
		}
	}
	t.Fatalf("missing entry %s/%s", session, seat)
	return AdoptionPlanEntry{}
}
```

### S032 — `internal/terminal/types.go` — lines 1–250, segment 1/2

Full-file SHA-256: `85e5429b53613f0d2fcee10ea7ab86b280724bb34131bccdf6af42946b89fcf9`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
// Package terminal records provider-free observations of inherited terminal
// processes. Its records are evidence only: they confer no lifecycle,
// credential, provider, binding, or control authority.
package terminal

import (
	"crypto/sha256"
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
	ObservationSchema  = "zeo.terminal-observation/v2"
	AdoptionPlanSchema = "zeo.terminal-adoption-plan/v2"

	CredentialUnknown = "UNKNOWN"
	ControlUnknown    = "UNKNOWN"
	ProcessPreserve   = "PRESERVE"
	ObservedUnmanaged = "OBSERVED_UNMANAGED"
	TmuxReferenceOnly = "TMUX_PANE_PID_AND_OS_START_SECONDS"
	SeatTagMetadata   = "OBSERVED_METADATA"
)

type Disposition string

const (
	DispositionAdopt        Disposition = "ADOPT"
	DispositionCreateNeeded Disposition = "CREATE_REQUIRED"
	DispositionConflict     Disposition = "CONFLICT"
	DispositionUnverifiable Disposition = "UNVERIFIABLE"
)

var recordID = regexp.MustCompile(`^(observation|adoptionplan)_[0-9a-f]{64}$`)
var releaseSHA = regexp.MustCompile(`^[0-9a-f]{40}$`)

var expectedSeatTags = []string{"master", "principal", "sparring", "steward"}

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
	SessionID            string    `json:"session_id"`
	SessionName          string    `json:"session_name"`
	WindowID             string    `json:"window_id"`
	WindowName           string    `json:"window_name"`
	PaneID               string    `json:"pane_id"`
	SeatTag              string    `json:"seat_tag"`
	Dead                 bool      `json:"dead"`
	PanePID              int       `json:"pane_pid"`
	PaneProcessStartedAt time.Time `json:"pane_process_started_at"`
	PaneTTY              string    `json:"pane_tty"`
	CurrentCommand       string    `json:"current_command"`
	CurrentPath          string    `json:"current_path"`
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
	SessionID            string    `json:"session_id"`
	WindowID             string    `json:"window_id"`
	WindowName           string    `json:"window_name"`
	PaneID               string    `json:"pane_id"`
	PanePID              int       `json:"pane_pid"`
	PaneProcessStartedAt time.Time `json:"pane_process_started_at"`
	PaneTTY              string    `json:"pane_tty"`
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
	ControlState      string          `json:"control_state"`
}

type AdoptionPlan struct {
	Schema             string              `json:"schema"`
	PlanID             string              `json:"plan_id"`
	ObservationID      string              `json:"observation_id"`
	Source             ServerIdentity      `json:"source"`
	PlannedAt          time.Time           `json:"planned_at"`
	MaximumAgeSeconds  int64               `json:"maximum_age_seconds"`
	ExpectedSessions   []string            `json:"expected_sessions"`
	ProcessDisposition string              `json:"process_disposition"`
	Entries            []AdoptionPlanEntry `json:"entries"`
}

type PersistResult struct {
	ID         string `json:"id"`
	Idempotent bool   `json:"idempotent"`
}

type Status struct {
	Plan               AdoptionPlan `json:"plan"`
	PlannedObservation Observation  `json:"planned_observation"`
	CurrentObservation Observation  `json:"current_observation"`
	ValidatedAt        time.Time    `json:"validated_at"`
}

func (o Observation) Validate() error {
	if o.Schema != ObservationSchema || !releaseSHA.MatchString(o.ObservingRuntimeReleaseSHA) || o.ObservedAt.IsZero() || o.ObservedAt.Location() != time.UTC {
		return errors.New("terminal.observation_identity_invalid")
	}
	if err := o.Source.validate(); err != nil {
		return err
	}
	if len(o.Sessions) == 0 || len(o.Panes) == 0 || !sort.SliceIsSorted(o.Sessions, func(i, j int) bool {
		return sessionKey(o.Sessions[i]) < sessionKey(o.Sessions[j])
	}) || !sort.SliceIsSorted(o.Panes, func(i, j int) bool { return paneKey(o.Panes[i]) < paneKey(o.Panes[j]) }) {
		return errors.New("terminal.observation_noncanonical_order")
	}
	sessionIDs := map[string]string{}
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
		if sessionIDs[pane.SessionID] != pane.SessionName || !opaqueID(pane.WindowID, '@') || !opaqueID(pane.PaneID, '%') || pane.PanePID < 1 || pane.PaneProcessStartedAt.IsZero() || pane.PaneProcessStartedAt.Location() != time.UTC || !safeOptionalText(pane.SeatTag) || !safeOptionalText(pane.WindowName) || !safeText(pane.PaneTTY) || !safeText(pane.CurrentCommand) || !filepath.IsAbs(pane.CurrentPath) {
			return errors.New("terminal.observation_pane_invalid")
		}
		processIdentity := fmt.Sprintf("%d\x00%s\x00%s", pane.PanePID, pane.PaneProcessStartedAt.Format(time.RFC3339Nano), pane.PaneTTY)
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
	if err != nil {
		return errors.New("terminal.observation_digest_invalid")
	}
	want, err := derivedID("observation", identity)
	if err != nil || !recordID.MatchString(o.ObservationID) || o.ObservationID != want {
		return errors.New("terminal.observation_digest_invalid")
	}
	return nil
}

func (p AdoptionPlan) Validate() error {
	if p.Schema != AdoptionPlanSchema || p.PlannedAt.IsZero() || p.PlannedAt.Location() != time.UTC || p.MaximumAgeSeconds < 1 || p.ProcessDisposition != ProcessPreserve || !recordID.MatchString(p.ObservationID) || len(p.ExpectedSessions) == 0 || len(p.Entries) == 0 {
		return errors.New("terminal.adoption_plan_identity_invalid")
	}
	if err := p.Source.validate(); err != nil {
		return err
	}
	if !sort.StringsAreSorted(p.ExpectedSessions) || hasDuplicateStrings(p.ExpectedSessions) || !sort.SliceIsSorted(p.Entries, func(i, j int) bool { return planEntryKey(p.Entries[i]) < planEntryKey(p.Entries[j]) }) {
		return errors.New("terminal.adoption_plan_noncanonical_order")
	}
	for _, session := range p.ExpectedSessions {
		if !safeName(session) {
			return errors.New("terminal.adoption_plan_session_invalid")
		}
	}
	for _, entry := range p.Entries {
		if !safeName(entry.SessionName) || !safeOptionalText(entry.SeatTag) || entry.SeatTagAuthority != SeatTagMetadata || !safeText(entry.Reason) || entry.LifecycleState != ObservedUnmanaged || entry.IdentityAssurance != TmuxReferenceOnly || entry.CredentialState != CredentialUnknown || entry.ControlState != ControlUnknown {
			return errors.New("terminal.adoption_plan_entry_invalid")
		}
		switch entry.Disposition {
		case DispositionAdopt:
			if len(entry.Panes) != 1 || entry.SeatTag == "" || entry.Panes[0].WindowName != "team" {
				return errors.New("terminal.adoption_plan_adopt_identity_invalid")
			}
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
			if !opaqueID(pane.SessionID, '$') || !opaqueID(pane.WindowID, '@') || !safeOptionalText(pane.WindowName) || !opaqueID(pane.PaneID, '%') || pane.PanePID < 1 || pane.PaneProcessStartedAt.IsZero() || pane.PaneProcessStartedAt.Location() != time.UTC || !safeText(pane.PaneTTY) {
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
	return nil
}

func (s ServerIdentity) validate() error {
	if err := validateSocket(s.Socket); err != nil || s.PID < 1 || s.ServerStartedAt.IsZero() || s.ServerStartedAt.Location() != time.UTC {
		return errors.New("terminal.tmux_server_identity_invalid")
	}
	return nil
}

func validateSocket(socket string) error {
	if !filepath.IsAbs(socket) || filepath.Clean(socket) != socket {
		return errors.New("terminal.tmux_socket_invalid")
	}
	return nil
}

func observationIdentityBytes(o Observation) ([]byte, error) {
	o.ObservationID = ""
	return json.Marshal(o)
}

func adoptionPlanIdentityBytes(p AdoptionPlan) ([]byte, error) {
```

### S032 — `internal/terminal/types.go` — lines 251–301, segment 2/2

Full-file SHA-256: `85e5429b53613f0d2fcee10ea7ab86b280724bb34131bccdf6af42946b89fcf9`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
	p.PlanID = ""
	return json.Marshal(p)
}

func derivedID(prefix string, data []byte) (string, error) {
	digest := sha256.Sum256(data)
	return prefix + "_" + hex.EncodeToString(digest[:]), nil
}

func sessionKey(s SessionObservation) string { return s.SessionName + "\x00" + s.SessionID }

func paneKey(p PaneObservation) string {
	return strings.Join([]string{p.SessionName, p.SeatTag, p.PaneID, fmt.Sprint(p.PanePID), p.PaneProcessStartedAt.Format(time.RFC3339Nano)}, "\x00")
}

func planEntryKey(e AdoptionPlanEntry) string {
	return e.SessionName + "\x00" + e.SeatTag + "\x00" + string(e.Disposition)
}

func safeName(value string) bool {
	return safeText(value) && value != "." && value != ".." && !strings.ContainsAny(value, "/\\")
}

func safeText(value string) bool {
	return value != "" && strings.TrimSpace(value) == value && !strings.ContainsAny(value, "\x00\n\r")
}

func safeOptionalText(value string) bool {
	return value == "" || safeText(value)
}

func opaqueID(value string, prefix byte) bool {
	if len(value) < 2 || value[0] != prefix {
		return false
	}
	for _, r := range value[1:] {
		if r < '0' || r > '9' {
			return false
		}
	}
	return true
}

func hasDuplicateStrings(values []string) bool {
	for i := 1; i < len(values); i++ {
		if values[i] == values[i-1] {
			return true
		}
	}
	return false
}
```

### S033 — `cmd/zeo/main.go` — lines 1–250, segment 1/3

Full-file SHA-256: `25891c50c4d7001b13203457589c9d8a1d5b3cef2a4ff4823286890c6a2ab5d9`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package main

import (
	"context"
	"encoding/json"
	"errors"
	"flag"
	"fmt"
	"os"
	"os/signal"
	"path/filepath"
	"strings"
	"syscall"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/domain"
	"github.com/zeroemployeeorg/zero-employee/internal/lifecycle"
	"github.com/zeroemployeeorg/zero-employee/internal/migrate"
	"github.com/zeroemployeeorg/zero-employee/internal/service"
	"github.com/zeroemployeeorg/zero-employee/internal/service/launchd"
)

func main() {
	if err := run(os.Args[1:]); err != nil {
		fmt.Fprintln(os.Stderr, "zeo:", err)
		var commandExit commandExitError
		if errors.As(err, &commandExit) {
			os.Exit(commandExit.code)
		}
		os.Exit(1)
	}
}

func run(args []string) error {
	if tool := filepath.Base(os.Args[0]); tool == "git" || tool == "gh" {
		return terminalTool(tool, args)
	}
	if len(args) == 0 {
		return errors.New("usage: zeo daemon <run|install|start|stop|status>")
	}
	switch args[0] {
	case "daemon":
		return daemon(args[1:])
	case "debug":
		return debug(args[1:])
	case "migrate":
		return migrateCommand(args[1:])
	case "organization":
		return organizationCommand(args[1:])
	case "actor":
		return actorCommand(args[1:])
	case "terminal":
		return terminalCommand(args[1:])
	case "autonomy":
		return autonomyCommand(args[1:])
	case "capability":
		return capabilityCommand(args[1:])
	case "knowledge":
		return knowledgeCommand(args[1:])
	case "delivery":
		return deliveryCommand(args[1:])
	case "ci":
		return ciCommand(args[1:])
	case "evaluate", "persist-authorization", "prepare-merge", "certify-post-merge":
		return governanceCommand(args)
	case "--version", "version":
		fmt.Println("zeo-go unit2a")
		return nil
	default:
		return fmt.Errorf("unknown command %q", args[0])
	}
}

func actorCommand(args []string) error {
	if len(args) < 2 {
		return errors.New("usage: zeo actor <admission|session|endpoint|control> <prepare|allocate-codex|launch|status|list>")
	}
	switch args[0] + "." + args[1] {
	case "admission.reserve":
		flags := flag.NewFlagSet("actor admission reserve", flag.ContinueOnError)
		root := flags.String("runtime-root", "", "exact organization runtime root")
		path := flags.String("file", "", "absolute secret-free production reservation request")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if !filepath.IsAbs(*root) || !filepath.IsAbs(*path) {
			return errors.New("actor admission reserve requires absolute --runtime-root and --file")
		}
		request, err := lifecycle.LoadProductionReservationRequest(*path)
		if err != nil {
			return err
		}
		if request.RuntimeRoot != *root {
			return errors.New("actor admission reserve runtime root mismatch")
		}
		return callActor(*root, "lifecycle.admission.reserve", request)
	case "admission.prepare":
		flags := flag.NewFlagSet("actor admission prepare", flag.ContinueOnError)
		root := flags.String("runtime-root", "", "exact organization runtime root")
		path := flags.String("file", "", "absolute secret-free production triad admission plan")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if !filepath.IsAbs(*root) || !filepath.IsAbs(*path) {
			return errors.New("actor admission prepare requires absolute --runtime-root and --file")
		}
		plan, err := lifecycle.LoadProductionAdmissionPlan(*path)
		if err != nil {
			return err
		}
		if err := plan.VerifyCodexAllocation(); err != nil {
			return err
		}
		if plan.RuntimeRoot != *root {
			return errors.New("actor admission prepare runtime root mismatch")
		}
		if err := plan.VerifyReservation(); err != nil {
			return err
		}
		data, err := json.Marshal(plan)
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	case "admission.apply":
		flags := flag.NewFlagSet("actor admission apply", flag.ContinueOnError)
		root := flags.String("runtime-root", "", "exact organization runtime root")
		path := flags.String("file", "", "absolute independently reviewed production triad admission plan")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if !filepath.IsAbs(*root) || !filepath.IsAbs(*path) {
			return errors.New("actor admission apply requires absolute --runtime-root and --file")
		}
		plan, err := lifecycle.LoadProductionAdmissionPlan(*path)
		if err != nil {
			return err
		}
		if plan.RuntimeRoot != *root {
			return errors.New("actor admission apply runtime root mismatch")
		}
		return callActor(*root, "lifecycle.admission.apply", plan)
	case "session.allocate-codex":
		flags := flag.NewFlagSet("actor session allocate-codex", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		allocationID := flags.String("allocation", "", "exact codexallocation idempotency identity")
		worktree := flags.String("worktree", "", "absolute worktree for the fresh Codex thread")
		approvalPolicy := flags.String("approval-policy", "", "explicit Codex app-server approval policy")
		sandbox := flags.String("sandbox", "", "explicit Codex app-server sandbox mode")
		requestedAtText := flags.String("requested-at", "", "exact RFC3339 allocation intent time")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *allocationID == "" || !filepath.IsAbs(*worktree) || *approvalPolicy == "" || *sandbox == "" || *requestedAtText == "" {
			return errors.New("actor session allocate-codex requires --allocation, --requested-at, --approval-policy, --sandbox, and absolute --worktree")
		}
		requestedAt, err := time.Parse(time.RFC3339Nano, *requestedAtText)
		if err != nil {
			return errors.New("actor session allocate-codex --requested-at must be RFC3339")
		}
		intent := lifecycle.CodexAllocationIntent{SchemaVersion: lifecycle.SchemaVersion, AllocationID: *allocationID, Worktree: *worktree, ApprovalPolicy: *approvalPolicy, Sandbox: *sandbox, RequestedAt: requestedAt.UTC()}
		return callActor(*root, "lifecycle.codex.allocate", intent)
	case "endpoint.launch":
		flags := flag.NewFlagSet("actor endpoint launch", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		provider := flags.String("provider", "", "exact provider: claude-code or codex")
		endpointID := flags.String("endpoint", "", "exact endpoint id")
		controllerID := flags.String("controller", "", "exact controller id")
		organizationID := flags.String("organization", "", "organization id")
		projectID := flags.String("project", "", "project id")
		seat := flags.String("seat", "", "stable seat")
		bindingID := flags.String("binding", "", "occupied binding id")
		runtimeID := flags.String("runtime", "", "runtime id recorded by the occupied binding")
		bindingRoot := flags.String("binding-root", "", "absolute Unit 2D-I binding journal root")
		capsuleID := flags.String("capsule", "", "launch-bound identity capsule")
		externalSubject := flags.Int64("external-subject", 0, "numeric external subject recorded by the binding")
		declaredSeats := flags.String("declared-seats", "", "comma-separated governed project seats")
		epoch := flags.Uint64("epoch", 0, "binding lease epoch")
		worktree := flags.String("worktree", "", "absolute actor worktree")
		agent := flags.String("agent", "", "installed Claude agent name")
		sessionID := flags.String("provider-session", "", "exact provider session UUID")
		ownership := flags.Duration("ownership-ttl", 0, "exact controller ownership lease")
		contextWindow := flags.Int64("context-window-tokens", 0, "governed context capacity; required when provider does not report it")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *provider == "" || *endpointID == "" || *controllerID == "" || *organizationID == "" || *projectID == "" || *seat == "" || *bindingID == "" || *runtimeID == "" || *bindingRoot == "" || *capsuleID == "" || *externalSubject <= 0 || *declaredSeats == "" || *epoch == 0 || *worktree == "" || *sessionID == "" || *ownership <= 0 {
			return errors.New("actor endpoint launch requires exact organization, project, seat, binding, runtime, binding-root, capsule, external-subject, epoch, and worktree facts")
		}
		if !filepath.IsAbs(*worktree) || !filepath.IsAbs(*bindingRoot) {
			return errors.New("actor endpoint worktree and binding-root must be absolute")
		}
		now := time.Now().UTC()
		endpoint := lifecycle.ActorEndpoint{
			SchemaVersion: lifecycle.SchemaVersion, EndpointID: *endpointID, OrganizationID: *organizationID,
			ProjectID: *projectID, Seat: *seat, BindingID: *bindingID, LeaseEpoch: *epoch, RuntimeID: *runtimeID,
			BindingRoot: *bindingRoot, DeclaredSeats: strings.Split(*declaredSeats, ","), CapsuleID: *capsuleID, ExternalSubjectID: *externalSubject,
			Provider: lifecycle.Provider(*provider), ProviderSessionID: *sessionID, Mode: lifecycle.ModeManagedStdio,
			ControllerID: *controllerID, Generation: 1, Worktree: *worktree, Agent: *agent,
			Capabilities: lifecycle.EndpointCapabilities{InjectIdleTurn: lifecycle.CapabilitySupported, ObserveAcceptance: lifecycle.CapabilitySupported, ObserveConsumption: lifecycle.CapabilitySupported, ObserveContext: lifecycle.CapabilitySupported, SteerActiveTurn: lifecycle.CapabilityUnknown, TerminateSession: lifecycle.CapabilitySupported},
			State:        lifecycle.EndpointActive, RegisteredAt: now, OwnershipExpiresAt: now.Add(*ownership), ContextWindowTokens: *contextWindow,
		}
		return callActor(*root, "lifecycle.endpoint.register", endpoint)
	case "endpoint.list":
		flags := flag.NewFlagSet("actor endpoint list", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.endpoint.list", map[string]any{})
	case "roster.show":
		flags := flag.NewFlagSet("actor roster show", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.roster", map[string]any{})
	case "context.observe":
		flags := flag.NewFlagSet("actor context observe", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		endpoint := flags.String("endpoint", "", "managed endpoint id")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *endpoint == "" {
			return errors.New("actor context observe requires --endpoint")
		}
		return callActor(*root, "lifecycle.context.observe", map[string]any{"endpoint_id": *endpoint})
	case "control.issue":
		flags := flag.NewFlagSet("actor control issue", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		endpoint := flags.String("endpoint", "", "managed endpoint id")
		kind := flags.String("kind", string(lifecycle.CommandStatusProbe), "lifecycle command kind")
		authority := flags.String("authority", "", "exact policy or decision reference")
		instruction := flags.String("instruction", "", "bounded instruction")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *endpoint == "" || *authority == "" || *instruction == "" {
			return errors.New("actor control issue requires --endpoint --authority and --instruction")
		}
		return callActor(*root, "lifecycle.control.issue", map[string]any{"endpoint_id": *endpoint, "kind": lifecycle.CommandKind(*kind), "authority_ref": *authority, "instruction": *instruction})
	case "control.status":
		flags := flag.NewFlagSet("actor control status", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		commandID := flags.String("command", "", "lifecycle command id")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
```

### S033 — `cmd/zeo/main.go` — lines 251–500, segment 2/3

Full-file SHA-256: `25891c50c4d7001b13203457589c9d8a1d5b3cef2a4ff4823286890c6a2ab5d9`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
		if *commandID == "" {
			return errors.New("actor control status requires --command")
		}
		return callActor(*root, "lifecycle.control.status", map[string]any{"command_id": *commandID})
	case "control.list":
		flags := flag.NewFlagSet("actor control list", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.control.list", map[string]any{})
	case "rotation.create":
		flags := flag.NewFlagSet("actor rotation create", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		file := flags.String("file", "", "rotation plan JSON")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *file == "" {
			return errors.New("actor rotation create requires --file")
		}
		data, err := os.ReadFile(*file)
		if err != nil {
			return err
		}
		var plan lifecycle.RotationPlan
		if err := json.Unmarshal(data, &plan); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.rotation.create", plan)
	case "rotation.status":
		flags := flag.NewFlagSet("actor rotation status", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		rotation := flags.String("rotation", "", "rotation id")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *rotation == "" {
			return errors.New("actor rotation status requires --rotation")
		}
		return callActor(*root, "lifecycle.rotation.status", map[string]any{"rotation_id": *rotation})
	case "rotation.list":
		flags := flag.NewFlagSet("actor rotation list", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.rotation.list", map[string]any{})
	case "supervision.create":
		flags := flag.NewFlagSet("actor supervision create", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		file := flags.String("file", "", "supervision policy JSON")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *file == "" {
			return errors.New("actor supervision create requires --file")
		}
		data, err := os.ReadFile(*file)
		if err != nil {
			return err
		}
		var policy lifecycle.SupervisionPolicy
		if err := json.Unmarshal(data, &policy); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.supervision.create", policy)
	case "supervision.status":
		flags := flag.NewFlagSet("actor supervision status", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		policyID := flags.String("policy", "", "supervision policy id")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		if *policyID == "" {
			return errors.New("actor supervision status requires --policy")
		}
		return callActor(*root, "lifecycle.supervision.status", map[string]any{"policy_id": *policyID})
	case "supervision.list":
		flags := flag.NewFlagSet("actor supervision list", flag.ContinueOnError)
		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
		if err := flags.Parse(args[2:]); err != nil {
			return err
		}
		return callActor(*root, "lifecycle.supervision.list", map[string]any{})
	default:
		return fmt.Errorf("unknown actor command %q", strings.Join(args[:2], " "))
	}
}

func callActor(root, method string, params any) error {
	data, err := json.Marshal(params)
	if err != nil {
		return err
	}
	response, err := service.Call(context.Background(), filepath.Join(root, "service", "zeo.sock"), service.RequestEnvelope{APIVersion: service.APIVersion, RequestID: domain.MustNewID("request"), Method: method, Params: data})
	if err != nil {
		return err
	}
	if response.Error != nil {
		return fmt.Errorf("%s: %s", response.Error.Code, response.Error.Message)
	}
	encoded, err := json.Marshal(response.Result)
	if err != nil {
		return err
	}
	fmt.Println(string(encoded))
	return nil
}

func migrateCommand(args []string) error {
	if len(args) == 0 {
		return errors.New("usage: zeo migrate <inspect|apply|recover|rollback|rebuild-projection|gc>")
	}
	switch args[0] {
	case "inspect":
		flags := flag.NewFlagSet("migrate inspect", flag.ContinueOnError)
		corpus := flags.String("corpus", ".", "Python ZEO corpus root or descendant")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON snapshot")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate inspect arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate inspect currently requires --json")
		}
		snapshot, err := migrate.Inspect(migrate.Options{CorpusRoot: *corpus})
		if err != nil {
			return err
		}
		data, err := migrate.WriteJSON(snapshot)
		if err != nil {
			return err
		}
		fmt.Print(string(data))
		if migrate.HasBlockingDiagnostics(snapshot) || !snapshot.Readiness.Applicable {
			return fmt.Errorf("migrate inspect readiness %s with %d blocking diagnostic(s)", snapshot.Readiness.Result, snapshot.Readiness.BlockingDiagnostics)
		}
		return nil
	case "apply":
		flags := flag.NewFlagSet("migrate apply", flag.ContinueOnError)
		snapshotPath := flags.String("snapshot", "", "Unit 2A migrate inspect snapshot JSON")
		source := flags.String("source", "", "Python ZEO corpus root to re-inspect before applying")
		target := flags.String("target", "", "isolated Go organization root")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON apply result")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate apply arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate apply currently requires --json")
		}
		result, err := migrate.Apply(migrate.ApplyOptions{SnapshotPath: *snapshotPath, SourceRoot: *source, TargetRoot: *target})
		if err != nil {
			return err
		}
		data, err := json.MarshalIndent(result, "", "  ")
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	case "recover":
		flags := flag.NewFlagSet("migrate recover", flag.ContinueOnError)
		snapshotPath := flags.String("snapshot", "", "Unit 2A migrate inspect snapshot JSON")
		source := flags.String("source", "", "Python ZEO corpus root to re-inspect before recovering")
		target := flags.String("target", "", "isolated Go organization root")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON recovery result")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate recover arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate recover currently requires --json")
		}
		result, err := migrate.Recover(migrate.ApplyOptions{SnapshotPath: *snapshotPath, SourceRoot: *source, TargetRoot: *target})
		if err != nil {
			return err
		}
		data, err := json.MarshalIndent(result, "", "  ")
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	case "rollback":
		flags := flag.NewFlagSet("migrate rollback", flag.ContinueOnError)
		snapshotPath := flags.String("snapshot", "", "Unit 2A migrate inspect snapshot JSON")
		target := flags.String("target", "", "isolated Go organization root")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON rollback result")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate rollback arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate rollback currently requires --json")
		}
		result, err := migrate.Rollback(migrate.RollbackOptions{SnapshotPath: *snapshotPath, TargetRoot: *target})
		if err != nil {
			return err
		}
		data, err := json.MarshalIndent(result, "", "  ")
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	case "rebuild-projection":
		flags := flag.NewFlagSet("migrate rebuild-projection", flag.ContinueOnError)
		target := flags.String("target", "", "isolated Go organization root")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON rebuild result")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate rebuild-projection arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate rebuild-projection currently requires --json")
		}
		result, err := migrate.RebuildProjection(migrate.RebuildProjectionOptions{TargetRoot: *target})
		if err != nil {
			return err
		}
		data, err := json.MarshalIndent(result, "", "  ")
		if err != nil {
			return err
		}
		fmt.Println(string(data))
		return nil
	case "gc":
		flags := flag.NewFlagSet("migrate gc", flag.ContinueOnError)
		target := flags.String("target", "", "isolated Go organization root")
		jsonOut := flags.Bool("json", false, "emit deterministic JSON GC result")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return fmt.Errorf("unexpected migrate gc arguments: %v", flags.Args())
		}
		if !*jsonOut {
			return errors.New("migrate gc currently requires --json")
```

