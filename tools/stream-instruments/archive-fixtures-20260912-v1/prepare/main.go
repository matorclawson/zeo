// PROVES: Qualification overlays are source/hash-bound and all mandatory tests actually run without skips.
// PAID-FAILURE: Archive replacement counts and empty test collections do not establish consumer behavior.
// proven-at: UNQUALIFIED - source e971f373 plus this private instrument requires isolated execution.
package main

import (
	"bytes"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"flag"
	"fmt"
	"io"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
)

type overlay struct {
	File    string   `json:"file"`
	Target  string   `json:"target"`
	Package string   `json:"package"`
	SHA256  string   `json:"sha256"`
	Tests   []string `json:"tests"`
}
type qualification struct {
	Schema        string    `json:"schema"`
	RuntimeSource string    `json:"runtime_source"`
	PlanSHA256    string    `json:"filter_plan_sha256"`
	FilteredHead  string    `json:"filtered_head"`
	NeutralFile   string    `json:"neutral_file"`
	NeutralSHA256 string    `json:"neutral_sha256"`
	Overlays      []overlay `json:"overlays"`
}

func sha(b []byte) string    { h := sha256.Sum256(b); return hex.EncodeToString(h[:]) }
func absolute(p string) bool { return filepath.IsAbs(p) && filepath.Clean(p) == p }
func relative(p string) bool {
	return p != "" && !filepath.IsAbs(p) && filepath.Clean(p) == p && p != ".." && !strings.HasPrefix(p, "../")
}
func real(p string) bool { r, e := filepath.EvalSymlinks(p); return e == nil && r == p }
func exclusive(path string, b []byte) error {
	f, e := os.OpenFile(path, os.O_CREATE|os.O_EXCL|os.O_WRONLY, 0600)
	if e != nil {
		return errors.New("evidence path already exists or is unavailable")
	}
	_, e = f.Write(b)
	if e == nil {
		e = f.Sync()
	}
	closeErr := f.Close()
	if e != nil || closeErr != nil {
		return errors.New("evidence write failed")
	}
	return nil
}
func load(dir, pin string) (qualification, error) {
	var q qualification
	if !absolute(dir) || !real(dir) || len(pin) != 64 {
		return q, errors.New("invalid instrument path or manifest pin")
	}
	b, e := os.ReadFile(filepath.Join(dir, "qualification-v1.json"))
	if e != nil || sha(b) != pin {
		return q, errors.New("qualification manifest identity mismatch")
	}
	d := json.NewDecoder(bytes.NewReader(b))
	d.DisallowUnknownFields()
	if d.Decode(&q) != nil {
		return q, errors.New("qualification manifest invalid")
	}
	var tail any
	if d.Decode(&tail) != io.EOF {
		return q, errors.New("qualification manifest has trailing data")
	}
	if q.Schema != "zeo-archive-fixture-qualification-v1" || q.RuntimeSource != "e971f3737bdc1d39bd014021f5bbde05dc270011" || q.PlanSHA256 != "a1df406d646524dbdaf23f778618e65246d49ddc5e90868c0dbcb7e0227e7252" || q.FilteredHead != "320291acafd9a8c73c89ebfaa84ee8a842d8f4bf" || len(q.Overlays) != 5 {
		return q, errors.New("qualification scope mismatch")
	}
	if !relative(q.NeutralFile) {
		return q, errors.New("invalid neutral data path")
	}
	b, e = os.ReadFile(filepath.Join(dir, q.NeutralFile))
	if e != nil || sha(b) != q.NeutralSHA256 {
		return q, errors.New("neutral data identity mismatch")
	}
	seen := map[string]bool{}
	tests := 0
	for _, o := range q.Overlays {
		if !relative(o.File) || !relative(o.Target) || !strings.HasPrefix(o.Target, "internal/") || !strings.HasSuffix(o.Target, "/zz_archive_neutral_20260912_v1_test.go") || seen[o.Target] || len(o.Tests) == 0 {
			return q, errors.New("invalid overlay target")
		}
		seen[o.Target] = true
		path := filepath.Join(dir, o.File)
		if !real(path) {
			return q, errors.New("overlay file is indirect")
		}
		b, e = os.ReadFile(path)
		if e != nil || sha(b) != o.SHA256 {
			return q, errors.New("overlay source identity mismatch")
		}
		tests += len(o.Tests)
	}
	if tests != 7 {
		return q, errors.New("mandatory test inventory mismatch")
	}
	return q, nil
}
func git(root string, args ...string) ([]byte, error) {
	c := exec.Command("/usr/bin/git", append([]string{"--no-replace-objects", "-C", root}, args...)...)
	c.Env = []string{"PATH=/usr/bin:/bin", "HOME=/nonexistent-archive-fixture", "GIT_CONFIG_NOSYSTEM=1", "GIT_CONFIG_GLOBAL=/dev/null", "GIT_TERMINAL_PROMPT=0"}
	c.Stderr = io.Discard
	b, e := c.Output()
	if e != nil {
		return nil, errors.New("source identity query failed")
	}
	return b, nil
}
func prepare(root, dir, out string, q qualification, pin string) error {
	if !absolute(root) || !real(root) || !absolute(out) || !real(filepath.Dir(out)) || out == root || strings.HasPrefix(out, root+"/") {
		return errors.New("invalid source or evidence path")
	}
	b, e := git(root, "rev-parse", "HEAD")
	if e != nil || string(b) != q.RuntimeSource+"\n" {
		return errors.New("runtime source commit mismatch")
	}
	b, e = git(root, "status", "--porcelain", "--untracked-files=all")
	if e != nil || len(b) != 0 {
		return errors.New("runtime source must be clean before overlay")
	}
	replace := map[string]string{}
	for _, o := range q.Overlays {
		target := filepath.Join(root, o.Target)
		if !real(filepath.Dir(target)) {
			return errors.New("overlay target parent is indirect")
		}
		if _, e := os.Lstat(target); !os.IsNotExist(e) {
			return errors.New("overlay would replace an existing source file")
		}
		replace[target] = filepath.Join(dir, o.File)
	}
	if e := os.Mkdir(out, 0700); e != nil {
		return errors.New("evidence directory must be new")
	}
	b, _ = json.MarshalIndent(struct{ Replace map[string]string }{replace}, "", "  ")
	b = append(b, '\n')
	if e := exclusive(filepath.Join(out, "overlay.json"), b); e != nil {
		return e
	}
	witness := map[string]any{"schema": "zeo-archive-fixture-overlay-admission-v1", "runtime_source": q.RuntimeSource, "qualification_sha256": pin, "overlay_map_sha256": sha(b), "neutral_sha256": q.NeutralSHA256, "filter_plan_sha256": q.PlanSHA256, "filtered_head": q.FilteredHead, "overlays": q.Overlays, "test_execution": "not yet run; admission is not a PASS"}
	b, _ = json.MarshalIndent(witness, "", "  ")
	return exclusive(filepath.Join(out, "admission.json"), append(b, '\n'))
}

