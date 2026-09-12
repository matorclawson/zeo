// PROVES: Reuses reviewed archive primitives with explicit source slice provenance.
// PAID-FAILURE: Original archive custody must remain unchanged during additive migration.
// proven-at: UNQUALIFIED extension; copied primitives from org6a3af437, see reused-source-v1.json.
package main

import (
	"bufio"
	"context"
	"errors"
	"io"
	"os"
	"os/exec"
	"path/filepath"
	"strconv"
	"strings"
)

type rawObject struct {
	kind string
	body []byte
}
type source struct {
	ctx     context.Context
	path    string
	command *exec.Cmd
	input   io.WriteCloser
	output  *bufio.Reader
	cache   map[string]rawObject
}

// No inherited credential variables, agent sockets, Git overrides or command hooks.
func gitCommand(ctx context.Context, repo string, args ...string) *exec.Cmd {
	a := []string{"--no-replace-objects", "-c", "protocol.allow=never", "-c", "core.hooksPath=/dev/null"}
	if repo != "" {
		a = append(a, "--git-dir="+repo)
	}
	a = append(a, args...)
	c := exec.CommandContext(ctx, "/usr/bin/git", a...)
	c.Env = []string{"PATH=/usr/bin:/bin", "HOME=/nonexistent-zeo-archive-home", "LANG=C", "LC_ALL=C", "GIT_CONFIG_NOSYSTEM=1", "GIT_CONFIG_GLOBAL=/dev/null", "GIT_NO_REPLACE_OBJECTS=1", "GIT_NO_LAZY_FETCH=1", "GIT_TERMINAL_PROMPT=0"}
	c.Stderr = io.Discard
	return c
}
func gitOutput(ctx context.Context, repo string, args ...string) ([]byte, error) {
	b, err := gitCommand(ctx, repo, args...).Output()
	if err != nil {
		return nil, errors.New("local Git operation failed")
	}
	return b, nil
}
func noSymlinkPath(path string) bool {
	real, err := filepath.EvalSymlinks(path)
	return err == nil && real == path
}

func openSource(ctx context.Context, path string) (*source, error) {
	if !absoluteClean(path) || !noSymlinkPath(path) {
		return nil, errors.New("source must be a real absolute directory")
	}
	for _, p := range []string{"objects/info/alternates", "info/grafts", "shallow"} {
		if _, err := os.Lstat(filepath.Join(path, p)); !os.IsNotExist(err) {
			return nil, errors.New("source has incomplete or indirect object custody")
		}
	}
	s := &source{ctx: ctx, path: path, cache: map[string]rawObject{}}
	c := gitCommand(ctx, path, "cat-file", "--batch")
	in, err := c.StdinPipe()
	if err != nil {
		return nil, errors.New("Git object reader unavailable")
	}
	out, err := c.StdoutPipe()
	if err != nil {
		in.Close()
		return nil, errors.New("Git object reader unavailable")
	}
	if c.Start() != nil {
		in.Close()
		return nil, errors.New("Git object reader unavailable")
	}
	s.command = c
	s.input = in
	s.output = bufio.NewReader(out)
	return s, nil
}
func (s *source) close() { s.input.Close(); s.command.Process.Kill(); s.command.Wait() }
func (s *source) read(oid string) (string, []byte, error) {
	if !validHex(oid, 40) {
		return "", nil, errors.New("invalid object identity")
	}
	if o, ok := s.cache[oid]; ok {
		return o.kind, o.body, nil
	}
	if _, err := io.WriteString(s.input, oid+"\n"); err != nil {
		return "", nil, errors.New("Git object request failed")
	}
	header, err := s.output.ReadString('\n')
	if err != nil {
		return "", nil, errors.New("Git object header unavailable")
	}
	fields := strings.Fields(header)
	if len(fields) != 3 || fields[0] != oid {
		return "", nil, errors.New("Git object header mismatch")
	}
	n, err := strconv.Atoi(fields[2])
	if err != nil || n < 0 || n > maxObjectBytes {
		return "", nil, errors.New("Git object exceeds reviewed bound")
	}
	b := make([]byte, n+1)
	if _, err := io.ReadFull(s.output, b); err != nil || b[n] != '\n' {
		return "", nil, errors.New("Git object framing mismatch")
	}
	b = b[:n]
	if gitOID(fields[1], b) != oid {
		return "", nil, errors.New("raw Git object hash mismatch")
	}
	s.cache[oid] = rawObject{fields[1], b}
	return fields[1], b, nil
}
