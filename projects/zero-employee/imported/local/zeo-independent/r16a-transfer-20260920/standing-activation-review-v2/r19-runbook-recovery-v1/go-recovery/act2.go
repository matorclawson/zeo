// Act2 performs read-only reconciliation predicates. It never removes ownership.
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

const base = "/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/r19-runbook-recovery-v1"
const runtimeRoot = "/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920"
const colimaHome = "/Volumes/ZeoOrg20260920/runtime-ci/colima"
const colima = "/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima"

var out string
var evidence []map[string]string

func must(err error) {
	if err != nil {
		panic(err)
	}
}
func require(ok bool, reason string) {
	if !ok {
		panic(reason)
	}
}
func read(path string) []byte { b, e := os.ReadFile(path); must(e); return b }
func hash(b []byte) string    { return fmt.Sprintf("%x", sha256.Sum256(b)) }
func save(name string, b []byte) {
	must(os.WriteFile(filepath.Join(out, name), b, 0600))
	evidence = append(evidence, map[string]string{"file": name, "sha256": hash(b)})
}
func saveJSON(name string, v any) {
	b, e := json.MarshalIndent(v, "", "  ")
	must(e)
	save(name, append(b, '\n'))
}
func command(name string, args ...string) ([]byte, error) {
	c := exec.Command(args[0], args[1:]...)
	c.Env = append(os.Environ(), "COLIMA_HOME="+colimaHome)
	b, e := c.CombinedOutput()
	save(name, b)
	return b, e
}

type workflow struct {
	Agent    int64  `json:"agent_id"`
	State    string `json:"state"`
	Started  int64  `json:"started"`
	Finished int64  `json:"finished"`
}
type pipeline struct {
	ID        int64      `json:"id"`
	Number    int64      `json:"number"`
	Status    string     `json:"status"`
	Started   int64      `json:"started"`
	Finished  int64      `json:"finished"`
	Workflows []workflow `json:"workflows"`
}

