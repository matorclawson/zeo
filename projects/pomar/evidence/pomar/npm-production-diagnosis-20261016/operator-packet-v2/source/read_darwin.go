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
func readLeaf(dir *os.File, name string, owner uint32, limit int) ([]byte, error) {
	// Production only calls this with THREE fixed leaf names; no caller paths/arguments.
	if name == "" || name == "." || name == ".." || bytes.ContainsAny([]byte(name), "/\x00") {
		return nil, errors.New("leaf_name_refused")
	}
	n := C.CString(name)
	defer C.free(unsafe.Pointer(n))
	fd, err := C.rdleaf(C.int(dir.Fd()), n)
	if fd < 0 {
		return nil, fmt.Errorf("named_leaf_unavailable")
	}
	f := os.NewFile(uintptr(fd), "selected-leaf")
	defer f.Close()
	fi, e := f.Stat()
	if e != nil {
		return nil, errors.New("leaf_stat_refused")
	}
	st, ok := fi.Sys().(*syscall.Stat_t)
	if !ok || !fi.Mode().IsRegular() || st.Uid != owner || st.Nlink != 1 || fi.Mode().Perm()&0077 != 0 || fi.Size() > int64(limit) {
		return nil, errors.New("leaf_custody_or_bound_refused")
	}
	b, e := io.ReadAll(io.LimitReader(f, int64(limit+1)))
	if e != nil || len(b) > limit {
		return nil, errors.New("bounded_read_refused")
	}
	fi2, e := f.Stat()
	if e != nil || !os.SameFile(fi, fi2) || fi.Size() != fi2.Size() || !fi.ModTime().Equal(fi2.ModTime()) {
		return nil, errors.New("active_writer_conflict")
	}
	if _, e = f.Seek(0, 0); e != nil {
		return nil, errors.New("stable_read_refused")
	}
	b2, e := io.ReadAll(io.LimitReader(f, int64(limit+1)))
	if e != nil || !bytes.Equal(b, b2) {
		return nil, errors.New("active_writer_conflict")
	}
	_ = err
	return b, nil
}
