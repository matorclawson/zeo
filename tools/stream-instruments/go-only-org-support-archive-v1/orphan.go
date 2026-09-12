// PROVES: A separately admitted org snapshot adds one ref without rewriting accepted objects.
// PAID-FAILURE: None of the 29 active support Python blobs was in the earlier archive closure.
// proven-at: UNQUALIFIED; source review and isolated tests/export are required.
package main

import (
	"bytes"
	"encoding/json"
	"errors"
	"sort"
	"strings"
	"unicode/utf8"
)

const maxObjectBytes = 64 << 20
const maxAppendixObjects = 10000
const maxAppendixBytes = 512 << 20
const acceptedManifestPin = "838d7fc6ee2d409a71ef0e9e0bbe25d6d2815ef72ef845efcd191240e7698152"
const supportOutputRef = "refs/heads/python-appendix-20260912-org-active-support-v1"

type pinnedRef struct {
	Name string `json:"name"`
	OID  string `json:"oid"`
}
type expectedObject struct {
	OID    string `json:"oid"`
	Type   string `json:"type"`
	SHA256 string `json:"sha256"`
	Bytes  int    `json:"bytes"`
}
type supportFile struct {
	Path                string `json:"path"`
	Mode                string `json:"mode"`
	OID                 string `json:"oid"`
	SHA256              string `json:"sha256"`
	Bytes               int    `json:"bytes"`
	RetirementCandidate bool   `json:"retirement_candidate"`
}
type supportSpec struct {
	Schema                 string        `json:"schema"`
	AcceptedManifestSHA256 string        `json:"accepted_manifest_sha256"`
	SourceRepository       string        `json:"source_repository"`
	SourceCommit           string        `json:"source_commit"`
	SourceMapSHA256        string        `json:"source_map_sha256"`
	ProvenanceSHA256       string        `json:"provenance_sha256"`
	InputRef               pinnedRef     `json:"input_ref"`
	Files                  []supportFile `json:"files"`
	DisclosureSHA256       string        `json:"disclosure_sha256"`
	OutputRef              string        `json:"output_ref"`
}
type acceptedState struct {
	Refs    []pinnedRef
	Objects []expectedObject
}
type supportManifest struct {
	Schema                 string           `json:"schema"`
	SpecificationSHA256    string           `json:"specification_sha256"`
	InstrumentSHA256       string           `json:"instrument_sha256"`
	AcceptedManifestSHA256 string           `json:"accepted_manifest_sha256"`
	SourceRepository       string           `json:"source_repository"`
	SourceCommit           string           `json:"source_commit"`
	SourceMapSHA256        string           `json:"source_map_sha256"`
	ProvenanceSHA256       string           `json:"provenance_sha256"`
	InputRef               pinnedRef        `json:"input_ref"`
	Files                  []supportFile    `json:"files"`
	DisclosureSHA256       string           `json:"disclosure_sha256"`
	PreservedRefs          []pinnedRef      `json:"preserved_refs"`
	AddedRef               pinnedRef        `json:"added_ref"`
	OutputObjects          []expectedObject `json:"output_objects"`
}
type supportResult struct {
	Manifest supportManifest
	Payload  map[string]rawObject
}

func validateSupportSpec(s supportSpec) error {
	if s.Schema != "zeo.org-support-archive-spec/v1" || s.AcceptedManifestSHA256 != acceptedManifestPin || s.SourceRepository != "rodriveracom/org-zeroemployeeorg" || !validHex(s.SourceCommit, 40) || !validHex(s.SourceMapSHA256, 64) || !validHex(s.ProvenanceSHA256, 64) || !validHex(s.DisclosureSHA256, 64) || s.DisclosureSHA256 == strings.Repeat("0", 64) || s.OutputRef != supportOutputRef || s.InputRef.Name != "refs/heads/org-support-input-v1" || !validHex(s.InputRef.OID, 40) || len(s.Files) != 81 {
		return errors.New("support scope or admission binding invalid")
	}
	previous := ""
	total := 0
	python := 0
	for _, f := range s.Files {
		if !safeRelative(f.Path) || f.Path <= previous || f.Path == "README.md" || f.Path == "ORG-SUPPORT-PROVENANCE.json" || !validHex(f.OID, 40) || !validHex(f.SHA256, 64) || f.Bytes < 0 || f.Bytes > 1<<20 || (f.Mode != "100644" && f.Mode != "100755") {
			return errors.New("support path inventory invalid")
		}
		if strings.HasSuffix(f.Path, ".py") {
			python++
			if !f.RetirementCandidate {
				return errors.New("Python retirement classification missing")
			}
		} else if f.RetirementCandidate {
			return errors.New("context file marked for retirement")
		}
		previous = f.Path
		total += f.Bytes
	}
	if python != 29 || total > 2<<20 {
		return errors.New("support Python census or byte bound invalid")
	}
	return nil
}

