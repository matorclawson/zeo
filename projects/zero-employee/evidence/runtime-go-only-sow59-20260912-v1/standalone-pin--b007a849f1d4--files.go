// Package bootstraptools prepares verified, source-free runtime installations.
// No operation runs during import. External effects require explicit application
// and all subprocess calls use an injectable Runner.
package bootstraptools

import (
	"archive/tar"
	"bytes"
	"compress/gzip"
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"strings"
	"syscall"
	"time"
)

var digestRE = regexp.MustCompile(`^[0-9a-f]{64}$`)
var revisionRE = regexp.MustCompile(`^[0-9a-f]{40}$`)

type Command struct {
	Path  string   `json:"path"`
	Args  []string `json:"args"`
	Input []byte   `json:"-"`
	Dir   string   `json:"directory,omitempty"`
}
type CommandResult struct {
	Stdout   string
	Stderr   string
	ExitCode int
}
type Runner interface {
	Run(context.Context, Command) (CommandResult, error)
}
type RunnerFunc func(context.Context, Command) (CommandResult, error)

func (f RunnerFunc) Run(ctx context.Context, c Command) (CommandResult, error) { return f(ctx, c) }

type ExecRunner struct{}

func (ExecRunner) Run(ctx context.Context, c Command) (CommandResult, error) {
	if !filepath.IsAbs(c.Path) {
		return CommandResult{}, errors.New("command path must be absolute")
	}
	ctx, cancel := context.WithTimeout(ctx, 30*time.Minute)
	defer cancel()
	cmd := exec.CommandContext(ctx, c.Path, c.Args...)
	cmd.Dir = c.Dir
	cmd.Stdin = bytes.NewReader(c.Input)
	var stdout, stderr bytes.Buffer
	cmd.Stdout = &stdout
	cmd.Stderr = &stderr
	err := cmd.Run()
	out := CommandResult{stdout.String(), stderr.String(), 0}
	if err == nil {
		return out, nil
	}
	var exit *exec.ExitError
	if errors.As(err, &exit) {
		out.ExitCode = exit.ExitCode()
		return out, nil
	}
	return out, err
}
func run(ctx context.Context, r Runner, c Command) (CommandResult, error) {
	if r == nil {
		return CommandResult{}, errors.New("explicit command runner required")
	}
	out, err := r.Run(ctx, c)
	if err != nil {
		return out, err
	}
	if out.ExitCode != 0 {
		return out, fmt.Errorf("%s failed with exit %d: %s", c.Path, out.ExitCode, strings.TrimSpace(out.Stderr))
	}
	return out, nil
}
func hash(data []byte) string { sum := sha256.Sum256(data); return hex.EncodeToString(sum[:]) }
func readVerified(path, digest string) ([]byte, error) {
	if !digestRE.MatchString(digest) {
		return nil, errors.New("expected SHA256 must be 64 lowercase hexadecimal digits")
	}
	if err := canonical(path, false); err != nil {
		return nil, err
	}
	info, err := os.Lstat(path)
	if err != nil {
		return nil, err
	}
	if !info.Mode().IsRegular() {
		return nil, errors.New("artifact must be a regular file")
	}
	data, err := os.ReadFile(path)
	if err != nil {
		return nil, err
	}
	if hash(data) != digest {
		return nil, fmt.Errorf("artifact digest mismatch at %s", path)
	}
	return data, nil
}

// canonical rejects lexical traversal and symlink components, even dangling links.
func canonical(path string, missing bool) error {
	if !filepath.IsAbs(path) || filepath.Clean(path) != path {
		return errors.New("canonical absolute path required")
	}
	p := string(filepath.Separator)
	for _, component := range strings.Split(strings.TrimPrefix(path, p), string(filepath.Separator)) {
		p = filepath.Join(p, component)
		info, err := os.Lstat(p)
		if errors.Is(err, os.ErrNotExist) && missing {
			continue
		}
		if err != nil {
			return err
		}
		if info.Mode()&os.ModeSymlink != 0 {
			return fmt.Errorf("symlink component refused: %s", p)
		}
	}
	return nil
}
func outsideCheckout(root string) error {
	for p := root; ; p = filepath.Dir(p) {
		if _, err := os.Lstat(filepath.Join(p, ".git")); err == nil {
			return fmt.Errorf("installation root is inside a source checkout: %s", p)
		} else if !errors.Is(err, os.ErrNotExist) {
			return err
		}
		if filepath.Dir(p) == p {
			break
		}
	}
	return nil
}

