// PROVES: Exact reviewed literal edits preserve the original commit DAG and map every object.
// PAID-FAILURE: Archive provenance review 72069c5 retains 22 unresolved findings rather than copying opaque constants.
// proven-at: UNQUALIFIED - source review and isolated qualification are required before export.
package main

import (
	"bytes"
	"context"
	"crypto/sha1"
	"crypto/sha256"
	"encoding/base64"
	"encoding/hex"
	"encoding/json"
	"errors"
	"flag"
	"fmt"
	"io"
	"os"
	"path/filepath"
	"sort"
	"strings"
	"time"
)

const maxObjectBytes = 64 << 20

type span struct {
	Start int    `json:"start"`
	End   int    `json:"end"`
	Group string `json:"group"`
	Line  int    `json:"line"`
}
type blobSpec struct {
	OID   string   `json:"oid"`
	Paths []string `json:"paths"`
	Spans []span   `json:"spans"`
}
type groupSpec struct {
	ID            string `json:"id"`
	OriginalBytes int    `json:"original_bytes"`
	ExpectedSpans int    `json:"expected_spans"`
}
type retiredPath struct {
	Mode string `json:"mode"`
	OID  string `json:"oid"`
	Path string `json:"path"`
}
type specification struct {
	Schema                   string         `json:"schema"`
	SourceCommit             string         `json:"source_commit"`
	SourceRef                string         `json:"source_ref"`
	BundleSHA256             string         `json:"bundle_sha256"`
	RequiredAncestor         string         `json:"required_ancestor"`
	ExpectedObjects          map[string]int `json:"expected_objects"`
	RetirementManifestSHA256 string         `json:"retirement_manifest_sha256"`
	RetiredPaths             []retiredPath  `json:"retired_paths"`
	Groups                   []groupSpec    `json:"groups"`
	Blobs                    []blobSpec     `json:"blobs"`
}
type removedHeader struct {
	Name   string `json:"name"`
	SHA256 string `json:"sha256"`
}
type objectMapping struct {
	Original              string          `json:"original"`
	Filtered              string          `json:"filtered"`
	Type                  string          `json:"type"`
	OriginalSHA256        string          `json:"original_sha256"`
	FilteredSHA256        string          `json:"filtered_sha256"`
	OriginalBytes         int             `json:"original_bytes"`
	FilteredBytes         int             `json:"filtered_bytes"`
	Edits                 []span          `json:"edits,omitempty"`
	RemovedHeaders        []removedHeader `json:"removed_headers,omitempty"`
	ProvenanceHeaderAdded bool            `json:"provenance_header_added,omitempty"`
}
type refMapping struct {
	Name     string `json:"name"`
	Original string `json:"original"`
	Filtered string `json:"filtered"`
}
type manifest struct {
	Schema               string          `json:"schema"`
	SpecSHA256           string          `json:"spec_sha256"`
	InstrumentSHA256     string          `json:"instrument_sha256"`
	OriginalBundleSHA256 string          `json:"original_bundle_sha256"`
	Refs                 []refMapping    `json:"refs"`
	Objects              []objectMapping `json:"objects"`
	RetiredPaths         []retiredPath   `json:"original_retired_paths"`
	Groups               []groupSpec     `json:"groups"`
	Reconstruction       string          `json:"reconstruction"`
}
type transformed struct {
	Manifest manifest
	Objects  map[string][]byte
}

func digest(b []byte) string { h := sha256.Sum256(b); return hex.EncodeToString(h[:]) }
func gitOID(kind string, b []byte) string {
	h := sha1.New()
	fmt.Fprintf(h, "%s %d\x00", kind, len(b))
	h.Write(b)
	return hex.EncodeToString(h.Sum(nil))
}
func validHex(s string, n int) bool {
	if len(s) != n {
		return false
	}
	for _, r := range s {
		if !strings.ContainsRune("0123456789abcdef", r) {
			return false
		}
	}
	return true
}
func loadSpec(path, pin string) (specification, error) {
	var s specification
	if !validHex(pin, 64) {
		return s, errors.New("invalid specification pin")
	}
	b, err := os.ReadFile(path)
	if err != nil || len(b) > 8<<20 || digest(b) != pin {
		return s, errors.New("specification identity mismatch")
	}
	d := json.NewDecoder(bytes.NewReader(b))
	d.DisallowUnknownFields()
	if d.Decode(&s) != nil {
		return s, errors.New("invalid specification")
	}
	var extra any
	if d.Decode(&extra) != io.EOF {
		return s, errors.New("trailing specification data")
	}
	if s.Schema != "zeo-archive-filter-spec-v1" || !validHex(s.SourceCommit, 40) || !validHex(s.RequiredAncestor, 40) || !validHex(s.BundleSHA256, 64) || !validHex(s.RetirementManifestSHA256, 64) {
		return s, errors.New("invalid source identity")
	}
	if !strings.HasPrefix(s.SourceRef, "refs/heads/") || strings.ContainsAny(s.SourceRef, " \t\r\n~^:?*[\\") || strings.Contains(s.SourceRef, "..") || strings.Contains(s.SourceRef, "@{") {
		return s, errors.New("invalid source ref")
	}
	if len(s.ExpectedObjects) != 3 || s.ExpectedObjects["commit"] < 1 || s.ExpectedObjects["tree"] < 1 || s.ExpectedObjects["blob"] < 1 {
		return s, errors.New("invalid object census")
	}
	return s, nil
}

