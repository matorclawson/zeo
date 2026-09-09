## Self-contained implementation packet — Part 01/14

Snapshot: `aae7fb06ce0f774e843da521619ed60a3a16caf0`. All source and evidence in this comment are inline; repository access is unnecessary to read them. Source identifiers locate files in the issue-body index. Older comments are historical; the updated issue body defines the current review scope.

### S001 — `cmd/zeo/terminal.go` — lines 1–110, segment 1/1

Full-file SHA-256: `938ecc1d1d3017b91db360ceea64ca3cd1ad8f2d6777afbf2f827c09301c8b4a`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package main

import (
	"context"
	"encoding/json"
	"errors"
	"flag"
	"io"
	"os"
	"path/filepath"
	"strings"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/terminal"
)

// terminalCommand inspects infrastructure and launches explicit operator consoles.
// Console state never registers an actor or grants organizational authority.
func terminalCommand(args []string) error {
	if len(args) > 0 && args[0] == "prepare-console" {
		return prepareConsole(args[1:])
	}
	if len(args) > 0 && (args[0] == "launch" || args[0] == "console-status" || args[0] == "child") {
		return terminalConsoleCommand(args)
	}
	if len(args) > 0 && args[0] == "profile-check" {
		return terminalProfileCheck(args[1:])
	}
	return runTerminalCommand(args, terminal.Inspector{
		Runner: terminal.ExecRunner{}, Now: time.Now,
	}, os.Stdout)
}

