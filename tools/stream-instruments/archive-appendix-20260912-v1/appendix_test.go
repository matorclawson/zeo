// PROVES: Synthetic original, accepted and path-scoped repos exercise the actual additive export.
// PAID-FAILURE: The old filter's tests cannot qualify a new multi-root custody boundary.
// proven-at: UNQUALIFIED; run only in the admitted isolated worker.
package main

import (
	"archive/tar"
	"bytes"
	"compress/gzip"
	"context"
	"encoding/json"
	"os"
	"path/filepath"
	"sort"
	"strings"
	"testing"
)

type appendixFixture struct {
	base                                fixture
	accepted                            manifest
	spec                                appendixSpec
	runtime, prior, org                 *source
	newLeft, newRight, newHead, landing string
	orgBodies                           map[string][]byte
}

func gzipFixture(t *testing.T, body []byte) []byte {
	t.Helper()
	var b bytes.Buffer
	z := gzip.NewWriter(&b)
	if _, err := z.Write(body); err != nil {
		t.Fatal(err)
	}
	if err := z.Close(); err != nil {
		t.Fatal(err)
	}
	return b.Bytes()
}
func tarFixture(t *testing.T, names []string, body []byte, kind byte) []byte {
	t.Helper()
	var b bytes.Buffer
	w := tar.NewWriter(&b)
	for _, name := range names {
		h := &tar.Header{Name: name, Mode: 0644, Typeflag: kind}
		if kind == tar.TypeReg {
			h.Size = int64(len(body))
		} else {
			h.Linkname = "outside"
		}
		if err := w.WriteHeader(h); err != nil {
			t.Fatal(err)
		}
		if kind == tar.TypeReg {
			if _, err := w.Write(body); err != nil {
				t.Fatal(err)
			}
		}
	}
	if err := w.Close(); err != nil {
		t.Fatal(err)
	}
	return b.Bytes()
}
func fixtureSource(t *testing.T, path string) *source {
	t.Helper()
	s, err := openSource(context.Background(), path)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(s.close)
	return s
}
func installSnapshot(t *testing.T, repo string, files map[string][]byte, modes map[string]string) string {
	t.Helper()
	payload := map[string]rawObject{}
	tip, err := snapshotCommit(files, modes, "Synthetic input only\n", payload)
	if err != nil {
		t.Fatal(err)
	}
	for oid, o := range payload {
		if writeFixtureObject(t, repo, o.kind, string(o.body)) != oid {
			t.Fatal("fixture snapshot hash mismatch")
		}
	}
	return tip
}
func makeAppendixFixture(t *testing.T) appendixFixture {
	t.Helper()
	base := makeFixture(t)
	src, tx := computeFixture(t, base)
	acceptedOutput := filepath.Join(base.root, "accepted")
	if err := exportObjects(context.Background(), src, acceptedOutput, tx, manifestBytes(tx.Manifest)); err != nil {
		t.Fatal(err)
	}
	priorPath := filepath.Join(acceptedOutput, "repository.git")
	landing := installSnapshot(t, priorPath, map[string][]byte{"README.md": []byte("Previously published landing, exactly unchanged.\n")}, nil)
	testGit(t, priorPath, "update-ref", "refs/heads/archive-info", landing)
	newBlob := writeFixtureObject(t, base.repo, "blob", "new inert binary fixture bytes\x00\x01\n")
	newTree := fixtureTree(t, base.repo, [3]string{"100644", "fixture.txt", base.blob}, [3]string{"100755", "new.bin", newBlob})
	left := fixtureCommit(t, base.repo, newTree, []string{base.head}, "appendix-left", "new empty sibling")
	right := fixtureCommit(t, base.repo, newTree, []string{base.head}, "appendix-right", "new empty sibling")
	head := fixtureCommit(t, base.repo, newTree, []string{right, left}, "appendix-merge", "ordered merge")
	runtimeRefs := []appendixRef{{"refs/heads/extra-left", left, "refs/heads/appendix-left"}, {"refs/heads/extra-merge", head, "refs/heads/appendix-merge"}}
	for _, r := range runtimeRefs {
		testGit(t, base.repo, "update-ref", r.SourceRef, r.Original)
	}
	orgPath := filepath.Join(base.root, "org.git")
	testGit(t, "", "init", "--bare", "--object-format=sha1", orgPath)
	archive := gzipFixture(t, tarFixture(t, []string{"legacy-source.txt"}, []byte("inert historical source\n"), tar.TypeReg))
	files := map[string][]byte{"old/evidence.tar.gz": archive, "old/wrapper.txt": []byte("superseded inert wrapper\n")}
	orgTip := installSnapshot(t, orgPath, files, map[string]string{"old/wrapper.txt": "100755"})
	inputRef := pinnedRef{"refs/heads/appendix-org-input-v1", orgTip}
	testGit(t, orgPath, "update-ref", inputRef.Name, orgTip)
	orgFiles := []orgFile{}
	for name, body := range files {
		mode := "100644"
		if name == "old/wrapper.txt" {
			mode = "100755"
		}
		row := orgFile{Path: name, Mode: mode, OID: gitOID("blob", body), SHA256: digest(body), Bytes: len(body), SourceCommit: strings.Repeat("a", 40), SourceRefs: []string{"refs/heads/original-org"}}
		if strings.HasSuffix(name, ".tar.gz") {
			row.Members = []memberRecord{{Path: "legacy-source.txt", Mode: 0644, Bytes: 23, SHA256: digest([]byte("inert historical source\n"))}}
		}
		orgFiles = append(orgFiles, row)
	}
	sort.Slice(orgFiles, func(i, j int) bool { return orgFiles[i].Path < orgFiles[j].Path })
	newObjects := []expectedObject{}
	for _, oid := range []string{newBlob, newTree, left, right, head} {
		kind := strings.TrimSpace(string(testGit(t, base.repo, "cat-file", "-t", oid)))
		body := testGit(t, base.repo, "cat-file", kind, oid)
		newObjects = append(newObjects, expectedObject{oid, kind, digest(body), len(body)})
	}
	sort.Slice(newObjects, func(i, j int) bool { return newObjects[i].OID < newObjects[j].OID })
	s := appendixSpec{Schema: "zeo.archive-appendix-spec/v1", SelectionSHA256: strings.Repeat("1", 64), InventorySHA256: strings.Repeat("2", 64), AcceptedMappingSHA256: digest(manifestBytes(tx.Manifest)), AcceptedRefs: []pinnedRef{{"refs/heads/archive-info", landing}, {base.spec.SourceRef, tx.Manifest.Refs[0].Filtered}}, AcceptedObjects: 11, RuntimeBase: pinnedRef{base.spec.SourceRef, base.head}, RuntimeRefs: runtimeRefs, RuntimeObjects: map[string]int{"blob": 4, "tree": 2, "commit": 7}, NewObjects: newObjects, OrgRefs: []pinnedRef{{"refs/heads/original-org", strings.Repeat("b", 40)}}, OrgInputRef: inputRef, OrgFiles: orgFiles, OrgOutputRef: "refs/heads/appendix-org", InformationRef: "refs/heads/appendix-info", DisclosureSHA256: digest([]byte("Independent synthetic source-specific disclosure review includes inert binary and archive.\n"))}
	s.OrgProvenanceSHA256 = digest([]byte("Independent original org provenance fixture.\n"))
	return appendixFixture{base, tx.Manifest, s, src, fixtureSource(t, priorPath), fixtureSource(t, orgPath), left, right, head, landing, files}
}
func computeAppendixFixture(f appendixFixture) (appendixResult, error) {
	return computeAppendix(f.runtime, f.prior, f.org, f.spec, f.accepted, digest(canonicalJSON(f.spec)), strings.Repeat("d", 64))
}

