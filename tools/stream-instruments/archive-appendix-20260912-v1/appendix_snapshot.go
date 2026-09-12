// PROVES: Org evidence is an exact path-scoped orphan snapshot; compressed containers are bounded data.
// PAID-FAILURE: Matching decoded source bodies does not preserve their container or org provenance.
// proven-at: UNQUALIFIED; no archived executable runs in these paths.
package main

import (
	"archive/tar"
	"bytes"
	"compress/gzip"
	"encoding/hex"
	"errors"
	"io"
	"sort"
	"strings"
)

const maxContainerBytes = 32 << 20
const maxContainerMembers = 256

func inspectContainer(raw []byte, reject func([]byte) error) ([]memberRecord, error) {
	r := bytes.NewReader(raw)
	gz, err := gzip.NewReader(r)
	if err != nil {
		return nil, errors.New("invalid compressed evidence")
	}
	gz.Multistream(false)
	expanded, err := io.ReadAll(io.LimitReader(gz, maxContainerBytes+1))
	closeErr := gz.Close()
	if err != nil || closeErr != nil || len(expanded) > maxContainerBytes || r.Len() != 0 {
		return nil, errors.New("compressed evidence framing or expansion exceeds bound")
	}
	if reject != nil {
		if err := reject(expanded); err != nil {
			return nil, err
		}
	}
	tarBytes := bytes.NewReader(expanded)
	tr := tar.NewReader(tarBytes)
	members := []memberRecord{}
	seen := map[string]bool{}
	total := int64(0)
	for {
		h, err := tr.Next()
		if err == io.EOF {
			break
		}
		if err != nil {
			return nil, errors.New("invalid evidence tar framing")
		}
		if h.Typeflag != tar.TypeReg && h.Typeflag != tar.TypeRegA {
			return nil, errors.New("unreviewed evidence tar member type")
		}
		if !safeRelative(h.Name) || seen[h.Name] || h.Size < 0 || h.Size > maxContainerBytes || len(members) >= maxContainerMembers {
			return nil, errors.New("unsafe or duplicate evidence member")
		}
		seen[h.Name] = true
		total += h.Size
		if total > maxContainerBytes {
			return nil, errors.New("evidence member sum exceeds bound")
		}
		body, err := io.ReadAll(io.LimitReader(tr, h.Size+1))
		if err != nil || int64(len(body)) != h.Size {
			return nil, errors.New("incomplete evidence member")
		}
		if reject != nil {
			if err := reject(body); err != nil {
				return nil, err
			}
		}
		// Raw container bytes remain identical, including PAX headers. The regular
		// member inventory records resolved names/modes/data, not a rebuilt archive.
		members = append(members, memberRecord{Path: h.Name, Mode: h.Mode, Bytes: h.Size, SHA256: digest(body)})
	}
	padding, err := io.ReadAll(tarBytes)
	if err != nil || len(bytes.Trim(padding, "\x00")) != 0 {
		return nil, errors.New("unparsed evidence archive suffix")
	}
	if len(members) == 0 {
		return nil, errors.New("empty evidence archive")
	}
	sort.Slice(members, func(i, j int) bool { return members[i].Path < members[j].Path })
	return members, nil
}

func heldGuard(src *source, accepted manifest) (func([]byte) error, error) {
	values := map[string][]byte{}
	for _, m := range accepted.Objects {
		if len(m.Edits) == 0 {
			continue
		}
		kind, raw, err := src.read(m.Original)
		if err != nil || kind != "blob" {
			return nil, errors.New("accepted held-source binding unavailable")
		}
		for _, e := range m.Edits {
			if e.Start < 0 || e.End <= e.Start || e.End > len(raw) {
				return nil, errors.New("accepted held-source range invalid")
			}
			value := raw[e.Start:e.End]
			if prior, ok := values[e.Group]; ok && !bytes.Equal(prior, value) {
				return nil, errors.New("accepted held-group equality invalid")
			}
			values[e.Group] = bytes.Clone(value)
		}
	}
	return func(raw []byte) error {
		for id, value := range values {
			// These two existing groups are ordinary words. Exact source-specific
			// context classification belongs to the separately pinned disclosure
			// review; replacing every occurrence would corrupt unrelated history.
			if id == "O06" || id == "O11" {
				continue
			}
			if bytes.Contains(raw, value) {
				return errors.New("known opaque held context remains in appendix data")
			}
		}
		return nil
	}, nil
}

type snapshotNode struct {
	files map[string][2]string
	dirs  map[string]*snapshotNode
}

