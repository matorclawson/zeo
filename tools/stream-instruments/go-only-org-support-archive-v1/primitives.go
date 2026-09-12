// PROVES: Reuses reviewed archive primitives with explicit source slice provenance.
// PAID-FAILURE: Original archive custody must remain unchanged during additive migration.
// proven-at: UNQUALIFIED extension; copied primitives from org6a3af437, see reused-source-v1.json.
package main

import (
	"bytes"
	"crypto/sha1"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"os"
	"path"
	"path/filepath"
	"sort"
	"strings"
)

func digest(b []byte) string { h := sha256.Sum256(b); return hex.EncodeToString(h[:]) }
func gitOID(kind string, b []byte) string {
	h := sha1.New()
	fmt.Fprintf(h, "%s %d\x00", kind, len(b))
	h.Write(b)
	return hex.EncodeToString(h.Sum(nil))
}
func validHex(s string, n int) bool {
	if len(s) != n {
		return false
	}
	for _, r := range s {
		if !strings.ContainsRune("0123456789abcdef", r) {
			return false
		}
	}
	return true
}
func exclusiveFile(path string, b []byte) error {
	f, err := os.OpenFile(path, os.O_WRONLY|os.O_CREATE|os.O_EXCL, 0600)
	if err != nil {
		return errors.New("output path already exists or is unavailable")
	}
	if _, err = f.Write(b); err == nil {
		err = f.Sync()
	}
	closeErr := f.Close()
	if err == nil {
		err = closeErr
	}
	if err != nil {
		return errors.New("output write failed")
	}
	return nil
}
func absoluteClean(p string) bool { return filepath.IsAbs(p) && filepath.Clean(p) == p }
func separatePaths(a, b string) bool {
	return a != b && !strings.HasPrefix(a, b+string(os.PathSeparator)) && !strings.HasPrefix(b, a+string(os.PathSeparator))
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
func sortedPayload(payload map[string]rawObject) []expectedObject {
	items := make([]expectedObject, 0, len(payload))
	for oid, o := range payload {
		items = append(items, expectedObject{OID: oid, Type: o.kind, SHA256: digest(o.body), Bytes: len(o.body)})
	}
	sort.Slice(items, func(i, j int) bool { return items[i].OID < items[j].OID })
	return items
}
