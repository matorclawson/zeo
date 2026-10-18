//go:build darwin && cgo

package main

import (
	"os"
	"path/filepath"
	"strings"
	"syscall"
	"testing"
)

func TestPrivateLeafNoFollowModeHardlinkAndBoundGuards(t *testing.T) {
	root := t.TempDir()
	f, e := os.Open(root)
	if e != nil {
		t.Fatal(e)
	}
	defer f.Close()
	uid := uint32(os.Getuid())
	good := filepath.Join(root, "good")
	if e = os.WriteFile(good, []byte("original"), 0600); e != nil {
		t.Fatal(e)
	}
	b, e := readLeaf(f, "good", uid, 16)
	if e != nil || string(b) != "original" {
		t.Fatal(e)
	}
	if _, e = readLeaf(f, "good", uid, 2); e == nil {
		t.Fatal("bound bypass")
	}
	if e = os.Symlink(good, filepath.Join(root, "linked")); e != nil {
		t.Fatal(e)
	}
	if _, e = readLeaf(f, "linked", uid, 16); e == nil {
		t.Fatal("symlink followed")
	}
	if e = os.Link(good, filepath.Join(root, "hard")); e != nil {
		t.Fatal(e)
	}
	if _, e = readLeaf(f, "hard", uid, 16); e == nil {
		t.Fatal("hardlink accepted")
	}
	if e = os.WriteFile(filepath.Join(root, "open"), []byte("x"), 0644); e != nil {
		t.Fatal(e)
	}
	if _, e = readLeaf(f, "open", uid, 16); e == nil {
		t.Fatal("mode accepted")
	}
	for _, n := range []string{"../good", "/absolute", "a/b", "."} {
		if _, e = readLeaf(f, n, uid, 16); e == nil {
			t.Fatal("unsafe leaf", n)
		}
	}
}
func TestDirectoryDescriptorsPreventParentSymlinkSwap(t *testing.T) {
	root := t.TempDir()
	uid := uint32(os.Getuid())
	parent, _ := os.Open(root)
	defer parent.Close()
	selected := filepath.Join(root, "selected")
	os.Mkdir(selected, 0700)
	os.WriteFile(filepath.Join(selected, "leaf"), []byte("old"), 0600)
	pinned, e := nextDir(parent, "selected", map[uint32]bool{uid: true})
	if e != nil {
		t.Fatal(e)
	}
	defer pinned.Close()
	os.Rename(selected, filepath.Join(root, "parked"))
	outside := t.TempDir()
	os.WriteFile(filepath.Join(outside, "leaf"), []byte("outside"), 0600)
	os.Symlink(outside, selected)
	if _, e = nextDir(parent, "selected", map[uint32]bool{uid: true}); e == nil {
		t.Fatal("parent link followed")
	}
	b, e := readLeaf(pinned, "leaf", uid, 32)
	if e != nil || string(b) != "old" {
		t.Fatal("escaped pinned descriptor", e)
	}
}
func TestProductionEntryRefusesUnprivilegedCallerBeforePrivateRead(t *testing.T) {
	if os.Getuid() == 0 || os.Getuid() == 410 {
		t.Skip("test requires ordinary developer identity")
	}
	old := os.Args
	os.Args = []string{"reader"}
	defer func() { os.Args = old }()
	_, e := run()
	if e == nil || !strings.Contains(e.Error(), "attended_riverar_root_required") {
		t.Fatal(e)
	}
}

func TestRealisticStatus0644DoesNotWeakenPrivateResultAndTrace(t *testing.T) {
	root := t.TempDir()
	dir, e := os.Open(root)
	if e != nil {
		t.Fatal(e)
	}
	defer dir.Close()
	uid := uint32(os.Getuid())
	if e = os.WriteFile(filepath.Join(root, "status.json"), []byte("{\"phase\":\"exited\"}"), 0644); e != nil {
		t.Fatal(e)
	}
	if _, e = readLeafWithPolicy(dir, "status.json", uid, 512<<10, 0022); e != nil {
		t.Fatal("realistic helper metadata refused", e)
	}
	if _, e = readLeaf(dir, "status.json", uid, 512<<10); e == nil {
		t.Fatal("private policy weakened")
	}
	if e = os.Chmod(filepath.Join(root, "status.json"), 0664); e != nil {
		t.Fatal(e)
	}
	if _, e = readLeafWithPolicy(dir, "status.json", uid, 512<<10, 0022); e == nil {
		t.Fatal("writable metadata accepted")
	}
}
func TestMetadataPreflightAccepts0644StatusAndRejectsEnvelopeWithoutReadingContents(t *testing.T) {
	root := t.TempDir()
	dir, e := os.Open(root)
	if e != nil {
		t.Fatal(e)
	}
	defer dir.Close()
	uid := uint32(os.Getuid())
	// Intentionally invalid content: metadata preflight must neither parse nor hash it.
	os.WriteFile(filepath.Join(root, "result.json"), []byte(strings.Repeat("x", 2609)), 0600)
	os.WriteFile(filepath.Join(root, "npmproxy.log"), []byte("not parsed by metadata preflight"), 0600)
	os.WriteFile(filepath.Join(root, "status.json"), []byte("not parsed either"), 0644)
	out, e := preflightLeaves(dir, uid)
	if e != nil || out["state"] != "PREFLIGHT_PASS" || out["private_file_contents_read"] != false {
		t.Fatal(out, e)
	}
	if _, e = preflightLeaves(dir, uid+1); e == nil {
		t.Fatal("wrong owner accepted")
	}
	os.WriteFile(filepath.Join(root, "result.json"), []byte(strings.Repeat("x", 2800)), 0600)
	if _, e = preflightLeaves(dir, uid); e == nil || !strings.Contains(e.Error(), "shape_refused") {
		t.Fatal("API envelope metadata accepted", e)
	}
	os.WriteFile(filepath.Join(root, "result.json"), []byte(strings.Repeat("x", 2609)), 0600)
	os.Chmod(filepath.Join(root, "npmproxy.log"), 0644)
	if _, e = preflightLeaves(dir, uid); e == nil {
		t.Fatal("public trace accepted")
	}
}
func TestWritableDirectoryAndFifoRefused(t *testing.T) {
	root := t.TempDir()
	parent, e := os.Open(root)
	if e != nil {
		t.Fatal(e)
	}
	defer parent.Close()
	uid := uint32(os.Getuid())
	p := filepath.Join(root, "writable")
	if e = os.Mkdir(p, 0700); e != nil {
		t.Fatal(e)
	}
	if e = os.Chmod(p, 0770); e != nil {
		t.Fatal(e)
	}
	if _, e = nextDir(parent, "writable", map[uint32]bool{uid: true}); e == nil {
		t.Fatal("group writable directory accepted")
	}
	fifo := filepath.Join(root, "fifo")
	if e = syscall.Mkfifo(fifo, 0600); e != nil {
		t.Fatal(e)
	}
	if _, e = readLeaf(parent, "fifo", uid, 16); e == nil {
		t.Fatal("FIFO accepted")
	}
}
func TestMetadataPreflightEntryAlsoRefusesUnprivilegedCaller(t *testing.T) {
	if os.Getuid() == 0 {
		t.Skip("ordinary identity required")
	}
	old := os.Args
	os.Args = []string{"reader", "--preflight"}
	defer func() { os.Args = old }()
	if _, e := run(); e == nil || e.Error() != "attended_riverar_root_required" {
		t.Fatal(e)
	}
}
