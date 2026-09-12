// PROVES: Accepted mapping entries are reused unchanged; only the finite unmapped graph is rewritten.
// PAID-FAILURE: Tree equality is not custody of missing commits or ordered parent history.
// proven-at: UNQUALIFIED; isolated qualification required.
package main

import (
	"bytes"
	"errors"
	"sort"
	"strings"
)

func validateSourceRefs(src *source, refs []pinnedRef) error {
	for _, pair := range [][2]string{{"--is-bare-repository", "true\n"}, {"--show-object-format", "sha1\n"}} {
		b, err := gitOutput(src.ctx, src.path, "rev-parse", pair[0])
		if err != nil || string(b) != pair[1] {
			return errors.New("source repository identity invalid")
		}
	}
	expected := []string{}
	for _, r := range refs {
		if _, err := gitOutput(src.ctx, src.path, "check-ref-format", r.Name); err != nil {
			return errors.New("invalid source ref")
		}
		expected = append(expected, r.Name+" "+r.OID)
	}
	sort.Strings(expected)
	actual, err := gitOutput(src.ctx, src.path, "for-each-ref", "--format=%(refname) %(objectname)")
	if err != nil || string(actual) != strings.Join(expected, "\n")+"\n" {
		return errors.New("source refs differ from exact selected scope")
	}
	return nil
}

func objectChildren(src *source, kind string, raw []byte) ([]string, error) {
	children := []string{}
	if kind == "blob" {
		return children, nil
	}
	if kind == "tree" {
		entries, err := treeEntries(raw)
		if err != nil {
			return nil, err
		}
		for _, e := range entries {
			want := "blob"
			if e.mode == "40000" {
				want = "tree"
			}
			k, _, err := src.read(e.oid)
			if err != nil || k != want {
				return nil, errors.New("tree child type mismatch")
			}
			children = append(children, e.oid)
		}
		return children, nil
	}
	if kind != "commit" {
		return nil, errors.New("unsupported source object type")
	}
	fields, _, err := commitParts(raw)
	if err != nil {
		return nil, err
	}
	trees := 0
	for _, f := range fields {
		key, value, ok := bytes.Cut(f, []byte{' '})
		if !ok {
			return nil, errors.New("invalid commit header")
		}
		want := ""
		if string(key) == "tree" {
			want = "tree"
			trees++
		}
		if string(key) == "parent" {
			want = "commit"
		}
		if want != "" {
			k, _, err := src.read(string(value))
			if err != nil || k != want {
				return nil, errors.New("commit child type mismatch")
			}
			children = append(children, string(value))
		}
	}
	if trees != 1 {
		return nil, errors.New("commit tree count invalid")
	}
	return children, nil
}
func collectClosure(src *source, refs []pinnedRef) (map[string]rawObject, error) {
	objects := map[string]rawObject{}
	visiting := map[string]bool{}
	total := 0
	var visit func(string) error
	visit = func(oid string) error {
		if _, ok := objects[oid]; ok {
			return nil
		}
		if visiting[oid] {
			return errors.New("cyclic object graph")
		}
		visiting[oid] = true
		kind, raw, err := src.read(oid)
		if err != nil {
			return err
		}
		total += len(raw)
		if len(objects)+len(visiting) > maxAppendixObjects || total > maxAppendixBytes {
			return errors.New("source closure exceeds bound")
		}
		children, err := objectChildren(src, kind, raw)
		if err != nil {
			return err
		}
		for _, child := range children {
			if err := visit(child); err != nil {
				return err
			}
		}
		objects[oid] = rawObject{kind, raw}
		delete(visiting, oid)
		return nil
	}
	for _, r := range refs {
		kind, _, err := src.read(r.OID)
		if err != nil || kind != "commit" {
			return nil, errors.New("selected tip is not an available commit")
		}
		if err := visit(r.OID); err != nil {
			return nil, err
		}
	}
	return objects, nil
}
func checkStoredClosure(src *source, objects map[string]rawObject) error {
	b, err := gitOutput(src.ctx, src.path, "cat-file", "--batch-all-objects", "--batch-check=%(objectname)")
	if err != nil {
		return err
	}
	seen := map[string]bool{}
	for _, oid := range strings.Fields(string(b)) {
		if _, ok := objects[oid]; !ok || seen[oid] {
			return errors.New("stored objects exceed selected reachable closure")
		}
		seen[oid] = true
	}
	if len(seen) != len(objects) {
		return errors.New("stored source closure incomplete")
	}
	return nil
}