// PrivateRoot checks ownership and mode before reuse. Preview never creates it.
func PrivateRoot(root string, create bool) error {
	if err := canonical(root, true); err != nil {
		return err
	}
	info, err := os.Lstat(root)
	if errors.Is(err, os.ErrNotExist) {
		if !create {
			return nil
		}
		if err = os.MkdirAll(root, 0700); err != nil {
			return err
		}
		info, err = os.Lstat(root)
	}
	if err != nil {
		return err
	}
	st, ok := info.Sys().(*syscall.Stat_t)
	if !ok || !info.IsDir() || st.Uid != uint32(os.Geteuid()) || info.Mode().Perm()&0077 != 0 {
		return errors.New("private directory owned by effective user required")
	}
	return nil
}
func privateSubdir(root, rel string) error {
	path := filepath.Join(root, rel)
	if err := canonical(path, true); err != nil {
		return err
	}
	if err := os.MkdirAll(path, 0700); err != nil {
		return err
	}
	for p := path; p != root; p = filepath.Dir(p) {
		if err := PrivateRoot(p, false); err != nil {
			return err
		}
	}
	return nil
}
func exclusive(path string, data []byte, mode os.FileMode) error {
	if err := canonical(path, true); err != nil {
		return err
	}
	f, err := os.OpenFile(path, os.O_WRONLY|os.O_CREATE|os.O_EXCL, mode)
	if err != nil {
		return err
	}
	_, writeErr := f.Write(data)
	if writeErr == nil {
		writeErr = f.Sync()
	}
	closeErr := f.Close()
	if writeErr != nil {
		return writeErr
	}
	return closeErr
}
func sameOrCreate(path string, data []byte, mode os.FileMode) error {
	if err := canonical(path, true); err != nil {
		return err
	}
	existing, err := os.ReadFile(path)
	if err == nil {
		info, err := os.Lstat(path)
		if err != nil {
			return err
		}
		if !info.Mode().IsRegular() || !bytes.Equal(existing, data) || info.Mode().Perm() != mode.Perm() {
			return fmt.Errorf("existing artifact differs or mode drifted: %s", path)
		}
		return nil
	}
	if !errors.Is(err, os.ErrNotExist) {
		return err
	}
	return exclusive(path, data, mode)
}
func writeJSON(path string, value any, indent bool) error {
	var data []byte
	var err error
	if indent {
		data, err = json.MarshalIndent(value, "", "  ")
	} else {
		data, err = json.Marshal(value)
	}
	if err != nil {
		return err
	}
	return sameOrCreate(path, data, 0600)
}
func lock(root string) (func(), error) {
	p := filepath.Join(root, ".bootstrap.lock")
	if err := os.Mkdir(p, 0700); err != nil {
		return nil, fmt.Errorf("bootstrap lock unavailable: %w", err)
	}
	return func() { _ = os.Remove(p) }, nil
}

// extractPinned extracts selected tar members only AFTER the caller verifies the
// archive. It refuses links/devices/traversal and duplicate members. All output
// files are exclusively created; an incomplete directory never passes reuse.
func extractPinned(data []byte, dest, prefix string) error {
	gz, err := gzip.NewReader(bytes.NewReader(data))
	if err != nil {
		return err
	}
	defer gz.Close()
	tr := tar.NewReader(gz)
	seen := map[string]bool{}
	selected := false
	for {
		h, err := tr.Next()
		if err == io.EOF {
			break
		}
		if err != nil {
			return err
		}
		name := strings.TrimPrefix(h.Name, "./")
		if h.Typeflag == tar.TypeDir {
			name = strings.TrimSuffix(name, "/")
		}
		clean := filepath.ToSlash(filepath.Clean(name))
		if name != clean || filepath.IsAbs(name) || clean == ".." || strings.HasPrefix(clean, "../") {
			return fmt.Errorf("unsafe archive member: %s", h.Name)
		}
		if name != prefix && !strings.HasPrefix(name, prefix+"/") {
			continue
		}
		if seen[name] {
			return fmt.Errorf("duplicate archive member: %s", name)
		}
		seen[name] = true
		selected = true
		p := filepath.Join(dest, filepath.FromSlash(name))
		if err := canonical(p, true); err != nil {
			return err
		}
		switch h.Typeflag {
		case tar.TypeDir:
			if err = os.MkdirAll(p, 0700); err != nil {
				return err
			}
		case tar.TypeReg, tar.TypeRegA:
			if h.Size < 0 || h.Size > 512*1024*1024 {
				return errors.New("oversized archive member")
			}
			if err = os.MkdirAll(filepath.Dir(p), 0700); err != nil {
				return err
			}
			b, err := io.ReadAll(io.LimitReader(tr, h.Size+1))
			if err != nil {
				return err
			}
			if int64(len(b)) != h.Size {
				return errors.New("archive member size mismatch")
			}
			mode := os.FileMode(0600)
			if h.Mode&0111 != 0 {
				mode = 0700
			}
			if err = exclusive(p, b, mode); err != nil {
				return err
			}
		default:
			return fmt.Errorf("archive links or special files refused: %s", name)
		}
	}
	if !selected {
		return fmt.Errorf("archive member absent: %s", prefix)
	}
	return nil
}
