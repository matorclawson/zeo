// PROVES: Reuses reviewed archive primitives with explicit source slice provenance.
// PAID-FAILURE: Original archive custody must remain unchanged during additive migration.
// proven-at: UNQUALIFIED extension; copied primitives from org6a3af437, see reused-source-v1.json.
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