func runTerminalCommand(args []string, inspector terminal.Inspector, out io.Writer) error {
	if len(args) == 0 {
		return errors.New("usage: zeo terminal <inspect|plan|status> --socket <absolute socket> [--runtime-root <absolute root>]")
	}
	if args[0] != "inspect" && args[0] != "plan" && args[0] != "status" {
		return errors.New("terminal.command_unknown")
	}
	flags := flag.NewFlagSet("terminal "+args[0], flag.ContinueOnError)
	socket := flags.String("socket", "", "explicit canonical tmux socket")
	root := flags.String("runtime-root", "", "canonical terminal journal root; required for plan and status")
	sessions := flags.String("sessions", "", "comma-separated expected session names; required for plan")
	planID := flags.String("plan", "", "persisted adoption plan identity; required for status")
	maximumAge := flags.Duration("max-age", 30*time.Second, "observation freshness, in whole seconds")
	if err := flags.Parse(args[1:]); err != nil {
		return err
	}
	if flags.NArg() != 0 || !filepath.IsAbs(*socket) || filepath.Clean(*socket) != *socket {
		return errors.New("terminal.explicit_socket_required")
	}
	if *maximumAge < time.Second || *maximumAge%time.Second != 0 {
		return errors.New("terminal.maximum_age_invalid")
	}
	if (*root != "" && (!filepath.IsAbs(*root) || filepath.Clean(*root) != *root)) || (args[0] != "inspect" && *root == "") {
		return errors.New("terminal.explicit_root_required")
	}
	switch args[0] {
	case "inspect":
		if *sessions != "" || *planID != "" {
			return errors.New("terminal.inspect_options_invalid")
		}
	case "plan":
		if *sessions == "" || *planID != "" {
			return errors.New("terminal.expected_sessions_required")
		}
	case "status":
		if *planID == "" || *sessions != "" {
			return errors.New("terminal.plan_identity_required")
		}
	}
	inspector.Socket = *socket
	ctx, cancel := context.WithTimeout(context.Background(), 15*time.Second)
	defer cancel()
	observation, err := inspector.Inspect(ctx)
	if err != nil {
		return err
	}
	store := terminal.Store{Root: *root}
	var result any
	switch args[0] {
	case "inspect":
		if *root != "" {
			if _, err := store.PersistObservation(observation); err != nil {
				return err
			}
		}
		result = observation
	case "plan":
		plan, err := terminal.BuildAdoptionPlan(observation, strings.Split(*sessions, ","), inspector.Now().UTC(), *maximumAge)
		if err != nil {
			return err
		}
		if _, err := store.PersistObservation(observation); err != nil {
			return err
		}
		if _, err := store.PersistPlan(plan); err != nil {
			return err
		}
		result = plan
	case "status":
		status, err := store.Status(*planID, observation, inspector.Now().UTC())
		if err != nil {
			return err
		}
		result = status
	}
	return json.NewEncoder(out).Encode(result)
}
```

### S002 — `cmd/zeo/terminal_console.go` — lines 1–177, segment 1/1

Full-file SHA-256: `9a29fbddaf16b0c9c926abd17de942d25f3d20e7380b1bec2cb935b14c0584ab`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package main

import (
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"flag"
	"os"
	"path/filepath"
	"strings"
	"syscall"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/domain"
	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"github.com/zeroemployeeorg/zero-employee/internal/service"
	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
)

func terminalConsoleCommand(args []string) error {
	flags := flag.NewFlagSet("terminal "+args[0], flag.ContinueOnError)
	root := flags.String("runtime-root", "", "explicit coordinator runtime root")
	spec := flags.String("spec", "", "private console launch specification")
	id := flags.String("id", "", "recorded console launch id")
	if err := flags.Parse(args[1:]); err != nil {
		return err
	}
	if flags.NArg() != 0 || !filepath.IsAbs(*root) || filepath.Clean(*root) != *root {
		return errors.New("terminal.explicit_runtime_root_required")
	}
	switch args[0] {
	case "launch":
		if *spec == "" || *id != "" {
			return errors.New("terminal.launch_options_invalid")
		}
		return callActor(*root, "terminal.launch", service.TerminalRequest{SpecFile: *spec})
	case "console-status":
		if *id == "" || *spec != "" {
			return errors.New("terminal.status_options_invalid")
		}
		return callActor(*root, "terminal.status", service.TerminalRequest{ID: *id})
	case "child":
		if *id == "" || *spec != "" || strings.ContainsAny(*id, "/\\.\x00\r\n") {
			return errors.New("terminal.child_options_invalid")
		}
		return terminalChild(*root, *id)
	}
	return errors.New("terminal.console_command_unknown")
}

func terminalChild(root, id string) error {
	if err := (buildidentity.ExecutableSource{}).Current().Validate(); err != nil {
		return errors.New("terminal.clean_child_build_required")
	}
	spec, specDigest, err := terminalactivation.LoadSpec(filepath.Join(root, "terminal-activation", id+".spec"))
	if err != nil {
		return err
	}
	if spec.ID != id {
		return errors.New("terminal.child_spec_mismatch")
	}
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	profile, verification, err := spec.Verify(ctx)
	if err != nil {
		return err
	}
	peer, err := processidentity.Observe(os.Getpid())
	if err != nil {
		return errors.New("terminal.child_identity_unavailable")
	}
	nonce, err := terminalChallenge(ctx, root, id)
	if err != nil {
		return err
	}
	params, err := json.Marshal(service.TerminalRequest{ID: id, Nonce: nonce})
	if err != nil {
		return errors.New("terminal.child_request_invalid")
	}
	var receipt terminalactivation.Event
	for {
		response, err := service.Call(ctx, filepath.Join(root, "service", "zeo.sock"), service.RequestEnvelope{APIVersion: service.APIVersion, RequestID: domain.MustNewID("request"), Method: "terminal.activate", Params: params})
		if err != nil {
			return errors.New("terminal.activation_outcome_unresolved")
		}
		if response.Error != nil {
			if response.Error.Code != "terminal.child_not_recorded" {
				return errors.New("terminal.activation_refused")
			}
			select {
			case <-ctx.Done():
				return errors.New("terminal.child_recording_timeout")
			case <-time.After(50 * time.Millisecond):
				continue
			}
		}
		data, err := json.Marshal(response.Result)
		if err != nil || json.Unmarshal(data, &receipt) != nil {
			return errors.New("terminal.activation_receipt_invalid")
		}
		break
	}
	if receipt.State != terminalactivation.Activated || receipt.Intent.ID != id || receipt.Intent.SpecDigest != specDigest || receipt.Intent.ProfileDigest != profile.Digest || receipt.Binding.Child != peer || receipt.Authority != "NONE" || !receipt.Intent.ExpiresAt.After(time.Now().UTC()) || !verification.ExpiresAt.After(time.Now().UTC()) {
		return errors.New("terminal.activation_receipt_mismatch")
	}
	nonceDigest := sha256.Sum256([]byte(nonce))
	if receipt.Intent.NonceHash != hex.EncodeToString(nonceDigest[:]) {
		return errors.New("terminal.activation_nonce_mismatch")
	}
	if receipt.Intent.RuntimeReleaseSHA != (buildidentity.ExecutableSource{}).Current().Revision {
		return errors.New("terminal.activation_runtime_mismatch")
	}
	// One last local check after acknowledgement. No nonce is passed into the
	// provider environment or arguments, and exec preserves the bound PID/birth.
	if processidentity.Verify(peer) != nil || seatprofile.ValidateExecutable(spec.Provider) != nil || profile.Profile.Validate() != nil {
		return errors.New("terminal.child_preexec_drift")
	}
	if err := installConsoleTools(root, id); err != nil {
		return err
	}
	env := consoleEnvironment(profile.Profile, root, id)
	for _, key := range []string{"TMUX", "TMUX_PANE", "TERM", "COLORTERM"} {
		if value := os.Getenv(key); value != "" {
			env = append(env, key+"="+value)
		}
	}
	env = append(env, "ZEO_TMUX_SEAT="+profile.Profile.Seat, "ZEO_TMUX_ACCOUNT="+profile.Profile.Account)
	current, err := profile.Profile.CaptureWorkspace(ctx, seatprofile.ExecRunner{}, seatprofile.Workspace{Path: spec.Workspace.Worktree.Path, Branch: spec.Workspace.Branch, Head: spec.Workspace.Head}, true)
	if err != nil || current != spec.Workspace {
		return errors.New("terminal.workspace_changed")
	}
	directory, err := spec.Workspace.OpenDirectory()
	if err != nil {
		return err
	}
	defer directory.Close()
	if err := directory.Chdir(); err != nil {
		return errors.New("terminal.workspace_unavailable")
	}
	if err := syscall.Exec(spec.Provider.Path, append([]string{spec.Provider.Path}, spec.Arguments...), env); err != nil {
		return errors.New("terminal.provider_exec_failed")
	}
	return nil
}

func terminalChallenge(ctx context.Context, root, id string) (string, error) {
	params, _ := json.Marshal(service.TerminalRequest{ID: id})
	for {
		response, err := service.Call(ctx, filepath.Join(root, "service", "zeo.sock"), service.RequestEnvelope{APIVersion: service.APIVersion, RequestID: domain.MustNewID("request"), Method: "terminal.challenge", Params: params})
		if err != nil {
			return "", errors.New("terminal.challenge_outcome_unresolved")
		}
		if response.Error != nil {
			if response.Error.Code != "terminal.child_not_recorded" {
				return "", errors.New("terminal.challenge_refused")
			}
			select {
			case <-ctx.Done():
				return "", errors.New("terminal.child_recording_timeout")
			case <-time.After(50 * time.Millisecond):
				continue
			}
		}
		var challenge struct {
			Nonce string `json:"nonce"`
		}
		data, _ := json.Marshal(response.Result)
		if json.Unmarshal(data, &challenge) != nil || len(challenge.Nonce) != 64 {
			return "", errors.New("terminal.challenge_invalid")
		}
		return challenge.Nonce, nil
	}
}
```