func TestAppendixPreservesOldClosureAndAddsOrderedHistoryAndExactOrg(t *testing.T) {
	f := makeAppendixFixture(t)
	oldMap := bytes.Clone(manifestBytes(f.accepted))
	runtimeBefore := testGit(t, f.runtime.path, "for-each-ref", "--format=%(refname) %(objectname)")
	priorBefore := testGit(t, f.prior.path, "for-each-ref", "--format=%(refname) %(objectname)")
	r, err := computeAppendixFixture(f)
	if err != nil {
		t.Fatal(err)
	}
	if !bytes.Equal(oldMap, manifestBytes(f.accepted)) || len(r.Manifest.NewMappings) != 5 || r.Manifest.AcceptedMappingObjects != 8 {
		t.Fatal("accepted map mutated or additive coverage incomplete")
	}
	for _, m := range f.accepted.Objects {
		want := testGit(t, f.prior.path, "cat-file", m.Type, m.Filtered)
		got, ok := r.Payload[m.Filtered]
		if !ok || got.kind != m.Type || !bytes.Equal(want, got.body) {
			t.Fatal("old filtered bytes changed")
		}
	}
	byOriginal := map[string]objectMapping{}
	for _, m := range r.Manifest.NewMappings {
		byOriginal[m.Original] = m
	}
	if byOriginal[f.newLeft].Filtered == byOriginal[f.newRight].Filtered {
		t.Fatal("new signature-only siblings collapsed")
	}
	for _, oid := range []string{f.newLeft, f.newRight, f.newHead} {
		m := byOriginal[oid]
		if len(m.RemovedHeaders) != 1 || !m.ProvenanceHeaderAdded {
			t.Fatal("new signature provenance missing")
		}
	}
	head := r.Payload[byOriginal[f.newHead].Filtered].body
	if !bytes.Contains(head, []byte("parent "+byOriginal[f.newRight].Filtered+"\nparent "+byOriginal[f.newLeft].Filtered+"\n")) || !bytes.HasSuffix(head, []byte("\n\nordered merge\n")) {
		t.Fatal("parent order or message changed")
	}
	out := filepath.Join(f.base.root, "appendix-export")
	if err := exportAppendix(context.Background(), []*source{f.runtime, f.prior, f.org}, out, r, canonicalJSON(r.Manifest)); err != nil {
		t.Fatal(err)
	}
	repo := filepath.Join(out, "repository.git")
	if strings.TrimSpace(string(testGit(t, repo, "rev-parse", "refs/heads/archive-info"))) != f.landing {
		t.Fatal("old landing ref changed")
	}
	if !bytes.Equal(testGit(t, repo, "cat-file", "commit", f.landing), testGit(t, f.prior.path, "cat-file", "commit", f.landing)) {
		t.Fatal("old landing bytes changed")
	}
	for name, body := range f.orgBodies {
		if !bytes.Equal(testGit(t, repo, "show", r.Manifest.OrgSnapshot.OID+":"+name), body) {
			t.Fatal("org raw bytes changed")
		}
	}
	orgCommit := testGit(t, repo, "cat-file", "commit", r.Manifest.OrgSnapshot.OID)
	if bytes.Contains(orgCommit, []byte("\nparent ")) {
		t.Fatal("org snapshot pretends to retain history")
	}
	if _, err := gitOutput(context.Background(), repo, "cat-file", "-e", f.base.blob); err == nil {
		t.Fatal("original held blob leaked")
	}
	if !bytes.Equal(runtimeBefore, testGit(t, f.runtime.path, "for-each-ref", "--format=%(refname) %(objectname)")) || !bytes.Equal(priorBefore, testGit(t, f.prior.path, "for-each-ref", "--format=%(refname) %(objectname)")) {
		t.Fatal("input refs mutated")
	}
	if err := exportAppendix(context.Background(), []*source{f.runtime}, out, r, canonicalJSON(r.Manifest)); err == nil {
		t.Fatal("existing export replaced")
	}
	r2, err := computeAppendixFixture(f)
	if err != nil || !bytes.Equal(canonicalJSON(r.Manifest), canonicalJSON(r2.Manifest)) {
		t.Fatal("replanning not deterministic")
	}
}

