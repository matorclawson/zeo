//go:build linux

package main

import (
	"bytes"
	"io/fs"
	"os"
	"testing"
)

func TestOnlyMeasuredMountTableSymlinkAccepted(t *testing.T) {
	for _, c := range []struct {
		name     string
		mode     fs.FileMode
		uid, gid uint32
		target   string
		wantOK   bool
	}{
		{"measured Docker metadata", os.ModeSymlink | 0777, 0, 0, "/proc/mounts", true},
		{"regular file", 0444, 0, 0, "/proc/mounts", false},
		{"executable file", 0755, 0, 0, "/proc/mounts", false},
		{"directory", os.ModeDir | 0755, 0, 0, "/proc/mounts", false},
		{"extra mode bits", os.ModeSymlink | os.ModeSetuid | 0777, 0, 0, "/proc/mounts", false},
		{"wrong owner", os.ModeSymlink | 0777, 65532, 0, "/proc/mounts", false},
		{"wrong group", os.ModeSymlink | 0777, 0, 65532, "/proc/mounts", false},
		{"wrong permissions", os.ModeSymlink | 0755, 0, 0, "/proc/mounts", false},
		{"alternate proc target", os.ModeSymlink | 0777, 0, 0, "/proc/self/mounts", false},
		{"relative target", os.ModeSymlink | 0777, 0, 0, "../proc/mounts", false},
		{"arbitrary target", os.ModeSymlink | 0777, 0, 0, "/work/payload", false},
	} {
		t.Run(c.name, func(t *testing.T) {
			if err := mountTableLink(c.mode, c.uid, c.gid, c.target); (err == nil) != c.wantOK {
				t.Fatalf("mount-table admission = %v, want accepted=%v", err, c.wantOK)
			}
		})
	}
}

func TestWireFrameIndependentBytesAndRefusals(t *testing.T) {
	var out bytes.Buffer
	if err := frame(&out, []byte(`{"method":"status"}`)); err != nil {
		t.Fatal(err)
	}
	want := append([]byte{0, 0, 0, 19}, []byte(`{"method":"status"}`)...)
	if !bytes.Equal(out.Bytes(), want) {
		t.Fatalf("frame %x", out.Bytes())
	}
	for _, b := range [][]byte{{0, 0, 0, 0}, {0, 16, 0, 1}, {0, 0, 0, 2, 'x'}, {0, 0}} {
		if _, err := readFrame(bytes.NewReader(b)); err == nil {
			t.Fatalf("invalid frame accepted %x", b)
		}
	}
}

func TestEvidenceBufferCapsAndMarksOverflow(t *testing.T) {
	b := &boundedOutput{}
	input := bytes.Repeat([]byte{'x'}, (1<<20)+1)
	if n, err := b.Write(input); err != nil || n != len(input) {
		t.Fatalf("write %d %v", n, err)
	}
	if !b.overflow || len(b.data) != 1<<20 {
		t.Fatal("silent evidence truncation")
	}
}