### S003 — `cmd/zeo/terminal_prepare.go` — lines 1–111, segment 1/1

Full-file SHA-256: `d7cd824e74a0f83427fc392c9f2bc6b8b18434290ef76d14f306f90e0298ebb9`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package main

import (
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"flag"
	"io"
	"os"
	"path/filepath"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
)

func prepareConsole(args []string) error {
	flags := flag.NewFlagSet("terminal prepare-console", flag.ContinueOnError)
	profilePath := flags.String("profile", "", "private host profile")
	workspace := flags.String("workspace", "", "canonical assigned worktree")
	branch := flags.String("branch", "", "assigned worktree branch")
	provider := flags.String("provider", "", "canonical pinned provider executable")
	tmux := flags.String("tmux", "", "canonical pinned tmux executable")
	id := flags.String("id", "", "unique launch id")
	session := flags.String("session", "", "desired new session name on the runtime socket")
	output := flags.String("output", "", "new private host spec file")
	if err := flags.Parse(args); err != nil {
		return err
	}
	if !filepath.IsAbs(*output) || filepath.Clean(*output) != *output || *id == "" || *session == "" {
		return errors.New("terminal.prepare_options_invalid")
	}
	if err := seatprofile.ValidatePrivateDirectory(filepath.Dir(*output)); err != nil {
		return errors.New("terminal.spec_directory_unsafe")
	}
	profile, err := seatprofile.Load(*profilePath)
	if err != nil {
		return err
	}
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	snapshot, err := profile.Profile.CaptureWorkspace(ctx, seatprofile.ExecRunner{}, seatprofile.Workspace{Path: *workspace, Branch: *branch}, true)
	if err != nil {
		return err
	}
	providerRef, err := executableReference(*provider)
	if err != nil {
		return err
	}
	tmuxRef, err := executableReference(*tmux)
	if err != nil {
		return err
	}
	spec := terminalactivation.ConsoleSpec{Schema: "zeo.operator-console-spec/v2", ID: *id, Mode: "OPERATOR_CONSOLE", Session: *session, ProfileFile: *profilePath, ProfileDigest: profile.Digest, Workspace: snapshot, Tmux: tmuxRef, Provider: providerRef, Arguments: flags.Args()}
	if _, _, err := spec.Verify(ctx); err != nil {
		return err
	}
	data, err := json.Marshal(spec)
	if err != nil {
		return errors.New("terminal.spec_encoding_failed")
	}
	file, err := os.OpenFile(*output, os.O_CREATE|os.O_EXCL|os.O_WRONLY, 0o600)
	if err != nil {
		return errors.New("terminal.spec_output_exists_or_unavailable")
	}
	if _, err := file.Write(data); err != nil {
		file.Close()
		return errors.New("terminal.spec_write_failed")
	}
	if err := file.Sync(); err != nil {
		file.Close()
		return errors.New("terminal.spec_write_failed")
	}
	if err := file.Close(); err != nil {
		return errors.New("terminal.spec_write_failed")
	}
	parent, err := os.Open(filepath.Dir(*output))
	if err != nil {
		return errors.New("terminal.spec_sync_failed")
	}
	err = parent.Sync()
	parent.Close()
	if err != nil {
		return errors.New("terminal.spec_sync_failed")
	}
	digest := sha256.Sum256(data)
	return json.NewEncoder(os.Stdout).Encode(map[string]string{"id": spec.ID, "spec_digest": hex.EncodeToString(digest[:]), "authority": "NONE"})
}

func executableReference(path string) (seatprofile.FileReference, error) {
	if !filepath.IsAbs(path) || filepath.Clean(path) != path {
		return seatprofile.FileReference{}, errors.New("terminal.executable_path_invalid")
	}
	file, err := os.Open(path)
	if err != nil {
		return seatprofile.FileReference{}, errors.New("terminal.executable_unavailable")
	}
	hasher := sha256.New()
	n, err := io.Copy(hasher, io.LimitReader(file, 1024*1024*1024+1))
	file.Close()
	if err != nil || n > 1024*1024*1024 {
		return seatprofile.FileReference{}, errors.New("terminal.executable_unavailable")
	}
	ref := seatprofile.FileReference{Path: path, SHA256: hex.EncodeToString(hasher.Sum(nil))}
	if err := seatprofile.ValidateExecutable(ref); err != nil {
		return seatprofile.FileReference{}, err
	}
	return ref, nil
}
```

### S004 — `cmd/zeo/terminal_profile.go` — lines 1–45, segment 1/1

Full-file SHA-256: `0bb28e4cc7bca7ec75e2d7071323fc660014df4916aee7e5e4d71e862b829de3`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package main

import (
	"context"
	"encoding/json"
	"errors"
	"flag"
	"os"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
)

func terminalProfileCheck(args []string) error {
	flags := flag.NewFlagSet("terminal profile-check", flag.ContinueOnError)
	path := flags.String("profile", "", "private host profile manifest")
	workspace := flags.String("workspace", "", "exact canonical worktree to verify")
	branch := flags.String("branch", "", "expected worktree branch")
	head := flags.String("head", "", "optional expected worktree commit")
	if err := flags.Parse(args); err != nil {
		return err
	}
	if flags.NArg() != 0 || *path == "" || ((*workspace == "") != (*branch == "")) || (*head != "" && *workspace == "") {
		return errors.New("terminal.profile_check_options_invalid")
	}
	loaded, err := seatprofile.Load(*path)
	if err != nil {
		return err
	}
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	if *workspace != "" {
		if err := loaded.Profile.VerifyWorkspace(ctx, seatprofile.ExecRunner{}, seatprofile.Workspace{Path: *workspace, Branch: *branch, Head: *head}, true); err != nil {
			return err
		}
	}
	verification, err := loaded.Verify(ctx, seatprofile.ExecRunner{}, time.Now().UTC())
	if err != nil {
		return err
	}
	if *workspace != "" {
		verification.Authorship = "GIT_IDENT_VERIFIED"
	}
	return json.NewEncoder(os.Stdout).Encode(verification)
}
```

