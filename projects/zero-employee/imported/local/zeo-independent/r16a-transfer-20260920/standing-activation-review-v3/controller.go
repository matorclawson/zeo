// Operator Act7. --check is read-only; --activate starts only the controller.
package main

import (
	"bytes"
	"crypto/sha256"
	"encoding/json"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"syscall"
	"time"
)

const p = "/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3"
const cr = "/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime"
const wr = "/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920"
const colima = "/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima"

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
func read(n string) []byte { b, e := os.ReadFile(n); must(e); return b }
func sha(b []byte) string  { return fmt.Sprintf("%x", sha256.Sum256(b)) }
func run(name string, input []byte, args ...string) ([]byte, error) {
	c := exec.Command(args[0], args[1:]...)
	c.Env = append(os.Environ(), "COLIMA_HOME=/Volumes/ZeoOrg20260920/runtime-ci/colima")
	if input != nil {
		c.Stdin = bytes.NewReader(input)
	}
	b, e := c.CombinedOutput()
	must(os.WriteFile(filepath.Join(out, name), b, 0600))
	return b, e
}
func main() {
	syscall.Umask(0077)
	check(len(os.Args) == 2 && (os.Args[1] == "--check" || os.Args[1] == "--activate"), "use --check or --activate")
	var e error
	out, e = os.MkdirTemp(p, "controller-preflight-")
	must(e)
	defer func() {
		if r := recover(); r != nil {
			must(os.WriteFile(out+"/STOP.txt", []byte(fmt.Sprint(r)+"\n"), 0600))
			fmt.Fprintln(os.Stderr, "STOP", r, "Evidence", out)
			os.Exit(1)
		}
	}()
	for _, line := range strings.Split(strings.TrimSpace(string(read(p+"/controller-prepared.sha256"))), "\n") {
		v := strings.SplitN(line, "  ", 2)
		check(len(v) == 2 && sha(read(v[1])) == v[0], "prepared file changed")
	}
	binary := "/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64"
	check(sha(read(binary)) == "54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1", "binary changed")
	check(sha(read(colima)) == "55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf", "Colima changed")
	var b struct {
		Live     bool   `json:"live_install"`
		Root     string `json:"root"`
		Expires  string `json:"expires_at"`
		Digest   string `json:"publisher_digest"`
		Template string `json:"template_digest"`
	}
	must(json.Unmarshal(read("/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/authority-install-dispatched/binding.json"), &b))
	check(b.Live && b.Root == cr && b.Digest == "645e7bca0adbdf8fa61b4870e6d25cffb44bf6a67b20bff0ec73b61d6f579603", "binding mismatch")
	expiry, e := time.Parse(time.RFC3339, b.Expires)
	must(e)
	check(time.Now().Before(expiry), "authority expired")
	check(sha(read(cr+"/delivery-authority/policies/org-runtime-publisher-20260920-v1.json")) == b.Digest, "publisher mismatch")
	_, e = os.Lstat(cr + "/delivery-authority/revocations/org-runtime-publisher-20260920-v1.json")
	check(os.IsNotExist(e), "revoked or unverifiable")
	var lifecycle struct {
		Publisher string `json:"publisher_digest"`
		Template  string `json:"template_digest"`
	}
	must(json.Unmarshal(read(cr+"/server-ci/policies/org-runtime-production-20260920-v1.json"), &lifecycle))
	check(lifecycle.Publisher == b.Digest && lifecycle.Template == b.Template, "lifecycle mismatch")
	check(sha(read(cr+"/local-ci/plans/org-runtime-server-20260920-v1.json")) == b.Template, "plan mismatch")
	vol, e := run("volume.plist", nil, "/usr/sbin/diskutil", "info", "-plist", "/Volumes/ZeoOrg20260920")
	must(e)
	uuid, e := run("uuid.txt", vol, "/usr/bin/plutil", "-extract", "VolumeUUID", "raw", "-o", "-", "-")
	must(e)
	check(strings.TrimSpace(string(uuid)) == "283DC34E-1271-47EF-A696-21AB1555BE35", "volume mismatch")
	clock := read("/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-approved-blocks-v3/check-clock-v1.sh")
	_, e = run("clock.txt", clock, colima, "ssh", "--profile", "wp-linux-org", "--", "sh", "-s")
	must(e)
	img, e := run("image.json", nil, colima, "ssh", "--profile", "wp-linux-org", "--", "docker", "image", "inspect", "sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562")
	must(e)
	var imgs []struct {
		ID string `json:"Id"`
	}
	must(json.Unmarshal(img, &imgs))
	check(len(imgs) == 1 && imgs[0].ID == "sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562", "image mismatch")
	// Refresh all provider/runtime readiness observations immediately before bootstrap.
	_, e = run("fresh-readiness.txt", nil, p+"/readiness-readback")
	must(e)
	var ready struct {
		Agent  int       `json:"agent_id"`
		Repo   int       `json:"repository_id"`
		State  string    `json:"worker_state"`
		Policy string    `json:"worker_policy_id"`
		Pool   string    `json:"pool"`
		Real   bool      `json:"real_pipeline_observed"`
		At     time.Time `json:"observed_at"`
	}
	must(json.Unmarshal(read(p+"/readiness-07.json"), &ready))
	check(ready.Agent == 4 && ready.Repo == 2 && ready.State == "ENABLED" && ready.Policy == "org-runtime-worker-20260920-v3" && ready.Pool == "zeo-org-20260920" && ready.Real && time.Since(ready.At) < 2*time.Minute, "fresh readiness mismatch")
	check(sha(read(wr+"/local-ci/workers/org-runtime-worker-20260920-v3/policy.json")) == "5253385d12016b304f47985d45034228b6d6e264acee6a6b9d39b5a1856ba9b4", "worker policy changed")
	domain := fmt.Sprintf("gui/%d", os.Getuid())
	label := "org.zeroemployee.zeo.ci.controller.org.20260920"
	_, e = run("controller-before.txt", nil, "/bin/launchctl", "print", domain+"/"+label)
	ex, ok := e.(*exec.ExitError)
	check(ok && ex.ExitCode() == 113, "controller already loaded or launchctl unavailable")
	must(os.WriteFile(out+"/binding-verified.txt", []byte("publisher and lifecycle match "+b.Digest+"\n"), 0600))
	if os.Args[1] == "--check" {
		fmt.Println("CONTROLLER PREFLIGHT PASSED; no activation. Evidence", out)
		return
	}
	must(os.Mkdir(p+"/controller-activation-dispatched", 0700))
	_, e = run("bootstrap.txt", nil, "/bin/launchctl", "bootstrap", domain, p+"/controller.plist")
	must(e)
	_, e = run("launchd-readback.txt", nil, "/bin/launchctl", "print", domain+"/"+label)
	must(e)
	fmt.Println("BOOTSTRAPPED", p+"/controller.plist", "STOP for independent lifecycle/App readback. Evidence", out)
}