// These values are constructed here, never supplied by a provider or copied from held bytes.
// The JWT and provider shapes remain deliberate invalid/redaction inputs.
func replacement(id string) ([]byte, error) {
	var s string
	switch id {
	case "O01":
		h := base64.RawURLEncoding.EncodeToString([]byte(`{"alg":"none","typ":"JWT"}`))
		p := base64.RawURLEncoding.EncodeToString([]byte(`{"archive_fixture":"O01"}`))
		s = h + "." + p + "." + base64.RawURLEncoding.EncodeToString(make([]byte, 15))
	case "O02":
		s = "ARCHIVE_NEUTRAL_USER_O02"
	case "O03":
		s = "sk-" + strings.Repeat("C", 26)
	case "O04":
		s = "ARCHIVE_NEUTRAL_FRAGMENT_O04"
	case "O05":
		s = "ghp_" + strings.Repeat("E", 34)
	case "O06":
		s = "token_" + strings.Repeat("a", 20)
	case "O07":
		s = "token_" + strings.Repeat("b", 20)
	case "O08":
		s = "ARCHIVE_NEUTRAL_UNKNOWN_O08"
	case "O09":
		s = "ARCHIVE_NEUTRAL_INVALID_O09"
	case "O10":
		s = "ARCHIVE_NEUTRAL_BROKEN_O10"
	case "O11":
		s = "ARCHIVE_NEUTRAL_ADDED_FIELD_O11"
	case "O12":
		s = "ghp_" + strings.Repeat("L", 41)
	default:
		return nil, errors.New("unknown replacement group")
	}
	return []byte(s), nil
}

func prepareEdits(src *source, s specification) (map[string][]byte, map[string][]span, error) {
	groups := map[string]groupSpec{}
	counts := map[string]int{}
	values := map[string][]byte{}
	for _, g := range s.Groups {
		if _, exists := groups[g.ID]; exists {
			return nil, nil, errors.New("duplicate group")
		}
		if _, err := replacement(g.ID); err != nil || g.OriginalBytes < 1 || g.ExpectedSpans < 1 {
			return nil, nil, errors.New("invalid group")
		}
		groups[g.ID] = g
	}
	if len(groups) == 0 {
		return nil, nil, errors.New("empty edits")
	}
	out := map[string][]byte{}
	edits := map[string][]span{}
	for _, b := range s.Blobs {
		if !validHex(b.OID, 40) || out[b.OID] != nil || len(b.Paths) == 0 || len(b.Spans) == 0 {
			return nil, nil, errors.New("invalid blob specification")
		}
		kind, raw, err := src.read(b.OID)
		if err != nil || kind != "blob" {
			return nil, nil, errors.New("specified blob unavailable")
		}
		var result bytes.Buffer
		last := 0
		for _, e := range b.Spans {
			g, ok := groups[e.Group]
			if !ok || e.Start < 1 || e.Start < last || e.End <= e.Start || e.End >= len(raw) || e.End-e.Start != g.OriginalBytes || bytes.Count(raw[:e.Start], []byte{'\n'})+1 != e.Line {
				return nil, nil, errors.New("invalid edit bounds or group")
			}
			q := raw[e.Start-1]
			if (q != '\'' && q != '"' && q != '`') || raw[e.End] != q {
				return nil, nil, errors.New("edit is not a complete quote-bounded value")
			}
			v := raw[e.Start:e.End]
			if old, ok := values[e.Group]; ok && !bytes.Equal(old, v) {
				return nil, nil, errors.New("group equality mismatch")
			}
			values[e.Group] = bytes.Clone(v)
			repl, _ := replacement(e.Group)
			if bytes.Contains(repl, v) {
				return nil, nil, errors.New("replacement retains original value")
			}
			result.Write(raw[last:e.Start])
			result.Write(repl)
			last = e.End
			counts[e.Group]++
		}
		result.Write(raw[last:])
		out[b.OID] = result.Bytes()
		edits[b.OID] = b.Spans
	}
	for id, g := range groups {
		if counts[id] != g.ExpectedSpans {
			return nil, nil, errors.New("group occurrence census mismatch")
		}
	}
	for id, v := range values {
		for other, w := range values {
			if id != other && bytes.Equal(v, w) {
				return nil, nil, errors.New("groups unexpectedly equal")
			}
		}
	}
	return out, edits, nil
}

