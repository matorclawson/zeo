// PROVES: Reuses reviewed archive primitives with explicit source slice provenance.
// PAID-FAILURE: Original archive custody must remain unchanged during additive migration.
// proven-at: UNQUALIFIED extension; copied primitives from org6a3af437, see reused-source-v1.json.
package main

import (
	"bytes"
	"encoding/hex"
	"errors"
	"sort"
	"strings"
)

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
