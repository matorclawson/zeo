// PROVES: An appendix is bound to existing accepted mappings and finite new source identities.
// PAID-FAILURE: Final-tree equality omitted 27 original commits and eleven org evidence objects.
// proven-at: UNQUALIFIED; only isolated tests and exact-output review can qualify this extension.
package main

import (
	"bytes"
	"encoding/json"
	"errors"
	"io"
	"os"
	"path"
	"sort"
	"strings"
)

const maxAppendixObjects = 10000
const maxAppendixBytes = 512 << 20

type pinnedRef struct {
	Name string `json:"name"`
	OID  string `json:"oid"`
}
type appendixRef struct {
	SourceRef string `json:"source_ref"`
	Original  string `json:"original"`
	OutputRef string `json:"output_ref"`
}
type expectedObject struct {
	OID    string `json:"oid"`
	Type   string `json:"type"`
	SHA256 string `json:"sha256"`
	Bytes  int    `json:"bytes"`
}
type memberRecord struct {
	Path   string `json:"path"`
	Mode   int64  `json:"mode"`
	Bytes  int64  `json:"bytes"`
	SHA256 string `json:"sha256"`
}
type orgFile struct {
	Path         string         `json:"path"`
	Mode         string         `json:"mode"`
	OID          string         `json:"oid"`
	SHA256       string         `json:"sha256"`
	Bytes        int            `json:"bytes"`
	SourceCommit string         `json:"source_commit"`
	SourceRefs   []string       `json:"source_refs"`
	Members      []memberRecord `json:"members,omitempty"`
}
type appendixSpec struct {
	Schema                string           `json:"schema"`
	SelectionSHA256       string           `json:"selection_sha256"`
	InventorySHA256       string           `json:"inventory_sha256"`
	AcceptedMappingSHA256 string           `json:"accepted_mapping_sha256"`
	AcceptedRefs          []pinnedRef      `json:"accepted_refs"`
	AcceptedObjects       int              `json:"accepted_objects"`
	RuntimeBase           pinnedRef        `json:"runtime_base"`
	RuntimeRefs           []appendixRef    `json:"runtime_refs"`
	RuntimeObjects        map[string]int   `json:"runtime_objects"`
	NewObjects            []expectedObject `json:"new_objects"`
	OrgRefs               []pinnedRef      `json:"org_refs"`
	OrgInputRef           pinnedRef        `json:"org_input_ref"`
	OrgProvenanceSHA256   string           `json:"org_provenance_sha256"`
	OrgFiles              []orgFile        `json:"org_files"`
	OrgOutputRef          string           `json:"org_output_ref"`
	InformationRef        string           `json:"information_ref"`
	DisclosureSHA256      string           `json:"disclosure_sha256"`
}
type appendixManifest struct {
	Schema                 string           `json:"schema"`
	SpecSHA256             string           `json:"spec_sha256"`
	InstrumentSHA256       string           `json:"instrument_sha256"`
	AcceptedMappingSHA256  string           `json:"accepted_mapping_sha256"`
	AcceptedMappingObjects int              `json:"accepted_mapping_objects"`
	AcceptedRefs           []pinnedRef      `json:"accepted_refs"`
	RuntimeRefs            []refMapping     `json:"runtime_refs"`
	NewMappings            []objectMapping  `json:"new_mappings"`
	OrgFiles               []orgFile        `json:"org_original_files"`
	OrgInputRef            pinnedRef        `json:"org_input_ref"`
	OrgOriginalRefs        []pinnedRef      `json:"org_original_refs"`
	OrgProvenanceSHA256    string           `json:"org_provenance_sha256"`
	OrgSnapshot            pinnedRef        `json:"org_snapshot"`
	Information            pinnedRef        `json:"information"`
	OutputObjects          []expectedObject `json:"output_objects"`
	DisclosureSHA256       string           `json:"disclosure_sha256"`
}
type appendixResult struct {
	Manifest appendixManifest
	Payload  map[string]rawObject // Indexed by exact output object ID, never original packs.
}

