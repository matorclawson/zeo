// PROVES: Private org input is exactly an admitted path-scoped orphan, never a partial original graph.
// PAID-FAILURE: An eleven-artifact transport must not silently expand to full private org history.
// proven-at: UNQUALIFIED; original provenance is independently verified before caller admission.
package main

import (
	"bytes"
	"errors"
	"sort"
)

func validateOrgInput(src *source, s appendixSpec) error {
	refs := []pinnedRef{s.OrgInputRef}
	if err := validateSourceRefs(src, refs); err != nil {
		return err
	}
	kind, raw, err := src.read(s.OrgInputRef.OID)
	if err != nil || kind != "commit" {
		return errors.New("org snapshot commit unavailable")
	}
	fields, _, err := commitParts(raw)
	if err != nil {
		return err
	}
	for _, f := range fields {
		if bytes.HasPrefix(f, []byte("parent ")) {
			return errors.New("org input must be an explicit orphan snapshot")
		}
	}
	closure, err := collectClosure(src, refs)
	if err != nil {
		return err
	}
	if err := checkStoredClosure(src, closure); err != nil {
		return err
	}
	actual, err := gitOutput(src.ctx, src.path, "ls-tree", "-rz", s.OrgInputRef.OID)
	if err != nil {
		return err
	}
	rows := []string{}
	for _, f := range s.OrgFiles {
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
		return errors.New("org input contains paths outside exact evidence scope")
	}
	// Original source refs, introduction commits and ancestry are evidence rows
	// pinned by the caller-admitted specification and its independent disclosure
	// review. This synthetic input intentionally cannot prove original ancestry.
	return nil
}
