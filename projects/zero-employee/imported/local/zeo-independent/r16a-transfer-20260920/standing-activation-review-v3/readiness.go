package main

import (
	"bytes"
	"crypto/sha256"
	"encoding/json"
	"fmt"
	"io"
	"net/http"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"syscall"
	"time"
)

const p = "/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3"
const root = "/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920"

var out string

func must(e error) {
	if e != nil {
		panic(e)
	}
}
func check(b bool, s string) {
	if !b {
		panic(s)
	}
}
func read(n string) []byte    { b, e := os.ReadFile(n); must(e); return b }
func save(n string, b []byte) { must(os.WriteFile(out+"/"+n, b, 0600)) }
func js(n string, v any)      { b, e := json.MarshalIndent(v, "", "  "); must(e); save(n, append(b, '\n')) }

type Step struct {
	ID      int    `json:"id"`
	Name    string `json:"name"`
	State   string `json:"state"`
	Started int64  `json:"started"`
}
type Workflow struct {
	ID       int    `json:"id"`
	Agent    int    `json:"agent_id"`
	State    string `json:"state"`
	Children []Step `json:"children"`
}
type Pipeline struct {
	ID        int        `json:"id"`
	Number    int        `json:"number"`
	Status    string     `json:"status"`
	Started   int64      `json:"started"`
	Workflows []Workflow `json:"workflows"`
}

