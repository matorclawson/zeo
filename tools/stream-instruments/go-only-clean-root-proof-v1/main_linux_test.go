//go:build linux

package main

import (
	"bytes"
	"testing"
)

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