func compute(src *source, s specification, specSHA, toolSHA string) (transformed, error) {
	if err := src.validate(s); err != nil {
		return transformed{}, err
	}
	edited, spans, err := prepareEdits(src, s)
	if err != nil {
		return transformed{}, err
	}
	mapping := map[string]objectMapping{}
	payload := map[string][]byte{}
	visiting := map[string]bool{}
	var visit func(string) (string, error)
	visit = func(oid string) (string, error) {
		if m, ok := mapping[oid]; ok {
			return m.Filtered, nil
		}
		if visiting[oid] {
			return "", errors.New("cyclic object graph")
		}
		visiting[oid] = true
		kind, raw, err := src.read(oid)
		if err != nil {
			return "", err
		}
		out := raw
		m := objectMapping{Original: oid, Type: kind, OriginalSHA256: digest(raw), OriginalBytes: len(raw)}
		switch kind {
		case "blob":
			if b, ok := edited[oid]; ok {
				out = b
				m.Edits = spans[oid]
			}
		case "tree":
			entries, e := treeEntries(raw)
			if e != nil {
				return "", e
			}
			for _, entry := range entries {
				child, _, e := src.read(entry.oid)
				want := "blob"
				if entry.mode == "40000" {
					want = "tree"
				}
				if e != nil || child != want {
					return "", errors.New("tree child type mismatch")
				}
			}
			out, err = rewriteTree(raw, visit)
		case "commit":
			fields, _, e := commitParts(raw)
			if e != nil {
				return "", e
			}
			for _, field := range fields {
				key, child, ok := bytes.Cut(field, []byte{' '})
				if !ok {
					return "", errors.New("invalid commit header")
				}
				want := ""
				if string(key) == "tree" {
					want = "tree"
				}
				if string(key) == "parent" {
					want = "commit"
				}
				if want != "" {
					kind, _, e := src.read(string(child))
					if e != nil || kind != want {
						return "", errors.New("commit child type mismatch")
					}
				}
			}
			out, m.RemovedHeaders, m.ProvenanceHeaderAdded, err = rewriteCommit(raw, oid, visit)
		default:
			return "", errors.New("unsupported reachable object type")
		}
		if err != nil {
			return "", err
		}
		m.Filtered = gitOID(kind, out)
		m.FilteredSHA256 = digest(out)
		m.FilteredBytes = len(out)
		mapping[oid] = m
		payload[oid] = out
		delete(visiting, oid)
		return m.Filtered, nil
	}
	head, err := visit(s.SourceCommit)
	if err != nil {
		return transformed{}, err
	}
	counts := map[string]int{}
	seenCommit := map[string]string{}
	for oid, m := range mapping {
		counts[m.Type]++
		if m.Type == "commit" {
			if prior, ok := seenCommit[m.Filtered]; ok && prior != oid {
				return transformed{}, errors.New("commit identity collapse")
			}
			seenCommit[m.Filtered] = oid
		}
	}
	for kind, want := range s.ExpectedObjects {
		if counts[kind] != want {
			return transformed{}, errors.New("reachable object census mismatch")
		}
	}
	for oid := range edited {
		if _, ok := mapping[oid]; !ok {
			return transformed{}, errors.New("edited blob outside selected source closure")
		}
	}
	if err := src.validateBlobPaths(s); err != nil {
		return transformed{}, err
	}
	objects := make([]objectMapping, 0, len(mapping))
	for _, m := range mapping {
		objects = append(objects, m)
	}
	sort.Slice(objects, func(i, j int) bool { return objects[i].Original < objects[j].Original })
	return transformed{Manifest: manifest{Schema: "zeo-archive-filter-manifest-v1", SpecSHA256: specSHA, InstrumentSHA256: toolSHA, OriginalBundleSHA256: s.BundleSHA256, Refs: []refMapping{{Name: s.SourceRef, Original: s.SourceCommit, Filtered: head}}, Objects: objects, RetiredPaths: s.RetiredPaths, Groups: s.Groups, Reconstruction: "Original bundle retained under restricted custody; original OIDs in this map reconstruct the unchanged source. This filtered repository does not contain the original held blobs."}, Objects: payload}, nil
}

