package bootstraptools

import (
	"context"
	"debug/buildinfo"
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"runtime"
	"strings"
)

type InstallOptions struct {
	Root     string
	Artifact string
	SHA256   string
	Revision string
	Version  string
	Apply    bool
	Activate bool
	TeamID   string
	Runner   Runner
	// MetadataVerifier is an injectable build-info reader for inert tests. The CLI
	// always uses VerifyGoArtifact, never an environment-controlled replacement.
	MetadataVerifier func(string, string) error
}
type PinReceipt struct {
	Schema         string `json:"schema"`
	State          string `json:"state"`
	SourceRevision string `json:"source_revision"`
	Version        string `json:"version"`
	SHA256         string `json:"sha256"`
	Binary         string `json:"binary"`
	Alias          string `json:"sow_lint_alias"`
	Manifest       string `json:"manifest"`
	ActiveLink     string `json:"active_link,omitempty"`
	TeamID         string `json:"team_id,omitempty"`
}

func VerifyGoArtifact(path, revision string) error {
	return VerifyGoCommandArtifact(path, revision, "zeo")
}
func VerifyGoCommandArtifact(path, revision, command string) error {
	info, err := buildinfo.ReadFile(path)
	if err != nil {
		return fmt.Errorf("artifact is not a Go binary: %w", err)
	}
	if info.Path != "github.com/zeroemployeeorg/zero-employee/cmd/"+command {
		return fmt.Errorf("unexpected Go command identity: %s", info.Path)
	}
	seenRevision, seenModified := false, false
	for _, setting := range info.Settings {
		switch setting.Key {
		case "vcs.revision":
			if seenRevision || setting.Value != revision {
				return errors.New("Go artifact source revision mismatch")
			}
			seenRevision = true
		case "vcs.modified":
			if seenModified || setting.Value != "false" {
				return errors.New("Go artifact must come from a clean checkout")
			}
			seenModified = true
		}
	}
	if !seenRevision || !seenModified {
		return errors.New("Go artifact lacks clean VCS build identity")
	}
	return nil
}
func verifySignature(ctx context.Context, r Runner, path, team string) error {
	if team == "" {
		return errors.New("explicit signing TeamID required")
	}
	if _, err := run(ctx, r, Command{Path: "/usr/bin/codesign", Args: []string{"--verify", "--deep", "--strict", "--verbose=2", path}}); err != nil {
		return err
	}
	out, err := run(ctx, r, Command{Path: "/usr/bin/codesign", Args: []string{"-dv", "--verbose=4", path}})
	if err != nil {
		return err
	}
	found := false
	for _, line := range strings.Split(out.Stdout+"\n"+out.Stderr, "\n") {
		if strings.HasPrefix(line, "TeamIdentifier=") {
			if found || strings.TrimPrefix(line, "TeamIdentifier=") != team {
				return errors.New("code signature TeamIdentifier mismatch")
			}
			found = true
		}
	}
	if !found {
		return errors.New("code signature TeamIdentifier absent")
	}
	// This artifact is a standalone Go command, not an app bundle. Apple's
	// other-code notarization check preserves strict verification and requires
	// online ticket availability; it is not full receiving-machine acceptance.
	// https://developer.apple.com/forums/thread/130560
	_, err = run(ctx, r, Command{Path: "/usr/bin/codesign", Args: []string{"--verify", "--strict", "--verbose=4", "-R=notarized", "--check-notarization", path}})
	return err
}
func InstallBinary(ctx context.Context, o InstallOptions) (PinReceipt, error) {
	receipt := PinReceipt{Schema: "zeo.binary-pin/v1", State: "WOULD-INSTALL", SourceRevision: o.Revision, Version: o.Version, SHA256: o.SHA256, TeamID: o.TeamID}
	if !revisionRE.MatchString(o.Revision) || strings.TrimSpace(o.Version) == "" || strings.ContainsAny(o.Version, "\r\n") {
		return receipt, errors.New("full source revision and nonempty version required")
	}
	if !digestRE.MatchString(o.SHA256) {
		return receipt, errors.New("full artifact SHA256 required")
	}
	if o.Activate && !o.Apply {
		return receipt, errors.New("activation requires explicit apply")
	}
	if err := PrivateRoot(o.Root, false); err != nil {
		return receipt, err
	}
	if err := outsideCheckout(o.Root); err != nil {
		return receipt, err
	}
	data, err := readVerified(o.Artifact, o.SHA256)
	if err != nil {
		return receipt, err
	}
	verify := o.MetadataVerifier
	if verify == nil {
		verify = VerifyGoArtifact
	}
	if err = verify(o.Artifact, o.Revision); err != nil {
		return receipt, err
	}
	pin := filepath.Join(o.Root, "pins", o.SHA256)
	receipt.Binary = filepath.Join(pin, "bin", "zeo")
	receipt.Alias = filepath.Join(pin, "bin", "sow-lint")
	receipt.Manifest = filepath.Join(pin, "manifest.json")
	if o.Activate {
		receipt.ActiveLink = filepath.Join(o.Root, "current")
	}
	// Signature inspection is itself execution and therefore belongs to apply only.
	if !o.Apply {
		return receipt, nil
	}
	if runtime.GOOS == "darwin" || o.TeamID != "" {
		if err = verifySignature(ctx, o.Runner, o.Artifact, o.TeamID); err != nil {
			return receipt, err
		}
	}
	if err = PrivateRoot(o.Root, true); err != nil {
		return receipt, err
	}
	unlock, err := lock(o.Root)
	if err != nil {
		return receipt, err
	}
	defer unlock()
	if err = privateSubdir(o.Root, "pins"); err != nil {
		return receipt, err
	}
	receipt.State = "PINNED"
	manifest := receipt
	manifest.ActiveLink = ""
	if _, err = os.Lstat(pin); err == nil {
		if _, err = os.Lstat(receipt.Manifest); err != nil {
			return receipt, fmt.Errorf("existing pin is incomplete; manifest required: %w", err)
		}
		if err = PrivateRoot(pin, false); err != nil {
			return receipt, err
		}
		if _, err = readVerified(receipt.Binary, o.SHA256); err != nil {
			return receipt, err
		}
		if err = sameOrCreate(receipt.Binary, data, 0700); err != nil {
			return receipt, err
		}
		if err = verify(receipt.Binary, o.Revision); err != nil {
			return receipt, err
		}
		if err = checkAlias(receipt.Alias); err != nil {
			return receipt, err
		}
		if err = writeJSON(receipt.Manifest, manifest, true); err != nil {
			return receipt, err
		}
	} else if errors.Is(err, os.ErrNotExist) {
		if err = os.Mkdir(pin, 0700); err != nil {
			return receipt, err
		}
		if err = privateSubdir(o.Root, filepath.Join("pins", o.SHA256, "bin")); err != nil {
			return receipt, err
		}
		if err = exclusive(receipt.Binary, data, 0700); err != nil {
			return receipt, err
		}
		if _, err = readVerified(receipt.Binary, o.SHA256); err != nil {
			return receipt, err
		}
		if err = verify(receipt.Binary, o.Revision); err != nil {
			return receipt, err
		}
		if err = os.Symlink("zeo", receipt.Alias); err != nil {
			return receipt, err
		}
		if err = writeJSON(receipt.Manifest, manifest, true); err != nil {
			return receipt, err
		}
	} else {
		return receipt, err
	}
	if o.Activate {
		if err = activate(o.Root, o.SHA256); err != nil {
			return receipt, err
		}
		receipt.State = "ACTIVE"
	}
	return receipt, nil
}
func checkAlias(path string) error {
	info, err := os.Lstat(path)
	if err != nil {
		return err
	}
	if info.Mode()&os.ModeSymlink == 0 {
		return errors.New("sow-lint alias is not a symlink")
	}
	target, err := os.Readlink(path)
	if err != nil {
		return err
	}
	if target != "zeo" {
		return errors.New("sow-lint alias points outside its pinned binary")
	}
	return nil
}
func activate(root, digest string) error {
	current := filepath.Join(root, "current")
	target := filepath.Join("pins", digest)
	info, err := os.Lstat(current)
	if err == nil {
		if info.Mode()&os.ModeSymlink == 0 {
			return errors.New("current exists and is not an owned activation symlink")
		}
		old, err := os.Readlink(current)
		if err != nil {
			return err
		}
		parts := strings.Split(filepath.ToSlash(old), "/")
		if len(parts) != 2 || parts[0] != "pins" || !digestRE.MatchString(parts[1]) {
			return errors.New("current points outside the owned pins tree")
		}
		if old == target {
			return nil
		}
	} else if !errors.Is(err, os.ErrNotExist) {
		return err
	}
	tmp := filepath.Join(root, ".current.new")
	if err = os.Symlink(target, tmp); err != nil {
		return err
	}
	defer os.Remove(tmp)
	if err = os.Rename(tmp, current); err != nil {
		return err
	}
	dir, err := os.Open(root)
	if err != nil {
		return err
	}
	defer dir.Close()
	return dir.Sync()
}
