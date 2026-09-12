package service

import (
	"context"
	"encoding/json"
	"github.com/zeroemployeeorg/zero-employee/internal/processidentity"
	"net"
	"os"
	"path/filepath"
	"testing"
	"time"
)

func TestConsoleRecordsKernelCallerAndDisconnectCancels(t *testing.T) {
	tmp, err := os.MkdirTemp("/tmp", "zeo-peer-")
	if err != nil {
		t.Fatal(err)
	}
	defer os.RemoveAll(tmp)
	root, err := filepath.EvalSymlinks(tmp)
	if err != nil {
		t.Fatal(err)
	}
	started := make(chan struct{})
	canceled := make(chan struct{})
	c := &Coordinator{RuntimeRoot: root}
	server := NewAPIServer(root, func(ctx context.Context, r RequestEnvelope) ResponseEnvelope {
		if r.RequestID == "cancel" {
			close(started)
			<-ctx.Done()
			close(canceled)
			return ResponseEnvelope{}
		}
		return c.handle(ctx, r)
	})
	if err := server.Listen(); err != nil {
		t.Fatal(err)
	}
	ctx, cancel := context.WithCancel(context.Background())
	done := make(chan error, 1)
	go func() { done <- server.Serve(ctx) }()
	defer func() { cancel(); server.Close(); <-done }()
	result, err := Call(ctx, server.SocketPath(), RequestEnvelope{APIVersion: 1, RequestID: "peer", Method: "console.catalog", Params: json.RawMessage(`{}`)})
	if err != nil || result.Error != nil {
		t.Fatalf("catalog failed: %+v %v", result, err)
	}
	raw, _ := json.Marshal(result.Result)
	var catalog struct {
		Observer processidentity.Identity `json:"observer"`
		Rows     []any                    `json:"rows"`
		Repairs  []any                    `json:"repairs"`
	}
	if err := json.Unmarshal(raw, &catalog); err != nil {
		t.Fatal(err)
	}
	expected, err := processidentity.Observe(os.Getpid())
	if err != nil || catalog.Observer != expected || catalog.Rows == nil || catalog.Repairs == nil {
		t.Fatalf("kernel caller missing: %+v %v", catalog, err)
	}
	conn, err := net.Dial("unix", server.SocketPath())
	if err != nil {
		t.Fatal(err)
	}
	if err := writeFrame(conn, mustJSON(RequestEnvelope{APIVersion: 1, RequestID: "cancel", Method: "console.snapshot", Params: json.RawMessage(`{}`)})); err != nil {
		t.Fatal(err)
	}
	select {
	case <-started:
	case <-time.After(time.Second):
		t.Fatal("handler not started")
	}
	conn.Close()
	select {
	case <-canceled:
	case <-time.After(time.Second):
		t.Fatal("disconnect did not cancel console work")
	}
}
