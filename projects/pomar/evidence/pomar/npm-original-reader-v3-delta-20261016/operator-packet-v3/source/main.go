//go:build darwin && cgo

package main

import (
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"time"
)

func run() (map[string]any, error) {
	preflight := len(os.Args) == 2 && os.Args[1] == "--preflight"
	if len(os.Args) != 1 && !preflight {
		return nil, errors.New("no_arguments_allowed")
	}
	uid := os.Getuid()
	if os.Geteuid() != uid || uid != 0 || os.Getenv("SUDO_USER") != "riverar" || os.Getenv("SUDO_UID") != "502" {
		return nil, errors.New("attended_riverar_root_required")
	}
	host, e := os.Hostname()
	if e != nil || (host != "ENG-UK-0006" && host != "ENG-UK-0006.local") {
		return nil, errors.New("fixed_host_refused")
	}
	dir, e := originalDir()
	if e != nil {
		return nil, e
	}
	defer dir.Close()
	if preflight {
		return preflightLeaves(dir, 410)
	}
	doc, e := readLeaf(dir, "result.json", 410, 128<<10)
	if e != nil {
		return nil, e
	}
	if digest(doc) != documentSHA {
		return nil, errors.New("verified_original_document_mismatch")
	}
	var result struct {
		Attempt string "json:\"attempt\""
		SHA     string "json:\"sha\""
		State   string "json:\"state\""
		Exit    int    "json:\"exit_code\""
		Ended   string "json:\"ended\""
		Lock    struct {
			SHA string "json:\"sha256\""
		} "json:\"npm_lock\""
	}
	if json.Unmarshal(doc, &result) != nil || result.Attempt != attempt || result.SHA != sourceSHA || result.State != "exited" || result.Exit != 2 || result.Lock.SHA != lockSHA {
		return nil, errors.New("original_terminal_binding_refused")
	}
	log, e := readLeaf(dir, "npmproxy.log", 410, byteLimit)
	if e != nil {
		return nil, e
	}
	status, e := readLeafWithPolicy(dir, "status.json", 410, 512<<10, 0022)
	if e != nil {
		return nil, e
	}
	var meta map[string]json.RawMessage
	if json.Unmarshal(status, &meta) != nil {
		return nil, errors.New("helper_metadata_shape_refused")
	}
	var named, phase, npm, goProxy string
	if json.Unmarshal(meta["attempt"], &named) != nil || named != attempt {
		return nil, errors.New("helper_attempt_binding_refused")
	}
	_ = json.Unmarshal(meta["phase"], &phase)
	_ = json.Unmarshal(meta["npm_registry"], &npm)
	_ = json.Unmarshal(meta["goproxy"], &goProxy)
	allowed := map[string]bool{"booting": true, "starting": true, "running": true, "exited": true, "stopped": true, "failed": true}
	if !allowed[phase] {
		phase = "[unknown]"
	}
	out, e := summarize(log)
	if e != nil {
		return nil, e
	}
	again, e := readLeaf(dir, "result.json", 410, 128<<10)
	if e != nil || digest(again) != documentSHA {
		return nil, errors.New("original_changed_during_read")
	}
	out["observed_utc"] = time.Now().UTC().Format(time.RFC3339Nano)
	out["offline_verified_original_document_sha256_pin"] = documentSHA
	out["original_signed_end_utc"] = result.Ended
	out["helper_metadata"] = map[string]any{"phase": phase, "npm_registry_matches_127_0_0_1_7071": npm == "http://127.0.0.1:7071", "go_proxy_matches_127_0_0_1_7070": goProxy == "http://127.0.0.1:7070", "bytes": len(status)}
	out["effect"] = "read_only_three_fixed_original_files; no network, sockets, keys, inputs, caches or service writes"
	return out, nil
}
func main() {
	timer := time.AfterFunc(20*time.Second, func() { fmt.Fprintln(os.Stderr, "STOP: fixed_reader_deadline"); os.Exit(2) })
	defer timer.Stop()
	out, e := run()
	if e != nil {
		_ = json.NewEncoder(os.Stdout).Encode(map[string]any{"schema": "pomar.fixed-npm-original-trace/v1", "attempt": attempt, "state": "UNAVAILABLE", "reason": e.Error(), "raw_private_data_emitted": false})
		os.Exit(2)
	}
	encoder := json.NewEncoder(os.Stdout)
	encoder.SetIndent("", "  ")
	if encoder.Encode(out) != nil {
		os.Exit(2)
	}
}