type event struct {
	Action  string
	Package string
	Test    string
}

func verifyLog(reader io.Reader, q qualification) error {
	expected := map[string]bool{}
	packages := map[string]bool{}
	for _, o := range q.Overlays {
		packages[o.Package] = true
		for _, test := range o.Tests {
			key := o.Package + ":" + test
			if expected[key] {
				return errors.New("duplicate mandatory test")
			}
			expected[key] = true
		}
	}
	runs := map[string]int{}
	passes := map[string]int{}
	packagePasses := map[string]int{}
	d := json.NewDecoder(reader)
	for {
		var ev event
		e := d.Decode(&ev)
		if e == io.EOF {
			break
		}
		if e != nil {
			return errors.New("test log is not a complete JSON event stream")
		}
		if ev.Action == "skip" || strings.HasSuffix(ev.Action, "fail") {
			return errors.New("test log contains a failure or skip")
		}
		key := ev.Package + ":" + ev.Test
		if expected[key] {
			if ev.Action == "run" {
				runs[key]++
			}
			if ev.Action == "pass" {
				passes[key]++
			}
		}
		if ev.Test == "" && ev.Action == "pass" && packages[ev.Package] {
			packagePasses[ev.Package]++
		}
		if strings.HasPrefix(ev.Test, "TestArchiveNeutral") && !strings.Contains(ev.Test, "/") && !expected[key] {
			return errors.New("unrecorded archive test executed")
		}
	}
	for key := range expected {
		if runs[key] != 1 || passes[key] != 1 {
			return errors.New("a mandatory test did not run and pass exactly once")
		}
	}
	for pkg := range packages {
		if packagePasses[pkg] != 1 {
			return errors.New("mandatory package PASS missing or duplicated")
		}
	}
	return nil
}
func run(args []string, out, errOut io.Writer) int {
	if len(args) == 0 {
		return 2
	}
	mode := args[0]
	if mode != "prepare" && mode != "verify-log" {
		return 2
	}
	f := flag.NewFlagSet(mode, flag.ContinueOnError)
	f.SetOutput(io.Discard)
	root := f.String("root", "", "")
	dir := f.String("instrument", "", "")
	pin := f.String("manifest-sha256", "", "")
	output := f.String("output", "", "")
	log := f.String("log", "", "")
	if f.Parse(args[1:]) != nil || f.NArg() != 0 {
		return 2
	}
	q, e := load(*dir, *pin)
	if e != nil {
		fmt.Fprintln(errOut, e)
		return 1
	}
	if mode == "prepare" {
		if *log != "" {
			return 2
		}
		e = prepare(*root, *dir, *output, q, *pin)
	} else {
		if *root != "" || *output != "" || !absolute(*log) {
			return 2
		}
		var b *os.File
		b, e = os.Open(*log)
		if e == nil {
			var info os.FileInfo
			info, e = b.Stat()
			if e == nil && info.Size() > 64<<20 {
				e = errors.New("test log exceeds reviewed bound")
			}
			if e == nil {
				e = verifyLog(b, q)
			}
			b.Close()
		}
	}
	if e != nil {
		fmt.Fprintln(errOut, "qualification refused:", e)
		return 1
	}
	fmt.Fprintln(out, mode+" completed for seven mandatory tests across five packages")
	return 0
}
func main() { os.Exit(run(os.Args[1:], os.Stdout, os.Stderr)) }