func computeAppendix(runtimeSource, acceptedSource, orgSource *source, s appendixSpec, accepted manifest, specPin, toolPin string) (appendixResult, error) {
	var empty appendixResult
	if err := validateAppendixSpec(s); err != nil {
		return empty, err
	}
	runtimeRefs := []pinnedRef{s.RuntimeBase}
	for _, r := range s.RuntimeRefs {
		runtimeRefs = append(runtimeRefs, pinnedRef{Name: r.SourceRef, OID: r.Original})
	}
	if err := validateSourceRefs(runtimeSource, runtimeRefs); err != nil {
		return empty, err
	}
	if err := validateSourceRefs(acceptedSource, s.AcceptedRefs); err != nil {
		return empty, err
	}
	if err := validateOrgInput(orgSource, s); err != nil {
		return empty, err
	}
	if accepted.Schema != "zeo-archive-filter-manifest-v1" || digest(manifestBytes(accepted)) != s.AcceptedMappingSHA256 || len(accepted.Refs) != 1 || accepted.Refs[0].Name != s.RuntimeBase.Name || accepted.Refs[0].Original != s.RuntimeBase.OID {
		return empty, errors.New("accepted mapping source identity mismatch")
	}
	foundBase := false
	for _, r := range s.AcceptedRefs {
		if r.Name == accepted.Refs[0].Name && r.OID == accepted.Refs[0].Filtered {
			foundBase = true
		}
	}
	if !foundBase {
		return empty, errors.New("accepted dated ref changed")
	}
	originals, err := collectClosure(runtimeSource, runtimeRefs)
	if err != nil {
		return empty, err
	}
	if err := checkStoredClosure(runtimeSource, originals); err != nil {
		return empty, err
	}
	counts := map[string]int{}
	for _, o := range originals {
		counts[o.kind]++
	}
	for kind, want := range s.RuntimeObjects {
		if counts[kind] != want {
			return empty, errors.New("runtime union census mismatch")
		}
	}
	payload, err := collectClosure(acceptedSource, s.AcceptedRefs)
	if err != nil {
		return empty, err
	}
	if len(payload) != s.AcceptedObjects {
		return empty, errors.New("accepted closure census mismatch")
	}
	if err := checkStoredClosure(acceptedSource, payload); err != nil {
		return empty, err
	}
	byOriginal := map[string]objectMapping{}
	byCommit := map[string]string{}
	baseClosure, err := collectClosure(runtimeSource, []pinnedRef{s.RuntimeBase})
	if err != nil {
		return empty, err
	}
	for _, m := range accepted.Objects {
		if _, exists := byOriginal[m.Original]; exists {
			return empty, errors.New("duplicate accepted mapping")
		}
		original, ok := baseClosure[m.Original]
		filtered, present := payload[m.Filtered]
		if !ok || !present || original.kind != m.Type || filtered.kind != m.Type || len(original.body) != m.OriginalBytes || len(filtered.body) != m.FilteredBytes || digest(original.body) != m.OriginalSHA256 || digest(filtered.body) != m.FilteredSHA256 {
			return empty, errors.New("accepted mapping conflicts with pinned original or filtered bytes")
		}
		byOriginal[m.Original] = m
		if m.Type == "commit" {
			if prior, ok := byCommit[m.Filtered]; ok && prior != m.Original {
				return empty, errors.New("accepted commit mapping collapse")
			}
			byCommit[m.Filtered] = m.Original
		}
	}
	if len(byOriginal) != len(baseClosure) {
		return empty, errors.New("accepted mapping omits original base object")
	}
	rejectHeld, err := heldGuard(runtimeSource, accepted)
	if err != nil {
		return empty, err
	}
	expected := map[string]expectedObject{}
	for _, o := range s.NewObjects {
		expected[o.OID] = o
	}
	for oid, raw := range originals {
		if _, old := byOriginal[oid]; old {
			if _, collision := expected[oid]; collision {
				return empty, errors.New("appendix inventory attempts to redefine accepted mapping")
			}
			continue
		}
		o, ok := expected[oid]
		if !ok || o.Type != raw.kind || o.Bytes != len(raw.body) || o.SHA256 != digest(raw.body) {
			return empty, errors.New("new raw object inventory mismatch")
		}
		if err := rejectHeld(raw.body); err != nil {
			return empty, err
		}
	}
	if len(originals) != len(byOriginal)+len(expected) {
		return empty, errors.New("new inventory includes unselected objects")
	}
	newMappings := []objectMapping{}
	visiting := map[string]bool{}
	var visit func(string) (string, error)
	visit = func(oid string) (string, error) {
		if m, ok := byOriginal[oid]; ok {
			return m.Filtered, nil
		}
		if visiting[oid] {
			return "", errors.New("cyclic new graph")
		}
		visiting[oid] = true
		o, ok := originals[oid]
		if !ok {
			return "", errors.New("missing original child")
		}
		m := objectMapping{Original: oid, Type: o.kind, OriginalSHA256: digest(o.body), OriginalBytes: len(o.body)}
		body := o.body
		var err error
		switch o.kind {
		case "blob": // Only exact reviewed unchanged new blob bytes are admitted by this version.
		case "tree":
			body, err = rewriteTree(o.body, visit)
		case "commit":
			body, m.RemovedHeaders, m.ProvenanceHeaderAdded, err = rewriteCommit(o.body, oid, visit)
		default:
			return "", errors.New("unsupported new object")
		}
		if err != nil {
			return "", err
		}
		m.Filtered = gitOID(o.kind, body)
		m.FilteredSHA256 = digest(body)
		m.FilteredBytes = len(body)
		if o.kind == "commit" {
			if prior, ok := byCommit[m.Filtered]; ok && prior != oid {
				return "", errors.New("new commit identity collapse")
			}
			byCommit[m.Filtered] = oid
		}
		if previous, ok := payload[m.Filtered]; ok && (previous.kind != o.kind || !bytes.Equal(previous.body, body)) {
			return "", errors.New("output object collision")
		}
		payload[m.Filtered] = rawObject{o.kind, body}
		byOriginal[oid] = m
		newMappings = append(newMappings, m)
		delete(visiting, oid)
		return m.Filtered, nil
	}
	refs := []refMapping{}
	for _, r := range s.RuntimeRefs {
		filtered, err := visit(r.Original)
		if err != nil {
			return empty, err
		}
		refs = append(refs, refMapping{Name: r.OutputRef, Original: r.Original, Filtered: filtered})
	}
	if len(newMappings) != len(expected) {
		return empty, errors.New("not every selected new object mapped")
	}
	sort.Slice(newMappings, func(i, j int) bool { return newMappings[i].Original < newMappings[j].Original })
	orgFiles, orgTip, err := orgSnapshot(orgSource, s, payload, rejectHeld)
	if err != nil {
		return empty, err
	}
	m := appendixManifest{Schema: "zeo.archive-appendix-manifest/v1", SpecSHA256: specPin, InstrumentSHA256: toolPin, AcceptedMappingSHA256: s.AcceptedMappingSHA256, AcceptedMappingObjects: len(accepted.Objects), AcceptedRefs: s.AcceptedRefs, RuntimeRefs: refs, NewMappings: newMappings, OrgFiles: orgFiles, OrgSnapshot: pinnedRef{Name: s.OrgOutputRef, OID: orgTip}, DisclosureSHA256: s.DisclosureSHA256}
	m.OrgInputRef = s.OrgInputRef
	m.OrgOriginalRefs = s.OrgRefs
	m.OrgProvenanceSHA256 = s.OrgProvenanceSHA256
	information := map[string]any{"schema": "zeo.archive-appendix-information/v1", "spec_sha256": specPin, "instrument_sha256": toolPin, "accepted_mapping_sha256": s.AcceptedMappingSHA256, "accepted_mapping_objects": len(accepted.Objects), "accepted_refs": s.AcceptedRefs, "runtime_refs": refs, "new_mappings": newMappings, "org_original_files": orgFiles, "org_snapshot": m.OrgSnapshot, "disclosure_sha256": s.DisclosureSHA256}
	information["org_input_ref"] = s.OrgInputRef
	information["org_original_refs"] = s.OrgRefs
	information["org_provenance_sha256"] = s.OrgProvenanceSHA256
	info := map[string][]byte{"APPENDIX.json": canonicalJSON(information), "README.md": []byte("# Additive historical appendix\n\nOriginal accepted history and landing refs are unchanged. Runtime mappings extend their pinned original-to-filtered map. The org evidence branch is a path-scoped orphan snapshot, not a full org history export. Original org provenance was independently verified before specification admission; this instrument verifies only the exact synthetic input and its original blob identities. Original signatures and full org histories remain reconstructable only from separately restricted original custody. No archived program is authorized for execution.\n")}
	infoTip, err := snapshotCommit(info, nil, "Add independently reviewed historical appendix information\n", payload)
	if err != nil {
		return empty, err
	}
	m.Information = pinnedRef{Name: s.InformationRef, OID: infoTip}
	m.OutputObjects = sortedPayload(payload)
	return appendixResult{Manifest: m, Payload: payload}, nil
}
