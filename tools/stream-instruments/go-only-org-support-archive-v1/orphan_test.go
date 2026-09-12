// PROVES: Real local Git behavior preserves old custody and refuses drift before export.
// PAID-FAILURE: Self-generated inventories alone do not prove exact retained bytes or refusal.
// proven-at: UNQUALIFIED; run only in the admitted isolated worker.
package main

import (
	"bytes"
	"context"
	"fmt"
	"os"
	"path/filepath"
	"strings"
	"testing"
)

type fixture struct {
	ctx               context.Context
	dir, prior, input string
	spec              supportSpec
	accepted          acceptedState
	old               map[string]rawObject
}

func mustGit(t *testing.T, ctx context.Context, repo string, args ...string) []byte {
	t.Helper()
	b, e := gitOutput(ctx, repo, args...)
	if e != nil {
		t.Fatal(e, args)
	}
	return b
}
func writeObject(t *testing.T, ctx context.Context, repo, kind string, b []byte) string {
	t.Helper()
	cmd := gitCommand(ctx, repo, "hash-object", "-w", "-t", kind, "--stdin")
	cmd.Stdin = bytes.NewReader(b)
	o, e := cmd.Output()
	if e != nil {
		t.Fatal(e)
	}
	return strings.TrimSpace(string(o))
}
func makeFlatCommit(t *testing.T, ctx context.Context, repo string, files []supportFile, parent string) string {
	t.Helper()
	var tree bytes.Buffer
	for _, f := range files {
		fmt.Fprintf(&tree, "%s blob %s\t%s\x00", f.Mode, f.OID, f.Path)
	}
	cmd := gitCommand(ctx, repo, "mktree", "-z")
	cmd.Stdin = &tree
	b, e := cmd.Output()
	if e != nil {
		t.Fatal(e)
	}
	body := "tree " + strings.TrimSpace(string(b)) + "\n"
	if parent != "" {
		body += "parent " + parent + "\n"
	}
	body += "author Independent Fixture <fixture@example.invalid> 1700000000 +0000\ncommitter Independent Fixture <fixture@example.invalid> 1700000000 +0000\n\nIndependent Git fixture\n"
	return writeObject(t, ctx, repo, "commit", []byte(body))
}
func newFixture(t *testing.T) fixture {
	t.Helper()
	f := fixture{ctx: context.Background(), dir: t.TempDir()}
	f.dir, _ = filepath.EvalSymlinks(f.dir)
	f.prior = filepath.Join(f.dir, "accepted.git")
	f.input = filepath.Join(f.dir, "input.git")
	for _, p := range []string{f.prior, f.input} {
		mustGit(t, f.ctx, "", "init", "--bare", "--object-format=sha1", "--initial-branch=fixture", p)
	}
	oldBytes := []byte("independent original custody\n")
	oldOID := writeObject(t, f.ctx, f.prior, "blob", oldBytes)
	tip := makeFlatCommit(t, f.ctx, f.prior, []supportFile{{Path: "old.txt", Mode: "100644", OID: oldOID}}, "")
	for i := 0; i < 11; i++ {
		name := fmt.Sprintf("refs/heads/old-%02d", i)
		if i == 0 {
			name = "refs/heads/archive-info"
		}
		mustGit(t, f.ctx, f.prior, "update-ref", name, tip)
		f.accepted.Refs = append(f.accepted.Refs, pinnedRef{name, tip})
	}
	src, e := openSource(f.ctx, f.prior)
	if e != nil {
		t.Fatal(e)
	}
	f.old, e = collectClosure(src, f.accepted.Refs)
	src.close()
	if e != nil {
		t.Fatal(e)
	}
	f.accepted.Objects = sortedPayload(f.old)
	f.spec = supportSpec{Schema: "zeo.org-support-archive-spec/v1", AcceptedManifestSHA256: acceptedManifestPin, SourceRepository: "rodriveracom/org-zeroemployeeorg", SourceCommit: strings.Repeat("a", 40), SourceMapSHA256: strings.Repeat("b", 64), ProvenanceSHA256: strings.Repeat("c", 64), DisclosureSHA256: strings.Repeat("d", 64), OutputRef: supportOutputRef}
	for i := 0; i < 81; i++ {
		ext := ".txt"
		if i < 29 {
			ext = ".py"
		}
		name := fmt.Sprintf("file%03d%s", i, ext)
		b := []byte(fmt.Sprintf("inert fixture body %d\n", i))
		oid := writeObject(t, f.ctx, f.input, "blob", b)
		mode := "100644"
		if i == 0 {
			mode = "100755"
		}
		f.spec.Files = append(f.spec.Files, supportFile{Path: name, Mode: mode, OID: oid, SHA256: digest(b), Bytes: len(b), RetirementCandidate: i < 29})
	}
	inputTip := makeFlatCommit(t, f.ctx, f.input, f.spec.Files, "")
	f.spec.InputRef = pinnedRef{"refs/heads/org-support-input-v1", inputTip}
	mustGit(t, f.ctx, f.input, "update-ref", f.spec.InputRef.Name, inputTip)
	return f
}
func computeFixture(t *testing.T, f fixture) (supportResult, error) {
	t.Helper()
	p, e := openSource(f.ctx, f.prior)
	if e != nil {
		return supportResult{}, e
	}
	defer p.close()
	s, e := openSource(f.ctx, f.input)
	if e != nil {
		return supportResult{}, e
	}
	defer s.close()
	return computeSupport(p, s, f.spec, f.accepted, strings.Repeat("e", 64), strings.Repeat("f", 64))
}

