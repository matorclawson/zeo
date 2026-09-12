// PROVES: Synthetic Git graphs independently expose mapping, edit, custody and publication-boundary defects.
// PAID-FAILURE: Archive provenance review 72069c5 requires useful refusal/equality fixtures and original reconstruction.
// proven-at: UNQUALIFIED - run only in the approved isolated venue.
package main

import (
	"bytes"
	"context"
	"encoding/base64"
	"encoding/hex"
	"encoding/json"
	"os"
	"path/filepath"
	"regexp"
	"strings"
	"testing"
)

type fixture struct {
	root, repo, blob, tree, base, left, right, head string
	spec                                            specification
}

func testGit(t *testing.T, repo string, args ...string) []byte {
	t.Helper()
	b, err := gitOutput(context.Background(), repo, args...)
	if err != nil {
		t.Fatal("fixture Git operation failed", args[0])
	}
	return b
}
func writeFixtureObject(t *testing.T, repo, kind, body string) string {
	t.Helper()
	c := gitCommand(context.Background(), repo, "hash-object", "-w", "-t", kind, "--stdin")
	c.Stdin = strings.NewReader(body)
	b, err := c.Output()
	if err != nil {
		t.Fatal("fixture object write failed")
	}
	return strings.TrimSpace(string(b))
}
func fixtureTree(t *testing.T, repo string, entries ...[3]string) string {
	t.Helper()
	var b bytes.Buffer
	for _, e := range entries {
		b.WriteString(e[0] + " " + e[1])
		b.WriteByte(0)
		oid, err := hex.DecodeString(e[2])
		if err != nil {
			t.Fatal(err)
		}
		b.Write(oid)
	}
	return writeFixtureObject(t, repo, "tree", b.String())
}
func fixtureCommit(t *testing.T, repo, tree string, parents []string, signature, message string) string {
	t.Helper()
	b := "tree " + tree + "\n"
	for _, p := range parents {
		b += "parent " + p + "\n"
	}
	b += "author Fixture <fixture@example.invalid> 1 +0000\ncommitter Fixture <fixture@example.invalid> 1 +0000\n"
	if signature != "" {
		b += "gpgsig " + signature + "\n neutral-continuation\n"
	}
	b += "\n" + message + "\n"
	return writeFixtureObject(t, repo, "commit", b)
}
func makeFixture(t *testing.T) fixture {
	t.Helper()
	root, err := filepath.EvalSymlinks(t.TempDir())
	if err != nil {
		t.Fatal(err)
	}
	repo := filepath.Join(root, "source.git")
	testGit(t, "", "init", "--bare", "--object-format=sha1", repo)
	body := "fixture = \"UNIT_FIXTURE_A\"\nassert \"UNIT_FIXTURE_A\"\n"
	blob := writeFixtureObject(t, repo, "blob", body)
	executable := writeFixtureObject(t, repo, "blob", "opaque executable data\n")
	link := writeFixtureObject(t, repo, "blob", "fixture.txt")
	tree := fixtureTree(t, repo, [3]string{"100755", "executable", executable}, [3]string{"100644", "fixture.txt", blob}, [3]string{"120000", "link", link})
	base := fixtureCommit(t, repo, tree, nil, "neutral-base", "base")
	left := fixtureCommit(t, repo, tree, []string{base}, "neutral-left", "empty sibling")
	right := fixtureCommit(t, repo, tree, []string{base}, "neutral-right", "empty sibling")
	head := fixtureCommit(t, repo, tree, []string{right, left}, "neutral-merge", "merge")
	ref := "refs/heads/python-final-fixture"
	testGit(t, repo, "update-ref", ref, head)
	first := strings.Index(body, "UNIT_FIXTURE_A")
	second := strings.LastIndex(body, "UNIT_FIXTURE_A")
	s := specification{Schema: "zeo-archive-filter-spec-v1", SourceCommit: head, SourceRef: ref, BundleSHA256: strings.Repeat("1", 64), RequiredAncestor: base, ExpectedObjects: map[string]int{"blob": 3, "tree": 1, "commit": 4}, RetirementManifestSHA256: strings.Repeat("2", 64), RetiredPaths: []retiredPath{{Mode: "100644", OID: blob, Path: "fixture.txt"}}, Groups: []groupSpec{{ID: "O02", OriginalBytes: 14, ExpectedSpans: 2}}, Blobs: []blobSpec{{OID: blob, Paths: []string{"fixture.txt"}, Spans: []span{{Start: first, End: first + 14, Group: "O02", Line: 1}, {Start: second, End: second + 14, Group: "O02", Line: 2}}}}}
	return fixture{root, repo, blob, tree, base, left, right, head, s}
}
func computeFixture(t *testing.T, f fixture) (*source, transformed) {
	t.Helper()
	src, err := openSource(context.Background(), f.repo)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(src.close)
	tx, err := compute(src, f.spec, strings.Repeat("3", 64), strings.Repeat("4", 64))
	if err != nil {
		t.Fatal(err)
	}
	return src, tx
}