func TestAppendixScopeAndCustodyDriftRefused(t *testing.T) {
	cases := map[string]func(*appendixFixture){
		"old filtered digest": func(f *appendixFixture) {
			f.accepted.Objects[0].FilteredSHA256 = strings.Repeat("0", 64)
			f.spec.AcceptedMappingSHA256 = digest(manifestBytes(f.accepted))
		},
		"old map missing row": func(f *appendixFixture) {
			f.accepted.Objects = f.accepted.Objects[1:]
			f.spec.AcceptedMappingSHA256 = digest(manifestBytes(f.accepted))
		},
		"old map duplicate": func(f *appendixFixture) {
			f.accepted.Objects = append(f.accepted.Objects, f.accepted.Objects[0])
			f.spec.AcceptedMappingSHA256 = digest(manifestBytes(f.accepted))
		},
		"new inventory redefines old": func(f *appendixFixture) {
			m := f.accepted.Objects[0]
			f.spec.NewObjects = append(f.spec.NewObjects, expectedObject{m.Original, m.Type, m.OriginalSHA256, m.OriginalBytes})
		},
		"new inventory omits object":      func(f *appendixFixture) { f.spec.NewObjects = f.spec.NewObjects[1:] },
		"new inventory hash drift":        func(f *appendixFixture) { f.spec.NewObjects[0].SHA256 = strings.Repeat("0", 64) },
		"accepted ref change":             func(f *appendixFixture) { f.spec.AcceptedRefs[0].OID = f.spec.AcceptedRefs[1].OID },
		"duplicate output ref":            func(f *appendixFixture) { f.spec.RuntimeRefs[0].OutputRef = f.spec.AcceptedRefs[0].Name },
		"org mode mismatch":               func(f *appendixFixture) { f.spec.OrgFiles[0].Mode = "100755" },
		"org inventory hash drift":        func(f *appendixFixture) { f.spec.OrgFiles[0].SHA256 = strings.Repeat("0", 64) },
		"org omitted path":                func(f *appendixFixture) { f.spec.OrgFiles = f.spec.OrgFiles[1:] },
		"org member mismatch":             func(f *appendixFixture) { f.spec.OrgFiles[0].Members[0].Bytes++ },
		"org missing original provenance": func(f *appendixFixture) { f.spec.OrgFiles[0].SourceRefs = []string{"refs/heads/unadmitted"} },
		"org extra source ref": func(f *appendixFixture) {
			testGit(t, f.org.path, "update-ref", "refs/heads/unadmitted", f.spec.OrgInputRef.OID)
		},
		"unselected runtime ref": func(f *appendixFixture) {
			testGit(t, f.runtime.path, "update-ref", "refs/heads/unadmitted", f.base.head)
		},
		"unreachable runtime object": func(f *appendixFixture) { writeFixtureObject(t, f.runtime.path, "blob", "unadmitted extra data") },
	}
	for name, mutate := range cases {
		t.Run(name, func(t *testing.T) {
			f := makeAppendixFixture(t)
			mutate(&f)
			if _, err := computeAppendixFixture(f); err == nil {
				t.Fatal("unadmitted scope or changed custody accepted")
			}
		})
	}
}

