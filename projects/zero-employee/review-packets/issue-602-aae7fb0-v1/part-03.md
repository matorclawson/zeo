## Self-contained implementation packet — Part 03/14

Snapshot: `aae7fb06ce0f774e843da521619ed60a3a16caf0`. All source and evidence in this comment are inline; repository access is unnecessary to read them. Source identifiers locate files in the issue-body index. Older comments are historical; the updated issue body defines the current review scope.

### S017 — `internal/terminalactivation/store.go` — lines 251–474, segment 2/2

Full-file SHA-256: `6578ff582dfa002aa52c1fc983f03791034667e40eecdbca39f6d55403dfa684`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
	data, _ := json.Marshal(current)
	event := current
	event.Sequence++
	event.PreviousDigest = hash(data)
	event.State = ProviderStarted
	event.Provider = observed
	event.RecordedAt = now.UTC()
	return event, s.append(event)
}

func allowed(from, to State) bool {
	if to == RecoveryRequired {
		return from != Stopped && from != RecoveryRequired
	}
	return (from == Intended && to == Reserved) || (from == Reserved && to == ChildStarted) || (from == ChildStarted && to == Activated) || (from == Activated && to == ProviderStarted) || ((from == ProviderStarted || from == RecoveryRequired) && to == Stopped)
}

func validBinding(b Binding) bool {
	return b.Server.PID > 0 && b.Server.Birth != "" && b.Server.Executable != "" && b.Child.PID > 0 && b.Child.PID != b.Server.PID && b.Child.Birth != "" && b.Child.Executable != "" && b.Server.UID == b.Child.UID && b.Child.ParentPID == b.Server.PID && paneIdentifier.MatchString(b.PaneID)
}

func validVerification(proof seatprofile.Verification, profileDigest string, now time.Time) bool {
	return proof.Schema == "zeo.seat-profile-verification/v1" && proof.ProfileDigest == profileDigest && proof.ProfileID != "" && proof.Seat != "" && proof.Account != "" && proof.AccountID > 0 && proof.API == "AUTHENTICATED" && proof.SSH == "AUTHENTICATED" && proof.Authority == "NONE" && !proof.ObservedAt.IsZero() && !proof.ObservedAt.After(now) && proof.ExpiresAt.After(now) && proof.ExpiresAt.Sub(proof.ObservedAt) <= 5*time.Minute
}

func (s *Store) next(previous Event, state State, binding Binding, now time.Time) (Event, error) {
	data, _ := json.Marshal(previous)
	event := previous
	event.Sequence++
	event.PreviousDigest = hash(data)
	event.State = state
	event.Binding = binding
	event.RecordedAt = now.UTC()
	return event, s.append(event)
}

func (s *Store) lock() (func(), error) {
	s.mu.Lock()
	fail := func() (func(), error) { s.mu.Unlock(); return nil, errors.New("activation.store_fence_unavailable") }
	current, err := os.Lstat(s.path)
	if err != nil || !os.SameFile(current, s.identity) || seatprofile.ValidatePrivateDirectory(s.path) != nil {
		return fail()
	}
	file, err := s.root.OpenFile("launch.lock", os.O_CREATE|os.O_RDWR|unix.O_NOFOLLOW, 0o600)
	if err != nil {
		return fail()
	}
	info, err := file.Stat()
	if err != nil || !privateFile(info) {
		file.Close()
		return fail()
	}
	if err := unix.Flock(int(file.Fd()), unix.LOCK_EX); err != nil {
		file.Close()
		return fail()
	}
	linked, err := s.root.Lstat("launch.lock")
	if err != nil || !os.SameFile(info, linked) {
		unix.Flock(int(file.Fd()), unix.LOCK_UN)
		file.Close()
		return fail()
	}
	return func() { _ = unix.Flock(int(file.Fd()), unix.LOCK_UN); _ = file.Close(); s.mu.Unlock() }, nil
}