func canonicalJSON(value any) []byte {
	b, err := json.MarshalIndent(value, "", "  ")
	if err != nil {
		panic("internal manifest type is not serializable")
	}
	return append(b, '\n')
}
func readPinnedJSON(file, pin string, into any) error {
	if !validHex(pin, 64) || !absoluteClean(file) || !noSymlinkPath(file) {
		return errors.New("invalid pinned input path")
	}
	st, err := os.Lstat(file)
	if err != nil || !st.Mode().IsRegular() || st.Size() > 16<<20 {
		return errors.New("invalid pinned input file")
	}
	b, err := os.ReadFile(file)
	if err != nil || digest(b) != pin {
		return errors.New("pinned input digest mismatch")
	}
	d := json.NewDecoder(bytes.NewReader(b))
	d.DisallowUnknownFields()
	if d.Decode(into) != nil {
		return errors.New("invalid pinned input schema")
	}
	var extra any
	if d.Decode(&extra) != io.EOF {
		return errors.New("trailing pinned input")
	}
	// Requiring the actual typed canonical bytes also refuses duplicate keys.
	if !bytes.Equal(b, canonicalJSON(into)) {
		return errors.New("noncanonical pinned input")
	}
	return nil
}
func safeRelative(p string) bool {
	return p != "" && p == path.Clean(p) && !strings.HasPrefix(p, "/") && p != ".." && !strings.HasPrefix(p, "../") && !strings.ContainsAny(p, "\x00\r\n\\")
}
func validRefName(ref string) bool {
	return strings.HasPrefix(ref, "refs/heads/") && !strings.ContainsAny(ref, " \t\r\n~^:?*[\\") && !strings.Contains(ref, "..") && !strings.Contains(ref, "@{") && !strings.HasSuffix(ref, "/") && !strings.HasSuffix(ref, ".")
}
func validateAppendixSpec(s appendixSpec) error {
	if s.Schema != "zeo.archive-appendix-spec/v1" || !validHex(s.SelectionSHA256, 64) || !validHex(s.InventorySHA256, 64) || !validHex(s.AcceptedMappingSHA256, 64) || !validHex(s.DisclosureSHA256, 64) || !validHex(s.OrgProvenanceSHA256, 64) {
		return errors.New("appendix input bindings incomplete")
	}
	if len(s.AcceptedRefs) == 0 || s.AcceptedObjects < 1 || s.AcceptedObjects > maxAppendixObjects || len(s.RuntimeRefs) == 0 || len(s.RuntimeRefs) > 32 || len(s.OrgFiles) == 0 || len(s.OrgFiles) > 64 || len(s.OrgRefs) == 0 {
		return errors.New("appendix scope outside bound")
	}
	if len(s.RuntimeObjects) != 3 || s.RuntimeObjects["blob"] < 1 || s.RuntimeObjects["tree"] < 1 || s.RuntimeObjects["commit"] < 1 {
		return errors.New("runtime census invalid")
	}
	refs := map[string]bool{}
	addRef := func(name string) bool {
		if !validRefName(name) || refs[name] {
			return false
		}
		refs[name] = true
		return true
	}
	for _, r := range s.AcceptedRefs {
		if !addRef(r.Name) || !validHex(r.OID, 40) {
			return errors.New("duplicate or invalid accepted ref")
		}
	}
	if !validRefName(s.RuntimeBase.Name) || !validHex(s.RuntimeBase.OID, 40) {
		return errors.New("invalid original base")
	}
	inputs := map[string]bool{s.RuntimeBase.Name: true}
	for _, r := range s.RuntimeRefs {
		if !addRef(r.OutputRef) || !validRefName(r.SourceRef) || inputs[r.SourceRef] || !validHex(r.Original, 40) {
			return errors.New("duplicate or invalid appendix ref")
		}
		inputs[r.SourceRef] = true
	}
	if !addRef(s.OrgOutputRef) || !addRef(s.InformationRef) {
		return errors.New("new ref collides with preserved ref")
	}
	orgRefs := map[string]bool{}
	if !validRefName(s.OrgInputRef.Name) || !validHex(s.OrgInputRef.OID, 40) {
		return errors.New("invalid path-scoped org input identity")
	}
	for _, r := range s.OrgRefs {
		if !validRefName(r.Name) || !validHex(r.OID, 40) || orgRefs[r.Name] {
			return errors.New("invalid org source ref")
		}
		orgRefs[r.Name] = true
	}
	seen := map[string]bool{}
	total := 0
	for _, o := range s.NewObjects {
		if !validHex(o.OID, 40) || !validHex(o.SHA256, 64) || o.Bytes < 0 || o.Bytes > maxObjectBytes || seen[o.OID] || (o.Type != "blob" && o.Type != "tree" && o.Type != "commit") {
			return errors.New("invalid new object inventory")
		}
		seen[o.OID] = true
		total += o.Bytes
	}
	if len(seen) == 0 || len(seen) > maxAppendixObjects || total > maxAppendixBytes {
		return errors.New("new object inventory exceeds bound")
	}
	paths := map[string]bool{}
	for _, f := range s.OrgFiles {
		if !safeRelative(f.Path) || paths[f.Path] || !validHex(f.OID, 40) || !validHex(f.SHA256, 64) || !validHex(f.SourceCommit, 40) || f.Bytes < 0 || f.Bytes > maxObjectBytes || (f.Mode != "100644" && f.Mode != "100755") || len(f.SourceRefs) == 0 {
			return errors.New("invalid org evidence scope")
		}
		paths[f.Path] = true
		if f.Path == "README.md" || f.Path == "ORG-SOURCE-MANIFEST.json" {
			return errors.New("org evidence collides with snapshot disclosure")
		}
		total += f.Bytes
		if total > maxAppendixBytes {
			return errors.New("combined new evidence exceeds bound")
		}
		for _, name := range f.SourceRefs {
			if !orgRefs[name] {
				return errors.New("org file has unpinned source ref")
			}
		}
	}
	return nil
}
func sortedPayload(payload map[string]rawObject) []expectedObject {
	items := make([]expectedObject, 0, len(payload))
	for oid, o := range payload {
		items = append(items, expectedObject{OID: oid, Type: o.kind, SHA256: digest(o.body), Bytes: len(o.body)})
	}
	sort.Slice(items, func(i, j int) bool { return items[i].OID < items[j].OID })
	return items
}
