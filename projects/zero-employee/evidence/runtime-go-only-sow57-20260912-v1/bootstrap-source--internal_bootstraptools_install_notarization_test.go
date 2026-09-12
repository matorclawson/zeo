package bootstraptools

import (
	"bytes"
	"context"
	"errors"
	"os"
	"path/filepath"
	"reflect"
	"strings"
	"testing"
)

// Literal native argv is independent of the production command construction.
// The injected runner never executes this inert fixture as native code.
func standaloneSignatureCommands(path string) []Command {
	return []Command{
		{Path: "/usr/bin/codesign", Args: []string{"--verify", "--deep", "--strict", "--verbose=2", path}},
		{Path: "/usr/bin/codesign", Args: []string{"-dv", "--verbose=4", path}},
		{Path: "/usr/bin/codesign", Args: []string{"--verify", "--strict", "--verbose=4", "-R=notarized", "--check-notarization", path}},
	}
}

func TestStandaloneNotarizationPinsWithoutSelectionAndReplays(t *testing.T) {
	o := fixtureInstall(t)
	o.Root = filepath.Join(o.Root, "new-runtime")
	o.Apply = true
	want := standaloneSignatureCommands(o.Artifact)
	calls := 0
	o.Runner = RunnerFunc(func(_ context.Context, c Command) (CommandResult, error) {
		if !reflect.DeepEqual(c, want[calls%len(want)]) {
			t.Fatalf("unexpected native command: %+v", c)
		}
		calls++
		if calls%len(want) == 2 {
			return CommandResult{Stderr: "TeamIdentifier=APPROVED\n"}, nil
		}
		return CommandResult{}, nil
	})
	r, err := InstallBinary(context.Background(), o)
	if err != nil || r.State != "PINNED" || r.ActiveLink != "" || calls != 3 {
		t.Fatalf("receipt=%+v calls=%d err=%v", r, calls, err)
	}
	if hash(readFile(t, r.Binary)) != o.SHA256 {
		t.Fatal("pin lost admitted bytes")
	}
	if target, err := os.Readlink(r.Alias); err != nil || target != "zeo" {
		t.Fatalf("alias=%q err=%v", target, err)
	}
	before := readFile(t, r.Manifest)
	again, err := InstallBinary(context.Background(), o)
	if err != nil || again != r || calls != 6 || !bytes.Equal(before, readFile(t, r.Manifest)) {
		t.Fatalf("replay=%+v calls=%d err=%v", again, calls, err)
	}
	if _, err := os.Lstat(filepath.Join(o.Root, "current")); !errors.Is(err, os.ErrNotExist) {
		t.Fatal("unselected pin changed current")
	}
}

func TestStandaloneSignatureFailuresCreateNoPinOrRoot(t *testing.T) {
	for _, tc := range []struct {
		name  string
		stage int
		out   CommandResult
		err   error
	}{
		{"strict-signature", 0, CommandResult{ExitCode: 1}, nil},
		{"signature-transport", 0, CommandResult{}, errors.New("signature unavailable")},
		{"team-inspection", 1, CommandResult{ExitCode: 1}, nil},
		{"missing-team", 1, CommandResult{}, nil},
		{"wrong-team", 1, CommandResult{Stderr: "TeamIdentifier=OTHER\n"}, nil},
		{"duplicate-team", 1, CommandResult{Stderr: "TeamIdentifier=APPROVED\nTeamIdentifier=APPROVED\n"}, nil},
		{"duplicate-streams", 1, CommandResult{Stdout: "TeamIdentifier=APPROVED\n", Stderr: "TeamIdentifier=APPROVED\n"}, nil},
		{"notarization-refused", 2, CommandResult{ExitCode: 1, Stderr: "notarization requirement refused"}, nil},
		{"notarization-unavailable", 2, CommandResult{}, errors.New("online check unavailable")},
		{"notarization-cancelled", 2, CommandResult{}, context.Canceled},
	} {
		t.Run(tc.name, func(t *testing.T) {
			o := fixtureInstall(t)
			o.Root = filepath.Join(o.Root, "must-not-exist")
			o.Apply, o.Activate = true, true
			want := standaloneSignatureCommands(o.Artifact)
			calls := 0
			o.Runner = RunnerFunc(func(_ context.Context, c Command) (CommandResult, error) {
				if calls > tc.stage || !reflect.DeepEqual(c, want[calls]) {
					t.Fatalf("unexpected command or fallback: %+v", c)
				}
				stage := calls
				calls++
				if stage == tc.stage {
					return tc.out, tc.err
				}
				if stage == 1 {
					return CommandResult{Stderr: "TeamIdentifier=APPROVED\n"}, nil
				}
				return CommandResult{}, nil
			})
			r, err := InstallBinary(context.Background(), o)
			if err == nil || calls != tc.stage+1 || r.State != "WOULD-INSTALL" {
				t.Fatalf("receipt=%+v calls=%d err=%v", r, calls, err)
			}
			if _, err := os.Lstat(o.Root); !errors.Is(err, os.ErrNotExist) {
				t.Fatal("signature refusal created runtime root, pin or selector")
			}
		})
	}
}

func TestStandalonePinIdentityRefusesBeforeSignature(t *testing.T) {
	for _, failure := range []string{"digest", "go-source"} {
		t.Run(failure, func(t *testing.T) {
			o := fixtureInstall(t)
			o.Root = filepath.Join(o.Root, "must-not-exist")
			o.Apply = true
			if failure == "digest" {
				o.SHA256 = strings.Repeat("0", 64)
			} else {
				o.MetadataVerifier = func(string, string) error { return errors.New("Go source mismatch") }
			}
			o.Runner = RunnerFunc(func(context.Context, Command) (CommandResult, error) {
				t.Fatal("identity failure reached signature commands")
				return CommandResult{}, nil
			})
			if _, err := InstallBinary(context.Background(), o); err == nil {
				t.Fatal("identity refusal lost")
			}
			if _, err := os.Lstat(o.Root); !errors.Is(err, os.ErrNotExist) {
				t.Fatal("identity refusal created runtime root")
			}
		})
	}
	if err := verifySignature(context.Background(), RunnerFunc(func(context.Context, Command) (CommandResult, error) {
		t.Fatal("missing explicit team reached native command")
		return CommandResult{}, nil
	}), "/inert/zeo", ""); err == nil {
		t.Fatal("missing explicit team accepted")
	}
}
