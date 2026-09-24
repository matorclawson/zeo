// Operator Act5. --check runs only preflight; --activate bootstraps once.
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
const previous = "/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2"
const workerRoot = "/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920"
const controllerRoot = "/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime"
const home = "/Volumes/ZeoOrg20260920/runtime-ci/colima"
const colima = "/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima"

var output string

func must(e error) {
	if e != nil {
		panic(e)
	}
}
func require(b bool, s string) {
	if !b {
		panic(s)
	}
}
func read(s string) []byte { b, e := os.ReadFile(s); must(e); return b }
func hash(b []byte) string { return fmt.Sprintf("%x", sha256.Sum256(b)) }
func absent(s string) bool { _, e := os.Lstat(s); return os.IsNotExist(e) }
func run(name string, input []byte, args ...string) ([]byte, error) {
	c := exec.Command(args[0], args[1:]...)
	c.Env = append(os.Environ(), "COLIMA_HOME="+home)
	if input != nil {
		c.Stdin = bytes.NewReader(input)
	}
	b, e := c.CombinedOutput()
	must(os.WriteFile(filepath.Join(output, name), b, 0600))
	return b, e
}
func main() {
	syscall.Umask(0077)
	require(len(os.Args) == 2 && (os.Args[1] == "--check" || os.Args[1] == "--activate"), "use --check or --activate")
	var err error
	output, err = os.MkdirTemp(p, "preflight-")
	must(err)
	defer func() {
		if r := recover(); r != nil {
			must(os.WriteFile(output+"/STOP.txt", []byte(fmt.Sprint(r)+"\n"), 0600))
			fmt.Fprintln(os.Stderr, "STOP:", r, "Evidence:", output)
			os.Exit(1)
		}
	}()
	for _, line := range strings.Split(strings.TrimSpace(string(read(p+"/activation-prepared.sha256"))), "\n") {
		parts := strings.SplitN(line, "  ", 2)
		require(len(parts) == 2, "invalid manifest")
		require(hash(read(parts[1])) == parts[0], "prepared file changed: "+parts[1])
	}
	require(hash(read(workerRoot+"/local-ci/workers/org-runtime-worker-20260920-v3/policy.json")) == "5253385d12016b304f47985d45034228b6d6e264acee6a6b9d39b5a1856ba9b4", "installed v3 changed")
	var binding struct {
		Live    bool   `json:"live_install"`
		Root    string `json:"root"`
		Expires string `json:"expires_at"`
		Digest  string `json:"publisher_digest"`
	}
	must(json.Unmarshal(read(previous+"/authority-install-dispatched/binding.json"), &binding))
	require(binding.Live && binding.Root == controllerRoot, "wrong authority binding")
	expires, e := time.Parse(time.RFC3339, binding.Expires)
	must(e)
	require(time.Now().Before(expires), "authority expired")
	require(binding.Digest == "645e7bca0adbdf8fa61b4870e6d25cffb44bf6a67b20bff0ec73b61d6f579603", "unexpected publisher digest")
	require(hash(read(controllerRoot+"/delivery-authority/policies/org-runtime-publisher-20260920-v1.json")) == binding.Digest, "publisher changed")
	require(absent(controllerRoot+"/delivery-authority/revocations/org-runtime-publisher-20260920-v1.json"), "publisher revoked")
	require(hash(read("/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64")) == "54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1", "qualified binary changed")
	require(hash(read(colima)) == "55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf", "Colima changed")
	volume, e := run("volume.plist", nil, "/usr/sbin/diskutil", "info", "-plist", "/Volumes/ZeoOrg20260920")
	must(e)
	uuid, e := run("volume-uuid.txt", volume, "/usr/bin/plutil", "-extract", "VolumeUUID", "raw", "-o", "-", "-")
	must(e)
	require(strings.TrimSpace(string(uuid)) == "283DC34E-1271-47EF-A696-21AB1555BE35", "wrong volume")
	for _, r := range []struct {
		path    string
		reserve uint64
	}{{"/Volumes/ZeoOrg20260920", 96 << 30}, {"/Volumes/AIPEMedia1", 160 << 30}} {
		var s syscall.Statfs_t
		must(syscall.Statfs(r.path, &s))
		total := uint64(s.Blocks) * uint64(s.Bsize)
		free := uint64(s.Bavail) * uint64(s.Bsize)
		floor := (total + 4) / 5
		require(free >= floor && free-floor >= r.reserve, "capacity refused: "+r.path)
	}
	clock := read("/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-approved-blocks-v3/check-clock-v1.sh")
	_, e = run("clock.txt", clock, colima, "ssh", "--profile", "wp-linux-org", "--", "sh", "-s")
	must(e)
	image, e := run("image.json", nil, colima, "ssh", "--profile", "wp-linux-org", "--", "docker", "image", "inspect", "sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562")
	must(e)
	var images []struct {
		ID string `json:"Id"`
	}
	must(json.Unmarshal(image, &images))
	require(len(images) == 1 && images[0].ID == "sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562", "wrong image")
	require(absent(home+"/.zeo-worker-admission-owner.json"), "owner present")
	_, e = run("guest-quiescence.txt", nil, colima, "ssh", "--profile", "wp-linux-org", "--", "sh", "-c", `set -eu; test "$(systemctl show zeo-woodpecker-agent.service -p MainPID --value)" = 0; test -z "$(docker ps -q)"`)
	must(e)
	processes, e := run("process-context.txt", nil, "/bin/ps", "-axo", "pid=,command=")
	must(e)
	for _, line := range strings.Split(string(processes), "\n") {
		require(!(strings.Contains(line, "zeo-darwin-arm64 ci worker") && strings.Contains(line, workerRoot)), "org worker running")
	}
	ports, e := run("ports.txt", nil, "/usr/sbin/lsof", "-nP", "-iTCP:49202", "-iTCP:49203", "-sTCP:LISTEN")
	ex, ok := e.(*exec.ExitError)
	require(ok && ex.ExitCode() == 1 && len(ports) == 0, "ports occupied or observation unavailable")
	domain := fmt.Sprintf("gui/%d", os.Getuid())
	label := "org.zeroemployee.zeo.ci.worker.org.20260920.v3"
	old, e := run("v2-label.txt", nil, "/bin/launchctl", "print", domain+"/org.zeroemployee.zeo.ci.worker.org.20260920.v2")
	require(e != nil || bytes.Contains(old, []byte("state = not running")), "v2 is active")
	_, e = run("v3-label-before.txt", nil, "/bin/launchctl", "print", domain+"/"+label)
	ex, ok = e.(*exec.ExitError)
	require(ok && ex.ExitCode() == 113, "v3 already loaded or launchctl unavailable")
	if os.Args[1] == "--check" {
		fmt.Println("PREFLIGHT PASSED; no activation. Evidence:", output)
		return
	}
	require(absent(home+"/.zeo-worker-admission-owner.json"), "owner appeared before dispatch")
	must(os.Mkdir(p+"/worker-activation-dispatched", 0700))
	_, e = run("bootstrap.txt", nil, "/bin/launchctl", "bootstrap", domain, p+"/worker.plist")
	must(e)
	_, e = run("launchd-readback.txt", nil, "/bin/launchctl", "print", domain+"/"+label)
	must(e)
	fmt.Println("BOOTSTRAPPED", p+"/worker.plist", "STOP for independent worker/provider readback. Evidence:", output)
}