func TestExactLiteralEditsKeepDAGModesMessagesAndSource(t *testing.T) {
	f := makeFixture(t)
	before := testGit(t, f.repo, "for-each-ref", "--format=%(refname) %(objectname)")
	src, tx := computeFixture(t, f)
	byID := map[string]objectMapping{}
	for _, m := range tx.Manifest.Objects {
		byID[m.Original] = m
	}
	if len(byID) != 8 {
		t.Fatalf("expected every original object, got %d", len(byID))
	}
	want := "fixture = \"ARCHIVE_NEUTRAL_USER_O02\"\nassert \"ARCHIVE_NEUTRAL_USER_O02\"\n"
	if string(tx.Objects[f.blob]) != want {
		t.Fatal("input/assertion equality or unrelated bytes changed")
	}
	if byID[f.left].Filtered == byID[f.right].Filtered {
		t.Fatal("signature-only sibling commits collapsed")
	}
	for _, oid := range []string{f.base, f.left, f.right, f.head} {
		m := byID[oid]
		if len(m.RemovedHeaders) != 1 || m.RemovedHeaders[0].Name != "gpgsig" || !m.ProvenanceHeaderAdded {
			t.Fatal("signature/provenance mapping incomplete")
		}
		b := string(tx.Objects[oid])
		if strings.Contains(b, "gpgsig ") || !strings.Contains(b, "zeo-archive-original "+oid+"\n") {
			t.Fatal("rewritten commit falsely retained signature or lost provenance")
		}
	}
	head := string(tx.Objects[f.head])
	wantParents := "parent " + byID[f.right].Filtered + "\nparent " + byID[f.left].Filtered + "\n"
	if !strings.Contains(head, wantParents) || !strings.HasSuffix(head, "\n\nmerge\n") || !strings.Contains(head, "author Fixture <fixture@example.invalid> 1 +0000\n") {
		t.Fatal("parent order, message or metadata changed")
	}
	destination := filepath.Join(f.root, "export")
	if err := exportObjects(context.Background(), src, destination, tx, manifestBytes(tx.Manifest)); err != nil {
		t.Fatal(err)
	}
	if !bytes.Equal(before, testGit(t, f.repo, "for-each-ref", "--format=%(refname) %(objectname)")) {
		t.Fatal("original refs changed")
	}
	if !bytes.Equal(testGit(t, f.repo, "cat-file", "blob", f.blob), []byte("fixture = \"UNIT_FIXTURE_A\"\nassert \"UNIT_FIXTURE_A\"\n")) {
		t.Fatal("original bytes changed")
	}
	repo := filepath.Join(destination, "repository.git")
	listing := string(testGit(t, repo, "ls-tree", byID[f.tree].Filtered))
	if !strings.Contains(listing, "100755 blob ") || !strings.Contains(listing, "120000 blob ") {
		t.Fatal("executable or symlink mode changed")
	}
	if _, err := gitOutput(context.Background(), repo, "cat-file", "-e", f.blob); err == nil {
		t.Fatal("original held blob leaked into export object database")
	}
	if _, err := os.Stat(filepath.Join(destination, "COMPLETE")); err != nil {
		t.Fatal("completion marker absent")
	}
	if err := exportObjects(context.Background(), src, destination, tx, manifestBytes(tx.Manifest)); err == nil {
		t.Fatal("export overwrote an existing destination")
	}
}