func (s *Store) current(id string) (Event, error) {
	if !identifier.MatchString(id) {
		return Event{}, errors.New("activation.id_invalid")
	}
	all, err := s.all()
	if err != nil {
		return Event{}, err
	}
	for _, event := range all {
		if event.Intent.ID == id {
			return event, nil
		}
	}
	return Event{}, errors.New("activation.intent_missing")
}

func (s *Store) all() ([]Event, error) {
	dir, err := s.root.Open(".")
	if err != nil {
		return nil, errors.New("activation.journal_unavailable")
	}
	entries, err := dir.ReadDir(-1)
	dir.Close()
	if err != nil {
		return nil, errors.New("activation.journal_unavailable")
	}
	sort.Slice(entries, func(i, j int) bool { return entries[i].Name() < entries[j].Name() })
	latest := map[string]Event{}
	for _, entry := range entries {
		if !strings.HasSuffix(entry.Name(), ".json") {
			continue
		}
		file, err := s.root.OpenFile(entry.Name(), os.O_RDONLY|unix.O_NOFOLLOW, 0)
		if err != nil {
			return nil, errors.New("activation.journal_unsafe")
		}
		info, statErr := file.Stat()
		data, readErr := io.ReadAll(io.LimitReader(file, 1024*1024+1))
		file.Close()
		if statErr != nil || !privateFile(info) || readErr != nil || len(data) > 1024*1024 {
			return nil, errors.New("activation.journal_unsafe")
		}
		var event Event
		decoder := json.NewDecoder(bytes.NewReader(data))
		decoder.DisallowUnknownFields()
		if decoder.Decode(&event) != nil {
			return nil, errors.New("activation.journal_invalid")
		}
		canonical, _ := json.Marshal(event)
		if !bytes.Equal(data, canonical) || event.Schema != "zeo.terminal-activation-event/v1" || event.Authority != "NONE" || !identifier.MatchString(event.Intent.ID) || entry.Name() != eventName(event) {
			return nil, errors.New("activation.journal_invalid")
		}
		previous, ok := latest[event.Intent.ID]
		if !ok {
			if event.Sequence != 0 || event.State != Intended || event.PreviousDigest != "" || event.Binding != (Binding{}) || event.Provider != (processidentity.Identity{}) || event.Verification != (seatprofile.Verification{}) || event.RecordedAt.IsZero() || !digestPattern.MatchString(event.Intent.SpecDigest) || !digestPattern.MatchString(event.Intent.ProfileDigest) || !releasePattern.MatchString(event.Intent.RuntimeReleaseSHA) || !digestPattern.MatchString(event.Intent.NonceHash) || event.Intent.Target == "" || event.Intent.WorkspaceIdentity == "" || !event.Intent.ExpiresAt.After(event.RecordedAt) || event.Intent.ExpiresAt.Sub(event.RecordedAt) > 5*time.Minute {
				return nil, errors.New("activation.journal_gap")
			}
		} else {
			before, _ := json.Marshal(previous)
			if event.Sequence != previous.Sequence+1 || event.Intent != previous.Intent || event.PreviousDigest != hash(before) || !allowed(previous.State, event.State) || event.RecordedAt.Before(previous.RecordedAt) {
				return nil, errors.New("activation.journal_gap")
			}
			if (event.State == ChildStarted && !validBinding(event.Binding)) || (event.State != ChildStarted && event.Binding != previous.Binding) {
				return nil, errors.New("activation.journal_binding_changed")
			}
			if event.State == ProviderStarted {
				expected := previous.Binding.Child
				expected.Executable = event.Provider.Executable
				if event.Provider.Executable == "" || event.Provider != expected {
					return nil, errors.New("activation.journal_provider_changed")
				}
			} else if event.Provider != previous.Provider {
				return nil, errors.New("activation.journal_provider_changed")
			}
			if event.State == Activated {
				if !validVerification(event.Verification, event.Intent.ProfileDigest, event.RecordedAt) {
					return nil, errors.New("activation.journal_verification_invalid")
				}
			} else if event.Verification != previous.Verification {
				return nil, errors.New("activation.journal_verification_changed")
			}
			if (event.State == Reserved || event.State == ChildStarted || event.State == Activated) && !event.Intent.ExpiresAt.After(event.RecordedAt) {
				return nil, errors.New("activation.journal_activation_expired")
			}
		}
		latest[event.Intent.ID] = event
	}
	out := make([]Event, 0, len(latest))
	for _, event := range latest {
		out = append(out, event)
	}
	return out, nil
}