func TestOrphanExportPreservesEveryPriorByteModeAndRef(t *testing.T) {
	f := newFixture(t)
	result, e := computeFixture(t, f)
	if e != nil {
		t.Fatal(e)
	}
	if len(result.Payload) != 88 {
		t.Fatalf("independent expected object count 88, got %d", len(result.Payload))
	}
	for oid, want := range f.old {
		have, ok := result.Payload[oid]
		if !ok || have.kind != want.kind || !bytes.Equal(have.body, want.body) {
			t.Fatal("prior object changed")
		}
	}
	// This unit fixture deliberately has three old objects. Only loadAccepted at the
	// public boundary admits the fixed historical digest and full 7404-object census.
	p, e := openSource(f.ctx, f.prior)
	if e != nil {
		t.Fatal(e)
	}
	defer p.close()
	s, e := openSource(f.ctx, f.input)
	if e != nil {
		t.Fatal(e)
	}
	defer s.close()
	out := filepath.Join(f.dir, "export")
	plan := canonicalJSON(result.Manifest)
	if e := exportSupport(f.ctx, []*source{p, s}, out, result, plan); e != nil {
		t.Fatal(e)
	}
	repo := filepath.Join(out, "repository.git")
	refs := append([]pinnedRef(nil), f.accepted.Refs...)
	refs = append(refs, result.Manifest.AddedRef)
	check, e := openSource(f.ctx, repo)
	if e != nil {
		t.Fatal(e)
	}
	defer check.close()
	if e := validateSourceRefs(check, refs); e != nil {
		t.Fatal(e)
	}
	for _, file := range f.spec.Files {
		actual := mustGit(t, f.ctx, repo, "ls-tree", result.Manifest.AddedRef.OID, "--", file.Path)
		want := file.Mode + " blob " + file.OID + "\t" + file.Path + "\n"
		if string(actual) != want {
			t.Fatal("new path mode/blob differs", file.Path)
		}
	}
	commit := mustGit(t, f.ctx, repo, "cat-file", "commit", result.Manifest.AddedRef.OID)
	if bytes.Contains(commit, []byte("\nparent ")) {
		t.Fatal("new snapshot is not orphan")
	}
	if string(mustGit(t, f.ctx, repo, "symbolic-ref", "HEAD")) != "refs/heads/archive-info\n" {
		t.Fatal("default changed")
	}
	if b, e := os.ReadFile(filepath.Join(out, "COMPLETE")); e != nil || string(b) != digest(plan)+"\n" {
		t.Fatal("completion not plan-bound")
	}
	if _, e := os.Stat(filepath.Join(out, "INCOMPLETE")); !os.IsNotExist(e) {
		t.Fatal("incomplete marker remained")
	}
	if e := exportSupport(f.ctx, []*source{p, s}, out, result, plan); e == nil {
		t.Fatal("existing output overwritten")
	}
	if b, _ := os.ReadFile(filepath.Join(out, "manifest.json")); !bytes.Equal(b, plan) {
		t.Fatal("failed replay altered manifest")
	}
}