// This is intentionally a pinned, read-only view of the existing appendix manifest.
// Its fixed byte digest authenticates every field, including fields not consumed here.
func loadAccepted(path string) (acceptedState, error) {
	var a acceptedState
	b, err := readEvidence(path, acceptedManifestPin)
	if err != nil {
		return a, err
	}
	var old struct {
		Schema       string      `json:"schema"`
		AcceptedRefs []pinnedRef `json:"accepted_refs"`
		RuntimeRefs  []struct {
			Name     string `json:"name"`
			Filtered string `json:"filtered"`
		} `json:"runtime_refs"`
		OrgSnapshot   pinnedRef        `json:"org_snapshot"`
		Information   pinnedRef        `json:"information"`
		OutputObjects []expectedObject `json:"output_objects"`
	}
	if json.Unmarshal(b, &old) != nil || old.Schema != "zeo.archive-appendix-manifest/v1" {
		return a, errors.New("accepted appendix manifest invalid")
	}
	a.Refs = append(a.Refs, old.AcceptedRefs...)
	for _, r := range old.RuntimeRefs {
		a.Refs = append(a.Refs, pinnedRef{r.Name, r.Filtered})
	}
	a.Refs = append(a.Refs, old.OrgSnapshot, old.Information)
	a.Objects = old.OutputObjects
	sort.Slice(a.Refs, func(i, j int) bool { return a.Refs[i].Name < a.Refs[j].Name })
	if len(a.Refs) != 11 || len(a.Objects) != 7404 {
		return a, errors.New("accepted archive census changed")
	}
	return a, nil
}

func validateSupportInput(src *source, s supportSpec) error {
	if err := validateSourceRefs(src, []pinnedRef{s.InputRef}); err != nil {
		return err
	}
	kind, raw, err := src.read(s.InputRef.OID)
	if err != nil || kind != "commit" {
		return errors.New("input commit unavailable")
	}
	fields, _, err := commitParts(raw)
	if err != nil {
		return err
	}
	for _, f := range fields {
		if bytes.HasPrefix(f, []byte("parent ")) {
			return errors.New("support input must be an orphan")
		}
	}
	closure, err := collectClosure(src, []pinnedRef{s.InputRef})
	if err != nil {
		return err
	}
	if err := checkStoredClosure(src, closure); err != nil {
		return err
	}
	actual, err := gitOutput(src.ctx, src.path, "ls-tree", "-rz", s.InputRef.OID)
	if err != nil {
		return err
	}
	rows := []string{}
	for _, f := range s.Files {
		rows = append(rows, f.Mode+" blob "+f.OID+"\t"+f.Path)
	}
	got := bytes.Split(bytes.TrimSuffix(actual, []byte{0}), []byte{0})
	actualRows := []string{}
	for _, row := range got {
		actualRows = append(actualRows, string(row))
	}
	sort.Strings(rows)
	sort.Strings(actualRows)
	if !bytes.Equal(canonicalJSON(rows), canonicalJSON(actualRows)) {
		return errors.New("support input paths differ from admitted inventory")
	}
	return nil
}

func computeSupport(accepted, input *source, s supportSpec, a acceptedState, specPin, toolPin string) (supportResult, error) {
	var result supportResult
	if err := validateSupportSpec(s); err != nil {
		return result, err
	}
	if err := validateSourceRefs(accepted, a.Refs); err != nil {
		return result, err
	}
	for _, r := range a.Refs {
		if r.Name == s.OutputRef {
			return result, errors.New("new ref collides with accepted archive")
		}
	}
	prior, err := collectClosure(accepted, a.Refs)
	if err != nil {
		return result, err
	}
	if err := checkStoredClosure(accepted, prior); err != nil {
		return result, err
	}
	if !bytes.Equal(canonicalJSON(sortedPayload(prior)), canonicalJSON(a.Objects)) {
		return result, errors.New("accepted raw object bytes differ from pinned manifest")
	}
	if err := validateSupportInput(input, s); err != nil {
		return result, err
	}
	files := map[string][]byte{}
	modes := map[string]string{}
	for _, f := range s.Files {
		kind, raw, err := input.read(f.OID)
		if err != nil || kind != "blob" || len(raw) != f.Bytes || digest(raw) != f.SHA256 || !utf8.Valid(raw) || bytes.IndexByte(raw, 0) >= 0 {
			return result, errors.New("admitted support source bytes differ or are not text")
		}
		files[f.Path] = bytes.Clone(raw)
		modes[f.Path] = f.Mode
	}
	// No original held material enters this instrument. Its exact new bytes require
	// the independently reviewed disclosure digest in the admitted specification.
	files["ORG-SUPPORT-PROVENANCE.json"] = canonicalJSON(s)
	files["README.md"] = []byte("# Historical org runtime support sources\n\nThis path-scoped orphan preserves exact source and fixture bytes as inert historical data. Original source revision, modes, object identities and the separate disclosure review are pinned in ORG-SUPPORT-PROVENANCE.json. This is not original org commit ancestry. The 52 non-Python context paths are not deletion targets; the 29 Python paths require separately verified Go parity and caller activation before retirement. No stored workflow or program is authorized for execution.\n")
	payload := map[string]rawObject{}
	for oid, o := range prior {
		payload[oid] = rawObject{o.kind, bytes.Clone(o.body)}
	}
	oid, err := snapshotCommit(files, modes, "Preserve exact path-scoped org runtime support sources\n", payload)
	if err != nil {
		return result, err
	}
	for id, want := range prior {
		have := payload[id]
		if have.kind != want.kind || !bytes.Equal(have.body, want.body) {
			return result, errors.New("accepted object overwritten")
		}
	}
	result = supportResult{Manifest: supportManifest{Schema: "zeo.org-support-archive-manifest/v1", SpecificationSHA256: specPin, InstrumentSHA256: toolPin, AcceptedManifestSHA256: s.AcceptedManifestSHA256, SourceRepository: s.SourceRepository, SourceCommit: s.SourceCommit, SourceMapSHA256: s.SourceMapSHA256, ProvenanceSHA256: s.ProvenanceSHA256, InputRef: s.InputRef, Files: s.Files, DisclosureSHA256: s.DisclosureSHA256, PreservedRefs: a.Refs, AddedRef: pinnedRef{s.OutputRef, oid}, OutputObjects: sortedPayload(payload)}, Payload: payload}
	return result, nil
}