func unassigned(p pipeline) bool {
	if p.Status != "pending" || p.Started != 0 || p.Finished != 0 || len(p.Workflows) == 0 {
		return false
	}
	for _, w := range p.Workflows {
		if w.Agent != 0 || w.State != "pending" || w.Started != 0 || w.Finished != 0 {
			return false
		}
	}
	return true
}
func main() {
	syscall.Umask(0077)
	out = filepath.Join(base, "act2-readback-"+time.Now().UTC().Format("20060102T150405Z"))
	must(os.Mkdir(out, 0700))
	defer func() {
		if r := recover(); r != nil {
			saveJSON("STOP.json", map[string]any{"state": "STOP", "reason": fmt.Sprint(r), "at": time.Now().UTC(), "evidence": evidence})
			fmt.Fprintln(os.Stderr, "STOP:", r, "Evidence:", out)
			os.Exit(1)
		}
	}()
	before := read(filepath.Join(base, "act1-dispatched/hostkey-before.txt"))
	after := read(filepath.Join(base, "act1-dispatched/hostkey-after.txt"))
	require(bytes.Equal(before, after), "Act1 fingerprint mismatch")
	for _, n := range []string{"second-boot-key-events.txt", "second-boot-cloud-init-key-events.txt"} {
		require(len(bytes.TrimSpace(read(filepath.Join(base, "act1-dispatched", n)))) == 0, "Act1 key event present")
	}
	save("act1-PASS.json", read(filepath.Join(base, "act1-dispatched/PASS.json")))
	owner := read(colimaHome + "/.zeo-worker-admission-owner.json")
	require(hash(owner) == "5467da3e95d6ebd7ecbae0542b5d352630f8e1f520d6e9cfbea8a8fbebf985e6", "owner bytes changed")
	var claim struct {
		Root   string `json:"root"`
		Policy string `json:"policy_digest"`
	}
	must(json.Unmarshal(owner, &claim))
	require(claim.Root == runtimeRoot && claim.Policy == "74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7", "owner identity mismatch")
	save("owner.json", owner)
	// Credential stays in memory; refuse symlinks, unsafe custody, redirects and auth retries.
	fd, e := syscall.Open("/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token", syscall.O_RDONLY|syscall.O_NOFOLLOW, 0)
	must(e)
	f := os.NewFile(uintptr(fd), "credential")
	st, e := f.Stat()
	must(e)
	require(st.Mode().IsRegular() && st.Mode().Perm()&0077 == 0 && st.Size() <= 16384 && st.Sys().(*syscall.Stat_t).Uid == uint32(os.Getuid()), "credential custody refused")
	secret, e := io.ReadAll(io.LimitReader(f, 16385))
	must(e)
	must(f.Close())
	token := strings.TrimSpace(string(secret))
	require(token != "" && !strings.ContainsAny(token, "\r\n\x00"), "credential encoding refused")
	client := http.Client{Timeout: 15 * time.Second, CheckRedirect: func(*http.Request, []*http.Request) error { return fmt.Errorf("redirect refused") }}
	get := func(path string) []byte {
		req, e := http.NewRequest("GET", "https://mac-mini.tail29b7b0.ts.net:8443"+path, nil)
		must(e)
		req.Header.Set("Authorization", "Bearer "+token)
		r, e := client.Do(req)
		if e != nil {
			panic("provider request unavailable; no retry")
		}
		defer r.Body.Close()
		require(r.StatusCode == 200, fmt.Sprintf("provider HTTP%d; no retry", r.StatusCode))
		b, e := io.ReadAll(io.LimitReader(r.Body, 1048577))
		must(e)
		require(len(b) <= 1048576, "provider response too large")
		return b
	}
	raw := get("/api/agents/4")
	var agent map[string]json.RawMessage
	must(json.Unmarshal(raw, &agent))
	var id int
	var paused bool
	must(json.Unmarshal(agent["id"], &id))
	must(json.Unmarshal(agent["no_schedule"], &paused))
	require(id == 4 && paused, "agent not paused")
	public := map[string]json.RawMessage{}
	for _, k := range []string{"id", "last_contact", "no_schedule", "custom_labels", "version", "platform", "backend", "capacity"} {
		if v, ok := agent[k]; ok {
			public[k] = v
		}
	}
	saveJSON("agent4-public.json", public)
	require(hash(read(colima)) == "55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf", "Colima binary changed")
	b, e := command("guest-quiescence.txt", colima, "ssh", "--profile", "wp-linux-org", "--", "sh", "-c", `set -eu; test "$(systemctl show zeo-woodpecker-agent.service -p MainPID --value)" = 0; test -z "$(docker ps -q)"; systemctl show zeo-woodpecker-agent.service -p MainPID; docker ps -q; sudo ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub`)
	must(e)
	require(strings.Contains(string(b), strings.TrimSpace(string(after))), "guest key differs from proved key")
	for _, repo := range []int{2, 3} {
		done := false
		for page := 1; page <= 20; page++ {
			raw = get(fmt.Sprintf("/api/repos/%d/pipelines?perPage=50&page=%d", repo, page))
			save(fmt.Sprintf("repo%d-page%d.json", repo, page), raw)
			var rows []pipeline
			must(json.Unmarshal(raw, &rows))
			for _, r := range rows {
				switch r.Status {
				case "success", "failure", "error", "canceled", "killed":
				case "pending":
					d := get(fmt.Sprintf("/api/repos/%d/pipelines/%d", repo, r.Number))
					save(fmt.Sprintf("repo%d-pipeline%d.json", repo, r.Number), d)
					var detail pipeline
					must(json.Unmarshal(d, &detail))
					require(detail.ID == r.ID && detail.Number == r.Number && unassigned(detail), fmt.Sprintf("repo%d pipeline%d pending assigned", repo, r.Number))
				default:
					panic(fmt.Sprintf("repo%d pipeline%d unresolved %s", repo, r.Number, r.Status))
				}
			}
			if len(rows) < 50 {
				done = true
				break
			}
		}
		require(done, "repository pagination exhausted")
	}
	raw = get("/api/repos/2/pipelines/45")
	save("pipeline45.json", raw)
	var killed pipeline
	must(json.Unmarshal(raw, &killed))
	require(killed.Status == "killed", "pipeline45 not killed")
	b, e = command("process-inventory.txt", "/bin/ps", "-axo", "pid=,command=")
	must(e)
	var others []string
	for _, line := range strings.Split(string(b), "\n") {
		if strings.Contains(line, "zeo-darwin-arm64 ci worker") {
			require(!strings.Contains(line, runtimeRoot), "org worker process is live")
			others = append(others, line)
		}
	}
	saveJSON("other-workers-context.json", others)
	b, e = command("org-port-listeners.txt", "/usr/sbin/lsof", "-nP", "-iTCP:49202", "-iTCP:49203", "-sTCP:LISTEN")
	var exit *exec.ExitError
	if x, ok := e.(*exec.ExitError); ok {
		exit = x
	}
	require(exit != nil && exit.ExitCode() == 1 && len(b) == 0, "port listener or unavailable observation")
	entries, e := os.ReadDir("/Users/rodbot/.local/share/zeo/org-wps")
	must(e)
	_, e = command("socket-directory.txt", "/bin/ls", "-la", "/Users/rodbot/.local/share/zeo/org-wps")
	must(e)
	require(len(entries) == 0, "socket entries present: retain and inspect individually")
	require(bytes.Equal(read(colimaHome+"/.zeo-worker-admission-owner.json"), owner), "owner changed during observation")
	saveJSON("operator-reconciliation-20260920.json", map[string]any{"state": "SCOPED_READ_PREDICATES_PASSED", "observed_at": time.Now().UTC(), "owner_file_sha256": hash(owner), "policy_digest": claim.Policy, "owner_untouched": true, "operator_removal_authorized_by_this_file": false, "runbook_discrepancies": []string{"Raw owner-file hash differs from embedded policy digest; use both checks separately", "Global worker process inventory includes protected DuckTyper; org-scoped absence passes"}, "evidence": evidence})
	fmt.Println("Act2 scoped reads passed; owner untouched. Evidence:", out)
}