func (s *Store) append(event Event) error {
	data, err := json.Marshal(event)
	if err != nil {
		return errors.New("activation.event_invalid")
	}
	return s.write(eventName(event), data)
}

func (s *Store) write(name string, data []byte) error {
	var random [16]byte
	if _, err := rand.Read(random[:]); err != nil {
		return errors.New("activation.temp_unavailable")
	}
	temp := ".pending-" + hex.EncodeToString(random[:])
	file, err := s.root.OpenFile(temp, os.O_CREATE|os.O_EXCL|os.O_WRONLY, 0o600)
	if err != nil {
		return errors.New("activation.write_failed")
	}
	defer s.root.Remove(temp)
	if _, err = file.Write(data); err == nil {
		err = s.hit("written")
	}
	if err == nil {
		err = file.Sync()
	}
	if err == nil {
		err = s.hit("synced")
	}
	closeErr := file.Close()
	if err != nil || closeErr != nil {
		return errors.New("activation.write_failed")
	}
	if err = s.root.Link(temp, name); err != nil {
		return errors.New("activation.commit_failed")
	}
	if err = s.hit("linked"); err != nil {
		return errors.New("activation.commit_ambiguous")
	}
	dir, err := s.root.Open(".")
	if err != nil {
		return errors.New("activation.commit_ambiguous")
	}
	err = dir.Sync()
	dir.Close()
	if err != nil || s.hit("directory_synced") != nil {
		return errors.New("activation.commit_ambiguous")
	}
	return nil
}

