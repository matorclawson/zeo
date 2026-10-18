package main

import (
	"bufio"
	"bytes"
	"crypto/sha256"
	_ "embed"
	"encoding/hex"
	"encoding/json"
	"errors"
	"regexp"
	"sort"
	"strconv"
	"time"
)

const attempt = "profrod-f32d1c07-1792169199"
const documentSHA = "79cdeaddd608168465867ab3a610f3ccc12118da8eb6a31a5388991383f00ed9"
const sourceSHA = "f32d1c07013b7383b2fb8c50996c671eb9bba251"
const lockSHA = "c474db466bdc8da5148b60e6e907c77c6b2aebc159f194923b73d5818f87f75c"
const byteLimit = 16 << 20

//go:embed locked-routes.json
var routesJSON []byte
var legacy = regexp.MustCompile("^([^ ]+) (GET|HEAD|OTHER) (\".*\") ([1-5][0-9]{2}) ([0-9]+) cache=(true|false)$")
var events = map[string]bool{"received": true, "cache": true, "upstream_started": true, "upstream_connect_started": true, "upstream_connected": true, "upstream_first_byte": true, "completed": true}

type Event struct {
	Schema  string "json:\"schema\""
	Time    string "json:\"time\""
	Request uint64 "json:\"request\""
	Event   string "json:\"event\""
	Method  string "json:\"method\""
	Path    string "json:\"path\""
	Cache   string "json:\"cache\""
	Elapsed int64  "json:\"elapsed_ms\""
	Status  int    "json:\"status\""
	Bytes   int64  "json:\"bytes\""
}
type request struct {
	ID                                           uint64
	Route, Method, First, Last, LastEvent, Cache string
	MaxElapsed                                   int64
	Completed                                    bool
	Status                                       int
	HopElapsed                                   map[string]int64
}

