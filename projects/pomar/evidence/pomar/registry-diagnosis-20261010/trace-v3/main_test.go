package main

import (
	"encoding/json"
	"strings"
	"testing"
)

func TestAggregateDoesNotEmitUntrustedRoutes(t *testing.T) {
	lock := []byte(`{"/a/-/a-1.tgz":"abc","/b/-/b-1.tgz":"def","/secret?token=PRIVATE":"ghi"}`)
	log := []byte("2026-10-10T14:10:00Z GET \"/a/-/a-1.tgz\" 200 12 cache=true\n2026-10-10T14:11:00Z GET \"/b/-/b-1.tgz\" 502 0 cache=false\n2026-10-10T14:12:00Z GET \"/secret?token=PRIVATE\" 400 0 cache=false\nnot a valid line PRIVATE\n")
	s, err := summarize("fixed", lock, log)
	if err != nil {
		t.Fatal(err)
	}
	if s.Locked != 3 || s.Requests != 3 || s.DistinctGET200 != 1 || s.Missing != 2 || s.Unlisted != 0 || s.Malformed != 1 || s.CacheHits != 1 || s.Status["502"] != 1 {
		t.Fatalf("bad aggregate: %#v", s)
	}
	if len(s.MissingRoutes) != 1 || s.MissingRoutes[0] != "/b/-/b-1.tgz" {
		t.Fatalf("unsafe/missing route projection: %#v", s.MissingRoutes)
	}
	b, err := json.Marshal(s)
	if err != nil || strings.Contains(string(b), "PRIVATE") {
		t.Fatal("untrusted URI content leaked")
	}
}

func TestBadLockAndLongLineRefused(t *testing.T) {
	if _, err := summarize("fixed", []byte(`bad`), nil); err == nil {
		t.Fatal("invalid lock accepted")
	}
	b := make([]byte, 100000)
	for i := range b {
		b[i] = 'x'
	}
	if _, err := summarize("fixed", []byte(`{}`), b); err == nil {
		t.Fatal("oversized line accepted")
	}
}
