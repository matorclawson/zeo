//go:build darwin && cgo

package main

import (
	"os"
	"path/filepath"
	"strings"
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