func digest(b []byte) string { h := sha256.Sum256(b); return hex.EncodeToString(h[:]) }
func knownRoutes() (map[string]bool, error) {
	var paths []string
	if json.Unmarshal(routesJSON, &paths) != nil || len(paths) != 1418 {
		return nil, errors.New("compiled_lock_routes_invalid")
	}
	out := map[string]bool{}
	for _, p := range paths {
		out[p] = true
	}
	return out, nil
}
func safeRoute(p string, locked map[string]bool) string {
	if locked[p] || p == "/npm" || p == "/-/ping" {
		return p
	}
	return "[redacted]"
}
func summarize(log []byte) (map[string]any, error) {
	locked, err := knownRoutes()
	if err != nil {
		return nil, err
	}
	counts, status, cache, minutes, legacyStatus := map[string]int{}, map[string]int{}, map[string]int{}, map[string]int{}, map[string]int{}
	legacyCount, legacyHits, malformed, inconsistent, incomplete := 0, 0, 0, 0, 0
	requests := map[uint64]*request{}
	sc := bufio.NewScanner(bytes.NewReader(log))
	sc.Buffer(make([]byte, 4096), 128<<10)
	for sc.Scan() {
		b := sc.Bytes()
		if len(b) == 0 {
			continue
		}
		if b[0] != '{' {
			m := legacy.FindSubmatch(b)
			if m == nil {
				malformed++
				continue
			}
			if _, e := time.Parse(time.RFC3339, string(m[1])); e != nil {
				malformed++
				continue
			}
			if _, e := strconv.Unquote(string(m[3])); e != nil {
				malformed++
				continue
			}
			legacyCount++
			legacyStatus[string(m[4])]++
			if string(m[6]) == "true" {
				legacyHits++
			}
			continue
		}
		var ev Event
		if json.Unmarshal(b, &ev) != nil || ev.Schema != "pomar.npm-request/v1" || !events[ev.Event] ||
			ev.Request == 0 || ev.Request > 1000000 || ev.Elapsed < 0 || ev.Elapsed > 24*60*60*1000 ||
			ev.Bytes < 0 || ev.Bytes > 1<<40 || (ev.Method != "GET" && ev.Method != "HEAD" && ev.Method != "OTHER") ||
			(ev.Status != 0 && (ev.Status < 100 || ev.Status > 599)) ||
			(ev.Cache != "" && ev.Cache != "hit" && ev.Cache != "miss" && ev.Cache != "unknown") {
			malformed++
			continue
		}
		t, e := time.Parse(time.RFC3339Nano, ev.Time)
		if e != nil {
			malformed++
			continue
		}
		route := safeRoute(ev.Path, locked)
		r, ok := requests[ev.Request]
		if !ok {
			r = &request{ID: ev.Request, Route: route, Method: ev.Method, First: t.UTC().Format(time.RFC3339Nano)}
			requests[ev.Request] = r
			if ev.Event != "received" {
				inconsistent++
			}
		} else if ev.Event == "received" || r.Completed || r.Route != route || r.Method != ev.Method {
			inconsistent++
		}
		if ev.Elapsed < r.MaxElapsed {
			inconsistent++
		}
		r.Last = t.UTC().Format(time.RFC3339Nano)
		r.LastEvent = ev.Event
		if r.HopElapsed == nil {
			r.HopElapsed = map[string]int64{}
		}
		r.HopElapsed[ev.Event] = ev.Elapsed
		if ev.Elapsed > r.MaxElapsed {
			r.MaxElapsed = ev.Elapsed
		}
		counts[ev.Event]++
		if ev.Event == "received" {
			minutes[t.UTC().Format("2006-01-02T15:04Z")]++
		}
		if ev.Event == "cache" {
			cache[ev.Cache]++
			r.Cache = ev.Cache
		}
		if ev.Event == "completed" {
			r.Completed = true
			r.Status = ev.Status
			status[strconv.Itoa(ev.Status)]++
		}
	}
	if sc.Err() != nil {
		return nil, errors.New("line_bound_exceeded_no_partial_report")
	}
	all := make([]request, 0, len(requests))
	for _, r := range requests {
		all = append(all, *r)
		if !r.Completed {
			incomplete++
		}
	}
	sort.Slice(all, func(i, j int) bool {
		if all[i].Completed != all[j].Completed {
			return !all[i].Completed
		}
		if all[i].MaxElapsed != all[j].MaxElapsed {
			return all[i].MaxElapsed > all[j].MaxElapsed
		}
		return all[i].ID < all[j].ID
	})
	if len(all) > 16 {
		all = all[:16]
	}
	top := []map[string]any{}
	for _, r := range all {
		top = append(top, map[string]any{"request": r.ID, "route_class": routeClass(r.Route), "hop_elapsed_from_request_received_ms": r.HopElapsed, "method": r.Method, "first_utc": r.First, "last_utc": r.Last, "last_event": r.LastEvent, "max_elapsed_ms": r.MaxElapsed, "completed": r.Completed, "status": r.Status, "cache": r.Cache})
	}
	coverage := "UNPARSED_NO_REQUEST_HOP_PROOF"
	switch {
	case counts["received"] > 0:
		coverage = "LIFECYCLE_EVENTS_PRESENT"
	case legacyCount > 0:
		coverage = "LEGACY_COMPLETION_ONLY_NO_LIFECYCLE_PROOF"
	case len(log) == 0:
		coverage = "EMPTY_LOG_NO_REQUEST_HOP_PROOF"
	}
	return map[string]any{"schema": "pomar.fixed-npm-original-trace/v1", "attempt": attempt, "original_proxy_log_bytes": len(log), "original_proxy_log_sha256": digest(log), "coverage": coverage,
		"lifecycle_counts": counts, "completed_status_counts": status, "cache_counts": cache, "received_per_utc_minute": minutes,
		"legacy_completion_lines_not_double_counted": legacyCount, "legacy_status_counts": legacyStatus, "legacy_cache_hits": legacyHits,
		"unknown_or_malformed_lines": malformed, "request_identity_or_order_conflicts": inconsistent, "distinct_lifecycle_request_ids": len(requests), "received_without_completed_at_log_end": incomplete, "slowest_or_incomplete_max16": top,
		"limits": "Aggregate of ONE retained original; no URI/path/header/body/key/unknown text emitted. JSON and legacy completions counted separately. HTTP200 does not prove installation; optional-package absence is not a failure; last event alone is not a root-cause proof."}, nil
}

func routeClass(p string) string {
	if p == "[redacted]" {
		return "REDACTED_OTHER"
	}
	if p == "/npm" {
		return "NPM_CLI_METADATA"
	}
	if p == "/-/ping" {
		return "REGISTRY_PING"
	}
	return "LOCKED_TARBALL"
}