func TestComputeRefusesSourceScopeAndCustodyDrift(t *testing.T) {
	cases := []struct {
		name   string
		change func(*testing.T, *fixture)
	}{
		{"extra accepted ref", func(t *testing.T, f *fixture) {
			mustGit(t, f.ctx, f.prior, "update-ref", "refs/heads/unreviewed", f.accepted.Refs[0].OID)
		}},
		{"unreachable accepted object", func(t *testing.T, f *fixture) { writeObject(t, f.ctx, f.prior, "blob", []byte("unreviewed object")) }},
		{"accepted raw digest", func(t *testing.T, f *fixture) { f.accepted.Objects[0].SHA256 = strings.Repeat("0", 64) }},
		{"changed source bytes", func(t *testing.T, f *fixture) { f.spec.Files[0].SHA256 = strings.Repeat("0", 64) }},
		{"changed source mode", func(t *testing.T, f *fixture) { f.spec.Files[0].Mode = "100644" }},
		{"unreachable input object", func(t *testing.T, f *fixture) { writeObject(t, f.ctx, f.input, "blob", []byte("unadmitted extra")) }},
		{"input has parent", func(t *testing.T, f *fixture) {
			tip := makeFlatCommit(t, f.ctx, f.input, f.spec.Files, f.spec.InputRef.OID)
			mustGit(t, f.ctx, f.input, "update-ref", f.spec.InputRef.Name, tip)
			f.spec.InputRef.OID = tip
		}},
		{"ref collision", func(t *testing.T, f *fixture) {
			f.accepted.Refs[0].Name = supportOutputRef
			mustGit(t, f.ctx, f.prior, "update-ref", supportOutputRef, f.accepted.Refs[0].OID)
			mustGit(t, f.ctx, f.prior, "update-ref", "-d", "refs/heads/archive-info")
		}},
	}
	for _, tc := range cases {
		t.Run(tc.name, func(t *testing.T) {
			f := newFixture(t)
			tc.change(t, &f)
			if _, e := computeFixture(t, f); e == nil {
				t.Fatal("drift accepted")
			}
			if _, e := os.Stat(filepath.Join(f.dir, "export")); !os.IsNotExist(e) {
				t.Fatal("refusal created export")
			}
		})
	}
}

func TestSpecRefusesScopeExpansionAndUnboundDisclosure(t *testing.T) {
	f := newFixture(t)
	changes := []func(*supportSpec){func(s *supportSpec) { s.Files = s.Files[:80] }, func(s *supportSpec) { s.Files[0].Path = "../escape.py" }, func(s *supportSpec) { s.Files[0].Mode = "120000" }, func(s *supportSpec) { s.Files[0].RetirementCandidate = false }, func(s *supportSpec) { s.Files[30].RetirementCandidate = true }, func(s *supportSpec) { s.Files[1].Path = s.Files[0].Path }, func(s *supportSpec) { s.DisclosureSHA256 = strings.Repeat("0", 64) }, func(s *supportSpec) { s.AcceptedManifestSHA256 = strings.Repeat("0", 64) }, func(s *supportSpec) { s.OutputRef = "refs/heads/archive-info" }}
	for i, change := range changes {
		s := f.spec
		s.Files = append([]supportFile(nil), s.Files...)
		change(&s)
		if validateSupportSpec(s) == nil {
			t.Fatal("invalid scope accepted", i)
		}
	}
}

func TestPublicBoundaryRefusesMissingChangedAndSymlinkedAdmissionBeforeWrites(t *testing.T) {
	f := newFixture(t)
	specPath := filepath.Join(f.dir, "spec.json")
	spec := canonicalJSON(f.spec)
	if e := os.WriteFile(specPath, spec, 0600); e != nil {
		t.Fatal(e)
	}
	evidence := filepath.Join(f.dir, "evidence.json")
	if e := os.WriteFile(evidence, []byte("unadmitted"), 0600); e != nil {
		t.Fatal(e)
	}
	base := []string{"plan", "--accepted", f.prior, "--accepted-manifest", evidence, "--input", f.input, "--source-map", evidence, "--provenance", evidence, "--disclosure", evidence, "--spec", specPath, "--spec-sha256", digest(spec), "--output", filepath.Join(f.dir, "public-plan.json")}
	var out, errOut bytes.Buffer
	if runSupport(base, &out, &errOut) == 0 {
		t.Fatal("unbound evidence accepted")
	}
	if _, e := os.Stat(filepath.Join(f.dir, "public-plan.json")); !os.IsNotExist(e) {
		t.Fatal("refusal wrote plan")
	}
	if _, e := loadAccepted(evidence); e == nil {
		t.Fatal("caller-selected historical manifest admitted")
	}
	alias := filepath.Join(f.dir, "alias.json")
	if e := os.Symlink(specPath, alias); e != nil {
		t.Fatal(e)
	}
	var got supportSpec
	if readPinnedJSON(alias, digest(spec), &got) == nil {
		t.Fatal("symlink admission accepted")
	}
	duplicate := append([]byte("{\"schema\":\"duplicate\","), spec[1:]...)
	if e := os.WriteFile(filepath.Join(f.dir, "duplicate.json"), duplicate, 0600); e != nil {
		t.Fatal(e)
	}
	if readPinnedJSON(filepath.Join(f.dir, "duplicate.json"), digest(duplicate), &got) == nil {
		t.Fatal("duplicate specification accepted")
	}
	if e := os.WriteFile(specPath, append(spec, ' '), 0600); e != nil {
		t.Fatal(e)
	}
	if readPinnedJSON(specPath, digest(spec), &got) == nil {
		t.Fatal("changed pin accepted")
	}
}

func TestIndependentRawGitVector(t *testing.T) {
	// Known Git blob identity is independent of the snapshot builder and fixtures.
	if got := gitOID("blob", []byte("test content\n")); got != "d670460b4b4aece5915caf5c68d12f560a9fe3e4" {
		t.Fatal(got)
	}
}
