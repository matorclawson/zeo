//go:build darwin && cgo

package main

/*
#include <fcntl.h>
#include <stdlib.h>
#include <unistd.h>
static int rdroot(void) { return open("/", O_RDONLY|O_DIRECTORY|O_NOFOLLOW|O_CLOEXEC); }
static int rddir(int parent, const char *name) { return openat(parent,name,O_RDONLY|O_DIRECTORY|O_NOFOLLOW|O_CLOEXEC); }
static int rdleaf(int parent, const char *name) { return openat(parent,name,O_RDONLY|O_NONBLOCK|O_NOFOLLOW|O_CLOEXEC); }
*/
import "C"
import (
	"bytes"
	"errors"
	"fmt"
	"io"
	"os"
	"syscall"
	"unsafe"
)

func nextDir(parent *os.File, name string, owners map[uint32]bool) (*os.File, error) {
	n := C.CString(name)
	defer C.free(unsafe.Pointer(n))
	fd, err := C.rddir(C.int(parent.Fd()), n)
	if fd < 0 {
		return nil, errors.New("named_directory_unavailable")
	}
	f := os.NewFile(uintptr(fd), "selected-directory")
	fi, e := f.Stat()
	if e != nil {
		f.Close()
		return nil, errors.New("directory_stat_refused")
	}
	st, ok := fi.Sys().(*syscall.Stat_t)
	if !ok || !fi.IsDir() || !owners[st.Uid] || fi.Mode().Perm()&0022 != 0 {
		f.Close()
		return nil, errors.New("directory_custody_refused")
	}
	_ = err
	return f, nil
}
func originalDir() (*os.File, error) {
	fd, _ := C.rdroot()
	if fd < 0 {
		return nil, errors.New("root_descriptor_unavailable")
	}
	f := os.NewFile(uintptr(fd), "root")
	for _, part := range []string{"private", "var", "pomar", "data", "attempts", attempt} {
		child, err := nextDir(f, part, map[uint32]bool{0: true, 410: true})
		f.Close()
		if err != nil {
			return nil, err
		}
		f = child
	}
	fi, err := f.Stat()
	if err != nil {
		f.Close()
		return nil, errors.New("attempt_directory_unavailable")
	}
	st, ok := fi.Sys().(*syscall.Stat_t)
	if !ok || st.Uid != 410 || fi.Mode().Perm()&0077 != 0 {
		f.Close()
		return nil, errors.New("attempt_custody_refused")
	}
	return f, nil
}
func leafAllowed(fi os.FileInfo, owner uint32, limit int, forbidden os.FileMode) bool {
	st, ok := fi.Sys().(*syscall.Stat_t)
	return ok && fi.Mode().IsRegular() && st.Uid == owner && st.Nlink == 1 &&
		fi.Mode().Perm()&forbidden == 0 && fi.Size() >= 0 && fi.Size() <= int64(limit)
}
func openLeaf(dir *os.File, name string, owner uint32, limit int, forbidden os.FileMode) (*os.File, os.FileInfo, error) {
	if name == "" || name == "." || name == ".." || bytes.ContainsAny([]byte(name), "/\x00") {
		return nil, nil, errors.New("leaf_name_refused")
	}
	n := C.CString(name)
	defer C.free(unsafe.Pointer(n))
	fd, _ := C.rdleaf(C.int(dir.Fd()), n)
	if fd < 0 {
		return nil, nil, errors.New("named_leaf_unavailable")
	}
	f := os.NewFile(uintptr(fd), "selected-leaf")
	fi, e := f.Stat()
	if e != nil || !leafAllowed(fi, owner, limit, forbidden) {
		f.Close()
		return nil, nil, errors.New("leaf_custody_or_bound_refused")
	}
	return f, fi, nil
}
func readLeaf(dir *os.File, name string, owner uint32, limit int) ([]byte, error) {
	return readLeafWithPolicy(dir, name, owner, limit, 0077)
}
func readLeafWithPolicy(dir *os.File, name string, owner uint32, limit int, forbidden os.FileMode) ([]byte, error) {
	f, fi, e := openLeaf(dir, name, owner, limit, forbidden)
	if e != nil {
		return nil, e
	}
	defer f.Close()
	b, e := io.ReadAll(io.LimitReader(f, int64(limit+1)))
	if e != nil || len(b) > limit {
		return nil, errors.New("bounded_read_refused")
	}
	fi2, e := f.Stat()
	if e != nil || !leafAllowed(fi2, owner, limit, forbidden) ||
		!os.SameFile(fi, fi2) || fi.Size() != fi2.Size() || !fi.ModTime().Equal(fi2.ModTime()) {
		return nil, errors.New("active_writer_conflict")
	}
	if _, e = f.Seek(0, 0); e != nil {
		return nil, errors.New("stable_read_refused")
	}
	b2, e := io.ReadAll(io.LimitReader(f, int64(limit+1)))
	fi3, e3 := f.Stat()
	if e != nil || e3 != nil || !bytes.Equal(b, b2) ||
		!leafAllowed(fi3, owner, limit, forbidden) || !os.SameFile(fi, fi3) ||
		fi.Size() != fi3.Size() || !fi.ModTime().Equal(fi3.ModTime()) {
		return nil, errors.New("active_writer_conflict")
	}
	return b, nil
}

// Metadata only: open/fstat/close; no file Read, no hashes and no trace content.
// The result's exact size guards against accidentally accepting its signed API envelope.
func preflightLeaves(dir *os.File, owner uint32) (map[string]any, error) {
	specs := []struct {
		label, name string
		limit       int
		forbidden   os.FileMode
		size        int64
	}{
		{"offline_verified_signed_document", "result.json", 128 << 10, 0077, 2609},
		{"original_npm_hops", "npmproxy.log", byteLimit, 0077, -1},
		{"helper_metadata", "status.json", 512 << 10, 0022, -1},
	}
	checks := []map[string]any{}
	for _, s := range specs {
		f, fi, e := openLeaf(dir, s.name, owner, s.limit, s.forbidden)
		if e != nil {
			return nil, errors.New("preflight_" + s.label + "_custody_refused")
		}
		f.Close()
		if (s.size >= 0 && fi.Size() != s.size) || (s.name == "status.json" && fi.Size() == 0) {
			return nil, errors.New("preflight_" + s.label + "_shape_refused")
		}
		st := fi.Sys().(*syscall.Stat_t)
		checks = append(checks, map[string]any{"role": s.label, "uid": st.Uid, "mode": fmt.Sprintf("%04o", fi.Mode().Perm()), "bytes": fi.Size(), "nlink": st.Nlink})
	}
	return map[string]any{"schema": "pomar.fixed-npm-original-preflight/v1", "attempt": attempt, "state": "PREFLIGHT_PASS",
		"private_file_contents_read": false, "original_trace_claimed": false, "checks": checks,
		"limits": "Metadata only. Does not verify document bytes or diagnose the install; content reads remain inside the once-claimed reader."}, nil
}