func TestSpecificationDriftRefusesBeforeExport(t *testing.T) {
	cases := map[string]func(*specification){
		"partial literal":            func(s *specification) { s.Blobs[0].Spans[0].Start++ },
		"wrong source line":          func(s *specification) { s.Blobs[0].Spans[0].Line++ },
		"missing equality assertion": func(s *specification) { s.Blobs[0].Spans = s.Blobs[0].Spans[:1] },
		"wrong retired mode":         func(s *specification) { s.RetiredPaths[0].Mode = "100755" },
		"wrong historical path":      func(s *specification) { s.Blobs[0].Paths = []string{"other.txt"} },
		"wrong census":               func(s *specification) { s.ExpectedObjects["commit"]-- },
		"wrong ancestor":             func(s *specification) { s.RequiredAncestor = strings.Repeat("a", 40) },
		"unknown group":              func(s *specification) { s.Groups[0].ID = "O99" },
		"overlap":                    func(s *specification) { s.Blobs[0].Spans[1] = s.Blobs[0].Spans[0] },
	}
	for name, mutate := range cases {
		t.Run(name, func(t *testing.T) {
			f := makeFixture(t)
			mutate(&f.spec)
			src, err := openSource(context.Background(), f.repo)
			if err != nil {
				t.Fatal(err)
			}
			defer src.close()
			if _, err := compute(src, f.spec, strings.Repeat("3", 64), strings.Repeat("4", 64)); err == nil {
				t.Fatal("unsafe specification accepted")
			}
		})
	}
}

func TestPlanPinAndFreshOutputAreMandatory(t *testing.T) {
	f := makeFixture(t)
	specPath := filepath.Join(f.root, "spec.json")
	specBytes, _ := json.Marshal(f.spec)
	if err := os.WriteFile(specPath, specBytes, 0600); err != nil {
		t.Fatal(err)
	}
	planPath := filepath.Join(f.root, "plan.json")
	var out, errs bytes.Buffer
	args := []string{"plan", "--source", f.repo, "--spec", specPath, "--spec-sha256", digest(specBytes), "--output", planPath}
	if code := run(args, &out, &errs); code != 0 {
		t.Fatalf("plan failed: %d %s", code, errs.String())
	}
	plan, err := os.ReadFile(planPath)
	if err != nil {
		t.Fatal(err)
	}
	dest := filepath.Join(f.root, "export")
	exportArgs := []string{"export", "--source", f.repo, "--spec", specPath, "--spec-sha256", digest(specBytes), "--output", dest, "--plan-sha256", strings.Repeat("0", 64)}
	if run(exportArgs, &out, &errs) == 0 {
		t.Fatal("wrong plan pin accepted")
	}
	if _, err := os.Lstat(dest); !os.IsNotExist(err) {
		t.Fatal("pin mismatch created export")
	}
	exportArgs[len(exportArgs)-1] = digest(plan)
	if code := run(exportArgs, &out, &errs); code != 0 {
		t.Fatalf("reviewed export failed: %d %s", code, errs.String())
	}
	if run(args, &out, &errs) == 0 {
		t.Fatal("plan overwrote existing evidence")
	}
	args[len(args)-1] = filepath.Join(f.repo, "intrusion.json")
	if run(args, &out, &errs) == 0 {
		t.Fatal("plan wrote into original source")
	}
}

func TestSourceAlternatesAndUnexpectedRefsRefuse(t *testing.T) {
	t.Run("alternates", func(t *testing.T) {
		f := makeFixture(t)
		if err := os.WriteFile(filepath.Join(f.repo, "objects", "info", "alternates"), []byte("/unrelated\n"), 0600); err != nil {
			t.Fatal(err)
		}
		if src, err := openSource(context.Background(), f.repo); err == nil {
			src.close()
			t.Fatal("source alternates accepted")
		}
	})
	t.Run("additional ref", func(t *testing.T) {
		f := makeFixture(t)
		testGit(t, f.repo, "update-ref", "refs/heads/unreviewed", f.base)
		src, err := openSource(context.Background(), f.repo)
		if err != nil {
			t.Fatal(err)
		}
		defer src.close()
		if _, err := compute(src, f.spec, "pin", "tool"); err == nil {
			t.Fatal("additional ref accepted")
		}
	})
}

