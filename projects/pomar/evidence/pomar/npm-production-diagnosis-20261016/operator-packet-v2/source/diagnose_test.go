package main

import (
	"encoding/json"
	"fmt"
	"strings"
	"testing"
)

func line(id int, ev, path, cache string, elapsed, status int) string {
	b, _ := json.Marshal(Event{Schema: "pomar.npm-request/v1", Time: "2026-10-16T16:48:00Z", Request: uint64(id), Event: ev, Method: "GET", Path: path, Cache: cache, Elapsed: int64(elapsed), Status: status})
	return string(b) + "\n"
}
func locked(t *testing.T) string {
	t.Helper()
	m, e := knownRoutes()
	if e != nil {
		t.Fatal(e)
	}
	for p := range m {
		return p
	}
	t.Fatal("empty")
	return ""
}
func TestRequestLifecycleExposesMissingHopWithoutInventingCause(t *testing.T) {
	p := locked(t)
	data := line(1, "received", p, "unknown", 0, 0) + line(1, "cache", p, "miss", 0, 0) + line(1, "upstream_started", p, "", 0, 0) + line(1, "upstream_connect_started", p, "", 300000, 0)
	out, e := summarize([]byte(data))
	if e != nil {
		t.Fatal(e)
	}
	if out["received_without_completed_at_log_end"] != 1 || out["distinct_lifecycle_request_ids"] != 1 {
		t.Fatal(out)
	}
	top := out["slowest_or_incomplete_max16"].([]map[string]any)
	if top[0]["last_event"] != "upstream_connect_started" || top[0]["max_elapsed_ms"] != int64(300000) {
		t.Fatal(top)
	}
	if _, ok := out["root_cause"]; ok {
		t.Fatal("invented cause")
	}
}
func TestLegacyAndLifecycleCompletionsNotDoubleCounted(t *testing.T) {
	p := locked(t)
	data := line(1, "received", p, "unknown", 0, 0) + line(1, "cache", p, "hit", 0, 0) + line(1, "completed", p, "", 8, 200) + fmt.Sprintf("2026-10-16T16:48:00Z GET %q 200 33 cache=true\n", p)
	out, e := summarize([]byte(data))
	if e != nil {
		t.Fatal(e)
	}
	if out["legacy_completion_lines_not_double_counted"] != 1 || out["lifecycle_counts"].(map[string]int)["completed"] != 1 || out["legacy_cache_hits"] != 1 {
		t.Fatal(out)
	}
}
func TestPrivateUnknownPathsHeadersAndMalformedTextNeverLeaveReader(t *testing.T) {
	data := line(1, "received", "https://unknown.invalid/private?token=SECRET_SENTINEL", "unknown", 0, 0) + "bad SECRET_SENTINEL bearer text\n"
	out, e := summarize([]byte(data))
	if e != nil {
		t.Fatal(e)
	}
	b, _ := json.Marshal(out)
	for _, bad := range []string{"SECRET_SENTINEL", "unknown.invalid", "token=", "bearer text"} {
		if strings.Contains(string(b), bad) {
			t.Fatal("private text leaked")
		}
	}
	if out["unknown_or_malformed_lines"] != 1 {
		t.Fatal(out)
	}
}
func TestLegacyOnlyAndEmptyDoNotInferNoRequests(t *testing.T) {
	for _, data := range []string{"", "2026-10-16T16:48:00Z GET \"/npm\" 404 0 cache=false\n", "PRIVATE_UNPARSED\n"} {
		out, e := summarize([]byte(data))
		if e != nil {
			t.Fatal(e)
		}
		if out["coverage"] == "LIFECYCLE_EVENTS_PRESENT" {
			t.Fatal("invented lifecycle coverage")
		}
	}
}
func TestUnknownEventAndOversizedLineDoNotEmitPartialProof(t *testing.T) {
	out, e := summarize([]byte(line(1, "unapproved", "/npm", "unknown", 0, 0)))
	if e != nil || out["unknown_or_malformed_lines"] != 1 {
		t.Fatal(out, e)
	}
	out, e = summarize([]byte(strings.Repeat("X", 129<<10)))
	if e == nil || out != nil {
		t.Fatal("oversize accepted")
	}
}
func TestDuplicateRequestIdentityIsVisible(t *testing.T) {
	p := locked(t)
	out, e := summarize([]byte(line(1, "received", p, "unknown", 0, 0) + line(1, "received", p, "unknown", 0, 0)))
	if e != nil || out["request_identity_or_order_conflicts"] != 1 {
		t.Fatal(out, e)
	}
}

func TestApprovedOutputContainsNoURIOrPublicPackagePath(t *testing.T) {
	p := locked(t)
	out, e := summarize([]byte(line(1, "received", p, "unknown", 0, 0) + line(1, "cache", p, "miss", 1, 0) + line(1, "upstream_started", p, "", 2, 0)))
	if e != nil {
		t.Fatal(e)
	}
	b, _ := json.Marshal(out)
	if strings.Contains(string(b), p) || strings.Contains(string(b), "http://") || strings.Contains(string(b), "https://") {
		t.Fatal("route escaped aggregate boundary")
	}
	top := out["slowest_or_incomplete_max16"].([]map[string]any)
	if top[0]["route_class"] != "LOCKED_TARBALL" || top[0]["hop_elapsed_from_request_received_ms"].(map[string]int64)["upstream_started"] != 2 {
		t.Fatal(top)
	}
}
