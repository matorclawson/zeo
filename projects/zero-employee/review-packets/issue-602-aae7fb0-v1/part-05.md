## Self-contained implementation packet — Part 05/14

Snapshot: `aae7fb06ce0f774e843da521619ed60a3a16caf0`. All source and evidence in this comment are inline; repository access is unnecessary to read them. Source identifiers locate files in the issue-body index. Older comments are historical; the updated issue body defines the current review scope.

### S028 — `internal/terminal/plan.go` — lines 1–232, segment 1/1

Full-file SHA-256: `13dd0b7fcf51b0cb9cd1067b1f99b41c571f0cfe4327d885563984f17d377262`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package terminal

import (
	"errors"
	"fmt"
	"reflect"
	"sort"
	"time"
)

var ErrPaneIdentityChanged = errors.New("terminal.pane_identity_changed")
var ErrPaneMissing = errors.New("terminal.previously_observed_pane_missing")

func BuildAdoptionPlan(observation Observation, expectedSessions []string, plannedAt time.Time, maximumAge time.Duration) (AdoptionPlan, error) {
	if err := observation.Validate(); err != nil {
		return AdoptionPlan{}, err
	}
	expected := append([]string(nil), expectedSessions...)
	sort.Strings(expected)
	if len(expected) == 0 || hasDuplicateStrings(expected) || maximumAge < time.Second || maximumAge%time.Second != 0 {
		return AdoptionPlan{}, errors.New("terminal.expected_topology_invalid")
	}
	for _, session := range expected {
		if !safeName(session) {
			return AdoptionPlan{}, errors.New("terminal.expected_topology_invalid")
		}
	}
	plan := AdoptionPlan{
		Schema: AdoptionPlanSchema, ObservationID: observation.ObservationID, Source: observation.Source, PlannedAt: plannedAt.UTC(),
		MaximumAgeSeconds: int64(maximumAge / time.Second), ExpectedSessions: expected, ProcessDisposition: ProcessPreserve,
	}
	stale := plan.MaximumAgeSeconds < 1 || plan.PlannedAt.Before(observation.ObservedAt) || plan.PlannedAt.Sub(observation.ObservedAt) > maximumAge
	paneIDCount := map[string]int{}
	for _, pane := range observation.Panes {
		paneIDCount[pane.PaneID]++
	}
	expectedSet := map[string]bool{}
	for _, session := range expected {
		expectedSet[session] = true
		topologyConflict := sessionWindowConflict(observation.Panes, session)
		for _, seat := range expectedSeatTags {
			matches := matchingPanes(observation.Panes, session, seat)
			entry := newEntry(session, seat, matches)
			switch {
			case stale:
				entry.Disposition, entry.Reason = DispositionUnverifiable, "observation is outside its freshness window"
			case topologyConflict:
				entry.Disposition, entry.Reason = DispositionConflict, "expected roles are not contained in exactly one window named team"
			case len(matches) == 0:
				entry.Disposition, entry.Reason = DispositionCreateNeeded, "expected tagged pane is absent"
			case len(matches) > 1:
				entry.Disposition, entry.Reason = DispositionConflict, "multiple panes claim the same session and seat tag"
			case paneIDCount[matches[0].PaneID] > 1:
				entry.Disposition, entry.Reason = DispositionConflict, "pane id is reused within the observation"
			case !paneVerifiable(matches[0]):
				entry.Disposition, entry.Reason = DispositionUnverifiable, "pane is dead or lacks process/start evidence"
			default:
				entry.Disposition, entry.Reason = DispositionAdopt, "live inherited pane identity is observable; preserve without control"
			}
			plan.Entries = append(plan.Entries, entry)
		}
	}
	extra := map[string][]PaneObservation{}
	for _, pane := range observation.Panes {
		if !expectedSet[pane.SessionName] || !isExpectedSeat(pane.SeatTag) {
			extra[pane.SessionName+"\x00"+pane.SeatTag] = append(extra[pane.SessionName+"\x00"+pane.SeatTag], pane)
		}
	}
	for _, panes := range extra {
		entry := newEntry(panes[0].SessionName, panes[0].SeatTag, panes)
		entry.Disposition, entry.Reason = DispositionConflict, "pane is outside the expected session and role topology"
		plan.Entries = append(plan.Entries, entry)
	}
	sort.Slice(plan.Entries, func(i, j int) bool { return planEntryKey(plan.Entries[i]) < planEntryKey(plan.Entries[j]) })
	var err error
	identity, err := adoptionPlanIdentityBytes(plan)
	if err != nil {
		return AdoptionPlan{}, err
	}
	plan.PlanID, err = derivedID("adoptionplan", identity)
	if err != nil {
		return AdoptionPlan{}, err
	}
	if err := plan.Validate(); err != nil {
		return AdoptionPlan{}, err
	}
	return plan, nil
}