### S005 — `cmd/zeo/terminal_test.go` — lines 1–140, segment 1/1

Full-file SHA-256: `ce8e6815f38e02eb982c6c980d0dcb209e424ce7ebdc3bbf0eaca8ba76db2248`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package main

import (
	"bytes"
	"context"
	"encoding/json"
	"fmt"
	"os"
	"path/filepath"
	"strings"
	"testing"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/terminal"
)

type terminalCLIRunner struct {
	t      *testing.T
	socket string
	pid    int
	calls  int
}

func (r *terminalCLIRunner) Run(_ context.Context, name string, args ...string) ([]byte, error) {
	r.calls++
	if name != "tmux" || len(args) < 3 || args[0] != "-S" || args[1] != r.socket {
		r.t.Fatalf("unscoped execution: %s %v", name, args)
	}
	switch args[2] {
	case "display-message":
		return []byte("700\x1f1788780000\n"), nil
	case "list-sessions":
		return []byte("$0\x1freview\n"), nil
	case "list-panes":
		var lines []string
		for n, seat := range []string{"master", "principal", "sparring", "steward"} {
			lines = append(lines, fmt.Sprintf("$0\x1freview\x1f@0\x1f%%%d\x1f%s\x1f0\x1f%d\x1f\x1f/dev/ttys%d\x1fzsh\x1f/work\x1fteam", n, seat, r.pid+n, n))
		}
		return []byte(strings.Join(lines, "\n") + "\n"), nil
	default:
		r.t.Fatalf("tmux mutation: %v", args)
		return nil, nil
	}
}

func (r *terminalCLIRunner) ProcessStartedAt(_ context.Context, _ int) (time.Time, error) {
	return time.Unix(1788780000, 0).UTC(), nil
}

func terminalCLIFixture(t *testing.T) (terminal.Inspector, *terminalCLIRunner, string) {
	t.Helper()
	root, err := filepath.EvalSymlinks(t.TempDir())
	if err != nil {
		t.Fatal(err)
	}
	runner := &terminalCLIRunner{t: t, socket: filepath.Join(root, "tmux.sock"), pid: 800}
	return terminal.Inspector{
		Runner: runner, Now: func() time.Time { return time.Unix(1788780060, 0).UTC() },
		BuildIdentitySource: buildidentity.SourceFunc(func() buildidentity.Identity {
			return buildidentity.Identity{Revision: strings.Repeat("a", 40), Available: true}
		}),
	}, runner, root
}

func TestTerminalCLIPlanStatusAndChangedPaneRefusal(t *testing.T) {
	inspector, runner, root := terminalCLIFixture(t)
	var out bytes.Buffer
	base := []string{"--socket", runner.socket, "--runtime-root", root}
	args := append([]string{"plan"}, base...)
	args = append(args, "--sessions", "review")
	if err := runTerminalCommand(args, inspector, &out); err != nil {
		t.Fatal(err)
	}
	var plan terminal.AdoptionPlan
	if err := json.Unmarshal(out.Bytes(), &plan); err != nil {
		t.Fatal(err)
	}
	if len(plan.Entries) != 4 || plan.ProcessDisposition != terminal.ProcessPreserve {
		t.Fatalf("unexpected plan: %+v", plan)
	}
	for _, entry := range plan.Entries {
		if entry.Disposition != terminal.DispositionAdopt || entry.CredentialState != terminal.CredentialUnknown || entry.ControlState != terminal.ControlUnknown {
			t.Fatalf("invented activation: %+v", entry)
		}
	}
	args = append([]string{"status"}, base...)
	args = append(args, "--plan", plan.PlanID)
	out.Reset()
	if err := runTerminalCommand(args, inspector, &out); err != nil {
		t.Fatal(err)
	}
	runner.pid++
	out.Reset()
	if err := runTerminalCommand(args, inspector, &out); err == nil || out.Len() != 0 {
		t.Fatalf("changed pane accepted: %v %s", err, out.String())
	}
	entries, err := os.ReadDir(root)
	if err != nil || len(entries) != 1 || entries[0].Name() != "terminal" {
		t.Fatalf("unexpected non-terminal effect: %v %v", entries, err)
	}
}

func TestTerminalCLIRefusesBeforeQuery(t *testing.T) {
	for _, args := range [][]string{
		nil, {"launch"}, {"inspect"}, {"inspect", "--socket", "relative"},
		{"plan", "--socket", "/canonical/socket"},
		{"status", "--socket", "/canonical/socket", "--runtime-root", "/canonical/root"},
		{"inspect", "--socket", "/canonical/socket", "extra"},
		{"inspect", "--socket", "/canonical/socket", "--max-age", "1ns"},
	} {
		t.Run(strings.Join(args, " "), func(t *testing.T) {
			inspector, runner, _ := terminalCLIFixture(t)
			var out bytes.Buffer
			if err := runTerminalCommand(args, inspector, &out); err == nil || runner.calls != 0 || out.Len() != 0 {
				t.Fatalf("invalid input queried tmux: %v %d %s", err, runner.calls, out.String())
			}
		})
	}
}