func (s *Store) hit(step string) error {
	if s.fault != nil {
		return s.fault(step)
	}
	return nil
}
func eventName(e Event) string { return fmt.Sprintf("%s-%08d.json", e.Intent.ID, e.Sequence) }
func hash(data []byte) string  { sum := sha256.Sum256(data); return hex.EncodeToString(sum[:]) }
func privateFile(info os.FileInfo) bool {
	if info == nil || !info.Mode().IsRegular() || info.Mode().Perm()&0o077 != 0 {
		return false
	}
	stat, ok := info.Sys().(*syscall.Stat_t)
	return ok && int(stat.Uid) == os.Getuid()
}
```

### S018 — `internal/terminalactivation/store_test.go` — lines 1–250, segment 1/2

Full-file SHA-256: `42504a126570176df5fdad52b2c067c80020ac01183d674f5ed38cf58481744d`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package terminalactivation

import (
	"errors"
	"os"
	"path/filepath"
	"strings"
	"sync"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
)

func fixture(t *testing.T) (*Store, Intent, string, Binding, time.Time) {
	t.Helper()
	root, err := filepath.EvalSymlinks(t.TempDir())
	if err != nil {
		t.Fatal(err)
	}
	if err := os.Chmod(root, 0o700); err != nil {
		t.Fatal(err)
	}
	store, err := NewStore(root)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = store.Close() })
	nonce, hash, err := Nonce()
	if err != nil {
		t.Fatal(err)
	}
	now := time.Now().UTC()
	intent := Intent{ID: "launch-test", Target: "socket:session", WorkspaceIdentity: "repo-device-inode:worktree-device-inode", SpecDigest: strings.Repeat("a", 64), ProfileDigest: strings.Repeat("b", 64), RuntimeReleaseSHA: strings.Repeat("a", 40), NonceHash: hash, ExpiresAt: now.Add(time.Minute)}
	binding := Binding{Server: processidentity.Identity{PID: 100, UID: 501, ParentPID: 1, Birth: "boot:100", Executable: "/pinned/tmux"}, PaneID: "%0", Child: processidentity.Identity{PID: 101, UID: 501, ParentPID: 100, Birth: "boot:101", Executable: "/pinned/zeo"}}
	return store, intent, nonce, binding, now
}

func prepareChild(t *testing.T, s *Store, intent Intent, b Binding, now time.Time) {
	t.Helper()
	if _, err := s.Begin(intent, now); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Advance(intent.ID, Intended, Reserved, Binding{}, now); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Advance(intent.ID, Reserved, ChildStarted, b, now); err != nil {
		t.Fatal(err)
	}
}

func TestSingleUseRedemptionSurvivesReopen(t *testing.T) {
	s, intent, nonce, b, now := fixture(t)
	prepareChild(t, s, intent, b, now)
	event, err := s.Redeem(intent.ID, nonce, intent.ProfileDigest, b.Child, b, now, proofFor(intent, now))
	if err != nil || event.State != Activated || event.Authority != "NONE" {
		t.Fatalf("redemption: %+v %v", event, err)
	}
	reopened, err := NewStore(s.path)
	if err != nil {
		t.Fatal(err)
	}
	defer reopened.Close()
	if _, err := reopened.Redeem(intent.ID, nonce, intent.ProfileDigest, b.Child, b, now, proofFor(intent, now)); err == nil {
		t.Fatal("nonce replay after controller restart")
	}
	if _, err := reopened.Advance(intent.ID, Activated, ChildStarted, b, now); err == nil {
		t.Fatal("activated child was re-spawnable")
	}
	for _, entry := range mustEntries(t, s.path) {
		if strings.HasSuffix(entry.Name(), ".json") {
			data, err := os.ReadFile(filepath.Join(s.path, entry.Name()))
			if err != nil {
				t.Fatal(err)
			}
			if strings.Contains(string(data), nonce) {
				t.Fatal("raw nonce persisted")
			}
		}
	}
}

func TestWrongPeerBirthNonceProfileAndServerRefuse(t *testing.T) {
	for _, mode := range []string{"peer", "birth", "nonce", "profile", "server", "expired"} {
		t.Run(mode, func(t *testing.T) {
			s, intent, nonce, b, now := fixture(t)
			prepareChild(t, s, intent, b, now)
			peer := b.Child
			live := b
			profile := intent.ProfileDigest
			switch mode {
			case "peer":
				peer.PID++
			case "birth":
				peer.Birth += "-new"
			case "nonce":
				nonce = "wrong"
			case "profile":
				profile = strings.Repeat("c", 64)
			case "server":
				live.Server.Birth += "-new"
			case "expired":
				now = intent.ExpiresAt
			}
			if _, err := s.Redeem(intent.ID, nonce, profile, peer, live, now, proofFor(intent, now)); err == nil {
				t.Fatal("wrong activation accepted")
			}
			state, err := s.Status(intent.ID)
			if err != nil || state.State != ChildStarted {
				t.Fatalf("failed redemption mutated state: %+v %v", state, err)
			}
		})
	}
}

func TestConcurrentStoresCannotReserveSameTargetOrWorkspace(t *testing.T) {
	for _, collision := range []string{"target", "workspace"} {
		t.Run(collision, func(t *testing.T) {
			s, intent, _, _, now := fixture(t)
			other, err := NewStore(s.path)
			if err != nil {
				t.Fatal(err)
			}
			defer other.Close()
			second := intent
			second.ID = "launch-second"
			second.NonceHash = strings.Repeat("d", 64)
			if collision == "target" {
				second.WorkspaceIdentity = "other-workspace"
			} else {
				second.Target = "other-target"
			}
			var wg sync.WaitGroup
			results := make(chan error, 2)
			for n, store := range []*Store{s, other} {
				wg.Add(1)
				go func(n int, store *Store) {
					defer wg.Done()
					candidate := intent
					if n == 1 {
						candidate = second
					}
					_, err := store.Begin(candidate, now)
					results <- err
				}(n, store)
			}
			wg.Wait()
			close(results)
			success := 0
			for err := range results {
				if err == nil {
					success++
				}
			}
			if success != 1 {
				t.Fatalf("%d concurrent reservations succeeded", success)
			}
		})
	}
}

func TestActivationFaultBoundariesNeverAllowDuplicateRedemption(t *testing.T) {
	for _, point := range []string{"written", "synced", "linked", "directory_synced"} {
		t.Run(point, func(t *testing.T) {
			s, intent, nonce, b, now := fixture(t)
			prepareChild(t, s, intent, b, now)
			s.fault = func(step string) error {
				if step == point {
					return errors.New("simulated crash")
				}
				return nil
			}
			if _, err := s.Redeem(intent.ID, nonce, intent.ProfileDigest, b.Child, b, now, proofFor(intent, now)); err == nil {
				t.Fatal("fault not exercised")
			}
			reopened, err := NewStore(s.path)
			if err != nil {
				t.Fatal(err)
			}
			defer reopened.Close()
			state, err := reopened.Status(intent.ID)
			if err != nil {
				t.Fatal(err)
			}
			_, redeemErr := reopened.Redeem(intent.ID, nonce, intent.ProfileDigest, b.Child, b, now, proofFor(intent, now))
			if point == "written" || point == "synced" {
				if state.State != ChildStarted || redeemErr != nil {
					t.Fatalf("precommit failure lost exact prior state: %s %v", state.State, redeemErr)
				}
			} else {
				if state.State != Activated || redeemErr == nil {
					t.Fatalf("postcommit failure allowed replay: %s %v", state.State, redeemErr)
				}
			}
		})
	}
}

func TestUnresolvedCreationNeverReturnsToSpawnableState(t *testing.T) {
	s, intent, _, _, now := fixture(t)
	if _, err := s.Begin(intent, now); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Advance(intent.ID, Intended, Reserved, Binding{}, now); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Advance(intent.ID, Reserved, RecoveryRequired, Binding{}, now); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Advance(intent.ID, RecoveryRequired, Reserved, Binding{}, now); err == nil {
		t.Fatal("ambiguous child allowed automatic respawn")
	}
}

func TestMovedRootAndChangedJournalRefuse(t *testing.T) {
	s, intent, _, _, now := fixture(t)
	if _, err := s.Begin(intent, now); err != nil {
		t.Fatal(err)
	}
	name := eventName(Event{Intent: intent})
	if err := os.WriteFile(filepath.Join(s.path, name), []byte("{}"), 0o600); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Status(intent.ID); err == nil {
		t.Fatal("changed journal accepted")
	}
	moved := s.path + "-moved"
	if err := os.Rename(s.path, moved); err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = os.RemoveAll(moved) })
	if err := os.Mkdir(s.path, 0o700); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Status(intent.ID); err == nil {
		t.Fatal("replacement root accepted")
	}
	if entries := mustEntries(t, s.path); len(entries) != 0 {
		t.Fatal("replacement root mutated")
	}
}

func mustEntries(t *testing.T, path string) []os.DirEntry {
	t.Helper()
	entries, err := os.ReadDir(path)
	if err != nil {
		t.Fatal(err)
	}
	return entries
```

