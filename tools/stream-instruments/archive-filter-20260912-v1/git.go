// PROVES: Git object reads and fresh export writes are local, explicit and independently hash-checked.
// PAID-FAILURE: Archive provenance review 72069c5 forbids carrying original packs into filtered publication.
// proven-at: UNQUALIFIED - isolated qualification pending.
package main

import (
	"bufio"
	"bytes"
	"context"
	"errors"
	"io"
	"os"
	"os/exec"
	"path/filepath"
	"sort"
	"strconv"
	"strings"
	"unicode/utf8"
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

func (s *source) validate(spec specification) error {
	b, err := gitOutput(s.ctx, s.path, "rev-parse", "--is-bare-repository")
	if err != nil || string(b) != "true\n" {
		return errors.New("source must be bare")
	}
	b, err = gitOutput(s.ctx, s.path, "rev-parse", "--show-object-format")
	if err != nil || string(b) != "sha1\n" {
		return errors.New("source object format is not reviewed")
	}
	b, err = gitOutput(s.ctx, s.path, "for-each-ref", "--format=%(refname) %(objectname)")
	if err != nil || string(b) != spec.SourceRef+" "+spec.SourceCommit+"\n" {
		return errors.New("source refs differ from exact export scope")
	}
	if _, err := gitOutput(s.ctx, s.path, "check-ref-format", spec.SourceRef); err != nil {
		return errors.New("invalid selected ref")
	}
	if _, err := gitOutput(s.ctx, s.path, "merge-base", "--is-ancestor", spec.RequiredAncestor, spec.SourceCommit); err != nil {
		return errors.New("required predecessor history absent")
	}
	b, err = gitOutput(s.ctx, s.path, "ls-tree", "-r", "-z", "--full-tree", spec.SourceCommit)
	if err != nil {
		return err
	}
	files := map[string]retiredPath{}
	for _, entry := range bytes.Split(b, []byte{0}) {
		if len(entry) == 0 {
			continue
		}
		parts := bytes.SplitN(entry, []byte{'\t'}, 2)
		if len(parts) != 2 || !utf8.Valid(parts[1]) {
			return errors.New("invalid tree listing")
		}
		meta := strings.Fields(string(parts[0]))
		if len(meta) != 3 || meta[1] != "blob" {
			return errors.New("unreviewed non-blob source entry")
		}
		p := string(parts[1])
		files[p] = retiredPath{Mode: meta[0], OID: meta[2], Path: p}
	}
	seen := map[string]bool{}
	if len(spec.RetiredPaths) == 0 {
		return errors.New("empty retirement coverage")
	}
	for _, p := range spec.RetiredPaths {
		if p.Path == "" || !validHex(p.OID, 40) || seen[p.Path] || files[p.Path] != p {
			return errors.New("retired path mode or blob identity mismatch")
		}
		seen[p.Path] = true
	}
	return nil
}

// Trace all historical tree/prefix combinations, including shared subtrees at different paths.
func (s *source) validateBlobPaths(spec specification) error {
	want := map[string][]string{}
	for _, b := range spec.Blobs {
		want[b.OID] = b.Paths
	}
	found := map[string]map[string]bool{}
	seen := map[string]bool{}
	var walk func(string, string) error
	walk = func(oid, prefix string) error {
		key := oid + ":" + prefix
		if seen[key] {
			return nil
		}
		seen[key] = true
		kind, b, err := s.read(oid)
		if err != nil || kind != "tree" {
			return errors.New("historical tree unavailable")
		}
		entries, err := treeEntries(b)
		if err != nil {
			return err
		}
		for _, e := range entries {
			p := prefix + e.name
			if e.mode == "40000" {
				if err := walk(e.oid, p+"/"); err != nil {
					return err
				}
				continue
			}
			if _, ok := want[e.oid]; ok {
				if e.mode != "100644" {
					return errors.New("edited historical file mode not reviewed")
				}
				if found[e.oid] == nil {
					found[e.oid] = map[string]bool{}
				}
				found[e.oid][p] = true
			}
		}
		return nil
	}
	roots := []string{}
	for _, o := range s.cache {
		if o.kind == "commit" {
			h, _, err := commitParts(o.body)
			if err != nil {
				return err
			}
			for _, field := range h {
				if bytes.HasPrefix(field, []byte("tree ")) {
					roots = append(roots, string(field[5:]))
				}
			}
		}
	}
	for _, root := range roots {
		if err := walk(root, ""); err != nil {
			return err
		}
	}
	for oid, paths := range want {
		actual := []string{}
		for p := range found[oid] {
			actual = append(actual, p)
		}
		sort.Strings(actual)
		ordered := append([]string(nil), paths...)
		sort.Strings(ordered)
		if strings.Join(actual, "\x00") != strings.Join(ordered, "\x00") {
			return errors.New("edited blob appears at an unreviewed historical path")
		}
	}
	return nil
}

func exportObjects(ctx context.Context, src *source, path string, t transformed, plan []byte) error {
	if !absoluteClean(path) || !separatePaths(src.path, path) || !noSymlinkPath(filepath.Dir(path)) {
		return errors.New("export path is not independently owned")
	}
	if err := os.Mkdir(path, 0700); err != nil {
		return errors.New("export directory must be new")
	}
	if err := exclusiveFile(filepath.Join(path, "INCOMPLETE"), []byte("No transfer until COMPLETE and independent qualification.\n")); err != nil {
		return err
	}
	repo := filepath.Join(path, "repository.git")
	if _, err := gitOutput(ctx, "", "init", "--bare", "--object-format=sha1", "--initial-branch=filtered-archive", repo); err != nil {
		return err
	}
	for _, m := range t.Manifest.Objects {
		b := t.Objects[m.Original]
		if gitOID(m.Type, b) != m.Filtered {
			return errors.New("prepared object identity drift")
		}
		c := gitCommand(ctx, repo, "hash-object", "-w", "-t", m.Type, "--stdin")
		c.Stdin = bytes.NewReader(b)
		result, err := c.Output()
		if err != nil || string(result) != m.Filtered+"\n" {
			return errors.New("exported object identity mismatch")
		}
	}
	r := t.Manifest.Refs[0]
	if _, err := gitOutput(ctx, repo, "update-ref", r.Name, r.Filtered, strings.Repeat("0", 40)); err != nil {
		return err
	}
	if _, err := gitOutput(ctx, repo, "symbolic-ref", "HEAD", r.Name); err != nil {
		return err
	}
	if _, err := gitOutput(ctx, repo, "fsck", "--strict", "--full", "--no-reflogs"); err != nil {
		return errors.New("export Git integrity check failed")
	}
	if err := exclusiveFile(filepath.Join(path, "manifest.json"), plan); err != nil {
		return err
	}
	if err := exclusiveFile(filepath.Join(path, "COMPLETE"), []byte(digest(plan)+"\n")); err != nil {
		return err
	}
	if err := os.Remove(filepath.Join(path, "INCOMPLETE")); err != nil {
		return errors.New("export completion cleanup failed")
	}
	return nil
}