func TestAppendixContainerBoundsAndTypes(t *testing.T) {
	valid := tarFixture(t, []string{"one.txt"}, []byte("reviewed inert data"), tar.TypeReg)
	cases := map[string][]byte{
		"traversal":       gzipFixture(t, tarFixture(t, []string{"../outside"}, nil, tar.TypeReg)),
		"duplicate":       gzipFixture(t, tarFixture(t, []string{"one.txt", "one.txt"}, nil, tar.TypeReg)),
		"symlink":         gzipFixture(t, tarFixture(t, []string{"link"}, nil, tar.TypeSymlink)),
		"hardlink":        gzipFixture(t, tarFixture(t, []string{"link"}, nil, tar.TypeLink)),
		"unparsed suffix": gzipFixture(t, append(bytes.Clone(valid), []byte("unparsed trailing payload")...)),
		"multiple gzip":   append(gzipFixture(t, valid), gzipFixture(t, valid)...),
		"empty":           gzipFixture(t, tarFixture(t, nil, nil, tar.TypeReg)),
		"expansion":       gzipFixture(t, make([]byte, maxContainerBytes+1)),
	}
	names := []string{}
	for i := 0; i <= maxContainerMembers; i++ {
		names = append(names, strings.Repeat("a", i+1)+".txt")
	}
	cases["too many members"] = gzipFixture(t, tarFixture(t, names, nil, tar.TypeReg))
	for name, raw := range cases {
		t.Run(name, func(t *testing.T) {
			if _, err := inspectContainer(raw, nil); err == nil {
				t.Fatal("unsafe compressed evidence accepted")
			}
		})
	}
	if members, err := inspectContainer(gzipFixture(t, valid), nil); err != nil || len(members) != 1 || members[0].Path != "one.txt" {
		t.Fatal("valid bounded container rejected")
	}
}

