// PROVES: Exact byte preservation outside mapped child identities, reviewed literal spans and recorded signature/provenance headers.
// PAID-FAILURE: Archive provenance review 72069c5 requires explicit mapping rather than silent history editing.
// proven-at: UNQUALIFIED - isolated qualification pending.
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
func rewriteTree(raw []byte, visit func(string) (string, error)) ([]byte, error) {
	entries, err := treeEntries(raw)
	if err != nil {
		return nil, err
	}
	var out bytes.Buffer
	for _, e := range entries {
		oid, err := visit(e.oid)
		if err != nil {
			return nil, err
		}
		b, err := hex.DecodeString(oid)
		if err != nil || len(b) != 20 {
			return nil, errors.New("invalid mapped child identity")
		}
		out.Write(e.rawPrefix)
		out.Write(b)
	}
	return out.Bytes(), nil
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
func rewriteCommit(raw []byte, original string, visit func(string) (string, error)) ([]byte, []removedHeader, bool, error) {
	fields, message, err := commitParts(raw)
	if err != nil {
		return nil, nil, false, err
	}
	changed := false
	trees := 0
	for i, field := range fields {
		key, _, ok := bytes.Cut(field, []byte{' '})
		if !ok {
			return nil, nil, false, errors.New("invalid commit header field")
		}
		if string(key) == "zeo-archive-original" {
			return nil, nil, false, errors.New("source already carries filter provenance")
		}
		if string(key) != "tree" && string(key) != "parent" {
			continue
		}
		if string(key) == "tree" {
			trees++
		}
		old := string(field[len(key)+1:])
		if !validHex(old, 40) {
			return nil, nil, false, errors.New("invalid original child identity")
		}
		next, err := visit(old)
		if err != nil {
			return nil, nil, false, err
		}
		if next != old {
			changed = true
		}
		fields[i] = []byte(string(key) + " " + next)
	}
	if trees != 1 {
		return nil, nil, false, errors.New("commit must have exactly one tree")
	}
	if !changed {
		return raw, nil, false, nil
	}
	retained := [][]byte{}
	removed := []removedHeader{}
	for _, field := range fields {
		key, _, _ := bytes.Cut(field, []byte{' '})
		switch string(key) {
		case "gpgsig", "gpgsig-sha256", "mergetag":
			removed = append(removed, removedHeader{Name: string(key), SHA256: digest(field)})
		default:
			retained = append(retained, field)
		}
	}
	retained = append(retained, []byte("zeo-archive-original "+original))
	out := bytes.Join(retained, []byte{'\n'})
	out = append(out, '\n', '\n')
	out = append(out, message...)
	return out, removed, true, nil
}