func main() {
	syscall.Umask(0077)
	var e error
	out, e = os.MkdirTemp(p, "readiness-")
	must(e)
	defer func() {
		if r := recover(); r != nil {
			js("STOP.json", map[string]any{"reason": fmt.Sprint(r), "at": time.Now().UTC()})
			fmt.Fprintln(os.Stderr, "STOP", r, "Evidence", out)
			os.Exit(1)
		}
	}()
	paths, e := filepath.Glob(root + "/local-ci/workers/org-runtime-worker-20260920-v3/observations/*.json")
	must(e)
	check(len(paths) > 0, "no worker observations")
	var obs struct {
		State string    `json:"state"`
		At    time.Time `json:"at"`
	}
	must(json.Unmarshal(read(paths[len(paths)-1]), &obs))
	check(obs.State == "ENABLED", "worker not ENABLED")
	for i, f := range paths {
		save(fmt.Sprintf("observation%d.json", i), read(f))
	}
	enabled := obs.At
	c := exec.Command("/bin/launchctl", "print", "gui/501/org.zeroemployee.zeo.ci.worker.org.20260920.v3")
	b, e := c.CombinedOutput()
	save("launchd.txt", b)
	must(e)
	check(bytes.Contains(b, []byte("state = running")), "worker label not running")
	owner := read("/Volumes/ZeoOrg20260920/runtime-ci/colima/.zeo-worker-admission-owner.json")
	save("owner.json", owner)
	var claim struct {
		Root   string `json:"root"`
		Digest string `json:"policy_digest"`
	}
	must(json.Unmarshal(owner, &claim))
	check(claim.Root == root && claim.Digest == "5253385d12016b304f47985d45034228b6d6e264acee6a6b9d39b5a1856ba9b4", "wrong owner")
	fd, e := syscall.Open("/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token", syscall.O_RDONLY|syscall.O_NOFOLLOW, 0)
	must(e)
	f := os.NewFile(uintptr(fd), "credential")
	st, e := f.Stat()
	must(e)
	check(st.Mode().IsRegular() && st.Mode().Perm()&0077 == 0 && st.Size() <= 16384 && st.Sys().(*syscall.Stat_t).Uid == uint32(os.Getuid()), "credential custody")
	secret, e := io.ReadAll(io.LimitReader(f, 16385))
	must(e)
	must(f.Close())
	token := strings.TrimSpace(string(secret))
	check(token != "" && !strings.ContainsAny(token, "\r\n\x00"), "credential shape")
	client := http.Client{Timeout: 15 * time.Second, CheckRedirect: func(*http.Request, []*http.Request) error { return fmt.Errorf("redirect refused") }}
	get := func(path string) []byte {
		r, e := http.NewRequest("GET", "https://mac-mini.tail29b7b0.ts.net:8443"+path, nil)
		must(e)
		r.Header.Set("Authorization", "Bearer "+token)
		res, e := client.Do(r)
		if e != nil {
			panic("provider unavailable; no retry")
		}
		defer res.Body.Close()
		check(res.StatusCode == 200, fmt.Sprintf("HTTP%d; no retry", res.StatusCode))
		b, e := io.ReadAll(io.LimitReader(res.Body, 8<<20))
		must(e)
		check(len(b) < 8<<20, "response bound")
		return b
	}
	agentRead := func() {
		var agent map[string]json.RawMessage
		must(json.Unmarshal(get("/api/agents/4"), &agent))
		var id int
		var paused bool
		var contact int64
		var labels map[string]string
		must(json.Unmarshal(agent["id"], &id))
		must(json.Unmarshal(agent["no_schedule"], &paused))
		must(json.Unmarshal(agent["last_contact"], &contact))
		must(json.Unmarshal(agent["custom_labels"], &labels))
		check(id == 4 && !paused && labels["!pool"] == "zeo-org-20260920", "agent not enabled in expected pool")
		check(time.Now().Unix()-contact >= 0 && time.Now().Unix()-contact < 30, "heartbeat stale")
		public := map[string]json.RawMessage{}
		for _, k := range []string{"id", "no_schedule", "last_contact", "custom_labels", "version", "capacity", "backend", "platform"} {
			public[k] = agent[k]
		}
		js("agent4.json", public)
	}
	agentRead()
	raw := get("/api/repos/2/pipelines?perPage=50&page=1")
	save("pipeline-list.json", raw)
	var rows []Pipeline
	must(json.Unmarshal(raw, &rows))
	var selected Pipeline
	var wf Workflow
	var gate Step
	for _, r := range rows {
		if r.Started < enabled.Unix() || r.Status != "running" && r.Status != "success" {
			continue
		}
		raw = get(fmt.Sprintf("/api/repos/2/pipelines/%d", r.Number))
		var d Pipeline
		must(json.Unmarshal(raw, &d))
		for _, w := range d.Workflows {
			if w.Agent != 4 {
				continue
			}
			clone := false
			var g Step
			for _, s := range w.Children {
				if s.Name == "git" && s.State == "success" {
					clone = true
				}
				if s.Name == "runtime-full-go-gate" && s.Started >= enabled.Unix() && (s.State == "running" || s.State == "success") {
					g = s
				}
			}
			if clone && g.ID != 0 {
				selected = d
				wf = w
				gate = g
				save("selected-pipeline.json", raw)
				break
			}
		}
		if selected.ID != 0 {
			break
		}
	}
	check(selected.ID != 0, "no fresh agent4 clone+gate start observed")
	logs := get(fmt.Sprintf("/api/repos/2/logs/%d/%d", selected.Number, gate.ID))
	save("gate-logs.json", logs)
	check(len(bytes.TrimSpace(logs)) > 2, "gate logs empty")
	var logRows []struct {
		Data []byte `json:"data"`
	}
	must(json.Unmarshal(logs, &logRows))
	var decoded bytes.Buffer
	for _, row := range logRows {
		decoded.Write(row.Data)
		decoded.WriteByte('\n')
	}
	save("gate-logs.txt", decoded.Bytes())
	check(bytes.Contains(decoded.Bytes(), []byte("make verify")), "gate invocation not in logs")
	c = exec.Command("/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima", "ssh", "--profile", "wp-linux-org", "--", "sh", "-c", `set -eu; pid=$(systemctl show zeo-woodpecker-agent.service -p MainPID --value); test "$pid" -gt 1; sha256sum "/proc/$pid/exe"; docker ps --format '{{.ID}} {{.Image}} {{.Names}} {{.Status}}'`)
	c.Env = append(os.Environ(), "COLIMA_HOME=/Volumes/ZeoOrg20260920/runtime-ci/colima")
	b, e = c.CombinedOutput()
	save("guest-runtime.txt", b)
	must(e)
	check(bytes.Contains(b, []byte("0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831")), "agent executable hash mismatch")
	var capacity []map[string]any
	for _, r := range []struct {
		path    string
		reserve uint64
	}{{"/Volumes/ZeoOrg20260920", 96 << 30}, {"/Volumes/AIPEMedia1", 160 << 30}} {
		var s syscall.Statfs_t
		must(syscall.Statfs(r.path, &s))
		total := uint64(s.Blocks) * uint64(s.Bsize)
		free := uint64(s.Bavail) * uint64(s.Bsize)
		floor := (total + 4) / 5
		check(free >= floor && free-floor >= r.reserve, "capacity refusal")
		capacity = append(capacity, map[string]any{"path": r.path, "free": free, "floor": floor, "reserve": r.reserve, "margin": free - floor - r.reserve})
	}
	js("capacity.json", capacity)
	agentRead()
	latest, e := filepath.Glob(root + "/local-ci/workers/org-runtime-worker-20260920-v3/observations/*.json")
	must(e)
	must(json.Unmarshal(read(latest[len(latest)-1]), &obs))
	check(obs.State == "ENABLED", "worker parked during readback")
	evidence := map[string]string{}
	entries, e := os.ReadDir(out)
	must(e)
	for _, f := range entries {
		evidence[f.Name()] = fmt.Sprintf("%x", sha256.Sum256(read(out+"/"+f.Name())))
	}
	report := map[string]any{"agent_id": 4, "repository_id": 2, "pool": "zeo-org-20260920", "worker_state": "ENABLED", "worker_policy_id": "org-runtime-worker-20260920-v3", "real_pipeline_observed": true, "pipeline_id": selected.ID, "pipeline_number": selected.Number, "workflow_id": wf.ID, "gate_step_id": gate.ID, "observed_at": time.Now().UTC(), "evidence_directory": out, "evidence_sha256": evidence}
	js("readiness-07.json", report)
	must(os.WriteFile(p+"/readiness-07.json", read(out+"/readiness-07.json"), 0600))
	fmt.Println("READINESS-07 PASSED pipeline", selected.Number, "workflow", wf.ID, "Evidence", out)
}