func snapshotCommit(files map[string][]byte, modes map[string]string, message string, payload map[string]rawObject) (string, error) {
	root := &snapshotNode{files: map[string][2]string{}, dirs: map[string]*snapshotNode{}}
	for name, body := range files {
		if !safeRelative(name) {
			return "", errors.New("invalid snapshot path")
		}
		parts := strings.Split(name, "/")
		node := root
		for _, p := range parts[:len(parts)-1] {
			if _, exists := node.files[p]; exists {
				return "", errors.New("snapshot path collision")
			}
			next := node.dirs[p]
			if next == nil {
				next = &snapshotNode{files: map[string][2]string{}, dirs: map[string]*snapshotNode{}}
				node.dirs[p] = next
			}
			node = next
		}
		base := parts[len(parts)-1]
		if _, exists := node.dirs[base]; exists {
			return "", errors.New("snapshot directory collision")
		}
		mode := "100644"
		if modes != nil && modes[name] != "" {
			mode = modes[name]
		}
		if mode != "100644" && mode != "100755" {
			return "", errors.New("unreviewed snapshot mode")
		}
		oid := gitOID("blob", body)
		payload[oid] = rawObject{"blob", body}
		node.files[base] = [2]string{mode, oid}
	}
	var writeTree func(*snapshotNode) (string, error)
	writeTree = func(node *snapshotNode) (string, error) {
		type row struct{ sortKey, name, mode, oid string }
		rows := []row{}
		for name, file := range node.files {
			rows = append(rows, row{name, name, file[0], file[1]})
		}
		for name, dir := range node.dirs {
			oid, err := writeTree(dir)
			if err != nil {
				return "", err
			}
			rows = append(rows, row{name + "/", name, "40000", oid})
		}
		sort.Slice(rows, func(i, j int) bool { return rows[i].sortKey < rows[j].sortKey })
		var b bytes.Buffer
		for _, r := range rows {
			b.WriteString(r.mode + " " + r.name)
			b.WriteByte(0)
			oid, err := hex.DecodeString(r.oid)
			if err != nil {
				return "", err
			}
			b.Write(oid)
		}
		oid := gitOID("tree", b.Bytes())
		payload[oid] = rawObject{"tree", b.Bytes()}
		return oid, nil
	}
	tree, err := writeTree(root)
	if err != nil {
		return "", err
	}
	// This newly authored orphan is explicitly not an original historical commit.
	body := []byte("tree " + tree + "\nauthor ZEO Archive <archive@example.invalid> 1789171200 +0000\ncommitter ZEO Archive <archive@example.invalid> 1789171200 +0000\n\n" + message)
	oid := gitOID("commit", body)
	payload[oid] = rawObject{"commit", body}
	return oid, nil
}

func orgSnapshot(src *source, s appendixSpec, payload map[string]rawObject, reject func([]byte) error) ([]orgFile, string, error) {
	files := map[string][]byte{}
	modes := map[string]string{}
	rows := append([]orgFile(nil), s.OrgFiles...)
	for i, f := range rows {
		kind, raw, err := src.read(f.OID)
		if err != nil || kind != "blob" || len(raw) != f.Bytes || digest(raw) != f.SHA256 {
			return nil, "", errors.New("org evidence original blob mismatch")
		}
		if err := reject(raw); err != nil {
			return nil, "", err
		}
		b, err := gitOutput(src.ctx, src.path, "ls-tree", "-z", s.OrgInputRef.OID, "--", f.Path)
		if err != nil || string(b) != f.Mode+" blob "+f.OID+"\t"+f.Path+"\x00" {
			return nil, "", errors.New("org evidence path-scoped input mode mismatch")
		}
		if strings.HasSuffix(f.Path, ".tar.gz") {
			members, err := inspectContainer(raw, reject)
			if err != nil {
				return nil, "", err
			}
			if !bytes.Equal(canonicalJSON(members), canonicalJSON(f.Members)) {
				return nil, "", errors.New("org container member inventory mismatch")
			}
			rows[i].Members = members
		} else if len(f.Members) != 0 {
			return nil, "", errors.New("noncontainer carries member inventory")
		}
		files[f.Path] = raw
		modes[f.Path] = f.Mode
	}
	sort.Slice(rows, func(i, j int) bool { return rows[i].Path < rows[j].Path })
	files["ORG-SOURCE-MANIFEST.json"] = canonicalJSON(rows)
	files["README.md"] = []byte("# Path-scoped original org evidence\n\nThese exact historical files are preserved as data with original source refs, commits, modes, blobs and container member identities. This orphan is not an export of full private org history. Original refs remain in separately restricted custody. Superseded Python wrappers and the rejected relay patch are not authorized implementations or runnable procedures.\n")
	tip, err := snapshotCommit(files, modes, "Preserve path-scoped superseded org runtime evidence\n", payload)
	return rows, tip, err
}