### S018 — `internal/terminalactivation/store_test.go` — lines 251–255, segment 2/2

Full-file SHA-256: `42504a126570176df5fdad52b2c067c80020ac01183d674f5ed38cf58481744d`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
}

func proofFor(intent Intent, now time.Time) seatprofile.Verification {
	return seatprofile.Verification{Schema: "zeo.seat-profile-verification/v1", ProfileDigest: intent.ProfileDigest, ProfileID: "fixture-profile", Seat: "review", Account: "fixture-account", AccountID: 42, API: "AUTHENTICATED", SSH: "AUTHENTICATED", Authority: "NONE", ObservedAt: now, ExpiresAt: now.Add(time.Minute)}
}
```

### S019 — `internal/seatprofile/action.go` — lines 1–161, segment 1/1

Full-file SHA-256: `c0c54e4c04688564f1052db114f21f7cc0585bfdff70e009e628059583004422`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package seatprofile

import (
	"context"
	"errors"
	"strings"
)

// ValidateToolArguments limits the identity-preserving command surface. It is a
// cooperative tool boundary, not an OS sandbox or an effect authorization grant.
func ValidateToolArguments(tool string, args []string) error {
	refuse := errors.New("seatprofile.tool_arguments_refused")
	if len(args) == 0 || len(args) > 256 {
		return refuse
	}
	for _, arg := range args {
		if strings.ContainsAny(arg, "\x00\r\n") {
			return refuse
		}
	}
	switch tool {
	case "git":
		// Global -c, -C, --git-dir, --work-tree, --config-env and arbitrary Git
		// aliases never reach the pinned Git executable through this entry point.
		switch args[0] {
		case "status", "diff", "show", "log", "rev-parse", "ls-files", "ls-tree", "cat-file", "check-ignore", "check-attr", "for-each-ref", "describe", "blame", "shortlog", "add", "rm", "mv", "commit":
		case "config":
			if len(args) < 2 {
				return refuse
			}
			switch args[1] {
			case "--get", "--get-all", "--get-regexp", "--list", "-l":
			default:
				return refuse
			}
			for _, arg := range args[2:] {
				if strings.HasPrefix(arg, "-") {
					return refuse
				}
			}
		case "var":
			if len(args) != 2 || args[1] != "GIT_AUTHOR_IDENT" && args[1] != "GIT_COMMITTER_IDENT" {
				return refuse
			}
		case "branch":
			for _, arg := range args[1:] {
				if arg != "--list" && arg != "--show-current" && arg != "-a" && arg != "--all" {
					return refuse
				}
			}
		case "worktree":
			if len(args) < 2 || args[1] != "list" {
				return refuse
			}
		case "fetch", "push":
			// Only the already audited origin, with explicit refspecs, is supported.
			// A second remote or command-line URL requires another commissioned spec.
			if len(args) < 2 || args[1] != "origin" {
				return refuse
			}
			for _, arg := range args[2:] {
				if strings.HasPrefix(arg, "-") {
					switch arg {
					case "--set-upstream", "-u", "--dry-run", "--porcelain", "--prune", "--tags":
					default:
						return refuse
					}
				} else if strings.ContainsAny(arg, " :/@") || strings.HasPrefix(arg, "+") {
					// Slashes are valid branch names; validate them below instead of passing
					// URLs, deletion/ref-mapping syntax or arbitrary transport commands.
					if strings.ContainsAny(arg, " :@") || strings.HasPrefix(arg, "+") || strings.Contains(arg, "://") {
						return refuse
					}
				}
			}
		default:
			return refuse
		}
		for _, arg := range args[1:] {
			if arg == "--exec" || strings.HasPrefix(arg, "--exec=") || arg == "--ext-diff" || arg == "--textconv" || strings.HasPrefix(arg, "--output") || strings.HasPrefix(arg, "--author") || strings.HasPrefix(arg, "--committer") || strings.HasPrefix(arg, "--gpg-sign") || arg == "-S" || arg == "--no-verify" || arg == "-n" && args[0] == "commit" {
				return refuse
			}
		}
		if args[0] == "commit" {
			for _, arg := range args[1:] {
				if strings.HasPrefix(arg, "--reuse-message") || strings.HasPrefix(arg, "--reedit-message") {
					return refuse
				}
				// Short options can be attached or clustered. Permit only the
				// known message/file forms and standalone flags, never -CHEAD,
				// -cHEAD or -aCHEAD author reuse hidden inside one argument.
				if strings.HasPrefix(arg, "-") && !strings.HasPrefix(arg, "--") && !strings.HasPrefix(arg, "-m") && !strings.HasPrefix(arg, "-F") {
					switch arg {
					case "-v", "-q", "-s":
					default:
						return refuse
					}
				}
			}
			amend, reset := false, false
			for _, arg := range args[1:] {
				amend = amend || arg == "--amend"
				reset = reset || arg == "--reset-author"
			}
			if amend && !reset {
				return refuse
			}
		}
	case "gh":
		if args[0] != "api" && args[0] != "issue" && args[0] != "pr" && args[0] != "run" {
			return refuse
		}
		if args[0] == "api" && (len(args) < 2 || strings.HasPrefix(args[1], "-") || strings.Contains(args[1], ":") || strings.HasPrefix(args[1], "//")) {
			return refuse
		}
		for _, arg := range args[1:] {
			if strings.HasPrefix(arg, "-H") || arg == "--web" || arg == "--hostname" || strings.HasPrefix(arg, "--hostname=") || arg == "--header" || arg == "-H" || strings.HasPrefix(arg, "--header=") || arg == "checkout" {
				return refuse
			}
		}
	default:
		return refuse
	}
	return nil
}

// VerifyAction permits ordinary edits and commits while preserving the assigned
// branch and exact repository/worktree identities. It rebuilds the environment
// for every command and rechecks actual authentication for network operations.
func (l Loaded) VerifyAction(ctx context.Context, runner Runner, expected WorkspaceSnapshot, tool string, args []string) error {
	if err := ValidateToolArguments(tool, args); err != nil {
		return err
	}
	if err := l.Profile.Validate(); err != nil {
		return err
	}
	current, err := l.Profile.CaptureWorkspace(ctx, runner, Workspace{Path: expected.Worktree.Path, Branch: expected.Branch}, false)
	if err != nil {
		return err
	}
	if current.Worktree != expected.Worktree || current.Repository != expected.Repository || current.Registration != expected.Registration || current.Branch != expected.Branch || current.RoutingDigest != expected.RoutingDigest {
		return errors.New("seatprofile.action_workspace_changed")
	}
	// Resolve the effective origin at the mutation boundary. The earlier local
	// config audit has already refused includes, rewrites and auth overrides.
	if tool == "git" && (args[0] == "push" || args[0] == "fetch") {
		query := []string{"remote", "get-url", "--all", "origin"}
		if args[0] == "push" {
			query = []string{"remote", "get-url", "--push", "--all", "origin"}
		}
		result := runner.Run(ctx, l.Profile.Git.Path, query, l.Profile.Environment(), expected.Worktree.Path)
		if result.Code != 0 {
			return errors.New("seatprofile.action_remote_unavailable")
		}
		urls := strings.Split(strings.TrimSuffix(string(result.Stdout), "\n"), "\n")
		if len(urls) != 1 || !l.Profile.allowedRemote(urls[0]) {
			return errors.New("seatprofile.action_remote_refused")
		}
	}
	return nil
}
```

