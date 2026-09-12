// Package runtimepublication promotes received runtime bytes; it never builds,
// signs, installs, activates, or executes an artifact.
package runtimepublication

import (
	"bytes"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"os"
	"path/filepath"
	"regexp"
	"sort"
	"strings"
	"time"
)

const Repository = "rodriveracom/zero-employee"
const Environment = "runtime-release"
const maxJSON = 1 << 20
const maxAsset = 2 << 30

var digestRE = regexp.MustCompile(`^[0-9a-f]{64}$`)
var sourceRE = regexp.MustCompile(`^[0-9a-f]{40}$`)
var tagRE = regexp.MustCompile(`^v(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)$`)

type Build struct {
	RunID           int64  `json:"run_id"`
	Attempt         int    `json:"attempt"`
	WorkflowID      int64  `json:"workflow_id"`
	WorkflowBlobSHA string `json:"workflow_blob_sha"`
	ArtifactID      int64  `json:"artifact_id"`
	ArtifactSHA256  string `json:"artifact_sha256"`
}
type Asset struct {
	Name   string `json:"name"`
	Size   int64  `json:"size"`
	SHA256 string `json:"sha256"`
}

// Plan is externally reviewed public data, pinned by --plan-sha256. Its hash
// must come from the admitted receiver/approver, never a candidate self-grade.
type Plan struct {
	Schema     string    `json:"schema"`
	Repository string    `json:"repository"`
	Tag        string    `json:"tag"`
	Source     string    `json:"source"`
	ExpiresAt  time.Time `json:"expires_at"`
	Build      Build     `json:"build"`
	Assets     []Asset   `json:"assets"`
}

// Evidence records identify externally qualified observations. Structural
// checks here do not independently repeat Apple signing or platform execution.
type Evidence struct {
	Schema         string   `json:"schema"`
	Kind           string   `json:"kind"`
	Source         string   `json:"source"`
	Version        string   `json:"version"`
	Platform       string   `json:"platform"`
	Outcome        string   `json:"outcome"`
	ArtifactSHA256 string   `json:"artifact_sha256"`
	LogSHA256      string   `json:"log_sha256"`
	Checks         []string `json:"checks"`
}

func digest(b []byte) string { h := sha256.Sum256(b); return hex.EncodeToString(h[:]) }
func canonical(v any) []byte { b, _ := json.Marshal(v); return append(b, '\n') }
func decodeCanonical(b []byte, v any) error {
	if len(b) > maxJSON {
		return errors.New("publication JSON exceeds bound")
	}
	d := json.NewDecoder(bytes.NewReader(b))
	d.DisallowUnknownFields()
	if err := d.Decode(v); err != nil {
		return errors.New("invalid publication JSON")
	}
	if !bytes.Equal(b, canonical(v)) {
		return errors.New("canonical publication JSON required")
	}
	return nil
}
func validDigest(s string) bool { return digestRE.MatchString(s) && s != strings.Repeat("0", 64) }
func (p Plan) names() map[string]string {
	v := strings.TrimPrefix(p.Tag, "v")
	m := map[string]string{"build-qualification.json": "qualification"}
	for _, osName := range []string{"linux", "darwin"} {
		for _, arch := range []string{"amd64", "arm64"} {
			platform := osName + "_" + arch
			m["zeo_"+v+"_"+platform+".tar.gz"] = "archive"
			m["receiving_"+platform+".json"] = "receiving"
			if osName == "linux" {
				m["zeo-ci-policy-tooling_"+v+"_linux_"+arch+".tar.gz"] = "archive"
			} else {
				m["zeo-native-controller_"+v+"_darwin_"+arch+".tar.gz"] = "archive"
				m["zeo_"+v+"_darwin_"+arch+".pkg"] = "installer"
				m["signing_darwin_"+arch+".json"] = "signing"
			}
		}
	}
	return m
}
func (p Plan) Validate(now time.Time, expiredOK bool) error {
	if p.Schema != "zeo.runtime-publication/v1" || p.Repository != Repository || !tagRE.MatchString(p.Tag) || !sourceRE.MatchString(p.Source) || p.Source == strings.Repeat("0", 40) || p.ExpiresAt.IsZero() {
		return errors.New("publication identity invalid")
	}
	if !expiredOK && !now.Before(p.ExpiresAt) {
		return errors.New("publication approval expired")
	}
	b := p.Build
	if b.RunID <= 0 || b.Attempt <= 0 || b.WorkflowID <= 0 || b.ArtifactID <= 0 || !sourceRE.MatchString(b.WorkflowBlobSHA) || !validDigest(b.ArtifactSHA256) {
		return errors.New("publication producer identity invalid")
	}
	names := p.names()
	if len(p.Assets) != len(names) {
		return errors.New("complete publication inventory required")
	}
	previous := ""
	var total int64
	for _, a := range p.Assets {
		if _, ok := names[a.Name]; !ok || a.Name <= previous || a.Size <= 0 || a.Size > maxAsset || !validDigest(a.SHA256) {
			return errors.New("publication asset inventory invalid")
		}
		previous = a.Name
		total += a.Size
	}
	if total > 8*maxAsset {
		return errors.New("publication inventory exceeds total bound")
	}
	return nil
}
func loadPlan(path, pin string, now time.Time, expiredOK bool) (Plan, []byte, error) {
	var p Plan
	if !filepath.IsAbs(path) || !validDigest(pin) {
		return p, nil, errors.New("absolute plan and independently reviewed SHA256 required")
	}
	f, err := openRegular(path)
	if err != nil {
		return p, nil, err
	}
	defer f.Close()
	b, err := io.ReadAll(io.LimitReader(f, maxJSON+1))
	if err != nil {
		return p, nil, err
	}
	if digest(b) != pin {
		return p, nil, errors.New("publication plan digest mismatch")
	}
	if err = decodeCanonical(b, &p); err != nil {
		return p, nil, err
	}
	return p, b, p.Validate(now, expiredOK)
}
func openRegular(path string) (*os.File, error) {
	s, err := os.Lstat(path)
	if err != nil {
		return nil, err
	}
	if !s.Mode().IsRegular() {
		return nil, errors.New("regular publication input required")
	}
	f, err := os.Open(path)
	if err != nil {
		return nil, err
	}
	after, err := f.Stat()
	if err != nil || !os.SameFile(s, after) {
		f.Close()
		return nil, errors.New("publication input identity changed")
	}
	return f, nil
}