func TestTerminalCLIInspectWithoutRootHasNoJournalEffect(t *testing.T) {
	inspector, runner, root := terminalCLIFixture(t)
	var out bytes.Buffer
	if err := runTerminalCommand([]string{"inspect", "--socket", runner.socket}, inspector, &out); err != nil {
		t.Fatal(err)
	}
	entries, err := os.ReadDir(root)
	if err != nil || len(entries) != 0 {
		t.Fatalf("inspect wrote files: %v %v", entries, err)
	}
	inspector.BuildIdentitySource = buildidentity.SourceFunc(func() buildidentity.Identity {
		return buildidentity.Identity{Revision: strings.Repeat("a", 40), Available: true, Modified: true}
	})
	runner.calls = 0
	out.Reset()
	if err := runTerminalCommand([]string{"inspect", "--socket", runner.socket}, inspector, &out); err == nil || runner.calls != 0 || out.Len() != 0 {
		t.Fatalf("dirty executable queried tmux: %v %d", err, runner.calls)
	}
}
```

### S006 — `cmd/zeo/terminal_tool.go` — lines 1–139, segment 1/1

Full-file SHA-256: `19d8d941ba46a7ddb7460a22ec9567b0b6232d22b96ebb4a652c323d49de1387`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package main

import (
	"context"
	"errors"
	"os"
	"path/filepath"
	"strings"
	"syscall"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
)

// Called only when the runtime binary is invoked through its generated git/gh
// tool entry points. Environment selects a record, never supplies authority.
func terminalTool(tool string, args []string) error {
	root, id := os.Getenv("ZEO_TERMINAL_RUNTIME_ROOT"), os.Getenv("ZEO_TERMINAL_LAUNCH_ID")
	if !filepath.IsAbs(root) || filepath.Clean(root) != root || id == "" || strings.ContainsAny(id, "/\\.\x00\r\n") {
		return errors.New("terminal.tool_context_required")
	}
	store, err := terminalactivation.NewStore(filepath.Join(root, "terminal-activation"))
	if err != nil {
		return err
	}
	defer store.Close()
	event, err := store.Status(id)
	if err != nil {
		return err
	}
	if event.State != terminalactivation.Activated && event.State != terminalactivation.ProviderStarted {
		return errors.New("terminal.tool_activation_required")
	}
	spec, digest, err := terminalactivation.LoadSpec(filepath.Join(root, "terminal-activation", id+".spec"))
	if err != nil || digest != event.Intent.SpecDigest {
		return errors.New("terminal.tool_spec_changed")
	}
	provider := event.Binding.Child
	provider.Executable = spec.Provider.Path
	if processidentity.Verify(provider) != nil || !descendsFrom(provider) {
		return errors.New("terminal.tool_process_unbound")
	}
	cwd, err := os.Getwd()
	if err != nil {
		return errors.New("terminal.tool_workspace_unavailable")
	}
	relative, err := filepath.Rel(spec.Workspace.Worktree.Path, cwd)
	if err != nil || relative == ".." || strings.HasPrefix(relative, ".."+string(filepath.Separator)) {
		return errors.New("terminal.tool_workspace_unassigned")
	}
	loaded, err := seatprofile.Load(spec.ProfileFile)
	if err != nil || loaded.Digest != spec.ProfileDigest {
		return errors.New("terminal.tool_profile_changed")
	}
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	if err := loaded.VerifyAction(ctx, seatprofile.ExecRunner{}, spec.Workspace, tool, args); err != nil {
		return err
	}
	if tool == "gh" || args[0] == "fetch" || args[0] == "push" {
		if _, err := loaded.Verify(ctx, seatprofile.ExecRunner{}, time.Now().UTC()); err != nil {
			return err
		}
		// Network observation cannot make an earlier workspace check fresh.
		if err := loaded.VerifyAction(ctx, seatprofile.ExecRunner{}, spec.Workspace, tool, args); err != nil {
			return err
		}
	}
	path := loaded.Profile.Git.Path
	if tool == "gh" {
		path = loaded.Profile.GH.Path
	}
	env := consoleEnvironment(loaded.Profile, root, id)
	if err := syscall.Exec(path, append([]string{path}, args...), env); err != nil {
		return errors.New("terminal.tool_exec_failed")
	}
	return nil
}

func descendsFrom(expected processidentity.Identity) bool {
	pid := os.Getppid()
	for n := 0; n < 64 && pid > 1; n++ {
		current, err := processidentity.Observe(pid)
		if err != nil {
			return false
		}
		if current.PID == expected.PID {
			return current == expected
		}
		if current.ParentPID == pid {
			return false
		}
		pid = current.ParentPID
	}
	return false
}

func consoleEnvironment(profile seatprofile.Profile, root, id string) []string {
	env := profile.Environment()
	for n, value := range env {
		if strings.HasPrefix(value, "PATH=") {
			env[n] = "PATH=" + filepath.Join(root, "terminal-tools", id) + ":/usr/bin:/bin:/usr/sbin:/sbin:/opt/homebrew/bin" + ":" + filepath.Join(profile.Home, ".local", "bin")
		}
	}
	return append(env, "ZEO_TERMINAL_RUNTIME_ROOT="+root, "ZEO_TERMINAL_LAUNCH_ID="+id)
}

func installConsoleTools(root, id string) error {
	parent := filepath.Join(root, "terminal-tools")
	if err := os.Mkdir(parent, 0700); err != nil && !errors.Is(err, os.ErrExist) {
		return errors.New("terminal.tools_unavailable")
	}
	if seatprofile.ValidatePrivateDirectory(parent) != nil {
		return errors.New("terminal.tools_unsafe")
	}
	dir := filepath.Join(parent, id)
	if err := os.Mkdir(dir, 0700); err != nil && !errors.Is(err, os.ErrExist) {
		return errors.New("terminal.tools_unavailable")
	}
	if seatprofile.ValidatePrivateDirectory(dir) != nil {
		return errors.New("terminal.tools_unsafe")
	}
	executable, err := os.Executable()
	if err != nil {
		return errors.New("terminal.tools_unavailable")
	}
	for _, tool := range []string{"git", "gh"} {
		path := filepath.Join(dir, tool)
		if err := os.Symlink(executable, path); err != nil {
			target, readErr := os.Readlink(path)
			if readErr != nil || target != executable {
				return errors.New("terminal.tools_conflict")
			}
		}
	}
	return nil
}
```