### S020 — `internal/seatprofile/action_test.go` — lines 1–100, segment 1/1

Full-file SHA-256: `8939cb0fb2600325a4d3ae92b1a122e1a7f0f437b12b420efb48d10221291638`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package seatprofile

import (
	"context"
	"os"
	"path/filepath"
	"testing"
)

func TestActionArgumentsRefuseIdentityAndTransportEscapes(t *testing.T) {
	for _, args := range [][]string{
		{"-c", "credential.helper=foreign", "push", "origin"},
		{"-C", "/another/checkout", "status"},
		{"--config-env=user.name=FOREIGN", "status"},
		{"push", "https://github.com/owner/other"},
		{"push", "origin", "--receive-pack=foreign"},
		{"push", "origin", "--force"},
		{"push", "origin", ":main"},
		{"commit", "--author=Foreign"},
		{"commit", "-C", "foreign-commit"},
		{"commit", "-Cforeign-commit"},
		{"commit", "-cforeign-commit"},
		{"commit", "-aCforeign-commit"},
		{"commit", "--reuse-message=foreign-commit"},
		{"commit", "-Sforeign-key"},
		{"commit", "--amend"},
		{"commit", "--no-verify"},
		{"config", "--global", "user.name", "Foreign"},
		{"worktree", "add", "another"},
		{"branch", "-D", "other"},
		{"reset", "--hard"},
	} {
		if ValidateToolArguments("git", args) == nil {
			t.Errorf("accepted git escape %q", args)
		}
	}
	for _, args := range [][]string{{"auth", "token"}, {"api", "https://foreign.invalid"}, {"api", "user", "-HAuthorization: foreign"}, {"api", "user", "--hostname=foreign.invalid"}, {"pr", "checkout", "1"}} {
		if ValidateToolArguments("gh", args) == nil {
			t.Errorf("accepted gh escape %q", args)
		}
	}
	for _, args := range [][]string{{"status", "--short"}, {"push", "origin", "seat/test", "--set-upstream"}, {"fetch", "origin", "seat/test"}, {"commit", "-m", "Flat commit"}, {"var", "GIT_AUTHOR_IDENT"}, {"worktree", "list", "--porcelain"}} {
		if err := ValidateToolArguments("git", args); err != nil {
			t.Errorf("ordinary operation refused %q: %v", args, err)
		}
	}
}