type inputs struct{ files map[string]*os.File }

func (in *inputs) close() {
	for _, f := range in.files {
		f.Close()
	}
}
func hashFile(f *os.File) (string, int64, error) {
	if _, e := f.Seek(0, 0); e != nil {
		return "", 0, e
	}
	h := sha256.New()
	n, e := io.Copy(h, io.LimitReader(f, maxAsset+1))
	_, seek := f.Seek(0, 0)
	if e == nil {
		e = seek
	}
	return hex.EncodeToString(h.Sum(nil)), n, e
}
func verifyFile(f *os.File, a Asset) error {
	d, n, e := hashFile(f)
	if e != nil {
		return e
	}
	if d != a.SHA256 || n != a.Size {
		return fmt.Errorf("publication input mismatch: %s", a.Name)
	}
	return nil
}
func loadInputs(root string, p Plan) (*inputs, error) {
	if !filepath.IsAbs(root) {
		return nil, errors.New("absolute publication asset directory required")
	}
	physical, e := filepath.EvalSymlinks(root)
	if e != nil || physical != filepath.Clean(root) {
		return nil, errors.New("canonical publication asset directory required")
	}
	entries, e := os.ReadDir(root)
	if e != nil {
		return nil, e
	}
	if len(entries) != len(p.Assets) {
		return nil, errors.New("unexpected publication input files")
	}
	in := &inputs{files: map[string]*os.File{}}
	ok := false
	defer func() {
		if !ok {
			in.close()
		}
	}()
	for _, a := range p.Assets {
		f, err := openRegular(filepath.Join(root, a.Name))
		if err != nil {
			return nil, err
		}
		in.files[a.Name] = f
		if err = verifyFile(f, a); err != nil {
			return nil, err
		}
	}
	for _, a := range p.Assets {
		kind := p.names()[a.Name]
		if kind == "archive" || kind == "installer" {
			continue
		}
		b, err := io.ReadAll(io.LimitReader(in.files[a.Name], maxJSON+1))
		if err != nil {
			return nil, err
		}
		if err = verifyEvidence(p, a.Name, b); err != nil {
			return nil, err
		}
		in.files[a.Name].Seek(0, 0)
	}
	ok = true
	return in, nil
}
func verifyEvidence(p Plan, name string, b []byte) error {
	var e Evidence
	if err := decodeCanonical(b, &e); err != nil {
		return err
	}
	kind := p.names()[name]
	platform := "all"
	artifact := p.Build.ArtifactSHA256
	required := []string{"clean-source", "complete-go-gate", "source-build-identity"}
	if kind != "qualification" {
		platform = strings.TrimSuffix(strings.TrimPrefix(name, kind+"_"), ".json")
		archive := "zeo_" + strings.TrimPrefix(p.Tag, "v") + "_" + platform + ".tar.gz"
		if strings.HasPrefix(platform, "darwin_") {
			archive = strings.TrimSuffix(archive, ".tar.gz") + ".pkg"
		}
		for _, a := range p.Assets {
			if a.Name == archive {
				artifact = a.SHA256
			}
		}
		required = []string{"actual-platform-execution", "clean-receiving", "exact-inventory", "source-version", "no-automatic-activation"}
		if strings.HasPrefix(platform, "darwin_") {
			required = append(required, "actual-installer", "installed-owner-modes", "developer-id", "alias")
		}
		if kind == "signing" {
			required = []string{"developer-id", "installer-certificate", "notarization-accepted", "staple-validated", "gatekeeper", "source-manifest"}
		}
	}
	if e.Schema != "zeo.runtime-release-evidence/v1" || e.Kind != kind || e.Source != p.Source || e.Version != strings.TrimPrefix(p.Tag, "v") || e.Platform != platform || e.Outcome != "PASSED" || e.ArtifactSHA256 != artifact || !validDigest(e.LogSHA256) {
		return fmt.Errorf("publication evidence binding invalid: %s", name)
	}
	sort.Strings(required)
	if len(e.Checks) != len(required) {
		return fmt.Errorf("publication evidence incomplete: %s", name)
	}
	for i, v := range required {
		if e.Checks[i] != v {
			return fmt.Errorf("publication evidence incomplete: %s", name)
		}
	}
	return nil
}