### S007 — `internal/service/terminal.go` — lines 1–250, segment 1/2

Full-file SHA-256: `ff95ba672a7fc266850524de4002fd7ba7d72d22615ef56841c5fb79a0c0499a`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package service

import (
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"io"
	"os"
	"os/exec"
	"path/filepath"
	"strconv"
	"strings"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
)

type terminalPeerKey struct{}

type TerminalRequest struct {
	SpecFile string `json:"spec_file,omitempty"`
	ID       string `json:"id,omitempty"`
	Nonce    string `json:"nonce,omitempty"`
}

type TerminalStatus struct {
	ID         string                   `json:"id"`
	State      terminalactivation.State `json:"state"`
	Process    string                   `json:"process"`
	Credential string                   `json:"credential"`
	Authority  string                   `json:"authority"`
	Socket     string                   `json:"socket"`
	Session    string                   `json:"session"`
}

func (c *Coordinator) handleTerminal(ctx context.Context, request RequestEnvelope) ResponseEnvelope {
	refuse := func(code string) ResponseEnvelope {
		return ResponseEnvelope{Error: &ErrorEnvelope{Code: code, Message: code}}
	}
	if _, ok := ctx.Value(terminalPeerKey{}).(processidentity.Identity); !ok {
		return refuse("terminal.authenticated_peer_required")
	}
	var params TerminalRequest
	if err := strictTerminalRequest(request.Params, &params); err != nil {
		return refuse("terminal.request_invalid")
	}
	root := filepath.Join(c.RuntimeRoot, "terminal-activation")
	if err := os.Mkdir(root, 0o700); err != nil && !errors.Is(err, os.ErrExist) {
		return refuse("terminal.store_unavailable")
	}
	store, err := terminalactivation.NewStore(root)
	if err != nil {
		return refuse("terminal.store_unsafe")
	}
	defer store.Close()
	var result any
	switch request.Method {
	case "terminal.launch":
		if params.SpecFile == "" || params.ID != "" || params.Nonce != "" {
			return refuse("terminal.request_invalid")
		}
		result, err = c.launchConsole(ctx, store, params.SpecFile)
	case "terminal.challenge":
		if params.ID == "" || params.Nonce != "" || params.SpecFile != "" {
			return refuse("terminal.request_invalid")
		}
		result, err = c.consoleChallenge(store, params.ID, ctx.Value(terminalPeerKey{}).(processidentity.Identity))
	case "terminal.activate":
		if params.ID == "" || params.Nonce == "" || params.SpecFile != "" {
			return refuse("terminal.request_invalid")
		}
		result, err = c.activateConsole(ctx, store, params, ctx.Value(terminalPeerKey{}).(processidentity.Identity))
	case "terminal.status":
		if params.ID == "" || params.Nonce != "" || params.SpecFile != "" {
			return refuse("terminal.request_invalid")
		}
		result, err = c.consoleStatus(ctx, store, params.ID)
	default:
		return refuse("terminal.method_unknown")
	}
	if err != nil {
		// Terminal functions return fixed diagnostic codes. Never forward raw
		// provider, filesystem, decoder or subprocess errors onto this socket.
		code := err.Error()
		if !strings.HasPrefix(code, "terminal.") && !strings.HasPrefix(code, "activation.") && !strings.HasPrefix(code, "seatprofile.") {
			code = "terminal.operation_failed"
		}
		return refuse(code)
	}
	return ResponseEnvelope{Result: result}
}

func strictTerminalRequest(data []byte, target any) error {
	decoder := json.NewDecoder(strings.NewReader(string(data)))
	decoder.DisallowUnknownFields()
	if err := decoder.Decode(target); err != nil {
		return err
	}
	if decoder.Decode(new(any)) != io.EOF {
		return errors.New("terminal.request_invalid")
	}
	return nil
}