func manifestBytes(m manifest) []byte {
	b, _ := json.MarshalIndent(m, "", "  ")
	return append(b, '\n')
}
func exclusiveFile(path string, b []byte) error {
	f, err := os.OpenFile(path, os.O_WRONLY|os.O_CREATE|os.O_EXCL, 0600)
	if err != nil {
		return errors.New("output path already exists or is unavailable")
	}
	if _, err = f.Write(b); err == nil {
		err = f.Sync()
	}
	closeErr := f.Close()
	if err == nil {
		err = closeErr
	}
	if err != nil {
		return errors.New("output write failed")
	}
	return nil
}
func absoluteClean(p string) bool { return filepath.IsAbs(p) && filepath.Clean(p) == p }
func separatePaths(a, b string) bool {
	return a != b && !strings.HasPrefix(a, b+string(os.PathSeparator)) && !strings.HasPrefix(b, a+string(os.PathSeparator))
}

func run(args []string, out, errOut io.Writer) int {
	if len(args) == 1 && (args[0] == "--help" || args[0] == "help") {
		fmt.Fprintln(out, "archive-filter plan|export --source ABS_BARE --spec ABS_SPEC --spec-sha256 HEX --output ABS_NEW_PATH [--plan-sha256 HEX]")
		return 0
	}
	if len(args) == 0 || (args[0] != "plan" && args[0] != "export") {
		fmt.Fprintln(errOut, "expected plan or export")
		return 2
	}
	f := flag.NewFlagSet("archive-filter", flag.ContinueOnError)
	f.SetOutput(io.Discard)
	sourcePath := f.String("source", "", "")
	specPath := f.String("spec", "", "")
	specPin := f.String("spec-sha256", "", "")
	outputPath := f.String("output", "", "")
	planPin := f.String("plan-sha256", "", "")
	if f.Parse(args[1:]) != nil || f.NArg() != 0 || !absoluteClean(*sourcePath) || !absoluteClean(*specPath) || !absoluteClean(*outputPath) || !separatePaths(*sourcePath, *outputPath) || !noSymlinkPath(filepath.Dir(*outputPath)) {
		fmt.Fprintln(errOut, "invalid arguments or source/output overlap")
		return 2
	}
	if args[0] == "export" && !validHex(*planPin, 64) {
		fmt.Fprintln(errOut, "export requires reviewed plan digest")
		return 2
	}
	if args[0] == "plan" && *planPin != "" {
		fmt.Fprintln(errOut, "plan does not accept an export digest")
		return 2
	}
	if _, err := os.Lstat(*outputPath); !os.IsNotExist(err) {
		fmt.Fprintln(errOut, "output must not exist")
		return 2
	}
	s, err := loadSpec(*specPath, *specPin)
	if err != nil {
		fmt.Fprintln(errOut, err)
		return 2
	}
	exe, err := os.Executable()
	if err != nil {
		fmt.Fprintln(errOut, "instrument identity unavailable")
		return 2
	}
	tool, err := os.ReadFile(exe)
	if err != nil {
		fmt.Fprintln(errOut, "instrument identity unavailable")
		return 2
	}
	ctx, cancel := context.WithTimeout(context.Background(), 20*time.Minute)
	defer cancel()
	src, err := openSource(ctx, *sourcePath)
	if err != nil {
		fmt.Fprintln(errOut, err)
		return 1
	}
	defer src.close()
	result, err := compute(src, s, *specPin, digest(tool))
	if err != nil {
		fmt.Fprintln(errOut, err)
		return 1
	}
	plan := manifestBytes(result.Manifest)
	if args[0] == "plan" {
		err = exclusiveFile(*outputPath, plan)
	} else {
		if digest(plan) != *planPin {
			fmt.Fprintln(errOut, "reviewed plan identity mismatch")
			return 1
		}
		err = exportObjects(ctx, src, *outputPath, result, plan)
	}
	if err != nil {
		fmt.Fprintln(errOut, err)
		return 1
	}
	fmt.Fprintln(out, "manifest_sha256="+digest(plan))
	return 0
}
func main() { os.Exit(runAppendix(os.Args[1:], os.Stdout, os.Stderr)) }