func TestUnchangedCommitPreservesItsOriginalSignature(t *testing.T) {
	raw := []byte("tree " + strings.Repeat("a", 40) + "\nauthor Fixture <fixture@example.invalid> 1 +0000\ncommitter Fixture <fixture@example.invalid> 1 +0000\ngpgsig neutral\n continued\n\nmessage\n")
	b, removed, added, err := rewriteCommit(raw, strings.Repeat("b", 40), func(s string) (string, error) { return s, nil })
	if err != nil || !bytes.Equal(b, raw) || len(removed) != 0 || added {
		t.Fatal("unchanged original was rewritten")
	}
}

func TestRewrittenCommitRecordsBothSignatureHeadersAndMergetag(t *testing.T) {
	raw := []byte("tree " + strings.Repeat("a", 40) + "\nauthor Fixture <fixture@example.invalid> 1 +0000\ncommitter Fixture <fixture@example.invalid> 1 +0000\ngpgsig neutral\n continued\ngpgsig-sha256 neutral-other\n continued\nmergetag neutral-tag\n continued\n\nmessage\n")
	b, removed, added, err := rewriteCommit(raw, strings.Repeat("b", 40), func(string) (string, error) { return strings.Repeat("c", 40), nil })
	if err != nil || len(removed) != 3 || !added || !bytes.HasSuffix(b, []byte("\n\nmessage\n")) {
		t.Fatal("signature removal record incomplete")
	}
	for _, r := range removed {
		if !validHex(r.SHA256, 64) {
			t.Fatal("removed header identity absent")
		}
	}
}

func TestGeneratedNeutralFixturesKeepDeclaredDataInvariants(t *testing.T) {
	seen := map[string]bool{}
	for _, id := range []string{"O01", "O02", "O03", "O04", "O05", "O06", "O07", "O08", "O09", "O10", "O11", "O12"} {
		b, err := replacement(id)
		if err != nil || len(b) == 0 || seen[string(b)] {
			t.Fatal("fixture group missing or equality groups collapsed")
		}
		seen[string(b)] = true
		if !regexp.MustCompile(`^[A-Za-z0-9_.-]+$`).Match(b) {
			t.Fatal("replacement changes surrounding string or URI syntax")
		}
	}
	provider := regexp.MustCompile(`^ghp_[A-Za-z0-9]{30,255}$`)
	for _, id := range []string{"O05", "O12"} {
		b, _ := replacement(id)
		if !provider.Match(b) {
			t.Fatal("provider-shaped redaction input became an unrecognized label")
		}
	}
	key, _ := replacement("O03")
	if !regexp.MustCompile(`^sk-[A-Za-z0-9]{26}$`).Match(key) {
		t.Fatal("key shape lost")
	}
	a, _ := replacement("O06")
	b, _ := replacement("O07")
	processID := regexp.MustCompile(`^token_[0-9a-f]{20}$`)
	if !processID.Match(a) || !processID.Match(b) || bytes.Equal(a, b) {
		t.Fatal("process mismatch fixture could gain authority or lose valid record shape")
	}
	jwt, _ := replacement("O01")
	parts := strings.Split(string(jwt), ".")
	if len(parts) != 3 {
		t.Fatal("JWT redaction shape lost")
	}
	header, err := base64.RawURLEncoding.DecodeString(parts[0])
	if err != nil {
		t.Fatal(err)
	}
	var h map[string]string
	if json.Unmarshal(header, &h) != nil || h["alg"] != "none" || h["typ"] != "JWT" {
		t.Fatal("neutral JWT construction changed")
	}
	signature, err := base64.RawURLEncoding.DecodeString(parts[2])
	if err != nil || len(signature) != 15 || !bytes.Equal(signature, make([]byte, 15)) {
		t.Fatal("neutral JWT acquired opaque signature bytes")
	}
}

func TestGroupEqualityMismatchIsNotSilentlyRewritten(t *testing.T) {
	f := makeFixture(t)
	body := "fixture = \"UNIT_FIXTURE_A\"\nassert \"UNIT_FIXTURE_B\"\n"
	f.spec.Blobs[0].OID = writeFixtureObject(t, f.repo, "blob", body)
	src, err := openSource(context.Background(), f.repo)
	if err != nil {
		t.Fatal(err)
	}
	defer src.close()
	if _, _, err := prepareEdits(src, f.spec); err == nil {
		t.Fatal("different source values were treated as one equality group")
	}
}