func (c *Coordinator) launchConsole(ctx context.Context, store *terminalactivation.Store, path string) (TerminalStatus, error) {
	if err := c.servingBuildIdentity().Validate(); err != nil {
		return TerminalStatus{}, errors.New("terminal.clean_build_required")
	}
	spec, specDigest, err := terminalactivation.LoadSpec(path)
	if err != nil {
		return TerminalStatus{}, err
	}
	if existing, err := store.Status(spec.ID); err == nil {
		if existing.Intent.SpecDigest != specDigest {
			return TerminalStatus{}, errors.New("terminal.spec_conflict")
		}
		return c.consoleStatus(ctx, store, spec.ID)
	} else if err.Error() != "activation.intent_missing" {
		return TerminalStatus{}, err
	}
	profile, _, err := spec.Verify(ctx)
	if err != nil {
		return TerminalStatus{}, err
	}
	data, err := seatprofile.ReadPrivateDocument(path)
	if err != nil {
		return TerminalStatus{}, err
	}
	dataDigest := sha256.Sum256(data)
	if hex.EncodeToString(dataDigest[:]) != specDigest {
		return TerminalStatus{}, errors.New("terminal.spec_changed")
	}
	// Re-load identity after the verification interval before preserving bytes.
	confirmed, confirmedDigest, err := terminalactivation.LoadSpec(path)
	if err != nil || confirmedDigest != specDigest || confirmed.ID != spec.ID {
		return TerminalStatus{}, errors.New("terminal.spec_changed")
	}
	if err := store.PutSpec(spec.ID, data); err != nil {
		return TerminalStatus{}, err
	}
	socket := filepath.Join(c.RuntimeRoot, "terminal.sock")
	if len(socket) > 100 {
		return TerminalStatus{}, errors.New("terminal.socket_path_too_long")
	}
	nonce, nonceHash, err := terminalactivation.Nonce()
	if err != nil {
		return TerminalStatus{}, err
	}
	now := time.Now().UTC()
	intent := terminalactivation.Intent{ID: spec.ID, Target: socket + ":" + spec.Session, WorkspaceIdentity: spec.Workspace.ReservationKey(), SpecDigest: specDigest, ProfileDigest: spec.ProfileDigest, RuntimeReleaseSHA: c.servingBuildIdentity().Revision, NonceHash: nonceHash, ExpiresAt: now.Add(2 * time.Minute)}
	if _, err := store.Begin(intent, now); err != nil {
		return TerminalStatus{}, err
	}
	if _, err := store.Advance(spec.ID, terminalactivation.Intended, terminalactivation.Reserved, terminalactivation.Binding{}, time.Now().UTC()); err != nil {
		return TerminalStatus{}, err
	}
	// New-session refuses an occupied name. All terminal commands use this
	// explicit dedicated socket and never respawn, send input to or kill a pane.
	args := []string{"-S", socket, "-f", "/dev/null", "new-session", "-d", "-s", spec.Session, "-n", "team", "-c", spec.Workspace.Worktree.Path, "-P", "-F", "#{pane_id}", c.Executable, "terminal", "child", "--runtime-root", c.RuntimeRoot, "--id", spec.ID}
	current, workspaceErr := profile.Profile.CaptureWorkspace(ctx, seatprofile.ExecRunner{}, seatprofile.Workspace{Path: spec.Workspace.Worktree.Path, Branch: spec.Workspace.Branch, Head: spec.Workspace.Head}, true)
	if workspaceErr != nil || current != spec.Workspace || profile.Profile.Validate() != nil || seatprofile.ValidateExecutable(spec.Tmux) != nil {
		_, _ = store.Advance(spec.ID, terminalactivation.Reserved, terminalactivation.RecoveryRequired, terminalactivation.Binding{}, time.Now().UTC())
		return TerminalStatus{}, errors.New("terminal.precreation_drift")
	}
	command := exec.CommandContext(ctx, spec.Tmux.Path, args...)
	command.Env = profile.Profile.Environment()
	output, err := command.Output()
	if err != nil {
		_, _ = store.Advance(spec.ID, terminalactivation.Reserved, terminalactivation.RecoveryRequired, terminalactivation.Binding{}, time.Now().UTC())
		return TerminalStatus{}, errors.New("terminal.creation_unresolved")
	}
	pane := strings.TrimSpace(string(output))
	binding, err := consoleBinding(ctx, spec, socket, pane)
	if err != nil || binding.Child.Executable != c.Executable {
		_, _ = store.Advance(spec.ID, terminalactivation.Reserved, terminalactivation.RecoveryRequired, terminalactivation.Binding{}, time.Now().UTC())
		return TerminalStatus{}, errors.New("terminal.child_identity_unresolved")
	}
	c.terminalNonceMu.Lock()
	if c.terminalNonces == nil {
		c.terminalNonces = make(map[string]string)
	}
	c.terminalNonces[spec.ID] = nonce
	c.terminalNonceMu.Unlock()
	if _, err := store.Advance(spec.ID, terminalactivation.Reserved, terminalactivation.ChildStarted, binding, time.Now().UTC()); err != nil {
		c.terminalNonceMu.Lock()
		delete(c.terminalNonces, spec.ID)
		c.terminalNonceMu.Unlock()
		return TerminalStatus{}, err
	}
	return c.consoleStatus(ctx, store, spec.ID)
}

// The nonce never enters tmux argv, pane_start_command, environment or disk.
// Delivery is single-use to the already bound kernel peer. Lost acknowledgement
// or coordinator death loses the challenge and holds this intent for recovery.
func (c *Coordinator) consoleChallenge(store *terminalactivation.Store, id string, peer processidentity.Identity) (map[string]string, error) {
	state, err := store.Status(id)
	if err != nil {
		return nil, err
	}
	if state.State == terminalactivation.Reserved {
		return nil, errors.New("terminal.child_not_recorded")
	}
	if state.State != terminalactivation.ChildStarted || state.Binding.Child != peer || processidentity.Verify(peer) != nil || !state.Intent.ExpiresAt.After(time.Now().UTC()) {
		return nil, errors.New("terminal.challenge_refused")
	}
	c.terminalNonceMu.Lock()
	defer c.terminalNonceMu.Unlock()
	nonce, ok := c.terminalNonces[id]
	if !ok {
		return nil, errors.New("terminal.challenge_unavailable")
	}
	delete(c.terminalNonces, id)
	return map[string]string{"nonce": nonce}, nil
}