func ValidateContinuity(previous, current Observation) error {
	if err := previous.Validate(); err != nil {
		return err
	}
	if err := current.Validate(); err != nil {
		return err
	}
	if previous.Source != current.Source {
		return errors.New("terminal.tmux_server_identity_changed")
	}
	if previous.ObservingRuntimeReleaseSHA != current.ObservingRuntimeReleaseSHA {
		return errors.New("terminal.observing_runtime_release_changed")
	}
	if current.ObservedAt.Before(previous.ObservedAt) {
		return errors.New("terminal.observation_time_regressed")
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
			if before.PanePID != pane.PanePID || !before.PaneProcessStartedAt.Equal(pane.PaneProcessStartedAt) || before.SessionID != pane.SessionID || before.SessionName != pane.SessionName || before.WindowID != pane.WindowID || before.WindowName != pane.WindowName || before.SeatTag != pane.SeatTag || before.PaneTTY != pane.PaneTTY || before.CurrentCommand != pane.CurrentCommand || before.CurrentPath != pane.CurrentPath || pane.Dead {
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

func (p AdoptionPlan) ValidateCurrent(planned, current Observation, now time.Time) error {
	if err := p.ValidateAgainst(planned); err != nil {
		return err
	}
	if err := ValidateContinuity(planned, current); err != nil {
		return err
	}
	maximumAge := time.Duration(p.MaximumAgeSeconds) * time.Second
	if now.IsZero() || current.ObservedAt.After(now) || now.Sub(current.ObservedAt) > maximumAge {
		return errors.New("terminal.current_observation_stale")
	}
	currentPlan, err := BuildAdoptionPlan(current, p.ExpectedSessions, now.UTC(), maximumAge)
	if err != nil {
		return err
	}
	if !equalPlanEntries(p.Entries, currentPlan.Entries) {
		return errors.New("terminal.current_topology_changed")
	}
	return nil
}

func equalPlanEntries(a, b []AdoptionPlanEntry) bool {
	if len(a) != len(b) {
		return false
	}
	for index := range a {
		if !reflect.DeepEqual(a[index], b[index]) {
			return false
		}
	}
	return true
}

func (p AdoptionPlan) ValidateAgainst(observation Observation) error {
	if err := p.Validate(); err != nil {
		return err
	}
	if err := observation.Validate(); err != nil {
		return err
	}
	if p.ObservationID != observation.ObservationID || p.Source != observation.Source {
		return errors.New("terminal.adoption_plan_observation_mismatch")
	}
	rebuilt, err := BuildAdoptionPlan(observation, p.ExpectedSessions, p.PlannedAt, time.Duration(p.MaximumAgeSeconds)*time.Second)
	if err != nil {
		return err
	}
	if rebuilt.PlanID != p.PlanID {
		return errors.New("terminal.adoption_plan_replay_mismatch")
	}
	return nil
}

func matchingPanes(panes []PaneObservation, session, seat string) []PaneObservation {
	var matches []PaneObservation
	for _, pane := range panes {
		if pane.SessionName == session && pane.SeatTag == seat {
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
		entry.Panes = append(entry.Panes, PaneReference{SessionID: pane.SessionID, WindowID: pane.WindowID, WindowName: pane.WindowName, PaneID: pane.PaneID, PanePID: pane.PanePID, PaneProcessStartedAt: pane.PaneProcessStartedAt, PaneTTY: pane.PaneTTY})
	}
	sort.Slice(entry.Panes, func(i, j int) bool { return entry.Panes[i].PaneID < entry.Panes[j].PaneID })
	return entry
}

func paneVerifiable(pane PaneObservation) bool {
	return !pane.Dead && pane.PanePID > 0 && !pane.PaneProcessStartedAt.IsZero() && pane.PaneTTY != "" && pane.CurrentCommand != "" && pane.CurrentPath != ""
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
	teamWindows := map[string]bool{}
	hasPanes := false
	for _, pane := range panes {
		if pane.SessionName != session {
			continue
		}
		hasPanes = true
		if pane.WindowName != "team" {
			return true
		}
		teamWindows[pane.WindowID] = true
	}
	return hasPanes && len(teamWindows) != 1
}
```

### S029 — `internal/terminal/process_start_test.go` — lines 1–64, segment 1/1

Full-file SHA-256: `deaa668f3bdb6afd57f8f1bce5c35b0ae8a52721ce2386d4df9f04e7db8c9c6c`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package terminal

import (
	"context"
	"errors"
	"os"
	"testing"
	"time"
)

func TestRealProcessStartIsStableAndNotObservationTime(t *testing.T) {
	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
	defer cancel()
	runner := ExecRunner{}
	before := time.Now().UTC()
	first, err := runner.ProcessStartedAt(ctx, os.Getpid())
	if err != nil {
		t.Fatal(err)
	}
	second, err := runner.ProcessStartedAt(ctx, os.Getpid())
	if err != nil || !first.Equal(second) || first.After(before) || first.IsZero() {
		t.Fatalf("unstable OS process identity: %v %v %v", first, second, err)
	}
}

type driftingInventory struct {
	*fakeRunner
	processCalls int
	mode         string
}

func (r *driftingInventory) ProcessStartedAt(_ context.Context, _ int) (time.Time, error) {
	r.processCalls++
	if r.mode == "missing" {
		return time.Time{}, errors.New("process disappeared")
	}
	if r.mode == "future" {
		return testNow.Add(time.Hour), nil
	}
	if r.mode == "reused" && r.processCalls > 4 {
		return testNow.Add(-time.Minute), nil
	}
	return testNow.Add(-time.Hour), nil
}

func (r *driftingInventory) Run(ctx context.Context, name string, args ...string) ([]byte, error) {
	if r.mode == "server" && len(r.calls) == 3 {
		r.server = []byte("999\x1f1780000000\n")
	}
	return r.fakeRunner.Run(ctx, name, args...)
}

func TestInspectionRefusesProcessAndServerChangesDuringCollection(t *testing.T) {
	for _, mode := range []string{"missing", "future", "reused", "server"} {
		t.Run(mode, func(t *testing.T) {
			sessions, panes, _ := inventoryFixture(1, nil)
			runner := &driftingInventory{fakeRunner: &fakeRunner{server: serverFixture(), sessions: sessions, panes: panes}, mode: mode}
			_, err := (Inspector{Runner: runner, Socket: testServer().Socket, BuildIdentitySource: cleanBuildIdentitySource(), Now: func() time.Time { return testNow }}).Inspect(context.Background())
			if err == nil {
				t.Fatal("ambiguous process or server admitted")
			}
		})
	}
}
```

### S030 — `internal/terminal/store.go` — lines 1–250, segment 1/2

Full-file SHA-256: `5f2e549bfcaa686afaf969c943d9df0b18fe5e500d85b855cbb392c0a89b98d7`. Classification: unchanged context. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package terminal

import (
	"bytes"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"os"
	"path/filepath"
	"syscall"
	"time"
)

var ErrIdentityConflict = errors.New("terminal.identity_conflict")

type Store struct {
	Root string
}

func (s Store) PersistObservation(observation Observation) (PersistResult, error) {
	if err := observation.Validate(); err != nil {
		return PersistResult{}, err
	}
	data, err := canonicalJSON(observation)
	if err != nil {
		return PersistResult{}, err
	}
	return s.persist("observations", observation.ObservationID, data)
}

func (s Store) PersistPlan(plan AdoptionPlan) (PersistResult, error) {
	if err := plan.Validate(); err != nil {
		return PersistResult{}, err
	}
	observation, err := s.Observation(plan.ObservationID)
	if err != nil {
		return PersistResult{}, fmt.Errorf("terminal.adoption_plan_observation_unavailable: %w", err)
	}
	if err := plan.ValidateAgainst(observation); err != nil {
		return PersistResult{}, err
	}
	data, err := canonicalJSON(plan)
	if err != nil {
		return PersistResult{}, err
	}
	return s.persist("adoption-plans", plan.PlanID, data)
}

func (s Store) Observation(id string) (Observation, error) {
	var observation Observation
	if !recordID.MatchString(id) {
		return observation, errors.New("terminal.observation_id_invalid")
	}
	data, err := s.read("observations", id)
	if err != nil {
		return observation, err
	}
	if err := decodeCanonical(data, &observation); err != nil {
		return observation, err
	}
	if observation.ObservationID != id {
		return observation, errors.New("terminal.observation_filename_identity_mismatch")
	}
	if err := observation.Validate(); err != nil {
		return observation, err
	}
	return observation, nil
}

func (s Store) Plan(id string) (AdoptionPlan, error) {
	var plan AdoptionPlan
	if !recordID.MatchString(id) {
		return plan, errors.New("terminal.adoption_plan_id_invalid")
	}
	data, err := s.read("adoption-plans", id)
	if err != nil {
		return plan, err
	}
	if err := decodeCanonical(data, &plan); err != nil {
		return plan, err
	}
	if plan.PlanID != id {
		return plan, errors.New("terminal.adoption_plan_filename_identity_mismatch")
	}
	if err := plan.Validate(); err != nil {
		return plan, err
	}
	return plan, nil
}

func (s Store) Status(id string, current Observation, now time.Time) (Status, error) {
	plan, err := s.Plan(id)
	if err != nil {
		return Status{}, err
	}
	observation, err := s.Observation(plan.ObservationID)
	if err != nil {
		return Status{}, err
	}
	if err := plan.ValidateCurrent(observation, current, now); err != nil {
		return Status{}, err
	}
	return Status{Plan: plan, PlannedObservation: observation, CurrentObservation: current, ValidatedAt: now.UTC()}, nil
}

func (s Store) persist(kind, id string, data []byte) (PersistResult, error) {
	root, err := s.canonicalRoot()
	if err != nil {
		return PersistResult{}, err
	}
	dir, err := ensureDirectoryChain(root, "terminal", kind)
	if err != nil {
		return PersistResult{}, err
	}
	path := filepath.Join(dir, id+".json")
	if _, statErr := os.Lstat(path); statErr == nil {
		equal, err := existingRecordEquals(path, data)
		if err != nil {
			return PersistResult{}, err
		}
		if equal {
			return PersistResult{ID: id, Idempotent: true}, nil
		}
		return PersistResult{}, ErrIdentityConflict
	} else if !errors.Is(statErr, os.ErrNotExist) {
		return PersistResult{}, statErr
	}
	file, err := os.CreateTemp(dir, ".terminal-*")
	if err != nil {
		return PersistResult{}, err
	}
	tempPath := file.Name()
	defer os.Remove(tempPath)
	if err := file.Chmod(0o600); err != nil {
		file.Close()
		return PersistResult{}, err
	}
	if _, err := file.Write(data); err != nil {
		file.Close()
		return PersistResult{}, err
	}
	if err := file.Sync(); err != nil {
		file.Close()
		return PersistResult{}, err
	}
	if err := file.Close(); err != nil {
		return PersistResult{}, err
	}
	if err := os.Link(tempPath, path); err != nil {
		if errors.Is(err, os.ErrExist) {
			equal, compareErr := existingRecordEquals(path, data)
			if compareErr != nil {
				return PersistResult{}, compareErr
			}
			if equal {
				return PersistResult{ID: id, Idempotent: true}, nil
			}
			return PersistResult{}, ErrIdentityConflict
		}
		return PersistResult{}, err
	}
	if err := syncDirectory(dir); err != nil {
		return PersistResult{}, err
	}
	return PersistResult{ID: id}, nil
}

func existingRecordEquals(path string, data []byte) (bool, error) {
	info, err := os.Lstat(path)
	if err != nil {
		return false, err
	}
	if !info.Mode().IsRegular() || info.Mode()&os.ModeSymlink != 0 {
		return false, errors.New("terminal.record_path_unsafe")
	}
	existing, err := os.ReadFile(path)
	if err != nil {
		return false, err
	}
	return bytes.Equal(existing, data), nil
}

func (s Store) read(kind, id string) ([]byte, error) {
	root, err := s.canonicalRoot()
	if err != nil {
		return nil, err
	}
	path := filepath.Join(root, "terminal", kind, id+".json")
	info, err := os.Lstat(path)
	if err != nil || !info.Mode().IsRegular() || info.Mode()&os.ModeSymlink != 0 {
		return nil, errors.Join(errors.New("terminal.record_unavailable"), err)
	}
	return os.ReadFile(path)
}

func (s Store) canonicalRoot() (string, error) {
	if !filepath.IsAbs(s.Root) || filepath.Clean(s.Root) != s.Root {
		return "", errors.New("terminal.store_root_invalid")
	}
	resolved, err := filepath.EvalSymlinks(s.Root)
	if err != nil || resolved != s.Root {
		return "", errors.New("terminal.store_root_invalid")
	}
	info, err := os.Stat(resolved)
	if err != nil || !info.IsDir() {
		return "", errors.New("terminal.store_root_invalid")
	}
	return resolved, nil
}

func ensureDirectoryChain(root string, components ...string) (string, error) {
	current := root
	for _, component := range components {
		current = filepath.Join(current, component)
		info, err := os.Lstat(current)
		if errors.Is(err, os.ErrNotExist) {
			if err := os.Mkdir(current, 0o700); err != nil {
				return "", err
			}
			info, err = os.Lstat(current)
		}
		if err != nil || !info.IsDir() || info.Mode()&os.ModeSymlink != 0 {
			return "", errors.New("terminal.store_path_unsafe")
		}
	}
	return current, nil
}

func canonicalJSON(value any) ([]byte, error) {
	data, err := json.MarshalIndent(value, "", "  ")
	if err != nil {
		return nil, err
	}
	return append(data, '\n'), nil
}

func decodeCanonical(data []byte, target any) error {
	decoder := json.NewDecoder(bytes.NewReader(data))
	decoder.DisallowUnknownFields()
	if err := decoder.Decode(target); err != nil {
		return err
	}
	var trailing any
	if err := decoder.Decode(&trailing); err == nil {
		return errors.New("terminal.record_trailing_data")
	} else if !errors.Is(err, io.EOF) {
		return err
	}
	want, err := canonicalJSON(target)
```

### S030 — `internal/terminal/store.go` — lines 251–270, segment 2/2

Full-file SHA-256: `5f2e549bfcaa686afaf969c943d9df0b18fe5e500d85b855cbb392c0a89b98d7`. Classification: unchanged context. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
	if err != nil {
		return err
	}
	if !bytes.Equal(data, want) {
		return errors.New("terminal.record_noncanonical_json")
	}
	return nil
}

func syncDirectory(path string) error {
	dir, err := os.Open(path)
	if err != nil {
		return err
	}
	defer dir.Close()
	if err := dir.Sync(); err != nil && !errors.Is(err, syscall.EINVAL) && !errors.Is(err, syscall.ENOTSUP) {
		return err
	}
	return nil
}
```

### S031 — `internal/terminal/terminal_test.go` — lines 1–250, segment 1/3

Full-file SHA-256: `952605077bb22134d33b1e7e0507392a893677839f3888fdc58d1a88ad189231`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package terminal

import (
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"reflect"
	"sort"
	"strings"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
)

var testNow = time.Date(2026, 9, 7, 10, 0, 0, 0, time.UTC)

const testReleaseSHA = "8fb65ba8b7750fe7b1114e7cdbc3ffdcce2f95ef"

type fakeRunner struct {
	server   []byte
	sessions []byte
	panes    []byte
	calls    [][]string
}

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
		lines := strings.Split(strings.TrimSuffix(string(r.panes), "\n"), "\n")
		for n, line := range lines {
			fields := strings.Split(line, separator)
			if len(fields) == 12 {
				fields[7] = ""
				lines[n] = strings.Join(fields, separator)
			}
		}
		return []byte(strings.Join(lines, "\n") + "\n"), nil
	}
	return nil, fmt.Errorf("unexpected arguments: %v", args)
}

func (r *fakeRunner) ProcessStartedAt(_ context.Context, _ int) (time.Time, error) {
	return testNow.Add(-time.Hour), nil
}

func TestInspectorBuildsSixteenByFourProviderFreeInventory(t *testing.T) {
	sessions, panes, names := inventoryFixture(16, nil)
	runner := &fakeRunner{server: serverFixture(), sessions: sessions, panes: panes}
	observation, err := (Inspector{Runner: runner, Socket: testServer().Socket, BuildIdentitySource: cleanBuildIdentitySource(), Now: func() time.Time { return testNow }}).Inspect(context.Background())
	if err != nil {
		t.Fatal(err)
	}
	if len(runner.calls) != 6 {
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
	}
	windowsBySession := map[string]map[string]bool{}
	for _, pane := range observation.Panes {
		if windowsBySession[pane.SessionID] == nil {
			windowsBySession[pane.SessionID] = map[string]bool{}
		}
		windowsBySession[pane.SessionID][pane.WindowID] = true
	}
	for sessionID, windows := range windowsBySession {
		if len(windows) != 1 {
			t.Fatalf("session %s has %d windows, want one shared team window", sessionID, len(windows))
		}
	}
	plan, err := BuildAdoptionPlan(observation, names, testNow.Add(time.Minute), 5*time.Minute)
	if err != nil {
		t.Fatal(err)
	}
	if len(plan.Entries) != 64 {
		t.Fatalf("entries=%d, want 64", len(plan.Entries))
	}
	for _, entry := range plan.Entries {
		if entry.Disposition != DispositionAdopt || entry.SeatTagAuthority != SeatTagMetadata || entry.CredentialState != CredentialUnknown || entry.ControlState != ControlUnknown || entry.LifecycleState != ObservedUnmanaged || len(entry.Panes) != 1 {
			t.Fatalf("authority leaked into entry: %+v", entry)
		}
	}
}

func TestInspectorRefusesUntrustedBuildIdentityBeforeTmux(t *testing.T) {
	for _, identity := range []buildidentity.Identity{{}, {Revision: testReleaseSHA, Available: true, Modified: true}, {Revision: "arbitrary", Available: true}} {
		runner := &fakeRunner{}
		_, err := (Inspector{Runner: runner, Socket: testServer().Socket, BuildIdentitySource: buildidentity.SourceFunc(func() buildidentity.Identity { return identity }), Now: func() time.Time { return testNow }}).Inspect(context.Background())
		if err == nil || len(runner.calls) != 0 {
			t.Fatalf("identity=%+v err=%v calls=%v", identity, err, runner.calls)
		}
	}
}

func TestInspectorRefusesNoncanonicalSocketBeforeTmux(t *testing.T) {
	for _, socket := range []string{"", "relative.sock", "/private/tmp/../tmp/tmux.sock"} {
		runner := &fakeRunner{}
		_, err := (Inspector{Runner: runner, Socket: socket, BuildIdentitySource: cleanBuildIdentitySource(), Now: func() time.Time { return testNow }}).Inspect(context.Background())
		if err == nil || len(runner.calls) != 0 {
			t.Fatalf("socket=%q err=%v calls=%v", socket, err, runner.calls)
		}
	}
}

func TestInspectorRefusesMislabeledServerIdentity(t *testing.T) {
	sessions, panes, _ := inventoryFixture(1, nil)
	for _, server := range [][]byte{[]byte("37351\n"), []byte("37351" + separator + "0\n"), []byte("not-a-pid" + separator + "1780000000\n"), []byte("37351" + separator + "1780000000\nother\n")} {
		runner := &fakeRunner{server: server, sessions: sessions, panes: panes}
		_, err := (Inspector{Runner: runner, Socket: testServer().Socket, BuildIdentitySource: cleanBuildIdentitySource(), Now: func() time.Time { return testNow }}).Inspect(context.Background())
		if err == nil || len(runner.calls) != 1 {
			t.Fatalf("server=%q err=%v calls=%v", server, err, runner.calls)
		}
	}
}

func TestParserPreservesTrailingEmptyFields(t *testing.T) {
	sessions, panes, _ := inventoryFixture(1, func(_ int, _ string, fields []string) []string {
		fields[10] = ""
		return fields
	})
	lines, err := records(panes)
	if err != nil {
		t.Fatal(err)
	}
	fields := strings.Split(lines[0], separator)
	if len(fields) != 12 || fields[10] != "" {
		t.Fatalf("trailing field was lost: %#v", fields)
	}
	if _, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes); err == nil || !strings.Contains(err.Error(), "pane_invalid") {
		t.Fatalf("expected semantic empty-path refusal after field preservation, got %v", err)
	}
}

func TestAdoptionPlanDispositions(t *testing.T) {
	tests := []struct {
		name       string
		edit       func(int, string, []string) []string
		appendPane []string
		seat       string
		want       Disposition
	}{
		{name: "missing role", edit: func(_ int, seat string, fields []string) []string {
			if seat == "steward" {
				return nil
			}
			return fields
		}, seat: "steward", want: DispositionCreateNeeded},
		{name: "dead pane", edit: func(_ int, seat string, fields []string) []string {
			if seat == "master" {
				fields[5] = "1"
			}
			return fields
		}, seat: "master", want: DispositionUnverifiable},
		{name: "duplicate role", appendPane: paneFields(0, "master", 999), seat: "master", want: DispositionConflict},
		{name: "extra role", appendPane: paneFields(0, "operator", 999), seat: "operator", want: DispositionConflict},
		{name: "untagged extra pane", appendPane: paneFields(0, "", 999), seat: "", want: DispositionConflict},
		{name: "unexpected window name", edit: editSeat("master", 11, "ops"), seat: "master", want: DispositionConflict},
		{name: "multiple team windows", edit: editSeat("principal", 2, "@99"), seat: "principal", want: DispositionConflict},
	}
	for _, tc := range tests {
		t.Run(tc.name, func(t *testing.T) {
			sessions, panes, names := inventoryFixture(1, tc.edit)
			if tc.appendPane != nil {
				panes = append(panes, []byte(strings.Join(tc.appendPane, separator)+"\n")...)
			}
			observation, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
			if err != nil {
				t.Fatal(err)
			}
			plan, err := BuildAdoptionPlan(observation, names, testNow.Add(time.Minute), 5*time.Minute)
			if err != nil {
				t.Fatal(err)
			}
			entry := findEntry(t, plan, "team-00", tc.seat)
			if entry.Disposition != tc.want {
				t.Fatalf("disposition=%s, want %s: %+v", entry.Disposition, tc.want, entry)
			}
		})
	}
}

func TestStaleObservationIsUnverifiableNotCreateRequired(t *testing.T) {
	sessions, panes, names := inventoryFixture(1, func(_ int, seat string, fields []string) []string {
		if seat == "sparring" {
			return nil
		}
		return fields
	})
	observation, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	plan, err := BuildAdoptionPlan(observation, names, testNow.Add(10*time.Minute), 5*time.Minute)
	if err != nil {
		t.Fatal(err)
	}
	for _, entry := range plan.Entries {
		if entry.Disposition != DispositionUnverifiable {
			t.Fatalf("stale absence inferred as %s: %+v", entry.Disposition, entry)
		}
	}
}

func TestExpectedSessionAbsencePreservesFreshStaleDistinction(t *testing.T) {
	baseSessions, panes, _ := inventoryFixture(1, nil)
	paneLessSessions := append(append([]byte(nil), baseSessions...), []byte("$99"+separator+"team-99\n")...)
	tests := []struct {
		name      string
		sessions  []byte
		plannedAt time.Time
		want      Disposition
	}{
		{name: "fresh completely absent expected session", sessions: baseSessions, plannedAt: testNow.Add(time.Minute), want: DispositionCreateNeeded},
		{name: "stale completely absent expected session", sessions: baseSessions, plannedAt: testNow.Add(10 * time.Minute), want: DispositionUnverifiable},
		{name: "fresh pane-less expected session", sessions: paneLessSessions, plannedAt: testNow.Add(time.Minute), want: DispositionCreateNeeded},
		{name: "stale pane-less expected session", sessions: paneLessSessions, plannedAt: testNow.Add(10 * time.Minute), want: DispositionUnverifiable},
	}
	for _, tc := range tests {
		t.Run(tc.name, func(t *testing.T) {
			observation, err := ParseObservation(testServer(), testReleaseSHA, testNow, tc.sessions, panes)
			if err != nil {
				t.Fatal(err)
			}
			plan, err := BuildAdoptionPlan(observation, []string{"team-00", "team-99"}, tc.plannedAt, 5*time.Minute)
			if err != nil {
				t.Fatal(err)
			}
			for _, seat := range expectedSeatTags {
				if got := findEntry(t, plan, "team-99", seat).Disposition; got != tc.want {
```

### S031 — `internal/terminal/terminal_test.go` — lines 251–500, segment 2/3

Full-file SHA-256: `952605077bb22134d33b1e7e0507392a893677839f3888fdc58d1a88ad189231`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
					t.Fatalf("seat %s disposition=%s, want %s", seat, got, tc.want)
				}
			}
		})
	}
}

func TestPaneReuseRefusesContinuity(t *testing.T) {
	sessions, panes, _ := inventoryFixture(1, nil)
	previous, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	_, reusedPanes, _ := inventoryFixture(1, func(_ int, seat string, fields []string) []string {
		if seat == "principal" {
			fields[6] = "424242"
			fields[7] = "1800000000"
		}
		return fields
	})
	current, err := ParseObservation(testServer(), testReleaseSHA, testNow.Add(time.Minute), sessions, reusedPanes)
	if err != nil {
		t.Fatal(err)
	}
	if err := ValidateContinuity(previous, current); !errors.Is(err, ErrPaneIdentityChanged) {
		t.Fatalf("pane reuse not refused: %v", err)
	}
}

func TestMissingPreviouslyObservedPaneRefusesContinuity(t *testing.T) {
	sessions, panes, _ := inventoryFixture(1, nil)
	previous, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	_, missingPanes, _ := inventoryFixture(1, func(_ int, seat string, fields []string) []string {
		if seat == "steward" {
			return nil
		}
		return fields
	})
	current, err := ParseObservation(testServer(), testReleaseSHA, testNow.Add(time.Minute), sessions, missingPanes)
	if err != nil {
		t.Fatal(err)
	}
	if err := ValidateContinuity(previous, current); !errors.Is(err, ErrPaneMissing) {
		t.Fatalf("missing prior pane not refused: %v", err)
	}
	plan, err := BuildAdoptionPlan(current, []string{"team-00"}, testNow.Add(2*time.Minute), 5*time.Minute)
	if err != nil {
		t.Fatal(err)
	}
	if got := findEntry(t, plan, "team-00", "steward").Disposition; got != DispositionCreateNeeded {
		t.Fatalf("initial plan missing slot=%s, want CREATE_REQUIRED", got)
	}
}

func TestContinuityRefusesPaneLessSessionTopologyDrift(t *testing.T) {
	baseSessions, panes, _ := inventoryFixture(1, nil)
	extraSession := []byte("$99" + separator + "empty-session\n")
	remappedSession := []byte("$99" + separator + "renamed-session\n")
	tests := []struct {
		name             string
		previousSessions []byte
		currentSessions  []byte
	}{
		{name: "addition", previousSessions: baseSessions, currentSessions: append(append([]byte(nil), baseSessions...), extraSession...)},
		{name: "removal", previousSessions: append(append([]byte(nil), baseSessions...), extraSession...), currentSessions: baseSessions},
		{name: "remap", previousSessions: append(append([]byte(nil), baseSessions...), extraSession...), currentSessions: append(append([]byte(nil), baseSessions...), remappedSession...)},
	}
	for _, tc := range tests {
		t.Run(tc.name, func(t *testing.T) {
			previous, err := ParseObservation(testServer(), testReleaseSHA, testNow, tc.previousSessions, panes)
			if err != nil {
				t.Fatal(err)
			}
			current, err := ParseObservation(testServer(), testReleaseSHA, testNow.Add(time.Minute), tc.currentSessions, panes)
			if err != nil {
				t.Fatal(err)
			}
			if err := ValidateContinuity(previous, current); err == nil || !strings.Contains(err.Error(), "session_topology_changed") {
				t.Fatalf("pane-less session %s admitted: %v", tc.name, err)
			}
		})
	}
}

func TestObservationRequiresCallerSuppliedCanonicalRuntimeRelease(t *testing.T) {
	sessions, panes, _ := inventoryFixture(1, nil)
	for _, release := range []string{"", "8FB65BA8B7750FE7B1114E7CDBC3FFDCCE2F95EF", "8fb65ba"} {
		if _, err := ParseObservation(testServer(), release, testNow, sessions, panes); err == nil || !strings.Contains(err.Error(), "identity_invalid") {
			t.Fatalf("release %q admitted: %v", release, err)
		}
	}
	observation, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	observation.ObservingRuntimeReleaseSHA = strings.Repeat("a", 40)
	if err := observation.Validate(); err == nil || !strings.Contains(err.Error(), "digest_invalid") {
		t.Fatalf("changed valid release did not invalidate observation identity: %v", err)
	}
}

func TestObservationRefusesAliasedPaneIdentities(t *testing.T) {
	tests := []struct {
		name string
		edit func(int, string, []string) []string
	}{
		{name: "duplicate pane id", edit: editSeat("principal", 3, "%1")},
		{name: "aliased process identity", edit: func(_ int, seat string, fields []string) []string {
			if seat == "principal" {
				master := paneFields(0, "master", 0)
				fields[6], fields[7], fields[8] = master[6], master[7], master[8]
			}
			return fields
		}},
	}
	for _, tc := range tests {
		t.Run(tc.name, func(t *testing.T) {
			sessions, panes, _ := inventoryFixture(1, tc.edit)
			if _, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes); err == nil || !strings.Contains(err.Error(), "identity_aliased") {
				t.Fatalf("aliased identity admitted: %v", err)
			}
		})
	}
	sessions, panes, _ := inventoryFixture(1, nil)
	panes = append(panes, panes...)
	if _, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes); err == nil {
		t.Fatal("exact duplicate pane records admitted")
	}
}

func TestObservationRefusesWindowIDAcrossSessions(t *testing.T) {
	sessions, panes, _ := inventoryFixture(2, func(session int, _ string, fields []string) []string {
		if session == 1 {
			fields[2] = "@1"
		}
		return fields
	})
	if _, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes); err == nil || !strings.Contains(err.Error(), "window_identity_conflict") {
		t.Fatalf("cross-session window id admitted: %v", err)
	}
}

func TestStoreReplayIsImmutableAndLifecycleNonInterfering(t *testing.T) {
	root := canonicalTestRoot(t)
	sentinel := filepath.Join(root, "sentinel")
	if err := os.WriteFile(sentinel, []byte("unchanged"), 0o600); err != nil {
		t.Fatal(err)
	}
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
	firstObservation, err := store.PersistObservation(observation)
	if err != nil || firstObservation.Idempotent {
		t.Fatalf("first observation persistence: %+v %v", firstObservation, err)
	}
	firstPlan, err := store.PersistPlan(plan)
	if err != nil || firstPlan.Idempotent {
		t.Fatalf("first plan persistence: %+v %v", firstPlan, err)
	}
	secondObservation, err := store.PersistObservation(observation)
	if err != nil || !secondObservation.Idempotent {
		t.Fatalf("observation replay: %+v %v", secondObservation, err)
	}
	secondPlan, err := store.PersistPlan(plan)
	if err != nil || !secondPlan.Idempotent {
		t.Fatalf("plan replay: %+v %v", secondPlan, err)
	}
	status, err := store.Status(plan.PlanID, observation, testNow.Add(time.Minute))
	if err != nil || status.Plan.PlanID != plan.PlanID || status.PlannedObservation.ObservationID != observation.ObservationID || status.CurrentObservation.ObservationID != observation.ObservationID {
		t.Fatalf("status: %+v %v", status, err)
	}
	for _, forbidden := range []string{"lifecycle", "endpoints", "endpoint-runs", "bindings", "allocations", "assignments", "credentials"} {
		if _, err := os.Lstat(filepath.Join(root, forbidden)); !errors.Is(err, os.ErrNotExist) {
			t.Fatalf("forbidden authority path %s exists: %v", forbidden, err)
		}
	}
	data, err := os.ReadFile(sentinel)
	if err != nil || string(data) != "unchanged" {
		t.Fatalf("sentinel changed: %q %v", data, err)
	}
	paths := []string{}
	if err := filepath.WalkDir(filepath.Join(root, "terminal"), func(path string, _ os.DirEntry, err error) error {
		if err == nil {
			paths = append(paths, strings.TrimPrefix(path, root+string(filepath.Separator)))
		}
		return err
	}); err != nil {
		t.Fatal(err)
	}
	want := []string{"terminal", "terminal/adoption-plans", "terminal/adoption-plans/" + plan.PlanID + ".json", "terminal/observations", "terminal/observations/" + observation.ObservationID + ".json"}
	if !reflect.DeepEqual(paths, want) {
		t.Fatalf("unexpected persistence surface:\n got %v\nwant %v", paths, want)
	}
}

func TestStatusRequiresFreshUnchangedCurrentObservation(t *testing.T) {
	sessions, panes, names := inventoryFixture(1, nil)
	planned, err := ParseObservation(testServer(), testReleaseSHA, testNow, sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	plan, err := BuildAdoptionPlan(planned, names, testNow.Add(time.Minute), 5*time.Minute)
	if err != nil {
		t.Fatal(err)
	}
	store := Store{Root: canonicalTestRoot(t)}
	if _, err := store.PersistObservation(planned); err != nil {
		t.Fatal(err)
	}
	if _, err := store.PersistPlan(plan); err != nil {
		t.Fatal(err)
	}
	valid, err := ParseObservation(testServer(), testReleaseSHA, testNow.Add(2*time.Minute), sessions, panes)
	if err != nil {
		t.Fatal(err)
	}
	if _, err := store.Status(plan.PlanID, valid, testNow.Add(3*time.Minute)); err != nil {
		t.Fatalf("valid current observation refused: %v", err)
	}
	tests := []struct {
		name    string
		source  ServerIdentity
		release string
		edit    func(int, string, []string) []string
		now     time.Time
	}{
		{name: "runtime provenance", source: testServer(), release: strings.Repeat("a", 40)},
		{name: "server pid", source: ServerIdentity{Socket: testServer().Socket, PID: 999, ServerStartedAt: testServer().ServerStartedAt}, release: testReleaseSHA},
		{name: "server generation", source: ServerIdentity{Socket: testServer().Socket, PID: testServer().PID, ServerStartedAt: testServer().ServerStartedAt.Add(time.Second)}, release: testReleaseSHA},
		{name: "missing", source: testServer(), release: testReleaseSHA, edit: removeSeat("master")},
		{name: "reused", source: testServer(), release: testReleaseSHA, edit: editSeat("master", 6, "424242")},
		{name: "dead", source: testServer(), release: testReleaseSHA, edit: editSeat("master", 5, "1")},
		{name: "seat tag", source: testServer(), release: testReleaseSHA, edit: editSeat("master", 4, "operator")},
		{name: "tty", source: testServer(), release: testReleaseSHA, edit: editSeat("master", 8, "/dev/ttys999")},
		{name: "command", source: testServer(), release: testReleaseSHA, edit: editSeat("master", 9, "bash")},
		{name: "path", source: testServer(), release: testReleaseSHA, edit: editSeat("master", 10, "/other")},
		{name: "window name", source: testServer(), release: testReleaseSHA, edit: editSeat("master", 11, "ops")},
		{name: "stale", source: testServer(), release: testReleaseSHA, now: testNow.Add(8 * time.Minute)},
	}
	for _, tc := range tests {
```

