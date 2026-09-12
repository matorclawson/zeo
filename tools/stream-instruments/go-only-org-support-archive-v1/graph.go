// PROVES: Reuses reviewed archive primitives with explicit source slice provenance.
// PAID-FAILURE: Original archive custody must remain unchanged during additive migration.
// proven-at: UNQUALIFIED extension; copied primitives from org6a3af437, see reused-source-v1.json.
package main

import (
	"bytes"
	"encoding/hex"
	"errors"
	"strings"
	"unicode/utf8"
)

type treeEntry struct {
	mode, name, oid string
	rawPrefix       []byte
}

func treeEntries(raw []byte) ([]treeEntry, error) {
	entries := []treeEntry{}
	seen := map[string]bool{}
	for len(raw) > 0 {
		zero := bytes.IndexByte(raw, 0)
		if zero < 0 || len(raw) < zero+21 {
			return nil, errors.New("invalid raw tree framing")
		}
		header := raw[:zero]
		space := bytes.IndexByte(header, ' ')
		if space < 1 {
			return nil, errors.New("invalid tree entry header")
		}
		mode := string(header[:space])
		name := string(header[space+1:])
		if name == "" || name == "." || name == ".." || strings.Contains(name, "/") || !utf8.ValidString(name) || seen[name] {
			return nil, errors.New("invalid tree entry name")
		}
		seen[name] = true
		if mode != "40000" && mode != "100644" && mode != "100755" && mode != "120000" {
			return nil, errors.New("unsupported tree mode or external gitlink")
		}
		entries = append(entries, treeEntry{mode: mode, name: name, oid: hex.EncodeToString(raw[zero+1 : zero+21]), rawPrefix: bytes.Clone(raw[:zero+1])})
		raw = raw[zero+21:]
	}
	return entries, nil
}
func commitParts(raw []byte) ([][]byte, []byte, error) {
	end := bytes.Index(raw, []byte("\n\n"))
	if end < 0 {
		return nil, nil, errors.New("commit header separator absent")
	}
	fields := [][]byte{}
	for _, line := range bytes.Split(raw[:end], []byte{'\n'}) {
		if len(line) == 0 {
			return nil, nil, errors.New("empty commit header")
		}
		if line[0] == ' ' {
			if len(fields) == 0 {
				return nil, nil, errors.New("orphan header continuation")
			}
			fields[len(fields)-1] = append(fields[len(fields)-1], '\n')
			fields[len(fields)-1] = append(fields[len(fields)-1], line...)
		} else {
			fields = append(fields, bytes.Clone(line))
		}
	}
	return fields, raw[end+2:], nil
}