func (c *Coordinator) activateConsole(ctx context.Context, store *terminalactivation.Store, request TerminalRequest, peer processidentity.Identity) (terminalactivation.Event, error) {
	state, err := store.Status(request.ID)
	if err != nil {
		return terminalactivation.Event{}, err
	}
	if state.State == terminalactivation.Reserved {
		return terminalactivation.Event{}, errors.New("terminal.child_not_recorded")
	}
	if state.State != terminalactivation.ChildStarted {
		return terminalactivation.Event{}, errors.New("terminal.activation_replay_refused")
	}
	if c.servingBuildIdentity().Validate() != nil || state.Intent.RuntimeReleaseSHA != c.servingBuildIdentity().Revision {
		return terminalactivation.Event{}, errors.New("terminal.activation_runtime_changed")
	}
	spec, digest, err := terminalactivation.LoadSpec(filepath.Join(c.RuntimeRoot, "terminal-activation", request.ID+".spec"))
	if err != nil || digest != state.Intent.SpecDigest {
		return terminalactivation.Event{}, errors.New("terminal.spec_changed")
	}
	_, proof, err := spec.Verify(ctx)
	if err != nil {
		return terminalactivation.Event{}, err
	}
	live, err := consoleBinding(ctx, spec, filepath.Join(c.RuntimeRoot, "terminal.sock"), state.Binding.PaneID)
	if err != nil || processidentity.Verify(peer) != nil {
		return terminalactivation.Event{}, errors.New("terminal.child_changed")
	}
	return store.Redeem(request.ID, request.Nonce, spec.ProfileDigest, peer, live, time.Now().UTC(), proof)
}

func (c *Coordinator) consoleStatus(ctx context.Context, store *terminalactivation.Store, id string) (TerminalStatus, error) {
```

### S007 — `internal/service/terminal.go` — lines 251–316, segment 2/2

Full-file SHA-256: `ff95ba672a7fc266850524de4002fd7ba7d72d22615ef56841c5fb79a0c0499a`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
	event, err := store.Status(id)
	if err != nil {
		return TerminalStatus{}, err
	}
	spec, digest, err := terminalactivation.LoadSpec(filepath.Join(c.RuntimeRoot, "terminal-activation", id+".spec"))
	if err != nil || digest != event.Intent.SpecDigest {
		return TerminalStatus{}, errors.New("terminal.spec_changed")
	}
	// Reconcile only an already activated process; never launch while reading status.
	if event.State == terminalactivation.Activated {
		live, observeErr := consoleBinding(ctx, spec, filepath.Join(c.RuntimeRoot, "terminal.sock"), event.Binding.PaneID)
		expected := event.Binding.Child
		expected.Executable = spec.Provider.Path
		if observeErr == nil && live.Server == event.Binding.Server && live.Child == expected && seatprofile.ValidateExecutable(spec.Provider) == nil {
			event, err = store.RecordProvider(id, spec.Provider.Path, live.Child, time.Now().UTC())
			if err != nil {
				return TerminalStatus{}, err
			}
		}
	}
	status := TerminalStatus{ID: id, State: event.State, Process: "UNVERIFIED", Credential: "STALE", Authority: "NONE", Socket: filepath.Join(c.RuntimeRoot, "terminal.sock"), Session: spec.Session}
	if event.Verification.ExpiresAt.After(time.Now().UTC()) {
		profile, err := seatprofile.Load(spec.ProfileFile)
		if err == nil && profile.Digest == event.Intent.ProfileDigest {
			status.Credential = "LAUNCH_VERIFIED"
		} else {
			status.Credential = "PROFILE_CHANGED"
		}
	}
	if event.State == terminalactivation.ProviderStarted {
		live, err := consoleBinding(ctx, spec, status.Socket, event.Binding.PaneID)
		if err == nil && live.Server == event.Binding.Server && live.Child == event.Provider && live.PaneID == event.Binding.PaneID {
			status.Process = "VERIFIED_RUNNING"
		} else {
			status.Process = "UNAVAILABLE_OR_REPLACED"
		}
	}
	return status, nil
}

func consoleBinding(ctx context.Context, spec terminalactivation.ConsoleSpec, socket, pane string) (terminalactivation.Binding, error) {
	if seatprofile.ValidateExecutable(spec.Tmux) != nil {
		return terminalactivation.Binding{}, errors.New("terminal.tmux_executable_changed")
	}
	command := exec.CommandContext(ctx, spec.Tmux.Path, "-S", socket, "display-message", "-p", "-t", pane, "#{pid}|#{pane_id}|#{pane_pid}|#{session_name}")
	command.Env = []string{"PATH=/usr/bin:/bin", "LC_ALL=C"}
	data, err := command.Output()
	if err != nil {
		return terminalactivation.Binding{}, errors.New("terminal.pane_unavailable")
	}
	fields := strings.Split(strings.TrimSpace(string(data)), "|")
	if len(fields) != 4 || fields[1] != pane || fields[3] != spec.Session {
		return terminalactivation.Binding{}, errors.New("terminal.pane_changed")
	}
	serverPID, e1 := strconv.Atoi(fields[0])
	childPID, e2 := strconv.Atoi(fields[2])
	if e1 != nil || e2 != nil {
		return terminalactivation.Binding{}, errors.New("terminal.pane_identity_invalid")
	}
	server, e1 := processidentity.Observe(serverPID)
	child, e2 := processidentity.Observe(childPID)
	if e1 != nil || e2 != nil || server.Executable != spec.Tmux.Path || child.ParentPID != server.PID {
		return terminalactivation.Binding{}, errors.New("terminal.pane_process_unverified")
	}
	return terminalactivation.Binding{Server: server, PaneID: pane, Child: child}, nil
}
```