func TestActionRechecksConfigBranchAndProfileAfterOrdinaryCommit(t *testing.T) {
	loaded, _ := fixture(t)
	p := loaded.Profile
	runner := ExecRunner{}
	ctx := context.Background()
	work := filepath.Join(p.Home, "work")
	if err := os.Mkdir(work, 0700); err != nil {
		t.Fatal(err)
	}
	git := func(args ...string) {
		t.Helper()
		if runner.Run(ctx, p.Git.Path, args, p.Environment(), work).Code != 0 {
			t.Fatalf("fixture git failed %q", args)
		}
	}
	git("init", "-b", "seat/test")
	git("commit", "--allow-empty", "-m", "Initial")
	expected, err := p.CaptureWorkspace(ctx, runner, Workspace{Path: work, Branch: "seat/test"}, true)
	if err != nil {
		t.Fatal(err)
	}
	git("commit", "--allow-empty", "-m", "Ordinary work")
	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"status"}); err != nil {
		t.Fatal("normal commit broke assignment", err)
	}
	git("config", "core.sshCommand", "foreign")
	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"push", "origin", "seat/test"}); err == nil {
		t.Fatal("late authentication override accepted")
	}
	git("config", "--unset", "core.sshCommand")
	git("checkout", "-b", "seat/wrong")
	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"status"}); err == nil {
		t.Fatal("late branch switch accepted")
	}
	git("checkout", "seat/test")
	git("remote", "add", "origin", "https://github.com/fixture/changed.git")
	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"push", "origin", "seat/test"}); err == nil {
		t.Fatal("remote routing drift accepted")
	}
	git("remote", "remove", "origin")
	git("config", "commit.gpgSign", "true")
	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"commit", "-m", "Signed"}); err == nil {
		t.Fatal("unapproved signing policy accepted")
	}
	git("config", "--unset", "commit.gpgSign")
	if err := os.WriteFile(p.GHFiles[0].Path, []byte("changed store"), 0600); err != nil {
		t.Fatal(err)
	}
	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"status"}); err == nil {
		t.Fatal("late profile-store drift accepted")
	}
}
```

### S021 — `internal/seatprofile/profile.go` — lines 1–250, segment 1/2

Full-file SHA-256: `1aa0160cbde4083951717597cbe7a1d2bcd5f87da4a2354d4542d572d6b39b51`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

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
```

### S021 — `internal/seatprofile/profile.go` — lines 251–387, segment 2/2

Full-file SHA-256: `1aa0160cbde4083951717597cbe7a1d2bcd5f87da4a2354d4542d572d6b39b51`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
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