func TestAppendixKnownHeldContextRefusedRawAndDecoded(t *testing.T) {
	f := makeAppendixFixture(t)
	reject, err := heldGuard(f.runtime, f.accepted)
	if err != nil {
		t.Fatal(err)
	}
	// Synthetic fixture value only; no live or original held values enter tests.
	value := []byte("UNIT_FIXTURE_A")
	if reject(value) == nil {
		t.Fatal("opaque raw fixture accepted")
	}
	if _, err := inspectContainer(gzipFixture(t, tarFixture(t, []string{"nested.txt"}, value, tar.TypeReg)), reject); err == nil {
		t.Fatal("decoded opaque fixture accepted")
	}
}

func TestAppendixCLIReviewAndPlanBindingsPrecedeAllExportEffects(t *testing.T) {
	f := makeAppendixFixture(t)
	root := f.base.root
	disclosure := filepath.Join(root, "disclosure.md")
	review := []byte("Independent synthetic source-specific disclosure review includes inert binary and archive.\n")
	for name, body := range map[string][]byte{"mapping.json": manifestBytes(f.accepted), "spec.json": canonicalJSON(f.spec), "disclosure.md": review, "provenance.json": []byte("Independent original org provenance fixture.\n")} {
		if err := os.WriteFile(filepath.Join(root, name), body, 0600); err != nil {
			t.Fatal(err)
		}
	}
	common := []string{"--runtime", f.runtime.path, "--accepted", f.prior.path, "--org", f.org.path, "--accepted-mapping", filepath.Join(root, "mapping.json"), "--spec", filepath.Join(root, "spec.json"), "--spec-sha256", digest(canonicalJSON(f.spec)), "--disclosure", disclosure}
	common = append(common, "--org-provenance", filepath.Join(root, "provenance.json"))
	planPath := filepath.Join(root, "prepared.json")
	args := append([]string{"plan"}, common...)
	args = append(args, "--output", planPath)
	var out, errOut bytes.Buffer
	if runAppendix(args, &out, &errOut) != 0 {
		t.Fatalf("positive preparation refused: %s", errOut.String())
	}
	plan, err := os.ReadFile(planPath)
	if err != nil {
		t.Fatal(err)
	}
	var parsed appendixManifest
	if json.Unmarshal(plan, &parsed) != nil || len(parsed.NewMappings) != 5 {
		t.Fatal("prepared result unreadable")
	}
	output := filepath.Join(root, "actual-export")
	exportArgs := append([]string{"export"}, common...)
	exportArgs = append(exportArgs, "--output", output, "--plan-sha256", strings.Repeat("0", 64))
	if runAppendix(exportArgs, &out, &errOut) == 0 {
		t.Fatal("unreviewed plan accepted")
	}
	if _, err := os.Lstat(output); !os.IsNotExist(err) {
		t.Fatal("plan refusal wrote export")
	}
	exportArgs[len(exportArgs)-1] = digest(plan)
	if err := os.WriteFile(filepath.Join(root, "provenance.json"), []byte("changed original provenance"), 0600); err != nil {
		t.Fatal(err)
	}
	if runAppendix(exportArgs, &out, &errOut) == 0 {
		t.Fatal("changed original provenance accepted")
	}
	if _, err := os.Lstat(output); !os.IsNotExist(err) {
		t.Fatal("provenance refusal wrote export")
	}
	if err := os.WriteFile(filepath.Join(root, "provenance.json"), []byte("Independent original org provenance fixture.\n"), 0600); err != nil {
		t.Fatal(err)
	}
	if err := os.Remove(disclosure); err != nil {
		t.Fatal(err)
	}
	if runAppendix(exportArgs, &out, &errOut) == 0 {
		t.Fatal("binary export accepted with missing source-specific review")
	}
	if err := os.WriteFile(disclosure, []byte("changed review without binary approval"), 0600); err != nil {
		t.Fatal(err)
	}
	if runAppendix(exportArgs, &out, &errOut) == 0 {
		t.Fatal("binary export accepted with changed review")
	}
	if _, err := os.Lstat(output); !os.IsNotExist(err) {
		t.Fatal("review refusal wrote export")
	}
	if err := os.WriteFile(disclosure, review, 0600); err != nil {
		t.Fatal(err)
	}
	if runAppendix(exportArgs, &out, &errOut) != 0 {
		t.Fatalf("admitted export refused: %s", errOut.String())
	}
	if complete, err := os.ReadFile(filepath.Join(output, "COMPLETE")); err != nil || string(complete) != digest(plan)+"\n" {
		t.Fatal("export completion does not bind reviewed plan")
	}
}
